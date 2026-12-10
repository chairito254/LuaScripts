-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\UIScene\\UISceneConst.lua

local Const = require("Common.Const.Const")
local VQ = Const.VIDEO_QUALITY
local UISceneConst = {
	GRAB_EGG_SETTLEMENT_SCENE = "GrabEggSettlementScene",
	BP_SCENE = "BattlePassScene",
	WORLD_RACE_SETTLEMENT_SCENE = "WorldRaceSettlementScene",
	CASH_SCENE = "CashScene",
	HOME_CAR_SCENE = "HomeCarScene",
	AVATAR_CREATE_ROLE_SCENE = "AvatarCreateRoleScene",
	HOME_CHRISTMAS_SCENE = "HomeChristmasScene",
	AVATAR_SCENE = "AvatarScene",
	AFK_SHOP_SCENE = "AFKShopScene",
	PET_ILL_BOOK_MODEL_SCENE = "PetResearchModelScene",
	LOTTERY_SCENE = "LotteryScene",
	PET_MANAGEMENT_TRAINING_SCENE2 = "PetManagementTrainingScene2",
	GRAB_EGG_MODE_SCENE = "GrabEggModeScene",
	PET_MANAGEMENT_TRAINING_SCENE = "PetManagementTrainingScene",
	GRAB_EGG_BAG_SCENE = "GrabEggBagScene",
	PET_RESEARCH_DETAIL_V3 = "PetDetailSceneV3",
	HOME_CAMP_RVPETS_SCENE = "HomeCampRVPetsScene",
	PET_RESEARCH_DETAIL_V2 = "PetDetailSceneV2",
	FISHING_CAPTURE_RESULT_SCENE = "FishingCaptureResultScene",
	PET_RESEARCH_DETAIL = "PetResearchDetailScene",
	PET_INHERITANCE_MAIN_SCENE = "PetInheritanceMainScene",
	BOSS_RUSH_MODEL_SCENE = "BossRushModelScene",
	PET_INHERITANCE_CHOOSE_SCENE = "PetInheritanceChooseScene",
	BOSS_RUSH_SCENE = "BossRushScene",
	PET_TRANSMOG_SCENE = "PetTransmogScene",
	FURNITURE_STORE_SCENE = "FurnitureStoreScene",
	GROW_GIFT_SELECT_SCENE = "GrowGiftSelectScene",
	MODEL_SCENE = "ModelScene",
	PET_SHINY_SCENE = "PetShinyScene",
	ROGUE_ULTIMATE_PET_SCENE = "RogUltimatePetScene",
	CALCINATION_SCENE = "CalcinationScene",
	SOUL_EGG_EVOLUTION_SCENE = "SoulEggEvolutionScene",
	ILLUSTRATED_GUIDE_SCENE = "IllustratedGuideScene",
	PET_VARIANT_PROCESS_SCENE = "PetVariantProcessScene",
	ILLUSTRATED_GUIDE_C_SCENE = "IllustratedGuideCScene",
	PET_EXCHANGE_WAIT_SCENE = "PetExchangeWaitScene",
	NPC_DUEL_START_PREVIEW_SCENE = "NPCDuelStartScene",
	PET_SPECIAL_PREVIEW_SCENE = "PetSpecialTrainScene",
	PET_MANAGEMENT_PREVIEW_SCENE = "PetManagementPreviewScene",
	PLAYER_ENHANCE_SCENE = "PlayerEnhanceScene",
	PET_FIRST_MEET = "PetFirstMeetScene",
	PVP_REWARD_SCENE = "PVPRewardScene",
	PVP_BP_SCENE = "PVPBpScene",
	PVP_TEAM_SCENE = "PVPTeamScene",
	NPC_SIMPLE_SCENE = "NpcSimpleScene",
	TEAM_ROOM_SCENE = "TeamRoomScene",
	ITEM_VIEWER_SCENE = "ItemViewerScene",
	PET_BALL_PREVIEW_SCENE = "PetBallPreviewScene",
	VITALITY_SCENE = "VitalityScene",
	BP_PURCHASE_SCENE = "BPPurchaseScene"
}

UISceneConst.Scene_Load_State = {
	Loaded = 2,
	Loading = 1,
	None = 0
}
UISceneConst.RT_PLATFORM = {
	MOBILE = 3,
	CONSOLE = 2,
	PC = 1
}
UISceneConst.RT_ALIGNMENT = 32
UISceneConst.RT_DEPTH_BUFFER = 24
UISceneConst.RT_MIN_LONG_SIDE = 192
UISceneConst.RT_FAIL_LAYOUT_NOT_READY = "layoutNotReady"
UISceneConst.RT_FAIL_INVALID_PARAM = "invalidParam"
UISceneConst.RT_PLATFORM_SCALE = {
	[UISceneConst.RT_PLATFORM.PC] = 1,
	[UISceneConst.RT_PLATFORM.CONSOLE] = 1,
	[UISceneConst.RT_PLATFORM.MOBILE] = 0.8
}
UISceneConst.RT_QUALITY_SCALE = {
	[UISceneConst.RT_PLATFORM.PC] = {
		[VQ.TOP] = 1.25,
		[VQ.HIGH] = 1,
		[VQ.MID] = 0.85,
		[VQ.LOW] = 0.7
	},
	[UISceneConst.RT_PLATFORM.CONSOLE] = {
		[VQ.TOP] = 1.2,
		[VQ.HIGH] = 1,
		[VQ.MID] = 0.85,
		[VQ.LOW] = 0.7
	},
	[UISceneConst.RT_PLATFORM.MOBILE] = {
		[VQ.TOP] = 1.25,
		[VQ.HIGH] = 1,
		[VQ.MID] = 0.8,
		[VQ.LOW] = 0.625
	}
}
UISceneConst.RT_MAX_LONG_SIDE = {
	[UISceneConst.RT_PLATFORM.PC] = {
		[VQ.TOP] = 2048,
		[VQ.HIGH] = 2048,
		[VQ.MID] = 1536,
		[VQ.LOW] = 1024
	},
	[UISceneConst.RT_PLATFORM.CONSOLE] = {
		[VQ.TOP] = 2048,
		[VQ.HIGH] = 2048,
		[VQ.MID] = 1536,
		[VQ.LOW] = 1024
	},
	[UISceneConst.RT_PLATFORM.MOBILE] = {
		[VQ.TOP] = 1024,
		[VQ.HIGH] = 1024,
		[VQ.MID] = 768,
		[VQ.LOW] = 512
	}
}
UISceneConst.RT_PLATFORM_NAME = {
	[UISceneConst.RT_PLATFORM.PC] = "PC",
	[UISceneConst.RT_PLATFORM.CONSOLE] = "Console",
	[UISceneConst.RT_PLATFORM.MOBILE] = "Mobile"
}
UISceneConst.RT_QUALITY_NAME = {
	[VQ.LOW] = "LOW",
	[VQ.MID] = "MID",
	[VQ.HIGH] = "HIGH",
	[VQ.TOP] = "TOP"
}

return UISceneConst
