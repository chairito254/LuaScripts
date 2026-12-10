-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarFacePresetSaving\\AvatarFacePresetSavingView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AvatarFacePresetSavingView = Class.LightClass("AvatarFacePresetSavingView", UIView)

function AvatarFacePresetSavingView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.titleText = objectReference:GetRefValue("titleText")
	self.savingTitle = objectReference:GetRefValue("savingTitle")
	self.savingDesc = objectReference:GetRefValue("savingDesc")
	self.type1Btn = objectReference:GetRefValue("type1Btn")
	self.type2Btn = objectReference:GetRefValue("type2Btn")
	self.consumeTitle = objectReference:GetRefValue("consumeTitle")
	self.listItemsUList = objectReference:GetRefValue("listItemsUList")
	self.btnSaveUButton = objectReference:GetRefValue("btnSaveUButton")
	self.titleFull = objectReference:GetRefValue("titleFull")
	self.titleFullDesc = objectReference:GetRefValue("titleFullDesc")
	self.titleFullValue = objectReference:GetRefValue("titleFullValue")
	self.fullUList = objectReference:GetRefValue("fullUList")
	self.root = objectReference:GetRefValue("root")
end

function AvatarFacePresetSavingView:registerObjects()
	return
end

function AvatarFacePresetSavingView:setTexts(keys)
	ClientTextUtils.setText(self.titleText, pg.getGameString(keys.SAVING_BACK))
	ClientTextUtils.setText(self.savingTitle, pg.getGameString(keys.SAVING_TITLE))
	ClientTextUtils.setText(self.savingDesc, pg.getGameString(keys.SAVING_DESC))
	ClientTextUtils.setText(self.consumeTitle, pg.getGameString(keys.SAVING_CONSUME))

	local objectReference = self.type1Btn:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(keys.SCULPT_PRESET_TYPE))

	objectReference = self.type2Btn:GetComponent("ObjectReference")
	txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(keys.MAKEUP_PRESET_TYPE))

	objectReference = self.btnSaveUButton:GetComponent("ObjectReference")
	txtNameUSDFText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString("ACCESSORY_SAVE"))
	ClientTextUtils.setText(self.titleFull, pg.getGameString(keys.SAVING_FULL_TITLE))
	ClientTextUtils.setText(self.titleFullDesc, pg.getGameString(keys.SAVING_FULL_DESC))
end

function AvatarFacePresetSavingView:refreshSelection(saveType, consumes, locked, showSlots)
	self.root:TryChangePage("RightPnl", showSlots and 1 or 0)
	self.type1Btn:SetSelected(saveType == 1)
	self.type2Btn:SetSelected(saveType == 2)

	self.type1Btn.interactable = not locked
	self.type2Btn.interactable = not locked
	self.btnSaveUButton.interactable = not locked
	self.btnBackUButton.interactable = not locked

	self.listItemsUList:SetList(consumes)
	self.consumeTitle.gameObject:SetActiveEx(not showSlots and #consumes > 0)
	self.listItemsUList.gameObject:SetActiveEx(not showSlots and #consumes > 0)
end

function AvatarFacePresetSavingView:refreshSlots(slots)
	ClientTextUtils.setText(self.titleFullValue, string.format("%d/%d", slots.used, slots.total))
	self.fullUList:SetList(slots.items)
end

function AvatarFacePresetSavingView:clearListeners()
	self.btnBackUButton.luaClick = nil
	self.btnSaveUButton.luaClick = nil
	self.type1Btn.luaClick = nil
	self.type2Btn.luaClick = nil
	self.type1Btn.luaSelectChanged = nil
	self.type2Btn.luaSelectChanged = nil
	self.listItemsUList.luaRenderItem = nil
	self.fullUList.luaRenderItem = nil
	self.fullUList.luaClick = nil
end

return AvatarFacePresetSavingView
