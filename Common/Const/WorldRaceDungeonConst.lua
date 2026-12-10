-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\WorldRaceDungeonConst.lua

local WorldRaceDungeonConst = {
	BGM_REASON_KEY = "WorldRaceBGM",
	EMPTY_ITEM_ID = 0,
	TEAM_ROOM_MAP_OPENED_BEHAVIOR = "WORLD_RACING_MAP_FROM_TEAM_ROOM",
	MODE = {
		UNKNOWN = 0,
		MULTI = 2,
		SINGLE = 1
	},
	BATTLE_TIP_TYPE = {
		ATTACK_ALL = 3,
		ATTACK_DEFENDED = 2,
		ATTACK_SUCCESS = 1,
		THUNDER_HIT = 4
	},
	PLAYER_TARGET_TYPE = {
		FIRST = 1,
		ALL_OTHERS = 0,
		PREVIOUS = 2
	},
	SINGLE_RATING = {
		A = 2,
		S = 1,
		B = 3
	},
	READY_FLAG = {
		PAWN = 2,
		SCENE = 1,
		COLLISION = 8,
		START_SANDBOX = 4
	},
	ROUTE_POINT_ROLE = {
		CONTROL = 0,
		FINISH = 3,
		CHECKPOINT = 2,
		START = 1
	},
	BOX_STATE = {
		CONSUMED = 1,
		READY = 0
	},
	GOLD_COIN_STATE = {
		CONSUMED = 1,
		READY = 0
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
		A = 2,
		S = 1,
		B = 3
	},
	Rank = {
		rankId = 20001
	},
	THUNDER_CLOUD_GROUP_STATE = {
		COOLDOWN = 2,
		OCCUPIED = 1,
		READY = 0
	},
	THUNDER_CLOUD_END_REASON = {
		ACTIVE_EXIT = 1
	},
	PLAYER_EFFECT_KEY = {
		CROWN = "Eff_Env_Level_IOT_SpeedRacing_RacingCrown_01",
		SPOTLIGHT = "Eff_Env_Level_IOT_SpeedRacing_RacingSpotLight"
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
