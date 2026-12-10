-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\RazerWyvrnUtils.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("RazerWyvrnUtils")
local json = require("json")
local RazerWyvrnBridge = CS.FunPlus.WorldX.SDK.RazerWyvrnBridge
local ClientUtils = require("Utils.ClientUtils")
local RazerWyvrnUtils = {
	isInit = false
}

RazerWyvrnUtils.EventType = {
	Catch_Switch_NormalBall = 39,
	Catch_Off = 38,
	Catch_On = 37,
	Switch_Pet = 36,
	Connect_Off = 35,
	Connect_On = 34,
	Surf_Off = 33,
	Surf_On = 32,
	SpeedBurst_Off = 31,
	SpeedBurst_On = 30,
	Fly_Off = 29,
	Fly_On = 28,
	Swim_Off = 27,
	Swim_On = 26,
	Jump = 25,
	Dash = 24,
	Combat_Debuff_Lockdown = 23,
	Combat_Debuff_Confused = 22,
	Combat_Debuff_Charm = 21,
	Combat_Debuff_Paralysis = 20,
	Combat_Debuff_Silence = 19,
	Combat_Debuff_Sleep = 18,
	Combat_Debuff_Freeze = 17,
	Combat_Debuff_Stun = 16,
	Combat_Hit_Fly = 15,
	Combat_Hit_H = 14,
	Combat_Revive = 13,
	Combat_Team_Die = 12,
	Combat_Pet_Die = 11,
	Combat_Break_Self = 10,
	Combat_Break_Enemy_Boss = 9,
	Combat_Break_Enemy_Normal = 8,
	Combat_Off = 7,
	Combat_On = 6,
	Combat_ExSkill = 5,
	Combat_Skill = 4,
	Combat_Attack = 3,
	System_LoginUI_Off = 2,
	System_LoginUI_On = 1,
	Combat_Skill_Off = 52,
	Combat_Skill_On = 51,
	Catch_Success_RainbowPet = 50,
	Catch_Success_ShinyPet = 49,
	Catch_Success_DarkPet = 48,
	Catch_Success_Pet = 47,
	Catch_Stick_BigBall = 46,
	Catch_Hit_PaidBall = 45,
	Catch_Hit_NormalBall = 44,
	Catch_Throw_BigBall = 43,
	Catch_Throw_PaidBall = 42,
	Catch_Throw_NormalBall = 41,
	Catch_Switch_PaidBall = 40
}

function RazerWyvrnUtils.checkSDKEnabled()
	if not UNITY_STANDALONE then
		return false
	end

	if not ENABLE_RAZER_WYVRN_SDK then
		return false
	end

	if not RazerWyvrnBridge then
		logger:warn("[RazerWyvrn] RazerWyvrnBridge不存在，跳过雷蛇SDK调用")

		return false
	end

	return true
end

function RazerWyvrnUtils.init()
	if not RazerWyvrnUtils.checkSDKEnabled() then
		return
	end

	local sdkEnabled = ClientUtils.checkModuleGrayEnabled("RazerWyvrnSdk")

	if not sdkEnabled then
		logger:warn("[RazerWyvrn] 雷蛇SDK未启用，跳过雷蛇SDK调用")

		RazerWyvrnUtils.isInit = false

		return false
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[RazerWyvrn] 初始化雷蛇SDK")
	end

	RazerWyvrnUtils.isInit = RazerWyvrnBridge.Init()
end

function RazerWyvrnUtils.SetEventName(eventName)
	if not RazerWyvrnUtils.checkSDKEnabled() then
		return
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[RazerWyvrn] SetEventName：%s", eventName)
	end

	return RazerWyvrnBridge.SetEventName(eventName)
end

function RazerWyvrnUtils.triggerEvent(typeId, postfix)
	if not RazerWyvrnUtils.checkSDKEnabled() then
		return
	end

	if not RazerWyvrnUtils.isInit then
		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("[RazerWyvrn] SDK未初始化")
		end

		return
	end

	if postfix == nil or postfix < 0 then
		return RazerWyvrnBridge.TriggerEvent(typeId)
	end

	return RazerWyvrnBridge.TriggerEvent(typeId, postfix)
end

function RazerWyvrnUtils.UnInit()
	if not RazerWyvrnUtils.checkSDKEnabled() then
		return
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[RazerWyvrn] 卸载雷蛇SDK")
	end

	RazerWyvrnBridge.UnInit()

	RazerWyvrnUtils.isInit = false
end

return RazerWyvrnUtils
