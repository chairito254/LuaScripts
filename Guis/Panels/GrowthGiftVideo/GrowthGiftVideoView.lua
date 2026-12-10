-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrowthGiftVideo\\GrowthGiftVideoView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GrowthGiftVideoView = Class.LightClass("GrowthGiftVideoView", UIView)

function GrowthGiftVideoView:findObjects()
	local ref = self.transform:GetComponent("ObjectReference")

	self.root = ref:GetRefValue("root")
	self.btnBack = ref:GetRefValue("btnBack")
	self.txtTitle = ref:GetRefValue("txtTitle")
	self.tabList = ref:GetRefValue("tabList")
	self.videoPlayer = ref:GetRefValue("videoPlayer")
	self.progress = ref:GetRefValue("progress")
	self.rewardList = ref:GetRefValue("rewardList")
	self.btnLock = ref:GetRefValue("btnLock")
	self.btnLockUSDFText = ref:GetRefValue("btnLockUSDFText")
	self.btnGet = ref:GetRefValue("btnGet")
	self.btnGot = ref:GetRefValue("btnGot")
	self.btnGotUSDFText = ref:GetRefValue("btnGotUSDFText")
end

function GrowthGiftVideoView:registerObjects()
	return
end

function GrowthGiftVideoView:initView()
	return
end

return GrowthGiftVideoView
