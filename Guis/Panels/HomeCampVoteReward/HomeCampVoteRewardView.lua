-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeCampVoteReward\\HomeCampVoteRewardView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomeCampVoteRewardView = Class.LightClass("HomeCampVoteRewardView", UIView)

function HomeCampVoteRewardView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.closeIconUButton = objectReference:GetRefValue("closeIconUButton"):GetComponent("UButton")
	self.titleText = objectReference:GetRefValue("titleText")
	self.rewardList = objectReference:GetRefValue("rewardList")
end

return HomeCampVoteRewardView
