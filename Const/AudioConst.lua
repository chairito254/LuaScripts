-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\AudioConst.lua

local bit = bit
local AudioConst = {
	AUDIO_FOOT_MATERAIL_SWITCH_ICE = 10,
	AUDIO_FOOT_MATERAIL_SWITCH_COIN = 9,
	AUDIO_FOOT_MATERAIL_SWITCH_ROPE = 8,
	AUDIO_FOOT_MATERAIL_SWITCH_METAL = 7,
	AUDIO_FOOT_MATERAIL_SWITCH_WOOD = 6,
	AUDIO_FOOT_MATERAIL_SWITCH_TILE = 5,
	AUDIO_FOOT_MATERAIL_SWITCH_SNOW = 4,
	AUDIO_FOOT_MATERAIL_SWITCH_GRASS = 3,
	AUDIO_FOOT_MATERAIL_SWITCH_WATER = 2,
	AUDIO_FOOT_MATERAIL_SWITCH_DIRT = 1,
	EVENT_HOME_ARCHITECTURE_MODEL = "SFX_UI_Home_Architecture_Model",
	SFX_UI_PLAYER_LEARN_SKILL = "SFX_UI_Player_Learn_Skill",
	Sound_Type_FootStep = "FootStep",
	SFX_UI_SHOP_BUY = "SFX_UI_Shop_Buy",
	Sound_Type_FootStepStop = "FootStepStop",
	BGM_ROB_EGG_LIMIT_TIME_CHALLENGE = "BGM_HitAndRun_Temple_Jizhiguai_Danger",
	SFX_ROGUE_SWEEP_FINISH = "SFX_ROGUE_SWEEP_FINISH",
	SFX_ROGUE_SWEEP = "SFX_ROGUE_SWEEP",
	Sound_Type_SprintBs = "SprintBs",
	BGM_ROGUE_ENTER_UI = "BGM_Rogue_EnterUI",
	Sound_Type_SprintStop = "SprintStop",
	EVENT_PET_STARUP_BGM = "BGM_UI_GrowthInterface",
	Sound_Type_Jump = "Jump",
	EVENT_PET_STARUP_3 = "SFX_UI_GrowthInterface_Breakthrough",
	EVENT_TEAM_SPEECH_CREATE = "SFX_UI_VoiceChannel_Creat",
	EVENT_PET_STARUP_2 = "SFX_UI_GrowthInterface_UpgradeStar_Full",
	EVENT_CATCH_RATE_FAIL = "SFX_UI_CatchRate_Fail",
	EVENT_PET_STARUP_1 = "SFX_UI_GrowthInterface_UpgradeStar",
	AUDIO_HIT_TYPE_HEAVY = "h",
	EVENT_ROGUE_SHOW_DUNGEON_PANEL = "SFX_UI_Rouge_LevelIntroduce",
	EVENT_HOME_STOREHOUSE_OPEN = "SFX_UI_Home_Storehouse_Open",
	EVENT_ROGUE_GO_NEXT_DUNGEON = "SFX_UI_Rouge_Portal",
	EVENT_HOME_STOREHOUSE_CLICK = "SFX_UI_Home_Storehouse_Click",
	EVENT_SHOW_RARE_BUFF = "SFX_UI_Rouge_RareBuffAppear",
	Sound_Type_FallToGround = "FallToGround",
	EVENT_PET_EXCHANGE_SUCCESS = "SFX_UI_Exchangepet_effect",
	EVENT_HOME_STOREHOUSE_CONFIRM = "SFX_UI_Home_Storehouse_Confirm",
	EVENT_GAMEPAD_MENU_SELECTED_CHANGED = "SFX_UI_HUD_OptionMenu_Hover",
	EVENT_HOME_STOREHOUSE_TRANSFER = "SFX_UI_Home_Storehouse_Transfer",
	EVENT_AVATAR_MERGE_APPEAR = "Avartar_Merge_Appear",
	EVENT_HOME_STOREHOUSE_CLOSE = "SFX_UI_Home_Storehouse_Close",
	EVENT_CATCH_RATE_LOW = "SFX_UI_CatchRate_Low",
	EVENT_AVATAR_MERGE_RECIEVE = "Avartar_Merge_Recive",
	EVENT_CATCH_RATE_HIGH = "SFX_UI_CatchRate_High",
	EVENT_TEAM_ENTER_MEMBER_CONFIRM = "SFX_UI_ImoSurvey_GetClue",
	EVENT_CATCH_RATE_GRANTEED = "SFX_UI_CatchRate_Granteed",
	EVENT_STOP_AMB_STEALTH_LOOP = "stop_SFX_Stealth_Loop",
	EVENT_FUNC_MENU_LOCK_ICON = "SFX_UI_LockIcon",
	EVENT_WORLD_RACING_START_MATCH = "SFX_WorldRacing_Start_Match",
	EVENT_FUNC_MENU_FUNC_UNLOCK = "SFX_UI_UnlockIcon",
	EVENT_AMB_STEALTH_LOOP = "SFX_Stealth_Loop",
	EVENT_WORLD_RACING_EQUIP_BUFF = "SFX_WorldRacing_Equip_Buff",
	EVENT_WORLD_RACING_CANCEL_MATCH = "SFX_WorldRacing_Cancel_Match",
	EVENT_PLAYER_COMMON_SPRINT_BS = "Player_Common_SprintBs",
	WATER_IN_OUT = "Water_In_Out",
	EVENT_PLAYER_COMMON_FALL_TO_GROUND = "Player_Common_FallToGround",
	STATE_GROUP_GAME_MUSIC_STATE = "Game_Music_State",
	EVENT_PLAYER_COMMON_FOOT_STEP_STOP = "Player_Common_FootStepStop",
	GAME_WEATHER_EVENT = "SFX_AMB_Weather",
	EVENT_PLAYER_COMMON_FOOT_STEP = "Player_Common_FootStep",
	GAME_MUSIC_EVENT = "Play_Game_Music",
	Sound_Type_BowAim = "BowAim",
	STATE_GROUP_BGM_SCENE_MUSIC = "BGM_Scene_Music",
	EVENT_TEAM_ENTER_CANCEL = "SFX_UI_QTE_Click_03",
	ATTENUATION_STATE_ID_NORMAL = "normal",
	EVENT_TEAM_ENTER_CONFIRM = "SFX_UI_QTE_Click_01",
	STATE_GROUP_ATTENUATION = "menu_attenuation",
	EVENT_TEAM_INVITE = "SFX_UI_Invitations",
	ATTENUATION_STATE_ID_ATTENUATION_ARK = "attenuation_ARK",
	EVENT_UI_PET_REPORTER = "SFX_UI_Report",
	EVENT_HOME_AREA_UNLOCK = "SFX_UI_Home_Area_unlock",
	STATE_GROUP_STEALTH = "Stealth_state",
	EVENT_HOME_ARCHITECTURE_PLACE = "SFX_UI_Home_Architecture_Place",
	STEALTH_STATE_ID_NORMAL = "normal",
	EVENT_HOME_ARCHITECTURE_SELECT = "SFX_UI_Home_Architecture_Select",
	STEALTH_STATE_ID_STEALTH = "stealth",
	EVENT_HOME_ARCHITECTURE_CLICK = "SFX_UI_Home_Architecture_Click",
	SWITCH_GROUP_SEX = "VOX_Emotion_Sex",
	EVENT_HOME_ARCHITECTURE_TAB = "SFX_UI_Home_Architecture_Tab",
	AUDIO_ELEMENT_SWITCH_ELETRIC = 5,
	AUDIO_ELEMENT_SWITCH_COLD = 4,
	AUDIO_ELEMENT_SWITCH_WATER = 3,
	AUDIO_ELEMENT_SWITCH_FIRE = 2,
	AUDIO_ELEMENT_SWITCH_EMPTY = 1,
	SWITCH_STATE_ID_GIRL = "Girl",
	AUDIO_MATERIAL_TYPE_GRASS = "grass",
	AUDIO_MATERIAL_TYPE_FLESH = "flesh",
	AUDIO_MATERIAL_TYPE_METAL = "metal",
	AUDIO_HIT_TYPE_LIGHT = "s",
	AUDIO_MATERIAL_TYPE_STONE = "stone",
	AUDIO_WEAPON_TYPE_SLASH = "slash",
	EVENT_DAILY_ACTIVE_CLAIM_REWARD = "SFX_UI_DailyActive_ClaimReward",
	AUDIO_WEAPON_TYPE_BLUNT = "blunt",
	EVENT_CHARACTER_DEBUT = "SFX_UI_CharacterDebut",
	SWITCH_STATE_ID_BOY = "Boy",
	EVENT_GAMEPAD_MENU_OPEN = "SFX_UI_HUD_OptionMenu_Open",
	SWITCH_GROUP_SURFACE_MATERIAL = "surface_material",
	SWITCH_STATE_SURFACE_MATERIAL_DEFAULT = "concret",
	RTPC_VOLUME_EX = "RTPC_Volume_EX",
	STATE_GROUP_BGM_VOLUME = "bgm_volume",
	BGM_VOLUME_STATE_ID_ATTENUATION = "attenuation",
	BNK_SFX_HIT = "SFX_Hit",
	BGM_VOLUME_STATE_ID_NORMAL = "normal",
	RTPC_WEATHER_TYPE = "RTPC_Weather_Type",
	RTPC_FOOTSTEP_QIANGDAN = "RTPC_Footsteb_QiangDan",
	RTPC_BOSS_SKILL = "RTPC_Boss_Skill",
	RTPC_VOLUME_3P = "RTPC_Volume_1P_3P",
	RTPC_PAMON_MOVEMENT = "RTPC_Parmon_Movement",
	RTPC_TIME = "RTPC_Time",
	ATTENUATION_STATE_ID_ATTENUATION = "attenuation",
	EVENT_PLAYER_COMMON_SPRINTSTOP = "Player_Common_SprintStop",
	AUDIO_SEX_SWITCH_FEMALE = 2,
	AUDIO_SEX_SWITCH_MALE = 1,
	EVENT_WORLD_RACING_SELECT_BUFF = "SFX_WorldRacing_Select_Buff",
	EVENT_PLAYER_COMMON_JUMP = "Player_Common_Jump",
	EVENT_WORLD_RACING_SELECT_TRACK = "SFX_WorldRacing_Select_Track",
	EVENT_PLAYER_BOW_AIM = "Player_Bow_Aim",
	WATER_IN_OUT_Inside = "Inside",
	WATER_IN_OUT_Outside = "Outside",
	MAP_ClEAR_FOG = "SFX_UI_Map_ClearFog",
	MAP_SYSTEM_START = "SFX_UI_Personal_SystemStart",
	INIT_LOADED_BANKS = {
		"SFX_Hit",
		"Player_Action",
		"Player_Skill",
		"FantasyBeast_Skill",
		"Monster_Boss",
		"UI_Common",
		"UI_FantasyBeast",
		"MUS_LingShou_TEST"
	},
	AUDIO_ELEMENT_SWITCH_MAP = {
		"Empty",
		"Fire",
		"Water",
		"Cold",
		"Electric",
		name = "Element"
	},
	AUDIO_FOOT_MATERAIL_SWITCH_MAP = {
		"Dirt",
		"Water",
		"Grass",
		"Snow",
		"Tile",
		"Wood",
		"Metal",
		"Rope",
		"Coin",
		"Ice",
		name = "Foot_Material"
	},
	AUDIO_SEX_SWICH_MAP = {
		"Male",
		"Female",
		name = "Sex"
	},
	COMBAT_RTPC_TYPE = {
		VOLUME_HIT_1P_3P_LEVEL_2 = 8,
		VOLUME_HIT_1P_3P_LEVEL_1 = 4,
		VOLUME_EX = 2,
		VOLUME_3P = 1,
		NONE = 0
	}
}

AudioConst.StateIdPriority = {
	[AudioConst.STATE_GROUP_BGM_VOLUME] = {
		[AudioConst.ATTENUATION_STATE_ID_ATTENUATION_ARK] = 2,
		[AudioConst.BGM_VOLUME_STATE_ID_ATTENUATION] = 1,
		[AudioConst.BGM_VOLUME_STATE_ID_NORMAL] = 0
	},
	[AudioConst.STATE_GROUP_ATTENUATION] = {
		[AudioConst.ATTENUATION_STATE_ID_ATTENUATION] = 1,
		[AudioConst.ATTENUATION_STATE_ID_NORMAL] = 0
	}
}
AudioConst.DEFAULT_SOUND_DATA = {
	[AudioConst.Sound_Type_FootStep] = AudioConst.EVENT_PLAYER_COMMON_FOOT_STEP,
	[AudioConst.Sound_Type_FootStepStop] = AudioConst.EVENT_PLAYER_COMMON_FOOT_STEP_STOP,
	[AudioConst.Sound_Type_FallToGround] = AudioConst.EVENT_PLAYER_COMMON_FALL_TO_GROUND,
	[AudioConst.Sound_Type_SprintBs] = AudioConst.EVENT_PLAYER_COMMON_SPRINT_BS,
	[AudioConst.Sound_Type_SprintStop] = AudioConst.EVENT_PLAYER_COMMON_SPRINTSTOP,
	[AudioConst.Sound_Type_Jump] = AudioConst.EVENT_PLAYER_COMMON_JUMP,
	[AudioConst.Sound_Type_BowAim] = AudioConst.EVENT_PLAYER_BOW_AIM
}
AudioConst.VolumeType = {
	Sfx = "sfx_bus_volume",
	BGM = "bgm_bus_volume",
	Vox = "vox_bus_volume",
	All = "master_audio_bus_volume"
}
AudioConst.SetVolumeReason = {
	Focus = 3,
	Loading = 2,
	Default = 1,
	MAX = 3
}
AudioConst.VolumeType2SetFunc = {
	bgm_bus_volume = "musicVol",
	sfx_bus_volume = "soundVol",
	master_audio_bus_volume = "mainVol",
	vox_bus_volume = "voiceVol"
}
AudioConst.AkCallbackType = {
	AK_MIDIEvent = 65536,
	AK_MusicSyncAll = 32512,
	AK_MusicSyncPoint = 16384,
	AK_MusicSyncUserCue = 8192,
	AK_MusicSyncGrid = 4096,
	AK_MusicSyncExit = 2048,
	AK_MusicSyncEntry = 1024,
	AK_MusicSyncBar = 512,
	AK_MusicSyncBeat = 256,
	AK_MusicPlayStarted = 128,
	AK_MusicPlaylistSelect = 64,
	AK_Starvation = 32,
	AK_SpeakerVolumeMatrix = 16,
	AK_Duration = 8,
	AK_Marker = 4,
	AK_EndOfDynamicSequenceItem = 2,
	AK_EndOfEvent = 1
}

function AudioConst.checkCallbackType(eventType, callbackType)
	return bit.band(eventType, callbackType) ~= 0
end

AudioConst.BgmPriority = {
	HomelandCelebration = 8,
	HomelandMusicPlayer = 7,
	SceneEmitter = 6,
	Room = 5,
	SeamlessScene = 4,
	SoundArea = 3,
	BgmArea = 2,
	Scene = 1,
	MAX = 41,
	Loading = 40,
	Vitality_UI = 41,
	Cutscene = 39,
	DeadPanel = 38,
	TimelineClip = 37,
	FishingCaptureCubeUI = 36,
	RogueUI = 35,
	PET_BALL_UI = 34,
	PetDetailScene = 33,
	PetResearchDetail = 32,
	PetResearch = 31,
	UI = 30,
	WorldRaceTransform = 25,
	DialogueGraph = 24,
	PuzzleGame = 23,
	Level = 22,
	ExtraTempPet = 21,
	Avatar = 20,
	BossDeath = 19,
	Boss = 18,
	Elite = 17,
	Combat = 16,
	GrabEggDanger = 15,
	Login = 14,
	ClientEvent = 13,
	DefaultUI = 10
}
AudioConst.BGMCombatState = {
	Fading = 2,
	Playing = 1,
	Stop = 3
}
AudioConst.DisableAuxEnvReason = {
	Default = 1,
	Cutscene = 2
}
AudioConst.AttenGroupStateReason = {
	Cutscene = "Cutscene",
	UI = "UI",
	Default = "Default",
	PVP = "PVP"
}

return AudioConst
