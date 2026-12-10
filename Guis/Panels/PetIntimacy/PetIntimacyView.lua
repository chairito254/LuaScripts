-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetIntimacy\\PetIntimacyView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PetIntimacyView = Class.LightClass("PetIntimacyView", UIView)

function PetIntimacyView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	self.listLevelUList = objectReference:GetRefValue("listLevelUList")
end

return PetIntimacyView
