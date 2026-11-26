-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\QuestConst.lua

local TriggerConst = require("Common.Const.TriggerConst")
local QuestConst = {
	QUEST_ACTION_DELAY_POS = 2,
	QUEST_ACTION_ID_POS = 1,
	QUEST_COMPLETE_EVENT_TIME_INTERVAL = 5,
	QUEST_DELETE_USELESS_BATCH_SIZE = 100,
	QUEST_TRIGGER_RE_CHECK_BATCH_SIZE = 50,
	QUEST_INIT_BATCH_SIZE = 20,
	QUEST_LIST_BATCH_SIZE = 50,
	QUEST_MAP_MAKR_INDEX = 107,
	QUEST_STORY_TRACE = 4,
	QUEST_TEMP_TRACE = 3,
	QUEST_SECOND_TRACE = 2,
	QUEST_MAIN_TRACE = 1,
	QUEST_ACTION_REPEAT = 3
}

QuestConst.QUEST_TYPE = {
	SPECIAL_TRAIN = 3,
	DELEGATION = 2,
	MAIN = 1,
	NULL = 0,
	MAX = 10,
	CLUE = 7,
	HOMELAND = 6,
	SIDE = 5,
	COURSE = 4
}
QuestConst.QUEST_CATEGORY = {
	SYSTEM = 2,
	SINGLE = 1,
	TEAM = 4,
	MULTI = 3
}
QuestConst.QUEST_TYPE_DICT = {
	[0] = "NULL",
	"MAIN",
	"DELEGATION",
	"SPECIAL_TRAIN",
	"COURSE",
	"SIDE"
}
QuestConst.QUEST_CONDTYPE = {
	COM_ACTION_OBJECTIVE = 4,
	RUNCOND = 3,
	CLAIMCOND = 2,
	OBJECTIVE = 1,
	CLOSECOND = 5
}
QuestConst.QUEST_STATE = {
	SUBMITED = 4,
	COMPLETED = 3,
	RECEIVED = 2,
	UNRECEIVE = 1,
	INIT = 0,
	INVALID = -1,
	FAILED = 6,
	CLOSE = 5
}
QuestConst.QUEST_RESET_TYPE = {
	NO = 0,
	MONTHLY = 3,
	WEEKLY = 2,
	DAILY = 1
}
QuestConst.SPECIAL_OPERATE = {
	RESET_QUEST = 2,
	CLOSE_QUEST = 1
}
QuestConst.QUEST_CLOSE_MODE = {
	ACTIVE_ONLY = 1,
	INCLUDE_UNINITED = 2
}
QuestConst.QUEST_PROGRESS = {
	SUBMITED = 2,
	COMPLETED = 4,
	ACCEPTED = 1,
	MODIFIED = 5,
	FAILED = 3
}
QuestConst.QUEST_CLAIM_TYPE = {
	OTHER = 3,
	NPC = 2,
	AUTO = 1,
	NULL = 0
}
QuestConst.QUEST_DELIVER_TYPE = {
	OTHER = 3,
	NPC = 2,
	AUTO = 1,
	NULL = 0
}
QuestConst.QUEST_SUB_CLAIM_TYPE = {
	RANDOM = 2,
	ALL = 1,
	NULL = 0
}
QuestConst.QUEST_SUBMIT_TYPE = {
	OTHER = 3,
	NPC = 2,
	AUTO = 1,
	NULL = 0
}
QuestConst.QUEST_GUIDE_FLAG = {
	QUESTION = 3,
	CHAT = 3,
	NULL = 0,
	EXCLAMATION = 2,
	DEFAULT = 1
}
QuestConst.QUESTLIST_TYPE = {
	SUB_QUESTS = 1,
	POST_QUESTS = 2
}
QuestConst.TRAIN_TYPE_STATE = {
	UNLOCKED = 1,
	LOCK = 0,
	PLAYERED_VX = 2
}
QuestConst.TRAIN_QUEST_TEMPLATE_TYPE = {
	TITLE = 1,
	QUEST = 0,
	CHAPTER = 3,
	MORE = 2
}
QuestConst.NUMBER_COLOR = {
	BLUE = 1,
	GREEN = 3,
	YELLOW = 2
}
QuestConst.SPECIAL_TRAIN_BLOCK_ID = {
	GRASS = 101,
	WATER = 201
}
QuestConst.TRAIN_PHASE = {
	CHAPTER = 1,
	NEWBIE = 1
}
QuestConst.TRAIN_CHAPTER_COURSE_TYPE = {
	COMPULSORY_MUST = 3,
	ELECTIVE = 2,
	COMPULSORY = 1
}
QuestConst.QUEST_TRAIN_SUB_TYPE = {
	COURSE = 2,
	COMPULSORY = 1,
	FIGHT = 5,
	EXPLORE = 4,
	CATCH = 3
}
QuestConst.TRAIN_DETAIL_INFO_TYPE = {
	CHAPTER_INFO = 1,
	QUEST_INFO = 2,
	FINAL_REWARD = 0
}
QuestConst.TRAIN_DETAIL_INFO_COMPULSORY_TYPE = {
	FINAL_ASSESSMENT = 4,
	PROMOTE_GUIDE = 5,
	INTERLUDE = 6,
	VERSION_CAPPED = 3,
	FINISH = 2,
	UP_TITLE = 1,
	GOTO_TITLE = 0
}
QuestConst.TRAIN_CHAPTER_CAPPED_TYPE = {
	BLOCK_VERSION_DONE = 2,
	BLOCK_ALL_DONE = 1,
	NONE = 0
}
QuestConst.TRAIN_DETAIL_INFO_ELECTIVE_TYPE = {
	FINISH = 1,
	NO_FINISH = 0
}
QuestConst.TRAIN_COMPULSORY_SUB_TYPE = {
	OTHER = 0,
	CHALLENGE = 2,
	COMPULSORY = 1
}
QuestConst.SPECIAL_QUEST_HUD_STATE = {
	CHAPTER_LOCKED = 4,
	CHAPTER_INTERRUPT = 3,
	CHAPTER_UNLOCK = 2,
	CHAPTER_REWARD = 1,
	CHAPTER_MAIN_FINISH = 10,
	CHAPTER_ASSESSMENT = 9,
	CHAPTER_WAIT = 8,
	CHAPTER_ADVANCE = 7,
	QUEST_TRACE = 6,
	ALL_FINISH = 5
}
QuestConst.QUEST_TRACE_TYPE = {
	TEMP = 2,
	QUEST = 1,
	STORY = 4,
	SEC = 3
}
QuestConst.QUEST_OBJCV_DISPLAY_TYPE = {
	NORMAL = 1,
	SHOW_PROGRESS = 3,
	SHOW_COUNTING = 2
}
QuestConst.QUEST_OBJCV_STATE = {
	UNFINISHED = 0,
	FINISHED = 2,
	TEMP_FINISHED = 1
}
QuestConst.GM_SKIP_EVENT_TYPE = {
	"setCurPetVisible",
	"forceTmpPetTeam",
	"resetTmpPetTeam",
	"forceChangeCombatPet ",
	"autoEquipExplorerPet ",
	"forceControlMode ",
	"releaseControlMode ",
	"forceEvolveTeamPet ",
	"startCourse",
	"dialogueGraphTeleportRepeat",
	"playDialogueGraphRepeat"
}
QuestConst.GM_TELEPORT_EVENT_TYPE = {
	"teleportScene",
	"teleportScenePosition",
	"dialogueGraphTeleportRepeat",
	"teleportScenePositionRepeat"
}
QuestConst.LEVEL = {
	ROOT = 1,
	MID = 2
}
QuestConst.QUEST_HUD_PAGE_TYPE = {
	GROW = 2,
	EMPTY = 0,
	STORY = 1,
	QUEST = 3
}
QuestConst.QUEST_PAGE_STYLE = {
	BLUE = 4,
	PURPLE = 2,
	WHITE = 2,
	YELLOW = 0
}
QuestConst.QUEST_CALL_TYPE = {
	CALL = 1,
	CALL_BACK = 3,
	NULL = 0
}
QuestConst.SPECIAL_TRAIN_REWARD_SRC_TYPE = {
	HUD = 1,
	HANDBOOK = 2
}
QuestConst.DELETE_USELESS_QUEST_SRC = {
	ACCEPTED = "acceptedQuestMap",
	CALL_IDS = "questCallIds",
	PENDING = "pendingQuestMap",
	INIT = "initialQuestMap",
	COMPLETE_ACTIONS = "questCompleteActions"
}
QuestConst.MainType = {
	Story = 1,
	Clue = 4,
	Adventure = 3,
	Quest = 2
}
QuestConst.QUEST_SHOW_TYPE = {
	OTHER_STYLE = 2,
	MANUAL_STYLE = 1
}
QuestConst.HOTFIX_FORBIDDEN_ACCEPT_QUEST = {}
QuestConst.HOTFIX_FORCE_COMPLETE_QUEST = {}
QuestConst.QUEST_MANUAL_JUMP_TYPE = {
	CLUE = 2,
	QUEST = 1
}
QuestConst.QUEST_TRACK_POS_STATE = {
	CAN = 2,
	NO_CAN = 1,
	NULL = 0
}
QuestConst.QUEST_DEFAULT_OBJ_ID = 101
QuestConst.SWITCH_DAY_NIGHT_SOURCE_ID = {
	NIGHT = 845,
	DAY = 844,
	ARK = 846
}
QuestConst.RUNCOND_HOME_SOURCE_ID = {
	HUD = 8316,
	HANDBOOK = 8315
}
QuestConst.RUNCOND_SERVER_TIME_TRIGGERS = {
	[TriggerConst.TRIGGER_TARGET_TIME_TOKEN] = true,
	[TriggerConst.TRIGGER_TARGET_QUEST_HAVE_DAYS] = true
}

return QuestConst
