-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioSetting\\PhotographyStudioSettingService.lua

local ClientConst = require("Const.ClientConst")
local PhotographyStudioSettingService = {}
local PREF_KEYS = {
	appearance = "PhotographyStudioApplyAppearance",
	face = "PhotographyStudioApplyFace",
	makeup = "PhotographyStudioApplyMakeup"
}

local function getBool(key)
	return pg.global.prefsCacheUtils:getBool(key, false, ClientConst.CACHE_TYPE_FLAG.USER) == true
end

local function setBool(key, value)
	pg.global.prefsCacheUtils:setBoolImmediately(key, value == true, ClientConst.CACHE_TYPE_FLAG.USER)
	pg.global.prefsCacheUtils:save()
	pg.me:syncOwnedStudioProfileDisplay()
end

function PhotographyStudioSettingService.getApplyAppearance()
	return getBool(PREF_KEYS.appearance)
end

function PhotographyStudioSettingService.getApplyMakeup()
	return getBool(PREF_KEYS.makeup)
end

function PhotographyStudioSettingService.getApplyFace()
	return getBool(PREF_KEYS.face)
end

function PhotographyStudioSettingService.getProfileDisplay()
	return {
		applyAppearance = PhotographyStudioSettingService.getApplyAppearance(),
		applyMakeup = PhotographyStudioSettingService.getApplyMakeup(),
		applyFace = PhotographyStudioSettingService.getApplyFace()
	}
end

function PhotographyStudioSettingService.setApplyAppearance(value)
	setBool(PREF_KEYS.appearance, value)
end

function PhotographyStudioSettingService.setApplyMakeup(value)
	setBool(PREF_KEYS.makeup, value)
end

function PhotographyStudioSettingService.setApplyFace(value)
	setBool(PREF_KEYS.face, value)
end

return PhotographyStudioSettingService
