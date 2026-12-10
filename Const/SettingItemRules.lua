-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\SettingItemRules.lua

local SettingFuncType = require("Const.ClientConst").SettingFuncType

return {
	flightGyroMode = {
		getValue = function()
			return pg.game.setting and pg.game.setting:getPS5FlightGyroMode()
		end
	},
	flightGyroSensitivity = {
		parentFuncType = "flightGyroMode",
		visibleWhen = function(mode)
			return mode == 1 or mode == 2
		end
	},
	[SettingFuncType.NeuralRendering] = {
		tab = "video",
		getValue = function()
			return pg.game.setting:getNeuralRendering()
		end,
		hasChanges = function()
			return pg.game.setting:hasNeuralRenderingSettingChanges()
		end
	},
	[SettingFuncType.NeuralRenderingToneStrength] = {
		visibleWhen = true,
		valueSuffix = "%",
		parentFuncType = SettingFuncType.NeuralRendering
	},
	[SettingFuncType.NeuralRenderingStructureStrength] = {
		visibleWhen = true,
		valueSuffix = "%",
		parentFuncType = SettingFuncType.NeuralRendering
	},
	[SettingFuncType.NeuralRenderingCharacterStrength] = {
		visibleWhen = true,
		valueSuffix = "%",
		parentFuncType = SettingFuncType.NeuralRendering
	}
}
