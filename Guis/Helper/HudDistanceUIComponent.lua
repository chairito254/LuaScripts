-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Helper\\HudDistanceUIComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local HudDistanceUtils = require("Utils.HudDistanceUtils")
local MessageName = require("Const.MessageName")
local HudDistanceUIComponent = Class.LightClass("HudDistanceUIComponent", UIComponent)

HudDistanceUIComponent.messages = {
	[MessageName.HUD_DISTANCE_SETTING_CHANGED] = {
		"refreshOffset",
		true
	},
	[MessageName.SCREEN_RESOLUTION_UPDATE] = {
		"refreshOffset",
		true
	}
}

function HudDistanceUIComponent:initView()
	self.binding = HudDistanceUtils.createBinding(self.uWidget, self.extInfo.group)

	self:refreshOffset()
end

function HudDistanceUIComponent:refreshOffset()
	HudDistanceUtils.applyOffset(self.binding, HudDistanceUtils.getOffset(self.extInfo.group))
end

function HudDistanceUIComponent:onShow()
	self:refreshOffset()
end

function HudDistanceUIComponent:onVisibleChange(visible)
	if visible then
		self:refreshOffset()
	end
end

return HudDistanceUIComponent
