-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\EventCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("EventCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local ActivityConst = require("Common.Const.ActivityConst")
local ClientConst = require("Const.ClientConst")
local RedDotConst = require("Const.RedDotConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local Const = require("Common.Const.Const")
local UICtrl = require("Guis.UICtrl")
local PetSaveRootComponent = require("Guis.Panels.Event.Component.PetSaveRootComponent")
local WeekWishComponent = require("Guis.Panels.Event.Component.WeekWishComponent")
local WeekCatchComponent = require("Guis.Panels.Event.Component.WeekCatchComponent")
local StarWishComponent = require("Guis.Panels.Event.Component.StarWishComponent")
local DailyPuppetResearchComponent = require("Guis.Panels.Event.Component.DailyPuppetResearchComponent")
local PhotoSurveyComponent = require("Guis.Panels.Event.Component.PhotoSurveyComponent")
local OfficialGroupComponent = require("Guis.Panels.Event.Component.OfficialGroupComponent")
local CatchRogueComponent = require("Guis.Panels.Event.Component.CatchRogueComponent")
local VitalityContestComponent = require("Guis.Panels.Event.Component.VitalityContestComponent")
local EcologyTraceComponent = require("Guis.Panels.Event.Component.EcologyTraceComponent")
local ArkCarnComponent = require("Guis.Panels.Event.Component.ArkCarnComponent")
local AreaActivityComponent = require("Guis.Panels.Event.Component.AreaActivityComponent")
local ReunionTrainingComponent = require("Guis.Panels.Event.Component.ReunionTrainingComponent")
local SignBaseComponent = require("Guis.Panels.Event.Component.SignBaseComponent")
local EventCommonGuideComponent = require("Guis.Panels.Event.Component.EventCommonGuideComponent")
local PaidWipeTestComponent = require("Guis.Panels.Event.Component.PaidWipeTestComponent")
local PetDispatchHomeComponent = require("Guis.Panels.Event.Component.PetDispatchHomeComponent")
local FirstTopupComponent = require("Guis.Panels.Event.Component.FirstTopupComponent")
local CrossPlatformComponent = require("Guis.Panels.Event.Component.CrossPlatformComponent")
local HalloweenComponent = require("Guis.Panels.Event.Component.HalloweenComponent")
local RainbowPhotoComponent = require("Guis.Panels.Event.Component.RainbowPhotoComponent")
local CollaborateComponent = require("Guis.Panels.Event.Component.CollaborateComponent")
local ChristmasComponent = require("Guis.Panels.Event.Component.ChristmasComponent")
local GameEventData = require("Data.game_event_data")
local GameEventTypeData = require("Data.game_event_type_data")
local PetSaveManualData = require("Data.event_petsave_manual_data")
local EventConst = require("Common.Const.EventConst")
local UIConst = require("Const.UIConst")
local LeylineTreeUpComponent = require("Guis.Panels.Event.Component.LeylineTreeUpComponent")
local GrowGiftComponent = require("Guis.Panels.Event.Component.GrowGiftComponent")
local LittleFireFestivalComponent = require("Guis.Panels.Event.Component.LittleFireFestivalComponent")
local BindAccountComponent = require("Guis.Panels.Event.Component.BindAccountComponent")
local FishingCaptureActivityComponent = require("Guis.Panels.Event.Component.FishingCaptureActivityComponent")
local FishingCaptureReturnComponent = require("Guis.Panels.Event.Component.FishingCaptureReturnComponent")
local OpenWorldRacingComponent = require("Guis.Panels.Event.Component.OpenWorldRacingComponent")
local ReturnComponent = require("Guis.Panels.Event.Component.ReturnComponent")
local TotalSpentComponent = require("Guis.Panels.Event.Component.TotalSpentComponent")
local BlackFridayComponent = require("Guis.Panels.Event.Component.BlackFridayComponent")
local Utils = require("Common.Utils.Utils")
local EventCtrl = Class.LightClass("EventCtrl", UICtrl)

function EventCtrl:getManagedBlurEffect()
	return self.view and self.view.bgBlurUIBlurEffect
end

EventCtrl.messages = {
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
		"onRefreshCurPage",
		true
	},
	[MessageName.PLAYER_ONTELEPORT] = {
		"onPlayerTeleport",
		true
	},
	[MessageName.EVENT_GET_VITALITY_REWARD] = {
		"onGetVitalityReward",
		true
	},
	[MessageName.EVENT_PETSAVE_CHANGE] = {
		"onPetSaveChange",
		true
	},
	[MessageName.EVENT_REFRESH_TAB_LIST] = {
		"onRefreshTabList",
		true
	},
	[MessageName.UI_ON_CLOSE] = {
		"onUIClose",
		true
	},
	[MessageName.EVENT_VOTE_PET_REFRESH] = {
		"onVotePetRefresh",
		true
	},
	[MessageName.EVENT_VOTE_INFO_PULL] = {
		"onVoteInfoPull",
		true
	},
	[MessageName.EVENT_REFRESH_REDDOT] = {
		"onEventRedDotRefresh",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onMoneyChanged",
		true
	},
	[MessageName.EVENT_TASK_STATE_CHANGE] = {
		"onTaskStageChanged",
		true
	},
	[MessageName.LITTLE_FIRE_PERSON_CHANGE] = {
		"onLittleFirePersonChanged",
		true
	},
	[MessageName.EVENT_MYSTERIOUS_MERCHANT_REFRESH] = {
		"onMysteriousMerchantRefresh",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"onActivityDayUpdated",
		true
	},
	[MessageName.CAFE_GATHERING_DAILY_CHANGED] = {
		"onTeaPartyRedDotRefresh",
		true
	},
	[MessageName.COMMON_SWITCH_STATE_CHANGED] = {
		"onRefreshTabList",
		true
	},
	[MessageName.PLAYER_LEVEL_CHANGE] = {
		"onRefreshTabList",
		true
	},
	[MessageName.PLAYER_TITLE_CHANGE] = {
		"onRefreshTabList",
		true
	}
}
EventCtrl.EventTypeInfo = {
	[ActivityConst.EventType.PetSave] = {
		container = "petSaveUContainer",
		cls = PetSaveRootComponent
	},
	[ActivityConst.EventType.WeekWish] = {
		container = "prayersUContainer",
		cls = WeekWishComponent
	},
	[ActivityConst.EventType.PuppetCatch] = {
		container = "dailySurveyUContainer",
		cls = DailyPuppetResearchComponent
	},
	[ActivityConst.EventType.PuppetPhoto] = {
		container = "morphologicalSurveyUContainer",
		cls = PhotoSurveyComponent
	},
	[ActivityConst.EventType.OfficialGroup] = {
		container = "officialGroupUContainer",
		cls = OfficialGroupComponent
	},
	[ActivityConst.EventType.CatchRogue] = {
		container = "catchPetUContainer",
		cls = CatchRogueComponent
	},
	[ActivityConst.EventType.EnergyMatch] = {
		container = "vitalityContestUContainer",
		cls = VitalityContestComponent
	},
	[ActivityConst.EventType.EcologyTrace] = {
		container = "ecologicalTraceabilityUContainer",
		cls = EcologyTraceComponent
	},
	[ActivityConst.EventType.ArkCarn] = {
		container = "arkPartyUContainer",
		cls = ArkCarnComponent
	},
	[ActivityConst.EventType.AreaActivity] = {
		container = "waterAreaUContainer",
		cls = AreaActivityComponent
	},
	[ActivityConst.EventType.JourneyTrial] = {
		container = "reunionTrainingUContainer",
		cls = ReunionTrainingComponent
	},
	[ActivityConst.EventType.PetDispatch] = {
		container = "themeMonthUContainer",
		cls = PetDispatchHomeComponent
	},
	[ActivityConst.EventType.RechargeRebate] = {
		container = "paidWipeTestUContainer",
		cls = PaidWipeTestComponent
	},
	[ActivityConst.EventType.LeylineTreeUp] = {
		container = "leylinesTreeUContainer",
		cls = LeylineTreeUpComponent
	},
	[ActivityConst.EventType.GrowthGift] = {
		container = "growthGiftUContainer",
		cls = GrowGiftComponent
	},
	[ActivityConst.EventType.LittleFirePerson] = {
		container = "littleFireFestivalUContainer",
		cls = LittleFireFestivalComponent
	},
	[ActivityConst.EventType.BindAccount] = {
		container = "bindAccountUContainer",
		cls = BindAccountComponent
	},
	[ActivityConst.EventType.FirstTopup] = {
		container = "firstTopupUContainer",
		cls = FirstTopupComponent
	},
	[ActivityConst.EventType.CrossPlatform] = {
		container = "crossPlatformUContainer",
		cls = CrossPlatformComponent
	},
	[ActivityConst.EventType.FishingCapture] = {
		container = "bossCatchUContainer",
		cls = FishingCaptureActivityComponent
	},
	[ActivityConst.EventType.FishingCaptureReturn] = {
		container = "fishingCaptureReturnUContainer",
		cls = FishingCaptureReturnComponent
	},
	[ActivityConst.EventType.OpenWorldRacing] = {
		container = "openWorldRacingUContainer",
		cls = OpenWorldRacingComponent
	},
	[ActivityConst.EventType.Halloween] = {
		container = "halloweenUContainer",
		cls = HalloweenComponent
	},
	[ActivityConst.EventType.RainbowPhoto] = {
		container = "petPhotoUContainer",
		cls = RainbowPhotoComponent
	},
	[ActivityConst.EventType.Collaborate] = {
		container = "collaborateUContainer",
		cls = CollaborateComponent
	},
	[ActivityConst.EventType.Return] = {
		container = "returnUContainer",
		cls = ReturnComponent
	},
	[ActivityConst.EventType.WeekCatch] = {
		container = "weekCatchUContainer",
		cls = WeekCatchComponent
	},
	[ActivityConst.EventType.StarWish] = {
		container = "dressUpUContainer",
		cls = StarWishComponent
	},
	[ActivityConst.EventType.TotalSpent] = {
		container = "rechargeUContainer",
		cls = TotalSpentComponent
	},
	[ActivityConst.EventType.BlackFriday] = {
		container = "blackFridayUContainer",
		cls = BlackFridayComponent
	},
	[ActivityConst.EventType.Christmas] = {
		container = "guessingGamePageUContainer",
		cls = ChristmasComponent
	}
}
EventCtrl.UI_CLOSE_ID_WHITE_LIST = {
	[UIConst.UI_ID_APPEARANCE_V2] = true,
	[UIConst.UI_ID_PETEVENT_SETTLEMENT] = true,
	[UIConst.UI_ID_PETEVENT_PETCHOICE] = true,
	[UIConst.UI_ID_PET_ACCESSORY_PRESET] = true,
	[UIConst.UI_ID_ALBUM_SINGLE_PHOTO] = true,
	[UIConst.UI_ID_SHOP_MAIN] = true,
	[UIConst.UI_ID_APPEARANCE_PREVIEW] = true,
	[UIConst.UI_ID_EVENT_PHOTO_RECOGNIZE] = true
}

function EventCtrl:hasActiveTab(tabType)
	local tabList = self.model:getTabList(tabType)

	return #tabList > 0
end

function EventCtrl:getOtherTabType(tabType)
	return tabType == UIConst.EVENT_TAB_TYPE.ACTIVITY and UIConst.EVENT_TAB_TYPE.DAILY or UIConst.EVENT_TAB_TYPE.ACTIVITY
end

function EventCtrl:activateTab(tabType)
	self.eventHistory = {}
	self.curTabType = tabType

	self:refreshTabList()
end

function EventCtrl:checkCanOpen(showNotice, info)
	if not UICtrl.checkCanOpen(self, showNotice, info) then
		return false
	end

	if Utils.isTable(info) and (info.eventType or info.id) then
		local eventId = self.model:getEventIdByOpenInfo(info)

		if not self.model:getEventPageData(eventId) then
			pg.global.showBubbleMessageRaw(pg.getGameString("ACTIVITY_NOT_OPEN"))

			return false
		end

		return true
	end

	if not self:hasActiveTab(UIConst.EVENT_TAB_TYPE.ACTIVITY) and not self:hasActiveTab(UIConst.EVENT_TAB_TYPE.DAILY) then
		pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_CENTER_NO_ACTIVITY"))

		return false
	end

	return true
end

function EventCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
	self:initializeManagedBlur()

	self.createdEventContainers = {}
	self.eventTitleLoads = {}

	self:addComponents()

	self.cacheEventIds = {}
	self.eventHistory = {}

	self:initTrackInfo()
end

function EventCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:refreshByOpenInfo(info)
end

function EventCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function EventCtrl:refreshConsoleBarState()
	local navManager = CS.XGUI.Navigation.NavManager.Instance

	if navManager then
		local isCanCheck = false
		local isCanGet = false
		local isCanGoto = false
		local isLookItemVisible = false
		local groupName = navManager.CurrentFocusedGroupName
		local eventType = self.curComponent and self.curComponent.eventType
		local isSuperstar = eventType == ActivityConst.EventType.StarPlanGuidePage
		local isSelectVisible = groupName == "ListReward"

		if eventType == ActivityConst.EventType.GrowthGift or eventType == ActivityConst.EventType.SignNewbie then
			isSelectVisible = false
		elseif eventType == ActivityConst.EventType.SignVersion then
			local signPage = self.curComponent and self.curComponent.showPage

			if signPage and signPage.focusOnReward then
				local canGet = signPage.isCurrentItemCanGet and signPage:isCurrentItemCanGet() or false

				isSelectVisible = false
				isCanGet = canGet
				isCanCheck = not isCanGet
			else
				local canGet = isSelectVisible and signPage and signPage.isCurrentItemCanGet and signPage:isCurrentItemCanGet() or false

				isSelectVisible = isSelectVisible and not canGet
				isCanGet = canGet
			end
		elseif eventType == ActivityConst.EventType.LongTermSign then
			local signPage = self.curComponent.showPage

			isSelectVisible = false
			isCanGet = signPage and signPage.isCurrentItemCanGet and signPage:isCurrentItemCanGet() or false
			isCanCheck = not isCanGet
		elseif eventType == ActivityConst.EventType.OfficialGroup then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.AreaActivity then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.FirstTopup then
			local focusOnReward = self.curComponent.focusOnReward and self.curComponent:focusOnReward()

			isCanCheck = focusOnReward ~= true
		elseif eventType == ActivityConst.EventType.CrossPlatform then
			local isCurrentTaskCanReceive = self.curComponent.isCurrentTaskCanReceive and self.curComponent:isCurrentTaskCanReceive()

			isCanGet = isCurrentTaskCanReceive == true
		elseif eventType == ActivityConst.EventType.FishingCapture then
			isSelectVisible = self.curComponent:isSelectActionFocused()
		elseif eventType == ActivityConst.EventType.PetDispatch then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.PuppetPhoto then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.BlackFriday then
			isCanGet = self.curComponent:isClaimActionFocused()
			isSelectVisible = not isCanGet
		elseif eventType == ActivityConst.EventType.RainbowPhoto or eventType == ActivityConst.EventType.TotalSpent then
			isSelectVisible = false
			isCanGet, isCanCheck = self.curComponent:getConsoleBarState()
		elseif eventType == ActivityConst.EventType.WeekCatch then
			isCanGet, isCanGoto, isSelectVisible, isLookItemVisible = self.curComponent:getConsoleBarState()
		elseif eventType == ActivityConst.EventType.StarWish then
			isSelectVisible = false

			local row = self.curComponent:getFocusedReward()

			if row and row.reward then
				isCanGet = row.statePage == 2
				isCanCheck = not isCanGet
			end
		elseif eventType == ActivityConst.EventType.EnergyMatch then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.Creator then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.Return then
			isSelectVisible = true
		elseif eventType == ActivityConst.EventType.Christmas then
			isSelectVisible = true
		end

		local isRuleVisible = true

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_Select", isSelectVisible, true)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_Rule", isRuleVisible, true)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_Check", isCanCheck, true)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_Get", isCanGet, true)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_Goto", isCanGoto, true)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Event_LookItem", isLookItemVisible, true)
	end
end

function EventCtrl:refreshByOpenInfo(info)
	local sourceEventId = self.curEventId

	self:refreshPage(info)

	if sourceEventId and Utils.isTable(info) and (info.id or info.eventType) and self.curEventId ~= sourceEventId then
		table.insert(self.eventHistory, sourceEventId)
	end
end

function EventCtrl:openEvent(eventId)
	if self:checkUIClosing() then
		return false
	end

	local sourceEventId = self.curEventId

	if not self:showEventPage(eventId) then
		return false
	end

	if sourceEventId and sourceEventId ~= eventId then
		table.insert(self.eventHistory, sourceEventId)
	end

	self:refreshTabList(false)

	return true
end

function EventCtrl:closePanel()
	while self.eventHistory and #self.eventHistory > 0 do
		local eventId = table.remove(self.eventHistory)

		if self.model:getEventPageData(eventId) and self:showEventPage(eventId, true) then
			self:refreshTabList(false)

			return
		end
	end

	UICtrl.closePanel(self)
end

function EventCtrl:initTrackInfo()
	self._curEventTrackInfo = nil

	for eventId, data in pairs(GameEventData) do
		if ClientActivityUtils.isEventOpen(eventId) then
			local trackInfo = self.model:getTrackInfo(eventId, data.eventType)

			if trackInfo and trackInfo.hasTrack then
				self._curEventTrackInfo = {
					eventId = eventId,
					markStaticId = trackInfo.markStaticId
				}

				break
			end
		end
	end
end

function EventCtrl:addListener()
	function self.view.backUButton.luaClick()
		self:closePanel()
	end

	function self.view.tab1UButton.luaClick()
		local tabType = UIConst.EVENT_TAB_TYPE.ACTIVITY

		if self.curTabType == tabType then
			return
		end

		if not self:hasActiveTab(tabType) then
			pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_CENTER_NO_ACTIVITY"))

			local otherType = self:getOtherTabType(tabType)

			if self:hasActiveTab(otherType) then
				self:activateTab(otherType)
			end

			return
		end

		self:activateTab(tabType)
	end

	function self.view.tab2UButton.luaClick()
		local tabType = UIConst.EVENT_TAB_TYPE.DAILY

		if self.curTabType == tabType then
			return
		end

		if not self:hasActiveTab(tabType) then
			pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_CENTER_NO_ACTIVITY"))

			return
		end

		self:activateTab(tabType)
	end

	function self.view.tabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local contentUBaseText = objectReference:GetRefValue("contentUBaseText")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local iconUpUContainer = objectReference:GetRefValue("iconUpUContainer")

		self:setTabImg(iconUImage, contentUBaseText, data)
		self:setTabTag(iconUpUContainer, data)

		local treePath = string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, data.id)

		pg.global.setPreViewRedDot(treePath, button, function()
			if data.isShow then
				return ClientActivityUtils.getEventRedDotStyle(nil, data.id)
			else
				return RedDotConst.RedDotStyle.NONE
			end
		end)
	end

	function self.view.listCurrencyUList.luaRenderItem(button, index, data)
		self:onRefreshCurrencyItem(button, index, data)
	end

	function self.view.tabUList.luaClick(button, data)
		if self:showEventPage(data.id) then
			self.eventHistory = {}
		end
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.EVENT_TAB1, self.view.tab1UButton, function()
		return ClientActivityUtils.getEventRedDotStyle(UIConst.EVENT_TAB_TYPE.ACTIVITY)
	end)
	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.EVENT_TAB2, self.view.tab2UButton, function()
		return ClientActivityUtils.getEventRedDotStyle(UIConst.EVENT_TAB_TYPE.DAILY)
	end)

	function self.removeMapMarkTrace(spawnerId)
		self:onMapMarkTraceRemove(spawnerId)
	end

	pg.global.eventEmitter:addEventListener(EventConst.ON_MAP_MARK_TRACE_REMOVE, self.removeMapMarkTrace)

	if pg.global.navMgr then
		self:addNavFocusListener(function()
			self:refreshConsoleBarState()
		end, "EventConsoleBar")
	end
end

function EventCtrl:setTabImg(icon, tex, data)
	if data.eventType == ActivityConst.EventType.PetSave then
		local curWeekCfg = self.model:checkPetSaveCurWeekCfg()

		if curWeekCfg then
			ClientTextUtils.setText(tex, pg.getLocalizationText(curWeekCfg.taskName))
			self:setImage(icon, curWeekCfg.iconResId)
		end

		return
	end

	ClientTextUtils.setText(tex, pg.getLocalizationText(data.text))
	self:setImage(icon, data.icon)
end

function EventCtrl:setTabTag(iconUpUContainer, data)
	if IsNil(iconUpUContainer) then
		return
	end

	local eventTypeData = GameEventTypeData[data.eventType]
	local showTag = eventTypeData.tagText ~= nil
	local tagName = pg.getLocalizationText(eventTypeData.tagText)
	local showIconUp = data.showIconUp

	if showIconUp then
		tagName = pg.getGameString("UP_EVENT_TIP")
	end

	iconUpUContainer:SetActive(showTag or data.showIconUp)

	if not showTag and not showIconUp then
		return
	end

	local eventId, eventType = data.id, data.eventType

	iconUpUContainer:LoadDefaultUrlManually(function(obj)
		if self:checkUIClosing() or IsNil(obj) then
			return
		end

		local objectReference = obj:GetComponent("ObjectReference")

		if IsNil(objectReference) then
			return
		end

		local upUImage = objectReference:GetRefValue("upUImage")

		if NotNil(upUImage) then
			upUImage:SetActive(showIconUp)
		end

		local tagText = objectReference:GetRefValue("txtNameUBaseText") or objectReference:GetRefValue("txtNameUSDFText")

		if NotNil(tagText) then
			ClientTextUtils.setText(tagText, tagName)
		end
	end)
end

function EventCtrl:onDestroy()
	self:setPageBgm(nil)
	self:cancelPendingEventTitles()
	UICtrl.onDestroy(self)

	self.curComponent = nil
	self.curEventId = nil
	self.eventHistory = nil
	self.tabListVisible = nil
	self.cacheEventIds = nil
	self.curTabList = nil

	self:removeComponents()

	local tips = pg.global.ui.tips

	if tips and tips.dispatcher then
		tips.dispatcher:tryNext()
	end

	if self.removeMapMarkTrace then
		pg.global.eventEmitter:removeEventListener(EventConst.ON_MAP_MARK_TRACE_REMOVE, self.removeMapMarkTrace)
	end
end

function EventCtrl:onShow()
	return
end

function EventCtrl:onHide()
	return
end

function EventCtrl:getEventComponent(data)
	local eventTypeInfo = EventCtrl.EventTypeInfo[data.eventType]
	local container, componentClass

	if eventTypeInfo then
		container, componentClass = eventTypeInfo.container, eventTypeInfo.cls

		if data.eventType == ActivityConst.EventType.LittleFirePerson and data.container and data.container ~= "" then
			container = data.container
		end
	elseif data.guideId then
		container, componentClass = "commonGuideUContainer", EventCommonGuideComponent
	elseif data.container then
		container, componentClass = data.container, SignBaseComponent
	end

	if not container or not self.view[container] then
		logger:error("活动页面组件未注册或缺少预制体引用，eventId=%s eventType=%s container=%s", data.id, data.eventType, tostring(container))

		return
	end

	if not self[container] then
		self[container] = componentClass.new(self, self.view[container], data.id)
		self.createdEventContainers[container] = true
	end

	return self[container]
end

function EventCtrl:addComponents()
	for eventType, data in pairs(GameEventTypeData) do
		if data.tabType < UIConst.EVENT_TAB_TYPE.SCHOOL_GUIDE then
			local eventId = self.model:getEventIdByEventType(eventType)
			local pageData = self.model:getEventPageData(eventId)

			if pageData then
				self:getEventComponent(pageData)
			end
		end
	end
end

function EventCtrl:setPageBgm(bgm)
	local current = self.uiConfig.bgm

	if bgm then
		if current ~= self.activePageBgm then
			self.previousBgm = current
		end

		self.uiConfig.bgm = bgm
	elseif self.activePageBgm then
		if current == self.activePageBgm then
			self.uiConfig.bgm = self.previousBgm
		end

		self.previousBgm = nil
	end

	self.activePageBgm = bgm

	if self.uiConfig.bgm ~= current and self:checkUIVisible() then
		self.adapter:refreshUIBgm()
	end
end

function EventCtrl:showEventPage(eventId, forceRefresh)
	local data = self.model:getEventPageData(eventId)

	if not data then
		pg.global.showBubbleMessageRaw(pg.getGameString("ACTIVITY_NOT_OPEN"))

		return false
	end

	if not forceRefresh and self.curEventId == eventId then
		return true
	end

	local component = self:getEventComponent(data)

	if not component then
		pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_LOAD_FAILED_REOPEN"))

		return false
	end

	self:cancelPendingEventTitles()

	if self.curComponent then
		self.curComponent:onExitPage(eventId)
	end

	self.curComponent = component
	self.curEventId = eventId

	self:setPageBgm(component.pageBgm)

	self.curTabType = data.tabType

	if not data.hideTab then
		self.cacheEventIds[data.tabType] = eventId
	end

	self.tabListVisible = true

	self.view:refreshHeader(self.model:getHeaderTitle(eventId), self:hasActiveTab(UIConst.EVENT_TAB_TYPE.DAILY))
	self.view:refreshEventFrame(data.tabType == UIConst.EVENT_TAB_TYPE.ACTIVITY and 0 or 1, data.eventType ~= ActivityConst.EventType.EnergyMatch)
	self:refreshTabListVisible()
	component:onEnterPage(eventId)
	self:refreshCurrency()
	self:refreshConsoleBarState()

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId)

	if data.eventType == ActivityConst.EventType.PetDispatch then
		self.model:redDotDispatchRecordSet(eventId, false)
	elseif data.eventType == ActivityConst.EventType.TeaParty then
		local dailyKey = ClientActivityUtils.getTeaPartyDailyRedDotKey(eventId)

		self.model:redDotRecordSet(dailyKey, false)
	elseif data.eventType == ActivityConst.EventType.MysteriousMerchant then
		ClientActivityUtils.markMysteriousMerchantRead(eventId)
	else
		self.model:redDotRecordSet(treePath, false)
	end

	self.model:refreshCommonNodeRedDot(eventId)

	return true
end

function EventCtrl:removeComponents()
	if self.createdEventContainers then
		for containerName in pairs(self.createdEventContainers) do
			self[containerName] = nil
		end

		self.createdEventContainers = nil
	end
end

function EventCtrl:refreshPage(info)
	if Utils.isTable(info) and (info.id or info.eventType) then
		local eventId = self.model:getEventIdByOpenInfo(info)

		if self:showEventPage(eventId, true) then
			self:refreshTabList(false)
		elseif not self.curComponent then
			self:dismiss()
		end

		return
	end

	local preferType = Utils.isTable(info) and info.tabType or UIConst.EVENT_TAB_TYPE.ACTIVITY

	if self:hasActiveTab(preferType) then
		self:activateTab(preferType)
	elseif self:hasActiveTab(self:getOtherTabType(preferType)) then
		self:activateTab(self:getOtherTabType(preferType))
	else
		pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_CENTER_NO_ACTIVITY"))
		self:dismiss()
	end
end

function EventCtrl:refreshTabList(refreshPage)
	local tabList = self.model:getTabList(self.curTabType)

	if refreshPage ~= false then
		local targetId = tabList[1] and tabList[1].id
		local cacheEventId = self.cacheEventIds[self.curTabType]

		for _, tabInfo in ipairs(tabList) do
			if tabInfo.id == cacheEventId then
				targetId = cacheEventId

				break
			end
		end

		if targetId then
			self:showEventPage(targetId, true)
		end
	end

	self.curTabList = tabList

	self.view:refreshTabList(tabList, self.curEventId)
	self:refreshTabListVisible()
end

function EventCtrl:refreshTabTexts()
	if not self.curTabList then
		return
	end

	for idx, tabInfo in ipairs(self.curTabList) do
		local text = self.model:getTabText(tabInfo.id)

		if text and text ~= tabInfo.text then
			tabInfo.text = text

			self.view.tabUList:RefreshElement(idx - 1)
		end
	end
end

function EventCtrl:setTabListVisible(visible)
	self.tabListVisible = visible

	self:refreshTabListVisible()
end

function EventCtrl:refreshTabListVisible()
	local showTitleBar = self.tabListVisible ~= false
	local visible = showTitleBar and not self.model:isEventTabHidden(self.curEventId)

	self.view:setTabListVisible(visible, showTitleBar)
end

function EventCtrl:startEventTrack(newEventId, staticId, cb)
	if not newEventId or not staticId or not cb then
		return
	end

	if self._curEventTrackInfo then
		local oriEventId = self._curEventTrackInfo.eventId
		local oriStaticId = self._curEventTrackInfo.markStaticId
		local oriEventType = GameEventData[oriEventId].eventType

		pg.global.showConfirmMsgRaw(pg.getGameString("WEEKEND_PRAY_CONFIRM_TITLE"), pg.getGameString("WEEKEND_PRAY_CONFIRM_DESC"), function()
			pg.game.map:manualUnTraceQuestMark(oriStaticId)
			cb()

			self._curEventTrackInfo = self._curEventTrackInfo or {}
			self._curEventTrackInfo.eventId = newEventId
			self._curEventTrackInfo.markStaticId = staticId
		end, nil)
	else
		cb()

		self._curEventTrackInfo = {
			eventId = newEventId,
			markStaticId = staticId
		}
	end
end

function EventCtrl:setImage(img, url)
	if not img then
		return
	end

	if string.startsWith(url, "http") then
		img:SetTextureByUrl(url)
	else
		img.url = url
	end
end

function EventCtrl:onRefreshCurrencyItem(button, index, data)
	local objectReference = button.transform:GetComponent("ObjectReference")
	local icon = objectReference:GetRefValue("iconUImage")
	local countTxt = objectReference:GetRefValue("countUText")

	icon.url = LuaUIUtils.getIconByItemId(data.id, LuaUIUtils.ITEM_ICON_TYPE.ICON_SMALL)

	local count = pg.me:getItemCountById(data.id)

	ClientTextUtils.setText(countTxt, count)

	button.name = tostring(data.id)

	function button.luaClick()
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = data.id,
			num = count,
			targetRect = button
		})
	end
end

function EventCtrl:refreshCurrency()
	if not self.curComponent then
		return
	end

	local currencyItems

	if self.curComponent.getCurrencyItems then
		currencyItems = self.curComponent:getCurrencyItems()
	end

	currencyItems = currencyItems or self.model:getEventCurrency(self.curComponent.eventType)

	local showCurrency = currencyItems and next(currencyItems)

	self.view.currencyUComponent.gameObject:SetActiveEx(showCurrency)
	self.view.listCurrencyUList.gameObject:SetActiveEx(showCurrency)

	if showCurrency then
		self.view.listCurrencyUList:SetList(currencyItems)
	end
end

function EventCtrl:setUnlockPanel(visible, eventId)
	local state = visible and 1 or 0

	self.view.widget:TryChangePage("Unlock", state)

	if visible then
		local condStr = self.model:getEventLockInfo(eventId)

		ClientTextUtils.setText(self.view.unlockTxtName, condStr)
	end
end

function EventCtrl:cancelEventTitleLoad(container)
	if self.eventTitleLoads[container] then
		self.eventTitleLoads[container] = nil

		if NotNil(container) then
			container:DestroyContent()
		end
	end
end

function EventCtrl:cancelPendingEventTitles()
	if not self.eventTitleLoads then
		return
	end

	for container in pairs(self.eventTitleLoads) do
		self:cancelEventTitleLoad(container)
	end
end

function EventCtrl:setCommonTitle(isVisible, loadCallBack, uContainer)
	local view = self.view
	local titleContainer = uContainer or view.eventTitleUContainer

	if not isVisible then
		self:cancelEventTitleLoad(titleContainer)
		titleContainer:SetActive(false)

		return
	end

	titleContainer:SetActive(true)

	if titleContainer:CheckURLLoaded() then
		if loadCallBack then
			loadCallBack(titleContainer.content)
		end

		return
	end

	local owner = self.curComponent
	local enterSerial = owner and owner.prepareEnterSerial

	local function render(content)
		if loadCallBack and self.view == view and not view._destroyed and not self:checkUIClosing() and self.curComponent == owner and (not owner or owner.prepareEnterSerial == enterSerial) then
			loadCallBack(content)
		end
	end

	local pending = self.eventTitleLoads[titleContainer]

	if pending then
		pending.render = render

		return
	end

	pending = {
		render = render
	}
	self.eventTitleLoads[titleContainer] = pending

	UIContainerAsyncUtils.load(titleContainer, nil, function()
		return self.eventTitleLoads[titleContainer] == pending
	end, function(content)
		self.eventTitleLoads[titleContainer] = nil

		pending.render(content)
	end, function()
		self.eventTitleLoads[titleContainer] = nil
	end)
end

function EventCtrl:setEventTitle(uContainer, isVisible, showType, title, timeTitle, countDownTime, ruleDesc, desc, peopleNum)
	self:setCommonTitle(isVisible, function(content)
		local objectRef = content:GetComponent("ObjectReference"):GetRefValue("titleObjectReference")
		local rootUComponent = objectRef:GetRefValue("rootUComponent")
		local txtTitleUBaseText = objectRef:GetRefValue("txtTitleUBaseText")
		local txtTitleUBaseText2 = objectRef:GetRefValue("txtTitleUBaseText2")
		local txtTimeTitleText = objectRef:GetRefValue("txtTimeTitleText")
		local countDownUCountDown = objectRef:GetRefValue("countDownUCountDown")
		local btnInfoUButton = objectRef:GetRefValue("btnInfoUButton")
		local txtPeopleNumUBaseText = objectRef:GetRefValue("txtPeopleNumUBaseText")
		local scrollRectUScrollRect = objectRef:GetRefValue("scrollRectUScrollRect")
		local scrollRectUScrollRect2 = objectRef:GetRefValue("scrollRectUScrollRect2")
		local peopleUWidget = objectRef:GetRefValue("peopleUWidget")
		local countDownRootUWidget = objectRef:GetRefValue("countDownRootUWidget")
		local timeUWidget = objectRef:GetRefValue("timeUWidget")
		local btnInfoNameTxt = objectRef:GetRefValue("btnInfoNameTxt")

		rootUComponent:TryChangePage("Title", showType)
		peopleUWidget:SetActive(peopleNum)
		countDownRootUWidget:SetActive(countDownTime)

		if timeUWidget then
			timeUWidget:SetActive(countDownTime or ruleDesc)
		end

		ClientTextUtils.setText(txtTitleUBaseText, title)

		if txtTitleUBaseText2 then
			ClientTextUtils.setText(txtTitleUBaseText2, title)
		end

		local convertedDesc = LuaUIUtils.convertTimeAutoChangeText(desc)

		ClientTextUtils.setText(scrollRectUScrollRect.content, convertedDesc)

		if scrollRectUScrollRect2 then
			ClientTextUtils.setText(scrollRectUScrollRect2.content, convertedDesc)
		end

		if timeTitle then
			ClientTextUtils.setText(txtTimeTitleText, timeTitle)
		end

		if peopleNum then
			ClientTextUtils.setText(txtPeopleNumUBaseText, peopleNum)
		end

		if btnInfoNameTxt then
			ClientTextUtils.setText(btnInfoNameTxt, pg.getGameString("BATTLEPASS_RULE_TITLE"))
		end

		local needInfo = ruleDesc ~= nil

		btnInfoUButton:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not needInfo)

		if needInfo then
			function btnInfoUButton.luaClick()
				pg.global.ui.tips:openEventRuleDesc(ruleDesc)
			end

			if btnInfoUButton.activeCtrlValid then
				btnInfoUButton:RefreshActiveCtrl()
			else
				btnInfoUButton:SetActive(true)
			end
		else
			btnInfoUButton:SetActive(false)
		end

		if countDownTime then
			LuaUIUtils.setCountDownTime(countDownUCountDown, countDownTime, UIConst.TimeType.Short)
		end
	end, uContainer)
end

function EventCtrl:onMapMarkTraceRemove(spawnerId)
	if self._curEventTrackInfo and self._curEventTrackInfo.markStaticId == spawnerId then
		local eventId = self._curEventTrackInfo.eventId

		self._curEventTrackInfo = nil

		if self.curComponent and self.curComponent.eventId == eventId and self.curComponent.refreshPage then
			self.curComponent:refreshPage()
		end
	end
end

function EventCtrl:onTeaPartyRedDotRefresh()
	self.model:refreshCommonNodeRedDot()
end

function EventCtrl:onActivityDayUpdated()
	self.model:refreshCommonNodeRedDot()

	if self.curComponent and self.curComponent.onActivityDayUpdated then
		self.curComponent:onActivityDayUpdated()
	end

	self:onRefreshTabList()
end

function EventCtrl:onRefreshCurPage()
	if self.curComponent and self.curComponent.onEnterPage then
		self.curComponent:onEnterPage()
	end

	self:refreshTabTexts()
	self.model:refreshCommonNodeRedDot(self.curComponent and self.curComponent.eventId)
end

function EventCtrl:onVoteInfoPull(info)
	if not self.curComponent then
		return
	end

	local response = info.response
	local eventType = info.eventType

	if eventType == ActivityConst.EventType.ArkCarn then
		if self.curComponent.eventType == ActivityConst.EventType.ArkCarn and self.curComponent:checkContentLoaded() then
			self.curComponent:refreshVotePets()
		end
	elseif eventType == ActivityConst.EventType.WeekWish then
		self.model:setWeekWishVoteInfo(response)

		if self.curComponent.eventType == ActivityConst.EventType.WeekWish and self.curComponent:checkContentLoaded() then
			self.curComponent:refreshPage()
		end
	end
end

function EventCtrl:onVotePetRefresh()
	if not self.curComponent then
		return
	end

	if self.curComponent.eventType == ActivityConst.EventType.ArkCarn and self.curComponent:checkContentLoaded() then
		self.curComponent:refreshPage()
	end
end

function EventCtrl:onGetVitalityReward()
	if self.curComponent and self.curComponent.refreshPage then
		self.curComponent:refreshPage()
	end
end

function EventCtrl:onPetSaveChange()
	if self.curComponent and self.curComponent.refreshPage then
		self.curComponent:refreshPage()
	end
end

function EventCtrl:onTaskStageChanged(info)
	if self.curComponent and self.curComponent.onTaskStageChanged then
		self.curComponent:onTaskStageChanged(info)
	elseif self.curComponent and self.curComponent.refreshPage then
		self.curComponent:refreshPage()
	end

	self:refreshConsoleBarState()
	self.model:refreshCommonNodeRedDot(self.curComponent and self.curComponent.eventId)
end

function EventCtrl:onLittleFirePersonChanged()
	if self.curComponent and self.curComponent.eventType == ActivityConst.EventType.LittleFirePerson and self.curComponent.refreshPage then
		self.curComponent:refreshPage()
	end
end

function EventCtrl:onPlayerTeleport()
	self:dismiss()
end

function EventCtrl:onRefreshTabList()
	if self.model:getEventPageData(self.curEventId) then
		self:showEventPage(self.curEventId, true)
		self:refreshTabList(false)
	elseif self.model:isEventTabHidden(self.curEventId) or #self.eventHistory > 0 then
		self:closePanel()
	else
		self:refreshPage({
			tabType = self.curTabType
		})
	end
end

function EventCtrl:onUIClose(uid)
	if not uid or EventCtrl.UI_CLOSE_ID_WHITE_LIST[uid] or not UIConst.UI_CONFIGS[uid] or UIConst.UI_CONFIGS[uid].uiType == UIConst.INFOS_LAYER or UIConst.UI_CONFIGS[uid].uiType == UIConst.POPUP_LAYER then
		return
	end

	if self.curComponent and self.curComponent:checkContentLoaded() and self.curComponent.refreshPage then
		self.curComponent:refreshPage()
	end

	self.model:refreshCommonNodeRedDot(self.curComponent and self.curComponent.eventId)
end

function EventCtrl:onEventRedDotRefresh()
	if self.curComponent and self.curComponent.refreshRedDotState then
		self.curComponent:refreshRedDotState()
	end

	local currentId = self.curComponent and self.curComponent.eventId
	local blackFridayId = self.model:getEventIdByEventType(ActivityConst.EventType.BlackFriday)

	if blackFridayId and blackFridayId ~= currentId then
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, blackFridayId))
	end

	self.model:refreshCommonNodeRedDot(currentId)
end

function EventCtrl:onMoneyChanged()
	self:refreshCurrency()

	if self.curComponent and self.curComponent.onMoneyChanged then
		self.curComponent:onMoneyChanged()
	end

	self.model:refreshCommonNodeRedDot(self.curComponent and self.curComponent.eventId)
end

function EventCtrl:onMysteriousMerchantRefresh(messageBody)
	if self.curComponent and self.curComponent.onMysteriousMerchantRefresh then
		self.curComponent:onMysteriousMerchantRefresh(messageBody.err, messageBody.idList, messageBody.personalIds)
	end
end

return EventCtrl
