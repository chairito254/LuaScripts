-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventReturnPop\\EventReturnPopView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local EventReturnPopView = Class.LightClass("EventReturnPopView", UIView)

function EventReturnPopView:findObjects()
	UIView.findObjects(self)

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.titleUSDFText = objectReference:GetRefValue("titleUSDFText")
	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.nameUSDFText = objectReference:GetRefValue("nameUSDFText")
	self.btnUButton = objectReference:GetRefValue("btnUButton")
end

return EventReturnPopView
