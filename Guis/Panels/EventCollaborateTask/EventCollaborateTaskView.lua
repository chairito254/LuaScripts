-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventCollaborateTask\\EventCollaborateTaskView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local EventCollaborateTaskView = Class.LightClass("EventCollaborateTaskView", UIView)

function EventCollaborateTaskView:findObjects()
	UIView.findObjects(self)

	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.listUList = self.objectReference:GetRefValue("listUList")
	self.btnClose = self.objectReference:GetRefValue("btnClose")
	self.popupUWidget = self.objectReference:GetRefValue("popupUWidget")
	self.titleText = self.popupUWidget:GetComponent("ObjectReference"):GetRefValue("titleText")
	self.buttonUButton = self.objectReference:GetRefValue("buttonUButton")

	local totalReference = self.buttonUButton:GetComponent("ObjectReference")

	self.totalNameText = totalReference:GetRefValue("txtNameUBaseText")
	self.totalNumText = totalReference:GetRefValue("textNumUBaseText")
	self.totalItemUButton = totalReference:GetRefValue("itemUButton")
end

return EventCollaborateTaskView
