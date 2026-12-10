-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\FishingCapturePetalSource\\FishingCapturePetalSourceView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local FishingCapturePetalSourceView = Class.LightClass("FishingCapturePetalSourceView", UIView)

function FishingCapturePetalSourceView:findObjects()
	UIView.findObjects(self)

	self.objectReference = self.transform:GetComponent("ObjectReference")

	if not self.objectReference then
		return
	end

	self.btnBackUButton = self.objectReference:GetRefValue("btnBackUButton")
	self.groupTabUList = self.objectReference:GetRefValue("groupTabUList")
	self.channelUList = self.objectReference:GetRefValue("channelUList")
	self.groupTabUWidget = self.objectReference:GetRefValue("groupTabUWidget")
	self.emptyUWidget = self.objectReference:GetRefValue("emptyUWidget")
	self.backTxt = self.objectReference:GetRefValue("backTxt")
	self.boxBgUContainer = self.objectReference:GetRefValue("boxBgUContainer")
	self.leftFlowUContainer = self.objectReference:GetRefValue("leftFlowUContainer")
end

function FishingCapturePetalSourceView:loadLeftFlow(phase, onLoaded)
	self.itemNameUBaseText, self.itemDescUBaseText, self.itemCountUBaseText = nil

	self.leftFlowUContainer:SetUrlWithCallback(string.format("$UI_Node_Event_BossCatchReward_Flow_%s.prefab", phase), function(content)
		if self._destroyed or IsNil(content) then
			return
		end

		local objectReference = content:GetComponent("ObjectReference")

		self.itemNameUBaseText = objectReference:GetRefValue("itemNameUBaseText")
		self.itemDescUBaseText = objectReference:GetRefValue("itemDescUBaseText")
		self.itemCountUBaseText = objectReference:GetRefValue("itemCountUBaseText")

		onLoaded()
	end)
end

return FishingCapturePetalSourceView
