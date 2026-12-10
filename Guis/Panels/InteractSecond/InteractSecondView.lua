-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\InteractSecond\\InteractSecondView.lua

local logger = require("Core.Log.LoggerManager").getLogger("InteractSecondView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local LuaUIUtils = require("Utils.LuaUIUtils")
local InteractContentUtils = require("Guis.Panels.Interact.InteractContentUtils")
local InteractSecondView = Class.LightClass("InteractSecondView", UIView)

function InteractSecondView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.interactionUContainer = self.objectReference:GetRefValue("interactionUContainer")
	self.panelCaptureUContainer = self.objectReference:GetRefValue("panelCaptureUContainer")
	self.dialogueUContainer = self.objectReference:GetRefValue("dialogueUContainer")
end

function InteractSecondView:initView()
	self.interactionUContainer:SetActive(false)
	self.panelCaptureUContainer:SetActive(false)
	self.dialogueUContainer:SetActive(false)
end

function InteractSecondView:bindInteractionContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.multiSelectHintUWidget = objectReference:GetRefValue("multiSelectHintUWidget")
	self.petSwitchCtrlInteractBtn = objectReference:GetRefValue("petSwitchCtrlInteractBtn")
	self.interactionNewUWidget = objectReference:GetRefValue("interactionNewUWidget")
	self.multiSelectHintUContainer = objectReference:GetRefValue("multiSelectHintUContainer")
	self.equipmentWidget = objectReference:GetRefValue("equipmentWidget")
	self.listUList = self.interactionNewUWidget.transform:GetComponent("ObjectReference"):GetRefValue("listUList")

	local listPet = self.interactionNewUWidget:GetComponent("ObjectReference"):GetRefValue("listPetNewUList")

	self.petSwitchCtrlInteractBtn:SetActive(false)
	self.equipmentWidget:SetActive(false)
	listPet:SetActive(false)
	self.interactionNewUWidget:SetActive(true)
	LuaUIUtils.setUIViewVisible(self.listUList, true)
end

function InteractSecondView:unbindInteractionContent()
	if self.listUList then
		InteractContentUtils.unbindList(self.listUList)
	end
end

function InteractSecondView:releaseInteractionContent()
	if self.listUList then
		InteractContentUtils.clearList(self.listUList)
	end

	self.listUList = nil
	self.multiSelectHintUWidget = nil
	self.petSwitchCtrlInteractBtn = nil
	self.interactionNewUWidget = nil
	self.multiSelectHintUContainer = nil
	self.equipmentWidget = nil

	self.interactionUContainer:DestroyContent()
	self.interactionUContainer:SetActive(false)
end

function InteractSecondView:bindDialogueContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.dialogueUWidget = objectReference:GetRefValue("dialogueUWidget")
	self.textInfoUSDFText = objectReference:GetRefValue("textInfoUSDFText")
	self.txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
end

function InteractSecondView:releaseDialogueContent()
	self.dialogueUWidget = nil
	self.textInfoUSDFText = nil
	self.txtNameUSDFText = nil

	self.dialogueUContainer:DestroyContent()
	self.dialogueUContainer:SetActive(false)
end

function InteractSecondView:delayDestroyUIView()
	self:releaseInteractionContent()
	self:releaseDialogueContent()
	UIView.delayDestroyUIView(self)
end

return InteractSecondView
