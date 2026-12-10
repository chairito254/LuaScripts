-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CashShop\\Component\\RecommendationComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("RecommendationComponent")
local Class = require("Core.Framework.Class")
local CashShopContainerComponent = require("Guis.Panels.CashShop.Component.CashShopContainerComponent")
local ProductInformationComponent = require("Guis.Panels.CashShop.Component.ProductInformationComponent")
local TimerManager = require("Core.Timer.TimerManager")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local LotteryUtils = require("Utils.LotteryUtils")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local Utils = require("Common.Utils.Utils")
local ActivityConst = require("Common.Const.ActivityConst")
local BattlePassData = require("Data.event_battlepass_data")
local GachaEntryData = require("Data.gacha_entry_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RechargeUtils = require("GameApp.Recharge.RechargeUtils")
local CashShopConst = require("Const.CashShopConst")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local RedDotConst = require("Const.RedDotConst")
local MessageName = require("Const.MessageName")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local FirstTopupCardRenderer = require("Guis.Panels.Event.Component.FirstTopupCardRenderer")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientUtils = require("Utils.ClientUtils")
local CashShopRedDotUtils = require("Utils.CashShopRedDotUtils")
local SysConfigData = require("Data.sys_config_data")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local DiscreteBannerController = require("Guis.Helper.DiscreteBannerController")
local ItemData = require("Data.item_data")
local RecommendationComponent = Class.LightClass("RecommendationComponent", CashShopContainerComponent)

RecommendationComponent.messages = {
	[MessageName.EVENT_REFRESH_REDDOT] = {
		"onEventRedDotRefresh",
		true
	}
}
RecommendationComponent.BANNER_AUTO_SCROLL_INTERVAL = 5

function RecommendationComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	CashShopContainerComponent.findObjects(self)

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	self.listUList = objectReference:GetRefValue("listUList")
	self.imgBG = objectReference:GetRefValue("imgBG")
	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.monthlyCard = nil
	self.monthlyCardNewUContainer = objectReference:GetRefValue("monthlyCardNewUContainer")
	self.passNewUContainer = objectReference:GetRefValue("passNewUContainer")
	self.productInformationUComponent = objectReference:GetRefValue("productInformationDeferredUComponent") or self.productInformationUComponent

	if NotNil(self.productInformationUComponent) then
		self.productInformationUComponent:SetActive(false)
	end

	self._recommendationDetails = {}
	self.firstTopupNewUContainer = objectReference:GetRefValue("firstTopupNewUContainer")
	self.firstTopupComponent = nil
end

function RecommendationComponent:addListener()
	if not self:checkContentLoaded() then
		return
	end

	CashShopContainerComponent.addListener(self)

	function self.listUList.luaRenderItem(button, index, data)
		if data.tIndex == 0 then
			self:renderRecommendLoop(button, index, data)
		else
			self:renderItem(button, index, data)
		end
	end

	function self.listUList.luaSetToPool(button)
		self:_onRecommendationItemPooled(button)
	end
end

function RecommendationComponent:_ensureProductInformationInitialized()
	if self.productInformation then
		return true
	end

	if not NotNil(self.productInformationUComponent) then
		logger:error("推荐页缺少普通商品详情引用")

		return false
	end

	self.productInformation = ProductInformationComponent.new(self, self.productInformationUComponent)

	self.productInformation:addListener()

	return true
end

function RecommendationComponent:_bindBattlePassListeners()
	if self.btnGoToUButton then
		function self.btnGoToUButton.luaClick()
			if not ClientCashShopUtils.canOpenBattlePass() then
				return
			end

			pg.global.ui:open(UIConst.UI_ID_BP_PERMIT)
		end
	end

	if self.btnGoBP then
		function self.btnGoBP.luaClick()
			if not ClientCashShopUtils.canOpenBattlePass() then
				return
			end

			if pg.global.platform:isPS() and RechargeUtils.isEmptyStore() then
				PlatformBridgeLuaFacade.ShowCommonMessageDialogEmptyStore()

				return
			end

			pg.global.ui:open(UIConst.UI_ID_BP_PURCHASE)
		end
	end

	if self.btnBPEgg then
		function self.btnBPEgg.luaClick()
			local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.BattlePass)

			if not actData then
				return
			end

			local phase = actData.activityBase and actData.activityBase.activityPhase
			local bpData = phase and BattlePassData[phase]

			if not bpData then
				return
			end

			pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
				id = bpData.passPetEggId,
				targetRect = self.btnBPEgg,
				originData = {
					hideCount = true
				}
			})
		end
	end
end

function RecommendationComponent:_refreshDeferredDetails(showMode)
	self._detailShowMode = showMode

	local isMonth = showMode == CashShopConst.ShowModle.MonthCard
	local isPass = showMode == CashShopConst.ShowModle.BattlePass
	local isFirstTopup = showMode == CashShopConst.ShowModle.FirstTopup

	if NotNil(self.monthlyCardNewUContainer) then
		self.monthlyCardNewUContainer:SetActive(isMonth)
	end

	if NotNil(self.passNewUContainer) then
		self.passNewUContainer:SetActive(isPass)
	end

	if NotNil(self.firstTopupNewUContainer) then
		self.firstTopupNewUContainer:SetActive(isFirstTopup)
	end

	if not isMonth and not isPass and not isFirstTopup then
		return
	end

	local container = isMonth and self.monthlyCardNewUContainer or isPass and self.passNewUContainer or self.firstTopupNewUContainer

	if not NotNil(container) or not self._recommendationDetails then
		return
	end

	local details = self._recommendationDetails

	if details[showMode] == "ready" then
		if isMonth then
			local productInfo = RechargeUtils.getProductsInfo()

			self._monthCardRenderContext = LuaUIUtils.renderMonthCard(self.monthlyCard, function()
				self.ctrl:showFriendList(30023, productInfo)
			end, self._monthCardRenderContext)
		elseif isFirstTopup then
			self:_refreshFirstTopupCards()
		else
			self:_refreshBPInfo()
		end

		return
	end

	if details[showMode] == "loading" then
		return
	end

	details[showMode] = "loading"

	container:LoadDefaultUrlManually(function(content)
		if self._recommendationDetails ~= details or not NotNil(container) then
			return
		end

		details[showMode] = nil

		if not NotNil(content) then
			logger:error("推荐详情容器加载失败, showMode=%s", tostring(showMode))

			return
		end

		local refs = content:GetComponent("ObjectReference")

		if not NotNil(refs) then
			logger:error("推荐详情缺少 ObjectReference, showMode=%s", tostring(showMode))

			return
		end

		if isMonth then
			self.monthlyCard = refs:GetRefValue("monthlyCard")

			if not NotNil(self.monthlyCard) then
				logger:error("月卡详情缺少 monthlyCard 引用")

				return
			end
		elseif isFirstTopup then
			self.firstTopupComponent = refs:GetRefValue("firstTopupComponent")

			if not NotNil(self.firstTopupComponent) then
				logger:error("首充详情缺少 firstTopupComponent 引用")

				return
			end

			self:_initFirstTopupRenderer()

			if not self._firstTopupCardRenderer then
				return
			end
		else
			local battlePassRoot = refs:GetRefValue("rootUComponent")

			if not NotNil(battlePassRoot) then
				logger:error("战令详情缺少 rootUComponent 引用")

				return
			end

			battlePassRoot:TryChangePage("Type", 2)

			local keys = {
				"txtBPName",
				"txtBPPetName",
				"txtBPPetIcon",
				"petQualityUComponent",
				"petItemListUList",
				"txtBPBuff",
				"btnGoBP",
				"txtBtnGoBP",
				"btnBPEgg",
				"btnGoToUButton",
				"txtNameUSDFText"
			}

			for _, key in ipairs(keys) do
				self[key] = refs:GetRefValue(key)

				if not NotNil(self[key]) then
					logger:error("战令详情缺少引用: %s", key)

					return
				end
			end

			self:_bindBattlePassListeners()
		end

		details[showMode] = "ready"

		if self._detailPageActive and self._detailShowMode == showMode and self.ctrl and self.ctrl.curComponent == self and self._currentData and self._currentData.showModle == showMode then
			self:_refreshDeferredDetails(showMode)
		end
	end)
end

function RecommendationComponent:_shouldShowProductTabWidget(data, commodityInfo)
	return false
end

function RecommendationComponent:_usesIndependentDetails(showMode)
	return showMode == CashShopConst.ShowModle.MonthCard or showMode == CashShopConst.ShowModle.BattlePass or showMode == CashShopConst.ShowModle.FirstTopup
end

function RecommendationComponent:_refreshProductInformation(data, commodityInfo)
	if self:_usesIndependentDetails(data.showModle) then
		if self.productInformation then
			self.productInformation:suspendRecommendationDetails()
		end
	else
		local detailData = data

		if data.dec ~= nil then
			detailData = {}

			for key, value in pairs(data) do
				detailData[key] = value
			end

			detailData.dec = nil
		end

		CashShopContainerComponent._refreshProductInformation(self, detailData, commodityInfo)
	end
end

function RecommendationComponent:isSpecialSceneData(data)
	if self._alternateLotteryEntry and data == self._currentData then
		return true
	end

	return data and data.bgType == CashShopConst.BgType.SPECIAL_SCENE or false
end

function RecommendationComponent:getAlternateLotterySuitId()
	return self._alternateLotteryEntry and self._alternateLotteryEntry.changeSuit
end

function RecommendationComponent:_resolveCommodityItemId(data)
	local alternateSuitId = data == self._currentData and self:getAlternateLotterySuitId()

	if alternateSuitId then
		return alternateSuitId
	end

	return CashShopContainerComponent._resolveCommodityItemId(self, data)
end

function RecommendationComponent:toggleLotteryDisplay()
	local data = self._currentData

	if not data or data.showModle ~= CashShopConst.ShowModle.Lottery then
		return
	end

	local entry = GachaEntryData[tonumber(data.drawId)]

	if not LotteryUtils.canSwitchDisplay(entry) then
		return
	end

	if self._alternateLotteryEntry then
		self._alternateLotteryEntry = nil
	else
		self._alternateLotteryEntry = entry
	end

	self._showingPet = false

	if self.productInformation.suitPowerInteractionComponent then
		self.productInformation.suitPowerInteractionComponent:clearPreviewState(true)
	end

	self:refreshCommodInfo(data)
end

function RecommendationComponent:restoreLotteryDisplayOnFailure(failedRes)
	local entry = self._alternateLotteryEntry

	if entry and self.ctrl:_normalizeCashShopExSceneRes(entry.changeScene) == failedRes then
		self._alternateLotteryEntry = nil

		self:refreshCommodInfo(self._currentData)
	end
end

function RecommendationComponent:_getSpecialSceneRes(data)
	if self._alternateLotteryEntry and data == self._currentData then
		return self._alternateLotteryEntry.changeScene
	end

	if not self:isSpecialSceneData(data) then
		return nil
	end

	local sceneRes = data.exScene or data.showPic

	if not sceneRes then
		logger:error("推荐配置 bgType=3 但未配置特殊场景资源, id=%s", tostring(data.id))
	end

	return sceneRes
end

function RecommendationComponent:_getSpecialSceneTimelineRes(data)
	if not self:isSpecialSceneData(data) then
		return nil
	end

	local timelineRes = data.sceneTimeLine

	if type(timelineRes) == "string" then
		timelineRes = timelineRes:match("^%s*(.-)%s*$")

		if timelineRes ~= "" and timelineRes ~= "0" then
			return timelineRes
		end
	end

	return CashShopConst.DEFAULT_SPECIAL_SCENE_TIMELINE
end

function RecommendationComponent:getInitialSpecialSceneRes()
	local entries = self.model:getRecommendationLists()
	local firstEntry = entries and entries[1]

	if firstEntry and firstEntry.tIndex == 0 then
		firstEntry = firstEntry.bannerList and firstEntry.bannerList[1]
	end

	return self:_getSpecialSceneRes(firstEntry), self:getSpecialSceneLoadingUI(firstEntry)
end

function RecommendationComponent:getSpecialSceneLoadingUI(data)
	local entry = data and data.showModle == CashShopConst.ShowModle.Lottery and GachaEntryData[tonumber(data.drawId)] or nil

	return entry and entry.loadingUI or "blackUContainer"
end

function RecommendationComponent:refreshCommodInfo(data)
	local previous = self._currentData

	if not data or not previous or previous.id ~= data.id or previous.commodityId ~= data.commodityId or previous.drawId ~= data.drawId or data.showModle ~= CashShopConst.ShowModle.Lottery then
		self._alternateLotteryEntry = nil
	end

	self._currentData = data

	local independentDetails = data and self:_usesIndependentDetails(data.showModle)

	if data and not independentDetails and not self:_ensureProductInformationInitialized() then
		return
	end

	if data then
		local discountStart = Utils.getConfigTimeOfArea(data, "specialStartTime")
		local discountEnd = Utils.getConfigTimeOfArea(data, "specialEndTime")

		data.isInDiscount = discountStart and discountEnd and TimeUtils.isInRangeTimestamp(discountStart, discountEnd) or false
	end

	local specialSceneRes = self:_getSpecialSceneRes(data)
	local specialSceneTimelineRes = self:_getSpecialSceneTimelineRes(data)
	local targetSceneRes = self.ctrl and self.ctrl:_normalizeCashShopExSceneRes(specialSceneRes)

	if targetSceneRes then
		self.ctrl:_setCashShopExSceneBlackScreenVisible(self.ctrl._cashShopExSceneRes ~= targetSceneRes or self.ctrl._cashShopExSceneBlackScreenVisible == true, self:getSpecialSceneLoadingUI(data), targetSceneRes)
	end

	if specialSceneRes then
		local alternateEntry = self._alternateLotteryEntry

		CashShopContainerComponent.refreshCommodInfo(self, data, function()
			if self._currentData ~= data or self._alternateLotteryEntry ~= alternateEntry or self._detailPageActive == false or not self.ctrl or not self.ctrl.switchCashShopExScene then
				return
			end

			self.ctrl:switchCashShopExScene(specialSceneRes, specialSceneTimelineRes)
		end)
	else
		CashShopContainerComponent.refreshCommodInfo(self, data)
	end

	if not specialSceneRes and self.ctrl and self.ctrl.switchCashShopExScene then
		self.ctrl:switchCashShopExScene(nil, nil)
	end

	local showModle = data and data.showModle

	if self.productInformationUComponent then
		self.productInformationUComponent:SetActive(data ~= nil and not independentDetails)
	end

	if self.btnEllipsesUButton then
		self.btnEllipsesUButton:SetActive(showModle ~= CashShopConst.ShowModle.MonthCard and showModle ~= CashShopConst.ShowModle.FirstTopup)
	end

	self._showingBP = showModle == CashShopConst.ShowModle.BattlePass
	self.haveCommerce = false

	if showModle == CashShopConst.ShowModle.BattlePass then
		if self.rootUComponent then
			self.rootUComponent:TryChangePage("Type", 2)
		end

		self.haveCommerce = false
	elseif showModle == CashShopConst.ShowModle.MonthCard then
		if self.rootUComponent then
			self.rootUComponent:TryChangePage("Type", 1)
		end

		self.haveCommerce = true
	elseif showModle == CashShopConst.ShowModle.FirstTopup then
		self.haveCommerce = false

		if self.rootUComponent then
			self.rootUComponent:TryChangePage("Type", 0)
		end

		if CashShopRedDotUtils.markFirstTopupRead() then
			CashShopRedDotUtils.refreshFirstTopupRedDots()
		end
	else
		if self.rootUComponent then
			self.rootUComponent:TryChangePage("Type", 0)
		end

		self.haveCommerce = false
	end

	self:_refreshDeferredDetails(showModle)

	if PlatformBridgeLuaFacade.supportsCommerce() then
		if self.haveCommerce then
			self:ShowStoreIcon()
		else
			self:HideStoreIcon()
		end
	end

	if self.ctrl._refreshBPRotateConsoleBar then
		self.ctrl:_refreshBPRotateConsoleBar()
	end

	if self.productInformation and not independentDetails then
		local isLotteryRecommendation = showModle == CashShopConst.ShowModle.Lottery
		local lotteryEntryConfig = isLotteryRecommendation and GachaEntryData[tonumber(data.drawId)] or nil

		self.productInformation:setLotteryDisplaySwitch(LotteryUtils.canSwitchDisplay(lotteryEntryConfig), self._alternateLotteryEntry ~= nil)
		self.productInformation:setRecommendationBtnState(showModle, lotteryEntryConfig and lotteryEntryConfig.name)
		self.productInformation:setLotterySpecialList(lotteryEntryConfig)
		self.productInformation:setLotteryRecommendationMask(isLotteryRecommendation, lotteryEntryConfig and lotteryEntryConfig.bannerMask, self.ctrl and self.ctrl._cashShopExSceneBlackScreenCovering == true)

		local lotteryBuyButtonPath, lotteryBuyButtonStyle

		if showModle == CashShopConst.ShowModle.Lottery and data.drawId then
			lotteryBuyButtonPath = string.format(RedDotConst.RedDotPath.CASH_SHOP_LOTTERY_BUY_BUTTON, CashShopConst.CategoryType.RECOMMEND, data.drawId)

			function lotteryBuyButtonStyle()
				return CashShopRedDotUtils.getLotteryRecommendationRedDotStyle(data.drawId)
			end
		end

		self.productInformation:setBuyButtonRedDot(lotteryBuyButtonPath, lotteryBuyButtonStyle)
	end
end

function RecommendationComponent:onProductInformationDirectPurchase()
	if not self._currentData or self._currentData.showModle ~= CashShopConst.ShowModle.Lottery then
		return
	end

	local drawId = self._currentData.drawId

	if not drawId then
		logger:error("抽奖推荐配置缺少 drawId, recommendationId=%s", tostring(self._currentData.id))

		return
	end

	local entryConfig = GachaEntryData[tonumber(drawId)]

	if not entryConfig then
		logger:error("抽奖入口配置不存在, drawId=%s", tostring(drawId))

		return
	end

	if not LotteryUtils.isOpen(drawId) then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_NOT_OPEN"))

		return
	end

	if string.isNilOrEmpty(entryConfig.scene) then
		logger:error("抽奖入口配置缺少场景资源, drawId=%s", tostring(drawId))

		return
	end

	if self.ctrl and self.ctrl.prepareLotteryReturnPreview then
		self.ctrl:prepareLotteryReturnPreview()
	end

	pg.global.ui:changeUIScene(UIConst.UI_ID_LOTTERY, entryConfig.scene)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY, {
		drawId = drawId,
		commodityId = self._currentData.commodityId
	})
end

function RecommendationComponent:isShowingBP()
	return self._showingBP == true
end

function RecommendationComponent:_initFirstTopupRenderer()
	if self._firstTopupCardRenderer then
		return
	end

	if not self.firstTopupComponent then
		logger:warn("_initFirstTopupRenderer: firstTopupComponent not found")

		return
	end

	local objectReference = self.firstTopupComponent:GetComponent("ObjectReference")

	if not objectReference then
		logger:warn("_initFirstTopupRenderer: ObjectReference not found")

		return
	end

	local contentUComponent = objectReference:GetRefValue("contentUComponent")

	if not contentUComponent then
		logger:warn("_initFirstTopupRenderer: contentUComponent not found")

		return
	end

	self._firstTopupCardRenderer = FirstTopupCardRenderer(contentUComponent, {
		onGotoShop = function()
			if self.ctrl then
				self.ctrl:navigateTo(CashShopConst.CategoryType.RECHARGE)
			end
		end,
		onItemClick = function(reward, button)
			self:_showFirstTopupItemInfo(reward, button)
		end
	})

	self._firstTopupCardRenderer:bindListeners(function(cardIndex)
		self:_onFirstTopupCardClick(cardIndex)
	end, function(reward, button)
		self:_showFirstTopupItemInfo(reward, button)
	end)
end

function RecommendationComponent:_refreshFirstTopupCards()
	if not self._firstTopupCardRenderer then
		logger:warn("_refreshFirstTopupCards: renderer not initialized")

		return
	end

	local hasTopup = self:_checkHasFirstTopup()

	self._firstTopupCardRenderer:setPageState(false, hasTopup)
	self:_refreshFirstTopupTitle()
	self._firstTopupCardRenderer:refreshStaticTexts()

	local rewardTasks = self:_getFirstTopupRewardTasks()
	local rewardTaskCount = rewardTasks and #rewardTasks or 0

	if rewardTaskCount < 3 then
		logger:warn("_refreshFirstTopupCards: insufficient reward tasks, count=" .. rewardTaskCount)

		return
	end

	self._firstTopupRewardTasks = rewardTasks

	local card1State = self._firstTopupCardRenderer:refreshCard1(rewardTasks[1])
	local card2State = self._firstTopupCardRenderer:refreshCard2Or3(rewardTasks[2], 2, card1State)

	self._firstTopupCardRenderer:refreshCard2Or3(rewardTasks[3], 3, card2State)
	self._firstTopupCardRenderer:refreshRewardRedDots(rewardTasks, function(index)
		return string.format(RedDotConst.RedDotPath.CASH_SHOP_FIRST_TOPUP_REWARD_ITEM, CashShopConst.CategoryType.RECOMMEND, index)
	end)
end

function RecommendationComponent:onEventRedDotRefresh()
	CashShopRedDotUtils.refreshFirstTopupRedDots()
	CashShopRedDotUtils.refreshLotteryRedDots()

	if self._currentData and self._currentData.showModle == CashShopConst.ShowModle.FirstTopup and self._firstTopupCardRenderer then
		self:_refreshFirstTopupCards()
	end
end

function RecommendationComponent:_refreshFirstTopupTitle()
	if not self.firstTopupComponent then
		return
	end

	local activityId = self:_getFirstTopupEventId()

	if not activityId then
		logger:warn("_refreshFirstTopupTitle: activity data not found")

		return
	end

	local GameEventData = require("Data.game_event_data")
	local eventConfig = GameEventData[activityId]

	if not eventConfig then
		logger:warn("_refreshFirstTopupTitle: event config not found for activityId=" .. activityId)

		return
	end

	local objectReference = self.firstTopupComponent:GetComponent("ObjectReference")

	if not objectReference then
		return
	end

	local txtTitleUBaseText = objectReference:GetRefValue("txtTitleUBaseText")
	local txtTimeTitleText = objectReference:GetRefValue("txtTimeTitleText")
	local countDownUCountDown = objectReference:GetRefValue("countDownUCountDown")
	local btnInfoUButton = objectReference:GetRefValue("btnInfoUButton")
	local txtDetailsUSDFText = objectReference:GetRefValue("txtDetailsUSDFText")

	if txtTitleUBaseText and eventConfig.name then
		ClientTextUtils.setText(txtTitleUBaseText, pg.getLocalizationText(eventConfig.name))
	end

	if txtTimeTitleText then
		local timeTitle = pg.getGameString("EVENT_TIME_TIP_5")

		ClientTextUtils.setText(txtTimeTitleText, timeTitle)
	end

	if countDownUCountDown then
		local eventTimeConfig = Utils.getEventTimeConfig(activityId)
		local endTime = eventTimeConfig and eventTimeConfig.tabEndDayTime
		local currentTime = Time.secondCache or Time.getSecond()
		local remainTime = endTime and endTime - currentTime or 0

		if remainTime > 0 then
			countDownUCountDown:SetActive(true)
			LuaUIUtils.setCountDownTime(countDownUCountDown, endTime, UIConst.TimeType.Short)
		else
			countDownUCountDown:Stop()
			countDownUCountDown:SetActive(false)
		end
	end

	if btnInfoUButton and eventConfig.rule then
		local ruleText = pg.getLocalizationText(eventConfig.rule)

		if ruleText and ruleText ~= "" then
			function btnInfoUButton.luaClick()
				pg.global.ui.tips:openEventRuleDesc(ruleText)
			end

			btnInfoUButton:SetActive(true)
		else
			btnInfoUButton:SetActive(false)
		end
	elseif btnInfoUButton then
		btnInfoUButton:SetActive(false)
	end

	if txtDetailsUSDFText and eventConfig.eventDesc then
		ClientTextUtils.setText(txtDetailsUSDFText, pg.getLocalizationText(eventConfig.eventDesc))
	end
end

function RecommendationComponent:_getFirstTopupRewardTasks()
	local taskList = ClientActivityUtils.getTaskInfoByTaskType(ActivityConst.EventType.FirstTopup, ActivityConst.ActivityTaskType.Active_AchievementTask) or {}

	table.sort(taskList, function(a, b)
		if a.sort ~= b.sort then
			return a.sort < b.sort
		else
			return a.taskId < b.taskId
		end
	end)

	return taskList
end

function RecommendationComponent:_checkHasFirstTopup()
	local conditionId = SysConfigData.ACT_FIRST_CHARGE_QUALIFY_COND_ID

	if not conditionId or conditionId <= 0 then
		return false
	end

	return ClientUtils.checkCondition(conditionId)
end

function RecommendationComponent:_onFirstTopupCardClick(cardIndex)
	if not self._firstTopupRewardTasks or not self._firstTopupRewardTasks[cardIndex] then
		logger:warn("_onFirstTopupCardClick: invalid card index=" .. cardIndex)

		return
	end

	local taskData = self._firstTopupRewardTasks[cardIndex]
	local taskState = taskData.taskState
	local canReceive = taskState == ActivityConst.TaskState.Finihed_CanRecv

	if canReceive then
		local eventId = self:_getFirstTopupEventId()

		if eventId then
			pg.me:reqActReceiveTaskReward(taskData.taskId, eventId)
		else
			logger:warn("_onFirstTopupCardClick: eventId not found")
		end
	end
end

function RecommendationComponent:_getFirstTopupEventId()
	local isOpen, activityId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.FirstTopup, pg.me)

	if isOpen and activityId and activityId > 0 then
		return activityId
	end

	return nil
end

function RecommendationComponent:_showFirstTopupItemInfo(reward, button)
	if reward.petId then
		pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
			templateId = reward.petId
		})
	else
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = reward.id,
			targetRect = button,
			originData = {
				hideCount = true
			}
		})
	end
end

function RecommendationComponent:isRewardButtonInSubtree(button, root)
	if IsNil(button) or not button.gameObject.activeInHierarchy or button.templateKey ~= RedDotConst.RedDotStyle.REWARD then
		return false
	end

	local current = button.transform

	while NotNil(current) do
		if current == root then
			return true
		end

		current = current.parent
	end

	return false
end

function RecommendationComponent:hasVisibleRewardInTabList(list, root)
	if IsNil(list) then
		return false
	end

	local buttons = list:GetAllButtons()

	if not buttons then
		return false
	end

	for index = 0, buttons.Length - 1 do
		local button = buttons[index]

		if self:isRewardButtonInSubtree(button, root) then
			local data = button.dataFromUList

			if data and data.isShowRedDot then
				return true
			end
		end
	end

	return false
end

function RecommendationComponent:focusOnReward()
	if not self._detailPageActive then
		return false
	end

	local navMgr = pg.global.navMgr
	local focused = navMgr and navMgr.CurrentFocusedUContent

	if IsNil(focused) or pg.global.scene:checkHideRedDot() then
		return false
	end

	local root = focused.transform

	for button, node in pairs(self._recommendationNodes or {}) do
		if node.data and node.redDotRegistered and self:isRewardButtonInSubtree(button, root) then
			local data = button.dataFromUList

			if data and data.isShowRedDot then
				return true
			end
		end
	end

	if self._firstTopupCardRenderer and self._firstTopupRewardTasks then
		for index = 1, 3 do
			local task = self._firstTopupRewardTasks[index]

			if task and task.taskState == ActivityConst.TaskState.Finihed_CanRecv and self:isRewardButtonInSubtree(self._firstTopupCardRenderer:getCardButton(index), root) then
				return true
			end
		end
	end

	local data = self._currentData

	if data and data.showModle == CashShopConst.ShowModle.Lottery and data.drawId and self.productInformation and self:isRewardButtonInSubtree(self.productInformation.btnBuy, root) and CashShopRedDotUtils.getLotteryRecommendationRedDotStyle(data.drawId) == RedDotConst.RedDotStyle.REWARD then
		return true
	end

	return self:hasVisibleRewardInTabList(self.ctrl.view.listTab, root) or self:hasVisibleRewardInTabList(self.listGroupTab, root)
end

function RecommendationComponent:registerFocusMove()
	if pg.global.navMgr then
		pg.global.navMgr:AddLuaFocusCursorMovedListener("RecommendationComponentFocusChange", function()
			if self.ctrl then
				self.ctrl:refreshConsoleBarState()
			end
		end)
	end
end

function RecommendationComponent:unRegisterFocusMove()
	if pg.global.navMgr then
		pg.global.navMgr:RemoveLuaFocusCursorMovedListener("RecommendationComponentFocusChange")
	end
end

function RecommendationComponent:_resolveSceneBg(itemUIBack)
	if self._currentData and self._currentData.showModle == CashShopConst.ShowModle.BattlePass then
		local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.BattlePass)
		local phase = actData and actData.activityBase and actData.activityBase.activityPhase
		local bpData = phase and BattlePassData[phase]

		if bpData and not string.isNilOrEmpty(bpData.purchaseBG) then
			return CashShopConst.SceneBgType.SCENE_3D, bpData.purchaseBG
		end
	end

	return CashShopContainerComponent._resolveSceneBg(self, itemUIBack)
end

function RecommendationComponent:_refreshBPInfo()
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.BattlePass)

	if not actData then
		return
	end

	local phase = actData.activityBase and actData.activityBase.activityPhase
	local bpData = phase and BattlePassData[phase]

	if not bpData then
		return
	end

	if self.txtBPName then
		ClientTextUtils.setText(self.txtBPName, pg.getGameString("BATTLEPASS_MAIN_TITLE"))
	end

	if self.txtBPBuff then
		ClientTextUtils.setText(self.txtBPBuff, pg.getGameString("BATTLEPASS_POPUP_BUFF"))
	end

	if self.txtBtnGoBP then
		ClientTextUtils.setText(self.txtBtnGoBP, pg.getGameString("BATTLEPASS_POPUP_BOTTLE"))
	end

	if self.txtNameUSDFText then
		ClientTextUtils.setText(self.txtNameUSDFText, pg.getGameString("BATTLEPASS_PURCHASE_GOTOPASS"))
	end

	if bpData.passPetEggId then
		if self.txtBPPetIcon then
			self.txtBPPetIcon.url = bpData.showPetImage
		end

		if self.txtBPPetName then
			ClientTextUtils.setText(self.txtBPPetName, pg.getLocalizationText(bpData.passPetName))
		end

		if self.petQualityUComponent then
			local itemInfo = LuaUIUtils.getItemInfoById(bpData.passPetEggId)

			self.petQualityUComponent:TryChangePage("Quality", itemInfo and itemInfo.quality or 0)
		end
	end

	if self.petQualityUComponent then
		self.petQualityUComponent:TryChangePage("Quality", 3)

		local objectReference1 = self.petQualityUComponent:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference1:GetRefValue("txtNameUSDFText")

		if txtNameUSDFText then
			local ratingStr = Const.STAGE_TO_RATING_STR[4] or ""

			ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(ratingStr))
		end
	end

	if self.petItemListUList and bpData.rewadPopup then
		local list = {}

		for _, entry in ipairs(bpData.rewadPopup) do
			list[#list + 1] = {
				id = entry[1],
				num = entry[2]
			}
		end

		function self.petItemListUList.luaRenderItem(btn, _, d)
			LuaUIUtils.renderRewardItem(btn, d)
		end

		self.petItemListUList:SetList(list)
	end

	local avatarComponent = self.ctrl and self.ctrl.avatarComponent

	if avatarComponent and bpData.passPetModelingId then
		local idx = CashShopConst.PetActionType.CashShop
		local movementIds = bpData.passPetMovementId
		local animKey = movementIds and movementIds[idx]
		local posXYZ = bpData.postionIndex and bpData.postionIndex[idx]
		local rotXYZ = bpData.rotationIndex and bpData.rotationIndex[idx]
		local scaleXYZ = bpData.scaleIndex and bpData.scaleIndex[idx]

		avatarComponent:showPetByModelingId(bpData.passPetModelingId, animKey, posXYZ, rotXYZ, scaleXYZ, nil, nil, nil, 0)
	end
end

function RecommendationComponent:refreshPage()
	if not self.listUList then
		return
	end

	local filtered = self.model:getRecommendationLists()
	local currentEntryKey = self:_getRecommendEntryKey(self._currentData) or self._selectedCommodityId and "commodity:" .. tostring(self._selectedCommodityId) or self._selectedRecommendationKey
	local selectedBannerKey = self._selectedBannerKey
	local hasBanner = #filtered > 0 and filtered[1].tIndex == 0
	local selectedData, selectedBannerIndex, selectedBannerSelectionIndex, selectedListCommodityId, selectedListEntryKey

	if currentEntryKey then
		if hasBanner then
			local bannerList = filtered[1].bannerList or {}

			for index, item in ipairs(bannerList) do
				if self:_getRecommendEntryKey(item) == currentEntryKey then
					selectedData = item
					selectedBannerIndex = index

					break
				end
			end
		end

		if not selectedData then
			for _, item in ipairs(filtered) do
				if item.tIndex ~= 0 and self:_getRecommendEntryKey(item) == currentEntryKey then
					selectedData = item
					selectedListCommodityId = item.commodityId
					selectedListEntryKey = currentEntryKey

					break
				end
			end
		end
	end

	if hasBanner and selectedBannerKey then
		local bannerList = filtered[1].bannerList or {}

		for index, item in ipairs(bannerList) do
			if self:_getRecommendEntryKey(item) == selectedBannerKey then
				selectedBannerSelectionIndex = index

				break
			end
		end
	end

	if not selectedData then
		if hasBanner then
			selectedBannerIndex = 1
			selectedData = filtered[1].bannerList and filtered[1].bannerList[1] or nil
		else
			selectedData = filtered[1]
			selectedListCommodityId = selectedData and selectedData.commodityId or nil
			selectedListEntryKey = self:_getRecommendEntryKey(selectedData)
		end
	end

	if hasBanner then
		local bannerList = filtered[1].bannerList or {}
		local shouldSelectBanner = selectedListEntryKey == nil

		if selectedBannerSelectionIndex == nil and #bannerList > 0 then
			if shouldSelectBanner then
				selectedBannerSelectionIndex = selectedBannerIndex or 1
			else
				selectedBannerSelectionIndex = math.max(1, math.min(self._selectedBannerIndex or 1, #bannerList))
			end
		end

		self._isBannerSelected = shouldSelectBanner
		self._bannerCurrentIndex = selectedBannerIndex or 1
		self._selectedBannerIndex = selectedBannerSelectionIndex

		local selectedBannerItem = selectedBannerSelectionIndex and bannerList[selectedBannerSelectionIndex] or nil

		self._selectedBannerKey = self:_getRecommendEntryKey(selectedBannerItem)
		self._selectedCommodityId = selectedListCommodityId
		self._selectedRecommendationKey = selectedListEntryKey
		self._selectedListIndex = nil

		if selectedListEntryKey then
			for index, item in ipairs(filtered) do
				if item.tIndex ~= 0 and self:_getRecommendEntryKey(item) == selectedListEntryKey then
					self._selectedListIndex = index - 1

					break
				end
			end
		end
	else
		self._isBannerSelected = false
		self._selectedCommodityId = selectedListCommodityId
		self._selectedRecommendationKey = selectedListEntryKey
		self._selectedListIndex = nil

		if selectedListEntryKey then
			for index, item in ipairs(filtered) do
				if self:_getRecommendEntryKey(item) == selectedListEntryKey then
					self._selectedListIndex = index - 1

					break
				end
			end
		end
	end

	self:_updateRecommendationList(self.listUList, filtered)

	if #filtered == 0 then
		self._alternateLotteryEntry = nil
		self._currentData = nil

		self:_refreshDeferredDetails(nil)
		self:_stopBannerAutoScroll()
		self:_destroyBannerController()
		self:_unbindBannerScrollEnd()
		self:_clearPreviewBeforeDisplaySwitch("all")

		local avatarComponent = self.ctrl.avatarComponent

		if avatarComponent then
			avatarComponent:hideAllEntities()
		end

		if self.productInformationUComponent then
			self.productInformationUComponent:SetActive(false)
		end

		self._showingBP = false

		if self.ctrl and self.ctrl.switchCashShopExScene then
			self.ctrl:switchCashShopExScene(nil)
		end

		if self.ctrl._refreshBPRotateConsoleBar then
			self.ctrl:_refreshBPRotateConsoleBar()
		end

		return
	end

	if not hasBanner then
		self:_stopBannerAutoScroll()
		self:_destroyBannerController()
		self:_unbindBannerScrollEnd()
	end

	if selectedData then
		self:refreshCommodInfo(selectedData)
	end
end

function RecommendationComponent:_sameRecommendationValue(a, b)
	if not Utils.isTable(a) or not Utils.isTable(b) then
		return a == b
	end

	for key, value in pairs(a) do
		if value ~= b[key] then
			return false
		end
	end

	for key in pairs(b) do
		if a[key] == nil then
			return false
		end
	end

	return true
end

function RecommendationComponent:_getRecommendationSnapshot(data)
	local startTime = Utils.getConfigTimeOfArea(data, "specialStartTime")
	local endTime = Utils.getConfigTimeOfArea(data, "specialEndTime")
	local discount = startTime and endTime and TimeUtils.isInRangeTimestamp(startTime, endTime) or false

	data.isInDiscount = discount

	local stateData = ClientCashShopUtils.getCommodityStateData(data)
	local displayEnd = ClientCashShopUtils.getCommodityDisplayEndTime(data)
	local snapshot = {}

	for key, value in pairs(data) do
		if not Utils.isTable(value) then
			snapshot[key] = value
		end
	end

	local state = ClientCashShopUtils.getCommodityStateByNormalizedData(stateData)
	local hasLimit, limitTitle, limitLeft, limitTotal = ClientCashShopUtils.getCommodityLimitInfo(data.commodityId or data.id)
	local baseCost = data.cost and data.cost[1]
	local specialCost = data.specialCost and data.specialCost[1]
	local cost = ClientCashShopUtils.getCommodityPrimaryCost(data.commodityId or data.id, 1, {
		isInDiscount = discount
	}) or discount and specialCost or baseCost

	snapshot._displayState = state
	snapshot._limitVisible, snapshot._limitTitle = hasLimit, limitTitle
	snapshot._limitLeft, snapshot._limitTotal = limitLeft, limitTotal
	snapshot._costId, snapshot._costNum = cost and cost[1], cost and cost[2]
	snapshot._baseCostNum = baseCost and baseCost[2]
	snapshot._hasSpecialCost = specialCost ~= nil
	snapshot._discountStart, snapshot._discountEnd = startTime, endTime
	snapshot._displayEnd = displayEnd
	snapshot._showEnd = displayEnd ~= nil and displayEnd > Time.getSecond()
	snapshot._unlockText = state == ClientCashShopUtils.COMMODITY_STATE.LOCKED and LuaUIUtils.getCommodityUnlockDesc(stateData) or nil
	snapshot._nameText = data.name and pg.getLocalizationText(data.name) or data.itemId and LuaUIUtils.getNameByItemId(data.itemId)
	snapshot._tagText = data.tagText and pg.getLocalizationText(data.tagText) or nil
	snapshot._discountText = discount and data.specialCostText and pg.getLocalizationText(data.specialCostText) or nil

	if not data.pic then
		local commodity = data.commodityId and ClientCashShopUtils.getCommodityData(data.commodityId) or nil
		local itemId = commodity and commodity.itemId or data.itemId
		local item = itemId and ItemData[itemId]

		snapshot._displayIcon = ClientCashShopUtils.getCommodityDisplayIcon(data, itemId)
		snapshot._displayQuality = item and item.quality
	end

	return snapshot
end

function RecommendationComponent:_getRecommendationStructureKey(entry)
	local key = tostring(entry.tIndex) .. ":" .. tostring(entry.id or entry.commodityId) .. ":" .. tostring(entry._bannerIndex)

	if entry.tIndex == 0 then
		for _, banner in ipairs(entry.bannerList or {}) do
			key = key .. "/" .. tostring(banner.id or banner.commodityId) .. ":" .. tostring(banner.tIndex)
		end
	end

	return key
end

function RecommendationComponent:_updateRecommendationList(list, entries)
	self._recommendationListStates = self._recommendationListStates or {}

	local old = self._recommendationListStates[list]
	local state = {
		keys = {},
		snapshots = {},
		entries = entries
	}
	local rebuild = not old or #old.keys ~= #entries

	for i, entry in ipairs(entries) do
		local identity = entry.id or entry.commodityId
		local isBannerContainer = list ~= self._bannerUList and entry.tIndex == 0

		state.keys[i] = self:_getRecommendationStructureKey(entry)

		if not identity and not isBannerContainer then
			rebuild = true
		end

		if old and old.keys[i] ~= state.keys[i] then
			rebuild = true
		end

		if not isBannerContainer then
			state.snapshots[i] = self:_getRecommendationSnapshot(entry)
		end
	end

	local wasUpdating = self._updatingRecommendationList

	self._updatingRecommendationList = true

	local success, changed = pcall(self._applyRecommendationList, self, list, entries, rebuild, old, state)

	self._updatingRecommendationList = wasUpdating

	if not success then
		self._recommendationListStates[list] = nil

		error(changed)
	end

	self._recommendationListStates[list] = state

	for _, node in pairs(self._recommendationNodes or {}) do
		if node.list == list and node.index ~= nil then
			node.data = entries[node.index + 1]
		end
	end

	return changed
end

function RecommendationComponent:_applyRecommendationList(list, entries, rebuild, old, state)
	if rebuild then
		list:SetList(entries)

		return true
	else
		local changed = false

		for i, entry in ipairs(entries) do
			local isBannerContainer = list ~= self._bannerUList and entry.tIndex == 0

			if isBannerContainer and NotNil(self._bannerNode) and self._bannerUList then
				changed = self:_refreshRecommendationBannerData(entry) or changed
			elseif isBannerContainer or not self:_sameRecommendationValue(old.snapshots[i], state.snapshots[i]) then
				if list == self._bannerUList then
					list:SetList(entries)

					return true
				end

				list:SetElement(i - 1, entry)

				changed = true
			end
		end

		return changed
	end
end

function RecommendationComponent._getCachedRecommendationReference(cache, key)
	local value = cache.values[key]

	if value == nil then
		value = cache.reference:GetRefValue(key)
		cache.values[key] = value or false
	end

	return value or nil
end

function RecommendationComponent:_getRecommendationNode(button)
	self._recommendationNodes = self._recommendationNodes or {}

	local node = self._recommendationNodes[button]

	if not node then
		node = {
			reference = button:GetComponent("ObjectReference"),
			values = {},
			GetRefValue = RecommendationComponent._getCachedRecommendationReference
		}

		function node.onClick()
			self:_onRecommendationItemClick(button, node.index, node.data)
		end

		function node.redDotStyle()
			local data = node.data

			if not data then
				return
			end

			if data.showModle == CashShopConst.ShowModle.FirstTopup then
				return CashShopRedDotUtils.getFirstTopupRedDotStyle()
			end

			return CashShopRedDotUtils.getLotteryRecommendationRedDotStyle(data.drawId)
		end

		self._recommendationNodes[button] = node
	end

	return node
end

function RecommendationComponent:_onRecommendationItemPooled(button)
	local node = self._recommendationNodes and self._recommendationNodes[button]

	if node then
		node.data, node.index, node.list, node.redDotRegistered = nil
	end

	button.luaClick = nil

	button:ClearRedDot()

	if button == self._bannerNode then
		self:_releaseRecommendationBanner()
	end
end

function RecommendationComponent:_releaseRecommendationBanner()
	self:_stopBannerAutoScroll()
	self:_unbindBannerScrollEnd()
	self:_destroyBannerController()

	if self._bannerLayoutFrameId then
		self:killFrameTimer(self._bannerLayoutFrameId)

		self._bannerLayoutFrameId = nil
	end

	if self._bannerUList then
		if self._recommendationListStates then
			self._recommendationListStates[self._bannerUList] = nil
		end

		for button, node in pairs(self._recommendationNodes or {}) do
			if node.list == self._bannerUList then
				node.data, node.index, node.list, node.redDotRegistered = nil

				if NotNil(button) then
					button:ClearRedDot()
				end
			end
		end
	end

	self._bannerNode = nil
	self._bannerUList = nil
	self._bannerPagePointUList = nil
	self._bannerNameText = nil
	self._bannerTagLayoutBox = nil
	self._bannerGlassLabel = nil
	self._bannerNewWidget = nil
	self._bannerDiscountWidget = nil
	self._bannerPullWidget = nil
	self._bannerDiscountCountdownWidget = nil
	self._bannerNewText = nil
	self._bannerDiscountText = nil
	self._bannerDiscountCountdownText = nil
	self._bannerPullCountDown = nil
	self._bannerDiscountCountDown = nil
	self._lastAppliedBannerIndex = nil
	self._pagePointList = nil
end

function RecommendationComponent:_getRecommendEntryKey(entry)
	if not entry then
		return nil
	end

	if entry.commodityId then
		return "commodity:" .. tostring(entry.commodityId)
	end

	if entry.id then
		return "recommend:" .. tostring(entry.id)
	end

	return nil
end

function RecommendationComponent:_isCurrentRecommendEntry(entry)
	local entryKey = self:_getRecommendEntryKey(entry)

	if not entryKey or entryKey ~= self:_getRecommendEntryKey(self._currentData) then
		return false
	end

	if entry._bannerIndex then
		return self._isBannerSelected == true and self._selectedBannerIndex == entry._bannerIndex
	end

	return self._isBannerSelected ~= true and self._selectedRecommendationKey == entryKey
end

function RecommendationComponent:renderRecommendLoop(button, index, data)
	local state = self._recommendationListStates and self._recommendationListStates[self.listUList]

	data = not self._updatingRecommendationList and state and state.entries[index + 1] or data

	local node = self:_getRecommendationNode(button)
	local objectReference = node

	node.data, node.index, node.list = data, index, self.listUList

	local bannerRayBoxTransform = objectReference:GetRefValue("rayBoxRectTransform")

	if NotNil(bannerRayBoxTransform) then
		bannerRayBoxTransform.gameObject:SetActiveEx(false)
	end

	local listUList = objectReference and objectReference:GetRefValue("listUList") or nil
	local listPagePointUList = objectReference and objectReference:GetRefValue("listPagePointUList") or nil
	local txtName = objectReference and objectReference:GetRefValue("txtName") or nil
	local btnLeft = objectReference and objectReference:GetRefValue("btnLeftUButton") or nil
	local btnRight = objectReference and objectReference:GetRefValue("btnRightUButton") or nil

	if not listUList or not listPagePointUList then
		logger:error("推荐 Banner 节点缺少轮播列表或分页点")

		return
	end

	local bannerList = data.bannerList
	local hasMultipleBanners = #bannerList > 1

	button:ClearRedDot()

	local bannerListRedDotPath = string.format(RedDotConst.RedDotPath.CASH_SHOP_LOTTERY_RECOMMEND_BANNER_LIST, CashShopConst.CategoryType.RECOMMEND)

	node.bannerRedDotStyle = node.bannerRedDotStyle or function()
		if not node.data then
			return
		end

		return CashShopRedDotUtils.getLotteryRecommendationListRedDotStyle(node.data.bannerList)
	end

	pg.global.setPreViewRedDot(bannerListRedDotPath, button, node.bannerRedDotStyle)

	node.redDotRegistered = true

	if self._bannerNode ~= button then
		self:_bindBannerTagReferences(objectReference)
	end

	self._bannerNode = button
	self._bannerNameText = txtName
	self._bannerList = bannerList
	self._bannerCurrentIndex = math.max(1, math.min(self._bannerCurrentIndex or 1, #bannerList))
	self._bannerUList = listUList
	self._bannerPagePointUList = hasMultipleBanners and listPagePointUList or nil

	self:_ensureBannerController(listUList)
	self._bannerController:setEnabled(hasMultipleBanners)
	button:TryChangePage("SwitchBtn", 0)

	if btnLeft then
		node.onLeft = node.onLeft or function()
			self:_changeBannerByButton(-1)
		end
		btnLeft.luaClick = node.onLeft
	end

	if btnRight then
		node.onRight = node.onRight or function()
			self:_changeBannerByButton(1)
		end
		btnRight.luaClick = node.onRight
	end

	listPagePointUList.gameObject:SetActiveEx(hasMultipleBanners)

	if hasMultipleBanners then
		self:_bindBannerScrollEnd(listUList)
	else
		self:_stopBannerAutoScroll()
		self:_unbindBannerScrollEnd()
	end

	node.renderPoint = node.renderPoint or function(pointBtn, pointIdx, _)
		self:_renderBannerPagePoint(pointBtn, pointIdx)
	end
	listPagePointUList.luaRenderItem = node.renderPoint
	node.renderBanner = node.renderBanner or function(bannerBtn, bannerIdx, bannerData)
		self:renderItem(bannerBtn, bannerIdx, bannerData)

		bannerBtn.navForceNonInteractable = true
	end
	listUList.luaRenderItem = node.renderBanner
	listUList.luaSelectedChanged = nil
	node.onBannerClick = node.onBannerClick or function()
		self:_syncBannerSelectionFromList(listUList, self._bannerCurrentIndex, true, nil, true)
	end
	button.luaClick = node.onBannerClick

	self:_updateRecommendationList(listUList, self:_buildIndexedBannerList(bannerList))
	self:_onBannerSelected(self._bannerCurrentIndex, false)
	self:_refreshBannerSelection()
	self:_scheduleBannerLayoutRefresh()
	self:_startBannerAutoScroll()
end

function RecommendationComponent:_refreshRecommendationBannerData(data)
	self._bannerList = data.bannerList or {}
	self._bannerCurrentIndex = math.max(1, math.min(self._bannerCurrentIndex or 1, #self._bannerList))

	local changed = self:_updateRecommendationList(self._bannerUList, self:_buildIndexedBannerList(self._bannerList))

	if #self._bannerList == 1 then
		self:_scheduleBannerLayoutRefresh()
	end

	local sameIndex = self._lastAppliedBannerIndex == self._bannerCurrentIndex

	if changed or not sameIndex then
		self:_onBannerSelected(self._bannerCurrentIndex, false, changed, sameIndex and not changed)
	end

	if changed or self._appliedBannerSelected ~= self._isBannerSelected or self._appliedSelectedBannerIndex ~= self._selectedBannerIndex then
		if self._bannerNode then
			self._bannerNode:TryChangePage("Select", self._isBannerSelected and 1 or 0)
		end

		self:_refreshBannerSelection()
	end

	return changed
end

function RecommendationComponent:_bindBannerTagReferences(objectReference)
	self._bannerTagLayoutBox = objectReference:GetRefValue("tagLayoutBox")
	self._bannerGlassLabel = objectReference:GetRefValue("labelGlass")

	local newTransform = objectReference:GetRefValue("newTagTransform")
	local discountTransform = objectReference:GetRefValue("discountTagTransform")
	local pullTransform = objectReference:GetRefValue("pullTagTransform")
	local discountCountdownTransform = objectReference:GetRefValue("discountCountdownTransform")

	self._bannerNewWidget = NotNil(newTransform) and newTransform:GetComponent("UWidget") or nil
	self._bannerDiscountWidget = NotNil(discountTransform) and discountTransform:GetComponent("UWidget") or nil
	self._bannerPullWidget = NotNil(pullTransform) and pullTransform:GetComponent("UWidget") or nil
	self._bannerDiscountCountdownWidget = NotNil(discountCountdownTransform) and discountCountdownTransform:GetComponent("ULayoutBox") or nil
	self._bannerNewText = objectReference:GetRefValue("newTagUSDFText")
	self._bannerDiscountText = objectReference:GetRefValue("discountTagUSDFText")
	self._bannerDiscountCountdownText = objectReference:GetRefValue("discountCountdownUSDFText")
	self._bannerPullCountDown = objectReference:GetRefValue("pullUCountDown")
	self._bannerDiscountCountDown = objectReference:GetRefValue("discountUCountDown")
end

function RecommendationComponent:_renderBannerTags(data)
	if self._bannerNode then
		self:_renderRecommendationSubText(self:_getRecommendationNode(self._bannerNode), data)
	end

	local showGlass = ClientCashShopUtils.renderCommodityGlassLabel(self._bannerGlassLabel, data)
	local specialStartTime = Utils.getConfigTimeOfArea(data, "specialStartTime")
	local specialEndTime = Utils.getConfigTimeOfArea(data, "specialEndTime")
	local endTime = ClientCashShopUtils.getCommodityDisplayEndTime(data)
	local showPull = endTime ~= nil and endTime > Time.getSecond()
	local isInDiscount = specialStartTime and specialEndTime and TimeUtils.isInRangeTimestamp(specialStartTime, specialEndTime) or false

	data.isInDiscount = isInDiscount

	local showNew = data.tagText and true or false

	if self._bannerNewWidget then
		self._bannerNewWidget:SetActive(showNew)
	end

	if self._bannerTagLayoutBox then
		self._bannerTagLayoutBox:SetActive(showNew or isInDiscount or showPull or showGlass)
	end

	if data.tagText and self._bannerNewText then
		ClientTextUtils.setText(self._bannerNewText, pg.getLocalizationText(data.tagText))
	end

	if self._bannerDiscountWidget then
		self._bannerDiscountWidget:SetActive(isInDiscount)
	end

	if isInDiscount and self._bannerDiscountText then
		ClientTextUtils.setText(self._bannerDiscountText, pg.getLocalizationText(data.specialCostText))
	end

	if self._bannerDiscountCountdownWidget then
		self._bannerDiscountCountdownWidget:SetActive(isInDiscount)
	end

	if isInDiscount and self._bannerDiscountCountdownText then
		ClientTextUtils.setText(self._bannerDiscountCountdownText, pg.getGameString("SHOP_DISCOUNT"))
	end

	if isInDiscount and self._bannerDiscountCountDown then
		LuaUIUtils.setCountDownTime(self._bannerDiscountCountDown, specialEndTime, UIConst.TimeType.OneTime)
	end

	if self._bannerPullWidget then
		self._bannerPullWidget:SetActive(showPull)
	end

	if self._bannerPullCountDown then
		self._bannerPullCountDown.gameObject:SetActiveEx(showPull)

		if showPull then
			LuaUIUtils.setCountDownTime(self._bannerPullCountDown, endTime, UIConst.TimeType.OneTime)
		else
			self._bannerPullCountDown:Stop()
		end
	end
end

function RecommendationComponent:_changeBannerByButton(offset)
	if not self._bannerList or not self._bannerUList or #self._bannerList <= 1 then
		return
	end

	local targetIndex = self._bannerCurrentIndex + offset

	if targetIndex < 1 or targetIndex > #self._bannerList then
		return
	end

	self:_stopBannerAutoScroll()
	self:_syncBannerSelectionFromList(self._bannerUList, targetIndex, true, false)
	self:_startBannerAutoScroll()
end

function RecommendationComponent:_ensureBannerController(listUList)
	if self._bannerController and self._bannerControllerList == listUList then
		return
	end

	self:_destroyBannerController()

	self._bannerControllerList = listUList
	self._bannerController = DiscreteBannerController.new(listUList, {
		getCurrentIndex = function()
			return self._bannerCurrentIndex
		end,
		getItemCount = function()
			return self._bannerList and #self._bannerList or 0
		end,
		onSwitch = function(targetIndex)
			self:_syncBannerSelectionFromList(self._bannerUList, targetIndex, true, false)
		end,
		onDragBegin = function()
			self:_stopBannerAutoScroll()
		end,
		onDragEnd = function()
			self:_startBannerAutoScroll()
		end
	})
end

function RecommendationComponent:_destroyBannerController()
	if self._bannerController then
		self._bannerController:destroy()

		self._bannerController = nil
	end

	self._bannerControllerList = nil
end

function RecommendationComponent:_renderBannerPagePoint(pointBtn, pointIdx)
	local showType = pointIdx + 1 == self._bannerCurrentIndex and 5 or 0

	pointBtn:TryChangePage("button", showType)
end

function RecommendationComponent:_scheduleBannerLayoutRefresh()
	if self._bannerLayoutFrameId then
		self:killFrameTimer(self._bannerLayoutFrameId)
	end

	local list = self._bannerUList

	self._bannerLayoutFrameId = self:startFrameTimer(function()
		self._bannerLayoutFrameId = nil

		if self._bannerUList ~= list or IsNil(list) then
			return
		end

		if #self._bannerList == 1 then
			list:SetScrollDisabled(false)
			list:GoToIndex(0, true)
			list:SetScrollDisabled(true)
		else
			self:_refreshPagePoints()
		end
	end, #self._bannerList == 1 and 1 or 2)
end

function RecommendationComponent:_bindBannerScrollEnd(listUList)
	if self._bannerScrollEndTarget == listUList then
		return
	end

	self:_unbindBannerScrollEnd()

	if not listUList then
		return
	end

	self._bannerScrollEndCallback = self._bannerScrollEndCallback or function()
		if self._isAutoBannerScrolling then
			self._isAutoBannerScrolling = false

			return
		end

		local _, snappingBannerIndex = self:_getBannerSnapIndex(self._bannerUList)

		self:_syncBannerSelectionFromList(self._bannerUList, snappingBannerIndex, true)
	end

	listUList:RegisterToScrollEndEvent(self._bannerScrollEndCallback)

	self._bannerScrollEndTarget = listUList
end

function RecommendationComponent:_unbindBannerScrollEnd()
	if self._bannerScrollEndTarget and self._bannerScrollEndCallback then
		self._bannerScrollEndTarget:UnRegisterToScrollEndEvent(self._bannerScrollEndCallback)
	end

	self._bannerScrollEndTarget = nil
end

function RecommendationComponent:_getBannerSnapIndex(uList)
	if not uList then
		return nil, nil
	end

	local childButtons = uList:GetAllChildrenButtons()

	if not childButtons or childButtons.Length <= 0 then
		return nil, nil
	end

	local centerPosX = uList.transform.position.x
	local nearestButton, nearestChildIndex, nearestDistance

	for i = 0, childButtons.Length - 1 do
		local childButton = childButtons[i]

		if childButton and not IsNil(childButton) then
			local distance = math.abs(childButton.transform.position.x - centerPosX)

			if not nearestDistance or distance < nearestDistance then
				nearestDistance = distance
				nearestButton = childButton
				nearestChildIndex = uList:GetChildIndex(childButton)
			end
		end
	end

	if not nearestButton or nearestChildIndex == nil or nearestChildIndex < 0 then
		return nil, nil
	end

	local bannerData = nearestButton.dataFromUList
	local bannerIndex = bannerData and bannerData._bannerIndex or nearestChildIndex + 1

	return nearestChildIndex, bannerIndex
end

function RecommendationComponent:_syncBannerSelectionFromList(uList, targetBannerIndex, shouldUpdateSelection, instant, forceRefresh)
	if self._updatingRecommendationList then
		return
	end

	if not uList or not self._bannerList or #self._bannerList == 0 then
		return
	end

	local selectedBannerData = uList.selectedItem
	local newIndex = targetBannerIndex or selectedBannerData and selectedBannerData._bannerIndex or nil

	if not newIndex then
		local selectedIndex = uList.selectedIndex

		if type(selectedIndex) == "number" and selectedIndex >= 0 then
			newIndex = selectedIndex + 1
		end
	end

	if not newIndex then
		local _, snappingBannerIndex = self:_getBannerSnapIndex(uList)

		newIndex = snappingBannerIndex
	end

	if not newIndex then
		return
	end

	if newIndex < 1 or newIndex > #self._bannerList then
		return
	end

	local shouldRefreshSelection = shouldUpdateSelection and (not self._isBannerSelected or self._selectedBannerIndex ~= newIndex or self._selectedListIndex ~= nil or self._selectedRecommendationKey ~= nil)

	if newIndex == self._bannerCurrentIndex and not shouldRefreshSelection and not forceRefresh then
		return
	end

	local oldIndex = self._selectedListIndex

	if shouldUpdateSelection then
		self._isBannerSelected = true
		self._selectedBannerIndex = newIndex
		self._selectedBannerKey = self:_getRecommendEntryKey(self._bannerList[newIndex])
		self._selectedCommodityId = nil
		self._selectedRecommendationKey = nil
		self._selectedListIndex = nil
	end

	self:_onBannerSelected(newIndex, nil, instant)

	if shouldRefreshSelection then
		self:_refreshSelectionElements(oldIndex, nil)
	end

	selectedBannerData = self._bannerList[newIndex]

	if selectedBannerData then
		self:refreshCommodInfo(selectedBannerData)
	end
end

function RecommendationComponent:_buildIndexedBannerList(bannerList)
	local list = self._indexedBannerList or {}

	self._indexedBannerList = list

	for i, item in ipairs(bannerList) do
		local entry = list[i] or {}

		if entry ~= item then
			for k in pairs(entry) do
				entry[k] = nil
			end

			for k, v in pairs(item) do
				entry[k] = v
			end
		end

		entry._bannerIndex = i
		list[i] = entry
	end

	for i = #list, #bannerList + 1, -1 do
		list[i] = nil
	end

	return list
end

function RecommendationComponent:_onBannerSelected(bannerIndex, shouldRefreshBannerList, instant, keepPosition)
	if not self._bannerList or not NotNil(self._bannerUList) then
		return
	end

	local count = #self._bannerList

	if count == 0 then
		return
	end

	local previousIndex = self._bannerCurrentIndex

	self._bannerCurrentIndex = (bannerIndex - 1) % count + 1

	if count > 1 and not keepPosition then
		self._bannerUList:GoToIndex(self._bannerCurrentIndex - 1, instant == true)
	end

	self:_refreshPagePoints()

	local bannerData = self._bannerList[self._bannerCurrentIndex]

	if self._bannerNameText and bannerData then
		ClientTextUtils.setText(self._bannerNameText, bannerData.name and pg.getLocalizationText(bannerData.name) or LuaUIUtils.getNameByItemId(bannerData.itemId))
	end

	if bannerData then
		self:_renderBannerTags(bannerData)
	end

	if self._bannerNode then
		self._bannerNode:TryChangePage("Select", self._isBannerSelected and 1 or 0)

		local switchPage = 0

		if count > 1 then
			switchPage = self._bannerCurrentIndex == 1 and 1 or self._bannerCurrentIndex == count and 2 or 3
		end

		self._bannerNode:TryChangePage("SwitchBtn", switchPage)

		if previousIndex ~= self._bannerCurrentIndex then
			self._bannerNode:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
		end
	end

	if shouldRefreshBannerList ~= false then
		self:_refreshBannerSelection()
	end

	self._lastAppliedBannerIndex = self._bannerCurrentIndex
end

function RecommendationComponent:_refreshPagePoints()
	if not self._bannerPagePointUList or not self._bannerList then
		return
	end

	if self._pagePointList ~= self._bannerPagePointUList or self._pagePointCount ~= #self._bannerList then
		self._pagePointList = self._bannerPagePointUList
		self._pagePointCount = #self._bannerList

		self._bannerPagePointUList:SetList(self._bannerList)
	end

	local pointButtons = self._bannerPagePointUList:GetAllButtons()

	if pointButtons and pointButtons.Length > 0 then
		for i = 0, pointButtons.Length - 1 do
			self:_renderBannerPagePoint(pointButtons[i], i)
		end
	else
		self._bannerPagePointUList:RefreshList(true)
	end
end

function RecommendationComponent:_refreshBannerSelection()
	if not self._bannerUList then
		return
	end

	local buttons = self._bannerUList:GetAllChildrenButtons()

	if not buttons then
		return
	end

	for i = 0, buttons.Length - 1 do
		local button = buttons[i]

		if NotNil(button) then
			local data = button.dataFromUList

			button:SetSelected(self._isBannerSelected == true and data ~= nil and data._bannerIndex == self._selectedBannerIndex)
		end
	end

	self._appliedBannerSelected = self._isBannerSelected
	self._appliedSelectedBannerIndex = self._selectedBannerIndex
end

function RecommendationComponent:_startBannerAutoScroll()
	if not self._bannerList or #self._bannerList <= 1 then
		self:_stopBannerAutoScroll()

		return
	end

	if self._bannerTimer then
		return
	end

	self._bannerTimer = TimerManager.addRepeatTimer(RecommendationComponent.BANNER_AUTO_SCROLL_INTERVAL, function()
		self._isAutoBannerScrolling = true

		self:_onBannerSelected(self._bannerCurrentIndex + 1, false)
	end)
end

function RecommendationComponent:_stopBannerAutoScroll()
	if self._bannerTimer then
		TimerManager.removeTimer(self._bannerTimer)

		self._bannerTimer = nil
	end

	self._isAutoBannerScrolling = false
end

function RecommendationComponent:onBeforeExitPage()
	self._alternateLotteryEntry = nil
	self._detailPageActive = false
	self._detailShowMode = nil

	if NotNil(self.monthlyCardNewUContainer) then
		self.monthlyCardNewUContainer:SetActive(false)
	end

	if NotNil(self.passNewUContainer) then
		self.passNewUContainer:SetActive(false)
	end

	if NotNil(self.firstTopupNewUContainer) then
		self.firstTopupNewUContainer:SetActive(false)
	end

	if NotNil(self.productInformationUComponent) then
		self.productInformationUComponent:SetActive(false)
	end

	self:_releaseRecommendationBanner()
	CashShopContainerComponent.onBeforeExitPage(self)
end

function RecommendationComponent:onEnterPage(tabId)
	self._detailPageActive = true

	CashShopContainerComponent.onEnterPage(self, tabId)
	logger:info("RecommendationComponent:onEnterPage")
	self:ShowStoreIcon()
	self:registerFocusMove()
end

function RecommendationComponent:onExitPage()
	CashShopContainerComponent.onExitPage(self)
	logger:info("RecommendationComponent:onExitPage")
	self:HideStoreIcon()
	self:unRegisterFocusMove()
end

function RecommendationComponent:onDestroy()
	if NotNil(self.listUList) then
		self.listUList.luaSetToPool = nil
	end

	self._recommendationNodes = nil
	self._recommendationListStates = nil
	self._indexedBannerList = nil
	self._pagePointList = nil
	self._detailPageActive = false
	self._recommendationDetails = nil

	self:_stopBannerAutoScroll()

	if self._bannerLayoutFrameId then
		self:killFrameTimer(self._bannerLayoutFrameId)

		self._bannerLayoutFrameId = nil
	end

	self:_destroyBannerController()
	self:_unbindBannerScrollEnd()

	if self._firstTopupCardRenderer then
		self._firstTopupCardRenderer:dispose()

		self._firstTopupCardRenderer = nil
	end

	self._firstTopupRewardTasks = nil
	self.firstTopupComponent = nil

	CashShopContainerComponent.onDestroy(self)
	self:HideStoreIcon()
end

function RecommendationComponent:HideStoreIcon()
	if pg.setPSIconUIVisiable("RecommendationComponent", false) == false and PlatformBridgeLuaFacade.supportsCommerce() then
		PlatformBridgeLuaFacade.HideStoreIcon()
	end
end

function RecommendationComponent:ShowStoreIcon()
	if PlatformBridgeLuaFacade.supportsCommerce() then
		PlatformBridgeLuaFacade.DisplayStoreIcon(1)
	end

	pg.setPSIconUIVisiable("RecommendationComponent", true)
end

function RecommendationComponent:_renderRecommendationSubText(objectReference, data)
	local banner = objectReference:GetRefValue("bannerUWidget")

	if not NotNil(banner) then
		return
	end

	local text = objectReference:GetRefValue("subTextUSDFText")
	local desc = data and data.dec
	local visible = desc ~= nil and desc ~= "" and desc ~= 0 and desc ~= false

	banner:SetActive(visible)

	if NotNil(text) then
		local content = ""

		if visible then
			content = type(desc) == "number" and pg.getLocalizationText(desc) or pg.getGameString(desc)
		end

		ClientTextUtils.setText(text, content)
	end
end

function RecommendationComponent:_refreshAccessoryPackageItemState(button, data)
	local commodityInfo = data and data.commodityId and ClientCashShopUtils.getCommodityData(data.commodityId) or nil
	local isAccessoryPackage = tonumber(commodityInfo and commodityInfo.avatarType) == CashShopConst.CommodityAvatarType.ACCESSORY_PACKAGE

	if not isAccessoryPackage then
		return
	end

	if ClientCashShopUtils.getCommodityState(data) == ClientCashShopUtils.COMMODITY_STATE.SOLDOUT then
		button:TryChangePage("State", 2)
	end
end

function RecommendationComponent:renderItem(button, index, data)
	local list = data._bannerIndex and self._bannerUList or self.listUList
	local state = self._recommendationListStates and self._recommendationListStates[list]

	data = not self._updatingRecommendationList and state and state.entries[index + 1] or data

	local node = self:_getRecommendationNode(button)

	node.data, node.index = data, index
	node.list = list

	self:_renderRecommendationSubText(node, data)

	node.redDotRegistered = nil

	button:ClearRedDot()

	if data._bannerIndex then
		local objectReference = node
		local imgBanner = objectReference and objectReference:GetRefValue("imgBanner")

		if imgBanner and data.pic then
			imgBanner.url = data.pic
		end

		if objectReference and objectReference:GetRefValue("newUWidget") then
			ClientCashShopUtils.renderCommodityItem(button, data, node)
		end
	else
		ClientCashShopUtils.renderCommodityItem(button, data, node)
	end

	self:_refreshAccessoryPackageItemState(button, data)

	if data.showModle == CashShopConst.ShowModle.FirstTopup then
		local treePath = string.format(RedDotConst.RedDotPath.CASH_SHOP_FIRST_TOPUP_ITEM, CashShopConst.CategoryType.RECOMMEND)

		pg.global.setPreViewRedDot(treePath, button, node.redDotStyle)

		node.redDotRegistered = true
	elseif not data._bannerIndex and data.showModle == CashShopConst.ShowModle.Lottery and data.drawId then
		local treePath = string.format(RedDotConst.RedDotPath.CASH_SHOP_LOTTERY_RECOMMEND_ITEM, CashShopConst.CategoryType.RECOMMEND, data.drawId)

		pg.global.setPreViewRedDot(treePath, button, node.redDotStyle)

		node.redDotRegistered = true
	end

	button.luaClick = node.onClick

	if data._bannerIndex then
		button:SetSelected(self._isBannerSelected and data._bannerIndex == self._selectedBannerIndex)
	else
		button:SetSelected(not self._isBannerSelected and self._selectedRecommendationKey ~= nil and self:_getRecommendEntryKey(data) == self._selectedRecommendationKey)
	end
end

function RecommendationComponent:_onRecommendationItemClick(button, index, data)
	if not data then
		return
	end

	if data._bannerIndex then
		if self:_isCurrentRecommendEntry(data) then
			button:SetSelected(true)

			if not self.productInformation and not self:_usesIndependentDetails(data.showModle) then
				self:refreshCommodInfo(data)
			end

			return
		end

		local oldIndex = self._selectedListIndex

		self._isBannerSelected = true
		self._selectedBannerIndex = data._bannerIndex
		self._selectedBannerKey = self:_getRecommendEntryKey(data)
		self._selectedCommodityId = nil
		self._selectedRecommendationKey = nil
		self._selectedListIndex = nil

		self:_onBannerSelected(data._bannerIndex)
		self:_refreshSelectionElements(oldIndex, nil)
		self:refreshCommodInfo(data)
	else
		if self:_isCurrentRecommendEntry(data) then
			button:SetSelected(true)

			if not self.productInformation and not self:_usesIndependentDetails(data.showModle) then
				self:refreshCommodInfo(data)
			end

			return
		end

		local oldIndex = self._selectedListIndex

		self._isBannerSelected = false

		if self._bannerNode then
			self._bannerNode:TryChangePage("Select", 0)
		end

		self._selectedCommodityId = data.commodityId
		self._selectedRecommendationKey = self:_getRecommendEntryKey(data)
		self._selectedListIndex = index

		if self._bannerUList then
			self:_refreshBannerSelection()
		end

		self:_refreshSelectionElements(oldIndex, index)
		self:refreshCommodInfo(data)
	end
end

function RecommendationComponent:onBuyItemResult(result)
	if result.success then
		self.model:clearItemCache()
		self:refreshPage()
	end
end

function RecommendationComponent:onBattlePassChange()
	if not self.listUList then
		return
	end

	self:refreshPage()
end

return RecommendationComponent
