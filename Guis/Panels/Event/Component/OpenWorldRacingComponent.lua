-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\OpenWorldRacingComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("OpenWorldRacingComponent")
local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local TimeUtils = require("Common.Utils.TimeUtils")
local Utils = require("Common.Utils.Utils")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local UIConst = require("Const.UIConst")
local EventWorldRacingData = require("Data.event_world_racing_data")
local ShopClassifyData = require("Data.shop_classify_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local NoticeDef = require("Common.NoticeDef")
local RedDotConst = require("Const.RedDotConst")
local AudioConst = require("Const.AudioConst")
local RacingConfigData = require("Data.racing_config_data")
local OpenWorldRacingComponent = Class.LightClass("OpenWorldRacingComponent", EventContainerComponent)
local REWARD_PREVIEW_TEXT_KEY = "OPEN_WORLD_RACING_REWARD_PREVIEW"
local LIMITED_REWARD_TEXT_KEY = "OPEN_WORLD_RACING_LIMITED_REWARD"
local SHOP_TEXT_KEY = "OPEN_WORLD_RACING_SHOP"
local RANKING_TEXT_KEY = "OPEN_WORLD_RACING_RANKING"
local SINGLE_MODE_TEXT_KEY = "OPEN_WORLD_RACING_SINGLE_MODE"
local MULTI_MODE_TEXT_KEY = "OPEN_WORLD_RACING_MULTI_MODE"
local TRACK_ITEM_POOL_TEXT_KEY = "OPEN_WORLD_RACING_TRACK_ITEM_POOL"
local GOTO_TEXT_KEY = "OPEN_WORLD_RACING_GOTO"
local NOT_OPEN_TIME_TEXT_KEY = "MATCHING_OPENTIME"

function OpenWorldRacingComponent:onEnterPlayEvent()
	EventContainerComponent.onEnterPlayEvent(self)

	if self.ctrl:checkUIShow() then
		pg.game.audio:playBgmByLevel("WorldRaceActivity", RacingConfigData.RACE_ACTIVITY_INTERFACE_BGM, AudioConst.BgmPriority.UI)
	end
end

function OpenWorldRacingComponent:onBeforeExitPage()
	pg.game.audio:stopBgmByLevel("WorldRaceActivity")
end

function OpenWorldRacingComponent:onShow()
	if self.enterStage == EventContainerComponent.EnterStage.Visible then
		pg.game.audio:playBgmByLevel("WorldRaceActivity", RacingConfigData.RACE_ACTIVITY_INTERFACE_BGM, AudioConst.BgmPriority.UI)
	end
end

function OpenWorldRacingComponent:onHide()
	pg.game.audio:stopBgmByLevel("WorldRaceActivity")
end

function OpenWorldRacingComponent:onDestroy()
	pg.game.audio:stopBgmByLevel("WorldRaceActivity")
	EventContainerComponent.onDestroy(self)
end

function OpenWorldRacingComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local content = self.refUContainer.content

	if IsNil(content) then
		logger:error("findObjects: container content is nil, url=%s", tostring(self.refUContainer.url))

		return
	end

	local objectReference = content:GetComponent("ObjectReference")

	if not objectReference and self.transform.childCount > 0 then
		objectReference = self.transform:GetChild(0):GetComponent("ObjectReference")
	end

	if not objectReference then
		logger:error("findObjects: ObjectReference not found, go=%s url=%s childCount=%s", content.gameObject.name, tostring(self.refUContainer.url), tostring(self.transform.childCount))

		self.refContainersLoaded = false
		self.listenerAdded = false

		return
	end

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.btnSingleUButton = objectReference:GetRefValue("btnSingleUButton")
	self.btnMultipleUButton = objectReference:GetRefValue("btnMultipleUButton")
	self.btnJumpUButton = objectReference:GetRefValue("btnJumpUButton")
	self.btnGotoUButton = objectReference:GetRefValue("btnGotoUButton")
	self.eventTitleUContainer = objectReference:GetRefValue("eventTitleUContainer")
	self.btnRewardUButton = objectReference:GetRefValue("btnRewardUButton")
	self.btnRankingUButton = objectReference:GetRefValue("btnRankingUButton")
	self.btnShopUButton = objectReference:GetRefValue("btnShopUButton")

	if self.btnShopUButton then
		local shopObjectReference = self.btnShopUButton:GetComponent("ObjectReference")

		self.shopButtonText = shopObjectReference:GetRefValue("txtNameUBaseText")
	end

	self.singleModeText = objectReference:GetRefValue("btnSingleTxtNameUBaseText")
	self.multiModeText = objectReference:GetRefValue("btnMultipleTxtNameUBaseText")
	self.multiTimeText = objectReference:GetRefValue("btnMultipleTimeUBaseText")
	self.notOpenTimeText = objectReference:GetRefValue("notOpenTimeUBaseText")
	self.jumpText = objectReference:GetRefValue("btnJumpTxtNameUBaseText")
	self.gotoText = objectReference:GetRefValue("btnGotoTxtNameUBaseText")
	self.rewardButtonText = objectReference:GetRefValue("btnRewardTxtNameUBaseText")
	self.rankingButtonText = objectReference:GetRefValue("btnRankingTxtNameUBaseText")
	self.rewardPreviewText = objectReference:GetRefValue("txtRewardPreviewUBaseText")
	self.rewardListUList = objectReference:GetRefValue("listRewardUList")
	self.lockUWidget = objectReference:GetRefValue("lockUWidget")
	self.lockText = objectReference:GetRefValue("lockTxtLockUBaseText")
end

function OpenWorldRacingComponent:addListener()
	if self.btnSingleUButton then
		function self.btnSingleUButton.luaClick()
			self:setSelectedMode(WorldRaceDungeonConst.MODE.SINGLE)
		end
	end

	if self.btnMultipleUButton then
		function self.btnMultipleUButton.luaClick()
			self:setSelectedMode(WorldRaceDungeonConst.MODE.MULTI)
		end
	end

	if self.btnGotoUButton then
		function self.btnGotoUButton.luaClick()
			self:openTrackPanel()
		end
	end

	if self.btnJumpUButton then
		function self.btnJumpUButton.luaClick()
			pg.global.ui:open(UIConst.UI_ID_WORLD_RACING_PROP_DETAILS, {
				mode = self.selectedMode
			})
		end
	end

	if self.btnRewardUButton then
		function self.btnRewardUButton.luaClick()
			pg.global.ui:open(UIConst.UI_ID_WORLD_RACING_LIMITED_REWARD, {
				eventId = self.eventId
			})
		end
	end

	if self.btnRankingUButton then
		function self.btnRankingUButton.luaClick()
			pg.global.ui:open(UIConst.UI_ID_RANK_BASE, {
				rankId = WorldRaceDungeonConst.Rank.rankId
			})
		end
	end

	if self.btnShopUButton then
		function self.btnShopUButton.luaClick()
			self:openShop()
		end
	end

	if self.rewardListUList then
		function self.rewardListUList.luaRenderItem(button, index, data)
			LuaUIUtils.renderRewards(button, index, data)
		end
	end
end

function OpenWorldRacingComponent:onBeforeRefreshPage()
	EventContainerComponent.onBeforeRefreshPage(self)

	self.is_rank_block = true
	self.activityConfig = EventWorldRacingData[self.eventPhase]
	self.selectedMode = self.selectedMode or WorldRaceDungeonConst.MODE.SINGLE
end

function OpenWorldRacingComponent:refreshPage()
	if not self.activityConfig then
		logger:error("refreshPage: config not found, phase=%s", tostring(self.eventPhase))

		return
	end

	if self.singleModeText then
		ClientTextUtils.setText(self.singleModeText, pg.getGameString(SINGLE_MODE_TEXT_KEY))
	end

	if self.multiModeText then
		ClientTextUtils.setText(self.multiModeText, pg.getGameString(MULTI_MODE_TEXT_KEY))
	end

	if self.multiTimeText then
		local startTimeText, endTimeText = ClientActivityUtils.getWorldRaceMultiDailyTimeTexts(self.activityConfig)

		if not startTimeText then
			return
		end

		ClientTextUtils.setText(self.multiTimeText, string.format("%s~%s", startTimeText, endTimeText))
	end

	if self.jumpText then
		ClientTextUtils.setText(self.jumpText, pg.getGameString(TRACK_ITEM_POOL_TEXT_KEY))
	end

	if self.gotoText then
		ClientTextUtils.setText(self.gotoText, pg.getGameString(GOTO_TEXT_KEY))
	end

	if self.rewardPreviewText then
		ClientTextUtils.setText(self.rewardPreviewText, pg.getGameString(REWARD_PREVIEW_TEXT_KEY))
	end

	if self.rewardButtonText then
		ClientTextUtils.setText(self.rewardButtonText, pg.getGameString(LIMITED_REWARD_TEXT_KEY))
	end

	if self.rankingButtonText then
		ClientTextUtils.setText(self.rankingButtonText, pg.getGameString(RANKING_TEXT_KEY))
	end

	if self.btnShopUButton then
		self.btnShopUButton.gameObject:SetActiveEx(true)
		ClientTextUtils.setText(self.shopButtonText, pg.getGameString(SHOP_TEXT_KEY))
	end

	self:setSelectedMode(self.selectedMode)
	self:refreshRedDotState()
end

function OpenWorldRacingComponent:refreshRedDotState()
	if not self:checkContentLoaded() then
		return
	end

	pg.global.setPreViewRedDot(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_SHOP, self.eventId), self.btnShopUButton, function()
		return ClientActivityUtils.getWorldRaceShopNewRedDotStyle(self.eventId)
	end)

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_REWARD, self.eventId)

	pg.global.setPreViewRedDot(treePath, self.btnRewardUButton, function()
		return ClientActivityUtils.getWorldRaceRewardRedDotStyle(self.eventId)
	end)
	pg.global.setPreViewRedDot(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_MODE_NEW, self.eventId, WorldRaceDungeonConst.MODE.SINGLE), self.btnSingleUButton, function()
		return ClientActivityUtils.getWorldRaceTrackNewRedDotStyle(self.eventId, WorldRaceDungeonConst.MODE.SINGLE)
	end)
	pg.global.setPreViewRedDot(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_MODE_NEW, self.eventId, WorldRaceDungeonConst.MODE.MULTI), self.btnMultipleUButton, function()
		return ClientActivityUtils.getWorldRaceTrackNewRedDotStyle(self.eventId, WorldRaceDungeonConst.MODE.MULTI)
	end)
end

function OpenWorldRacingComponent:isSelectedModeOpen()
	if ActivityUtils.getForceOprActivityOpen(self.eventId) == true then
		return true
	end

	if self.selectedMode ~= WorldRaceDungeonConst.MODE.MULTI then
		return true
	end

	local timeRange = self.activityConfig and self.activityConfig.multiDailyStartTime

	if not timeRange then
		logger:error("isSelectedModeOpen: invalid multi daily time range, phase=%s", tostring(self.eventPhase))

		return false
	end

	local openTime = timeRange[1]
	local closeTime = timeRange[2]

	if type(openTime) ~= "string" or openTime == "" or type(closeTime) ~= "string" or closeTime == "" then
		logger:error("isSelectedModeOpen: invalid multi daily time range, phase=%s", tostring(self.eventPhase))

		return false
	end

	local openTimestamp = TimeUtils.stringToAreaTimestamp(openTime)
	local closeTimestamp = TimeUtils.stringToAreaTimestamp(closeTime)

	if not openTimestamp or not closeTimestamp then
		logger:error("isSelectedModeOpen: failed to parse multi daily time range, phase=%s start=%s end=%s", tostring(self.eventPhase), openTime, closeTime)

		return false
	end

	return TimeUtils.isInRangeTimestamp(openTimestamp, closeTimestamp)
end

function OpenWorldRacingComponent:refreshModeOpenState()
	local conditionOpen, conditionId = ActivityUtils.getOprActivityOpenCond(self.eventId)

	if not conditionId then
		return false
	end

	if not conditionOpen then
		local conditionText = ClientActivityUtils.getWorldRaceOpenConditionText(conditionId)

		if not conditionText then
			return false
		end

		ClientTextUtils.setText(self.lockText, conditionText)
	end

	self.lockUWidget:SetActive(not conditionOpen)

	local activity = ClientActivityUtils.getWorldRaceActivity()
	local canBrowse = conditionOpen and ActivityUtils.activityBaseCheck(activity) == NoticeDef.SUCCESS and activity.activityBase.activityId == self.eventId
	local isOpen = self:isSelectedModeOpen()

	if self.btnGotoUButton then
		self.btnGotoUButton.interactable = canBrowse
		self.btnGotoUButton.visualInteractable = canBrowse

		self.btnGotoUButton:TryChangePage("button", canBrowse and 0 or 4)
		self.btnGotoUButton.gameObject:SetActiveEx(conditionOpen)
	end

	if self.notOpenTimeText then
		ClientTextUtils.setText(self.notOpenTimeText, pg.getGameString(NOT_OPEN_TIME_TEXT_KEY))
		self.notOpenTimeText.gameObject:SetActiveEx(self.selectedMode == WorldRaceDungeonConst.MODE.MULTI and not isOpen)
	end

	return canBrowse
end

function OpenWorldRacingComponent:onActivityDayUpdated()
	if self:checkContentLoaded() then
		self:refreshModeOpenState()
	end
end

function OpenWorldRacingComponent:refreshEventTitle()
	local eventTimeConfig = Utils.getEventTimeConfig(self.eventId)
	local isMulti = self.selectedMode == WorldRaceDungeonConst.MODE.MULTI
	local titleId = isMulti and self.activityConfig.multiTitle or self.activityConfig.singleTitle
	local descId = isMulti and self.activityConfig.multiDesc or self.activityConfig.singleDesc
	local raceRule = self.activityConfig.raceRule and pg.getLocalizationText(self.activityConfig.raceRule) or nil

	self:setEventTitle(self.eventTitleUContainer, eventTimeConfig and eventTimeConfig.tabEndDayTime, pg.getLocalizationText(titleId), nil, raceRule, descId and pg.getLocalizationText(descId) or nil)
end

function OpenWorldRacingComponent:setSelectedMode(mode)
	if mode ~= WorldRaceDungeonConst.MODE.SINGLE and mode ~= WorldRaceDungeonConst.MODE.MULTI then
		return
	end

	self.rootUComponent:TryChangePage("State", mode == WorldRaceDungeonConst.MODE.MULTI and 1 or 0)

	self.selectedMode = mode

	if self.btnSingleUButton then
		self.btnSingleUButton:TryChangePage("State", mode == WorldRaceDungeonConst.MODE.SINGLE and 1 or 0)
	end

	if self.btnMultipleUButton then
		self.btnMultipleUButton:TryChangePage("State", mode == WorldRaceDungeonConst.MODE.MULTI and 1 or 0)
	end

	if self.btnJumpUButton then
		self.btnJumpUButton.gameObject:SetActiveEx(true)
	end

	if self.btnRankingUButton then
		self.btnRankingUButton.gameObject:SetActiveEx(not self.is_rank_block and mode == WorldRaceDungeonConst.MODE.SINGLE)
	end

	self:refreshEventTitle()
	self:refreshRewardList()
	self:refreshModeOpenState()
end

function OpenWorldRacingComponent:refreshRewardList()
	if not self.rewardListUList or not self.activityConfig then
		return
	end

	local awardId = self.selectedMode == WorldRaceDungeonConst.MODE.MULTI and self.activityConfig.multiAwardId or self.activityConfig.singleAwardId

	self.rewardListUList:SetList(awardId and LuaUIUtils.getRewardItemByDropId(awardId) or {})
end

function OpenWorldRacingComponent:openShop()
	if LuaUIUtils.checkFuncTemporaryDisable(UIConst.UI_ID_SHOP_MAIN) then
		return
	end

	local shopId = self.activityConfig and self.activityConfig.shopID

	if not shopId or shopId == 0 or not ShopClassifyData[shopId] then
		logger:error("openShop: table=event_world_racing_data, phase=%s, field=shopID, shop_classify_data[%s] not found", tostring(self.eventPhase), tostring(shopId))

		return
	end

	pg.global.ui:open(UIConst.UI_ID_SHOP_MAIN, {
		shopTags = {
			shopId
		}
	})
end

function OpenWorldRacingComponent:openTrackPanel()
	if not self:refreshModeOpenState() then
		return
	end

	pg.global.ui:open(UIConst.UI_ID_WORLD_RACING_MAP, {
		eventId = self.eventId,
		eventPhase = self.eventPhase,
		mode = self.selectedMode
	})
end

return OpenWorldRacingComponent
