-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasonsReview\\GrabEggsPastSeasonsReviewView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GrabEggsPastSeasonsReviewView = Class.LightClass("GrabEggsPastSeasonsReviewView", UIView)

function GrabEggsPastSeasonsReviewView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.objectReference = objectReference
	self.rootUComponent = self.widget
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.titleUSDFText = objectReference:GetRefValue("titleUSDFText")
	self.seasonTimeUWidget = objectReference:GetRefValue("seasonTimeUWidget")
	self.seasonNameUSDFText = objectReference:GetRefValue("seasonNameUSDFText")
	self.seasonTimeUSDFText = objectReference:GetRefValue("seasonTimeUSDFText")
	self.seasonIconUImage = objectReference:GetRefValue("seasonIconUImage")
	self.infoUList = objectReference:GetRefValue("infoUList")
	self.petUList = objectReference:GetRefValue("petUList")
	self.noDataUSDFText = objectReference:GetRefValue("noDataUSDFText")
	self.rankUWidget = objectReference:GetRefValue("rankUWidget")
	self.rankNameUSDFText = objectReference:GetRefValue("rankNameUSDFText")
	self.rankIconUImage = objectReference:GetRefValue("rankIconUImage")
	self.iconBoardUImage = objectReference:GetRefValue("iconBoardUImage")
	self.rankLevelUSDFText = objectReference:GetRefValue("rankLevelUSDFText")
	self.eggUList = objectReference:GetRefValue("eggUList")
	self.eggNumUSDFText = objectReference:GetRefValue("eggNumUSDFText")
end

function GrabEggsPastSeasonsReviewView:registerObjects()
	return
end

function GrabEggsPastSeasonsReviewView:initView()
	return
end

return GrabEggsPastSeasonsReviewView
