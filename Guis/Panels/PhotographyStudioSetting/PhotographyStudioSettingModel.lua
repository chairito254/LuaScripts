-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioSetting\\PhotographyStudioSettingModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local PhotographyStudioSettingService = require("Guis.Panels.PhotographyStudioSetting.PhotographyStudioSettingService")
local PhotographyStudioSettingModel = Class.LightClass("PhotographyStudioSettingModel", UIModel)

function PhotographyStudioSettingModel:getSettings()
	return {
		{
			name = pg.getGameString("PHOTOGRAPHY_STUDIO_APPLY_APPEARANCE"),
			switchStatus = PhotographyStudioSettingService.getApplyAppearance(),
			func = function(value)
				PhotographyStudioSettingService.setApplyAppearance(value)
			end
		},
		{
			name = pg.getGameString("PHOTOGRAPHY_STUDIO_APPLY_MAKEUP"),
			switchStatus = PhotographyStudioSettingService.getApplyMakeup(),
			func = function(value)
				PhotographyStudioSettingService.setApplyMakeup(value)
			end
		},
		{
			name = pg.getGameString("PHOTOGRAPHY_STUDIO_APPLY_FACE"),
			switchStatus = PhotographyStudioSettingService.getApplyFace(),
			func = function(value)
				PhotographyStudioSettingService.setApplyFace(value)
			end
		}
	}
end

return PhotographyStudioSettingModel
