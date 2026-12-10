-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GenderTransition\\GenderTransitionCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AppearanceVariableData = require("Data.appearance_variable_data")
local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local ClientUtils = require("Utils.ClientUtils")
local TimeUtils = require("Common.Utils.TimeUtils")
local TEXT_INFO_SWIPE_TO_READ_STATE = "TextInfoSwipeToRead"
local GenderTransitionCtrl = Class.LightClass("GenderTransitionCtrl", UICtrl)

GenderTransitionCtrl.messages = {}

function GenderTransitionCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
	self.model:setUserChecked(false)

	self.view.btnAllSelectedUButton.buttonType = CS.XGUI.EButtonType.Check

	self.view.btnAllSelectedUButton:SetSelected(false)

	self.stage = self.model.STAGE.DETAIL

	self:clickStageButton()
end

function GenderTransitionCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local objectReference = self.view.btnAllSelectedUButton:GetComponent("ObjectReference")
	local toggleText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(toggleText, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_CHECK_TOGGLE))
	ClientTextUtils.setText(self.view.txtTitleUBaseText, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_TITLE))
	ClientTextUtils.setText(self.view.tab1Text, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_VALID_TAB))
	ClientTextUtils.setText(self.view.tab2Text, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_INVALID_TAB))
end

function GenderTransitionCtrl:onDestroy()
	UICtrl.onDestroy(self)
end

function GenderTransitionCtrl:onShow()
	return
end

function GenderTransitionCtrl:onHide()
	return
end

function GenderTransitionCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		if data.items then
			self:renderAppearanceGroup(button, data)
		else
			self:renderTextList(button, data)
		end
	end

	function self.view.tab01UButton.luaClick()
		self:selectTab(self.model.TAB.VALID)
	end

	function self.view.tab02UButton.luaClick()
		self:selectTab(self.model.TAB.INVALID)
	end

	function self.view.btnConfirm.luaClick()
		self:clickStageButton()
	end

	function self.view.btnAllSelectedUButton.luaSelectChanged(isSelected)
		self.model:setUserChecked(isSelected)
		self:refreshStageButtonState()
	end

	function self.view.btnConfirmAlterUButton.luaClick()
		if self.stage == self.model.STAGE.TOGGLE then
			self:clickStageButton()
		elseif self.stage == self.model.STAGE.DETAIL then
			self:doTransition()
		end
	end
end

function GenderTransitionCtrl:selectTab(tab)
	self.tab = tab
	self.view.tab01UButton.isSelected = tab == self.model.TAB.VALID
	self.view.tab02UButton.isSelected = tab == self.model.TAB.INVALID

	local groups, itemCount = self.model:getAppearanceGroups(tab)
	local listData = self.model:getTabDesc(tab, itemCount)

	for _, group in ipairs(groups) do
		group.tIndex = self.view.APPEARANCE_GROUP_TEMPLATE_INDEX
		listData[#listData + 1] = group
	end

	self.view.listUList:SetList(listData)
	self.view.emptyUWidget:SetActive(itemCount == 0)
end

function GenderTransitionCtrl:clickStageButton()
	if self.stage == self.model.STAGE.TOGGLE then
		if not self.model:getUserChecked() then
			return
		end

		self.stage = self.model.STAGE.DETAIL
	elseif self.stage == self.model.STAGE.DETAIL then
		self.stage = self.model.STAGE.TOGGLE
	end

	local objectReference = self.view.btnConfirm:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")
	local alterObjectReference = self.view.btnConfirmAlterUButton:GetComponent("ObjectReference")
	local alterTxtNameUText = alterObjectReference:GetRefValue("txtNameUText")

	if self.stage == self.model.STAGE.TOGGLE then
		self.view.root:TryChangePage("HaveBtn", 4)
		self.view.emptyUWidget:SetActive(false)
		self.view.listUList:SetList(self.model:getToggleStageDesc())
		ClientTextUtils.setText(alterTxtNameUText, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_NEXT))
	elseif self.stage == self.model.STAGE.DETAIL then
		self.view.root:TryChangePage("HaveBtn", 3)
		self:selectTab(self.model.TAB.VALID)
		ClientTextUtils.setText(txtNameUText, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_PREV))
		ClientTextUtils.setText(alterTxtNameUText, pg.getGameString(self.model.TEXT_KEY.GENDER_TRANSITION_ENSURE))
	end

	self.view.btnConfirm.gameObject:SetActiveEx(self.stage == self.model.STAGE.DETAIL)
	self.view.btnConfirmAlterUButton.gameObject:SetActiveEx(true)
	self:refreshStageButtonState()
	self:refreshConsoleBarState()
end

function GenderTransitionCtrl:refreshConsoleBarState()
	local showSwipeToRead = self.stage == self.model.STAGE.TOGGLE

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll(TEXT_INFO_SWIPE_TO_READ_STATE, showSwipeToRead, true)
end

function GenderTransitionCtrl:refreshStageButtonState()
	self.view.btnConfirm.interactable = true
	self.view.btnConfirmAlterUButton.interactable = self.stage == self.model.STAGE.DETAIL or self.model:getUserChecked()
end

function GenderTransitionCtrl:doTransition()
	local player = pg.me

	if not player then
		return
	end

	local target = AppearanceOwnershipUtils.getRoleTransformTarget(player.templateId)

	if not target then
		return
	end

	local key = string.format("BODY_TRANSFORM_PRESET_%s", target.body)
	local presetKey = AppearanceVariableData[key]

	if not presetKey and target.avatarPresetKey ~= nil then
		presetKey = target.avatarPresetKey
	end

	if not presetKey then
		return
	end

	local _, cost = AppearanceOwnershipUtils.getRoleTransformCost()
	local titleKey = "GENDER_TRANSITION_CONFIRM_TITLE"
	local descKey = "GENDER_TRANSITION_CONFIRM_DESC"
	local title = pg.getGameString(titleKey)
	local desc = pg.getGameString(descKey)

	pg.global.ui.commonUseConfirm:open({
		hideCurrency = true,
		title = title,
		tipTop = desc,
		data = {
			cost
		},
		confirmCb = function()
			if pg.me ~= player or player.destroyed then
				return
			end

			ClientUtils.showRoleTransformBlackScreen()

			local sent = player:requestGenderTransition(presetKey, function(code)
				if code ~= AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.SUCCESS then
					ClientUtils.hideRoleTransformBlackScreen()
				end
			end)

			if not sent then
				ClientUtils.hideRoleTransformBlackScreen()
			end
		end
	})
end

function GenderTransitionCtrl:closePanel()
	pg.global.ui:close(UIConst.UI_ID_GENDER_TRANSITION)
end

function GenderTransitionCtrl:renderTextList(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textUBaseText = objectReference:GetRefValue("textUBaseText")

	ClientTextUtils.setText(textUBaseText, data.text)
end

function GenderTransitionCtrl:renderAppearanceGroup(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textUBaseText = objectReference:GetRefValue("textUBaseText")
	local itemList = objectReference:GetRefValue("itemList")

	if self.tab == self.model.TAB.VALID then
		button:TryChangePage("ListLayout", 1)
	elseif self.tab == self.model.TAB.INVALID then
		button:TryChangePage("ListLayout", 0)
	end

	ClientTextUtils.setText(textUBaseText, pg.getGameString(self.model.TEXT_KEY[data.kind]))

	itemList.adaptiveWidth = false

	itemList:SetSizeX(self.view.appearanceGroupListWidth)

	function itemList.luaRenderItem(itemButton, index, itemData)
		self:renderAppearanceItem(itemButton, itemData)
	end

	function itemList.luaFinishLayout(list)
		if not self.view then
			return
		end

		button:SetSizeY(list.rectTransform.rect.height + self.view.appearanceGroupHeightPadding)
	end

	itemList:SetList(data.items)
end

function GenderTransitionCtrl:renderAppearanceItem(button, data)
	if data.targetItem then
		local objectReference = button:GetComponent("ObjectReference")
		local sourceItemUButton = objectReference:GetRefValue("sourceItemUButton")
		local targetItemUButton = objectReference:GetRefValue("targetItemUButton")

		LuaUIUtils.renderRewardItem(sourceItemUButton, data.sourceItem)
		LuaUIUtils.renderRewardItem(targetItemUButton, data.targetItem)
	else
		LuaUIUtils.renderRewardItem(button, data.sourceItem)
	end
end

return GenderTransitionCtrl
