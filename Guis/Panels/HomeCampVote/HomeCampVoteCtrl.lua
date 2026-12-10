-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeCampVote\\HomeCampVoteCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local NoticeDef = require("Common.NoticeDef")
local UIConst = require("Const.UIConst")
local HotkeyConst = require("Const.HotkeyConst")
local RedDotConst = require("Const.RedDotConst")
local MessageName = require("Const.MessageName")
local EventConst = require("Const.EventConst")
local CallbackHandler = require("Core.Common.CallbackHandler")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local ClientUtils = require("Utils.ClientUtils")
local QuestCommonUtils = require("Common.Utils.QuestCommonUtils")
local HomeSeasonModuleData = require("Data.home_season_module_data")
local HomeCampVoteData = require("Data.homecamp_vote_data")
local HomeCampVoteModel = require("Guis.Panels.HomeCampVote.HomeCampVoteModel")
local HomeCampVoteCtrl = Class.LightClass("HomeCampVoteCtrl", UICtrl)

HomeCampVoteCtrl.modelClz = HomeCampVoteModel
HomeCampVoteCtrl.ERROR_TEXT = {
	itemLack = "HOME_SEASON_CHRISTMAS_VOTE_ITEM_LACK",
	dailyLimit = "HOME_SEASON_CHRISTMAS_VOTE_DAILY_LIMIT",
	limit = "HOME_SEASON_CHRISTMAS_VOTE_LIMIT"
}
HomeCampVoteCtrl.messages = {
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"refreshTicketFocus",
		true
	},
	[MessageName.UI_ON_SHOW] = {
		"refreshGamepadSelector",
		true
	},
	[MessageName.UI_ON_HIDE] = {
		"refreshGamepadSelector",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onInventoryChanged",
		true
	},
	[MessageName.HOMELAND_ITEM_MAP_CHANGED] = {
		"onInventoryChanged",
		true
	},
	[MessageName.CURRENCY_CHANGE] = {
		"onInventoryChanged",
		true
	},
	[MessageName.HOME_SEASON_VOTE_CHANGED] = {
		"refreshVoteData",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"refreshVoteData",
		true
	},
	[MessageName.HOME_CUR_CAMP_STATIC_ID_CHANGED] = {
		"close",
		true
	},
	[MessageName.ON_PLAYER_LEAVE_SPACE] = {
		"close",
		true
	},
	[MessageName.HOME_SEASON_CHANGE] = {
		"close",
		true
	},
	[MessageName.HOME_SEASON_STAGE_CHANGE] = {
		"close",
		true
	}
}

function HomeCampVoteCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.languageChangedCallback = CallbackHandler(self, "onLanguageChanged")

	pg.global.eventEmitter:addEventListener(EventConst.ON_LANGUAGE_CHANGED, self.languageChangedCallback)
end

function HomeCampVoteCtrl:addListener()
	self.view.numSelectorUNumSelector.enabledManualInput = false

	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	self:bindCloseButton(self.view.btnBackUButton)

	self.view.btnInfoUButton.enabledTooltip = false

	self.view.btnInfoUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadStart)
	self.view.btnInfoUButton:SetHotkeyBanRay(true)
	self.view.btnInfoUButton:SetHotkeyConsoleBar("CONSOLE_BAR_RULES_DESCRIPTION", 5)

	function self.view.btnInfoUButton.luaClick()
		self:onRuleInfoClick()
	end

	self.view.btnVoteUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth, nil, function()
		local button = self.view.btnVoteUButton

		if button.interactable then
			button:OnClickSimulate()
		end

		return false
	end)

	function self.view.btnVoteUButton.luaClick()
		self:onVoteClick()
	end

	function self.view.btnMoreUButton.luaClick()
		self:onMoreRewardsClick()
	end

	function self.view.tabListUList.luaRenderItem(button, index, data)
		self:renderTab(button, data)
	end

	function self.view.tabListUList.luaSelectedChanged(list)
		local style = self.model:getStyles()[list.selectedIndex + 1]

		if style and self.selectedStyleId ~= style.id then
			self.selectedStyleId = style.id
			self.currentTicketId = nil
			self.selectorPress = nil
			self.focusFirstTicket = true

			self:refreshTickets(true)
		end
	end

	function self.view.listTicketUList.luaRenderItem(button, index, data)
		self:renderTicket(button, data)
	end

	function self.view.listTicketUList.luaFinishLayout()
		if self.focusFirstTicket then
			self:refreshTicketFocus()
		end
	end

	self:addNavFocusListener(function()
		self:refreshGamepadSelector()
	end)

	function self.view.numSelectorUPopupForm.luaCloseAction()
		self.view.numSelectorUPopupForm:SetActive(false)

		self.selectorPress = nil

		if self.currentTicketId then
			self.currentTicketId = nil

			if self._isOpen then
				self.view.listTicketUList:RefreshList()
			end
		end
	end

	function self.ticketScrollCallback()
		if self.currentTicketId then
			self.view.numSelectorUPopupForm:ClosePopUpForm()
		end
	end

	self.view.listTicketUList:RegisterToScrollEvent(self.ticketScrollCallback)

	function self.ticketScrollEndCallback()
		self:refreshGamepadSelector()
	end

	self.view.listTicketUList:RegisterToScrollEndEvent(self.ticketScrollEndCallback)
end

function HomeCampVoteCtrl:resolveVoteModuleId(info)
	local player = pg.me

	if not player then
		return nil
	end

	local moduleId = info and info.moduleId

	if moduleId == nil then
		if not HomeSeasonUtils.isSeasonAvailable(player) then
			return nil
		end

		for voteModuleId in pairs(HomeCampVoteData) do
			if HomeSeasonUtils.isModuleOpen(player.homeSeasonId, voteModuleId) then
				if moduleId then
					return nil
				end

				moduleId = voteModuleId
			end
		end
	end

	local moduleInfo = HomeSeasonModuleData[moduleId]

	if not moduleInfo or not HomeCampVoteData[moduleId] then
		return nil
	end

	local firstStage = HomeSeasonUtils.getSortedStages(moduleInfo.seasonId)[1]
	local questId = firstStage and firstStage.info.stageQuestId

	if questId and questId ~= 0 and not QuestCommonUtils.questCompleted(player, questId) then
		return nil, ClientUtils.getSysNoticeStr(NoticeDef.HOME_SEASON_NOT_FINISH_QUEST)
	end

	return moduleId
end

function HomeCampVoteCtrl:checkOpenExtra(info)
	local moduleId, tipText = self:resolveVoteModuleId(info)

	return moduleId ~= nil, tipText
end

function HomeCampVoteCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local moduleId = self:resolveVoteModuleId(info)

	if not moduleId then
		self:close()

		return
	end

	self.currentTicketId = nil
	self.selectorPress = nil

	self.model:init(moduleId)

	local currencyItemIds = self.model:getCurrencyItemIds()

	self.view.currencyUButton:SetActive(#currencyItemIds > 0)
	LuaUIUtils.setTopCurrencyItemList(self.view.listCurrencyUList, nil, currencyItemIds)
	self.view.numSelectorUPopupForm:ClosePopUpForm()

	self.selectedStyleId = self.model:getStyles()[1].id

	self.view.tabListUList:SetList(self.model:getStyles())
	self.view.tabListUList:SelectItem(0, false)
	self:refreshVoteData()
end

function HomeCampVoteCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	self.focusFirstTicket = true

	self:refreshTicketFocus()
end

function HomeCampVoteCtrl:onVisibleChange(visible)
	if not visible then
		self.view.numSelectorUPopupForm:ClosePopUpForm()
	end
end

function HomeCampVoteCtrl:refreshTicketFocus()
	if not self:checkUIVisible() or not pg.game.input:isUsingGamepad() then
		return
	end

	if self.focusFirstTicket then
		if self.adapter:getTopFirstPanel() ~= self.uid then
			return
		end

		local found, button = self.view.listTicketUList:TryGetChildAt(0)

		if not found then
			return
		end

		self.focusFirstTicket = false

		self.view.listTicketUList:SetNavGroupDefaultItem(button)
		pg.global.navMgr:FocusItem(button)
	end

	self:refreshGamepadSelector()
end

function HomeCampVoteCtrl:refreshGamepadSelector()
	if not self:checkUIVisible() or not pg.game.input:isUsingGamepad() then
		return
	end

	local button = pg.global.navMgr.CurrentFocusedUContent
	local list = self.view.listTicketUList
	local index = IsNil(button) and -1 or list:GetChildIndex(button)
	local data = index >= 0 and list.itemData[index]

	if self.adapter:getTopFirstPanel() ~= self.uid or not data then
		self.view.numSelectorUPopupForm:ClosePopUpForm()

		return
	end

	if self.currentTicketId ~= data.id then
		self:openNumSelector(button, data)
	end
end

function HomeCampVoteCtrl:openNumSelector(button, data)
	self.view.numSelectorUPopupForm:ClosePopUpForm()

	if self.model.remainingCount == 0 then
		return
	end

	self.currentTicketId = data.id

	self:bindNumSelector(self.view.numSelectorUNumSelector, data)
	self.view.listTicketUList:RefreshList()
	self.view.numSelectorUNumSelector:SetActive(true)
	self.view.numSelectorUPopupForm:SetActive(true)
	self.view.numSelectorUPopupForm:SetModal(false)
	self.view.numSelectorUPopupForm:OpenPopup(button)
end

function HomeCampVoteCtrl:showTip(key, ...)
	pg.global.showBubbleMessageRaw(pg.getFormatText(pg.getGameString(key), ...))
end

function HomeCampVoteCtrl:onLanguageChanged()
	if self._isOpen then
		self:refreshView()
	end
end

function HomeCampVoteCtrl:onInventoryChanged()
	if not self._isOpen then
		return
	end

	self.view.listCurrencyUList:RefreshList()
	self.model:reconcileSelection()
	self:refreshView(true)
end

function HomeCampVoteCtrl:refreshView(rebuildTickets)
	ClientTextUtils.setText(self.view.titleText, pg.getLocalizationText(self.model.title))
	ClientTextUtils.setText(self.view.moreText, pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_MORE_REWARDS"))
	self.view.tabListUList:RefreshList()
	self:refreshTickets(rebuildTickets)
	self:refreshSummary()
	self:refreshReward()
end

function HomeCampVoteCtrl:refreshTickets(rebuild)
	if rebuild then
		self.view.numSelectorUPopupForm:ClosePopUpForm()
		self.view.listTicketUList:SetList(self.model:getTickets(self.selectedStyleId))
		self:refreshTicketFocus()
	else
		self.view.listTicketUList:RefreshList()
	end
end

function HomeCampVoteCtrl:renderTab(button, data)
	local refs = button:GetComponent("ObjectReference")
	local count = self.model:getStyleSelectedCount(data.id)

	ClientTextUtils.setText(refs:GetRefValue("nameUText"), pg.getLocalizationText(data.name))
	ClientTextUtils.setText(refs:GetRefValue("txtNumUSDFText"), count)
	button:TryChangePage("Ticket", count > 0 and 1 or 0)
end

function HomeCampVoteCtrl:refreshSummary()
	local ranking = self.model:getRanking()

	for index, slot in ipairs(self.view.rankSlots) do
		slot:SetActive(ranking[index] ~= nil)
	end

	for index, data in ipairs(ranking) do
		local slot = self.view.rankSlots[index]
		local refs = slot:GetComponent("ObjectReference")
		local preview = self.model:getPreviewVotes(data.id)

		slot:TryChangePage("Style", data.pageIndex)
		refs:GetRefValue("imgFirstUImage"):SetActive(data.isLeading)

		if data.icon and data.icon ~= "" then
			refs:GetRefValue("imgStyleUImage").url = data.icon
		end

		ClientTextUtils.setText(refs:GetRefValue("txtStyleUSDFText"), pg.getLocalizationText(data.name))
		ClientTextUtils.setText(refs:GetRefValue("txtNumUSDFText"), data.votes)
		ClientTextUtils.setText(refs:GetRefValue("txtProportionUSDFText"), data.proportion)
		ClientTextUtils.setText(refs:GetRefValue("txtAddUSDFText"), preview)
		refs:GetRefValue("bubbleNumUComponent"):SetActive(preview > 0)
	end

	ClientTextUtils.setText(self.view.txtNumUSDFText, pg.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_TOTAL"), self.model:getTotalVotes()))

	local count = self.model:getTotalSelected()

	if self.model.remainingCount == 0 then
		ClientTextUtils.setText(self.view.voteText, pg.getGameString("HOME_CAMP_VOTE_TODAY_VOTED"))
	else
		ClientTextUtils.setText(self.view.voteText, pg.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_BUTTON"), count, self.model.requiredSubmitCount))
	end

	local canVote = count == self.model.requiredSubmitCount and not self.model.voteEnded

	self.view.btnVoteUButton.interactable = not self.model.voteEnded
	self.view.btnVoteUButton.visualInteractable = canVote
end

function HomeCampVoteCtrl:renderTicket(button, data)
	local refs = button:GetComponent("ObjectReference")
	local count = self.model:getSelectedCount(data.id)

	refs:GetRefValue("iconUImage").url = data.icon

	ClientTextUtils.setText(refs:GetRefValue("txtNumUSDFText"), string.format("+%d", data.voteCount))
	ClientTextUtils.setText(refs:GetRefValue("txtConsumeUSDFText"), "x" .. LuaUIUtils.formatShortItemNum(data.requiredNum))
	ClientTextUtils.setText(refs:GetRefValue("txtNumUText"), math.max(0, self.model:getStockLimit(data.id) - count))
	ClientTextUtils.setText(refs:GetRefValue("txtItemLackUSDFText"), pg.getGameString("APPEARANCE_PAY_FAIL"))
	refs:GetRefValue("rateUComponent"):SetActive(count > 0)
	ClientTextUtils.setText(refs:GetRefValue("rateUBaseText"), count)

	local hasStock = data.availableCount > 0

	refs:GetRefValue("disabledUImage"):SetActive(not hasStock)

	local longPressTriggered = false

	button.enabledLongPress = true

	function button.luaPress()
		longPressTriggered = false
	end

	function button.luaBeginLongPress()
		longPressTriggered = true

		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = data.itemId,
			num = data.ownedCount,
			targetRect = button
		})
	end

	button:TryChangePage("Quality", data.quality)
	button:TryChangePage("isEnough", 0)
	button:TryChangePage("PropNum", hasStock and 0 or 1)
	button:TryChangePage("Cancel", count > 0 and 1 or 0)
	button:SetSelected(self.currentTicketId == data.id)

	button.navItemIsDraggable = false
	button.navItemIsDroppable = false

	button:SetGamepadLongPress(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth, nil, 0, function()
		if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_ITEM_TIP) then
			pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)
		else
			pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
				id = data.itemId,
				num = data.ownedCount,
				targetRect = button
			})
		end

		return false
	end)
	button:SetHotkeyActiveOnlyInCurrentItem(true)
	button:SetHotkeyConsoleBar("GIFTPACK_TIPS", 0)

	function button.luaClick(navConfirm)
		if navConfirm then
			return
		end

		if longPressTriggered then
			longPressTriggered = false

			return
		end

		self.view.numSelectorUPopupForm:ClosePopUpForm()
		self:selectCount(data.id, self.model:getSelectedCount(data.id) + 1)

		if hasStock then
			self:openNumSelector(button, data)
		end
	end

	local cancelButton = refs:GetRefValue("cancelUButton")

	cancelButton:SetHotkeyForceHidden(true)

	function cancelButton.luaClick()
		self:selectCount(data.id, 0)
	end

	if self.currentTicketId == data.id then
		self:bindNumSelector(self.view.numSelectorUNumSelector, data)
	end
end

function HomeCampVoteCtrl:bindNumSelector(selector, data)
	selector:SetAllValue(self.model:getSelectedCount(data.id), 0, self.model:getMaxSelectCount(data.id), 1, false)

	function selector.luaValueChanged(value)
		self:selectCount(data.id, value)
		selector:SetValueWithoutNotify(self.model:getSelectedCount(data.id))
	end

	function selector.addBtn.luaPress()
		self.selectorPress = {
			id = data.id,
			count = self.model:getSelectedCount(data.id)
		}
	end

	function selector.addBtn.luaClick()
		local pressed = self.selectorPress

		self.selectorPress = nil

		local count = self.model:getSelectedCount(data.id)

		if pressed and pressed.id == data.id and pressed.count == count then
			self:selectCount(data.id, count + 1)
		end
	end
end

function HomeCampVoteCtrl:selectCount(id, count)
	local previousCount = self.model:getSelectedCount(id)
	local success, reason = self.model:setSelectedCount(id, count)

	if not success then
		self:showTip(self.ERROR_TEXT[reason], reason == "limit" and self.model.requiredSubmitCount or nil)
	end

	self:refreshTickets()
	self.view.tabListUList:RefreshList()
	self:refreshSummary()

	if success and previousCount < self.model:getSelectedCount(id) then
		self:playVoteAnimation(self.model.ticketById[id].styleId)
	end
end

function HomeCampVoteCtrl:refreshReward()
	local reward = self.model:getNextReward()

	self.view.btnMoreUButton:ClearRedDot()

	local items = reward and LuaUIUtils.getRewardItemByDropId(reward.rewardId, false, reward.canReceive) or {}

	self.view.itemUButton:SetActive(items[1] ~= nil)

	if items[1] then
		LuaUIUtils.renderRewards(self.view.itemUButton, 0, items[1], true)
		pg.global.setRedDot(string.format(RedDotConst.RedDotPath.HOME_SEASON_VOTE_REWARD_ITEM, self.model.seasonId, self.model.moduleId, reward.index, items[1].id or items[1].petId), self.view.itemUButton, reward.canReceive, RedDotConst.RedDotStyle.REWARD)

		if reward.canReceive then
			function self.view.itemUButton.luaClick()
				self:onReceiveReward()
			end
		end
	else
		self.view.itemUButton:ClearRedDot()
	end

	ClientTextUtils.setText(self.view.txtTipsUSDFText, reward and pg.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_NEXT_REWARD"), string.format("%d/%d", self.model:getPersonalVotes(), reward.needVotes)) or "")

	local rewardCtrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_HOME_CAMP_VOTE_REWARD)

	if rewardCtrl and rewardCtrl._isOpen and rewardCtrl.view and rewardCtrl.voteModel == self.model then
		rewardCtrl:refreshUI()
	end
end

function HomeCampVoteCtrl:onRuleInfoClick()
	local ruleDesc = HomeSeasonUtils.getModuleRuleDesc(self.model.moduleId)

	if not ruleDesc then
		return
	end

	self.view.numSelectorUPopupForm:ClosePopUpForm()
	pg.global.ui.tips:openEventRuleDesc(ruleDesc, nil, nil, true)
end

function HomeCampVoteCtrl:onMoreRewardsClick()
	self.view.numSelectorUPopupForm:ClosePopUpForm()
	pg.global.ui:open(UIConst.UI_ID_HOME_CAMP_VOTE_REWARD, {
		model = self.model
	})
end

function HomeCampVoteCtrl:refreshVoteData()
	if not self._isOpen then
		return
	end

	local otherVotesChanged = self.model:refreshVoteData()

	self:refreshView(true)

	if otherVotesChanged and self:checkUIVisible() then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_VOTE_RESULT_UPDATED)
	end
end

function HomeCampVoteCtrl:onVoteClick()
	self:refreshVoteData()

	if self.model.voteEnded or self.model.remainingCount == 0 then
		return
	end

	if self.model:getTotalSelected() ~= self.model.requiredSubmitCount then
		pg.global.showBubbleMessage(NoticeDef.HOME_SEASON_VOTE_SUBMIT_COUNT_INVALID)

		return
	end

	pg.me:reqSubmitHomeSeasonVote(self.model.moduleId, self.model:buildVoteItems(), function(result)
		if not self._isOpen then
			return
		end

		if result == NoticeDef.SUCCESS then
			self.model.selectedCounts = {}
			self.currentTicketId = nil
		else
			pg.global.showBubbleMessage(result)
		end

		self:refreshVoteData()
	end)
end

function HomeCampVoteCtrl:playVoteAnimation(styleId)
	for index, data in ipairs(self.model:getRanking()) do
		if data.id == styleId then
			local refs = self.view.rankSlots[index]:GetComponent("ObjectReference")

			refs:GetRefValue("bubbleNumUComponent"):InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

			break
		end
	end
end

function HomeCampVoteCtrl:onReceiveReward()
	local index

	for _, reward in ipairs(self.model:getRewards()) do
		if reward.canReceive and (not index or index < reward.index) then
			index = reward.index
		end
	end

	if not index then
		return
	end

	pg.me:reqReceiveHomeSeasonVoteReward(self.model.moduleId, index, function(result)
		if not self._isOpen then
			return
		end

		if result ~= NoticeDef.SUCCESS then
			pg.global.showBubbleMessage(result)
		end

		self:refreshVoteData()
	end)
end

function HomeCampVoteCtrl:onDestroy()
	self.view.listTicketUList:UnRegisterToScrollEvent(self.ticketScrollCallback)

	self.ticketScrollCallback = nil

	self.view.listTicketUList:UnRegisterToScrollEndEvent(self.ticketScrollEndCallback)

	self.ticketScrollEndCallback = nil

	self.view.numSelectorUPopupForm:ClosePopUpForm()

	local rewardCtrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_HOME_CAMP_VOTE_REWARD)

	if rewardCtrl then
		rewardCtrl:close()
	end

	pg.global.eventEmitter:removeEventListener(EventConst.ON_LANGUAGE_CHANGED, self.languageChangedCallback)

	self.languageChangedCallback = nil

	UICtrl.onDestroy(self)
end

return HomeCampVoteCtrl
