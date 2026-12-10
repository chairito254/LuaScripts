-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\DouyinSidebarEntry\\DouyinSidebarEntryView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local DouyinSidebarEntryView = Class.LightClass("DouyinSidebarEntryView", UIView)

function DouyinSidebarEntryView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.entryUButton = objectReference:GetRefValue("entryUButton")
end

return DouyinSidebarEntryView
