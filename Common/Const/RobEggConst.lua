-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\RobEggConst.lua

local NoticeDef = require("Common.NoticeDef")
local Const = require("Common.Const.Const")
local RobEggConst = {
	EGG_SHIP_TRANSFER_HAS_EGG_TEXT_COLOR = "#FFFFFF",
	SELF_RESCUE_ENTRY_ENABLED = false,
	CALCINATION_ENTRY_ENABLED = false,
	PVP_MODE_ENTRY_ENABLED = false,
	GM_SKIP_ENTER_CHECK = false,
	ROBEGG_BILOG_EXPENSIVE_ITEM_SELL_PRICE_LOG = 5000000,
	ROBEGG_SECOND_HALF = 2,
	ROBEGG_FIRST_HALF = 1,
	FALLEN_EGG_EFFECT = "Eff_Env_GrabEggBattl_DeathEgg_SelfRescueRadius",
	FALLEN_EGG_TEAM_AI_GROUP_ID = 138,
	FALLEN_EGG_SELF_AI_GROUP_ID = 137,
	FALLEN_EGG_MAP_MARK_RESOURCE_ID = 1026,
	FALLEN_EGG_ICON = "$ui_item_GrabEgg_Collection_Icon_DiamondEgg.png",
	FALLEN_EGG_MODEL = "$P_Item_GrabEgg_DeadEgg.prefab",
	FALLEN_EGG_AID_TICK = 0.25,
	FALLEN_EGG_TEMPLATE_ID = 5010118,
	EGG_SHIP_TRANSFER_NO_EGG_TEXT_COLOR = "#F67574",
	FALLEN_EGG_MOVE_EXCLUDE_STATES = {
		FALLEN_AID_ST = true
	},
	FALLEN_EGG_EXCLUDE_STATES = {
		FALLEN_ST = true,
		FALLEN_AID_ST = true
	}
}

RobEggConst.RobEggTalentEffectType = {
	ROBEGG_AND_OUTSIDE = 2,
	ROBEGG_DUNGEON = 1
}
RobEggConst.RobEggTalentEventType = {
	OUTSIDE = 2,
	UNLOCK_TALENT = 4,
	ROBEGG_AND_OUTSIDE = 3,
	ROBEGG_DUNGEON = 1
}
RobEggConst.ROB_EGG_TALENT_EVENT_EFFECT = {
	LOOT_SPEED_UP = 1,
	DUMMY = 0
}
RobEggConst.LIMITTIME_STATE = {
	FINISH = 3,
	BEGIN = 2,
	READY = 1,
	REWARD = 4
}
RobEggConst.LIMIT_DURING_TIME = {
	READYDURINGTIME = 10,
	CLIENTREADYWAITTIME = 1.5,
	REWARDTELPORTTIME = 50,
	REWARDDURINGTIME = 0.5,
	BEGINDURINGTIME = 60,
	CLIENTBEGINWAITTIME = 1.5
}
RobEggConst.PROXIMITY_MAP_MARK_ACTIVE_DISTANCE = {
	[1997] = 30,
	[1996] = 30,
	[1998] = 30,
	[1999] = 30
}
RobEggConst.SYNC_MARK_TYPE = {
	LUCKY_MOUSE = 1,
	SECRETKEY_DOOR = 2
}
RobEggConst.SYNC_MARK_CONFIG_ID = {
	[RobEggConst.SYNC_MARK_TYPE.LUCKY_MOUSE] = 1021,
	[RobEggConst.SYNC_MARK_TYPE.SECRETKEY_DOOR] = 2002
}
RobEggConst.SCENE_CHECK = {
	[3004] = {
		checkFunc = "prepareEnterFairMode",
		noticeId = NoticeDef.ROB_EGG_MATES_BRING_FORBID_ITEM
	}
}
RobEggConst.ROBEGG_TICKET = {
	[Const.DungeonDifficultLevel.CHAOS] = {
		ticketId = 5200002,
		noticeId = NoticeDef.ROB_EGG_LACK_TICKET
	},
	[Const.DungeonDifficultLevel.PVP] = {
		ticketId = 5200001,
		noticeId = NoticeDef.ROB_EGG_LACK_PVP_TICKET
	}
}
RobEggConst.ROBEGG_NEWER_GUIDE = {
	GoToSubmitEgg = 3,
	GooutDG = 2,
	GoToDG = 1
}
RobEggConst.ROBEGG_LEVEL_SCORE_PROTECT_REASON = {
	Dummy = 0,
	Newer = 1
}
RobEggConst.ROBEGG_TARGET = {
	FightForEgg = 1,
	Retreat = 0
}
RobEggConst.ROBEGG_EVENT = {
	DeathOver = 1,
	FightEggFinish = 3,
	Retreat = 2
}
RobEggConst.CHEAT_LEVEL = {
	Warning = 1,
	Good = 0,
	ForbidRobEgg2 = 3,
	ForbidRobEgg1 = 2
}
RobEggConst.CHEAT_REASON = {
	RunTooFast = 1,
	SubmitEggTooFast = 3,
	RetreatTooFast = 2
}
RobEggConst.ROBEGG_SECRET_KEY_DOOR = {
	Enterance = 1,
	Exit = 2
}
RobEggConst.SEASON_CHALLENGE_REWARD_STATE = {
	CanGetReward = 2,
	NotFinished = 1,
	Rewarded = 3
}
RobEggConst.TALENT_ADD_LUCKY_PET_TYPE = {
	RAINBOW = 2,
	SHINY = 1
}
RobEggConst.TALENT_MAIN_PET_ADD_TYPE = {
	FUNCTION = 3,
	BUFF = 2,
	EFFECT = 1
}

return RobEggConst
