-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\WorldRaceDungeonConst.lua

local WorldRaceDungeonConst = {
	EMPTY_ITEM_ID = 0,
	BGM_REASON_KEY = "WorldRaceBGM",
	TEAM_ROOM_MAP_OPENED_BEHAVIOR = "WORLD_RACING_MAP_FROM_TEAM_ROOM",
	MODE = {
		SINGLE = 1,
		UNKNOWN = 0,
		MULTI = 2
	},
	BATTLE_TIP_TYPE = {
		THUNDER_HIT = 4,
		ATTACK_ALL = 3,
		ATTACK_DEFENDED = 2,
		ATTACK_SUCCESS = 1
	},
	PLAYER_TARGET_TYPE = {
		PREVIOUS = 2,
		FIRST = 1,
		ALL_OTHERS = 0
	},
	SINGLE_RATING = {
		B = 3,
		A = 2,
		S = 1
	},
	READY_FLAG = {
		START_SANDBOX = 4,
		PAWN = 2,
		SCENE = 1,
		COLLISION = 8
	},
	ROUTE_POINT_ROLE = {
		START = 1,
		CONTROL = 0,
		FINISH = 3,
		CHECKPOINT = 2
	},
	BOX_STATE = {
		READY = 0,
		CONSUMED = 1
	},
	GOLD_COIN_STATE = {
		READY = 0,
		CONSUMED = 1
	},
	RESULT = {
		PROP_NOT_AVAILABLE = 12,
		GOLD_COIN_CONFIG_INVALID = 11,
		GOLD_COIN_NOT_READY = 10,
		FINISH_INVALID = 9,
		ALREADY_FINISHED = 8,
		DUPLICATE_REQUEST = 7,
		ITEM_SLOT_MISMATCH = 6,
		DISTANCE_INVALID = 5,
		PLAYER_SLOT_OCCUPIED = 4,
		BOX_NOT_READY = 3,
		PLAYER_NOT_PARTICIPANT = 2,
		RACE_NOT_PLAYING = 1,
		SUCCESS = 0
	},
	SingleRating = {
		B = 3,
		A = 2,
		S = 1
	},
	Rank = {
		rankId = 20001
	},
	THUNDER_CLOUD_GROUP_STATE = {
		READY = 0,
		COOLDOWN = 2,
		OCCUPIED = 1
	},
	THUNDER_CLOUD_END_REASON = {
		ACTIVE_EXIT = 1
	},
	PLAYER_EFFECT_KEY = {
		SPOTLIGHT = "Eff_Env_Level_IOT_SpeedRacing_RacingSpotLight",
		CROWN = "Eff_Env_Level_IOT_SpeedRacing_RacingCrown_01"
	},
	SETTLEMENT_CAMERA = {
		GLOBAL_CONFIG_KEY = "WORLD_RACE_SETTLEMENT_CAMERA_PARAM",
		DEFAULT_PARAM = {
			0.5,
			0.25,
			20,
			3.2,
			0,
			15
		}
	}
}

return WorldRaceDungeonConst
