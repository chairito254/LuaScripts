-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MultiChooseChest\\MultiChooseChestCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local HotkeyConst = require("Const.HotkeyConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Lume = require("Core.Common.lume")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemUtils = require("Common.Utils.ItemUtils")
local ItemConst = require("Common.Const.ItemConst")
local ClientUtils = require("Utils.ClientUtils")
local NoticeDef = require("Common.NoticeDef")
local MultiChooseChestCtrl = Class.LightClass("MultiChooseChestCtrl", UICtrl)
local LuaMsgUtils = require("Utils.LuaMsgUtils")

MultiChooseChestCtrl.messages = {}

function MultiChooseChestCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
	self:Init(info)
end

function MultiChooseChestCtrl:destroy()
	return
end

function MultiChooseChestCtrl:addListener()
	local closeBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.root.gameObject, "closeBind")

	closeBind.isVirtual = true
	closeBind.priority = -1
	closeBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel

	function closeBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:closePanel()
		end
	end

	function self.view.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.view.btnClose1UButton.luaClick()
		self:closePanel()
	end

	function self.view.btnCancelUButton.luaClick()
		self:closePanel()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		self:renderRewardItems(button, index, data)
	end

	function self.view.listUList.luaSelectedChanged(_, _)
		self:refreshSelectedData()
	end

	function self.view.btnConfirmUButton.luaClick()
		self:onEnsureClick()
	end
end

function MultiChooseChestCtrl:onDestroy()
	UICtrl.onDestroy(self)
end

function MultiChooseChestCtrl:Init(info)
	if not info.itemId then
		return
	end

	self.chestItemId = info.itemId

	ClientTextUtils.setText(self.view.txtTitleUSDFText, LuaUIUtils.getNameByItemId(self.chestItemId))

	self.chestItemOwned = ItemUtils.getItemCountById(pg.me, self.chestItemId)

	if self.chestItemOwned <= 0 then
		return
	end

	local effect = self.model:getChestEffect(self.chestItemId)

	if not effect then
		return
	end

	self.maxCount = effect.params[2]

	if self.maxCount <= 0 then
		return
	end

	self.selectedItems = {}
	self.lockUnselected = false

	self:refreshTitleNum()

	self.view.numSelector.minValue = 1
	self.view.numSelector.maxValue = effect.sType == ItemConst.USEITEM_TYPE_MULTI_CHOOSE_CHEST_CONDITION and 1 or self.chestItemOwned
	self.view.numSelector.stepSize = 1

	if self.maxCount == 1 then
		self.view.listUList.groupType = CS.XGUI.EGroupType.Radio
		self.view.listUList.cancelSupport = true
	else
		self.view.listUList.groupType = CS.XGUI.EGroupType.Check
		self.view.listUList.cancelSupport = false
	end

	self.view.listUList:SetList(self.model:getAllRewards(effect))
end

function MultiChooseChestCtrl:refreshTitleNum()
	local selectedCount = Lume.count(self.selectedItems)
	local color = selectedCount < self.maxCount and "<color=#FF7575>%s</color>" or "<color=#5F93E0>%s</color>"

	ClientTextUtils.setText(self.view.textUSDFText, string.format(pg.getGameString("MULTI_CHOOSE_CHEST_TIP"), string.format(color, selectedCount), self.maxCount))

	if selectedCount < self.maxCount then
		self.view.btnConfirmUButton:TryChangePage("button", 4)
	else
		self.view.btnConfirmUButton:TryChangePage("button", 0)
	end
end

function MultiChooseChestCtrl:renderRewardItems(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local rewardItemUButton = objectReference:GetRefValue("rewardItemUButton")
	local textUSDFText = objectReference:GetRefValue("textUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, data.itemName)
	ClientTextUtils.setText(textUSDFText, data.description)
	LuaUIUtils.renderRewardItem(rewardItemUButton, data)
	self:refreshRewardState(button, data)
end

function MultiChooseChestCtrl:refreshRewardState(button, data)
	local state = 0

	if data.conditionLocked then
		state = 2
	elseif self.lockUnselected and not button.isSelected then
		state = 1
	end

	data.disabled = state ~= 0
	button.interactable = not data.disabled

	button:TryChangePage("State", state)
end

function MultiChooseChestCtrl:refreshSelectedData()
	table.clear(self.selectedItems)

	local btns = self.view.listUList:GetAllButtons()

	for i = 0, btns.Length - 1 do
		local data = btns[i].dataFromUList

		if btns[i].isSelected and not data.conditionLocked then
			self.selectedItems[data.rewardIndex] = true
		end
	end

	self.lockUnselected = self.maxCount > 1 and Lume.count(self.selectedItems) >= self.maxCount

	for i = 0, btns.Length - 1 do
		self:refreshRewardState(btns[i], btns[i].dataFromUList)
	end

	self:refreshTitleNum()
end

function MultiChooseChestCtrl:onEnsureClick()
	if Lume.count(self.selectedItems) < self.maxCount then
		pg.global.showBubbleMessageRaw(pg.getGameString("MULTI_CHOOSE_CHEST_NOT_VALID"))

		return
	end

	if ClientUtils.isItemLockedForConsume(self.chestItemId, self.view.numSelector.value) then
		pg.global.showBubbleMessage(NoticeDef.ITEM_LOCKED)

		return
	end

	local clientArgs = {
		selects = Lume.clone(self.selectedItems)
	}

	LuaMsgUtils.useItemById(self.chestItemId, self.view.numSelector.value, clientArgs)
	self:closePanel()
end

function MultiChooseChestCtrl:closePanel()
	self:destroy()
	pg.global.ui:close(UIConst.UI_ID_MULTI_CHOOSE_CHEST)
end

return MultiChooseChestCtrl
