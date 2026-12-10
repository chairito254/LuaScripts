-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\ClientSwitch.lua

local isPublish = not _G_IsDebugMode
local ClientSwitch = {
	EnableWorldRaceMultiDistance = false,
	EnableMobileSkillBtnClickVer = true,
	EnableArrowTip3DSpaceMode = false,
	EnableHitPresentationFrameLimit = true,
	EnableEffectMpeLodDown = true,
	OnlyDrawLatestAttackBox = false,
	EnableDrawAbilityGizmo = false,
	EnableLuaJit = true,
	EnableCrashSightExceptionCustomLog = true,
	EnableDebugAoi = false,
	ChemElementDebug = false,
	ClientMsCallRateLimitBurstCapacity = 60,
	ClientMsCallRateLimitMaxCount = 20,
	ClientMsCallRateLimitWindowMs = 1000,
	ClientMsCallRateLimitEnable = true,
	EnableInteractionControlEntOptimize = true,
	EnableConfirmReTriggerEvent = false,
	ClosePopupInfoTip = false,
	OpenCreateUserProcess = true,
	EnableUserNameDebugLogin = false,
	TriggerDebugLog = false,
	EnableRendererBatch = true,
	EnableQuestNotice = true,
	GmCameraMaxZoomIndex = 20,
	EnableGmCameraMaxZoomIndex = false,
	GmCameraDistanceScale = 0.8,
	EnableGmCameraDistanceScale = false,
	EnablePlayerInfo = false,
	NvidiaVoiceTest = false,
	EnableGMESDK = true,
	EnableBigBallEntityLoadCenter = true,
	ClientEnableDebugLog = _G_IsDebugMode and true
}

return ClientSwitch
