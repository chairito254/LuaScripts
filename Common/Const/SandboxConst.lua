-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\SandboxConst.lua

local SandboxConst = {}

SandboxConst.PUPPET_SPECIAL_LOOP_EXITED = "PUPPET_SPECIAL_LOOP_EXITED"
SandboxConst.SANDBOX_TYPE = {
	ARK = 3,
	DUNGEON = 2,
	SIMPLE = 1,
	NORMAL = 0
}
SandboxConst.AUTO_LOAD = {
	[SandboxConst.SANDBOX_TYPE.NORMAL] = true,
	[SandboxConst.SANDBOX_TYPE.DUNGEON] = true
}
SandboxConst.STREAM_LOAD_BUDGET_US = 5000
SandboxConst.STREAM_LOAD_LOADING_BUDGET_US = 100000
SandboxConst.STREAM_LOAD_MIN_ITEMS_PER_FRAME = 1
SandboxConst.STATE = {
	RUNNING = 2,
	HANGING = 1,
	LOADING = 0,
	FINISHED = 3
}
SandboxConst.PROCESS = {
	PHASE = 4,
	RESET = 3,
	COMPLETE = 2,
	DESTROY = 1,
	CREATE = 0
}
SandboxConst.FINISH_RECORD_ACTION = {
	CLEAR = 2,
	KEEP = 1,
	NO_RECORD = 0
}
SandboxConst.CLOSE_LOG_MIN_DURATION_SECONDS = 30
SandboxConst.PHASE_CHANGE_REASON = {
	INTERNAL = 1,
	EXTERNAL = 2
}
SandboxConst.DESTROY_REASON = {
	METEOROLOGY = 9,
	BLOCK = 8,
	METEOR_OVER = 7,
	COMPLETE = 4,
	PLAYER_LEAVE = 5,
	LOAD = 3,
	MANUAL = 2,
	CHUNK = 1,
	PLAYER_NOT_EXIST = 6,
	RELOAD = 11,
	TIME_ACTIVE = 10
}
SandboxConst.ACTIVATION_BLOCK_REASON = {
	HARD_LEVEL_MISMATCH = 7,
	EXTRA_CONDITION_MISMATCH = 9,
	ACTIVE_CONDITION_MISMATCH = 8,
	FINISHED = 5,
	COOLDOWN = 6,
	BANNED = 4,
	OWNER_NOT_EXIST = 3,
	OWNER_NOT_IN_RANGE = 2,
	CONFIG_MISSING = 1
}
SandboxConst.RESET_TYPE = {
	SECOND = 4,
	OTHER = 3,
	WEEK = 2,
	DAY = 1,
	NEW_WEEK = 6,
	NEW_DAY = 5
}
SandboxConst.SIGHT_LEVEL = {
	FARFARAWAY = 1024,
	FARAWAY = 512,
	FAR = 256,
	NEAR = 64,
	GLOBAL = -1,
	NORMAL = 128
}
SandboxConst.ACTIVE_TYPE = {
	METEOR = 8,
	SANDBOX_DESTROY = 7,
	SANDBOX_FINISHED = 6,
	DUNGEON_FINISHED = 5,
	ACTIVITY = 3,
	QUEST = 2,
	INIT = 1,
	MANUAL = 4,
	BLOCK = 10,
	METEOROLOGY = 11,
	TIME_ACTIVE = 12,
	SANDBOX_PHASE = 14,
	CONDITIONID = 13,
	WEATHER = 9
}
SandboxConst.ACTIVE_QUEST_TYPE = {
	QUEST_IN_COMPLETE = 3,
	QUEST_IN_ACCEPT = 2,
	QUEST_COMPLETED = 1,
	QUEST_ACCEPTED = 0,
	QUEST_IN_SUBMIT = 4
}
SandboxConst.ON_FINISH = {
	FADE_OUT = 1,
	REPLAYABLE = 5,
	RETAIN_ONCE = 4,
	RETRAIN = 3,
	CLEAR = 2
}
SandboxConst.LEVEL_ITEM_TYPE = {
	TRICK_TRIGGER = "TrickTrigger",
	GRID_CELL = "GridCell",
	SkillBreakable = "SkillBreakable",
	HitCounter = "HitCounter",
	ChallengeDoor = "ChallengeDoor",
	WIND_SHELTER_ROCK = "WindShelterRock",
	GRAB_EGG_DOOR = "GrabEggDoor",
	SLUDGE_PILE = "SludgePile",
	ADD_INTERACT = "AddInteract",
	SANDBOX_TERRAIN_SWITCH = "SandboxTerrainSwitch",
	DITTO_ENTRY = "DittoEntry",
	SLUDGE_FIELD = "SludgeField",
	QUICK_CONTROL = "QuickControl",
	DialoguePlayer = "DialoguePlayer",
	SLUDGE = "Sludge",
	EVENT_TRIGGER = "EventTrigger",
	CONDENSE_WATER_STONE = "CondenseWaterStone",
	CONDENSE_WATER_BOUND_ITEM = "CondenseWaterBoundItem",
	FOSSIL_BABY = "FossilBaby",
	RETROSPECT_CHEST = "RetrospectChest",
	RETROSPECT_MOVING_PLATFORM = "RetrospectMovingPlatform",
	RETROSPECT_SWITCH = "RetrospectSwitch",
	ROBEGG_DOUBLE_SWITCH_DOOR = "RobEggDoubleSwitchDoor",
	BEE_FLOWER = "BeeFlower",
	HONEYBREW_POOL = "HoneybrewPool",
	PAINT_FRUIT_FIELD_COUNTER = "PaintFruitFieldCounter",
	RACING_DUNGEON_ITEM_BOX = "RacingDungeonItemBox",
	RACING_DUNGEON_GOLD_COIN = "RacingDungeonGoldCoin",
	RACING_DUNGEON_FINISH_LINE = "RacingDungeonFinishLine",
	STATE_INTERACTOR = "StateInteractor",
	RACING_DUNGEON_THUNDER_CLOUD = "RacingDungeonThunderCloud",
	OILFIELD = "OilField",
	COLD_WIND_AREA = "ColdWindArea",
	LEVEL_ITEM_MULTI = "LevelItemMulti",
	CRUMBLING_BREAK_ON_HIT = "RobEggCrumblingBreakOnHit",
	CRUMBLING_PLATFORM = "RobEggCrumblingPlatform",
	ROB_EGG_STEALTH_GRASS = "RobEggStealthGrass",
	ROB_EGG_GEYSER = "RobEggGeyser",
	ROB_EGG_SPURT = "RobEggSpurt",
	SPURT_ITEM = "SpurtItem",
	TOTEM_PUZZLE = "TotemPuzzle",
	STUN_MUSHROOM = "StunMushroom",
	PET_EXCHANGE = "PetExchangeItem",
	PLANT_NURSERY = "PlantNursery",
	PLANT_TREE = "PlantTree",
	TimelineContainer = "TimelineContainer",
	CHEST_CONTAINER = "ChestContainer",
	TRIGGER = "Trigger",
	PLATFORM_PRO = "PlatformPro",
	SEQUEL_ELEVATOR = "SequelElevator",
	MOVING_PLATFORM = "MovingPlatform",
	SWITCH = "Switch",
	LEVEL_ITEM = "LevelItem",
	MeetingPlace = "MeetingPlace",
	Rope = "Rope",
	PAINT_AREA = "PaintArea",
	DUNGEON_SAVE_POINT = "DungeonSavePoint",
	TWINKLE_PLATFORM_CONTROLLER = "TwinklePlatformController",
	BILATERATOTEM = "BilateralTotem",
	AUDIO_TRIGGER = "AudioTrigger",
	PIANO = "Piano",
	POSITION_BLENDER = "PositionBlender",
	MICROPHONE = "Microphone",
	MECHANISM_BALL_HOLE = "MechanismBallHole",
	ECHO_STONE = "EchoStone",
	PUPPET_SPECIAL_PAIR = "PuppetSpecialPair",
	ECHO_LINK = "EchoLink",
	LEVEL_MULTI_INTERACT = "LevelItemMultiInteractor",
	COLLECT_ITEM_PUZZLE = "CollectItemPuzzle",
	RACE_PUZZLE = "RacePuzzle",
	TRAMPOLINE = "Trampoline",
	GROUP_SING_PUZZLE = "GroupSingPuzzle",
	LEVEL_BUTTON = "LevelButton",
	CHEST_SHIELD = "ChestShield",
	TIMED_STATE_TRIGGER = "TimedStateTrigger",
	TimelineExchange = "TimelineExchange",
	PRESS_PLATFORM = "PressPlatform",
	ROTATING_PLATFORM = "RotatingPlatform",
	BUFF_TRIGGER = "BuffTrigger",
	GRID_GAME = "GridGame"
}
SandboxConst.SUB_COMPONENT_TYPE = {
	SpawnerControl = "SpawnerControl",
	FollowState = "FollowState",
	Interactable = "Interactable",
	EcsPartSB = "EcsPartSB",
	SafeTrigger = "SafeTrigger",
	BuffTriggerSubComp = "BuffTriggerSubComp",
	Retrospectable = "Retrospectable",
	DynamicVoxelSB = "DynamicVoxelSB"
}
SandboxConst.LEVEL_ITEM_STATE = {
	INIT = 0,
	ACTIVE = 1
}
SandboxConst.LEVEL_ITEM_MILTI_STATE = {
	WAIT = 1,
	TRIGGER = 2,
	INIT = 0
}
SandboxConst.LEVEL_MULTI_INTERACT_STATE = {
	WAIT = 1,
	TRIGGER = 2,
	INIT = 0,
	FINISH = 3
}
SandboxConst.LEVEL_DITTO_ENTRY_STATE = {
	CD = 2,
	ACTIVE = 0,
	FINISH = 1
}
SandboxConst.NPC_SP_STATE_2_DITTO_STATE = {
	[1000] = SandboxConst.LEVEL_DITTO_ENTRY_STATE.ACTIVE,
	[1001] = SandboxConst.LEVEL_DITTO_ENTRY_STATE.FINISH
}
SandboxConst.MECHANISM_BALL_HOLE_STATE = {
	INIT = 0,
	TRIGGER = 1
}
SandboxConst.OPERATORS = {
	["<="] = 12,
	["<"] = 11,
	["=="] = 10,
	[">="] = 9,
	[">"] = 8,
	["%"] = 5,
	["/"] = 4,
	["*"] = 3,
	floor = 6,
	["+"] = 1,
	ceil = 7,
	["-"] = 2
}
SandboxConst.LOGICAL = {
	NOT = 3,
	OR = 2,
	AND = 1
}
SandboxConst.FIELDS_HANDLER = {
	state = "onStateChange"
}
SandboxConst.EVENT_TYPE = {
	SLUDGE_CELL_CLEARED = 11,
	SLUDGE_RESET = 10,
	SLUDGE_PROGRESS_CHANGED = 9,
	BUBBLE_BARRIER_HIT = 5,
	OVERLAP_COUNTER_FREE = 4,
	OVERLAP_COUNTER_BUSY = 3,
	TRIGGER_LEAVE = 2,
	TRIGGER_ENTER = 1,
	BUBBLE_BARRIER_LEAVE = 14,
	BUBBLE_BARRIER_ENTER = 13,
	SLUDGE_CELL_REFRESHED = 12
}
SandboxConst.EVENT_TYPE_TRIGGER = {
	TRIGGER_LEAVE = 2,
	TRIGGER_ENTER = 1
}
SandboxConst.EVENT_TYPE_OVERLAP = {
	OVERLAP_COUNTER_FREE = 4,
	OVERLAP_COUNTER_BUSY = 3
}
SandboxConst.EVENT_TYPE_BUBBLE_BARRIER = {
	BUBBLE_BARRIER_LEAVE = 14,
	BUBBLE_BARRIER_ENTER = 13,
	BUBBLE_BARRIER_HIT = 5
}
SandboxConst.COMMON_EVENT = {
	BEE_FLOWER_HARVESTED = "BeeFlowerHarvested",
	ARK_VIDEO_REFRESH = "OnArkVideoRefresh",
	ITEM_INTERACT_TRIGGER = "ITEM_INTERACT_TRIGGER",
	DEAD = "OnDead",
	CURRENT_AREA_WEATHER_REFRESH = "OnCurrentAreaWeatherRefresh",
	LEVELITEM_ENTER_MAGNESIS = "OnEnterMagnesis",
	PET_GHOST_EYE_STATE_CHANGED = "OnPetGhostEyeStateChanged",
	TIME_PUZZLE_RESET = "OnTimePuzzleReset",
	TIME_PUZZLE_SUCC = "OnTimePuzzleSuccess",
	TIME_PUZZLE_FAIL = "OnTimePuzzleFail",
	TIME_PUZZLE_WARN = "OnTimePuzzleWarning",
	TEAMATE_VIEW_CHANGE = "TeammateViewChange",
	TIME_PUZZLE_START = "OnTimePuzzleStart",
	PLAYER_TOGGLE_PET = "PLAYER_TOGGLE_PET",
	TIME_TRAVEL_TO_NOW = "TIME_TRAVEL_TO_NOW",
	TIME_TRAVEL_TO_LAST = "TIME_TRAVEL_TO_LAST",
	PET_EVOLUTION_COMPLETED = "PET_EVOLUTION_COMPLETED",
	PLAYER_HURT = "OnPlayerHurt"
}
SandboxConst.DITTO_STATE = {
	INACTIVE = 0,
	OUT_OF_RANGE = 5,
	REPEAT_ACTIVE = 4,
	FAIL = 3,
	SUCCESS = 2,
	FIRST_ACTIVE = 1
}
SandboxConst.DITTO_STATE_HANDLER = {
	[SandboxConst.DITTO_STATE.INACTIVE] = "onStatusInactive",
	[SandboxConst.DITTO_STATE.FIRST_ACTIVE] = "onStatusFirstActive",
	[SandboxConst.DITTO_STATE.SUCCESS] = "onStatusSuccess",
	[SandboxConst.DITTO_STATE.FAIL] = "onStatusFail",
	[SandboxConst.DITTO_STATE.REPEAT_ACTIVE] = "onStatusRepeatActive",
	[SandboxConst.DITTO_STATE.OUT_OF_RANGE] = "onOutOfRange"
}
SandboxConst.DITTO_DUNGEON_STATE = {
	SUCCESS = 2,
	FAIL = 1,
	START = 0
}
SandboxConst.DITTO_DUNGEON_RESULT = {
	DEFAULT = 0,
	ACTIVE = 1,
	DEAD = 5,
	FAIL = 3,
	SUCCESS = 2,
	EXIT = 4
}
SandboxConst.PET_CHALLENGE_RESULT = {
	DAMAGE_SHEEP = 4,
	INIT = 0,
	MANUALFAIL = 8,
	TIMEOUT = 6,
	CATCH_SHEEP = 5,
	OUT_OF_RANGE = 2,
	CANCEL_CONTROL = 3,
	PLAYER_DEAD = 1,
	SUCCESS = 7
}
SandboxConst.MONITOR_ATTRIBUTE = {
	EP = "getEpPercent",
	SP = "getSpPercent",
	HP = "getHpPercent",
	BREAK = "getBreakPercent"
}
SandboxConst.COMPARE_OP = {
	["<="] = 5,
	["<"] = 4,
	["=="] = 3,
	[">="] = 2,
	[">"] = 1,
	["!="] = 6
}
SandboxConst.GroupPuzzleState = {
	Failed = 3,
	Success = 2,
	Playing = 1,
	Disable = 0,
	Finish = 5,
	PlayingCutscene = 4
}
SandboxConst.RacingDungeonState = {
	NONE = 0,
	END = 3,
	RACING = 2,
	COUNT_DONW = 1
}
SandboxConst.RacePuzzleState = {
	Playing = 2,
	CountDown = 1,
	Default = 0
}
SandboxConst.RacePuzzleResultState = {
	Fail = 2,
	Success = 1
}
SandboxConst.ResetPuzzleReason = {
	Fail = 1,
	Break = 2,
	None = 0
}
SandboxConst.RaceScore = {
	B = 2,
	A = 1,
	S = 0
}
SandboxConst.CollectPuzzleState = {
	Playing = 2,
	CountDown = 1,
	Default = 0
}
SandboxConst.CollectPuzzleResultState = {
	Fail = 2,
	Success = 1
}
SandboxConst.PaintAreaState = {
	WaitOpenChest = 1,
	Ready = 0,
	Finish = 2
}
SandboxConst.GridCellState = {
	FLOWER = 2,
	GRASS = 1,
	EMPTY = 0,
	FAIL = 3
}
SandboxConst.GridGameState = {
	FAILED = 2,
	PLAYING = 1,
	WAITING = 0,
	SUCCESS = 3
}
SandboxConst.BEE_FLOWER_STATE = {
	COOLDOWN = 2,
	OPEN = 1,
	CLOSED = 0
}
SandboxConst.FOSSIL_BABY_STATE = {
	CLEARED = 2,
	HATCHED = 1,
	FOSSIL = 0
}
SandboxConst.RETROSPECT_CHEST_STATE = {
	OPENED = 2,
	CREATED = 1,
	HIDDEN = 0
}
SandboxConst.HONEYBREW_POOL_STATE = {
	EMPTY = 0,
	FULL = 1
}
SandboxConst.RETROSPECT_MOVING_PLATFORM_STATE = {
	RETROSPECT = 1,
	NORMAL = 0
}
SandboxConst.RETROSPECT_MOVING_PLATFORM_RESET_PHASE = {
	NONE = 0,
	GATHERING = 4,
	DISSOLVING = 2
}
SandboxConst.OILFIELD_STATE = {
	DESTROYED = 0,
	EXPLOSION = 2,
	EXIST = 1
}
SandboxConst.ROBEGG_DOUBLE_SWITCH_DOOR_STATE = {
	LEFT = 1,
	NONE = 0,
	RIGHT = 2
}
SandboxConst.Permission = {
	OwnerInScene = 1,
	OnlyOwner = 0
}
SandboxConst.FINISH_TYPE = {
	Graph = 0,
	Chest = 1
}
SandboxConst.NODE_TARGET_TYPE = {
	SpecifiedPlayer = 2,
	SpaceOwner = 1,
	AllPlayersInSandbox = 0
}
SandboxConst.Role = {
	Owner = 1,
	All = 0
}
SandboxConst.SYNC_MODE = {
	ALL_SYNC = 0,
	OWNER_FULL = 3,
	OWNER_SAVE_ONLY = 2,
	OWNER_SAVE_ITEM = 1
}

local Role = SandboxConst.Role
local SYNC_MODE = SandboxConst.SYNC_MODE

SandboxConst.SYNC_MODE_ROLE = {
	[SYNC_MODE.ALL_SYNC] = {
		saveRole = Role.All,
		syncLevelItemRole = Role.All,
		syncEntityRole = Role.All
	},
	[SYNC_MODE.OWNER_SAVE_ITEM] = {
		saveRole = Role.Owner,
		syncLevelItemRole = Role.Owner,
		syncEntityRole = Role.All
	},
	[SYNC_MODE.OWNER_SAVE_ONLY] = {
		saveRole = Role.Owner,
		syncLevelItemRole = Role.All,
		syncEntityRole = Role.All
	},
	[SYNC_MODE.OWNER_FULL] = {
		saveRole = Role.Owner,
		syncLevelItemRole = Role.Owner,
		syncEntityRole = Role.Owner
	}
}

function SandboxConst.getSyncRoles(syncMode)
	return SandboxConst.SYNC_MODE_ROLE[syncMode] or SandboxConst.SYNC_MODE_ROLE[SYNC_MODE.ALL_SYNC]
end

SandboxConst.DEBUG_LOAD_RANGE = {
	ALL = -114514
}
SandboxConst.COMMON_RESULT = {
	DEFAULT = 0,
	FAILED = 2,
	SUCCESS = 1
}

return SandboxConst
