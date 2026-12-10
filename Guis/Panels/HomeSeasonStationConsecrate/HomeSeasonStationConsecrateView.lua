-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationConsecrate\\HomeSeasonStationConsecrateView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomeSeasonStationConsecrateView = Class.LightClass("HomeSeasonStationConsecrateView", UIView)

function HomeSeasonStationConsecrateView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	self.txtStationBuildTitleUSDFText = objectReference:GetRefValue("txtStationBuildTitleUSDFText")
	self.txtRefreshCostTitleUSDFText = objectReference:GetRefValue("txtRefreshCostTitleUSDFText")
	self.btnViewDetailUButton = objectReference:GetRefValue("btnViewDetailUButton")
	self.btnInfoUButton = objectReference:GetRefValue("btnInfoUButton")
	self.btnRuleInfoUButton = objectReference:GetRefValue("btnRuleInfoUButton")
	self.txtStageUSDFText = objectReference:GetRefValue("txtStageUSDFText")
	self.listTaskUList = objectReference:GetRefValue("listTaskUList")
	self.progressUProgress = objectReference:GetRefValue("progressUProgress")
	self.numProgressUSDFText = objectReference:GetRefValue("numProgressUSDFText")
	self.imgStageUImage = objectReference:GetRefValue("imgStageUImage")
	self.txtReceiveCountUSDFText = objectReference:GetRefValue("txtReceiveCountUSDFText")
	self.refreshCostCurrencyUButton = objectReference:GetRefValue("refreshCostCurrencyUButton")
	self.listCurrencyUList = objectReference:GetRefValue("listCurrencyUList")
	self.txtRefreshCountdownUSDFText = objectReference:GetRefValue("txtRefreshCountdownUSDFText")
end

return HomeSeasonStationConsecrateView
