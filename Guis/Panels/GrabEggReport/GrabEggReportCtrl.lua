-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggReport\\GrabEggReportCtrl.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local PlayerReportBaseCtrl = require("Guis.Panels.PlayerReportBase.PlayerReportBaseCtrl")
local GrabEggReportUtils = require("Utils.GrabEggReportUtils")
local Const = require("Common.Const.Const")
local MessageName = require("Const.MessageName")
local PlatformNameMaskRefreshHelper = require("SDK.Platform.PlatformNameMaskRefreshHelper")
local ReportReasonData = require("Data.report_reason_data")
local GrabEggReportCtrl = Class.LightClass("GrabEggReportCtrl", PlayerReportBaseCtrl)

GrabEggReportCtrl.messages = {
	[MessageName.SYNC_TEAM_INFO] = {
		"onTeamInfoChanged",
		true
	},
	[MessageName.ON_PLAYER_ENTER_SPACE] = {
		"onSceneContextChanged",
		true
	},
	[MessageName.ON_PLAYER_LEAVE_SPACE] = {
		"onPlayerLeaveSpace",
		true
	}
}

function GrabEggReportCtrl:getReportablePlayerUids()
	return GrabEggReportUtils.getReportablePlayerUids()
end

function GrabEggReportCtrl:isReportContextValid()
	return GrabEggReportUtils.isReportContextValid(self._reportImageContext)
end

function GrabEggReportCtrl:showNoReportablePlayerNotice()
	GrabEggReportUtils.showNoReportablePlayerNotice()
end

function GrabEggReportCtrl:getReasonList()
	local reasons = {}

	for typeId, config in pairs(ReportReasonData) do
		reasons[#reasons + 1] = {
			typeId = typeId,
			content = config.content
		}
	end

	table.sort(reasons, function(a, b)
		return a.typeId < b.typeId
	end)

	return reasons
end

function GrabEggReportCtrl:getReasonText(reasonConfig)
	return pg.getLocalizationText(reasonConfig.content)
end

function GrabEggReportCtrl:getReportType()
	return Const.ACCUSATION_TYPE.GRAB_EGG
end

function GrabEggReportCtrl:getInputPlaceholderKey()
	return "ACCUSATION_DESC_INPUT"
end

function GrabEggReportCtrl:getPlayerInfo(uid)
	local playerInfo = PlayerReportBaseCtrl.getPlayerInfo(self, uid)

	if playerInfo and not string.isNilOrEmpty(playerInfo.playerName) then
		return playerInfo
	end

	local player = pg.me
	local teamInfo = player and player.getCurTeamInfo and player:getCurTeamInfo()

	if teamInfo and teamInfo.isDungeonTeam == true then
		return teamInfo.membersInfo and teamInfo.membersInfo[uid] or playerInfo
	end

	return playerInfo
end

function GrabEggReportCtrl:onOpen(info)
	self._reportClosing = false
	self._playerInfoQueryToken = nil

	PlayerReportBaseCtrl.onOpen(self, info)
end

function GrabEggReportCtrl:beginReportClose()
	self._reportClosing = true
	self._playerInfoQueryToken = nil

	PlatformNameMaskRefreshHelper.unregister(self)
end

function GrabEggReportCtrl:close()
	self:beginReportClose()
	PlayerReportBaseCtrl.close(self)
end

function GrabEggReportCtrl:closeImmediately()
	self:beginReportClose()
	PlayerReportBaseCtrl.closeImmediately(self)
end

function GrabEggReportCtrl:refreshPlayerNames()
	if self._reportClosing or not self._reportImageContext then
		return
	end

	if not self:isReportContextValid() then
		self:dismiss()

		return
	end

	for _, data in ipairs(self._playerList or EMPTY_TABLE) do
		data.playerInfo = self:getPlayerInfo(data.uid)
	end

	self:refreshPlayerListView()
end

function GrabEggReportCtrl:onVisibleChange(visible)
	if visible and not self._reportClosing then
		PlatformNameMaskRefreshHelper.register(self, self.refreshPlayerNames)
		self:refreshPlayerNames()
	else
		PlatformNameMaskRefreshHelper.unregister(self)
	end
end

function GrabEggReportCtrl:onHide()
	PlatformNameMaskRefreshHelper.unregister(self)
	PlayerReportBaseCtrl.onHide(self)
end

function GrabEggReportCtrl:onDestroy()
	self:beginReportClose()
	PlayerReportBaseCtrl.onDestroy(self)
end

function GrabEggReportCtrl:onPlayerInfoListLoaded(queryToken)
	if self._reportClosing or not self:checkUIOpen() or self._playerInfoQueryToken ~= queryToken or not self.view then
		return
	end

	if not self:isReportContextValid() then
		self:dismiss()

		return
	end

	PlayerReportBaseCtrl.onPlayerInfoListLoaded(self, queryToken)
end

function GrabEggReportCtrl:onSceneContextChanged()
	if not self._reportClosing and self._reportImageContext and not self:isReportContextValid() then
		self:dismiss()
	end
end

function GrabEggReportCtrl:onPlayerLeaveSpace()
	self:dismiss()
end

function GrabEggReportCtrl:onPostOpen(info, isReOpen)
	if self._reportClosing then
		return
	end

	if self:isReportContextValid() and not GrabEggReportUtils.isPlayerListReady() then
		self:dismiss()
		pg.global.ui.tips:showTextTip(pg.getGameString("ACCUSATION_CHAT_FAIL"))

		return
	end

	PlayerReportBaseCtrl.onPostOpen(self, info, isReOpen)
end

function GrabEggReportCtrl:onTeamInfoChanged()
	local context = self._reportImageContext

	if self._reportClosing or not context then
		return
	end

	if not self:isReportContextValid() then
		self:dismiss()

		return
	end

	if not GrabEggReportUtils.isPlayerListReady() then
		self:setConfirmInteractable(false)

		return
	end

	if context.isPvp then
		self:setConfirmInteractable(not context.isSubmitting)

		return
	end

	local playerUids = self:getReportablePlayerUids()

	if #playerUids == 0 then
		self:dismiss()
		self:showNoReportablePlayerNotice()

		return
	end

	self:refreshPlayerData(playerUids)
	self:setConfirmInteractable(not context.isSubmitting)
end

function GrabEggReportCtrl:buildReportInfos()
	local reasonConfig = self:getSelectedReasonConfig()

	if not reasonConfig then
		return {}
	end

	local reason = self:getReasonText(reasonConfig)
	local content = self._reportContent or ""
	local desc = tostring(reason or "") .. PlayerReportBaseCtrl.REPORT_REASON_CONTENT_SEPARATOR .. tostring(content)
	local reportInfos = {}

	for _, data in ipairs(self._playerList or EMPTY_TABLE) do
		if self._selectedPlayerUids[data.uid] then
			local playerInfo = self:getPlayerInfo(data.uid)
			local playerName = playerInfo and playerInfo.playerName or ""

			reportInfos[#reportInfos + 1] = {
				detailType = "grabEgg",
				msgId = "",
				uid = data.uid,
				name = playerName,
				character = playerName,
				content = content,
				reason = reason,
				desc = desc,
				reasonId = reasonConfig.typeId,
				reportType = self:getReportType()
			}
		end
	end

	return reportInfos
end

function GrabEggReportCtrl:submit()
	if self._reportClosing then
		return
	end

	if not self:isReportContextValid() then
		pg.global.ui.tips:showTextTip(pg.getGameString("ACCUSATION_CHAT_FAIL"))
		self:dismiss()

		return
	end

	if not GrabEggReportUtils.isPlayerListReady() then
		pg.global.ui.tips:showTextTip(pg.getGameString("ACCUSATION_CHAT_FAIL"))

		return
	end

	PlayerReportBaseCtrl.submit(self)
end

return GrabEggReportCtrl
