-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\TipAreaConst.lua

local TipAreaConst = {}

TipAreaConst.TICK_INTERVAL = 0.02
TipAreaConst.RECYCLE_TIMEOUT = 5
TipAreaConst.RECYCLE_CHECK_INTERVAL = 0.1
TipAreaConst.RECYCLE_REASON = {
	NORMAL = "normal",
	ERROR = "error",
	DESTROY = "destroy",
	FORCE = "force",
	TIMEOUT = "timeout"
}
TipAreaConst.AREAS = {
	CF = "CFTipArea",
	CI = "CITipArea",
	BI = "BITipArea",
	B = "BTipArea",
	A3 = "A3TipArea",
	PA2 = "PA2TipArea",
	A2 = "A2TipArea",
	MI = "MITipArea",
	A1I = "A1ITipArea",
	M = "MTipArea",
	A1 = "A1TipArea",
	C = "CTipArea",
	TOP = "TOPTipArea"
}
TipAreaConst.UITipAreaFlag = {
	AreaFlag_BIShow = "BIShow",
	AreaFlag_A3Show = "A3Show",
	AreaFlag_A1IShow = "A1IShow",
	AreaFlag_A2Show = "A2Show",
	AreaFlag_A1Show = "A1Show",
	AreaFlag_WorldRaceDungeon = "WorldRaceDungeon",
	AreaFlag_SeasonOpenTip = "SeasonOpenTip",
	AreaFlag_PanelHide = "PanelHide",
	AreaFlag_FullScreen = "FullScreen",
	AreaFlag_PetFirstShow = "PetFirstShow",
	AreaFlag_Level = "Level",
	AreaFlag_DialogueGraph = "Dialogue",
	AreaFlag_Quest = "Quest",
	AreaFlag_Default = "Default",
	AreaFlag_Cutscene = "Cutscene",
	AreaFlag_Force = "Force",
	AreaFlag_CustomAreaShow = "CustomAreaShow",
	AreaFlag_CIShow = "CIShow",
	AreaFlag_CShow = "CShow"
}
TipAreaConst.EDGE_AREAS = {
	Challenge = "Edge_Challenge",
	Quest = "Edge_Quest",
	Target = "Edge_Target",
	QuestArea = "Edge_QuestArea"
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
		maxRunItemNum = 3,
		priority = 1,
		resKey = "topArea",
		customAreaShow = {
			TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
			TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
		}
	},
	[TipAreaConst.AREAS.A1] = {
		priority = 9,
		resKey = "a1Area"
	},
	[TipAreaConst.AREAS.A1I] = {
		priority = 10,
		resKey = "a1IArea"
	},
	[TipAreaConst.AREAS.A2] = {
		maxRunItemNum = 2,
		priority = 8,
		resKey = "a2Area"
	},
	[TipAreaConst.AREAS.A3] = {
		priority = 1,
		resKey = "a3Area"
	},
	[TipAreaConst.AREAS.B] = {
		priority = 1,
		resKey = "bArea"
	},
	[TipAreaConst.AREAS.BI] = {
		priority = 1,
		resKey = "bIArea"
	},
	[TipAreaConst.AREAS.CF] = {
		priority = 1,
		resKey = "cFArea"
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
		priority = 11,
		resKey = "empty"
	},
	[TipAreaConst.AREAS.MI] = {
		priority = 12,
		resKey = "empty"
	},
	[TipAreaConst.AREAS.PA2] = {
		priority = 1,
		resKey = "pA2Area"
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
			fixed = true,
			priority = 1,
			resKey = "homeName",
			testParam = {
				name = "测试Home"
			}
		},
		CountDown = {
			priority = 11,
			resKey = "countDown",
			testParam = {
				useGameTime = true,
				infoText = "测试倒计时",
				duration = 5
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
				useGameTime = true,
				infoText = "测试狂暴倒计时",
				duration = 5
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		BossTitle = {
			fixed = true,
			priority = 5,
			resKey = "bossBlood",
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_A1Show,
				TipAreaConst.UITipAreaFlag.AreaFlag_A1IShow
			}
		},
		GetEggLimitedTime = {
			priority = 8,
			resKey = "getEggLimitedTime",
			fixed = true,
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
			priority = 8,
			resKey = "waitingInfo",
			fixed = true,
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
			priority = 1,
			resKey = "pOINew"
		},
		QuestComplete = {
			priority = 11,
			resKey = "questComplete",
			testParam = {
				id = 1202075,
				duration = 5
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
			fixed = true,
			priority = 0,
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
				rank = 1,
				duration = 2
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
			rootReference = true,
			priority = 103,
			resKey = "eventTipsUContainer"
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
				title = "测试限时",
				duration = 5
			}
		},
		HomeSeasonCelebration = {
			priority = 100,
			resKey = "HomeSeasonCelebration",
			testParam = {
				title = "庆典准备中",
				duration = 600
			}
		},
		QuestSectionAccept = {
			priority = 50,
			resKey = "questSectionAccept",
			testParam = {
				questId = 1202075,
				duration = 3
			}
		}
	},
	[TipAreaConst.AREAS.A1I] = {
		MapTips = {
			priority = 100,
			resKey = "mapTipsUContainer"
		},
		PlayerExpChanged = {
			priority = 56,
			resKey = "playerExpChanged",
			hidAreas = {
				TipAreaConst.AREAS.A2,
				TipAreaConst.AREAS.A3
			},
			testParam = {
				oldLevel = 10,
				maxExp = 200,
				addExp = 120,
				curExp = 100,
				oldExp = 100,
				batch = true,
				isLvUp = true,
				newLevel = 11
			}
		},
		ItemObtain = {
			priority = 99,
			resKey = "itemObtain"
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
				text = "测试竞速提示",
				colorPage = 0
			}
		},
		BossMechanismProgress = {
			priority = 13,
			resKey = "bossMechanismProgress",
			testParam = {
				text = "测试",
				countDownDuration = 5
			}
		},
		BattleRoomMechanismTips = {
			priority = 15,
			resKey = "battleRoomMechanismTips",
			testParam = {
				text = "测试道馆机制提示",
				duration = 3
			}
		},
		DungeonTips = {
			priority = 14,
			resKey = "dungeonTips",
			testParam = {
				text = "测试",
				countDownDuration = 5
			}
		},
		POIPopArea = {
			priority = 1,
			resKey = "poiAreaTips"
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
				piecesId = 551000,
				id = 552000,
				num = 87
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
			priority = 1,
			resKey = "underTips"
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
				pointNum = 100,
				templateId = 1001100
			}
		},
		badgeRepeatObtain = {
			priority = 101,
			resKey = "badgeRepeatObtain"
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
			priority = 4,
			resKey = "petConjunctionTips"
		}
	},
	[TipAreaConst.AREAS.CF] = {
		ShortCutKey = {
			fixed = true,
			priority = 1,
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
			priority = 11,
			resKey = "quickUse"
		},
		FriendOnLine = {
			priority = 12,
			resKey = "friendOnLine"
		},
		HomeBookUnlock = {
			priority = 12,
			resKey = "homeBookUnlock",
			testParam = {
				duration = 5,
				itemId = 4001000
			},
			customAreaShow = {
				TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen
			}
		},
		PetObtain = {
			priority = 54,
			resKey = "petObtain"
		},
		MultiPetObtains = {
			priority = 53,
			resKey = "petObtains"
		},
		PetEvolve = {
			priority = 20,
			resKey = "petEvolve"
		},
		PetResearch = {
			priority = 51,
			resKey = "petResearch"
		},
		ExplorePetReplace = {
			priority = 52,
			resKey = "petAbility"
		},
		GiftTips = {
			priority = 25,
			resKey = "giftTips"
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
			priority = 10,
			resKey = "luckyPropGet"
		}
	},
	[TipAreaConst.AREAS.M] = {
		PreciousProp = {
			priority = 10,
			resKey = "preciousProp"
		},
		QuestChapter = {
			priority = 11,
			resKey = "questChapter"
		},
		PetFirstShow = {
			priority = 12,
			resKey = "petFirstShow"
		}
	},
	[TipAreaConst.AREAS.MI] = {
		PropsObtain = {
			priority = 10,
			resKey = "propsObtain"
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
	ItemFlag_SplineTeleport = 103,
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
	"A1TipArea_QuestSectionAccept",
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
	"BTipArea_WeeklyBossCompletionPrompt",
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
