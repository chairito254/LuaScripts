-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsCollectionSeasonBegin\\GrabEggsCollectionSeasonBeginView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GrabEggsCollectionSeasonBeginView = Class.LightClass("GrabEggsCollectionSeasonBeginView", UIView)

function GrabEggsCollectionSeasonBeginView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.title = objectReference:GetRefValue("title")
	self.desc = objectReference:GetRefValue("desc")
	self.button = objectReference:GetRefValue("button")
end

return GrabEggsCollectionSeasonBeginView
