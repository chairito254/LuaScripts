-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\WorldRacingLimitedReward\\WorldRacingLimitedRewardView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local WorldRacingLimitedRewardView = Class.LightClass("WorldRacingLimitedRewardView", UIView)

function WorldRacingLimitedRewardView:findObjects()
	UIView.findObjects(self)

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.titleUBaseText = objectReference:GetRefValue("titleUBaseText")
	self.tabListUList = objectReference:GetRefValue("tabListUList")
	self.taskListUList = objectReference:GetRefValue("taskListUList")
	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.modeTabUComponent = objectReference:GetRefValue("modeTabUComponent")
	self.modeTabListUList = objectReference:GetRefValue("modeTabListUList")
	self.weeklyResetUWidget = objectReference:GetRefValue("weeklyResetUWidget")
	self.weeklyResetUCountDown = objectReference:GetRefValue("weeklyResetUCountDown")
end

return WorldRacingLimitedRewardView
