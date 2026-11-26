-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Standby\\StandbyCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local StandbyCtrl = Class.LightClass("StandbyCtrl", UICtrl)
local WEEKDAY_TEXT_KEYS = {
	"STANDBY_WEEKDAY_SUN",
	"STANDBY_WEEKDAY_MON",
	"STANDBY_WEEKDAY_TUE",
	"STANDBY_WEEKDAY_WED",
	"STANDBY_WEEKDAY_THU",
	"STANDBY_WEEKDAY_FRI",
	"STANDBY_WEEKDAY_SAT"
}
local TIME_SPRITE_NAMES = {
	["8"] = "UI_Icon_StandbyNum_08",
	["1"] = "UI_Icon_StandbyNum_01",
	["9"] = "UI_Icon_StandbyNum_09",
	["0"] = "UI_Icon_StandbyNum_00",
	[":"] = "UI_Icon_StandbyNum_Dot",
	["7"] = "UI_Icon_StandbyNum_07",
	["6"] = "UI_Icon_StandbyNum_06",
	["5"] = "UI_Icon_StandbyNum_05",
	["4"] = "UI_Icon_StandbyNum_04",
	["3"] = "UI_Icon_StandbyNum_03",
	["2"] = "UI_Icon_StandbyNum_02"
}

function StandbyCtrl:addListener()
	function self.view.backGroundCloseUButton.luaClick()
		self:close()
	end
end

function StandbyCtrl:prepareWorldBeforeCloseAnim()
	local ui = pg.global.ui

	if ui and ui.fullscreenUID == UIConst.UI_ID_STANDBY then
		ui:enableMainCamera(true)
	end

	local powerSave = pg.game and pg.game.powerSave

	if powerSave and powerSave.restoreScreenBrightness then
		powerSave:restoreScreenBrightness()
	end
end

function StandbyCtrl:close()
	self:prepareWorldBeforeCloseAnim()
	UICtrl.close(self)
end

function StandbyCtrl:getTimeSpriteText(ts)
	local hm = os.date("%H:%M", ts)
	local text = ""

	for i = 1, #hm do
		local spriteName = TIME_SPRITE_NAMES[hm:sub(i, i)]

		if spriteName then
			text = text .. string.format("<sprite name=\"%s\">", spriteName)
		end
	end

	return text
end

function StandbyCtrl:getWeekdayText(ts)
	local key = WEEKDAY_TEXT_KEYS[os.date("*t", ts).wday]
	local text = key and pg.getGameString(key)

	if not text or text == "" or text == key then
		return ""
	end

	return text
end

function StandbyCtrl:refreshDisplay()
	local now = os.time()

	ClientTextUtils.setText(self.view.txtTimeUSDFText, self:getTimeSpriteText(now))

	local dateText = pg.getLocalizationTimeYMD(now, true)
	local weekdayText = self:getWeekdayText(now)

	if weekdayText ~= "" then
		dateText = dateText .. "·" .. weekdayText
	end

	ClientTextUtils.setText(self.view.txtDateUSDFText, dateText)

	local batteryLevel = CS.UnityEngine.SystemInfo.batteryLevel
	local batteryValue = batteryLevel < 0 and 1 or batteryLevel

	self:applyContainerContent(self.view.batteryProgressUContainer, function(content)
		content.value = batteryValue
	end)

	local reachability = CS.UnityEngine.Application.internetReachability
	local NetworkReachability = CS.UnityEngine.NetworkReachability
	local isCarrier = reachability == NetworkReachability.ReachableViaCarrierDataNetwork
	local isLan = reachability == NetworkReachability.ReachableViaLocalAreaNetwork
	local showDataSignal = pg.global.platform and pg.global.platform:isPC() or isCarrier
	local signalPage = self:getNetworkSignalPage(isCarrier or isLan)

	self:applySignalContainer(self.view.btnWifiUContainer, not showDataSignal, signalPage, false)
	self:applySignalContainer(self.view.btnTrafficUContainer, showDataSignal, signalPage, true)
end

function StandbyCtrl:getNetworkSignalPage(reachable)
	local rtt = pg.me and pg.me._rtt

	if not reachable or type(rtt) ~= "number" then
		return 0
	end

	if rtt < 60 then
		return 3
	end

	if rtt <= 120 then
		return 2
	end

	if rtt <= 240 then
		return 1
	end

	return 0
end

function StandbyCtrl:applyContainerContent(container, apply)
	if not container or not apply then
		return
	end

	if container.content then
		apply(container.content)

		return
	end

	if self.containerLoading and self.containerLoading[container] then
		return
	end

	self.containerLoading = self.containerLoading or {}
	self.containerLoading[container] = true

	container:LoadDefaultUrlManually(function(content)
		self.containerLoading[container] = nil

		if content then
			apply(content)
		end
	end)
end

function StandbyCtrl:applySignalContainer(container, show, page, hideTrafficText)
	if not container then
		return
	end

	container.gameObject:SetActiveEx(show)

	if not show then
		return
	end

	self:applyContainerContent(container, function(content)
		content:TryChangePage("SignalIntensity", page)

		if hideTrafficText then
			local textNode = content:GetChild("TxtTraffic")

			if textNode then
				textNode.gameObject:SetActiveEx(false)
			end
		end
	end)
end

function StandbyCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:refreshDisplay()

	self.refreshTimerId = self:startTimer(function()
		self:refreshDisplay()
	end, 1, true)
end

function StandbyCtrl:onHide()
	self:killTimer(self.refreshTimerId)

	self.refreshTimerId = nil

	UICtrl.onHide(self)
end

function StandbyCtrl:onDestroy()
	self:killTimer(self.refreshTimerId)

	self.refreshTimerId = nil

	UICtrl.onDestroy(self)
end

return StandbyCtrl
