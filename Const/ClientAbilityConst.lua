-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\ClientAbilityConst.lua

local AbilityConst = require("Common.Const.AbilityConst")
local Const = require("Common.Const.Const")
local ClientAbilityConst = {}

ClientAbilityConst.HIT_ACTION_FRAME_LIMIT = {
	[Const.VIDEO_QUALITY.LOW] = 1,
	[Const.VIDEO_QUALITY.MID] = 1,
	[Const.VIDEO_QUALITY.HIGH] = 2,
	[Const.VIDEO_QUALITY.TOP] = -1
}
ClientAbilityConst.HIT_ACTION_KIND = {
	MODEL_SHAKE = 5,
	HIT_SHAKE = 4,
	HIT_SOUND = 3,
	HIT_ANIM = 2,
	BUNDLE = 1
}
ClientAbilityConst.HIT_ACTION_PRIORITY = {
	PAWN = 1,
	OTHER = 5,
	BOSS = 4,
	TARGET_MAIN = 3,
	MAIN_SIDE = 2
}
ClientAbilityConst.HIT_SUB = {
	SOUND = 3,
	BLUR = 2,
	SHAKE = 1,
	MODEL_SHAKE = 6,
	ANIM = 5,
	RIPPLE = 4
}
ClientAbilityConst.MESH_HIT_BOX_COLOR = {
	g = 0,
	b = 0,
	r = 1,
	a = 0.4196078431372549
}
ClientAbilityConst.MESH_GROUND_SWEEP_COLOR = {
	g = 1,
	b = 0,
	r = 0,
	a = 0.4196078431372549
}
ClientAbilityConst.MESH_HIT_BODY_COLOR = {
	g = 1,
	b = 0,
	r = 0,
	a = 0.4196078431372549
}
ClientAbilityConst.MESH_RB_COLLIDER_COLOR = {
	g = 0,
	b = 1,
	r = 0,
	a = 0.4196078431372549
}
ClientAbilityConst.MESH_COMBAT_COLLIDER_COLOR = {
	g = 0.45,
	b = 0,
	r = 1,
	a = 0.12549019607843137
}
ClientAbilityConst.MESH_RB_CATCH_COLLIDER_COLOR = {
	g = 1,
	b = 1,
	r = 0,
	a = 0.4196078431372549
}
ClientAbilityConst.HIT_BOX_PART_ANIS = {
	[AbilityConst.HIT_BOX_PART_TYPE.Head] = "Hit_Shake_Head",
	[AbilityConst.HIT_BOX_PART_TYPE.HandL] = "Hit_Shake_Hand_L",
	[AbilityConst.HIT_BOX_PART_TYPE.HandR] = "Hit_Shake_Hand_R",
	[AbilityConst.HIT_BOX_PART_TYPE.FootL] = "Hit_Shake_Foot_L",
	[AbilityConst.HIT_BOX_PART_TYPE.FootR] = "Hit_Shake_Foot_R",
	[AbilityConst.HIT_BOX_PART_TYPE.Tail] = "Hit_Shake_Tail",
	[AbilityConst.HIT_BOX_PART_TYPE.Body] = "Hit_Shake",
	[AbilityConst.HIT_BOX_PART_TYPE.Extra1] = "Hit_Shake_Extra1",
	[AbilityConst.HIT_BOX_PART_TYPE.Extra2] = "Hit_Shake_Extra2",
	[AbilityConst.HIT_BOX_PART_TYPE.Extra3] = "Hit_Shake_Extra3",
	[AbilityConst.HIT_BOX_PART_TYPE.Extra4] = "Hit_Shake_Extra4"
}
ClientAbilityConst.ATTRIBUTE_SHOW_TYPE = {
	PERCENT = 1,
	INT = 0,
	FLOAT = 2
}
ClientAbilityConst.SOUND_RANGE_TYPE = {
	Projectile = 2,
	Melee = 1
}
ClientAbilityConst.PLAY_CUT_SCENE_POS = {
	0,
	5000,
	0
}
ClientAbilityConst.TICK_LOD = {
	{
		2500,
		900,
		225
	},
	{
		1,
		0.5,
		0
	}
}
ClientAbilityConst.HIT_CANCEL_ABILITY_CTS = {
	THORNS_HIT = true,
	KNOCK_UP = true,
	KNOCK_BACK = true,
	KNOCK_HEAVY = true,
	KNOCK_LIGHT = true
}
ClientAbilityConst.ROOT_MOTION_SCALE_KEYS = {
	DEFAULT = 1,
	DUMMY_CLONE = 2
}
ClientAbilityConst.DEFAULT_MOTION_WARP_MAX_SPEED = 50
ClientAbilityConst.ProjectileSweepShape = {
	Sphere = 0,
	Box = 1
}
ClientAbilityConst.IndicatorType = {
	AimWalk = 3,
	ShowAim = 2,
	SelectPos = 1
}
ClientAbilityConst.EFFECT_POST_FOLLOW_TYPE = {
	CustomTransformPosAndStickGround = 1,
	RotationTowardsAimPos = 0
}
ClientAbilityConst.TIMELINE_FAST_FORWARD_SKIP_ACTIONS = {
	playCameraImpulse = true,
	playCameraImpulseAnim = true,
	playCameraPerlinNoiseImpulse = true,
	applyHitCameraImpulse = true,
	fadeFovCameraAnimOnVelocityChange = true,
	resetLockOnCameraExtraYAngle = true,
	lockOnCameraSetExtraYAngle = true,
	resetCameraDistanceScale = true,
	setCameraDistanceScale = true,
	playCameraImpulseById = true,
	cancelCameraLockOnTarget = true,
	cameraLockOnTarget = true,
	cancelCameraFaceTo = true,
	cameraFaceTo = true,
	cameraEvent = true,
	cameraBlendToPitch = true,
	cancelFovCameraAnim = true,
	playFovCameraAnim = true,
	cancelPitchYawCameraAnim = true,
	playPitchYawCameraAnim = true,
	stopSkillCameraAnim = true,
	playSoundAtPos = true,
	playHitSound = true,
	stopSoundStr = true,
	playSoundStr = true
}

return ClientAbilityConst
