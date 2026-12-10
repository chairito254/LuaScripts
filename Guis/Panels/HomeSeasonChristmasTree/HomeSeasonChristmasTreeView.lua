-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonChristmasTree\\HomeSeasonChristmasTreeView.lua

local logger = require("Core.Log.LoggerManager").getLogger("HomeSeasonChristmasTreeView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomeSeasonChristmasTreeView = Class.LightClass("HomeSeasonChristmasTreeView", UIView)

function HomeSeasonChristmasTreeView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.btnGoUButton = objectReference:GetRefValue("btnGoUButton")
	self.btnUpUButton = objectReference:GetRefValue("btnUpUButton")
	self.btnDownUButton = objectReference:GetRefValue("btnDownUButton")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.btnGetUButton = objectReference:GetRefValue("btnGetUButton")
	self.btnShowAllUButton = objectReference:GetRefValue("btnShowAllUButton")
	self.btnInfoUButton = objectReference:GetRefValue("btnInfoUButton")
	self.tMPBackUSDFText = objectReference:GetRefValue("tMPBackUSDFText")
	self.textTips1USDFText = objectReference:GetRefValue("textTips1USDFText")
	self.textTips2USDFText = objectReference:GetRefValue("textTips2USDFText")
	self.textTips3USDFText = objectReference:GetRefValue("textTips3USDFText")
	self.txtNumNowUSDFText = objectReference:GetRefValue("txtNumNowUSDFText")
	self.txtNumTotalUSDFText = objectReference:GetRefValue("txtNumTotalUSDFText")
	self.txtPrrogressUSDFText = objectReference:GetRefValue("txtPrrogressUSDFText")
	self.txtGoNameUSDFText = objectReference:GetRefValue("txtGoNameUSDFText")
	self.txtPartUSDFText = objectReference:GetRefValue("txtPartUSDFText")
	self.txtShowAllUSDFText = objectReference:GetRefValue("txtShowAllUSDFText")
	self.txtHaveTitleUSDFText = objectReference:GetRefValue("txtHaveTitleUSDFText")
	self.txtRightTipsUSDFText = objectReference:GetRefValue("txtRightTipsUSDFText")
	self.txtConfirmUSDFText = objectReference:GetRefValue("txtConfirmUSDFText")
	self.txtCannotUSDFText = objectReference:GetRefValue("txtCannotUSDFText")
	self.txtHaveNoneUSDFText = objectReference:GetRefValue("txtHaveNoneUSDFText")
	self.txtBtnGetUSDFText = objectReference:GetRefValue("txtBtnGetUSDFText")
	self.txtTimesUSDFText = objectReference:GetRefValue("txtTimesUSDFText")
	self.txtNumAllUSDFText = objectReference:GetRefValue("txtNumAllUSDFText")
	self.listRewardUList = objectReference:GetRefValue("listRewardUList")
	self.listDecoratedUList = objectReference:GetRefValue("listDecoratedUList")
	self.listPointsUList = objectReference:GetRefValue("listPointsUList")
	self.listTab3thUList = objectReference:GetRefValue("listTab3thUList")
	self.listOrnamentsUList = objectReference:GetRefValue("listOrnamentsUList")
	self.nodeTreeUWidget = objectReference:GetRefValue("nodeTreeUWidget")
	self.pointPlayerUWidget = objectReference:GetRefValue("pointPlayerUWidget")

	local pointObjectReference = self.pointPlayerUWidget:GetComponent("ObjectReference")

	self.txtNameUSDFText = pointObjectReference:GetRefValue("txtNameUSDFText")
	self.boxEditUContainer = pointObjectReference:GetRefValue("boxEditUContainer")
	self.pointUButton = pointObjectReference:GetRefValue("pointUButton")
	self.boxOrnamentsUWidget = objectReference:GetRefValue("boxOrnamentsUWidget")
end

function HomeSeasonChristmasTreeView:registerObjects()
	return
end

function HomeSeasonChristmasTreeView:initView()
	return
end

return HomeSeasonChristmasTreeView
