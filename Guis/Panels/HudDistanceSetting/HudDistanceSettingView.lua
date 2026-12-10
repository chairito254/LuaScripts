-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudDistanceSetting\\HudDistanceSettingView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HudDistanceConst = require("Const.HudDistanceConst")
local HudDistanceUtils = require("Utils.HudDistanceUtils")
local HudDistanceSettingView = Class.LightClass("HudDistanceSettingView", UIView)

function HudDistanceSettingView:findObjects()
	local reference = self.transform:GetComponent("ObjectReference")

	self.listUList = reference:GetRefValue("listUList")
	self.btnConfirmUButton = reference:GetRefValue("btnConfirmUButton")
	self.btnCancelUButton = reference:GetRefValue("btnCancelUButton")
	self.previewBindings = {}

	for _, group in ipairs(HudDistanceConst.GROUPS) do
		local widget = reference:GetRefValue(group.previewRef)

		self.previewBindings[group.key] = HudDistanceUtils.createBinding(widget, group)
	end
end

function HudDistanceSettingView:initView()
	self.btnConfirmUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText").text = pg.getGameString("HUD_DISTANCE_CONFIRM")
	self.btnCancelUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText").text = pg.getGameString("HUD_DISTANCE_CANCEL")
end

return HudDistanceSettingView
