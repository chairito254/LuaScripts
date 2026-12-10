-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomelandPlotDesign\\HomelandPlotDesignView.lua

local logger = require("Core.Log.LoggerManager").getLogger("HomelandPlotDesignView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomelandPlotDesignView = Class.LightClass("HomelandPlotDesignView", UIView)

function HomelandPlotDesignView:findObjects()
	return
end

function HomelandPlotDesignView:registerObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listPlotUList = objectReference:GetRefValue("listPlotUList")
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.tMPUSDFText = objectReference:GetRefValue("tMPUSDFText")
	self.listTabUList = objectReference:GetRefValue("listTabUList")
	self.popupUWidget = objectReference:GetRefValue("popupUWidget")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	self.listDetailUList = objectReference:GetRefValue("listDetailUList")
	self.txtTipsUSDFText = objectReference:GetRefValue("txtTipsUSDFText")
	self.btnSaveUButton = objectReference:GetRefValue("btnSaveUButton")
	self.txtSaveUSDFText = objectReference:GetRefValue("txtSaveUSDFText")
	self.btnApplyUButton = objectReference:GetRefValue("btnApplyUButton")
	self.txtApplyUSDFText = objectReference:GetRefValue("txtApplyUSDFText")
	self.widgetUWidget = objectReference:GetRefValue("widgetUWidget")
end

function HomelandPlotDesignView:initView()
	return
end

return HomelandPlotDesignView
