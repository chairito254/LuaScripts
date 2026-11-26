-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\TipAreaConst.lua

local TipAreaConst = {}

TipAreaConst.TICK_INTERVAL = 0.02
TipAreaConst.RECYCLE_TIMEOUT = 5
TipAreaConst.RECYCLE_CHECK_INTERVAL = 0.1
TipAreaConst.RECYCLE_REASON = {
	DESTROY = "destroy",
	ERROR = "error",
	FORCE = "force",
	TIMEOUT = "timeout",
	NORMAL = "normal"
}
TipAreaConst.AREAS = {
	BI = "BITipArea",
	C = "CTipArea",
	B = "BTipArea",
	A3 = "A3TipArea",
	PA2 = "PA2TipArea",
	A2 = "A2TipArea",
	MI = "MITipArea",
	A1I = "A1ITipArea",
	M = "MTipArea",
	A1 = "A1TipArea",
	CI = "CITipArea",
	TOP = "TOPTipArea",
	CF = "CFTipArea"
}
TipAreaConst.UITipAreaFlag = {
	AreaFlag_A2Show = "A2Show",
	AreaFlag_Force = "Force",
	AreaFlag_A1Show = "A1Show",
	AreaFlag_Cutscene = "Cutscene",
	AreaFlag_SeasonOpenTip = "SeasonOpenTip",
	AreaFlag_WorldRaceDungeon = "WorldRaceDungeon",
	AreaFlag_PanelHide = "PanelHide",
	AreaFlag_FullScreen = "FullScreen",
	AreaFlag_PetFirstShow = "PetFirstShow",
	AreaFlag_Level = "Level",
	AreaFlag_DialogueGraph = "Dialogue",
	AreaFlag_Quest = "Quest",
	AreaFlag_Default = "Default",
	AreaFlag_CustomAreaShow = "CustomAreaShow",
	AreaFlag_CIShow = "CIShow",
	AreaFlag_CShow = "CShow",
	AreaFlag_BIShow = "BIShow",
	AreaFlag_A1IShow = "A1IShow",
	AreaFlag_A3Show = "A3Show"
}
TipAreaConst.EDGE_AREAS = {
	Target = "Edge_Target",
	QuestArea = "Edge_QuestArea",
	Challenge = "Edge_Challenge",
	Quest = "Edge_Quest"
}
TipAreaConst.EDGE_HIDE_AREA_C_ITEMS = {
	"ExplorePetReplace",
	"MultiPetObtains",
	"PetEvolve",
	"PetResearch",
	"PropObtain"
}
TipAreaConst.CUTSCENE_HIDE_AREA_C_ITEMS = {
	"ExplorePetReplace",
	"MultiPetObtains",
	"PetEvolve",
	"PetResearch",
	"PropObtain",
	"PetObtain",
	"GiftTips",
	"HomeBookUnlock",
	"QuickUse",
	"FriendOnLine",
	"ScreenCaptureShare"
}
TipAreaConst.CUTSCENE_MAX_SUSPEND_TIME = 60
TipAreaConst.AREAS_CONFIG = {
	[TipAreaConst.AREAS.TOP] = {
		priority = 1,
		resKey = "topArea",
		maxRunItemNum = 3,
		customAreaShow = {
			TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
			TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
		}
	},
	[TipAreaConst.AREAS.A1] = {
		resKey = "a1Area",
		priority = 9
	},
	[TipAreaConst.AREAS.A1I] = {
		resKey = "a1IArea",
		priority = 10
	},
	[TipAreaConst.AREAS.A2] = {
		priority = 8,
		resKey = "a2Area",
		maxRunItemNum = 2
	},
	[TipAreaConst.AREAS.A3] = {
		resKey = "a3Area",
		priority = 1
	},
	[TipAreaConst.AREAS.B] = {
		resKey = "bArea",
		priority = 1
	},
	[TipAreaConst.AREAS.BI] = {
		resKey = "bIArea",
		priority = 1
	},
	[TipAreaConst.AREAS.CF] = {
		resKey = "cFArea",
		priority = 1
	},
	[TipAreaConst.AREAS.C] = {
		priority = 1,
		resKey = "cArea",
		customAreaShow = {
			TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
		}
	},
	[TipAreaConst.AREAS.CI] = {
		priority = 3,
		resKey = "cIArea",
		customAreaShow = {
			TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
		}
	},
	[TipAreaConst.AREAS.M] = {
		resKey = "empty",
		priority = 11
	},
	[TipAreaConst.AREAS.MI] = {
		resKey = "empty",
		priority = 12
	},
	[TipAreaConst.AREAS.PA2] = {
		resKey = "pA2Area",
		priority = 1
	}
}
TipAreaConst.FULL_SCREEN_HIDE_AREA = {
	[TipAreaConst.AREAS.TOP] = true,
	[TipAreaConst.AREAS.A1] = true,
	[TipAreaConst.AREAS.A1I] = true,
	[TipAreaConst.AREAS.A2] = true,
	[TipAreaConst.AREAS.A3] = false,
	[TipAreaConst.AREAS.B] = true,
	[TipAreaConst.AREAS.BI] = true,
	[TipAreaConst.AREAS.CF] = true,
	[TipAreaConst.AREAS.C] = true,
	[TipAreaConst.AREAS.CI] = true,
	[TipAreaConst.AREAS.M] = true,
	[TipAreaConst.AREAS.MI] = false,
	[TipAreaConst.AREAS.PA2] = false
}
TipAreaConst.AREA_ITEMS = {
	[TipAreaConst.AREAS.TOP] = {
		PvpInviteState = {
			priority = 30,
			resKey = "pvpInvite",
			testParam = {
				mode = 1
			}
		},
		PvpPreparation = {
			priority = 31,
			resKey = "pvpPreparation",
			testParam = {
				duration = 50
			}
		},
		WorldRaceCountdown = {
			priority = 31,
			resKey = "racingCountdown",
			testParam = {
				endTime = 0
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		HomeName = {
			priority = 1,
			fixed = true,
			resKey = "homeName",
			testParam = {
				name = "测试Home"
			}
		},
		CountDown = {
			priority = 11,
			resKey = "countDown",
			testParam = {
				infoText = "测试倒计时",
				duration = 5,
				useGameTime = true
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		TimeViolent = {
			priority = 12,
			resKey = "timeViolent",
			testParam = {
				infoText = "测试狂暴倒计时",
				duration = 5,
				useGameTime = true
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		BossTitle = {
			priority = 5,
			fixed = true,
			resKey = "bossBlood",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		GetEggLimitedTime = {
			fixed = true,
			priority = 8,
			resKey = "getEggLimitedTime",
			testParam = {
				title = "测试进度",
				progress = 0.5
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		GrabEggWaitingInfo = {
			fixed = true,
			priority = 8,
			resKey = "waitingInfo",
			testParam = {
				tipsTextKey = "GRAB_EGG_LOADING_WAIT"
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		TargetEntityInfo = {
			priority = 8,
			resKey = "petSmallHp",
			testParam = {
				duration = 5
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		}
	},
	[TipAreaConst.AREAS.A1] = {
		POIPop = {
			resKey = "pOINew",
			priority = 1
		},
		QuestComplete = {
			priority = 11,
			resKey = "questComplete",
			testParam = {
				duration = 5,
				id = 1202075
			}
		},
		TowerResultWin = {
			priority = 21,
			resKey = "towerResultWin",
			testParam = {
				duration = 3
			}
		},
		TowerResultWave = {
			priority = 22,
			resKey = "towerResultWave",
			testParam = {
				duration = 5,
				params = {
					totalStage = 10,
					stage = 6
				}
			}
		},
		TowerResultStart = {
			priority = 23,
			resKey = "towerResultStart",
			testParam = {
				duration = 4
			}
		},
		MapAreaUnlockTip = {
			priority = 3,
			resKey = "mapUnlock",
			testParam = {
				unlockName = "测试解锁"
			}
		},
		ArchaicCharacter = {
			priority = 5,
			resKey = "archaicCharacter",
			testParam = {
				noticeKey = "测试1",
				characters = {}
			}
		},
		BossFirstKill = {
			priority = 8,
			resKey = "bossFirstKill",
			testParam = {
				title = "Dragon Lord"
			}
		},
		GrabEggsIncubator = {
			priority = 0,
			fixed = true,
			resKey = "grabEggsIncubator",
			testParam = {
				title = "测试Title",
				duration = 3
			}
		},
		CountDownBeat = {
			priority = 30,
			resKey = "countDownBeat",
			testParam = {
				endTime = 0
			}
		},
		WorldRaceFinish = {
			priority = 32,
			resKey = "racingFinish",
			testParam = {
				duration = 2
			}
		},
		WorldRaceFinishMore = {
			priority = 32,
			resKey = "racingFinishMore",
			testParam = {
				duration = 2,
				rank = 1
			}
		},
		WorldRaceEnd = {
			priority = 33,
			resKey = "racingEnd",
			testParam = {
				duration = 2
			}
		},
		TransferEgg = {
			priority = 24,
			resKey = "transferEgg",
			testParam = {
				endTime = 0
			}
		},
		EventSeason = {
			priority = 101,
			resKey = "eventSeasonUContainer",
			testParam = {
				endTime = 0
			}
		},
		EventReturn = {
			priority = 102,
			resKey = "eventReturn",
			testParam = {
				eventId = 10000102
			}
		},
		CommercialPop = {
			priority = 103,
			resKey = "eventTipsUContainer",
			rootReference = true
		},
		ResultFail = {
			priority = 20,
			resKey = "resultFail",
			testParam = {
				duration = 3
			}
		},
		BossCatchWarning = {
			priority = 31,
			resKey = "bossCatchWarning",
			testNames = {
				duration = 3
			}
		},
		CountDownLimitedTime = {
			priority = 26,
			resKey = "countDownLimitedTime",
			testParam = {
				duration = 5,
				title = "测试限时"
			}
		},
		HomeSeasonCelebration = {
			priority = 100,
			resKey = "HomeSeasonCelebration",
			testParam = {
				duration = 600,
				title = "庆典准备中"
			}
		}
	},
	[TipAreaConst.AREAS.A1I] = {
		MapTips = {
			resKey = "mapTipsUContainer",
			priority = 100
		},
		PlayerExpChanged = {
			priority = 56,
			resKey = "playerExpChanged",
			hidAreas = {
				TipAreaConst.AREAS.A2,
				TipAreaConst.AREAS.A3
			},
			testParam = {
				maxExp = 200,
				addExp = 120,
				curExp = 100,
				oldExp = 100,
				batch = true,
				isLvUp = true,
				newLevel = 11,
				oldLevel = 10
			}
		},
		ItemObtain = {
			resKey = "itemObtain",
			priority = 99
		}
	},
	[TipAreaConst.AREAS.A2] = {
		OutCombatProgress = {
			priority = 11,
			resKey = "outBattleProgress",
			testParam = {
				progress = 45
			}
		},
		BossMechanismTips = {
			priority = 12,
			resKey = "bossMechanismTips",
			testParam = {
				text = "测试"
			}
		},
		WorldRankingTips = {
			priority = 17,
			resKey = "worldRankingTips",
			testParam = {
				colorPage = 0,
				text = "测试竞速提示"
			}
		},
		BossMechanismProgress = {
			priority = 13,
			resKey = "bossMechanismProgress",
			testParam = {
				countDownDuration = 5,
				text = "测试"
			}
		},
		BattleRoomMechanismTips = {
			priority = 15,
			resKey = "battleRoomMechanismTips",
			testParam = {
				duration = 3,
				text = "测试道馆机制提示"
			}
		},
		DungeonTips = {
			priority = 14,
			resKey = "dungeonTips",
			testParam = {
				countDownDuration = 5,
				text = "测试"
			}
		},
		POIPopArea = {
			resKey = "poiAreaTips",
			priority = 1
		},
		BossCatchTips = {
			priority = 16,
			resKey = "bossCatchTips",
			testParam = {
				text = "与鸢尾交互，缔结契约"
			}
		}
	},
	[TipAreaConst.AREAS.A3] = {
		NormalText = {
			resKey = "normalText",
			testParam = {
				desc = "测试提示"
			}
		}
	},
	[TipAreaConst.AREAS.B] = {
		ItemRepeatObtain = {
			priority = 99,
			resKey = "itemRepeatObtain",
			testParam = {
				num = 87,
				id = 552000,
				piecesId = 551000
			}
		},
		HelpTips = {
			priority = 10,
			resKey = "helpTips",
			testParam = {
				helpId = 100
			}
		},
		UnderTips = {
			resKey = "underTips",
			priority = 1
		},
		WorldRaceExit = {
			priority = 21,
			resKey = "racingExit",
			testParam = {
				endTime = 0
			}
		},
		CompletionPrompt = {
			priority = 20,
			resKey = "completionPrompt",
			testParam = {
				templateId = 1001100,
				pointNum = 100
			}
		},
		badgeRepeatObtain = {
			resKey = "badgeRepeatObtain",
			priority = 101
		},
		GainCrop = {
			priority = 5,
			resKey = "gainCrop",
			testParam = {
				itemId = 1
			}
		}
	},
	[TipAreaConst.AREAS.BI] = {
		AIHelperTips = {
			priority = 1,
			resKey = "aiHelperTips",
			testParam = {
				id = 1004103
			}
		},
		NewClueTips = {
			priority = 2,
			resKey = "newClueTips",
			testParam = {
				questId = 3705043
			}
		},
		ControlPanel = {
			priority = 3,
			resKey = "controlPanel",
			testParam = {
				text = "测试"
			}
		},
		PetConjunctionTips = {
			resKey = "petConjunctionTips",
			priority = 4
		}
	},
	[TipAreaConst.AREAS.CF] = {
		ShortCutKey = {
			priority = 1,
			fixed = true,
			resKey = "shortCutKey"
		}
	},
	[TipAreaConst.AREAS.C] = {
		PropObtain = {
			priority = 10,
			resKey = "propObtain",
			testParam = {
				id = 1000,
				num = 10
			}
		},
		QuickUse = {
			resKey = "quickUse",
			priority = 11
		},
		FriendOnLine = {
			resKey = "friendOnLine",
			priority = 12
		},
		HomeBookUnlock = {
			priority = 12,
			resKey = "homeBookUnlock",
			testParam = {
				itemId = 4001000,
				duration = 5
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		},
		PetObtain = {
			resKey = "petObtain",
			priority = 54
		},
		MultiPetObtains = {
			resKey = "petObtains",
			priority = 53
		},
		PetEvolve = {
			resKey = "petEvolve",
			priority = 20
		},
		PetResearch = {
			resKey = "petResearch",
			priority = 51
		},
		ExplorePetReplace = {
			resKey = "petAbility",
			priority = 52
		},
		GiftTips = {
			resKey = "giftTips",
			priority = 25
		},
		ScreenCaptureShare = {
			priority = 32,
			resKey = "screenCaptureShareUContainer",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		}
	},
	[TipAreaConst.AREAS.CI] = {
		TeamInvite = {
			priority = 60,
			resKey = "friendInvite",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		},
		PvpInvite = {
			priority = 61,
			resKey = "pvpInvite",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		},
		NpcCall = {
			priority = 1,
			resKey = "npcCall",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		},
		LuckyPropObtain = {
			resKey = "luckyPropGet",
			priority = 10
		}
	},
	[TipAreaConst.AREAS.M] = {
		PreciousProp = {
			resKey = "preciousProp",
			priority = 10
		},
		QuestChapter = {
			resKey = "questChapter",
			priority = 11
		},
		PetFirstShow = {
			resKey = "petFirstShow",
			priority = 12
		}
	},
	[TipAreaConst.AREAS.MI] = {
		PropsObtain = {
			resKey = "propsObtain",
			priority = 10
		}
	},
	[TipAreaConst.AREAS.PA2] = {
		DropHint = {
			priority = 20,
			resKey = "dropHint",
			testParam = {
				progressDuration = 5,
				str = "You got a rare item!"
			}
		}
	}
}
TipAreaConst.TipItemFlag = {
	ItemFlag_HideFixed = 1,
	ItemFlag_Default = 0,
	ItemFlag_BigWhiteBall = 102,
	ItemFlag_SkillFreeAim = 101,
	ItemFlag_NoHUD = 100,
	ItemFlag_Mobile = 99
}
TipAreaConst.ITEM_RUN_STATE = {
	WAITING = 2,
	RUN_FIXED = 1,
	EMPTY = 0,
	RUN_QUEUE = 3
}
TipAreaConst.GMKeyMaps = {
	"TOPTipArea_PvpInviteState",
	"TOPTipArea_PvpPreparation",
	"TOPTipArea_HomeName",
	"TOPTipArea_CountDown",
	"TOPTipArea_TimeViolent",
	"TOPTipArea_CommonTimer",
	"TOPTipArea_BossTitle",
	"TOPTipArea_GetEggLimitedTime",
	"TOPTipArea_GrabEggWaitingInfo",
	"A1TipArea_POIPop",
	"A1TipArea_QuestComplete",
	"A1TipArea_TowerResultWin",
	"A1TipArea_TowerResultWave",
	"A1TipArea_TowerResultStart",
	"A1TipArea_MapAreaUnlockTip",
	"A1TipArea_ArchaicCharacter",
	"A1TipArea_BossFirstKill",
	"A1TipArea_GrabEggsIncubator",
	"A1TipArea_TransferEgg",
	"A1TipArea_BossCatchWarning",
	"A1TipArea_CountDownLimitedTime",
	"A1TipArea_HomeSeasonCelebration",
	"A1TipArea_EventSeason",
	"A1TipArea_EventReturn",
	"A1ITipArea_PlayerExpChanged",
	"A1ITipArea_ItemObtain",
	"A2TipArea_OutCombatProgress",
	"A2TipArea_BossMechanismTips",
	"A2TipArea_WorldRankingTips",
	"A2TipArea_BossMechanismProgress",
	"A2TipArea_BattleRoomMechanismTips",
	"A2TipArea_DungeonTips",
	"A2TipArea_POIPopArea",
	"A2TipArea_BossCatchTips",
	"A3TipArea_NormalText",
	"BTipArea_ItemRepeatObtain",
	"BTipArea_HelpTips",
	"BTipArea_UnderTips",
	"BTipArea_CompletionPrompt",
	"BTipArea_GainCrop",
	"BITipArea_AIHelperTips",
	"BITipArea_ControlPanel",
	"BITipArea_NewClueTips",
	"CFTipArea_ShortCutKey",
	"CTipArea_PropObtain",
	"CTipArea_QuickUse",
	"CTipArea_FriendOnLine",
	"CTipArea_HomeBookUnlock",
	"CTipArea_PetObtain",
	"CTipArea_MultiPetObtains",
	"CTipArea_PetEvolve",
	"CTipArea_PetResearch",
	"CTipArea_ExplorePetReplace",
	"CTipArea_GiftTips",
	"CITipArea_TeamInvite",
	"CITipArea_PvpInvite",
	"CITipArea_NpcCall",
	"CITipArea_LuckyPropObtain",
	"MTipArea_PreciousProp",
	"MTipArea_QuestChapter",
	"MITipArea_PropsObtain",
	"PA2TipArea_DropHint"
}

return TipAreaConst
