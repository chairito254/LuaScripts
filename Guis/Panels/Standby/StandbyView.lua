-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Standby\\StandbyView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local StandbyView = Class.LightClass("StandbyView", UIView)

function StandbyView:findObjects()
	UIView.findObjects(self)

	self.objectReference = self.transform:GetComponent("ObjectReference")

	if not self.objectReference then
		return
	end

	self.txtTimeUSDFText = self.objectReference:GetRefValue("txtTimeUSDFText")
	self.txtDateUSDFText = self.objectReference:GetRefValue("txtDateUSDFText")
	self.batteryProgressUContainer = self.objectReference:GetRefValue("batteryProgressUContainer")
	self.btnWifiUContainer = self.objectReference:GetRefValue("btnWifiUContainer")
	self.btnTrafficUContainer = self.objectReference:GetRefValue("btnTrafficUContainer")
	self.backGroundCloseUButton = self.objectReference:GetRefValue("backGroundCloseUButton")
end

return StandbyView
