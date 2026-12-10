-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationConsecrate\\HomeSeasonStationConsecrateCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local EventConst = require("Common.Const.EventConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Utils = require("Common.Utils.Utils")
local NoticeDef = require("Common.NoticeDef")
local HotkeyConst = require("Const.HotkeyConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local HomeSeasonConfigData = require("Data.home_season_config_data")
local ItemData = require("Data.item_data")
local HomelandFormulaData = require("Data.homeland_formula_data")
local HomeSeasonStationConsecrateModel = require("Guis.Panels.HomeSeasonStationConsecrate.HomeSeasonStationConsecrateModel")
local HomeSeasonStationConsecrateView = require("Guis.Panels.HomeSeasonStationConsecrate.HomeSeasonStationConsecrateView")
local HomeSeasonStationConsecrateCtrl = Class.LightClass("HomeSeasonStationConsecrateCtrl", UICtrl)

HomeSeasonStationConsecrateCtrl.modelClz = HomeSeasonStationConsecrateModel
HomeSeasonStationConsecrateCtrl.viewClz = HomeSeasonStationConsecrateView
HomeSeasonStationConsecrateCtrl.REFRESH_OPACITY_TWEEN_ID = -568392698
HomeSeasonStationConsecrateCtrl.ORDER_PAGE = {
	[HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE] = 0,
	[HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF] = 1,
	[HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_OTHER] = 2,
	[HomeSeasonStationConsecrateModel.ORDER_STATE_COMPLETED] = 3
}
HomeSeasonStationConsecrateCtrl.QUALITY_PAGE = {
	nil,
	nil,
	0,
	1,
	2
}
HomeSeasonStationConsecrateCtrl.ORDER_ERROR_NOTICE = {
	activity_unavailable = NoticeDef.HOME_SEASON_EVENT_NOT_OPEN,
	refresh_item_insufficient = NoticeDef.ITEM_COUNT_LACK,
	refresh_cooldown = NoticeDef.HOME_SEASON_ORDER_REFRESH_COOLDOWN,
	camp_route_missing = NoticeDef.HOME_CAR_CAMP_NOT_VALID,
	claim_count_exhausted = NoticeDef.HOME_SEASON_ORDER_CLAIM_LIMIT,
	activity_unavailable_or_refresh_limit = NoticeDef.HOME_ORDER_PAY_REFRESH_LIMIT
}
HomeSeasonStationConsecrateCtrl.messages = {
	[MessageName.HOME_SEASON_CHANGE] = {
		"onSeasonChanged",
		true
	},
	[MessageName.HOME_SEASON_STAGE_CHANGE] = {
		"onSeasonChanged",
		true
	},
	[MessageName.HOME_CUR_CAMP_STATIC_ID_CHANGED] = {
		"onSeasonChanged",
		true
	},
	[MessageName.HOME_SEASON_STATION_TASK_CHANGED] = {
		"onConstructionStateChanged",
		true
	},
	[MessageName.HOME_SEASON_STATION_ORDER_RESULT] = {
		"onOrderResult",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onMaterialCountChanged",
		true
	},
	[MessageName.HOMELAND_ITEM_MAP_CHANGED] = {
		"onMaterialCountChanged",
		true
	},
	[MessageName.CURRENCY_CHANGE] = {
		"onCurrencyChanged",
		true
	}
}

function HomeSeasonStationConsecrateCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.languageChangedCallback = CallbackHandler(self, "onLanguageChanged")

	pg.global.eventEmitter:addEventListener(EventConst.ON_LANGUAGE_CHANGED, self.languageChangedCallback)
end

function HomeSeasonStationConsecrateCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	function self.view.btnViewDetailUButton.luaClick()
		self:onViewDetailClick()
	end

	self.view.btnRuleInfoUButton.enabledTooltip = false

	function self.view.btnRuleInfoUButton.luaClick(navConfirm)
		if navConfirm then
			return
		end

		pg.global.ui.tips:openEventRuleDesc(pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RULE_TIP"))
	end

	self.view.btnRuleInfoUButton:SetHotkeyConsoleBar("CONSOLE_BAR_RULES_DESCRIPTION", 0)

	function self.view.listTaskUList.luaRenderItem(button, index, data)
		self:renderOrderItem(button, index, data)
	end
end

function HomeSeasonStationConsecrateCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.info = info or {}
	self.campChangedTipShown = false
	self.automaticRefreshRequestTs = nil
	self.automaticRefreshRetryPending = nil
	self.orderRequests = {}

	self.model:setInfo(self.info)

	self.waitingForInitialState = not self.model.hasData

	local targetTs = self:getAutomaticRefreshTargetTs()

	self.automaticRefreshRequestTs = targetTs <= Time.secondCache and targetTs or nil

	self:requestConstructionOrders()
	self:refreshView(true)
end

function HomeSeasonStationConsecrateCtrl:requestConstructionOrders()
	local view = self.view

	pg.me:serverMsg("RPC_CS_RefreshHomeSeasonConstructionOrders", function(response)
		if self.view ~= view or self:checkUIClosing() then
			return
		end

		if Utils.isTable(response) and Utils.isTable(response[1]) then
			response = response[1]
		end

		if not response.flag and (response.reason == "activity_unavailable" or response.reason == "camp_route_missing") then
			pg.global.showBubbleMessage(HomeSeasonStationConsecrateCtrl.ORDER_ERROR_NOTICE[response.reason])
			self:onConstructionStateChanged({
				refreshFailed = true
			})
		end
	end)
end

function HomeSeasonStationConsecrateCtrl:onPostOpen()
	local found, button = self.view.listTaskUList:TryGetChildAt(0)

	if found then
		self.view.listTaskUList:SetNavGroupDefaultItem(button)

		if pg.game.input:isUsingGamepad() then
			pg.global.navMgr:FocusItem(button)
		end
	end
end

function HomeSeasonStationConsecrateCtrl:onSeasonChanged()
	if self.view then
		self:close()
	end
end

function HomeSeasonStationConsecrateCtrl:onLanguageChanged()
	if self._isOpen and self.view then
		self.model:setInfo(self.info)
		self:refreshView(true)
	end
end

function HomeSeasonStationConsecrateCtrl:onConstructionStateChanged(payload)
	if not self.view then
		return
	end

	self.model:setInfo(self.info)

	local wasWaiting = self.waitingForInitialState

	if self.model.hasData or Utils.isTable(payload) and payload.refreshFailed then
		self.waitingForInitialState = false
	end

	local refreshState = Utils.isTable(payload) and payload.refreshState
	local targetTs = self.automaticRefreshRequestTs

	if refreshState and targetTs and self.model.hasData and refreshState.seasonId == self.model.seasonId and targetTs > (tonumber(refreshState.refreshTs) or 0) and targetTs > (tonumber(self.model.constructionState.refreshTs) or 0) then
		self.automaticRefreshRetryPending = true
	end

	self:refreshView()

	if wasWaiting and self.model.hasData then
		self:onPostOpen()
	end
end

function HomeSeasonStationConsecrateCtrl:isOrderActivityOpen()
	local player = pg.me

	return player.homeSeasonId == self.model.seasonId and HomeSeasonUtils.isSeasonAvailable(player) and HomeSeasonUtils.isHomeSeasonStationBuildStage(self.model.seasonId, player.homeSeasonStageId)
end

function HomeSeasonStationConsecrateCtrl:onMaterialCountChanged()
	if self.view and self.model.hasData then
		self:refreshOrders()
	end
end

function HomeSeasonStationConsecrateCtrl:onCurrencyChanged()
	if self.view and self.model.hasData then
		self.view.listCurrencyUList:RefreshList()
	end
end

function HomeSeasonStationConsecrateCtrl:onOrderResult(payload)
	self:onOrderResponse(payload.response, payload.isRefresh, payload.orderId)
end

function HomeSeasonStationConsecrateCtrl:onOrderResponse(response, isRefresh, orderId)
	if Utils.isTable(response) and Utils.isTable(response[1]) then
		response = response[1]
	end

	local request = self.orderRequests[orderId]

	if not request or request.isRefresh ~= isRefresh or request.order then
		return
	end

	local success = Utils.isTable(response) and response.flag == true

	if success and response.pending then
		return
	end

	if success and isRefresh then
		request.order = response.order
	else
		self.orderRequests[orderId] = nil
	end

	if not self.view then
		return
	end

	local reason = Utils.isTable(response) and response.reason

	if pg.space and (pg.space:isHomeland() or pg.space:isHomeCamp()) and (success or reason ~= "activity_unavailable" and reason ~= "camp_route_missing" and reason ~= "refresh_item_insufficient" and reason ~= "refresh_cooldown" and reason ~= "claim_count_exhausted" and reason ~= "activity_unavailable_or_daily_limit" and reason ~= "activity_unavailable_or_refresh_limit") then
		self:requestConstructionOrders()
	end

	self.model:setInfo(self.info)
	self:refreshView()

	if not success then
		if reason == "activity_unavailable_or_daily_limit" then
			self:showCampChangedTip()

			return
		end

		if reason == "already_claimed" then
			pg.global.ui.tips:showTextTip(pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RECEIVED"))

			return
		end

		local noticeId = HomeSeasonStationConsecrateCtrl.ORDER_ERROR_NOTICE[reason] or NoticeDef.INTERACT_COND_CHECK_FAILED

		pg.global.showBubbleMessage(noticeId)

		return
	end

	if not self.model.hasData then
		return
	end

	if isRefresh then
		for index, data in ipairs(self.orderData) do
			if data.orderId == orderId then
				self:playOrderRefreshAnimation(index)

				break
			end
		end
	elseif request.playSubmitVx then
		self.view.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end
end

function HomeSeasonStationConsecrateCtrl:playOrderRefreshAnimation(index)
	local found, button = self.view.listTaskUList:TryGetChildAt(index - 1)

	if not found or not button.isVisible then
		return
	end

	button:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
end

function HomeSeasonStationConsecrateCtrl:onSubmitOrderClick(data, confirmedReplace)
	if self.orderRequests[data.orderId] or not self.model.hasData then
		return
	end

	if self.model.campSubmitBlocked then
		self:showCampChangedTip()

		return
	end

	if not self:isOrderActivityOpen() then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)

		return
	end

	if data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE and pg.me.homeSeasonSubmitClaimCount <= 0 and not self.model:hasClaimedOrder() then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_ORDER_CLAIM_LIMIT)

		return
	end

	if data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE and not confirmedReplace then
		for _, order in ipairs(self.model.constructionState.orders) do
			if not order.submitted and tostring(order.claimedByUid or "") == tostring(pg.me.uid) then
				local version = self.model.constructionState.version

				pg.global.showConfirmMsgRaw(pg.getGameString("RELEASE_WARN"), pg.getGameString("HOME_SEASON_STATION_CONSECRATE_REPLACE_CONFIRM"), function()
					if not self.view or not self.model.hasData then
						return
					end

					if self.model.constructionState.version ~= version then
						self.model:setInfo(self.info)
						self:refreshView()

						return
					end

					self:onSubmitOrderClick(data, true)
				end)

				return
			end
		end
	end

	if data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF then
		local ownedCount = ClientUtils.getItemCountById(data.itemId) + ClientUtils.getHomelandItemCountById(data.itemId)

		if ownedCount < data.needCount then
			pg.global.showBubbleMessage(NoticeDef.ITEM_COUNT_LACK)

			return
		end
	end

	local request = {
		isRefresh = false,
		playSubmitVx = data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF
	}

	self.orderRequests[data.orderId] = request

	self:refreshOrders()
	pg.me:reqSubmitHomeSeasonConstructionOrder(data.orderId, function(response)
		if self.orderRequests[data.orderId] ~= request then
			return
		end

		self:onOrderResponse(response, false, data.orderId)
	end)
end

function HomeSeasonStationConsecrateCtrl:requestRefreshOrder(data)
	if self.orderRequests[data.orderId] or not self.view or not self.model.hasData then
		return
	end

	if not self.model:canRefreshOrder(data.orderId) then
		return
	end

	if self.model.campSubmitBlocked then
		self:showCampChangedTip()

		return
	end

	if not self:isOrderActivityOpen() then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)

		return
	end

	local request = {
		isRefresh = true
	}

	self.orderRequests[data.orderId] = request

	self:refreshOrders()
	pg.me:reqRefreshHomeSeasonConstructionOrder(data.orderId, function(response)
		if self.orderRequests[data.orderId] ~= request then
			return
		end

		self:onOrderResponse(response, true, data.orderId)
	end)
end

function HomeSeasonStationConsecrateCtrl:onRefreshOrderClick(data)
	if self.orderRequests[data.orderId] or not self.model.hasData then
		return
	end

	if not self.model:canRefreshOrder(data.orderId) then
		return
	end

	if self.model.campSubmitBlocked then
		self:showCampChangedTip()

		return
	end

	if not self:isOrderActivityOpen() then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)

		return
	end

	if pg.game.home.curLoginShowSeasonOrderRefreshHint == false then
		self:requestRefreshOrder(data)

		return
	end

	pg.global.showConfirmMsgRaw(pg.getGameString("RELEASE_WARN"), pg.getGameString("HOME_SEASON_STATION_CONSECRATE_REFRESH_CONFIRM"), function()
		self:requestRefreshOrder(data)
	end, false, nil, nil, nil, {
		hint = true,
		hintDesc = pg.getGameString("LOGIN_NOT_SHOW_HINT"),
		hintCb = function(isSelected)
			pg.game.home.curLoginShowSeasonOrderRefreshHint = not isSelected
		end
	})
end

function HomeSeasonStationConsecrateCtrl:refreshView(forceRefreshOrders)
	LuaUIUtils.bindCommonTipInfo(self.view.btnInfoUButton, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RECEIVE_COUNT_TIP"))
	ClientTextUtils.setText(self.view.txtTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_PAGE_TITLE"))
	ClientTextUtils.setText(self.view.btnViewDetailUButton.title, pg.getGameString("VIEW_DETAIL"))

	if not self.model.hasData then
		self:clearAutomaticRefreshTimer()
		self.view.listTaskUList:SetList({})

		if not self.waitingForInitialState then
			self:close()
		end

		return
	end

	self:refreshConstructionInfo()

	if self.model.campSubmitBlocked then
		ClientTextUtils.setText(self.view.txtReceiveCountUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_WAITING_REFRESH"))

		if not self.campChangedTipShown then
			self:showCampChangedTip()

			self.campChangedTipShown = true
		end
	else
		self.campChangedTipShown = false

		ClientTextUtils.setText(self.view.txtReceiveCountUSDFText, pg.getFormatText(pg.getGameString("HOME_SEASON_STATION_CONSECRATE_SUBMIT_COUNT"), tostring(pg.me.homeSeasonSubmitClaimCount), tostring(HomeSeasonConfigData.constructionClaimCountMax)))
	end

	if self.view.txtStationBuildTitleUSDFText then
		ClientTextUtils.setText(self.view.txtStationBuildTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_BUILD_TITLE"))
	end

	if self.view.txtRefreshCostTitleUSDFText then
		ClientTextUtils.setText(self.view.txtRefreshCostTitleUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_REFRESH_COST"))
	end

	self.view.refreshCostCurrencyUButton:SetActive(true)

	local refreshCosts = HomeSeasonConfigData.constructionRefreshCosts
	local refreshCostIndex = math.min((tonumber(pg.me.homeSeasonSubmitRefreshCount) or 0) + 1, #refreshCosts)

	LuaUIUtils.setCostCurrencyItem(self.view.refreshCostCurrencyUButton, HomeSeasonConfigData.constructionRefreshItemId, refreshCosts[refreshCostIndex], true)
	LuaUIUtils.setTopCurrencyItemList(self.view.listCurrencyUList, nil, {
		HomeSeasonConfigData.constructionRefreshItemId
	})
	self:refreshOrders(forceRefreshOrders)
	self:updateAutomaticRefreshCountdown()
	self:scheduleAutomaticRefreshTimer()
end

function HomeSeasonStationConsecrateCtrl:refreshOrders(forceRefresh)
	local orders = self.model:getOrders()

	for _, data in ipairs(orders) do
		data.canRefresh = self.model:canRefreshOrder(data.orderId)

		local request = self.orderRequests[data.orderId]
		local refreshedOrder = request and request.order

		data.requestPending = request ~= nil and (not refreshedOrder or data.configId ~= refreshedOrder.configId or data.itemId ~= refreshedOrder.itemId or data.needCount ~= refreshedOrder.itemNum or data.contribution ~= refreshedOrder.constructionValue)

		if data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE or data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF then
			data.ownedCount = ClientUtils.getItemCountById(data.itemId) + ClientUtils.getHomelandItemCountById(data.itemId)
		end
	end

	local previousOrders = self.orderData

	if forceRefresh or not previousOrders or #previousOrders ~= #orders then
		self.view.listTaskUList:SetList(orders)
	else
		for index, data in ipairs(orders) do
			local previous = previousOrders[index]

			if previous.orderId ~= data.orderId or previous.quality ~= data.quality or previous.itemId ~= data.itemId or previous.icon ~= data.icon or previous.needCount ~= data.needCount or previous.contribution ~= data.contribution or previous.state ~= data.state or previous.canRefresh ~= data.canRefresh or previous.playerUid ~= data.playerUid or previous.ownedCount ~= data.ownedCount or previous.requestPending ~= data.requestPending then
				self.view.listTaskUList:SetElement(index - 1, data)

				local request = self.orderRequests[data.orderId]

				if (not request or not request.isRefresh) and (previous.orderId ~= data.orderId or previous.quality ~= data.quality or previous.itemId ~= data.itemId or previous.needCount ~= data.needCount) then
					self:playOrderRefreshAnimation(index)
				end
			else
				previous.version = data.version
				previous.configId = data.configId
				orders[index] = previous
			end
		end
	end

	for _, data in ipairs(orders) do
		if not data.requestPending then
			self.orderRequests[data.orderId] = nil
		end
	end

	self.orderData = orders
end

function HomeSeasonStationConsecrateCtrl:showCampChangedTip()
	pg.global.ui.tips:showTextTip(pg.getGameString("HOME_SEASON_STATION_CONSECRATE_CAMP_CHANGED"))
end

function HomeSeasonStationConsecrateCtrl:refreshConstructionInfo()
	local stageConfig, totalConstruction, finalThreshold, stageIndex = HomeSeasonUtils.getHomeSeasonConstructionStage(self.model.constructionState, pg.me.homeSeasonStageId)

	self.view.rootUComponent:TryChangePage("Stage", math.max(stageIndex - 1, 0))

	local stageName = stageConfig and stageConfig.name

	ClientTextUtils.setText(self.view.txtStageUSDFText, stageName and pg.getLocalizationText(stageName) or "")

	local stageImage = stageConfig and stageConfig.image

	self.view.imgStageUImage.url = not string.isNilOrEmpty(stageImage) and stageImage or self.view.imgStageUImage.defaultImageUrl
	self.view.progressUProgress.minValue = 0
	self.view.progressUProgress.maxValue = math.max(finalThreshold, 1)
	self.view.progressUProgress.value = math.min(totalConstruction, finalThreshold)

	ClientTextUtils.setText(self.view.numProgressUSDFText, string.format("%s/%s", tostring(totalConstruction), tostring(finalThreshold)))
end

function HomeSeasonStationConsecrateCtrl:getAutomaticRefreshTargetTs()
	local now = Time.secondCache
	local unlockTs = tonumber(pg.me.homeSeasonSubmitNextReceiveTs) or 0

	if now < unlockTs then
		return unlockTs
	end

	local dayKey = tonumber(self.model.constructionState.dayKey) or 0

	if dayKey <= 0 then
		return 0
	end

	local lastRefreshTs = tonumber(self.model.constructionState.refreshTs) or 0
	local nextRefreshTs = TimeUtils.getServerNextDayBegin(dayKey)

	for _, offset in ipairs(HomeSeasonConfigData.constructionRefreshIntervalSeconds or {}) do
		local refreshTs = dayKey + offset

		if lastRefreshTs < refreshTs and refreshTs < nextRefreshTs then
			nextRefreshTs = refreshTs
		end
	end

	return nextRefreshTs
end

function HomeSeasonStationConsecrateCtrl:updateAutomaticRefreshCountdown()
	local nextRefreshTs = self:getAutomaticRefreshTargetTs()

	if nextRefreshTs <= 0 then
		ClientTextUtils.setText(self.view.txtRefreshCountdownUSDFText, "")

		return
	end

	local remain = math.max(0, nextRefreshTs - Time.secondCache)

	ClientTextUtils.setText(self.view.txtRefreshCountdownUSDFText, pg.getFormatText(pg.getGameString("HOME_SEASON_STATION_CONSECRATE_REFRESH_COUNTDOWN"), LuaUIUtils.getCountDownString(remain, UIConst.TimeType.Short, true)))
end

function HomeSeasonStationConsecrateCtrl:requestAutomaticRefreshOrders(targetTs)
	if not self.model.hasData or not self:isOrderActivityOpen() or targetTs > Time.secondCache or self.automaticRefreshRequestTs == targetTs then
		return
	end

	self.automaticRefreshRequestTs = targetTs

	self:requestConstructionOrders()
end

function HomeSeasonStationConsecrateCtrl:scheduleAutomaticRefreshTimer()
	self:clearAutomaticRefreshTimer()

	local targetTs = self:getAutomaticRefreshTargetTs()

	if targetTs <= Time.secondCache and not self.automaticRefreshRetryPending then
		self:requestAutomaticRefreshOrders(targetTs)

		return
	end

	if targetTs > Time.secondCache then
		self.automaticRefreshRetryPending = nil
	end

	self.automaticRefreshTargetTs = targetTs
	self.automaticRefreshTimerId = self:startTimer(CallbackHandler(self, "onAutomaticRefreshTimer"), 1, true)
end

function HomeSeasonStationConsecrateCtrl:onAutomaticRefreshTimer()
	if not self._isOpen or not self.view or not self.model.hasData then
		self:clearAutomaticRefreshTimer()

		return
	end

	local targetTs = self.automaticRefreshTargetTs

	self:updateAutomaticRefreshCountdown()

	if targetTs <= Time.secondCache then
		self:clearAutomaticRefreshTimer()

		if self.automaticRefreshRetryPending then
			self.automaticRefreshRetryPending = nil
			self.automaticRefreshRequestTs = nil
		end

		self:requestAutomaticRefreshOrders(targetTs)
	end
end

function HomeSeasonStationConsecrateCtrl:clearAutomaticRefreshTimer()
	self.automaticRefreshTargetTs = nil

	if self.automaticRefreshTimerId then
		self:killTimer(self.automaticRefreshTimerId)

		self.automaticRefreshTimerId = nil
	end
end

function HomeSeasonStationConsecrateCtrl:onOrderItemClick(button)
	local data = self.view.listTaskUList:GetData(button)

	if not data or not data.itemId then
		return
	end

	local itemConfig = ItemData[data.itemId]
	local formulaId = itemConfig.fomulaId

	pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
		id = data.itemId,
		num = data.needCount,
		targetRect = button,
		formulaTracking = formulaId ~= nil and HomelandFormulaData[formulaId] ~= nil
	})
end

function HomeSeasonStationConsecrateCtrl:bindOrderGamepad(button)
	local northBind = KeyBindingPro.GetKeyBindingByName(button.gameObject, "consecrateOrderNorth")

	if northBind then
		northBind.enabled = false
		northBind.luaTrigger = nil
	end

	button:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth, button.gameObject, function()
		self:onOrderItemClick(button)

		return false
	end)
	button:SetHotkeyActiveOnlyInCurrentItem(true)
end

function HomeSeasonStationConsecrateCtrl:onViewDetailClick()
	if not self.model.hasData then
		return
	end

	pg.global.ui:open(UIConst.UI_ID_HOME_SEASON_STATION_BUILD, {
		moduleId = self.info.moduleId
	})
end

function HomeSeasonStationConsecrateCtrl:renderOrderItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local numUSDFText = objectReference:GetRefValue("numUSDFText")
	local playerHeadUWidget = objectReference:GetRefValue("playerHeadUWidget")
	local txtMaterialCountUSDFText = objectReference:GetRefValue("txtMaterialCountUSDFText")
	local btnRefreshUButton = objectReference:GetRefValue("btnRefreshUButton")
	local btnReceiveUButton = objectReference:GetRefValue("btnReceiveUButton")
	local btnSubmitUButton = objectReference:GetRefValue("btnSubmitUButton")
	local txtReceiveUSDFText = objectReference:GetRefValue("txtReceiveUSDFText")
	local txtSubmitUSDFText = objectReference:GetRefValue("txtSubmitUSDFText")
	local txtReceivedUSDFText = objectReference:GetRefValue("txtReceivedUSDFText")
	local txtCompletedUSDFText = objectReference:GetRefValue("txtCompletedUSDFText")

	iconUImage.url = data.icon

	ClientTextUtils.setText(numUSDFText, string.format("+%s", tostring(data.contribution)))

	if data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE or data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF then
		LuaUIUtils.renderConsumeText(txtMaterialCountUSDFText, data.ownedCount, data.needCount, UIConst.ITEM_STATE.FULL)
	else
		ClientTextUtils.setText(txtMaterialCountUSDFText, ClientTextUtils.applyTextColor(LuaUIUtils.formatShortItemNum(data.needCount), "white"))
	end

	button:TryChangePage("StateSubmit", HomeSeasonStationConsecrateCtrl.ORDER_PAGE[data.state])
	button:TryChangePage("Quality", HomeSeasonStationConsecrateCtrl.QUALITY_PAGE[data.quality])

	if data.playerUid ~= nil then
		local view = self.view

		playerHeadUWidget:LoadDefaultUrlManually(function(content)
			if not content or not self._isOpen or self.view ~= view then
				return
			end

			local currentOrder = view.listTaskUList:GetData(button)

			if not currentOrder or currentOrder.orderId ~= data.orderId or currentOrder.playerUid ~= data.playerUid then
				return
			end

			local chat = pg.game.chat
			local playerInfo = chat:getPlayerInfo(data.playerUid)

			LuaUIUtils.renderPlayerAvatarImages(content, {
				playerInfo = playerInfo
			}, true)

			if not playerInfo or not playerInfo.headIcon or not playerInfo.headFrame then
				chat:getBasicPlayerInfoListFromServer({
					tostring(data.playerUid)
				}, function(isSuccess, basicInfoByUid)
					if not isSuccess or not self._isOpen or self.view ~= view or playerHeadUWidget.content ~= content then
						return
					end

					local currentOrder = view.listTaskUList:GetData(button)

					if not currentOrder or currentOrder.orderId ~= data.orderId or currentOrder.playerUid ~= data.playerUid then
						return
					end

					local basicInfo = basicInfoByUid[tostring(data.playerUid)]

					if basicInfo then
						LuaUIUtils.renderPlayerAvatarImages(content, {
							playerInfo = basicInfo
						}, true)
					end
				end)
			end
		end)
	else
		playerHeadUWidget:DestroyContent()
	end

	function button.luaClick(navConfirm)
		if navConfirm then
			return
		end

		self:onOrderItemClick(button)
	end

	local request = self.orderRequests[data.orderId]
	local canReceive = data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE and (not request or request.isRefresh)

	btnReceiveUButton.enableNavItem = false
	btnReceiveUButton.interactable = canReceive
	btnReceiveUButton.visualInteractable = canReceive
	btnReceiveUButton.luaClick = canReceive and function()
		self:onSubmitOrderClick(self.view.listTaskUList:GetData(button) or data)
	end or nil

	local canSubmit = data.state == HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF and (not request or request.isRefresh)

	btnSubmitUButton.enableNavItem = false
	btnSubmitUButton.interactable = canSubmit
	btnSubmitUButton.visualInteractable = canSubmit
	btnSubmitUButton.luaClick = canSubmit and function()
		self:onSubmitOrderClick(self.view.listTaskUList:GetData(button) or data)
	end or nil

	local canRefresh = data.canRefresh and not data.requestPending

	btnRefreshUButton.enableNavItem = false

	btnRefreshUButton:SetActive(data.canRefresh)
	CS.XGUI.AnimMgr.Kill(btnRefreshUButton.gameObject, HomeSeasonStationConsecrateCtrl.REFRESH_OPACITY_TWEEN_ID)

	btnRefreshUButton.renderOpacity = data.canRefresh and 1 or 0
	btnRefreshUButton.interactable = canRefresh
	btnRefreshUButton.visualInteractable = canRefresh
	btnRefreshUButton.luaClick = canRefresh and function()
		self:onRefreshOrderClick(self.view.listTaskUList:GetData(button) or data)
	end or nil

	self:bindOrderGamepad(button)
	btnReceiveUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth, nil, function()
		if not canReceive then
			return true
		end

		btnReceiveUButton.luaClick()

		return false
	end)
	btnReceiveUButton:SetHotkeyActiveOnlyInCurrentItem(true)
	btnSubmitUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth, nil, function()
		if not canSubmit then
			return true
		end

		btnSubmitUButton.luaClick()

		return false
	end)
	btnSubmitUButton:SetHotkeyActiveOnlyInCurrentItem(true)
	btnRefreshUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadSelect, nil, function()
		if not canRefresh then
			return true
		end

		btnRefreshUButton.luaClick()

		return false
	end)
	btnRefreshUButton:SetHotkeyActiveOnlyInCurrentItem(true)
	ClientTextUtils.setText(btnReceiveUButton.title, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RECEIVE"))
	ClientTextUtils.setText(btnSubmitUButton.title, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_SUBMIT"))
	ClientTextUtils.setText(txtReceiveUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RECEIVE"))
	ClientTextUtils.setText(txtSubmitUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_SUBMIT"))
	ClientTextUtils.setText(txtReceivedUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_RECEIVED"))
	ClientTextUtils.setText(txtCompletedUSDFText, pg.getGameString("HOME_SEASON_STATION_CONSECRATE_COMPLETED"))
end

function HomeSeasonStationConsecrateCtrl:onDestroy()
	pg.global.eventEmitter:removeEventListener(EventConst.ON_LANGUAGE_CHANGED, self.languageChangedCallback)

	self.languageChangedCallback = nil
	self.orderData = nil
	self.orderRequests = {}

	self:clearAutomaticRefreshTimer()

	if self.view then
		self.view.btnBackUButton.luaClick = nil
		self.view.btnViewDetailUButton.luaClick = nil
		self.view.btnInfoUButton.luaRenderTooltip = nil
		self.view.btnRuleInfoUButton.luaClick = nil
		self.view.listTaskUList.luaRenderItem = nil
	end

	UICtrl.onDestroy(self)
end

return HomeSeasonStationConsecrateCtrl
