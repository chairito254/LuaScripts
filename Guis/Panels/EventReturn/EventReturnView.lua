-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventReturn\\EventReturnView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local EventReturnView = Class.LightClass("EventReturnView", UIView)

function EventReturnView:findObjects()
	UIView.findObjects(self)

	local ref = self.transform:GetComponent("ObjectReference")

	self.taskContainer = ref:GetRefValue("taskContainer")
	self.signContainer = ref:GetRefValue("signContainer")
	self.backButton = ref:GetRefValue("backButton")
	self.titleText = ref:GetRefValue("titleText")
end

return EventReturnView
