-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Setting\\SettingSystem.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local bit = require("bit")
local Class = require("Core.Framework.Class")
local SystemBase = require("GameApp.Core.SystemBase")
local logger = LoggerManager.getLogger("SettingSystem")
local AudioConst = require("Const.AudioConst")
local ClientConst = require("Const.ClientConst")
local ClientSettingUtils = require("Utils.ClientSettingUtils")
local SettingFuncListData = require("Data.setting_func_list_data")
local SystemLanguageMapData = require("Data.system_language_map_data")
local Utils = require("Common.Utils.Utils")
local MessageName = require("Const.MessageName")
local SettingConst = require("Const.SettingConst")
local ConsoleConst = require("Const.ConsoleConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Const = require("Common.Const.Const")
local EntityManager = require("Core.Common.EntityManager")
local UIConst = require("Const.UIConst")
local VideoSettingData = require("Data.video_setting_data")
local VideoSettingMap = require("Data.video_setting_map")
local DeviceVideoOverride = require("GameApp.Setting.DeviceVideoOverride")
local ConsoleVideoResolutionData = require("Data.console_video_resolution_data")
local json = require("json")
local HttpClientProxy = require("Core.Net.Http.HttpClientProxy")
local HttpRequest = require("Core.Net.Http.HttpRequest")
local GlobalData = require("Core.Client.GlobalData")
local SysConfigData = require("Data.sys_config_data")
local GM_SPECIAL_VIDEO_SETTING_TYPES = {
	transparentInOnePass = "bool",
	postTaa5TapSharpen = "bool",
	transparentInIndependentPass = "bool"
}
local SettingSystem = Class.LightClass("SettingSystem", SystemBase)
local CLOUD_GAME_VIDEO_QUALITY = Const.VIDEO_QUALITY.HIGH
local CLOUD_GAME_TARGET_FRAMERATE = 60
local ENTITY_MIN_LOD_TYPES = {
	"Player",
	"Puppet",
	"EnvObject",
	"Pet",
	"SimpleMoveNpc",
	"StaticNpc"
}
local PERFORMANCE_QUERY_HOST_CN = "worldx-office-api.yimo.com"
local PERFORMANCE_QUERY_HOST = "worldx-office-api.aniimo.com"
local PERFORMANCE_QUERY_STAGE_HOST_CN = "worldx-office-api-stage.yimo.com"
local PERFORMANCE_QUERY_STAGE_HOST = "worldx-office-api-stage.aniimo.com"
local PERFORMANCE_QUERY_PATH = "/api/performance/external/score"
local PERFORMANCE_QUERY_TIMEOUT_MS = 10000
local PERFORMANCE_QUERY_HEADERS = {
	["Content-Type"] = "application/json",
	Accept = "*/*",
	Authorization = "Bearer 4d66ede0e5dd0ba50e0ff4a1980fc31dr3kr0ZtpCZp"
}
local LARGE_SCREEN_MODE_KEY = "largeScreenMode"
local LARGE_SCREEN_MODE_MIN_SHORT_SIDE = 1600

local function getScreenShortSide(systemOnly)
	local width = 0
	local height = 0
	local success = pcall(function()
		local display = CS.UnityEngine.Display.main

		width = tonumber(display.systemWidth) or 0
		height = tonumber(display.systemHeight) or 0
	end)

	if not success or width <= 0 or height <= 0 then
		if systemOnly then
			return 0
		end

		width = tonumber(CS.UnityEngine.Screen.width) or 0
		height = tonumber(CS.UnityEngine.Screen.height) or 0
	end

	if width <= 0 or height <= 0 then
		return 0
	end

	return math.min(width, height)
end

local CLOUD_GAME_ANTIALIASING = "DeepLearningSuperSampling"
local CLOUD_GAME_DLSS_MODE_BALANCED = 2
local CLOUD_GAME_SHADOW_QUALITY_MEDIUM = 2
local CLOUD_GAME_GLOBAL_ILLUMINATION_LOW = 2
local CLOUD_GAME_REFLECTION_QUALITY_MEDIUM = 1
local CLOUD_GAME_AMBIENT_OCCLUSION_QUALITY_MEDIUM = 1
local PERFORMANCE_QUERY_HOST_CN = "worldx-office-api.yimo.com"
local PERFORMANCE_QUERY_HOST = "worldx-office-api.aniimo.com"
local PERFORMANCE_QUERY_PATH = "/api/performance/external/score"
local PERFORMANCE_QUERY_TIMEOUT_MS = 10000
local PERFORMANCE_QUERY_HEADERS = {
	["Content-Type"] = "application/json",
	Accept = "*/*",
	Authorization = "Bearer 4d66ede0e5dd0ba50e0ff4a1980fc31dr3kr0ZtpCZp"
}

function SettingSystem:onInit()
	self.curPlatform = CS.FunPlus.WorldX.Setting.VideoSetting.GetCurrentPlatform()

	if self.curPlatform == "Editor" then
		if UNITY_OPENHARMONY then
			self.curPlatform = "OpenHarmony"
		elseif UNITY_EDITOR_OSX then
			self.curPlatform = "IOS"
		elseif UNITY_GAMECORE or UNITY_XBOXPC then
			self.curPlatform = "XBOX"
		elseif UNITY_PS4 or UNITY_PS5 then
			self.curPlatform = "PS5"
		elseif ClientConfigPublishPlatform == "steam" then
			self.curPlatform = "Steam"
		else
			self.curPlatform = "Windows"
		end
	end

	logger:info("curPlatform" .. self.curPlatform)

	self.curPlatformId = ClientConst.Platforms[self.curPlatform]
	self.cacheSettings = {}
	self.curVideoQuality = self:getVideoQuality()

	self:resetSetting()

	self.useTopLogoCache = true
	self.vitalityEnabled = false
	self.enableHitCameraShake = true
	self.showSettingPackDownload = false

	self:queryLuaTickFrameInterval()
	self:registerSystemResolutionUpdateEvent()
end

function SettingSystem:registerSystemResolutionUpdateEvent()
	if not self:isMobileRenderPlatform() or self.systemResolutionUpdateHandle then
		return
	end

	function self.systemResolutionUpdateHandle()
		self:onSystemResolutionChanged()
	end

	pg.global.gameMgr:RegisterSystemResolutionUpdateEvent(self.systemResolutionUpdateHandle)
end

function SettingSystem:onDestroy()
	if self.systemResolutionUpdateHandle then
		pg.global.gameMgr:UnRegisterSystemResolutionUpdateEvent(self.systemResolutionUpdateHandle)

		self.systemResolutionUpdateHandle = nil
	end
end

function SettingSystem:setLuaTickFrameInterval(videoQuality)
	local GmToolUtils = CS.FunPlus.WorldX.Utils.GmToolUtils

	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	local frameInterval = 1

	if self:isMobileRenderPlatform() and videoQuality <= Const.VIDEO_QUALITY.HIGH then
		frameInterval = 2
	end

	GmToolUtils.SetLuaTickFrameInterval(frameInterval)

	self.luaTickFrameInterval = GmToolUtils.GetLuaTickFrameInterval()
end

function SettingSystem:queryLuaTickFrameInterval()
	local GmToolUtils = CS.FunPlus.WorldX.Utils.GmToolUtils

	self.luaTickFrameInterval = GmToolUtils.GetLuaTickFrameInterval()
end

function SettingSystem:getLuaTickFrameInterval()
	return self.luaTickFrameInterval
end

function SettingSystem:resetSetting()
	self.aiHelperStrength = nil
	self.largeScreenModeUserModified = nil
	self.largeScreenModeValue = nil
	self.largeScreenModeAutoValue = nil
	self.largeScreenModeAvailable = nil

	self:initAudioVolume()
	self:initVideoSetting()
	self:initPlayableLog()
	self:initLanguage()
	self:initKeyboardType()
	self:initAntialiasingSetting()
	self:initVSync()
	self:initTargetFramerate()
	self:initFrameGeneration()
	self:initNeuralRendering()
	self:applyCloudGamePerformanceSettings()
	ClientSettingUtils.applyWorldCameraColorGrading()

	self.showDebugId = self:getBool(ClientConst.PrefKey.ShowDebugId, false)
	self.hideGuide = self:getBool(ClientConst.PrefKey.HideGuide, false)
	self.showDebugText = self:getBool(ClientConst.PrefKey.ShowDebugInfo, false)

	CS.FunPlus.WorldX.Utils.GmToolUtils.SetEntityDebugGUI(self.showDebugText)

	self.showDebugTextSimple = self:getBool(ClientConst.PrefKey.ShowDebugInfoSimple, false)
	self.enableGamepadDebugCapture = self:getBool(ClientConst.PrefKey.GamepadDebugCapture, false)

	self:initGamepadNavDebug()
	self:applyGamepadRumbleMode()

	self.hideTownPet = self:getBool(ClientConst.PrefKey.HideTownPet, false)
	self.hideSkillType = self:getBool(ClientConst.PrefKey.HideSkillType, false)
	self.hideAllHudArrowType = self:getBool(ClientConst.PrefKey.HideAllHudArrowType, false)
	self.bloodTypeCache = nil
end

function SettingSystem:applyCloudGamePerformanceSettings()
	if ClientConfigCloudEnable ~= "true" then
		return
	end

	self:setVideoQuality(CLOUD_GAME_VIDEO_QUALITY, false)
end

function SettingSystem:applyCloudGameFramePacingSettings()
	if ClientConfigCloudEnable ~= "true" then
		return
	end

	local framePacingUserModified = self:isCloudGameFramePacingUserModified()
	local vSyncCount = framePacingUserModified and self:getInt(ClientConst.PrefKey.VSync, 0) or 0
	local targetFramerate = framePacingUserModified and self:getInt(ClientConst.PrefKey.TargetFramerate, CLOUD_GAME_TARGET_FRAMERATE) or CLOUD_GAME_TARGET_FRAMERATE

	self:setVSync(vSyncCount, true)
	self:setTargetFramerate(targetFramerate, true)
end

function SettingSystem:applyCloudGameQualityOverrides()
	if ClientConfigCloudEnable ~= "true" then
		return
	end

	self:setVSync(0, true)
	self:setTargetFramerate(CLOUD_GAME_TARGET_FRAMERATE, true)
end

function SettingSystem:isCloudGameFramePacingUserModified()
	return ClientConfigCloudEnable == "true" and self:getBool(ClientConst.PrefKey.CloudGameFramePacingUserModified, false)
end

function SettingSystem:markCloudGamePerformanceSettingUserModified(funcType)
	if ClientConfigCloudEnable ~= "true" then
		return
	end

	if funcType == ClientConst.SettingFuncType.VSync or funcType == ClientConst.SettingFuncType.TargetFramerate then
		self.gmVSyncCount = nil

		self:setBool(ClientConst.PrefKey.CloudGameFramePacingUserModified, true)
	end
end

function SettingSystem:resetCloudGamePerformanceSettingUserModified()
	self.pendingPlayerVideoQualityRelation = nil

	if ClientConfigCloudEnable ~= "true" then
		return
	end

	self.gmVSyncCount = nil

	self:setBool(ClientConst.PrefKey.CloudGameFramePacingUserModified, false)
	self:applyCloudGamePerformanceSettings()
end

function SettingSystem:applyPlayerVideoQualityRelation(videoQuality)
	if not self:isEntityCountSettingReady() then
		self.pendingPlayerVideoQualityRelation = videoQuality

		return
	end

	ClientSettingUtils.applyRelationValue(ClientConst.SettingFuncType.VideoQuality, videoQuality, false)

	self.pendingPlayerVideoQualityRelation = nil
end

function SettingSystem:resetVideoQualitySettingChanges(videoQuality)
	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. videoQuality
	local saveInfo = pg.global.prefsCacheUtils:getString(saveKey, "")

	if saveInfo == "" then
		return
	end

	self:clearChangeKey(videoQuality)

	local saveKeyList = string.split(saveInfo, ",")

	for _, finalKey in ipairs(saveKeyList) do
		local originKey = self:getSettingOriginKey(finalKey, true)
		local id = VideoSettingMap[originKey]
		local config = VideoSettingData[id]

		if config ~= nil then
			local defaultValue = self:getVideoSettingDefaultValue(originKey)

			self:setCommonVideoSettingValueInner(originKey, defaultValue, config.valueType, false, false, videoQuality)
		else
			for _, type in pairs(SettingConst.EntityCountLimitType) do
				if originKey == ClientConst.PrefKey[type] then
					pg.game.entityCount:setCountLimit(type, self:getEntityCount(type, videoQuality))

					break
				end
			end
		end
	end
end

function SettingSystem:applyPendingPlayerVideoQualityRelation()
	if self.pendingPlayerVideoQualityRelation == nil or not self:isEntityCountSettingReady() then
		return
	end

	self:applyPlayerVideoQualityRelation(self.pendingPlayerVideoQualityRelation)
end

function SettingSystem:onSceneLoaded(sceneId, sceneName)
	local animationQuality = self.pendingAnimationQuality or self:getAnimationQuality()

	if ClientSettingUtils.apply_animationQuality(animationQuality) then
		self.pendingAnimationQuality = nil
	end

	self:applySceneVideoSettingConfigs(self.curVideoQuality or self:getVideoQuality(), false, sceneId, true)
end

function SettingSystem:onSceneUnloaded(sceneId, sceneName)
	self:applySceneVideoSettingConfigs(self.curVideoQuality or self:getVideoQuality(), false, nil, true)
end

function SettingSystem:initAfterLogin()
	if self:checkNeedGetVideoLevelFromServer() then
		-- block empty
	end

	self:initEntityCountSetting()
	self:applyPendingPlayerVideoQualityRelation()

	local _h = SettingSystem._platformHooks

	if _h and _h.trySyncCrossPlatformToServer then
		_h.trySyncCrossPlatformToServer(self)
	end

	if self:isMobileRenderPlatform() then
		self:applyMobileFramerate()
	end

	self:applyCloudGamePerformanceSettings()
end

function SettingSystem:getDefaultSettingValue(funcType, funcParam)
	return ClientSettingUtils.getDefaultSettingValue(funcType, funcParam)
end

function SettingSystem:getSettingRelationValue(func, param, key)
	return ClientSettingUtils.getSettingRelationValue(func, param, key)
end

function SettingSystem:setUIDKey(uid)
	local newUID = uid .. "_"

	if newUID == self.uidKey then
		return
	end

	self.uidKey = newUID

	self:requestPS5FlightGyroCalibration()

	self.pendingPlayerVideoQualityRelation = nil
	self.entityCountSettingUIDKey = nil

	pg.global.prefsCacheUtils:setString(ClientConst.PrefKey.SettingKey, self:getUIDKey())
	self:resetSetting()
end

function SettingSystem:syncConsolePlatformUserKey(platformUserId)
	if not pg.global.platform:isConsoleFamily() then
		return false
	end

	if string.isNilOrEmpty(platformUserId) then
		return false
	end

	self:setUIDKey(tostring(platformUserId))

	return true
end

function SettingSystem:getUIDKey()
	if not self.uidKey then
		local lastUIDKey = pg.global.prefsCacheUtils:getString(ClientConst.PrefKey.SettingKey, "CBT2_")

		self.uidKey = lastUIDKey
	end

	return self.uidKey
end

function SettingSystem:getSettingFinalKey(key, videoQuality)
	local finalKey = self:getUIDKey() .. key

	if videoQuality then
		finalKey = finalKey .. videoQuality
	end

	return finalKey
end

function SettingSystem:getSettingOriginKey(finalKey, hasVideoQuality)
	local uidKey = self:getUIDKey()
	local originKey = string.sub(finalKey, #uidKey + 1)

	if hasVideoQuality then
		originKey = string.sub(originKey, 1, -2)
	end

	return originKey
end

function SettingSystem:hasVideoQualityValueChange(key, funcParam)
	if not key then
		return false
	end

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. self.curVideoQuality
	local saveInfo = pg.global.prefsCacheUtils:getString(saveKey, "")

	if key == "playerCountLimit" then
		return string.find(saveInfo, ClientConst.PrefKey.ClientPlayer) ~= nil
	end

	if key == "envObjCountLimit" then
		return string.find(saveInfo, ClientConst.PrefKey.ClientEnvObject) ~= nil
	end

	if key == "puppetCountLimit" then
		return string.find(saveInfo, ClientConst.PrefKey.ClientPuppet) ~= nil
	end

	if key == "npcCountLimit" then
		return string.find(saveInfo, ClientConst.PrefKey.NPC) ~= nil
	end

	if key == "petCountLimit" then
		return string.find(saveInfo, ClientConst.PrefKey.ClientPet) ~= nil
	end

	if string.find(saveInfo, key) ~= nil then
		return true
	end

	if funcParam and funcParam[1] and string.find(saveInfo, funcParam[1]) ~= nil then
		return true
	end

	return false
end

function SettingSystem:hasVideoQualityChangeKey(videoQuality)
	if not videoQuality then
		return false
	end

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. videoQuality

	return pg.global.prefsCacheUtils:getString(saveKey, "") ~= ""
end

function SettingSystem:saveChangeKey(finalKey, videoQuality)
	if not finalKey or not videoQuality then
		return
	end

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. videoQuality
	local oldSaveInfo = pg.global.prefsCacheUtils:getString(saveKey, "")

	if oldSaveInfo == "" then
		pg.global.prefsCacheUtils:setString(saveKey, finalKey)
	elseif not string.find(oldSaveInfo, finalKey) then
		pg.global.prefsCacheUtils:setString(saveKey, oldSaveInfo .. "," .. finalKey)
	end
end

function SettingSystem:removeChangeKey(finalKey, videoQuality)
	if not finalKey or not videoQuality then
		return
	end

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. videoQuality
	local saveInfo = pg.global.prefsCacheUtils:getString(saveKey, "")

	if saveInfo == "" then
		return
	end

	local saveKeyList = {}

	for _, key in ipairs(string.split(saveInfo, ",")) do
		if key ~= finalKey then
			saveKeyList[#saveKeyList + 1] = key
		end
	end

	if #saveKeyList > 0 then
		pg.global.prefsCacheUtils:setString(saveKey, table.concat(saveKeyList, ","))
	else
		pg.global.prefsCacheUtils:deleteKey(saveKey)
	end
end

function SettingSystem:clearVideoQualitySettingValue(settingKey, videoQuality)
	if not settingKey or not videoQuality then
		return
	end

	local finalKey = self:getSettingFinalKey(settingKey, videoQuality)

	pg.global.prefsCacheUtils:deleteKey(finalKey)
	self:removeChangeKey(finalKey, videoQuality)
end

function SettingSystem:clearChangeKey(videoQuality)
	if not videoQuality then
		return
	end

	local saveKey = self:getUIDKey() .. ClientConst.PrefKey.VideoQualityChangeKeys .. videoQuality
	local saveInfo = pg.global.prefsCacheUtils:getString(saveKey, "")

	if saveInfo == "" then
		return
	end

	local saveKeyList = string.split(saveInfo, ",")

	for _, key in ipairs(saveKeyList) do
		pg.global.prefsCacheUtils:deleteKey(key)
	end

	pg.global.prefsCacheUtils:deleteKey(saveKey)
end

function SettingSystem:getString(key, defaultValue, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	return pg.global.prefsCacheUtils:getString(finalKey, defaultValue)
end

function SettingSystem:setString(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setString(finalKey, value)
end

function SettingSystem:setStringImmediately(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setStringImmediately(finalKey, value)
end

function SettingSystem:getFloat(key, defaultValue, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	return pg.global.prefsCacheUtils:getFloat(finalKey, defaultValue)
end

function SettingSystem:setFloat(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setFloat(finalKey, value)
end

function SettingSystem:getBool(key, defaultValue, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	return pg.global.prefsCacheUtils:getBool(finalKey, defaultValue)
end

function SettingSystem:setBool(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setBool(finalKey, value)
end

function SettingSystem:setBoolImmediately(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setBoolImmediately(finalKey, value)
end

function SettingSystem:getInt(key, defaultValue, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	return pg.global.prefsCacheUtils:getInt(finalKey, defaultValue)
end

function SettingSystem:setInt(key, value, videoQuality)
	local finalKey = self:getSettingFinalKey(key, videoQuality)

	self:saveChangeKey(finalKey, videoQuality)

	return pg.global.prefsCacheUtils:setInt(finalKey, value)
end

function SettingSystem:initLanguage()
	local language
	local languageType = self:getString(ClientConst.PrefKey.Language)

	if ClientConfigAppCountry == "cn" then
		languageType = ClientConst.LANGUAGE_TYPE_MAP.zh_CN
		language = ClientConst.LANGUAGE_TYPE_DESC_MAP[languageType]

		pg.global.prefsCacheUtils:setBoolImmediately(ClientConst.PrefKey.LanguageSelectionConfirmed, true)
	elseif not string.isNilOrEmpty(languageType) then
		languageType = tonumber(languageType)
		language = ClientConst.LANGUAGE_TYPE_DESC_MAP[languageType]
	else
		local systemLanguage = CS.UnityEngine.Application.systemLanguage
		local systemLanguageConfig = SystemLanguageMapData[systemLanguage:ToString()]

		if systemLanguageConfig then
			languageType = systemLanguageConfig.gameLanguage
			language = ClientConst.LANGUAGE_TYPE_DESC_MAP[languageType]
		end

		if language == nil then
			languageType = ClientConst.LANGUAGE_TYPE_MAP.en
			language = ClientConst.LANGUAGE_TYPE_DESC_MAP[languageType]

			if ClientConfigDefaultLang ~= "" then
				for i, v in pairs(ClientConst.LANGUAGE_TYPE_DESC_MAP) do
					if v == ClientConfigDefaultLang then
						languageType = i
						language = v
					end
				end
			end
		end
	end

	self:setLanguage(language)
	pg.game.audio:initAudioLanguage()
	pg.game.audio:initLoseFocusAudio()
end

function SettingSystem:setLanguage(language)
	local languageType = ClientConst.LANGUAGE_TYPE_MAP[language]

	self.language = language
	pg.languageType = languageType
	GlobalData.Language = language
	pg.global.localizationMgr.SelectedLanguage = languageType

	self:setStringImmediately(ClientConst.PrefKey.Language, languageType)
	pg.global.uiMgr:SetDialogueTextStepLen(languageType == ClientConst.LANGUAGE_TYPE_MAP.en and 2 or 1)
	pg.global.sdkManager:setLanguage(languageType)

	if pg.me then
		pg.me:serverMsg("RPC_CS_SetLanguage", language)
	end
end

function SettingSystem:initKeyboardType()
	if UNITY_ANDROID or UNITY_IOS or not pg.global.platform:isPC() then
		return
	end

	ClientSettingUtils.initKeyboardMapping()
	self:setKeyboardType(self:getKeyboardType())
end

function SettingSystem:getKeyboardType()
	return self:getInt(ClientConst.PrefKey.KeyboardType, SettingConst.KeyboardType.Standard)
end

function SettingSystem:setKeyboardType(value)
	CS.FunPlus.WorldX.GameApp.Input.KeyboardLayoutAdapter.SetKeyboardType(value)
	self:setInt(ClientConst.PrefKey.KeyboardType, value)
end

function SettingSystem:getLanguage()
	return self.language or ClientConst.LANGUAGE_TYPE_DESC_MAP[0]
end

function SettingSystem:getLanguageType()
	return pg.languageType or 0
end

function SettingSystem:initAudioVolume()
	for _, volumeKey in pairs(AudioConst.VolumeType) do
		local volume = self:getVolume(volumeKey)

		pg.game.audio:setVolume(volumeKey, volume)
	end

	self:_refreshVideoVolume()
end

function SettingSystem:getVolume(volumeKey)
	local nilValue = -10
	local volume = self:getFloat(volumeKey, nilValue)

	if volume == nilValue then
		local defaultValue = self:getDefaultSettingValue(AudioConst.VolumeType2SetFunc[volumeKey])

		volume = tonumber(defaultValue)

		self:setFloat(volumeKey, volume)
	end

	return volume
end

function SettingSystem:setVolume(volumeKey, volume)
	self:setFloat(volumeKey, volume)
	pg.game.audio:setVolume(volumeKey, volume)

	if pg.me and pg.me:isInSpeechChannel(pg.me.uid) then
		pg.global.gmeManager:SetSpeakerVolume(self:getTeamVol())
	end

	self:_refreshVideoVolume()
end

function SettingSystem:getSkillAutoLock()
	return self:getBool(ClientConst.PrefKey.SkillAutoLock, true)
end

function SettingSystem:setSkillAutoLock(autoLock)
	return self:setBool(ClientConst.PrefKey.SkillAutoLock, autoLock)
end

function SettingSystem:getAiHelperStrength()
	if self.aiHelperStrength ~= nil then
		return self.aiHelperStrength
	end

	local defaultValue = ClientSettingUtils.getDefaultSettingValue(ClientConst.SettingFuncType.AIHelperStrength)

	self.aiHelperStrength = self:getInt(ClientConst.PrefKey.AIHELPERStrength, defaultValue)

	return self.aiHelperStrength
end

function SettingSystem:setAiHelperStrength(value)
	self.aiHelperStrength = value

	return self:setInt(ClientConst.PrefKey.AIHELPERStrength, value)
end

function SettingSystem:getAttackForceLock()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AttackForceLock)

	return self:getBool(ClientConst.PrefKey.AttackForceLock, ToBool(defaultValue))
end

function SettingSystem:setAttackForceLock(value)
	return self:setBool(ClientConst.PrefKey.AttackForceLock, ToBool(value))
end

function SettingSystem:getAutoCast()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AutoCast)

	return self:getBool(ClientConst.PrefKey.AutoCast, ToBool(defaultValue))
end

function SettingSystem:setAutoCast(value)
	return self:setBool(ClientConst.PrefKey.AutoCast, ToBool(value))
end

function SettingSystem:getAutoAcceptSpaceFollowRequire()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AutoAcceptSpaceFollowRequire) or ClientConst.AutoAcceptSpaceFollowType.Close

	return self:getInt(ClientConst.PrefKey.AutoAcceptSpaceFollowRequire, defaultValue)
end

function SettingSystem:setAutoAcceptSpaceFollowRequire(value)
	return self:setInt(ClientConst.PrefKey.AutoAcceptSpaceFollowRequire, value)
end

function SettingSystem:getAutoAcceptSpaceFollowInvite()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AutoAcceptSpaceFollowInvite) or ClientConst.AutoAcceptSpaceFollowType.Close

	return self:getInt(ClientConst.PrefKey.AutoAcceptSpaceFollowInvite, defaultValue)
end

function SettingSystem:setAutoAcceptSpaceFollowInvite(value)
	return self:setInt(ClientConst.PrefKey.AutoAcceptSpaceFollowInvite, value)
end

function SettingSystem:getMobileJoystickMode()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.MobileJoystickMode) or ClientConst.MobileJoystickMode.Fixed
	local mode = self:getInt(ClientConst.PrefKey.MobileJoystickMode, defaultValue)

	return mode
end

function SettingSystem:setMobileJoystickMode(mode)
	self:setInt(ClientConst.PrefKey.MobileJoystickMode, mode)

	local mobileOperateCtrl = pg.global.ui and pg.global.ui.mobileOperate

	if mobileOperateCtrl and mobileOperateCtrl.moveJoyStick then
		mobileOperateCtrl.moveJoyStick:setJoystickMode(mode)
	end
end

function SettingSystem:getGamepadCursorSpeed()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.GamepadCursorSpeed)

	return self:getInt(ClientConst.PrefKey.GamepadCursorSpeed, defaultValue)
end

function SettingSystem:setGamepadCursorSpeed(value)
	return self:setInt(ClientConst.PrefKey.GamepadCursorSpeed, value)
end

function SettingSystem:getHoldToEnterCatchMode()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.HoldToEnterCatchMode) or 0

	return self:getBool(ClientConst.PrefKey.HoldToEnterCatchMode, ToBool(defaultValue))
end

function SettingSystem:setHoldToEnterCatchMode(value)
	return self:setBool(ClientConst.PrefKey.HoldToEnterCatchMode, ToBool(value))
end

function SettingSystem:getInvertHorizontalLook()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.InvertHorizontalLook)

	return self:getBool(ClientConst.PrefKey.InvertHorizontalLook, ToBool(defaultValue))
end

function SettingSystem:setInvertHorizontalLook(value)
	return self:setBool(ClientConst.PrefKey.InvertHorizontalLook, ToBool(value))
end

function SettingSystem:getInvertVerticalLook()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.InvertVerticalLook)

	return self:getBool(ClientConst.PrefKey.InvertVerticalLook, ToBool(defaultValue))
end

function SettingSystem:setInvertVerticalLook(value)
	return self:setBool(ClientConst.PrefKey.InvertVerticalLook, ToBool(value))
end

function SettingSystem:getInvertHorizontalLookMouse()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.InvertHorizontalLookMouse)

	return self:getBool(ClientConst.PrefKey.InvertHorizontalLookMouse, ToBool(defaultValue))
end

function SettingSystem:setInvertHorizontalLookMouse(value)
	return self:setBool(ClientConst.PrefKey.InvertHorizontalLookMouse, ToBool(value))
end

function SettingSystem:getInvertVerticalLookMouse()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.InvertVerticalLookMouse)

	return self:getBool(ClientConst.PrefKey.InvertVerticalLookMouse, ToBool(defaultValue))
end

function SettingSystem:setInvertVerticalLookMouse(value)
	return self:setBool(ClientConst.PrefKey.InvertVerticalLookMouse, ToBool(value))
end

function SettingSystem:getGamepadLeftStickDeadzone()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.GamepadLeftStickDeadzone)

	return self:getInt(ClientConst.PrefKey.GamepadLeftStickDeadzone, defaultValue)
end

function SettingSystem:setGamepadLeftStickDeadzone(value)
	return self:setInt(ClientConst.PrefKey.GamepadLeftStickDeadzone, value)
end

function SettingSystem:getGamepadRightStickDeadzone()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.GamepadRightStickDeadzone)

	return self:getInt(ClientConst.PrefKey.GamepadRightStickDeadzone, defaultValue)
end

function SettingSystem:setGamepadRightStickDeadzone(value)
	return self:setInt(ClientConst.PrefKey.GamepadRightStickDeadzone, value)
end

function SettingSystem:getUseExtendLockCamera()
	local lockHelper = pg.game.controller and pg.game.controller.lockHelper

	if lockHelper then
		return lockHelper.isUseLockOnExtendCamera
	end

	local defaultMode = tonumber(self:getDefaultSettingValue(ClientConst.SettingFuncType.UseExtendLockCamera)) or 0

	return self:getBool(ClientConst.PrefKey.UseExtendLockCamera, defaultMode ~= 0)
end

function SettingSystem:setUseExtendLockCamera(value)
	value = ToBool(value)

	local lockHelper = pg.game.controller and pg.game.controller.lockHelper

	if lockHelper then
		lockHelper:setIsUseLockOnExtendCamera(value)
	else
		self:setBool(ClientConst.PrefKey.UseExtendLockCamera, value)
	end
end

function SettingSystem:getLockCameraMode()
	if not self:getUseExtendLockCamera() then
		return 0
	end

	local lockHelper = pg.game.controller and pg.game.controller.lockHelper

	if lockHelper then
		return lockHelper.isUseLockOnCamera and 1 or 2
	end

	local defaultMode = tonumber(self:getDefaultSettingValue(ClientConst.SettingFuncType.UseExtendLockCamera)) or 0
	local isUseLockOnCamera = self:getBool(ClientConst.PrefKey.IsForceLockTarget, defaultMode == 1)

	return isUseLockOnCamera and 1 or 2
end

function SettingSystem:setLockCameraMode(value)
	local mode = tonumber(value) or 0

	self:setUseExtendLockCamera(mode ~= 0)

	local isUseLockOnCamera = mode == 1
	local lockHelper = pg.game.controller and pg.game.controller.lockHelper

	if lockHelper then
		lockHelper:setIsUseLockOnCamera(isUseLockOnCamera)
	else
		self:setBool(ClientConst.PrefKey.IsForceLockTarget, isUseLockOnCamera)
	end
end

function SettingSystem:getAutoCameraWhenNoLock()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AutoCameraWhenNoLock)

	return self:getBool(ClientConst.PrefKey.AutoCameraWhenNoLock, ToBool(defaultValue))
end

function SettingSystem:setAutoCameraWhenNoLock(value)
	value = ToBool(value)

	self:setBool(ClientConst.PrefKey.AutoCameraWhenNoLock, value)

	local playerCameraMode = pg.game.camera and pg.game.camera.playerCameraMode

	if not value and playerCameraMode and playerCameraMode.normalAttackLockOnCamera then
		playerCameraMode.normalAttackLockOnCamera:deactivate()
	end
end

function SettingSystem:getSkillAimSwitchMode()
	return self:getBool(ClientConst.PrefKey.SkillAimSwitchMode, false)
end

function SettingSystem:setSkillAimSwitchMode(enable)
	return self:setBool(ClientConst.PrefKey.SkillAimSwitchMode, enable)
end

function SettingSystem:save()
	pg.global.prefsCacheUtils:save()
end

function SettingSystem:onSpaceDestroy(space)
	pg.global.ui.setting.model:clearSettingData()

	self.cacheSettings = {}
end

function SettingSystem:setVitalityEnable(enable)
	self.vitalityEnabled = enable
end

function SettingSystem:getEnableVitality()
	return self.vitalityEnabled
end

function SettingSystem:setEnableHitCameraShake(isSelected)
	self.enableHitCameraShake = isSelected
end

function SettingSystem:getEnableHitCameraShake()
	return self.enableHitCameraShake
end

function SettingSystem:setShowDebugId(bShow)
	self:setBool(ClientConst.PrefKey.ShowDebugId, bShow)

	self.showDebugId = bShow
end

function SettingSystem:getShowDebugId()
	return self.showDebugId
end

function SettingSystem:setHideGuide(bHide)
	self:setBool(ClientConst.PrefKey.HideGuide, bHide)

	self.hideGuide = bHide
end

function SettingSystem:getHideGuide()
	return self.hideGuide
end

function SettingSystem:setShowDebugText(bShow)
	self:setBool(ClientConst.PrefKey.ShowDebugInfo, bShow)

	if self.showDebugText ~= bShow then
		self.showDebugText = bShow

		local entities = pg.getEntities()

		for _, ent in pairs(entities) do
			if ent and ent.refreshDebugTick then
				ent:refreshDebugTick()
			end
		end
	end
end

function SettingSystem:getShowDebugText()
	return self.showDebugText
end

function SettingSystem:setShowDebugTextSimple(bShow)
	self:setBool(ClientConst.PrefKey.ShowDebugInfoSimple, bShow)

	self.showDebugTextSimple = bShow
end

function SettingSystem:getShowDebugTextSimple()
	return self.showDebugTextSimple
end

function SettingSystem:onleaveScene()
	return
end

function SettingSystem:initPlayableLog()
	self.enablePlayableLog = self:getBool(ClientConst.PrefKey.ShowPlayableLog, false)
	CS.FunPlus.WorldX.Entities.Components.PlayableComponent.showGlobalLog = self.enablePlayableLog
end

function SettingSystem:setEnablePlayableLog(bShow)
	self:setBool(ClientConst.PrefKey.ShowPlayableLog, bShow)

	self.enablePlayableLog = bShow or false
	CS.FunPlus.WorldX.Entities.Components.PlayableComponent.showGlobalLog = self.enablePlayableLog
end

function SettingSystem:getEnablePlayableLog()
	return self.enablePlayableLog
end

function SettingSystem:setEnableGamepadDebugCapture(bEnable)
	self:setBool(ClientConst.PrefKey.GamepadDebugCapture, bEnable)

	self.enableGamepadDebugCapture = bEnable
end

function SettingSystem:getEnableGamepadDebugCapture()
	return self.enableGamepadDebugCapture
end

function SettingSystem:initGamepadNavDebug()
	self.gamepadNavDebug = self:getBool(ClientConst.PrefKey.GmGamepadNavDebug, false)

	if self.gamepadNavDebug and pg.global.uiMgr then
		pg.global.uiMgr:SetGamepadNavDebugLog(true)
	end
end

function SettingSystem:setGamepadNavDebug(bEnable)
	self:setBool(ClientConst.PrefKey.GmGamepadNavDebug, bEnable)

	self.gamepadNavDebug = bEnable

	if pg.global.uiMgr then
		pg.global.uiMgr:SetGamepadNavDebugLog(bEnable)
	end
end

function SettingSystem:getGamepadNavDebug()
	return self.gamepadNavDebug
end

function SettingSystem:onRumbleGamepadChanged(hasDualSense, hasGamepad)
	if hasDualSense then
		self.gamepadRumbleModeKey = ClientConst.PrefKey.GamepadRumbleMode
	elseif hasGamepad then
		self.gamepadRumbleModeKey = ClientConst.PrefKey.OtherGamepadRumbleMode
	else
		self.gamepadRumbleModeKey = nil
	end

	self:applyGamepadRumbleMode()
end

function SettingSystem:isGamepadRumbleModeAvailable()
	return self.gamepadRumbleModeKey ~= nil
end

function SettingSystem:isDualSenseRumbleGamepad()
	return self.gamepadRumbleModeKey == ClientConst.PrefKey.GamepadRumbleMode
end

function SettingSystem:getDefaultGamepadRumbleMode()
	local modes = SettingConst.GAMEPAD_RUMBLE_MODE

	return self:isDualSenseRumbleGamepad() and modes.WWISE or modes.RUMBLE
end

function SettingSystem:validateGamepadRumbleMode(mode)
	local key = self.gamepadRumbleModeKey or ClientConst.PrefKey.GamepadRumbleMode
	local modes = SettingConst.GAMEPAD_RUMBLE_MODE

	if mode == modes.RUMBLE or mode == modes.OFF or mode == modes.WWISE and key == ClientConst.PrefKey.GamepadRumbleMode then
		return true
	end

	logger:error("PlayerPrefs field=%s: invalid gamepad rumble mode=%s", key, tostring(mode))

	return false
end

function SettingSystem:getGamepadRumbleMode()
	local modes = SettingConst.GAMEPAD_RUMBLE_MODE
	local key = self.gamepadRumbleModeKey or ClientConst.PrefKey.GamepadRumbleMode
	local mode

	if key == ClientConst.PrefKey.OtherGamepadRumbleMode then
		mode = self:getInt(key, modes.RUMBLE)
	else
		mode = self:getInt(key, 0)

		if mode == 0 then
			mode = self:getBool(ClientConst.PrefKey.GmWwiseMotionOverridesRumble, true) and modes.WWISE or modes.RUMBLE
		end
	end

	if self:validateGamepadRumbleMode(mode) then
		return mode
	end
end

function SettingSystem:setGamepadRumbleMode(mode)
	local key = self.gamepadRumbleModeKey

	if not key or not self:validateGamepadRumbleMode(mode) then
		return false
	end

	self:setInt(key, mode)

	return self:applyGamepadRumbleMode()
end

function SettingSystem:applyGamepadRumbleMode()
	local modes = SettingConst.GAMEPAD_RUMBLE_MODE
	local mode, ratio = modes.RUMBLE, 1

	if self:isGamepadRumbleModeAvailable() then
		mode = self:getGamepadRumbleMode()

		if mode == nil then
			return false
		end

		if mode == modes.OFF then
			ratio = 0
		elseif self:isDualSenseRumbleGamepad() then
			ratio = self:getFloat("CommonRumbleRatio", 1)
		end
	end

	pg.global.inputMgr:SetRumbleRatio(ratio)
	pg.global.inputMgr:SetWwiseMotionOverridesRumble(mode == modes.WWISE)

	return true
end

function SettingSystem:setWwiseMotionOverridesRumble(bEnable)
	if not self:isDualSenseRumbleGamepad() then
		return false
	end

	local modes = SettingConst.GAMEPAD_RUMBLE_MODE

	return self:setGamepadRumbleMode(bEnable and modes.WWISE or modes.RUMBLE)
end

function SettingSystem:getWwiseMotionOverridesRumble()
	return pg.global.inputMgr:GetWwiseMotionOverridesRumble()
end

function SettingSystem:isMobileRenderPlatform()
	return IS_MOBILE or ClientConfigInputPlatform == "Mobile"
end

function SettingSystem:isPowerSaveSupportedPlatform()
	return self:isMobileRenderPlatform()
end

function SettingSystem:getDefaultTeammateEffectDisplayMode()
	if self:isMobileRenderPlatform() then
		return ClientConst.TeammateEffectDisplayMode.Weak
	end

	return ClientConst.TeammateEffectDisplayMode.Standard
end

function SettingSystem:getTeammateEffectDisplayMode()
	return self:getInt(ClientConst.PrefKey.TeammateEffectDisplayMode, self:getDefaultTeammateEffectDisplayMode())
end

function SettingSystem:setTeammateEffectDisplayMode(mode)
	return self:setInt(ClientConst.PrefKey.TeammateEffectDisplayMode, mode)
end

function SettingSystem:initVideoSetting()
	if self:isMobileRenderPlatform() or ClientConfigCloudEnable == "true" or self:isConsolePlatform() then
		-- block empty
	else
		self:setResolution()
	end

	pg.global.gameMgr:RegisterScreenResolutionUpdateEvent(function(width, height, screenMode)
		if self.gmLowResolutionEnabled then
			self:applyGmLowResolution()

			return
		end

		self:setString(ClientConst.PrefKey.PcResolution, width .. "x" .. height)
		self:setString(ClientConst.PrefKey.PcScreenMode, screenMode)
		facade:SendMessageCommand(MessageName.SCREEN_RESOLUTION_UPDATE)

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_FUNC_MENU) then
			pg.global.ui.funcMenu:close()
		end
	end)

	if self:checkNeedGetVideoLevelFromServer() then
		self:getVideoLevelFromServer()
	end

	self:initVideoQuality()
end

function SettingSystem:initVideoQuality()
	local videoQuality = self:getVideoQuality()
	local biQuality

	pcall(function()
		local login = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_LOGIN)

		if not FREE_WALK and (login and login:checkUIVisible() or pg.game.gameState == ClientConst.GS_START and not pg.global.sdkManager:getIsFeedScene()) then
			biQuality = pg.global.sdkManager:beginLoadingStep("login_quality_apply", {
				is_init = true,
				source = "startup",
				old_quality = self.curVideoQuality,
				requested_quality = videoQuality
			})
		end
	end)
	self:setVideoQuality(videoQuality, true)

	if biQuality then
		pg.global.sdkManager:finishLoadingStep(biQuality, "success", {
			actual_quality = self.curVideoQuality
		})
	end
end

function SettingSystem:isConsolePlatform()
	return pg.global.platform ~= nil and pg.global.platform:isConsole()
end

function SettingSystem:isForceVSyncPlatform()
	if ClientConfigCloudEnable == "true" then
		return false
	end

	return self:isMobileRenderPlatform() or self:isConsolePlatform()
end

function SettingSystem:getConsoleDeviceKey()
	if not self:isConsolePlatform() then
		return nil
	end

	local p = pg.global.platform

	if p:isXbox() then
		return p:isXboxSeriesS() and ConsoleConst.DeviceKey.XSS or ConsoleConst.DeviceKey.XSX
	end

	return p:isPS5Pro() and ConsoleConst.DeviceKey.PS5Pro or ConsoleConst.DeviceKey.PS5Base
end

function SettingSystem:deriveConsoleVideoQuality(preset)
	local deviceKey = self:getConsoleDeviceKey()

	if not deviceKey then
		return nil
	end

	return ConsoleConst.VideoQuality[deviceKey][preset]
end

function SettingSystem:getVideoSettingPlatformAndIndex(videoQuality)
	local deviceKey = self:getConsoleDeviceKey()

	if not deviceKey then
		return self.curPlatform, videoQuality
	end

	return deviceKey, ConsoleConst.PresetConfig[self:getPreset()].videoSettingIndex
end

local GM_LOW_RESOLUTION_HEIGHT = 320

function SettingSystem:getConsoleFixedResolution()
	local deviceKey = self:getConsoleDeviceKey()

	if not deviceKey then
		return
	end

	local deviceName = ConsoleConst.DeviceName[deviceKey]

	if not self.consoleResolutionMap then
		self.consoleResolutionMap = {}

		for _, cfg in ipairs(ConsoleVideoResolutionData) do
			self.consoleResolutionMap[cfg.deviceName] = cfg
		end
	end

	local cfg = self.consoleResolutionMap[deviceName]

	if not cfg then
		logger:warn("applyConsoleFixedResolution: no console resolution config for " .. tostring(deviceName))

		return
	end

	local presetConfig = ConsoleConst.PresetConfig[self:getPreset()]
	local resolutionStr = cfg[presetConfig.resolutionField]
	local resolution = string.split(resolutionStr, "x")
	local width = tonumber(resolution[1])
	local height = tonumber(resolution[2])

	if not width or not height then
		logger:warn("applyConsoleFixedResolution: invalid resolution str " .. tostring(resolutionStr))

		return
	end

	local screenMode = ClientConst.SettingDefaultValue.ScreenModeDefaultValue

	return width, height, screenMode
end

function SettingSystem:applyConsoleFixedResolution()
	if self.gmLowResolutionEnabled then
		self:applyGmLowResolution()

		return
	end

	local width, height, screenMode = self:getConsoleFixedResolution()

	if not width or not height then
		return
	end

	pg.global.gameMgr:SetResolution(width, height, screenMode)
end

function SettingSystem:getResolution()
	local resolutionStr = self:getString(ClientConst.PrefKey.PcResolution, "")

	if resolutionStr == "" then
		resolutionStr = self:getDefaultResolution()

		self:setString(ClientConst.PrefKey.PcResolution, resolutionStr)
	end

	return resolutionStr
end

function SettingSystem:getDefaultResolution()
	local width = CS.UnityEngine.Screen.width
	local height = CS.UnityEngine.Screen.height
	local resolutions = CS.UnityEngine.Screen.resolutions

	if resolutions.Length > 0 then
		local defaultResolution = resolutions[resolutions.Length - 1]

		width = defaultResolution.width
		height = defaultResolution.height
	end

	if width == Const.PC_4K_WIDTH and height == Const.PC_4K_HEIGHT and not self:checkShow4K() then
		width = Const.PC_2K_WIDTH
		height = Const.PC_2K_HEIGHT
	end

	return width .. "x" .. height
end

function SettingSystem:get2KResolutionValue()
	if not self.resolution2KValue then
		self.resolution2KValue = Const.PC_2K_WIDTH .. "x" .. Const.PC_2K_HEIGHT
	end

	return self.resolution2KValue
end

function SettingSystem:get4KResolutionValue()
	if not self.resolution4KValue then
		self.resolution4KValue = Const.PC_4K_WIDTH .. "x" .. Const.PC_4K_HEIGHT
	end

	return self.resolution4KValue
end

function SettingSystem:checkShow4K()
	return true
end

function SettingSystem:checkSupport4K()
	if UNITY_EDITOR then
		return true
	end

	local resolutions = CS.UnityEngine.Screen.resolutions

	for i = 0, resolutions.Length - 1 do
		local res = resolutions[i]

		if res.width >= Const.PC_4K_WIDTH then
			return true
		end
	end

	return false
end

function SettingSystem:getResolutionNumber()
	local resolutionStr = self:getResolution()
	local screenModeDefaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.SetScreenMode) or ClientConst.SettingDefaultValue.ScreenModeDefaultValue
	local screenMode = self:getString(ClientConst.PrefKey.PcScreenMode, screenModeDefaultValue)
	local resolution = string.split(resolutionStr, "x")
	local width = tonumber(resolution[1])
	local height = tonumber(resolution[2])

	if not width or not height then
		width = CS.UnityEngine.Screen.width
		height = CS.UnityEngine.Screen.height
	end

	if width < ClientConst.ResolutionMinValue.width or height < ClientConst.ResolutionMinValue.height then
		width = ClientConst.ResolutionMinValue.width
		height = ClientConst.ResolutionMinValue.height
	end

	return width, height, screenMode
end

function SettingSystem:setResolution()
	if self.gmLowResolutionEnabled then
		self:applyGmLowResolution()

		return
	end

	local width, height, screenMode = self:getResolutionNumber()

	pg.global.gameMgr:SetResolution(width, height, screenMode)
end

function SettingSystem:getGmLowResolutionCurrentState()
	if self:isMobileRenderPlatform() then
		return {
			type = "renderHeight",
			height = self:getMobileResolutionHeight(self:getVideoQuality())
		}
	end

	return {
		type = "renderHeight",
		height = 0
	}
end

function SettingSystem:applyGmLowResolution()
	CS.FunPlus.WorldX.Setting.VideoSetting.SetMobileResolution(GM_LOW_RESOLUTION_HEIGHT)
end

function SettingSystem:restoreGmLowResolution(state)
	if state and state.type == "renderHeight" and state.height ~= nil then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetMobileResolution(state.height)

		if self:isConsolePlatform() and ClientConfigCloudEnable ~= "true" then
			self:applyConsoleFixedResolution()
		end

		return
	end

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(self:getVideoQuality())
	elseif self:isConsolePlatform() and ClientConfigCloudEnable ~= "true" then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetMobileResolution(0)
		self:applyConsoleFixedResolution()
	else
		CS.FunPlus.WorldX.Setting.VideoSetting.SetMobileResolution(0)
	end
end

function SettingSystem:setGmLowResolutionEnabled(enable)
	if enable then
		if not self.gmLowResolutionEnabled then
			self.gmLowResolutionSavedState = self:getGmLowResolutionCurrentState()
		end

		self.gmLowResolutionEnabled = true

		self:applyGmLowResolution()

		return
	end

	if not self.gmLowResolutionEnabled then
		return
	end

	self.gmLowResolutionEnabled = false

	local state = self.gmLowResolutionSavedState

	self.gmLowResolutionSavedState = nil

	self:restoreGmLowResolution(state)
end

function SettingSystem:getGmLowResolutionEnabled()
	return self.gmLowResolutionEnabled == true
end

function SettingSystem:tryResetResolution(videoQuality)
	if ClientConfigCloudEnable == "true" then
		return
	end

	if not self:checkShow4K() then
		local width, height, screenMode = self:getResolutionNumber()

		if width == Const.PC_4K_WIDTH and height == Const.PC_4K_HEIGHT then
			local resolution = self:get2KResolutionValue()

			self:setString(ClientConst.PrefKey.PcResolution, resolution)
			self:setResolution()
		end
	end
end

local AntialiasingMode = {
	NONE = 0,
	QSSR = 6,
	PSSR = 5,
	TAAU = 4,
	TAA = 3,
	FSR = 2,
	DLSS = 1
}
local AntialiasingModeProjection = {
	None = AntialiasingMode.NONE,
	DeepLearningSuperSampling = AntialiasingMode.DLSS,
	FidelityFXSuperResolution = AntialiasingMode.FSR,
	TemporalAntialiasing = AntialiasingMode.TAA,
	TAAU = AntialiasingMode.TAAU,
	PSSR = AntialiasingMode.PSSR,
	QSSR = AntialiasingMode.QSSR
}

local function getEditorPreviewAntialiasing()
	if UnityPlatform ~= "WindowsEditor" then
		return nil
	end

	local platforms = CS.XRender.Pipeline.Config.XRenderPlatforms

	if not platforms.IsGraphicsDeviceTypeD3D11() and not platforms.IsGraphicsDeviceTypeD3D12() then
		return nil
	end

	if CS.XGUI.UIConfig.instance:GetAdaptionPlatform() == UIConst.PLATFORM.Mobile then
		return "TemporalAntialiasing"
	end

	return CS.FunPlus.WorldX.Setting.VideoSetting.CheckDlssSupport() and "DeepLearningSuperSampling" or "TemporalAntialiasing"
end

local function isPS5AntialiasingPlatform()
	local platform = pg.global.platform

	return platform ~= nil and platform:isPS()
end

local function isPS5ProAntialiasingPlatform()
	local platform = pg.global.platform

	return platform ~= nil and platform:isPS5Pro()
end

local function isAntialiasingSupported(antialiasing)
	local platform = pg.global.platform

	if platform ~= nil and platform:isPS() and antialiasing ~= "FidelityFXSuperResolution" and antialiasing ~= "PSSR" and antialiasing ~= "QSSR" then
		return false
	end

	local videoSetting = CS.FunPlus.WorldX.Setting.VideoSetting

	if antialiasing == "DeepLearningSuperSampling" then
		return videoSetting.CheckDlssSupport()
	elseif antialiasing == "FidelityFXSuperResolution" then
		return videoSetting.CheckFSRSupport()
	elseif antialiasing == "TAAU" then
		return videoSetting.CheckTAAUSupport()
	elseif antialiasing == "PSSR" then
		return ClientSettingUtils.isPSSRSupported()
	elseif antialiasing == "QSSR" then
		return ClientSettingUtils.isQSSRSupported()
	end

	return AntialiasingModeProjection[antialiasing] ~= nil
end

function SettingSystem:initAntialiasingSetting()
	local preview = getEditorPreviewAntialiasing()

	if preview then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetAntialiasing(AntialiasingModeProjection[preview])

		return
	end

	if isPS5AntialiasingPlatform() and self:getString(ClientConst.PrefKey.Antialiasing, "") == "QSSR" then
		self:setString(ClientConst.PrefKey.Antialiasing, "FidelityFXSuperResolution")
	end

	if self:isConsolePlatform() then
		self:setAntialiasing(self:getAntialiasing())

		return
	end

	local antialiasing = self:getString(ClientConst.PrefKey.Antialiasing, "")

	if antialiasing ~= "" and not isAntialiasingSupported(antialiasing) then
		antialiasing = ""
	end

	if antialiasing == "" then
		antialiasing = CS.FunPlus.WorldX.Setting.VideoSetting.CheckDlssSupport() and "DeepLearningSuperSampling" or CS.FunPlus.WorldX.Setting.VideoSetting.CheckFSRSupport() and "FidelityFXSuperResolution" or CS.FunPlus.WorldX.Setting.VideoSetting.CheckTAAUSupport() and "TAAU" or "TemporalAntialiasing"
	end

	if antialiasing ~= "" then
		self:setString(ClientConst.PrefKey.Antialiasing, antialiasing)
		CS.FunPlus.WorldX.Setting.VideoSetting.SetAntialiasing(AntialiasingModeProjection[antialiasing])
	end
end

function SettingSystem:resetAntialiasingSetting(isInit)
	if self:isConsolePlatform() then
		self:setAntialiasing(self:getAntialiasing())

		return
	end

	local antialiasing

	if isInit then
		antialiasing = self:getAntialiasing()

		if not isAntialiasingSupported(antialiasing) then
			antialiasing = "TemporalAntialiasing"

			if CS.FunPlus.WorldX.Setting.VideoSetting.CheckDlssSupport() then
				antialiasing = "DeepLearningSuperSampling"
			elseif CS.FunPlus.WorldX.Setting.VideoSetting.CheckFSRSupport() then
				antialiasing = "FidelityFXSuperResolution"
			elseif CS.FunPlus.WorldX.Setting.VideoSetting.CheckTAAUSupport() then
				antialiasing = "TAAU"
			end
		end
	else
		antialiasing = "TemporalAntialiasing"

		if CS.FunPlus.WorldX.Setting.VideoSetting.CheckDlssSupport() then
			antialiasing = "DeepLearningSuperSampling"
		elseif CS.FunPlus.WorldX.Setting.VideoSetting.CheckFSRSupport() then
			antialiasing = "FidelityFXSuperResolution"
		elseif CS.FunPlus.WorldX.Setting.VideoSetting.CheckTAAUSupport() then
			antialiasing = "TAAU"
		end
	end

	self:setAntialiasing(antialiasing)
end

function SettingSystem:resetEffectLevelSetting()
	CS.FunPlus.WorldX.Setting.VideoSetting.SetEffectLevelSetting(self.curVideoQuality)
end

function SettingSystem:getAntialiasing()
	local preview = getEditorPreviewAntialiasing()

	if preview then
		return preview
	end

	if isPS5AntialiasingPlatform() then
		if isPS5ProAntialiasingPlatform() then
			if self.ps5ProPssrEnabled == false then
				return "FidelityFXSuperResolution"
			end
		elseif self.ps5QssrEnabled == false then
			return "FidelityFXSuperResolution"
		end

		return ClientSettingUtils.getDefaultConsoleAntialiasing()
	end

	if self:isConsolePlatform() then
		local saved = self:getString(ClientConst.PrefKey.Antialiasing, "")

		if not isAntialiasingSupported(saved) then
			return ClientSettingUtils.getDefaultConsoleAntialiasing()
		end

		return saved
	end

	local antialiasing = self:getString(ClientConst.PrefKey.Antialiasing, "")

	if antialiasing == "" then
		antialiasing = CS.FunPlus.WorldX.Setting.VideoSetting.GetAntialiasing()
	end

	return antialiasing
end

function SettingSystem:setPSSREnabledForDebug(enabled)
	if not isPS5ProAntialiasingPlatform() then
		return
	end

	self.ps5ProPssrEnabled = enabled == true

	self:setAntialiasing(self:getAntialiasing())
end

function SettingSystem:setQSSREnabledForDebug(enabled)
	if not isPS5AntialiasingPlatform() or isPS5ProAntialiasingPlatform() then
		return
	end

	self.ps5QssrEnabled = enabled == true

	self:setAntialiasing(self:getAntialiasing())
end

function SettingSystem:setAntialiasing(antialiasing)
	local preview = getEditorPreviewAntialiasing()

	if preview then
		antialiasing = preview
	else
		local isPS5 = isPS5AntialiasingPlatform()

		if isPS5 then
			antialiasing = self:getAntialiasing()
		end

		if not isAntialiasingSupported(antialiasing) then
			antialiasing = self:isConsolePlatform() and ClientSettingUtils.getDefaultConsoleAntialiasing() or "TemporalAntialiasing"
		end

		if not isPS5 then
			self:setString(ClientConst.PrefKey.Antialiasing, antialiasing)
		end
	end

	CS.FunPlus.WorldX.Setting.VideoSetting.SetAntialiasing(AntialiasingModeProjection[antialiasing])

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(self.curVideoQuality or self:getVideoQuality())
	end
end

local FrameGenerationMode = {
	GenerateTwo = 2,
	GenerateOne = 1,
	NONE = 0,
	Dynamic = 6,
	GenerateFive = 5,
	GenerateFour = 4,
	GenerateThree = 3
}
local FrameGenerationModeString = {
	"None",
	"One",
	"Two",
	"Three",
	"Four",
	"Five",
	"Dynamic"
}
local FrameGenerationModeProjection = {
	None = FrameGenerationMode.NONE,
	One = FrameGenerationMode.GenerateOne,
	Two = FrameGenerationMode.GenerateTwo,
	Three = FrameGenerationMode.GenerateThree,
	Four = FrameGenerationMode.GenerateFour,
	Five = FrameGenerationMode.GenerateFive,
	Dynamic = FrameGenerationMode.Dynamic
}
local DEFAULT_FRAME_GENERATION_MODE = FrameGenerationMode.NONE
local DYNAMIC_FRAME_GENERATION_FALLBACK_MULTIPLIER = 6

local function getMaxSupportFrameGenerationCount()
	local maxSupportCount = CS.FunPlus.WorldX.Setting.VideoSetting.MaxFrameGenerationCount()

	return math.min(maxSupportCount, FrameGenerationMode.GenerateFive)
end

local function isDynamicFrameGenerationSupported()
	if CS.FunPlus.WorldX.Setting.VideoSetting.CheckDynamicFrameGenerationSupport == nil then
		return false
	end

	return CS.FunPlus.WorldX.Setting.VideoSetting.CheckDynamicFrameGenerationSupport()
end

local function normalizeFrameGenerationMode(frameGeneration)
	frameGeneration = frameGeneration or FrameGenerationMode.NONE

	if frameGeneration == FrameGenerationMode.Dynamic then
		if isDynamicFrameGenerationSupported() then
			return frameGeneration
		end

		return getMaxSupportFrameGenerationCount()
	end

	if frameGeneration < FrameGenerationMode.NONE then
		return FrameGenerationMode.NONE
	end

	local maxSupportCount = getMaxSupportFrameGenerationCount()

	if maxSupportCount < frameGeneration then
		return maxSupportCount
	end

	return frameGeneration
end

local function isFrameGenerationEnabled(frameGeneration)
	return (frameGeneration or FrameGenerationMode.NONE) ~= FrameGenerationMode.NONE
end

function SettingSystem:initFrameGeneration()
	local frameGenerationCount = 0
	local frameGenerationString = self:getString(ClientConst.PrefKey.FrameGeneration, "")

	if frameGenerationString == "" then
		frameGenerationCount = DEFAULT_FRAME_GENERATION_MODE
	else
		frameGenerationCount = FrameGenerationModeProjection[frameGenerationString] or FrameGenerationMode.NONE
	end

	frameGenerationCount = normalizeFrameGenerationMode(frameGenerationCount)

	self:setFrameGeneration(FrameGenerationModeString[frameGenerationCount + 1])
end

function SettingSystem:resetFrameGenerationSetting(isInit)
	local frameGeneration = 0

	if isInit then
		local frameGenerationString = self:getString(ClientConst.PrefKey.FrameGeneration, "")

		if frameGenerationString == "" then
			frameGeneration = DEFAULT_FRAME_GENERATION_MODE
		else
			frameGeneration = FrameGenerationModeProjection[frameGenerationString] or FrameGenerationMode.NONE
		end
	else
		frameGeneration = DEFAULT_FRAME_GENERATION_MODE
	end

	frameGeneration = normalizeFrameGenerationMode(frameGeneration)

	self:setFrameGeneration(FrameGenerationModeString[frameGeneration + 1])
end

function SettingSystem:getFrameGeneration()
	local key = ClientConst.PrefKey.FrameGeneration
	local val = self.cacheSettings[key]

	if val then
		return val
	end

	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.FrameGeneration)
	local frameGeneration = self:getString(key, defaultValue)

	self.cacheSettings[key] = frameGeneration

	return frameGeneration
end

function SettingSystem:getFrameGenerationMultiplier()
	local frameGeneration = FrameGenerationModeProjection[self:getFrameGeneration()] or FrameGenerationMode.NONE

	frameGeneration = normalizeFrameGenerationMode(frameGeneration)

	if frameGeneration == FrameGenerationMode.Dynamic then
		return DYNAMIC_FRAME_GENERATION_FALLBACK_MULTIPLIER
	end

	return frameGeneration + 1
end

function SettingSystem:setFrameGeneration(farmeGeneration)
	local key = ClientConst.PrefKey.FrameGeneration
	local frameGenerationMode = FrameGenerationModeProjection[farmeGeneration] or FrameGenerationMode.NONE

	frameGenerationMode = normalizeFrameGenerationMode(frameGenerationMode)
	farmeGeneration = FrameGenerationModeString[frameGenerationMode + 1] or FrameGenerationModeString[FrameGenerationMode.NONE + 1]

	if isFrameGenerationEnabled(frameGenerationMode) and not self:isForceVSyncPlatform() and self:getVSync() ~= 0 then
		self:setInt(ClientConst.PrefKey.VSync, 0)
		CS.FunPlus.WorldX.Setting.VideoSetting.SetVSync(0)
	end

	self:setString(key, farmeGeneration)

	self.cacheSettings[key] = farmeGeneration

	CS.FunPlus.WorldX.Setting.VideoSetting.SetFrameGeneration(frameGenerationMode)

	if isFrameGenerationEnabled(frameGenerationMode) and pg.global.ui:checkUIOpen(UIConst.UI_ID_SETTING) then
		pg.global.ui.setting:refreshSettingListNoData()
	end
end

local function isNeuralRenderingSupported()
	if CS.FunPlus.WorldX.Setting.VideoSetting.CheckNeuralRenderingSupport == nil then
		return false
	end

	return CS.FunPlus.WorldX.Setting.VideoSetting.CheckNeuralRenderingSupport()
end

local NeuralRenderingStrengthSettings = {
	[ClientConst.SettingFuncType.NeuralRenderingToneStrength] = {
		defaultValue = 75,
		key = ClientConst.PrefKey.NeuralRenderingToneStrength
	},
	[ClientConst.SettingFuncType.NeuralRenderingStructureStrength] = {
		defaultValue = 100,
		key = ClientConst.PrefKey.NeuralRenderingStructureStrength
	},
	[ClientConst.SettingFuncType.NeuralRenderingCharacterStrength] = {
		defaultValue = 50,
		key = ClientConst.PrefKey.NeuralRenderingCharacterStrength
	}
}

local function normalizeNeuralRenderingStrength(value, defaultValue)
	value = tonumber(value) or defaultValue

	if value ~= value then
		value = defaultValue
	end

	return math.floor(math.clamp(value, 0, 100) + 0.5)
end

function SettingSystem:getDefaultNeuralRenderingStrength(funcType)
	local setting = NeuralRenderingStrengthSettings[funcType]

	return normalizeNeuralRenderingStrength(self:getDefaultSettingValue(funcType), setting.defaultValue)
end

function SettingSystem:getNeuralRenderingStrength(funcType)
	local setting = NeuralRenderingStrengthSettings[funcType]
	local defaultValue = self:getDefaultNeuralRenderingStrength(funcType)

	return normalizeNeuralRenderingStrength(self:getInt(setting.key, defaultValue), defaultValue)
end

function SettingSystem:applyNeuralRenderingStrengths()
	CS.FunPlus.WorldX.Setting.VideoSetting.SetNeuralRenderingStrengths(self:getNeuralRenderingStrength(ClientConst.SettingFuncType.NeuralRenderingToneStrength) * 0.01, self:getNeuralRenderingStrength(ClientConst.SettingFuncType.NeuralRenderingStructureStrength) * 0.01, self:getNeuralRenderingStrength(ClientConst.SettingFuncType.NeuralRenderingCharacterStrength) * 0.01)
end

function SettingSystem:setNeuralRenderingStrength(funcType, value)
	local setting = NeuralRenderingStrengthSettings[funcType]

	value = normalizeNeuralRenderingStrength(value, self:getDefaultNeuralRenderingStrength(funcType))

	self:setInt(setting.key, value)
	self:applyNeuralRenderingStrengths()
end

function SettingSystem:resetNeuralRenderingStrengthSetting(funcType)
	self:setNeuralRenderingStrength(funcType, self:getDefaultNeuralRenderingStrength(funcType))
end

function SettingSystem:hasNeuralRenderingSettingChanges()
	if not isNeuralRenderingSupported() then
		return false
	end

	local defaultEnabled = (self:getDefaultSettingValue(ClientConst.SettingFuncType.NeuralRendering) or 0) ~= 0

	if self:getNeuralRendering() ~= defaultEnabled then
		return true
	end

	for funcType in pairs(NeuralRenderingStrengthSettings) do
		if self:getNeuralRenderingStrength(funcType) ~= self:getDefaultNeuralRenderingStrength(funcType) then
			return true
		end
	end

	return false
end

function SettingSystem:initNeuralRendering()
	local key = ClientConst.PrefKey.NeuralRendering
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.NeuralRendering) or 0
	local enabled = isNeuralRenderingSupported() and self:getBool(key, defaultValue ~= 0) or false

	self:setNeuralRendering(enabled)
end

function SettingSystem:resetNeuralRenderingSetting(isInit)
	local key = ClientConst.PrefKey.NeuralRendering
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.NeuralRendering) or 0
	local enabled = defaultValue ~= 0

	if isInit then
		enabled = self:getBool(key, enabled)
	end

	enabled = isNeuralRenderingSupported() and enabled or false

	self:setNeuralRendering(enabled)
end

function SettingSystem:getNeuralRendering()
	local key = ClientConst.PrefKey.NeuralRendering

	if not isNeuralRenderingSupported() then
		self.cacheSettings[key] = false

		return false
	end

	local val = self.cacheSettings[key]

	if val ~= nil then
		return val
	end

	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.NeuralRendering) or 0
	local enabled = self:getBool(key, defaultValue ~= 0)

	self.cacheSettings[key] = enabled

	return enabled
end

function SettingSystem:setNeuralRendering(value)
	local enabled = value == true or value == 1

	if not isNeuralRenderingSupported() then
		enabled = false
	end

	local key = ClientConst.PrefKey.NeuralRendering

	self:setBool(key, enabled)

	self.cacheSettings[key] = enabled

	CS.FunPlus.WorldX.Setting.VideoSetting.SetNeuralRendering(enabled)
	self:applyNeuralRenderingStrengths()
end

function SettingSystem:initVSync()
	local vSync = self:getVSync()

	if self:isForceVSyncPlatform() and self.gmVSyncCount == nil then
		self:setInt(ClientConst.PrefKey.VSync, vSync)
	end

	CS.FunPlus.WorldX.Setting.VideoSetting.SetVSync(vSync)
end

function SettingSystem:getVSync()
	if self.gmVSyncCount ~= nil then
		return self.gmVSyncCount
	end

	if ClientConfigCloudEnable == "true" and not self:isCloudGameFramePacingUserModified() then
		return 0
	end

	if self:isForceVSyncPlatform() then
		return 1
	end

	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.VSync) or 0
	local vSync = self:getInt(ClientConst.PrefKey.VSync, defaultValue)

	return vSync
end

function SettingSystem:setVSync(vSyncCount, allowCloudChange)
	if self.gmVSyncCount ~= nil then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetVSync(self.gmVSyncCount)

		return
	end

	if ClientConfigCloudEnable == "true" and allowCloudChange ~= true then
		vSyncCount = self:isCloudGameFramePacingUserModified() and self:getInt(ClientConst.PrefKey.VSync, 0) or 0
	end

	if self:isForceVSyncPlatform() then
		vSyncCount = 1
	elseif vSyncCount ~= 0 then
		local frameGenerationKey = ClientConst.PrefKey.FrameGeneration
		local frameGeneration = FrameGenerationModeString[FrameGenerationMode.NONE + 1]

		self:setString(frameGenerationKey, frameGeneration)

		self.cacheSettings[frameGenerationKey] = frameGeneration

		CS.FunPlus.WorldX.Setting.VideoSetting.SetFrameGeneration(FrameGenerationMode.NONE)
	end

	self:setInt(ClientConst.PrefKey.VSync, vSyncCount)
	CS.FunPlus.WorldX.Setting.VideoSetting.SetVSync(vSyncCount)

	if vSyncCount ~= 0 and not self:isForceVSyncPlatform() then
		self:setTargetFramerate(-1, true)

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_SETTING) then
			pg.global.ui.setting:refreshSettingListNoData()
		end
	end
end

function SettingSystem:setGmVSync(vSyncCount)
	self.gmVSyncCount = vSyncCount ~= 0 and 1 or 0

	CS.FunPlus.WorldX.Setting.VideoSetting.SetVSync(self.gmVSyncCount)
end

function SettingSystem:getGmVSync()
	if self.gmVSyncCount ~= nil then
		return self.gmVSyncCount
	end

	return self:getVSync()
end

function SettingSystem:getPreset()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.Preset) or ConsoleConst.Preset.PerformanceMode

	return self:getInt(ClientConst.PrefKey.Preset, defaultValue)
end

function SettingSystem:setPreset(value)
	self:setInt(ClientConst.PrefKey.Preset, value)

	if self:isConsolePlatform() then
		local videoQuality = self:deriveConsoleVideoQuality(value)

		self:setVideoQuality(videoQuality, false)
		self:applyPlayerVideoQualityRelation(videoQuality)
	end
end

function SettingSystem:applyConsoleFramerate()
	local targetFramerate = self:getTargetFramerate()

	CS.UnityEngine.Application.targetFrameRate = targetFramerate

	if pg.global.platform:isPS() then
		CS.UnityEngine.QualitySettings.vSyncCount = targetFramerate == 30 and 2 or 1
	else
		CS.UnityEngine.QualitySettings.vSyncCount = 1
	end
end

function SettingSystem:applyMobileFramerate()
	CS.UnityEngine.Application.targetFrameRate = self:getTargetFramerate()
end

function SettingSystem:initTargetFramerate()
	if self:isConsolePlatform() and ClientConfigCloudEnable ~= "true" then
		self:applyConsoleFramerate()

		return
	end

	local targetFramerate = self:getTargetFramerate()

	CS.UnityEngine.Application.targetFrameRate = targetFramerate
end

function SettingSystem:setTargetFramerate(value, allowCloudChange)
	if ClientConfigCloudEnable == "true" and allowCloudChange ~= true then
		value = self:isCloudGameFramePacingUserModified() and self:getInt(ClientConst.PrefKey.TargetFramerate, CLOUD_GAME_TARGET_FRAMERATE) or CLOUD_GAME_TARGET_FRAMERATE
	end

	self:setInt(ClientConst.PrefKey.TargetFramerate, value)

	CS.UnityEngine.Application.targetFrameRate = value

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(self.curVideoQuality or self:getVideoQuality())
	end

	if value ~= -1 and not self:isForceVSyncPlatform() and self:getVSync() ~= 0 then
		self:setVSync(0, true)

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_SETTING) then
			pg.global.ui.setting:refreshSettingListNoData()
		end
	end
end

function SettingSystem:getTargetFramerate()
	if ClientConfigCloudEnable == "true" then
		if not self:isCloudGameFramePacingUserModified() then
			return CLOUD_GAME_TARGET_FRAMERATE
		end

		return self:getInt(ClientConst.PrefKey.TargetFramerate, CLOUD_GAME_TARGET_FRAMERATE)
	end

	if self:isConsolePlatform() then
		return ConsoleConst.PresetConfig[self:getPreset()].targetFramerate
	end

	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.TargetFramerate) or -1

	return self:getInt(ClientConst.PrefKey.TargetFramerate, defaultValue)
end

function SettingSystem:getHideTownPet()
	return self.hideTownPet
end

function SettingSystem:setHideTownPet(isHide)
	self:setBool(ClientConst.PrefKey.HideTownPet, isHide)

	if self.hideTownPet ~= isHide then
		self.hideTownPet = isHide

		self:refreshAllPetsVisible()

		if pg.global.ui.hudV2 and pg.global.ui.hudV2.RM and pg.global.ui.hudV2.RM.petList then
			pg.global.ui.hudV2.RM.petList:refreshPetListVisible()
		end
	end
end

function SettingSystem:refreshAllPetsVisible()
	local entities = pg.getEntities()

	for id, entity in pairs(entities) do
		if Utils.isPet(entity) then
			entity:refreshVisible()
		end
	end
end

function SettingSystem:setCompassState(state)
	self:setInt(ClientConst.PrefKey.Compass, state)
end

function SettingSystem:getGuideLabelState()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.GuideLabel, ClientConst.SettingFuncParam.GuideLabel) or 1

	return self:getInt(ClientConst.PrefKey.GuideLabel, defaultValue)
end

function SettingSystem:setGuideLabelState(state)
	pg.global.ui.hudV2.view:switchGuideLabel(1 - state)

	if pg.global.ui.tips then
		pg.global.ui.tips:switchGuideLabel(1 - state)
	end

	self:setInt(ClientConst.PrefKey.GuideLabel, state)
end

function SettingSystem:setUseTopLogoCache(useCache)
	self.useTopLogoCache = useCache

	self:setBool(ClientConst.PrefKey.UseTopLogoCache, useCache)
end

function SettingSystem:getHideSkillType()
	return self.hideSkillType
end

function SettingSystem:setHideSkillType(hideSkillType)
	self.hideSkillType = hideSkillType

	self:setBool(ClientConst.PrefKey.HideSkillType, hideSkillType)
	pg.global.ui.hudV2:refreshSkillList()
end

function SettingSystem:getHideAllHudArrowType()
	return self.hideAllHudArrowType
end

function SettingSystem:setHideAllHudArrowType(hideType)
	self.hideAllHudArrowType = hideType

	self:setBool(ClientConst.PrefKey.HideAllHudArrowType, hideType)
	pg.global.ui.hatredArrowTip:refreshAllArrowState()
end

function SettingSystem:isEntityCountSettingReady()
	return self.entityCountMin ~= nil and self.entityCountSettingUIDKey == self:getUIDKey()
end

function SettingSystem:initEntityCountSetting()
	if EnableBotTest then
		return
	end

	self.entityCountMax = {}
	self.entityCountMin = {}

	for index, type in pairs(SettingConst.EntityCountLimitType) do
		self.entityCountMax[type] = self:getEntityCountMax(type)
		self.entityCountMin[type] = self:getEntityCountMin(type)

		local count = self:getEntityCount(type)

		pg.game.entityCount:setCountLimit(type, count)
	end

	self.entityCountSettingUIDKey = self:getUIDKey()
end

function SettingSystem:getEntityCountDefault(type, videoQuality)
	return self:getSettingRelationValue("setVideoQuality", videoQuality, ClientConst.SettingFuncType[type]) or 10
end

function SettingSystem:getEntityCount(type, videoQuality)
	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	local defaultValue = self:getEntityCountDefault(type, videoQuality)
	local count = self:getInt(ClientConst.PrefKey[type], defaultValue, videoQuality)

	return math.clamp(count, self.entityCountMin[type], self.entityCountMax[type])
end

function SettingSystem:setEntityCount(type, count, isRelation)
	local videoQuality = self.curVideoQuality or self:getVideoQuality()

	count = math.clamp(count, self.entityCountMin[type], self.entityCountMax[type])

	if isRelation then
		count = self:getInt(ClientConst.PrefKey[type], count, videoQuality)
		count = math.clamp(count, self.entityCountMin[type], self.entityCountMax[type])
	else
		local defaultValue = math.clamp(self:getEntityCountDefault(type, videoQuality), self.entityCountMin[type], self.entityCountMax[type])

		if count == defaultValue then
			self:clearVideoQualitySettingValue(ClientConst.PrefKey[type], videoQuality)
		else
			self:setInt(ClientConst.PrefKey[type], count, videoQuality)
		end
	end

	pg.game.entityCount:setCountLimit(type, count)
end

function SettingSystem:getEntityCountMax(type)
	local countMax = self:getSettingRelationValue("setVideoQuality", Const.VIDEO_QUALITY.TOP, ClientConst.SettingFuncType[type]) or 8

	if self:isMobileRenderPlatform() then
		return math.floor(countMax * 1.5)
	end

	return countMax
end

function SettingSystem:getEntityCountMin(type)
	return self:getSettingRelationValue("setVideoQuality", Const.VIDEO_QUALITY.LOW, ClientConst.SettingFuncType[type]) or 4
end

function SettingSystem:initTeamSpeechSetting()
	return
end

function SettingSystem:setTeamSpeechAutoEnter(autoEnter)
	self:setBool(ClientConst.PrefKey.AutoEnterTeamSpeech, autoEnter)

	if pg.me then
		LuaUIUtils.sendCustomLog(Const.BILogName.TEAM_SPEECH, {
			joinChannelMode = autoEnter and 1 or 2
		})

		if autoEnter and not pg.me:isInSpeechChannel(pg.me.uid) then
			pg.me:operateRtcRoomMember(true)
		end
	end
end

function SettingSystem:getTeamSpeechAutoEnter()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.AutoEnterTeamSpeech) == 1 and true or false
	local autoEnter = self:getBool(ClientConst.PrefKey.AutoEnterTeamSpeech, defaultValue)

	return autoEnter
end

function SettingSystem:setTeamSpeechFreeTalk(enableFreeTalk)
	self:setBool(ClientConst.PrefKey.TeamSpeechSpeakType .. pg.me.uid, enableFreeTalk)
	facade:SendMessageCommand(MessageName.TEAM_SPEECH_SPEAK_TYPE_CHANGE)

	if pg.me and pg.me:isInSpeechChannel(pg.me.uid) then
		pg.global.gmeManager:EnableMic(enableFreeTalk, true)

		if enableFreeTalk then
			pg.global.ui.tips:showTextTip(pg.getGameString("TEAM_SPEECH_ENABLE_FREE_TALK"))
		else
			pg.global.ui.tips:showTextTip(pg.getGameString("TEAM_SPEECH_DISABLE_FREE_TALK"))
		end

		pg.global.ui.tips:refreshHotKeyHint(true)
	end

	if pg.me then
		LuaUIUtils.sendCustomLog(Const.BILogName.TEAM_SPEECH, {
			speakMode = enableFreeTalk and 1 or 2
		})
	end

	pg.global.ui.tips:refreshShortCutKey()
end

function SettingSystem:getTeamSpeechFreeTalk()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.TeamSpeechSpeakType) == 1 and true or false
	local freeTalk = self:getBool(ClientConst.PrefKey.TeamSpeechSpeakType .. pg.me.uid, defaultValue)

	return freeTalk
end

function SettingSystem:setMicVol(volume)
	self:setInt(ClientConst.PrefKey.TeamSpeechMicVol, volume)

	if pg.me and pg.me:isInSpeechChannel(pg.me.uid) then
		pg.global.gmeManager:SetMicVolume(volume)
	end
end

function SettingSystem:getMicVol()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.TeamSpeechMicVol)
	local volume = self:getInt(ClientConst.PrefKey.TeamSpeechMicVol, defaultValue)

	return volume
end

function SettingSystem:setTeamVol(volume)
	self:setInt(ClientConst.PrefKey.TeamSpeechTeamVol, volume)

	if pg.me and pg.me:isInSpeechChannel(pg.me.uid) then
		pg.global.gmeManager:SetSpeakerVolume(volume)
	end
end

function SettingSystem:getTeamVol()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.TeamSpeechTeamVol)
	local volume = self:getInt(ClientConst.PrefKey.TeamSpeechTeamVol, defaultValue)

	return volume
end

function SettingSystem:handleVideoSettingByQuality(videoQuality, isInit)
	self.sceneVideoSettingConfigs = {}
	self.sceneVideoSettingDefaultConfigs = {}

	local defaultConfigs = {}
	local sceneSettingKeys = {}

	for i, config in pairs(VideoSettingData) do
		if i ~= 1 then
			if config.scene and #config.scene > 0 then
				table.insert(self.sceneVideoSettingConfigs, config)

				sceneSettingKeys[config.key] = true
			else
				table.insert(defaultConfigs, config)
				self:applyVideoSettingConfig(config, videoQuality, isInit)
			end
		end
	end

	for _, config in ipairs(defaultConfigs) do
		if sceneSettingKeys[config.key] then
			table.insert(self.sceneVideoSettingDefaultConfigs, config)
		end
	end

	local scene = pg.global.scene.curScene

	self:applySceneVideoSettingConfigs(videoQuality, isInit, scene and scene.sceneId)
end

function SettingSystem:applySceneVideoSettingConfigs(videoQuality, isInit, sceneId, restoreDefaults)
	if not self.sceneVideoSettingConfigs or #self.sceneVideoSettingConfigs == 0 then
		return
	end

	if restoreDefaults then
		for _, config in ipairs(self.sceneVideoSettingDefaultConfigs) do
			self:applyVideoSettingConfig(config, videoQuality, isInit)
		end
	end

	for _, config in ipairs(self.sceneVideoSettingConfigs) do
		if sceneId and table.contains(config.scene, sceneId) then
			self:applyVideoSettingConfig(config, videoQuality, isInit)
		end
	end
end

function SettingSystem:applyVideoSettingConfig(config, videoQuality, isInit)
	if not self:checkPlatform(config) then
		return
	end

	if self:isConsolePlatform() then
		self:applyConsoleVideoSettingConfig(config, videoQuality, isInit)

		return
	end

	local values = config[self.curPlatform]

	if not values then
		return
	end

	local defaultValue = values[videoQuality]

	if config.key == LARGE_SCREEN_MODE_KEY then
		defaultValue = self:getLargeScreenModeAutoValue()
	elseif defaultValue == nil and videoQuality == Const.VIDEO_QUALITY.TOP then
		defaultValue = values[Const.VIDEO_QUALITY.HIGH]
	end

	local value = defaultValue

	if config.key == ClientConst.PrefKey.ResolutionScale then
		value = self:getResolutionScale(defaultValue, videoQuality)
	elseif config.key == LARGE_SCREEN_MODE_KEY then
		value = self:getLargeScreenMode(defaultValue)
	elseif config.isShow == 1 and config.valueType ~= "enum" then
		value = self:getCommonVideoSettingValueInner(config, defaultValue, videoQuality)
	end

	if value ~= nil then
		self:setCommonVideoSettingValueInner(config.key, value, config.valueType, false, isInit, videoQuality)
	end
end

function SettingSystem:applyConsoleVideoSettingConfig(config, videoQuality, isInit)
	local platform, index = self:getVideoSettingPlatformAndIndex(videoQuality)
	local values = config[platform]

	if not values then
		return
	end

	local defaultValue = values[index]
	local value = defaultValue

	if config.isShow == 1 and config.valueType ~= "enum" then
		value = self:getCommonVideoSettingValueInner(config, defaultValue, videoQuality)
	end

	if value ~= nil then
		self:setCommonVideoSettingValueInner(config.key, value, config.valueType, false, isInit)
	end
end

function SettingSystem:checkPlatform(config)
	if config.key == ClientConst.PrefKey.ResolutionScale then
		return self:isMobileRenderPlatform()
	end

	if config.key == LARGE_SCREEN_MODE_KEY then
		return self:isLargeScreenModeAvailable()
	end

	if config.key == "supportDLSS" and not CS.FunPlus.WorldX.Setting.VideoSetting.IsDlssAvailable() then
		return false
	end

	if config.platform == nil then
		return true
	end

	if self.curPlatformId then
		return table.contains(config.platform, self.curPlatformId)
	end

	return false
end

function SettingSystem:getVideoQuality()
	if ClientConfigCloudEnable == "true" then
		return CLOUD_GAME_VIDEO_QUALITY
	end

	if self:isConsolePlatform() then
		return self:deriveConsoleVideoQuality(self:getPreset())
	end

	local videoQuality = self:getInt(ClientConst.PrefKey.VideoQuality, -1)

	if videoQuality < Const.VIDEO_QUALITY.LOW or videoQuality > Const.VIDEO_QUALITY.TOP then
		videoQuality = self:getVideoDefaultQualityNew()
	end

	return videoQuality
end

function SettingSystem:setEntityMinLod(minLod)
	self.curMinLod = minLod
end

function SettingSystem:getEntityMinLod(videoQuality)
	if self.curMinLod then
		return self.curMinLod
	end

	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	return Const.ENTITY_MIN_LOD_BY_VIDEO_QUALITY[videoQuality]
end

function SettingSystem:applyEntityMinLod(entity, videoQuality)
	if not entity then
		return
	end

	if entity.isMainPet or entity.isMainPlayer then
		return
	end

	local shaderView = entity.eModel and entity.eModel.shaderView

	if IsNil(shaderView) then
		return
	end

	local minLod = self:getEntityMinLod(videoQuality)

	if minLod ~= nil then
		shaderView:SetMinLod(minLod)
	end
end

function SettingSystem:refreshEntityMinLod(videoQuality)
	for _, entityType in ipairs(ENTITY_MIN_LOD_TYPES) do
		local entities = EntityManager.getEntitiesByType(entityType)

		if entities then
			for _, entity in pairs(entities) do
				self:applyEntityMinLod(entity, videoQuality)
			end
		end
	end
end

function SettingSystem:setVideoQuality(videoQuality, isInit)
	if pg.global.sdkManager:isDouyinCloudChannel() then
		videoQuality = Const.VIDEO_QUALITY.TOP
		isInit = false
	elseif ClientConfigCloudEnable == "true" then
		videoQuality = CLOUD_GAME_VIDEO_QUALITY
		isInit = false
	end

	self:setInt(ClientConst.PrefKey.VideoQuality, videoQuality)
	CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoQuality(videoQuality)

	self.curVideoQuality = videoQuality

	self:setLuaTickFrameInterval(videoQuality)
	self:handleVideoSettingByQuality(self.curVideoQuality, isInit)

	if not self:isConsolePlatform() then
		self:tryResetResolution(videoQuality)
	end

	self:resetAntialiasingSetting(isInit)
	self:resetFrameGenerationSetting(isInit)
	self:resetEffectLevelSetting()

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(videoQuality)
	elseif self:isConsolePlatform() and ClientConfigCloudEnable ~= "true" then
		self:applyConsoleFixedResolution()
	end

	if self:isConsolePlatform() and ClientConfigCloudEnable ~= "true" then
		self:applyConsoleFramerate()
	end

	if self:isMobileRenderPlatform() then
		self:applyMobileFramerate()
	end

	if ClientConfigCloudEnable == "true" then
		self:applyCloudGameQualityOverrides()
	end

	self:applyDeviceVideoOverrides()
	self:refreshEntityMinLod(videoQuality)

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_SETTING) then
		pg.global.ui.setting:refreshSettingListNoData()
	end

	facade:SendMessageCommand(MessageName.VIDEO_QUALITY_CHANGED, videoQuality)
end

function SettingSystem:tryShowVideoQualityChangeTip(previousVideoQuality)
	self.videoQualityBeforePlayerChange = self.videoQualityBeforePlayerChange or previousVideoQuality

	local lowGroupMaxQuality = Const.VIDEO_QUALITY.MID
	local isLowGroup = lowGroupMaxQuality >= self.curVideoQuality

	if previousVideoQuality <= lowGroupMaxQuality == isLowGroup or lowGroupMaxQuality >= self.videoQualityBeforePlayerChange == isLowGroup then
		return
	end

	pg.global.showConfirmMsgRaw(pg.getGameString("popup_common_tips"), pg.getGameString("VIDEO_QUALITY_CHANGE_TIP"), function()
		self:save()
		appFacade.QuitGame()
	end, false, nil, nil, nil, {
		cancelType = 0,
		okBtnDesc = pg.getGameString("QUIT_GAME_NOW"),
		cancelBtnDesc = pg.getGameString("CONTINUE_GAME")
	})
end

function SettingSystem:getVideoDefaultQualityNew()
	return Const.VIDEO_QUALITY.MID
end

function SettingSystem:getCommonVideoSettingValue(key)
	local id = VideoSettingMap[key]
	local config = VideoSettingData[id]

	if config then
		local videoQuality = config.isShow == 1 and (self.curVideoQuality or self:getVideoQuality()) or nil
		local defaultValue = self:getVideoSettingDefaultValue(key)

		return self:getCommonVideoSettingValueInner(config, defaultValue, videoQuality)
	end
end

function SettingSystem:getCommonVideoSettingValueInner(config, defaultValue, videoQuality)
	if config.key == "animationQuality" then
		return self:getAnimationQuality(defaultValue)
	elseif config.key == ClientConst.PrefKey.ResolutionScale then
		return self:getResolutionScale(defaultValue, videoQuality)
	elseif config.key == LARGE_SCREEN_MODE_KEY then
		return self:getLargeScreenMode(defaultValue)
	end

	if config.valueType == "bool" then
		return self:getBool(config.key, defaultValue, videoQuality)
	elseif config.valueType == "int" then
		return self:getInt(config.key, defaultValue, videoQuality)
	elseif config.valueType == "float" then
		return self:getFloat(config.key, defaultValue, videoQuality)
	elseif config.valueType == "enum" then
		-- block empty
	end
end

function SettingSystem:setCommonVideoSettingValue(key, value)
	local id = VideoSettingMap[key]
	local config = VideoSettingData[id]

	if config then
		local videoQuality = self.curVideoQuality or self:getVideoQuality()
		local defaultValue = self:getVideoSettingDefaultValue(key)

		if defaultValue ~= nil and value == defaultValue then
			self:clearVideoQualitySettingValue(key, videoQuality)
			self:setCommonVideoSettingValueInner(key, value, config.valueType, false, false, videoQuality)
		else
			self:setCommonVideoSettingValueInner(key, value, config.valueType, true, false, videoQuality)
		end
	end
end

function SettingSystem:tryGetLogicValue(key, defaultValue)
	if key == "animationQuality" then
		return self:getAnimationQuality(defaultValue)
	elseif key == "RemoveOverheadPartsPlayer" then
		return self:getOverheadPartDeal(1, key, defaultValue)
	elseif key == "RemoveOverheadPartsOtherPlayer" then
		return self:getOverheadPartDeal(2, key, defaultValue)
	elseif key == "RemoveOverheadPartsPuppet" then
		return self:getOverheadPartDeal(4, key, defaultValue)
	elseif key == "RemoveOverheadPartsUI" then
		return self:getOverheadPartDeal(8, key, defaultValue)
	end

	return false
end

function SettingSystem:trySetLogicValue(key, value, valueType, shouldSave, isInit, videoQuality)
	if key == "animationQuality" then
		self:setAnimationQuality(value, shouldSave, isInit)

		return true
	elseif key == ClientConst.PrefKey.ResolutionScale then
		self:setResolutionScale(value, shouldSave, videoQuality)

		return true
	elseif key == LARGE_SCREEN_MODE_KEY then
		self:setLargeScreenMode(value, shouldSave)

		return true
	elseif key == "RemoveOverheadPartsPlayer" then
		self:setOverheadPartDeal(1, value, shouldSave, isInit)

		return true
	elseif key == "RemoveOverheadPartsOtherPlayer" then
		self:setOverheadPartDeal(2, value, shouldSave, isInit)

		return true
	elseif key == "RemoveOverheadPartsPuppet" then
		self:setOverheadPartDeal(4, value, shouldSave, isInit)

		return true
	elseif key == "RemoveOverheadPartsUI" then
		self:setOverheadPartDeal(8, value, shouldSave, isInit)

		return true
	elseif key == "entityMinLod" then
		self:setEntityMinLod(value)

		return true
	end

	return false
end

function SettingSystem:setCommonVideoSettingValueInner(key, value, valueType, shouldSave, isInit, videoQuality)
	if self:trySetLogicValue(key, value, valueType, shouldSave, isInit, videoQuality) then
		return
	end

	if valueType == "bool" then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueBool(key, value)

		if shouldSave then
			self:setBool(key, value, videoQuality)
		end
	elseif valueType == "int" then
		if key ~= "homePetVisibleCount" then
			CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueInt(key, value)
		end

		if shouldSave then
			self:setInt(key, value, videoQuality)
		end
	elseif valueType == "float" then
		CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueFloat(key, value)

		if shouldSave then
			self:setFloat(key, value, videoQuality)
		end
	elseif valueType == "enum" then
		local data = {}

		for _, param in ipairs(value) do
			table.insert(data, param)
		end

		CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueEnum(key, data)
	end
end

function SettingSystem:resolveVideoSettingOverride(key, requestedValue)
	local gmOverrides = self.gmSpecialVideoSettingOverrides

	if gmOverrides and gmOverrides[key] ~= nil then
		return gmOverrides[key]
	end

	return DeviceVideoOverride.resolve(key, requestedValue, self.curPlatform, CS.UnityEngine.SystemInfo.deviceModel)
end

function SettingSystem:applySpecialVideoSettingValue(key)
	if DeviceVideoOverride.valueTypes[key] ~= "bool" then
		return
	end

	local effectiveValue = self:resolveVideoSettingOverride(key, DeviceVideoOverride.defaults[key])

	CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueBool(key, effectiveValue)
end

function SettingSystem:applyDeviceVideoOverrides()
	for key, _ in pairs(DeviceVideoOverride.defaults) do
		self:applySpecialVideoSettingValue(key)
	end

	if self.curPlatform == "Android" or self.curPlatform == "IOS" or self.curPlatform == "OpenHarmony" then
		local videoSetting = CS.FunPlus.WorldX.Setting.VideoSetting

		videoSetting.SetCameraShowFlagBool("m_EnableMobileHdrRCAS", true, true)
		videoSetting.SetVideoSettingValueFloat("mobileRcasStrength", 0.95)
	end

	self:applyGmXEngineSpatialUpscale()
end

function SettingSystem:refreshDeviceVideoOverrides()
	self:handleVideoSettingByQuality(self:getVideoQuality(), true)
	self:applyDeviceVideoOverrides()
end

function SettingSystem:setGmSpecialVideoSettingValue(key, value)
	if not GM_SPECIAL_VIDEO_SETTING_TYPES[key] then
		return
	end

	self.gmSpecialVideoSettingOverrides = self.gmSpecialVideoSettingOverrides or {}
	self.gmSpecialVideoSettingOverrides[key] = value

	self:applySpecialVideoSettingValue(key)
end

function SettingSystem:getGmSpecialVideoSettingValue(key)
	if not GM_SPECIAL_VIDEO_SETTING_TYPES[key] then
		return false
	end

	return self:resolveVideoSettingOverride(key, DeviceVideoOverride.defaults[key])
end

function SettingSystem:setGmTransparentInOnePassEnabled(enable)
	self:setGmSpecialVideoSettingValue("transparentInOnePass", enable)
end

function SettingSystem:getGmTransparentInOnePassEnabled()
	return self:getGmSpecialVideoSettingValue("transparentInOnePass")
end

function SettingSystem:setGmTransparentInIndependentPassEnabled(enable)
	self:setGmSpecialVideoSettingValue("transparentInIndependentPass", enable)
end

function SettingSystem:getGmTransparentInIndependentPassEnabled()
	return self:getGmSpecialVideoSettingValue("transparentInIndependentPass")
end

function SettingSystem:setGmPostTaa5TapSharpenEnabled(enable)
	self:setGmSpecialVideoSettingValue("postTaa5TapSharpen", enable)
end

function SettingSystem:getGmPostTaa5TapSharpenEnabled()
	return self:getGmSpecialVideoSettingValue("postTaa5TapSharpen")
end

function SettingSystem:applyGmXEngineSpatialUpscale()
	if self.gmXEngineSpatialUpscaleEnabled == nil then
		return
	end

	CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueInt("gmXEngineSpatialUpscaleOverride", self.gmXEngineSpatialUpscaleEnabled and 1 or 0)
end

function SettingSystem:setGmXEngineSpatialUpscaleEnabled(enable)
	self.gmXEngineSpatialUpscaleEnabled = enable == true

	self:applyGmXEngineSpatialUpscale()
end

function SettingSystem:getGmXEngineSpatialUpscaleEnabled()
	if self.gmXEngineSpatialUpscaleEnabled == nil then
		return UNITY_OPENHARMONY == true
	end

	return self.gmXEngineSpatialUpscaleEnabled == true
end

function SettingSystem:setGmOpenHarmonyUpscaleFactor(factor)
	factor = tonumber(factor)

	if factor ~= 0.9 and factor ~= 1.5 and factor ~= 2 then
		return false
	end

	CS.FunPlus.WorldX.Setting.VideoSetting.SetVideoSettingValueFloat("gmXEngineUpscaleFactor", factor)

	return true
end

function SettingSystem:getGmOpenHarmonyUpscaleFactor()
	return tonumber(CS.FunPlus.WorldX.Setting.VideoSetting.GetSettingValue("gmXEngineUpscaleFactor")) or 0.9
end

function SettingSystem:getAnimationQuality(defaultValue)
	if defaultValue == nil then
		defaultValue = self:getVideoSettingDefaultValue("animationQuality")
	end

	return self:getInt(ClientConst.PrefKey.AnimationQuality, defaultValue, self.curVideoQuality or self:getVideoQuality())
end

function SettingSystem:setAnimationQuality(value, shouldSave, deferApply)
	if shouldSave then
		self:setInt(ClientConst.PrefKey.AnimationQuality, value, self.curVideoQuality or self:getVideoQuality())
	end

	self.pendingAnimationQuality = value

	if not deferApply and ClientSettingUtils.apply_animationQuality(value) then
		self.pendingAnimationQuality = nil
	end
end

function SettingSystem:getResolutionScale(defaultValue, videoQuality)
	defaultValue = tonumber(defaultValue) or 1
	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	return self:getInt(ClientConst.PrefKey.ResolutionScale, defaultValue, videoQuality)
end

function SettingSystem:setResolutionScale(value, shouldSave, videoQuality)
	value = tonumber(value)

	if value == nil then
		return
	end

	value = math.floor(value + 0.5)
	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	if shouldSave then
		self:setInt(ClientConst.PrefKey.ResolutionScale, value, videoQuality)
	end

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(videoQuality)
	end
end

function SettingSystem:resetResolutionScale(videoQuality)
	videoQuality = videoQuality or self.curVideoQuality or self:getVideoQuality()

	self:clearVideoQualitySettingValue(ClientConst.PrefKey.ResolutionScale, videoQuality)

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(videoQuality)
	end
end

function SettingSystem:isLargeScreenModeAvailable()
	if self.largeScreenModeAvailable ~= nil then
		return self.largeScreenModeAvailable
	end

	local shortSide = getScreenShortSide()

	self.largeScreenModeAvailable = self:isMobileRenderPlatform() and shortSide >= LARGE_SCREEN_MODE_MIN_SHORT_SIDE

	return self.largeScreenModeAvailable
end

function SettingSystem:onSystemResolutionChanged()
	if not self:isMobileRenderPlatform() then
		return
	end

	local shortSide = getScreenShortSide(true)

	if shortSide <= 0 then
		return
	end

	local wasEnabled = self:getLargeScreenMode()

	self.largeScreenModeAvailable = shortSide >= LARGE_SCREEN_MODE_MIN_SHORT_SIDE
	self.largeScreenModeAutoValue = self.largeScreenModeAvailable

	local videoQuality = self.curVideoQuality or self:getVideoQuality()

	if self:getLargeScreenMode() ~= wasEnabled then
		self:initMobileResolution(videoQuality)
	else
		self:initMobileUIResolution(videoQuality)
	end

	facade:SendMessageCommand(MessageName.SCREEN_RESOLUTION_UPDATE)
end

function SettingSystem:getLargeScreenModeAutoValue()
	if self.largeScreenModeAutoValue ~= nil then
		return self.largeScreenModeAutoValue
	end

	local value = self:isLargeScreenModeAvailable()

	self.largeScreenModeAutoValue = value

	return value
end

function SettingSystem:getLargeScreenMode(defaultValue)
	if not self:isLargeScreenModeAvailable() then
		return false
	end

	if defaultValue == nil then
		defaultValue = self:getLargeScreenModeAutoValue()
	end

	defaultValue = ToBool(defaultValue)

	if self.largeScreenModeUserModified == nil then
		self.largeScreenModeUserModified = self:getBool(ClientConst.PrefKey.LargeScreenModeUserModified, false)

		if self.largeScreenModeUserModified then
			self.largeScreenModeValue = self:getBool(LARGE_SCREEN_MODE_KEY, defaultValue)
		end
	end

	if self.largeScreenModeUserModified then
		return self.largeScreenModeValue
	end

	return defaultValue
end

function SettingSystem:setLargeScreenMode(value, shouldSave)
	if not self:isLargeScreenModeAvailable() then
		return
	end

	value = ToBool(value)
	self.largeScreenModeValue = value

	if shouldSave then
		self:setBool(LARGE_SCREEN_MODE_KEY, value)
		self:setBool(ClientConst.PrefKey.LargeScreenModeUserModified, true)

		self.largeScreenModeUserModified = true

		if self:isMobileRenderPlatform() then
			self:initMobileResolution(self.curVideoQuality or self:getVideoQuality())
		end
	end
end

function SettingSystem:resetLargeScreenMode()
	pg.global.prefsCacheUtils:deleteKey(self:getUIDKey() .. ClientConst.PrefKey.LargeScreenModeUserModified)

	self.largeScreenModeUserModified = false
	self.largeScreenModeValue = nil
	self.largeScreenModeAutoValue = nil

	if self:isMobileRenderPlatform() then
		self:initMobileResolution(self.curVideoQuality or self:getVideoQuality())
	end
end

function SettingSystem:getOverheadPartDeal(idx, key, defaultValue)
	local v = self:getInt(ClientConst.PrefKey.OverheadPartDeal, 0)

	if v == 0 then
		return self:getVideoSettingDefaultValue(key)
	end

	return bit.band(v, idx) == idx
end

function SettingSystem:setOverheadPartDeal(idx, value, shouldSave, deferApply)
	local v = self:getInt(ClientConst.PrefKey.OverheadPartDeal, 0)

	v = bit.bor(v, idx)

	if not value then
		v = v - idx
	end

	self:setInt(ClientConst.PrefKey.OverheadPartDeal, v)
	CS.FunPlus.WorldX.Manager.EntityManager.RefreshOverheadPartDeal(v)
end

function SettingSystem:getVideoSettingDefaultValue(key)
	local id = VideoSettingMap[key]
	local videoQuality = self.curVideoQuality or self:getVideoQuality()

	if key == LARGE_SCREEN_MODE_KEY then
		return self:getLargeScreenModeAutoValue()
	end

	if self:isConsolePlatform() then
		return self:getConsoleVideoSettingDefaultValue(key, videoQuality)
	end

	if id and VideoSettingData[id] then
		local platform = self.curPlatform

		if key == "homePetVisibleCount" and platform == "Steam" then
			platform = "Windows"
		end

		local values = VideoSettingData[id][platform]

		if values then
			local defaultValue = values[videoQuality]

			if defaultValue == nil and videoQuality == Const.VIDEO_QUALITY.TOP then
				defaultValue = values[Const.VIDEO_QUALITY.HIGH]
			end

			return defaultValue
		end
	end
end

function SettingSystem:getConsoleVideoSettingDefaultValue(key, videoQuality)
	local id = VideoSettingMap[key]

	if id and VideoSettingData[id] then
		local pKey, idx = self:getVideoSettingPlatformAndIndex(videoQuality)
		local values = VideoSettingData[id][pKey]

		if values then
			return values[idx]
		end
	end
end

function SettingSystem:setCatchAbsorbSpeed(speed, key)
	self:setInt(ClientConst.PrefKey["CatchAbsorbSpeed_" .. key], speed)

	if pg.game.camera.playerCameraMode.catchCamera then
		pg.game.camera.playerCameraMode.catchCamera:onInputDeviceChange()
	end
end

function SettingSystem:getCatchAbsorbSpeed(key)
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType["CatchAbsorbSpeed_" .. key])
	local speed = self:getInt(ClientConst.PrefKey["CatchAbsorbSpeed_" .. key], defaultValue)

	return math.clamp(speed, 0, 5)
end

function SettingSystem:setCatchDampingRate(rate, key)
	self:setInt(ClientConst.PrefKey["CatchDampingRate_" .. key], rate)

	if pg.game.camera.playerCameraMode.catchCamera then
		pg.game.camera.playerCameraMode.catchCamera:onInputDeviceChange()
	end
end

function SettingSystem:getCatchDampingRate(key)
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType["CatchDampingRate_" .. key])
	local rate = self:getInt(ClientConst.PrefKey["CatchDampingRate_" .. key], defaultValue)

	return math.clamp(rate, 0, 5)
end

function SettingSystem:getRealSettingValue(key)
	return CS.FunPlus.WorldX.Setting.VideoSetting.GetSettingValue(key)
end

function SettingSystem:checkNeedGetVideoLevelFromServer()
	local videoQuality = self:getInt(ClientConst.PrefKey.VideoQualityRecommend, -1)

	return videoQuality == -1
end

function SettingSystem:getVideoLevelFromServer(isInit, onlyUpdateRecommendation)
	local deviceModel = CS.UnityEngine.SystemInfo.deviceModel
	local cpu = CS.UnityEngine.SystemInfo.processorType
	local gpu = CS.UnityEngine.SystemInfo.graphicsDeviceName
	local platform = self:isMobileRenderPlatform() and Const.ClientPerformancePlatform.Mobile or Const.ClientPerformancePlatform.PC

	isInit = isInit or false
	onlyUpdateRecommendation = onlyUpdateRecommendation == true

	local requestUIDKey = self:getUIDKey()
	local body = json.encode({
		model = deviceModel,
		cpu = cpu,
		gpu = gpu,
		platform = platform
	})
	local isCn = ClientConfigAppCountry == "cn"
	local host

	if ClientConfigEnvType <= 0 then
		host = isCn and PERFORMANCE_QUERY_STAGE_HOST_CN or PERFORMANCE_QUERY_STAGE_HOST
	else
		host = isCn and PERFORMANCE_QUERY_HOST_CN or PERFORMANCE_QUERY_HOST
	end

	local request = HttpRequest(host, nil, HttpRequest.Method.POST, PERFORMANCE_QUERY_PATH, PERFORMANCE_QUERY_HEADERS, body, true)
	local biQuery

	pcall(function()
		local login = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_LOGIN)

		if not FREE_WALK and (login and login:checkUIVisible() or pg.game.gameState == ClientConst.GS_START and not pg.global.sdkManager:getIsFeedScene()) then
			biQuery = pg.global.sdkManager:beginLoadingStep("login_performance_query", {
				source = "lua_performance",
				host = host,
				resource_path = PERFORMANCE_QUERY_PATH,
				timeout_ms = PERFORMANCE_QUERY_TIMEOUT_MS,
				is_init = isInit,
				only_update_recommendation = onlyUpdateRecommendation,
				platform = platform
			})
		end
	end)
	HttpClientProxy():httpRequest(request, PERFORMANCE_QUERY_TIMEOUT_MS, function(reply)
		self:_queryPerformanceCallback(isInit, requestUIDKey, onlyUpdateRecommendation, reply, biQuery)
	end, false)
end

function SettingSystem:_queryPerformanceCallback(isinit, requestUIDKey, onlyUpdateRecommendation, reply, biQuery)
	if requestUIDKey ~= self:getUIDKey() then
		if biQuery then
			pg.global.sdkManager:finishLoadingStep(biQuery, "skipped", {
				reason = "account_changed"
			})
		end

		return
	end

	local resp = {}
	local biReason, biError
	local httpStatus = tonumber(reply and reply.header and reply.header.HTTP_STATUS)
	local isHttpSuccess = reply and reply.err == 0 and (httpStatus == nil or httpStatus >= 200 and httpStatus < 300)

	if isHttpSuccess then
		local decodeSuccess, response = pcall(json.decode, reply.body)

		if decodeSuccess and type(response) == "table" and tonumber(response.code) == 200 and type(response.data) == "table" then
			resp = response.data
		else
			local responseCode = type(response) == "table" and response.code or nil

			biReason = not decodeSuccess and "json_parse_error" or type(response) ~= "table" and "invalid_response" or tonumber(responseCode) ~= 200 and "service_error" or "invalid_data"
			biError = not decodeSuccess and response or responseCode

			logger:warn("query performance response invalid, httpStatus=%s, code=%s", tostring(httpStatus), tostring(responseCode))
		end
	else
		biReason = not reply and "empty_reply" or reply.err ~= 0 and "network_error" or "http_error"
		biError = reply and reply.err ~= 0 and reply.err or httpStatus

		logger:warn("query performance request failed, err=%s, httpStatus=%s", tostring(reply and reply.err), tostring(httpStatus))
	end

	local recommendedDeviceLevel = Const.ClientPerformanceLevelDefault
	local responseLevel = tonumber(resp.level)
	local responseScore = tonumber(resp.score)

	if resp.flag ~= true or not responseLevel or responseLevel < Const.VIDEO_QUALITY.LOW or responseLevel > Const.VIDEO_QUALITY.TOP or responseLevel % 1 ~= 0 then
		if biQuery then
			pg.global.sdkManager:finishLoadingStep(biQuery, "failed", {
				reason = biReason or resp.flag ~= true and "invalid_flag" or not responseLevel and "missing_level" or "invalid_level",
				error_code = biError,
				http_status = httpStatus
			})
		end

		return
	end

	if biQuery then
		pg.global.sdkManager:finishLoadingStep(biQuery, "success", {
			http_status = httpStatus,
			level = responseLevel,
			score = responseScore,
			has_score = responseScore ~= nil
		})
	end

	recommendedDeviceLevel = responseLevel

	if ClientConfigCloudEnable == "true" then
		self:setInt(ClientConst.PrefKey.VideoQualityRecommend, recommendedDeviceLevel)

		if responseScore then
			self:setInt(ClientConst.PrefKey.VideoQualityScore, math.floor(responseScore))
		end

		local biQuality

		pcall(function()
			local login = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_LOGIN)

			if not FREE_WALK and (login and login:checkUIVisible() or pg.game.gameState == ClientConst.GS_START and not pg.global.sdkManager:getIsFeedScene()) then
				biQuality = pg.global.sdkManager:beginLoadingStep("login_quality_apply", {
					is_init = false,
					source = "cloud_recommendation",
					old_quality = self.curVideoQuality,
					requested_quality = CLOUD_GAME_VIDEO_QUALITY
				})
			end
		end)
		self:applyCloudGamePerformanceSettings()

		if biQuality then
			pg.global.sdkManager:finishLoadingStep(biQuality, "success", {
				actual_quality = self.curVideoQuality
			})
		end

		return
	end

	if self:isConsolePlatform() then
		self:setInt(ClientConst.PrefKey.VideoQualityRecommend, self:getVideoQuality())

		return
	end

	self:setInt(ClientConst.PrefKey.VideoQualityRecommend, recommendedDeviceLevel)

	if responseScore then
		self:setInt(ClientConst.PrefKey.VideoQualityScore, math.floor(responseScore))
		self:tryShowForbidden(biQuery)
		self:tryShowMobileVideoQualityTip()
	end

	if onlyUpdateRecommendation then
		return
	end

	local biQuality

	pcall(function()
		local login = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_LOGIN)

		if not FREE_WALK and (login and login:checkUIVisible() or pg.game.gameState == ClientConst.GS_START and not pg.global.sdkManager:getIsFeedScene()) then
			biQuality = pg.global.sdkManager:beginLoadingStep("login_quality_apply", {
				source = "recommendation",
				old_quality = self.curVideoQuality,
				requested_quality = recommendedDeviceLevel,
				is_init = isinit == true
			})
		end
	end)
	self:setVideoQuality(recommendedDeviceLevel, isinit)

	if biQuality then
		pg.global.sdkManager:finishLoadingStep(biQuality, "success", {
			actual_quality = self.curVideoQuality
		})
	end

	if pg.me then
		self:applyPlayerVideoQualityRelation(recommendedDeviceLevel)
	end
end

function SettingSystem:getVideoQualityRecommend()
	return pg.game.setting:getInt(ClientConst.PrefKey.VideoQualityRecommend, -1)
end

function SettingSystem:gotoPC()
	local isCn = ClientConfigAppCountry == "cn"

	if isCn then
		pg.global.sdkManager:openUrl("settingSystem", "gotoPC", "https://yimo.com/")
	else
		pg.global.sdkManager:openUrl("settingSystem", "gotoPC", "https://www.aniimo.com/")
	end
end

function SettingSystem:gotoCloud()
	if self.curPlatform == "IOS" and not string.isNilOrEmpty(SysConfigData.IOSCloudUrl) then
		pg.global.sdkManager:openUrl("settingSystem", "IOSCloud", SysConfigData.IOSCloudUrl)
	elseif self.curPlatform == "Android" and not string.isNilOrEmpty(SysConfigData.AndroidCloudUrl) then
		pg.global.sdkManager:openUrl("settingSystem", "AndroidCloud", SysConfigData.AndroidCloudUrl)
	end
end

function SettingSystem:tryShowForbidden(originToken)
	if not self:isMobileRenderPlatform() then
		return
	end

	local score = self:getInt(ClientConst.PrefKey.VideoQualityScore, -1)

	if score == -1 then
		return
	end

	local isForbidden = score < SysConfigData.ClientPerformanceLevelScoreForbidden

	pg.global.sdkManager:reportLoadingStep("login_device_check", isForbidden and "blocked" or "success", {
		reason = isForbidden and "device_forbidden" or "",
		score = score,
		forbidden_threshold = SysConfigData.ClientPerformanceLevelScoreForbidden,
		low_threshold = SysConfigData.ClientPerformanceLevelLowScoreLimit
	}, originToken)

	if isForbidden then
		pg.global.sdkManager:reportLoadingStep("login_device_dialog", "", {
			dialog = "forbidden",
			action = "show_requested",
			score = score
		}, originToken)

		local isCn = ClientConfigAppCountry == "cn"
		local title = pg.getGameString("popup_common_tips")
		local desc = pg.getGameString("popup_mobile_lowspec_content_new")

		if isCn then
			pg.global.showConfirmMsgRaw(title, desc, function()
				pg.global.sdkManager:reportLoadingStep("login_device_dialog", "", {
					dialog = "forbidden",
					action = "cloud_then_exit",
					score = score
				}, originToken)
				self:gotoCloud()
				appFacade.QuitGame()
			end, false, function()
				pg.global.sdkManager:reportLoadingStep("login_device_dialog", "", {
					dialog = "forbidden",
					action = "exit",
					score = score
				}, originToken)
				appFacade.QuitGame()
			end, nil, nil, {
				needPetIcon = true,
				blockNextTip = true,
				okBtnDesc = pg.getGameString("popup_mobile_lowspec_cloud_new"),
				cancelBtnDesc = pg.getGameString("popup_common_never_new")
			})
		else
			pg.global.showConfirmMsgRaw(title, desc, function()
				pg.global.sdkManager:reportLoadingStep("login_device_dialog", "", {
					dialog = "forbidden",
					action = "exit",
					score = score
				}, originToken)
				appFacade.QuitGame()
			end, true, nil, nil, nil, {
				needPetIcon = true,
				okBtnType = 1,
				blockNextTip = true,
				okBtnDesc = pg.getGameString("popup_common_never_new")
			})
		end
	end
end

function SettingSystem:tryShowMobileVideoQualityTip()
	if not self:isMobileRenderPlatform() then
		return
	end

	local disable = self:getBool(ClientConst.PrefKey.DisableVideoQualityTip, false)

	if disable then
		return
	end

	local score = self:getInt(ClientConst.PrefKey.VideoQualityScore, -1)

	if score == -1 then
		return
	end

	local tooLow = score < SysConfigData.ClientPerformanceLevelLowScoreLimit and score >= SysConfigData.ClientPerformanceLevelScoreForbidden
	local lastTipTime = self:getInt(ClientConst.PrefKey.VideoQualityTipTime, -1)

	if tooLow then
		local day = os.date("*t").day

		if lastTipTime ~= day then
			self:setInt(ClientConst.PrefKey.VideoQualityTipTime, day)

			local title = pg.getGameString("popup_common_tips")
			local desc = pg.getGameString("popup_pc_lowspec_content_new")
			local isCn = ClientConfigAppCountry == "cn"

			if isCn then
				pg.global.showConfirmMsgRaw(title, desc, function()
					self:gotoCloud()
				end, false, function()
					return
				end, nil, nil, {
					hint = true,
					cancelType = 0,
					needPetIcon = true,
					okBtnType = 0,
					hintDesc = pg.getGameString("DISABLE_TIP"),
					okBtnDesc = pg.getGameString("popup_mobile_lowspec_cloud_new"),
					cancelBtnDesc = pg.getGameString("popup_common_continue_new"),
					hintCb = function(isSelected)
						self:setBool(ClientConst.PrefKey.DisableVideoQualityTip, isSelected)
					end
				})
			else
				pg.global.showConfirmMsgRaw(title, desc, function()
					return
				end, false, function()
					appFacade.QuitGame()
				end, nil, nil, {
					hint = true,
					cancelType = 1,
					needPetIcon = true,
					okBtnType = 0,
					hintDesc = pg.getGameString("DISABLE_TIP"),
					okBtnDesc = pg.getGameString("popup_common_continue_new"),
					cancelBtnDesc = pg.getGameString("popup_common_never_new"),
					hintCb = function(isSelected)
						self:setBool(ClientConst.PrefKey.DisableVideoQualityTip, isSelected)
					end
				})
			end
		end
	end
end

function SettingSystem:_refreshVideoVolume()
	CS.com.vasd.pandora.PVideoController.SetVolume(pg.game.setting:getVolume(AudioConst.VolumeType.All) * pg.game.setting:getVolume(AudioConst.VolumeType.BGM) * 0.01)
end

function SettingSystem:getMobileResolutionScale()
	local defaultValue = self:getVideoSettingDefaultValue(ClientConst.PrefKey.ResolutionScale) or self:getDefaultSettingValue(ClientConst.SettingFuncType.ResolutionScale) or 1
	local videoQuality = self.curVideoQuality or self:getVideoQuality()
	local value = self:getResolutionScale(defaultValue, videoQuality)
	local scale = Const.MOBILE_RESOLUTION_SCALE[value] or value

	scale = tonumber(scale) or 1

	if scale <= 0 then
		scale = 1
	end

	return scale, value
end

function SettingSystem:getMobileResolutionHeight(videoQuality)
	local baseHeightList = self:getLargeScreenMode() and Const.MOBILE_LARGE_SCREEN_VIDEO_QUALITY_BASE_HEIGHT or Const.MOBILE_VIDEO_QUALITY_BASE_HEIGHT
	local baseHeight = baseHeightList[videoQuality] or baseHeightList[Const.VIDEO_QUALITY.MID]
	local scale, scaleValue = self:getMobileResolutionScale()
	local useTop60FpsTaaSceneScale = self:getTargetFramerate() == 60 and self:getAntialiasing() == "TemporalAntialiasing" and videoQuality == Const.VIDEO_QUALITY.TOP

	if useTop60FpsTaaSceneScale then
		scale = scale * 0.9
	end

	local height = math.floor(baseHeight * scale + 0.5)

	return height, baseHeight, scaleValue, scale
end

function SettingSystem:getMobileUIResolutionHeight(videoQuality)
	local baseHeightList = self:getLargeScreenMode() and Const.MOBILE_LARGE_SCREEN_UI_VIDEO_QUALITY_BASE_HEIGHT or Const.MOBILE_UI_VIDEO_QUALITY_BASE_HEIGHT
	local baseHeight = baseHeightList[videoQuality] or baseHeightList[Const.VIDEO_QUALITY.MID]
	local scale, scaleValue = self:getMobileResolutionScale()
	local height = math.floor(baseHeight * scale + 0.5)

	return height, baseHeight, scaleValue, scale
end

function SettingSystem:initMobileUIResolution(videoQuality)
	local videoSetting = CS.FunPlus.WorldX.Setting.VideoSetting

	if UNITY_ANDROID and not UNITY_EDITOR then
		local display = CS.UnityEngine.Display.main
		local width, height = display.systemWidth, display.systemHeight

		if width > 0 and height > 0 then
			videoSetting.DisableUIScale(width < height)
		end
	end

	local height = self:getMobileUIResolutionHeight(videoQuality)

	videoSetting.SetUIFixedHeight(true, height)
end

function SettingSystem:initMobileResolution(videoQuality)
	self:initMobileUIResolution(videoQuality)

	if self.gmLowResolutionEnabled then
		self:applyGmLowResolution()

		return
	end

	local height, _, _, _ = self:getMobileResolutionHeight(videoQuality)

	CS.FunPlus.WorldX.Setting.VideoSetting.SetMobileResolution(height)
end

function SettingSystem:getUISceneResolutionHeight(isHighQuality)
	if self:isMobileRenderPlatform() then
		local videoQuality = self:getVideoQuality()
		local height, _, _, _ = self:getMobileResolutionHeight(videoQuality)
		local scale = 1

		if isHighQuality then
			scale = 1.2
		end

		return height * scale
	end

	return 0
end

function SettingSystem:setResourceQuality(value)
	self:setInt(ClientConst.PrefKey.ResourceQuality, value)
end

function SettingSystem:getResourceQuality()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.ResourceQuality)
	local quality = self:getInt(ClientConst.PrefKey.ResourceQuality, defaultValue)

	return quality
end

function SettingSystem:getIsShowResist()
	local defaultValue = self:getDefaultSettingValue(ClientConst.SettingFuncType.IsShowResist)
	local isShowResist = self:getInt(ClientConst.PrefKey.IsShowResist, defaultValue)

	return ToBool(isShowResist)
end

function SettingSystem:setIsShowResist(value)
	self:setInt(ClientConst.PrefKey.IsShowResist, value)
end

function SettingSystem:needShowIntel13or14GenCPUWarning()
	local isDisabled = self:getBool(ClientConst.PrefKey.DisableIntel13or14GenCPUWarning, false)

	return not isDisabled and self:isIntel13or14GenCPU()
end

function SettingSystem:isIntel13or14GenCPU()
	local cpuName = CS.UnityEngine.SystemInfo.processorType

	if string.find(cpuName, "i5%-13%d") or string.find(cpuName, "i5%-14%d") or string.find(cpuName, "i7%-13%d") or string.find(cpuName, "i7%-14%d") or string.find(cpuName, "i9%-13%d") or string.find(cpuName, "i9%-14%d") then
		return true
	end

	return false
end

function SettingSystem:disableIntel13or14GenCPUWarning(isSelected)
	self:setBool(ClientConst.PrefKey.DisableIntel13or14GenCPUWarning, isSelected)
end

function SettingSystem:getBloodType()
	local cached = self.bloodTypeCache

	if cached ~= nil then
		return cached
	end

	local defaultValue = ClientSettingUtils.getDefaultSettingValue(ClientConst.SettingFuncType.BloodType)
	local isSimple = self:getInt(ClientConst.SettingFuncType.BloodType, defaultValue)

	self.bloodTypeCache = isSimple

	return isSimple
end

function SettingSystem:setBloodType(value)
	self:setInt(ClientConst.SettingFuncType.BloodType, value)

	self.bloodTypeCache = value
end

local gyroSensitivityKeys = {
	"PS5FlightGyroWheelSensitivity",
	"PS5FlightGyroPlaneSensitivity"
}

local function gyroHasOption(info, value)
	if not info or type(value) ~= "number" then
		return false
	end

	for _, v in ipairs(info.widgetParam) do
		if v == value then
			return true
		end
	end

	return false
end

local function readGyroInt(self, key, kind)
	local info = ClientSettingUtils.getPS5FlightGyroSetting(kind)

	if not info then
		return 0
	end

	local v = self:getInt(key, info.widgetDefaultValue)

	return gyroHasOption(info, v) and v or info.widgetDefaultValue
end

local function setGyroInt(self, key, kind, value)
	if not gyroHasOption(ClientSettingUtils.getPS5FlightGyroSetting(kind), value) then
		return false
	end

	self:setInt(key, value)

	return true
end

function SettingSystem:getPS5FlightGyroMode()
	return readGyroInt(self, "PS5FlightGyroMode", "flightGyroMode")
end

function SettingSystem:setPS5FlightGyroMode(value)
	local old = self:getPS5FlightGyroMode()

	if not setGyroInt(self, "PS5FlightGyroMode", "flightGyroMode", value) then
		return false
	end

	if old ~= value then
		if value ~= 0 then
			self:requestPS5FlightGyroCalibration()
		end

		local tips = pg.global and pg.global.ui and pg.global.ui.tips

		if tips then
			tips:refreshShortCutKey(true)
		end
	end

	return true
end

function SettingSystem:getPS5FlightGyroEnabled()
	return self:getPS5FlightGyroMode() ~= 0
end

function SettingSystem:getPS5FlightGyroTurnSensitivity()
	local info = ClientSettingUtils.getPS5FlightGyroSetting("flightGyroSensitivity")

	if not info then
		return 0
	end

	local key = gyroSensitivityKeys[self:getPS5FlightGyroMode()]

	if not key then
		return info.widgetDefaultValue
	end

	local value = self:getFloat(key, info.widgetDefaultValue)

	return gyroHasOption(info, value) and value or info.widgetDefaultValue
end

SettingSystem.getPS5FlightGyroVerticalSensitivity = SettingSystem.getPS5FlightGyroTurnSensitivity

function SettingSystem:setPS5FlightGyroSensitivity(value)
	local key = gyroSensitivityKeys[self:getPS5FlightGyroMode()]

	if not key or not gyroHasOption(ClientSettingUtils.getPS5FlightGyroSetting("flightGyroSensitivity"), value) then
		return false
	end

	self:setFloat(key, value)

	return true
end

function SettingSystem:getPS5FlightGyroInvertTurn()
	return readGyroInt(self, "PS5FlightGyroInvertTurn", "flightGyroInvertTurn") == 1
end

function SettingSystem:setPS5FlightGyroInvertTurn(value)
	return setGyroInt(self, "PS5FlightGyroInvertTurn", "flightGyroInvertTurn", value)
end

function SettingSystem:getPS5FlightGyroInvertPitch()
	return readGyroInt(self, "PS5FlightGyroInvertPitchV2", "flightGyroInvertPitch") == 1
end

function SettingSystem:setPS5FlightGyroInvertPitch(value)
	return setGyroInt(self, "PS5FlightGyroInvertPitchV2", "flightGyroInvertPitch", value)
end

function SettingSystem:getPS5FlightGyroUnavailableText()
	local text = require("Data.setting_selector_text_data")[112]

	return text and pg.getLocalizationText(text.name) or nil
end

function SettingSystem:getPS5FlightGyroCalibrationRevision()
	return self.ps5FlightGyroCalibrationRevision or 0
end

local gyroGripPref = UNITY_EDITOR and "PS5FlightEditorComfortGripV1" or "PS5FlightComfortGripV1"

function SettingSystem:requestPS5FlightGyroCalibration(rememberGrip)
	local revision = self:getPS5FlightGyroCalibrationRevision() + 1

	self.ps5FlightGyroCalibrationRevision = revision
	self.ps5GripRequestedRevision = rememberGrip and revision or nil
	self.ps5GripRequestedUser = rememberGrip and self:getUIDKey() or nil
end

function SettingSystem:takePS5FlightGripPreference(revision, allowCapture)
	if revision ~= self:getPS5FlightGyroCalibrationRevision() then
		return self:getString(gyroGripPref, "")
	end

	local capture = allowCapture and revision == self.ps5GripRequestedRevision and self:getUIDKey() == self.ps5GripRequestedUser

	self.ps5GripRequestedRevision, self.ps5GripRequestedUser = nil

	if capture then
		return "capture"
	end

	return self:getString(gyroGripPref, "")
end

function SettingSystem:cancelPS5FlightGripRequest()
	self.ps5GripRequestedRevision, self.ps5GripRequestedUser = nil
end

function SettingSystem:savePS5FlightComfortGrip(value)
	self:setStringImmediately(gyroGripPref, value)
end

return SettingSystem
