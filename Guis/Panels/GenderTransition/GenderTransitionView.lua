-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GenderTransition\\GenderTransitionView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GenderTransitionView = Class.LightClass("GenderTransitionView", UIView)

GenderTransitionView.APPEARANCE_GROUP_TEMPLATE_INDEX = 4

function GenderTransitionView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.btnConfirm = objectReference:GetRefValue("btnConfirm")
	self.txtTitleUBaseText = objectReference:GetRefValue("txtTitleUBaseText")
	self.listUList = objectReference:GetRefValue("listUList")
	self.tab1Text = objectReference:GetRefValue("tab1Text")
	self.tab2Text = objectReference:GetRefValue("tab2Text")
	self.tab01UButton = objectReference:GetRefValue("tab01UButton")
	self.tab02UButton = objectReference:GetRefValue("tab02UButton")
	self.emptyUWidget = objectReference:GetRefValue("emptyUWidget")
	self.root = objectReference:GetRefValue("root")
	self.btnCancelUButton = objectReference:GetRefValue("btnCancelUButton")
	self.btnAllSelectedUButton = objectReference:GetRefValue("btnAllSelectedUButton")
	self.btnConfirmAlterUButton = objectReference:GetRefValue("btnConfirmAlterUButton")
end

function GenderTransitionView:initView()
	self.btnCancelUButton.gameObject:SetActiveEx(false)

	local groupTemplate = self.listUList:GetTemplateItem(self.APPEARANCE_GROUP_TEMPLATE_INDEX)
	local groupList = groupTemplate:GetComponent("ObjectReference"):GetRefValue("itemList")

	self.appearanceGroupListWidth = groupList.rectTransform.rect.width
	self.appearanceGroupHeightPadding = groupTemplate.rectTransform.rect.height - groupList.rectTransform.rect.height
end

return GenderTransitionView
