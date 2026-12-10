-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ChainAttackRespond\\ChainAttackRespondCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local LuaUIUtils = require("Utils.LuaUIUtils")
local SysConfigData = require("Data.sys_config_data")
local NoticeDef = require("Common.NoticeDef")
local ChainAttackRespondCtrl = Class.LightClass("ChainAttackRespondCtrl", UICtrl)
local RESPONSE_STATE_COUNTDOWN = 0
local RESPONSE_STATE_SUCCESS = 1
local RESPONSE_STATE_FAIL = 2
local POINT_STATE_EMPTY = 0
local POINT_STATE_RESPONDED = 1
local RESULT_DISPLAY_DURATION = 1

function ChainAttackRespondCtrl.renderChainPoint(button, _, data)
	button:TryChangePage("State", data.responded and POINT_STATE_RESPONDED or POINT_STATE_EMPTY)
end

function ChainAttackRespondCtrl:showChainAttackRespondBtn(visible, proposerUid, waiting)
	if visible then
		self:show()
		self:renderChainAttackRespondBtn(proposerUid, waiting)
	else
		self:hide()
	end
end

function ChainAttackRespondCtrl:getChainPlayerCount()
	local memberInfo = pg.me and pg.me:getCurTeamMemberInfo()
	local memberCount = memberInfo and table.getCount(memberInfo) or 0

	return memberCount == 3 and 3 or 4
end

function ChainAttackRespondCtrl:initChainPoints()
	if not self.view or not self.view.listUList then
		return
	end

	local chainAttackInfo = pg.me and pg.me.chainAttackInfo
	local respondedCount = chainAttackInfo and chainAttackInfo.teamChainPetList and #chainAttackInfo.teamChainPetList or 0
	local chainPointList = self.chainPointList

	if not chainPointList then
		chainPointList = {}
		self.chainPointList = chainPointList
	end

	for index = 1, self.chainPlayerCount do
		local chainPoint = chainPointList[index]

		if not chainPoint then
			chainPoint = {}
			chainPointList[index] = chainPoint
		end

		chainPoint.responded = index <= respondedCount
	end

	for index = self.chainPlayerCount + 1, #chainPointList do
		chainPointList[index] = nil
	end

	self.view.listUList:SetList(chainPointList)
end

function ChainAttackRespondCtrl:updateChainPoints(respondedCount)
	if not self.view or not self.view.listUList or not self.chainPointList then
		return
	end

	for index = 1, math.min(respondedCount, #self.chainPointList) do
		if not self.chainPointList[index].responded then
			self.chainPointList[index].responded = true

			self.view.listUList:RefreshElement(index - 1)
		end
	end
end

function ChainAttackRespondCtrl:setWaiting(waiting)
	self.view.clickBtn.interactable = not waiting

	LuaUIUtils.setUIVisible(self.view.progressUProgress, not waiting)
end

function ChainAttackRespondCtrl:renderChainAttackRespondBtn(proposerUid, waiting)
	if self.resultTimer then
		self:killTimer(self.resultTimer)

		self.resultTimer = nil
	end

	local progressUProgress = self.view.progressUProgress
	local clickBtn = self.view.clickBtn

	self.chainPlayerCount = self:getChainPlayerCount()

	clickBtn:TryChangePage("State", RESPONSE_STATE_COUNTDOWN)

	if self.view.listUList then
		self.view.listUList.luaRenderItem = ChainAttackRespondCtrl.renderChainPoint
	end

	self:initChainPoints()
	self:setWaiting(waiting or pg.me.chainAttackInfo and pg.me.chainAttackInfo.isResponded)

	function clickBtn.luaClick()
		if pg.me.chainAttackInfo.curResponderId == proposerUid then
			local curPet = pg.me:getCurPetEntity()

			if not curPet or not curPet:canCastUltimate() then
				pg.global.showBubbleMessageById(NoticeDef.RESPOND_CHAIN_ATTACK_FAILED)
			else
				pg.me:serverMsgNoGC("RPC_CS_RespondPlayerTeamChainChance", proposerUid)
				self:setWaiting(true)
			end
		end
	end

	if waiting or pg.me.chainAttackInfo and pg.me.chainAttackInfo.isResponded then
		return
	end

	local duration = SysConfigData.chainAttackRespondDuration or 5

	progressUProgress.value = 1

	progressUProgress:ProgressToValue(0, function()
		clickBtn.interactable = false
	end, duration)
end

function ChainAttackRespondCtrl:showChainAttackResult(success, callback)
	if not self:checkUIVisible() then
		if callback then
			callback()
		end

		return
	end

	self.view.clickBtn:TryChangePage("State", success and RESPONSE_STATE_SUCCESS or RESPONSE_STATE_FAIL)
	self:setWaiting(true)

	if self.resultTimer then
		self:killTimer(self.resultTimer)
	end

	self.resultTimer = self:startTimer(function()
		self.resultTimer = nil

		self:hide()

		if callback then
			callback()
		end
	end, RESULT_DISPLAY_DURATION)
end

return ChainAttackRespondCtrl
