-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\LDWheel\\LDWheelView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local LDWheelView = Class.LightClass("LDWheelView", UIView)

function LDWheelView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")

	if not self.objectReference then
		return
	end

	self.disc1ObjectReference = self.objectReference:GetRefValue("disc1ObjectReference")
	self.disc2ObjectReference = self.objectReference:GetRefValue("disc2ObjectReference")
	self.roundBigUWidget = self.objectReference:GetRefValue("roundBigUWidget")
	self.roundSmallUWidget = self.objectReference:GetRefValue("roundSmallUWidget")
	self.btnCloseUButton = self.objectReference:GetRefValue("btnCloseUButton")
	self.innerButtons = self:findDiscButtons(self.disc2ObjectReference)
	self.outerButtons = self:findDiscButtons(self.disc1ObjectReference)
end

function LDWheelView:findDiscButtons(objectReference)
	local buttons = {}

	if not objectReference then
		return buttons
	end

	for index = 0, 3 do
		buttons[index + 1] = objectReference:GetRefValue(string.format("cell%dUButton", index))
	end

	return buttons
end

function LDWheelView:initView()
	self.roundBigUWidget.gameObject:SetActiveEx(false)
	self.roundSmallUWidget.gameObject:SetActiveEx(false)
end

return LDWheelView
