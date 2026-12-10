-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioSetting\\PhotographyStudioSettingView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PhotographyStudioSettingView = Class.LightClass("PhotographyStudioSettingView", UIView)

function PhotographyStudioSettingView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.btnClosePanalUButton = objectReference:GetRefValue("btnClosePanalUButton")
	self.txtDescriptionUSDFText = objectReference:GetRefValue("txtDescriptionUSDFText")
	self.listUList = objectReference:GetRefValue("listUList")
end

function PhotographyStudioSettingView:registerObjects()
	return
end

function PhotographyStudioSettingView:initView()
	return
end

return PhotographyStudioSettingView
