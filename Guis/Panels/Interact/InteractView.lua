-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Interact\\InteractView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local LuaUIUtils = require("Utils.LuaUIUtils")
local InteractView = Class.LightClass("InteractView", UIView)
local ClientTextUtils = require("Utils.ClientTextUtils")
local InteractContentUtils = require("Guis.Panels.Interact.InteractContentUtils")

function InteractView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.interactionUContainer = self.objectReference:GetRefValue("interactionUContainer")
	self.panelCaptureUContainer = self.objectReference:GetRefValue("panelCaptureUContainer")
	self.dialogueUContainer = self.objectReference:GetRefValue("dialogueUContainer")
end

function InteractView:initView()
	self.interactionUContainer:SetActive(false)
	self.panelCaptureUContainer:SetActive(false)
	self.dialogueUContainer:SetActive(false)
end

function InteractView:bindPanelContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.multiSelectHintUWidget = objectReference:GetRefValue("multiSelectHintUWidget")
	self.petSwitchCtrlInteractBtn = objectReference:GetRefValue("petSwitchCtrlInteractBtn")
	self.petSwitchCtrlInteractBtnKB = objectReference:GetRefValue("petSwitchCtrlInteractBtnKB")
	self.petSwitchCtrlIcon = objectReference:GetRefValue("petSwitchCtrlIcon")
	self.interactionNewUWidget = objectReference:GetRefValue("interactionNewUWidget")
	self.equipmentWidget = objectReference:GetRefValue("equipmentWidget")
	self.equipmentName = objectReference:GetRefValue("equipmentName")
	self.multiSelectHintUContainer = objectReference:GetRefValue("multiSelectHintUContainer")
	self.pwtSwitchCtrlTxt = self.petSwitchCtrlInteractBtn:GetComponent("ObjectReference"):GetRefValue("txtNameUSDFText")

	self:setUpSingleInteractBtn(self.petSwitchCtrlInteractBtn)
	self.interactionNewUWidget:SetActive(true)
	self.equipmentWidget:SetActive(false)
	LuaUIUtils.setUIViewVisible(self.multiSelectHintUWidget, false)
end

function InteractView:bindCaptureContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.catchUButton = objectReference:GetRefValue("catchUButton")
	self.panelCaptureUWidget = objectReference:GetRefValue("panelCaptureUWidget")

	self.panelCaptureUWidget:SetActive(true)

	local objRef = self.catchUButton.transform:GetComponent("ObjectReference")

	self.quickItemIcon = objRef:GetRefValue("itemIcon")
	self.quickTxtName = objRef:GetRefValue("txtName")
	self.quickEmptyTxtName = objRef:GetRefValue("emptyTxtName")
	self.quickTxtRate = objRef:GetRefValue("txtRate")
	self.catchUButton:GetComponent("KeyBindingPro").actionPath = "Hud/Interact"
	self.quickProgress = objRef:GetRefValue("progress")
end

function InteractView:unbindContent()
	if self.interactionNewUWidget then
		local objectReference = self.interactionNewUWidget:GetComponent("ObjectReference")

		InteractContentUtils.unbindList(objectReference:GetRefValue("listUList"))
		InteractContentUtils.unbindList(objectReference:GetRefValue("listPetNewUList"))
	end

	if self.petSwitchCtrlInteractBtn then
		InteractContentUtils.clearButton(self.petSwitchCtrlInteractBtn)
	end

	if self.catchUButton then
		InteractContentUtils.clearButton(self.catchUButton)
	end
end

function InteractView:releasePanelContent()
	if self.interactionNewUWidget then
		local objectReference = self.interactionNewUWidget:GetComponent("ObjectReference")

		InteractContentUtils.clearList(objectReference:GetRefValue("listUList"))
		InteractContentUtils.clearList(objectReference:GetRefValue("listPetNewUList"))
	end

	if self.petSwitchCtrlInteractBtn then
		InteractContentUtils.clearButton(self.petSwitchCtrlInteractBtn)
	end

	self.multiSelectHintUWidget = nil
	self.petSwitchCtrlInteractBtn = nil
	self.petSwitchCtrlInteractBtnKB = nil
	self.petSwitchCtrlIcon = nil
	self.interactionNewUWidget = nil
	self.equipmentWidget = nil
	self.equipmentName = nil
	self.multiSelectHintUContainer = nil
	self.pwtSwitchCtrlTxt = nil

	self.interactionUContainer:DestroyContent()
	self.interactionUContainer:SetActive(false)
end

function InteractView:releaseCaptureContent()
	if self.quickProgress then
		self.quickProgress:KillProcessAnim()
	end

	if self.catchUButton then
		InteractContentUtils.clearButton(self.catchUButton)
	end

	self.catchUButton = nil
	self.panelCaptureUWidget = nil
	self.quickItemIcon = nil
	self.quickTxtName = nil
	self.quickEmptyTxtName = nil
	self.quickTxtRate = nil
	self.quickProgress = nil

	self.panelCaptureUContainer:DestroyContent()
	self.panelCaptureUContainer:SetActive(false)
end

function InteractView:delayDestroyUIView()
	self:releasePanelContent()
	self:releaseCaptureContent()
	UIView.delayDestroyUIView(self)
end

function InteractView:setUpSingleInteractBtn(button)
	local isMobile = pg.global.ui.uiMgr:CheckIsMobileInteract()

	button.isSelected = not isMobile
end

function InteractView:showSwitchCtrl(styleInfo)
	self.petSwitchCtrlInteractBtnKB.actionPath = styleInfo.hotkeyType
	self.petSwitchCtrlIcon.url = styleInfo.iconId

	local actionText = pg.getLocalizationText(styleInfo.actionName)
	local platformHooks = InteractView._platformHooks

	actionText = platformHooks and platformHooks.showSwitchCtrlText and platformHooks.showSwitchCtrlText(self, styleInfo, actionText) or actionText

	ClientTextUtils.setText(self.pwtSwitchCtrlTxt, actionText)
end

return InteractView
