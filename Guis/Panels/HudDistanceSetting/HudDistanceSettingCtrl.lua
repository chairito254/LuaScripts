-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudDistanceSetting\\HudDistanceSettingCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local HudDistanceConst = require("Const.HudDistanceConst")
local HudDistanceUtils = require("Utils.HudDistanceUtils")
local MessageName = require("Const.MessageName")
local HudDistanceSettingCtrl = Class.LightClass("HudDistanceSettingCtrl", UICtrl)

HudDistanceSettingCtrl.messages = {
	[MessageName.SCREEN_RESOLUTION_UPDATE] = {
		"refreshPreview",
		true
	}
}

function HudDistanceSettingCtrl:checkOpenExtra()
	return pg.global.ui:runPlatformByMobile()
end

function HudDistanceSettingCtrl:addListener()
	function self.view.btnConfirmUButton.luaClick()
		self:confirm()
	end

	function self.view.btnCancelUButton.luaClick()
		self:dismiss()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		self:renderSlider(button, data)
	end
end

function HudDistanceSettingCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.values = {}

	for _, group in ipairs(HudDistanceConst.GROUPS) do
		self.values[group.key] = HudDistanceUtils.getOffset(group)
	end

	self.view.listUList:SetList(HudDistanceConst.GROUPS)
	self:refreshPreview()
end

function HudDistanceSettingCtrl:onVisibleChange(visible)
	if not visible and self:checkUIOpen() then
		self:dismiss()
	end
end

function HudDistanceSettingCtrl:renderSlider(button, group)
	local reference = button:GetComponent("ObjectReference")
	local slider = reference:GetRefValue("sliderUSlider")
	local resetButton = reference:GetRefValue("btnRefreshUButton")

	reference:GetRefValue("nameUText").text = pg.getGameString(group.textKey)
	slider.luaValueChanged = nil
	slider.minValue = HudDistanceConst.MIN_OFFSET
	slider.maxValue = HudDistanceConst.MAX_OFFSET
	slider.stepSize = 1
	slider.value = self.values[group.key]

	self:refreshResetButton(resetButton, slider.value)

	function slider.luaValueChanged(value)
		local offset = HudDistanceUtils.clampOffset(value)

		self.values[group.key] = offset

		HudDistanceUtils.applyOffset(self.view.previewBindings[group.key], offset)
		self:refreshResetButton(resetButton, offset)
	end

	function resetButton.luaClick()
		slider.value = 0
	end
end

function HudDistanceSettingCtrl:refreshResetButton(button, value)
	button.interactable = value ~= 0

	button:SetButtonGray(value == 0)
end

function HudDistanceSettingCtrl:refreshPreview()
	for _, group in ipairs(HudDistanceConst.GROUPS) do
		HudDistanceUtils.applyOffset(self.view.previewBindings[group.key], self.values[group.key])
	end
end

function HudDistanceSettingCtrl:confirm()
	HudDistanceUtils.saveOffsets(self.values)
	self:dismiss()
end

return HudDistanceSettingCtrl
