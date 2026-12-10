-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestCutrain\\QuestCutrainView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local QuestCutrainView = Class.LightClass("QuestCutrainView", UIView)

function QuestCutrainView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.textTtileUSDFText = objectReference:GetRefValue("textTtileUSDFText")
	self.textTimeUSDFText = objectReference:GetRefValue("textTimeUSDFText")
	self.textChapterUSDFText = objectReference:GetRefValue("textChapterUSDFText")
	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.listRewardUList = objectReference:GetRefValue("listRewardUList")
end

function QuestCutrainView:registerObjects()
	return
end

function QuestCutrainView:initView()
	return
end

return QuestCutrainView
