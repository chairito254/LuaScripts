-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\ConsoleConst.lua

local Const = require("Common.Const.Const")
local ConsoleConst = {}

ConsoleConst.Preset = {
	QualityMode = 1,
	PerformanceMode = 0
}
ConsoleConst.DeviceKey = {
	PS5Base = "PS5Base",
	XSX = "XSX",
	XSS = "XSS",
	PS5Pro = "PS5Pro"
}

local DeviceKey = ConsoleConst.DeviceKey
local Preset = ConsoleConst.Preset

ConsoleConst.DeviceName = {
	[DeviceKey.XSS] = "XboxSeriesS",
	[DeviceKey.XSX] = "XboxSeriesX",
	[DeviceKey.PS5Base] = "PS5Base",
	[DeviceKey.PS5Pro] = "PS5Pro"
}
ConsoleConst.PresetConfig = {
	[Preset.PerformanceMode] = {
		resolutionField = "performance_mode_resolution",
		videoSettingIndex = 1,
		targetFramerate = 60
	},
	[Preset.QualityMode] = {
		resolutionField = "quality_mode_resolution",
		videoSettingIndex = 2,
		targetFramerate = 30
	}
}
ConsoleConst.VideoQuality = {
	[DeviceKey.XSS] = {
		[Preset.PerformanceMode] = Const.VIDEO_QUALITY.MID,
		[Preset.QualityMode] = Const.VIDEO_QUALITY.MID
	},
	[DeviceKey.XSX] = {
		[Preset.PerformanceMode] = Const.VIDEO_QUALITY.HIGH,
		[Preset.QualityMode] = Const.VIDEO_QUALITY.TOP
	},
	[DeviceKey.PS5Base] = {
		[Preset.PerformanceMode] = Const.VIDEO_QUALITY.HIGH,
		[Preset.QualityMode] = Const.VIDEO_QUALITY.TOP
	},
	[DeviceKey.PS5Pro] = {
		[Preset.PerformanceMode] = Const.VIDEO_QUALITY.HIGH,
		[Preset.QualityMode] = Const.VIDEO_QUALITY.TOP
	}
}

return ConsoleConst
