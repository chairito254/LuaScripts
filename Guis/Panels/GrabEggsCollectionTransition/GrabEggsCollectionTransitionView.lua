-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsCollectionTransition\\GrabEggsCollectionTransitionView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GrabEggsCollectionTransitionView = Class.LightClass("GrabEggsCollectionTransitionView", UIView)

function GrabEggsCollectionTransitionView:findObjects()
	local reference = self.transform:GetComponent("ObjectReference")

	self.blackUContainer = reference:GetRefValue("blackUContainer")
	self.celestialContainer = reference:GetRefValue("celestialContainer")
end

function GrabEggsCollectionTransitionView:initView()
	self.blackUContainer.gameObject:SetActiveEx(false)
	self.celestialContainer.gameObject:SetActiveEx(false)
end

return GrabEggsCollectionTransitionView
