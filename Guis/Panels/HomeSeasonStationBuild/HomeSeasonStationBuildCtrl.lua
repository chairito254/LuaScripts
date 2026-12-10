-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationBuild\\HomeSeasonStationBuildCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local RedDotConst = require("Const.RedDotConst")
local HotkeyConst = require("Const.HotkeyConst")
local NoticeDef = require("Common.NoticeDef")
local Utils = require("Common.Utils.Utils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeCampData = require("Data.home_camp_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local ItemSourceData = require("Data.item_source_data")
local HomeSeasonStationBuildModel = require("Guis.Panels.HomeSeasonStationBuild.HomeSeasonStationBuildModel")
local HomeSeasonStationBuildView = require("Guis.Panels.HomeSeasonStationBuild.HomeSeasonStationBuildView")
local HomeSeasonStationBuildCtrl = Class.LightClass("HomeSeasonStationBuildCtrl", UICtrl)

HomeSeasonStationBuildCtrl.modelClz = HomeSeasonStationBuildModel
HomeSeasonStationBuildCtrl.viewClz = HomeSeasonStationBuildView
HomeSeasonStationBuildCtrl.STATION_PUMPKIN_SOURCE_ID = 100062
HomeSeasonStationBuildCtrl.REWARD_TYPE_STATION = "station"
HomeSeasonStationBuildCtrl.REWARD_TYPE_PERSONAL = "personal"
HomeSeasonStationBuildCtrl.PERSONAL_REWARD_ICON_COUNT = 2
HomeSeasonStationBuildCtrl.messages = {
	[MessageName.HOME_SEASON_CHANGE] = {
		"onContextChanged",
		true
	},
	[MessageName.HOME_SEASON_STAGE_CHANGE] = {
		"onContextChanged",
		true
	},
	[MessageName.HOME_CUR_CAMP_STATIC_ID_CHANGED] = {
		"onContextChanged",
		true
	},
	[MessageName.HOME_SEASON_STATION_BUILD_CHANGED] = {
		"onBuildChanged",
		true
	},
	[MessageName.HOME_CAR_CAMP_INFO_REFRESHED] = {
		"onBuildChanged",
		true
	}
}

function HomeSeasonStationBuildCtrl:addListener()
	pg.global.navMgr:AddLuaFocusCursorMovedListener("HomeSeasonStationBuildRewardHotkey", function()
		self:refreshRewardHotkeyFocus()
	end)

	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	self.view.btnGoUButton:SetActive(true)

	function self.view.btnGoUButton.luaClick()
		pg.global.ui:open(UIConst.UI_ID_HOME_SEASON_STATION_CONSECRATE, {
			moduleId = self.info.moduleId,
			seasonId = self.model.seasonId,
			stationId = self.model.stationId
		})
	end

	if self.view.btnGotoUButton then
		self.view.btnGotoUButton.renderOpacity = 1

		function self.view.btnGotoUButton.luaClick()
			self:onGotoClick()
		end
	end

	self.view.btnInfoUButton.enabledTooltip = false

	function self.view.btnInfoUButton.luaClick(navConfirm)
		if navConfirm then
			return
		end

		pg.global.ui.tips:openEventRuleDesc(pg.getGameString("HOME_SEASON_STATION_BUILD_RULE_TIP"))
	end

	self.view.btnInfoUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadStart, nil, function()
		self.view.btnInfoUButton.luaClick()

		return false
	end)
	self.view.btnInfoUButton:SetHotkeyConsoleBar("CONSOLE_BAR_RULES_DESCRIPTION", 0)
	self.view.scrollRewardDescUScrollRect:SetRightStickScrollConsoleBar("CONSOLE_BAR_SCROLL_VIEW", -3)

	if self.view.listPersonalRewardUList then
		function self.view.listPersonalRewardUList.luaRenderItem(button, index, data)
			self:renderPersonalReward(button, index, data)
		end

		function self.view.listPersonalRewardUList.luaFinishLayout()
			local index = self.personalRewardNavIndex

			if index == nil then
				return
			end

			local found, button = self.view.listPersonalRewardUList:TryGetChildAt(index)

			if found then
				self.view.listPersonalRewardUList:SetNavGroupDefaultItem(button)
			end
		end
	end

	if self.view.listPlayerUList then
		function self.view.listPlayerUList.luaRenderItem(button, index, data)
			self:renderMemberItem(button, index, data)
		end
	end
end

function HomeSeasonStationBuildCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.info = info or {}
	self.rewardRequestPending = {}
	self.requestedMemberNameUids = {}

	self.model:setInfo(self.info)
	self:refreshTexts()
	self:refreshView(true)
end

function HomeSeasonStationBuildCtrl:onPostOpen()
	if pg.game.input:isUsingGamepad() then
		self:focusDefaultStationReward()
	end
end

function HomeSeasonStationBuildCtrl:refreshTexts()
	ClientTextUtils.setText(self.view.btnGoUButton.title, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_PAGE_TITLE"))
	LuaUIUtils.bindCommonTipInfo(self.view.btnPersonalInfoUButton, pg.getGameString("HOME_SEASON_STATION_BUILD_PERSONAL_TIP"))
	ClientTextUtils.setText(self.view.txtTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_TITLE"))
	ClientTextUtils.setText(self.view.txtTotalTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_TOTAL_CONSTRUCTION"))
	ClientTextUtils.setText(self.view.txtStationProgressTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_TOTAL_PROGRESS"))
	ClientTextUtils.setText(self.view.txtPersonalProgressTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_PERSONAL_PROGRESS"))
	ClientTextUtils.setText(self.view.txtRewardTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_REWARD_TITLE"))
	ClientTextUtils.setText(self.view.scrollRewardDescUScrollRect.content, pg.getGameString("HOME_SEASON_STATION_BUILD_REWARD_DESC"))
	self.view.scrollRewardDescUScrollRect:SetNormalizedScrollPositionEx(0, 1)
	ClientTextUtils.setText(self.view.txtPersonalTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_PERSONAL_CONSTRUCTION"))
	ClientTextUtils.setText(self.view.txtMembersTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_MEMBERS_TITLE"))
	ClientTextUtils.setText(self.view.txtGotoUSDFText, pg.getGameString("GO_CREATE_HOME"))
end

function HomeSeasonStationBuildCtrl:onContextChanged()
	if self.view then
		self:close()
	end
end

function HomeSeasonStationBuildCtrl:onBuildChanged()
	if not self.view then
		return
	end

	self.model:setInfo(self.info)

	if self.model.hasData then
		self:refreshView(true)
	else
		self:clearView()
	end
end

function HomeSeasonStationBuildCtrl:refreshView(shouldLocatePersonalReward)
	if not self.model.hasData then
		self:clearView()

		return
	end

	self.rewardHotkeyButtons = {}

	local buildData = self.model.buildData
	local totalConstruction = (tonumber(buildData.campConstruction) or 0) + (tonumber(buildData.submitConstruction) or 0)
	local personalBasicConstruction = tonumber(pg.me.homeSeasonSubmitConstruction) or 0
	local personalBeautyConstruction = math.max(0, tonumber(pg.me.homeSeasonCampFurnitureConstruction) or 0)
	local personalConstruction = personalBasicConstruction + personalBeautyConstruction

	self.totalConstruction = totalConstruction
	self.personalConstruction = personalConstruction

	self:setText(self.view.txtTotalUSDFText, totalConstruction)
	ClientTextUtils.setText(self.view.txtBasicUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BASIC"), buildData.submitConstruction or 0))
	ClientTextUtils.setText(self.view.txtBeautyUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BEAUTY"), buildData.campConstruction or 0))
	self:setText(self.view.txtPersonalUSDFText, personalConstruction)
	ClientTextUtils.setText(self.view.txtPersonalBasicUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BASIC"), personalBasicConstruction))
	ClientTextUtils.setText(self.view.txtPersonalBeautyUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_PERSONAL_BEAUTY"), personalBeautyConstruction, HomeSeasonConfigData.constructionFurnitureCap))

	local stationRewards = self.model:getStationRewards()

	self:renderStationStages(stationRewards)

	local personalRewards, bigReward = self.model:getPersonalRewards()

	for _, reward in ipairs(personalRewards) do
		if reward.hasReceived then
			self.rewardRequestPending[self:getRewardRequestKey(HomeSeasonStationBuildCtrl.REWARD_TYPE_PERSONAL, reward.id)] = nil
		end
	end

	if bigReward and bigReward.hasReceived then
		self.rewardRequestPending[self:getRewardRequestKey(HomeSeasonStationBuildCtrl.REWARD_TYPE_PERSONAL, bigReward.id)] = nil
	end

	self:refreshBigReward(bigReward)

	self.personalRewardNavIndex = nil

	if #personalRewards > 0 then
		self.personalRewardNavIndex = 0

		for index, reward in ipairs(personalRewards) do
			if reward.canReceive then
				self.personalRewardNavIndex = index - 1

				break
			end
		end
	end

	if self.view.listPersonalRewardUList then
		self.view.listPersonalRewardUList:SetList(personalRewards)

		if shouldLocatePersonalReward and self.personalRewardNavIndex ~= nil then
			self.view.listPersonalRewardUList:GoToIndex(self.personalRewardNavIndex, true)
		end
	end

	self:refreshMembers()

	self.canGotoStationPumpkin = self:canTraceStationPumpkin()

	if self.view.btnGotoUButton then
		self.view.btnGotoUButton.interactable = self.canGotoStationPumpkin
	end

	ClientTextUtils.setText(self.view.txtGotoUSDFText, pg.getGameString("GO_CREATE_HOME"))
end

function HomeSeasonStationBuildCtrl:refreshBigReward(data)
	self.view.scoreBoxUComponent:TryChangePage("BigReward", data and "Yes" or "No", true)

	local button = self.view.rewardBigUButton

	if not button then
		return
	end

	button:SetActive(data ~= nil)

	if not data then
		button.luaClick = nil

		button:ClearRedDot()

		return
	end

	self:renderPersonalReward(button, 0, data)
	button:SetNavGroupDefaultItem(button)
end

function HomeSeasonStationBuildCtrl:getRewardRequestKey(rewardType, rewardId)
	return string.format("%s:%s", rewardType, tostring(rewardId))
end

function HomeSeasonStationBuildCtrl:canTraceStationPumpkin()
	local player = pg.me
	local space = pg.space
	local campStaticId = player and player.curCampStaticId
	local campConfig = campStaticId and HomeCampData[campStaticId]

	if not player or not space or not player.isHomeCampUnlocked or not campConfig or not campConfig.pumpkinPosition then
		return false
	end

	if space:isHomeland() then
		return true
	end

	return space:isHomeCamp() and space.staticId == campStaticId
end

function HomeSeasonStationBuildCtrl:traceStationPumpkin()
	local sourceId = HomeSeasonStationBuildCtrl.STATION_PUMPKIN_SOURCE_ID
	local sourceData = ItemSourceData[sourceId]

	if not sourceData then
		return
	end

	local traceData = {}

	for key, value in pairs(sourceData) do
		traceData[key] = value
	end

	traceData.teleportDirect = 1

	pg.global.ui:closeAllNormalPanel()
	LuaUIUtils.clueSeek(traceData, nil, nil, sourceId)
end

function HomeSeasonStationBuildCtrl:onGotoClick()
	if not self:canTraceStationPumpkin() then
		return
	end

	if pg.space:isHomeland() then
		pg.global.showConfirmMsgRaw(pg.getGameString("COMMON_CONFIRM"), pg.getGameString("HOME_SEASON_STATION_GOTO_CONFIRM"), function()
			self:traceStationPumpkin()
		end)

		return
	end

	self:traceStationPumpkin()
end

function HomeSeasonStationBuildCtrl:clearView()
	self:setText(self.view.txtTotalUSDFText, "")
	ClientTextUtils.setText(self.view.txtBasicUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BASIC"), ""))
	ClientTextUtils.setText(self.view.txtBeautyUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BEAUTY"), ""))
	self:setText(self.view.txtPersonalUSDFText, "")
	ClientTextUtils.setText(self.view.txtPersonalBasicUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BASIC"), ""))
	ClientTextUtils.setText(self.view.txtPersonalBeautyUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_STATION_BUILD_BEAUTY"), ""))

	self.totalConstruction = 0
	self.personalConstruction = 0

	self:renderStationStages({})
	self:refreshBigReward(nil)

	if self.view.listPersonalRewardUList then
		self.view.listPersonalRewardUList:SetList({})
	end

	if self.view.listPlayerUList then
		self.view.listPlayerUList:SetList({})
	end

	self.canGotoStationPumpkin = self:canTraceStationPumpkin()

	if self.view.btnGotoUButton then
		self.view.btnGotoUButton.interactable = self.canGotoStationPumpkin
	end

	ClientTextUtils.setText(self.view.txtGotoUSDFText, pg.getGameString("GO_CREATE_HOME"))
end

function HomeSeasonStationBuildCtrl:setText(textComponent, value)
	if textComponent then
		ClientTextUtils.setText(textComponent, tostring(value))
	end
end

function HomeSeasonStationBuildCtrl:getStageProgress(items, endIndex, total, thresholdKey)
	local currentItem = items[endIndex]

	if not currentItem then
		return 0, false
	end

	local currentThreshold = tonumber(currentItem[thresholdKey]) or 0
	local previousThreshold = endIndex > 1 and (tonumber(items[endIndex - 1][thresholdKey]) or 0) or 0

	if currentThreshold <= previousThreshold then
		local reached = currentThreshold <= total

		return reached and 1 or 0, reached
	end

	local progress = (total - previousThreshold) / (currentThreshold - previousThreshold)
	local reached = currentThreshold <= total

	return math.max(0, math.min(1, progress)), reached
end

function HomeSeasonStationBuildCtrl:renderStationStages(items)
	self.view.stationUComponent0:SetActive(items[1] ~= nil)
	self.view.personalUComponent0:SetActive(items[1] ~= nil)

	self.view.stationUProgress0.value = self:getStageProgress(items, 1, self.totalConstruction, "stationThreshold")
	self.view.personalUProgress0.value = self:getStageProgress(items, 1, self.personalConstruction, "personalThreshold")

	for index, stage in ipairs(self.view.stationStages) do
		local data = items[index]

		stage.rewardUComponent:SetActive(data ~= nil)
		stage.stationUComponent:SetActive(data ~= nil)
		stage.personalUComponent:SetActive(data ~= nil)

		stage.rewardUButton.luaClick = nil

		stage.rewardUButton:ClearRedDot()

		local _, stationReached = self:getStageProgress(items, index, self.totalConstruction, "stationThreshold")
		local _, personalReached = self:getStageProgress(items, index, self.personalConstruction, "personalThreshold")
		local stationValue = self:getStageProgress(items, index + 1, self.totalConstruction, "stationThreshold")
		local personalValue = self:getStageProgress(items, index + 1, self.personalConstruction, "personalThreshold")

		stage.stationUProgress.value = stationValue
		stage.personalUProgress.value = personalValue

		stage.stationUComponent:TryChangePage("Progress", 0, true)
		stage.personalUComponent:TryChangePage("Progress", 1, true)
		stage.stationUProgress:TryChangePage("Progress", 0, true)
		stage.personalUProgress:TryChangePage("Progress", 1, true)
		stage.stationUComponent:TryChangePage("Complete", stationReached and 1 or 0, true)
		stage.personalUComponent:TryChangePage("Complete", personalReached and 1 or 0, true)
		stage.stationUProgress:TryChangePage("Complete", stationReached and 1 or 0, true)
		stage.personalUProgress:TryChangePage("Complete", personalReached and 1 or 0, true)
		stage.rewardUComponent:TryChangePage("RewardProgress", stationReached and personalReached and 1 or 0, true)
		ClientTextUtils.setText(stage.stationUSDFText, data and tostring(data.stationThreshold) or "")
		ClientTextUtils.setText(stage.personalUSDFText, data and tostring(data.personalThreshold) or "")

		if data then
			self:renderStationReward(stage.rewardUButton, index - 1, data)
		end
	end
end

function HomeSeasonStationBuildCtrl:focusDefaultStationReward()
	local rewards = self.model:getStationRewards()
	local focusIndex = 1

	for index, reward in ipairs(rewards) do
		if reward.canReceive then
			focusIndex = index

			break
		end
	end

	local stage = self.view.stationStages[focusIndex]
	local button = stage and stage.rewardUButton
	local navMgr = pg.global and pg.global.navMgr

	if button and navMgr then
		navMgr:FocusItem(button)
	end
end

function HomeSeasonStationBuildCtrl:refreshRewardHotkeyFocus()
	local buttons = self.rewardHotkeyButtons

	if not buttons then
		return
	end

	local focused = pg.global.navMgr.CurrentFocusedUContent

	for button in pairs(buttons) do
		button:SetHotkeyForceHidden(button ~= focused)
	end
end

function HomeSeasonStationBuildCtrl:registerRewardHotkey(button, canReceive)
	button:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth)
	button:SetHotkeyActiveOnlyInCurrentItem(true)
	button:SetHotkeyConsoleBar(canReceive and "CONSOLE_BAR_CLAIM" or "CONSOLE_BAR_SELECT", 0)

	self.rewardHotkeyButtons = self.rewardHotkeyButtons or {}
	self.rewardHotkeyButtons[button] = true

	button:SetHotkeyForceHidden(pg.global.navMgr.CurrentFocusedUContent ~= button)
end

function HomeSeasonStationBuildCtrl:renderStationReward(button, index, data)
	button:ClearRedDot()

	local canReceive = data.canReceive or data.stationReached and data.personalReached and not data.hasReceived
	local rewards = LuaUIUtils.getRewardItemByDropId(data.rewardId, data.hasReceived, canReceive, nil, canReceive and function()
		self:onReceiveCombinedReward(data.id)
	end or nil)

	LuaUIUtils.renderRewards(button, 0, rewards[1])

	local itemClick = button.luaClick

	function button.luaClick(navConfirm)
		if navConfirm then
			return
		end

		if itemClick then
			itemClick(false)
		end
	end

	self:registerRewardHotkey(button, canReceive)

	if canReceive then
		local redDotPath = string.format(RedDotConst.RedDotPath.HOME_SEASON_STATION_BUILD_STAGE, tostring(self.model.seasonId), tostring(data.id))

		pg.global.setRedDot(redDotPath, button, true, RedDotConst.RedDotStyle.REWARD)
	end

	button.interactable = true
	button.visualInteractable = true
end

function HomeSeasonStationBuildCtrl:renderPersonalReward(button, index, data)
	button:ClearRedDot()

	local rewardKey = self:getRewardRequestKey(HomeSeasonStationBuildCtrl.REWARD_TYPE_PERSONAL, data.id)
	local canReceive = data.canReceive and not self.rewardRequestPending[rewardKey]

	button.interactable = true
	button.visualInteractable = true

	local objectReference = button:GetComponent("ObjectReference")
	local txtThresholdUSDFText = objectReference:GetRefValue("txtThresholdUSDFText")

	ClientTextUtils.setText(txtThresholdUSDFText, tostring(data.threshold))

	local rewards = LuaUIUtils.getRewardItemByDropId(data.rewardId, data.hasReceived, data.canReceive, nil, canReceive and function()
		self:onReceivePersonalReward(data.id)
	end or nil)

	for rewardIndex = 1, HomeSeasonStationBuildCtrl.PERSONAL_REWARD_ICON_COUNT do
		local rewardButton = objectReference:GetRefValue("reward" .. rewardIndex .. "UButton")
		local rewardData = rewards[rewardIndex]

		rewardButton:SetActive(rewardData ~= nil)

		if rewardData then
			LuaUIUtils.renderRewards(rewardButton, rewardIndex - 1, rewardData)

			local itemClick = rewardButton.luaClick

			function rewardButton.luaClick(navConfirm)
				if navConfirm then
					return
				end

				if itemClick then
					itemClick(false)
				end
			end

			self:registerRewardHotkey(rewardButton, canReceive)

			rewardButton.interactable = true
			rewardButton.visualInteractable = true
		end
	end

	function button.luaClick(navConfirm)
		if navConfirm then
			return
		end

		if canReceive then
			self:onReceivePersonalReward(data.id)

			return
		end

		local rewardButton = objectReference:GetRefValue("reward1UButton")

		if rewardButton and rewardButton.luaClick then
			rewardButton.luaClick(false)
		end
	end

	self:registerRewardHotkey(button, canReceive)
	button:TryChangePage("Lock", data.reached and 0 or 1, true)
	button:TryChangePage("RewardType", data.isBigReward and 1 or 0, true)

	if canReceive then
		local redDotPath = string.format(RedDotConst.RedDotPath.HOME_SEASON_STATION_BUILD_PERSONAL_REWARD, tostring(self.model.seasonId), tostring(data.id))

		pg.global.setRedDot(redDotPath, button, true, RedDotConst.RedDotStyle.REWARD)
	end
end

function HomeSeasonStationBuildCtrl:onReceivePersonalReward(rewardId)
	if not self.model.hasData then
		return
	end

	local rewardKey = self:getRewardRequestKey(HomeSeasonStationBuildCtrl.REWARD_TYPE_PERSONAL, rewardId)

	if self.rewardRequestPending[rewardKey] then
		return
	end

	self.rewardRequestPending[rewardKey] = true

	pg.me:serverMsg("RPC_CS_ReceiveHomeSeasonConstructionReward", rewardId, function(response)
		self:onReceiveRewardResponse(response, rewardKey)
	end)
end

function HomeSeasonStationBuildCtrl:onReceiveCombinedReward(rewardId)
	if not self.model.hasData then
		return
	end

	pg.me:reqReceiveHomeSeasonCombinedReward(rewardId, function(response)
		self:onReceiveRewardResponse(response)
	end)
end

function HomeSeasonStationBuildCtrl:onReceiveRewardResponse(response, rewardKey)
	if Utils.isTable(response) and response.pending then
		return
	end

	local success = response == NoticeDef.SUCCESS

	if Utils.isTable(response) then
		success = response.flag == true
	end

	if rewardKey then
		self.rewardRequestPending[rewardKey] = nil
	end

	if not success then
		pg.global.showBubbleMessage(Utils.isTable(response) and (response.noticeId or NoticeDef.GET_REWARD_FAIL) or response or NoticeDef.GET_REWARD_FAIL)
	end

	if self.view and self.model.hasData then
		self:refreshView(false)
	end
end

function HomeSeasonStationBuildCtrl:refreshMembers()
	local list = self.view and self.view.listPlayerUList

	if not list then
		return
	end

	local members = self.model:getMembers()

	list:SetList(members)

	local missingUids = {}
	local requested = self.requestedMemberNameUids or {}

	self.requestedMemberNameUids = requested

	for _, member in ipairs(members) do
		local uid = tostring(member.uid)

		if not member.hasPlayerName and not requested[uid] then
			requested[uid] = true
			missingUids[#missingUids + 1] = uid
		end
	end

	if #missingUids == 0 then
		return
	end

	local view = self.view
	local sent = pg.game.chat:getBasicPlayerInfoListFromServer(missingUids, function(isSuccess)
		if not isSuccess or not self._isOpen or self.view ~= view or not view.listPlayerUList then
			return
		end

		view.listPlayerUList:SetList(self.model:getMembers())
	end)

	if not sent then
		for _, uid in ipairs(missingUids) do
			requested[uid] = nil
		end
	end
end

function HomeSeasonStationBuildCtrl:renderMemberItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtPlayerNameUSDFText")
	local txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, data.name)
	ClientTextUtils.setText(txtNumUSDFText, tostring(data.contribution))
	button:TryChangePage("Player", data.isSelf and 1 or 0)
end

function HomeSeasonStationBuildCtrl:onDestroy()
	pg.global.navMgr:RemoveLuaFocusCursorMovedListener("HomeSeasonStationBuildRewardHotkey")

	self.rewardHotkeyButtons = nil

	if self.view then
		self.view.btnBackUButton.luaClick = nil
		self.view.btnGoUButton.luaClick = nil

		if self.view.btnGotoUButton then
			self.view.btnGotoUButton.luaClick = nil
		end

		for _, stage in ipairs(self.view.stationStages) do
			stage.rewardUButton.luaClick = nil

			stage.rewardUButton:ClearRedDot()
		end

		if self.view.listPersonalRewardUList then
			self.view.listPersonalRewardUList.luaRenderItem = nil
		end

		if self.view.rewardBigUButton then
			self.view.rewardBigUButton.luaClick = nil

			self.view.rewardBigUButton:ClearRedDot()
		end

		if self.view.listPlayerUList then
			self.view.listPlayerUList.luaRenderItem = nil
		end

		self.view.btnInfoUButton.luaClick = nil
		self.view.btnPersonalInfoUButton.luaRenderTooltip = nil
	end

	UICtrl.onDestroy(self)
end

return HomeSeasonStationBuildCtrl
