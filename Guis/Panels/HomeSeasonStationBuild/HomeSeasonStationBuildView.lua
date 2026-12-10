-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationBuild\\HomeSeasonStationBuildView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomeSeasonStationBuildView = Class.LightClass("HomeSeasonStationBuildView", UIView)

HomeSeasonStationBuildView.STAGE_COUNT = 5

function HomeSeasonStationBuildView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.btnInfoUButton = objectReference:GetRefValue("btnInfoUButton")
	self.btnPersonalInfoUButton = objectReference:GetRefValue("btnPersonalInfoUButton")
	self.btnGotoUButton = objectReference:GetRefValue("btnGotoUButton")
	self.btnGoUButton = objectReference:GetRefValue("btnGoUButton")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	self.txtTotalTitleUSDFText = objectReference:GetRefValue("txtTotalTitleUSDFText")
	self.txtStationProgressTitleUSDFText = objectReference:GetRefValue("txtStationProgressTitleUSDFText")
	self.txtPersonalProgressTitleUSDFText = objectReference:GetRefValue("txtPersonalProgressTitleUSDFText")
	self.txtRewardTitleUSDFText = objectReference:GetRefValue("txtRewardTitleUSDFText")
	self.scrollRewardDescUScrollRect = objectReference:GetRefValue("scrollRewardDescUScrollRect")
	self.txtPersonalTitleUSDFText = objectReference:GetRefValue("txtPersonalTitleUSDFText")
	self.txtMembersTitleUSDFText = objectReference:GetRefValue("txtMembersTitleUSDFText")
	self.txtGotoUSDFText = objectReference:GetRefValue("txtGotoUSDFText")
	self.listPlayerUList = objectReference:GetRefValue("listPlayerUList")
	self.txtTotalUSDFText = objectReference:GetRefValue("txtTotalUSDFText")
	self.txtBasicUSDFText = objectReference:GetRefValue("txtBasicUSDFText")
	self.txtBeautyUSDFText = objectReference:GetRefValue("txtBeautyUSDFText")
	self.txtPersonalUSDFText = objectReference:GetRefValue("txtPersonalUSDFText")
	self.stationStages = {}

	for index = 1, HomeSeasonStationBuildView.STAGE_COUNT do
		self.stationStages[index] = {
			rewardUComponent = objectReference:GetRefValue("stationReward" .. index .. "UComponent"),
			rewardUButton = objectReference:GetRefValue("stationReward" .. index .. "UButton"),
			stationUComponent = objectReference:GetRefValue("stationProgress" .. index .. "UComponent"),
			stationUProgress = objectReference:GetRefValue("stationProgress" .. index .. "UProgress"),
			stationUSDFText = objectReference:GetRefValue("stationProgress" .. index .. "USDFText"),
			personalUComponent = objectReference:GetRefValue("personalProgress" .. index .. "UComponent"),
			personalUProgress = objectReference:GetRefValue("personalProgress" .. index .. "UProgress"),
			personalUSDFText = objectReference:GetRefValue("personalProgress" .. index .. "USDFText")
		}
	end

	self.stationUComponent0 = objectReference:GetRefValue("stationProgress0UComponent")
	self.stationUProgress0 = objectReference:GetRefValue("stationProgress0UProgress")
	self.personalUComponent0 = objectReference:GetRefValue("personalProgress0UComponent")
	self.personalUProgress0 = objectReference:GetRefValue("personalProgress0UProgress")
	self.txtPersonalBasicUSDFText = objectReference:GetRefValue("txtPersonalBasicUSDFText")
	self.txtPersonalBeautyUSDFText = objectReference:GetRefValue("txtPersonalBeautyUSDFText")
	self.listPersonalRewardUList = objectReference:GetRefValue("listPersonalRewardUList")
	self.scoreBoxUComponent = objectReference:GetRefValue("scoreBoxUComponent")
	self.rewardBigUButton = objectReference:GetRefValue("rewardBigUButton")
end

function HomeSeasonStationBuildView:registerObjects()
	return
end

function HomeSeasonStationBuildView:initView()
	return
end

return HomeSeasonStationBuildView
