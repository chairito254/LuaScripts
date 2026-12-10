-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceOutfitSetting\\AppearanceOutfitSettingModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local AppearanceOutfitPresetService = require("Guis.Panels.AppearanceOutfit.AppearanceOutfitPresetService")
local AppearanceOutfitSettingModel = Class.LightClass("AppearanceOutfitSettingModel", UIModel)

function AppearanceOutfitSettingModel:getSettings()
	local t = {}

	t[1] = {
		changedCallback = "applyMakeupChanged",
		name = pg.getGameString("APPLY_MAKEUP"),
		switchStatus = AppearanceOutfitPresetService.getApplyMakeupState(),
		func = function(switchStatus)
			AppearanceOutfitPresetService.setApplyMakeupState(switchStatus)
		end
	}
	t[2] = {
		changedCallback = "applyFaceChanged",
		name = pg.getGameString("APPLY_FACE"),
		switchStatus = AppearanceOutfitPresetService.getApplyFaceState(),
		func = function(switchStatus)
			AppearanceOutfitPresetService.setApplyFaceState(switchStatus)
		end
	}

	return t
end

return AppearanceOutfitSettingModel
