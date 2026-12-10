-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GuideInferiorPanel\\GuideInferiorPanelView.lua

local UIView = require("Guis.UIView")
local Class = require("Core.Framework.Class")
local GuideInferiorPanelView = Class.LightClass("GuideInferiorPanelView", UIView)

function GuideInferiorPanelView:findObjects()
	return
end

function GuideInferiorPanelView:registerObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.inferiorContainer = objectReference:GetRefValue("inferiorContainer")
	self.floatingNodeRect = objectReference:GetRefValue("floatingNodeRect")
	self.fixedNodeRect = objectReference:GetRefValue("fixedNodeRect")
end

function GuideInferiorPanelView:initView()
	return
end

return GuideInferiorPanelView
