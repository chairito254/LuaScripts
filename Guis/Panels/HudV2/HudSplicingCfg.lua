-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\HudSplicingCfg.lua

local cfg = {}

cfg.HudType = {
	OffLine = "OffLine",
	HomeLand = "Homeland",
	Ark = "Ark",
	WorldRace = "WorldRace",
	World = "World"
}
cfg.LayoutName = {
	LU = "LU",
	RD = "RD",
	RM = "RM",
	RU = "RU",
	MU = "MU",
	MD = "MD",
	LD = "LD",
	LM = "LM"
}
cfg.SubCanvasMode = {
	Interactive = 2,
	RenderOnly = 1
}
cfg.SceneConfig = {
	[cfg.HudType.World] = {
		[cfg.LayoutName.LU] = {
			resId = "$UI_Node_Hud_LeftTopPanel.prefab",
			parentNode = "uiNode",
			subCanvasMode = cfg.SubCanvasMode.Interactive
		},
		[cfg.LayoutName.LM] = {
			parentNode = "uiNode"
		},
		[cfg.LayoutName.LD] = {
			resId = "$UI_Node_Hud_Ball_PC.prefab",
			mobileResId = "$UI_Node_Hud_Function_Mobile.prefab",
			parentNode = "uiNode",
			subCanvasMode = cfg.SubCanvasMode.Interactive
		},
		[cfg.LayoutName.MD] = {
			parentNode = "uiNode"
		},
		[cfg.LayoutName.RU] = {
			parentNode = "uiNode"
		},
		[cfg.LayoutName.RM] = {
			parentNode = "uiNode"
		},
		[cfg.LayoutName.RD] = {
			parentNode = "uiNode"
		},
		[cfg.LayoutName.MU] = {
			parentNode = "uiNode"
		}
	},
	[cfg.HudType.WorldRace] = {},
	[cfg.HudType.Ark] = {
		[cfg.LayoutName.LM] = {
			isEmpty = true
		},
		[cfg.LayoutName.MD] = {
			isEmpty = true
		}
	},
	[cfg.HudType.HomeLand] = {
		[cfg.LayoutName.LM] = {
			isEmpty = true
		}
	},
	[cfg.HudType.OffLine] = {
		[cfg.LayoutName.LU] = {
			isEmpty = true
		},
		[cfg.LayoutName.LM] = {
			isEmpty = true
		},
		[cfg.LayoutName.LD] = {
			resId = "$UI_Node_Hud_Ball_PC.prefab",
			parentNode = "uiNode",
			subCanvasMode = cfg.SubCanvasMode.Interactive
		},
		[cfg.LayoutName.MD] = {
			isEmpty = true
		},
		[cfg.LayoutName.RU] = {
			isEmpty = true
		},
		[cfg.LayoutName.RM] = {
			isEmpty = true
		},
		[cfg.LayoutName.RD] = {
			parentNode = "uiNode"
		}
	}
}
cfg.componentName = {
	mobileCarryEntOperate = "mobileCarryEntOperate",
	interactSign = "interactSign",
	aimMobile = "aimMobile",
	robEggSprite = "robEggSprite",
	TowerInfo = "TowerInfo",
	pvpTeamRank = "pvpTeamRank",
	bossRushBtnInfo = "bossRushBtnInfo",
	bossRushInfo = "bossRushInfo",
	mobileAddonBtn = "mobileAddonBtn",
	interactGesture = "interactGesture",
	formulaTracking = "FormulaTracking",
	playerDuelInCombat = "playerDuelInCombat",
	npcDuelInCombat = "npcDuelInCombat",
	aimSense = "aimSense",
	aim = "aim",
	exploreBtn = "exploreBtn",
	focus = "focus",
	team = "team",
	mobileBallBtn = "mobileBallBtn",
	mobileExplore = "MobileExplore",
	mobileSkill = "MobileSkillRD",
	mobile3C = "Mobile3C",
	mobileHpFuse = "MobileHpFuse",
	quitBtn = "quitBtn",
	aiHelperLit = "AIHelperLit",
	carryEntOperate = "carryEntOperate",
	quickChat = "quickChat",
	miniMapV2 = "miniMapV2",
	syncope = "syncope",
	skillRD = "skillRD",
	ball = "ball",
	funcList = "funcList",
	homeFunc = "homeFunc",
	hp = "hp",
	mobilePetList = "mobilePetList",
	petList = "petList",
	worldRaceRaceInfo = "worldRaceRaceInfo",
	chatBullet = "chatBullet",
	temperature = "temperature",
	focusFrame = "focusFrame",
	switchMode = "switchMode"
}
cfg.resConfig = {
	[cfg.componentName.worldRaceRaceInfo] = {
		resId = "$UI_Node_HUD_Racing_Ranking.prefab",
		parentNode = "uiNode"
	},
	[cfg.componentName.petList] = {
		resId = "$UI_Pb_Hud_Mate.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobilePetList] = {
		resId = "$UI_Pb_Hud_Mate.prefab",
		topSibling = true,
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.hp] = {
		resId = "$UI_Node_HUD_HP.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobileHpFuse] = {
		resId = "$UI_Node_FuseBtnPanel_Mobile.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.homeFunc] = {
		resId = "$UI_Pb_Home_Function.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.funcList] = {
		resId = "$UI_Pb_Hud_Function.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.skillRD] = {
		resId = "$UI_Node_Hud_BtnPanel_PC.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.quickChat] = {
		resId = "$UI_Node_Hud_ChatBubble.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.carryEntOperate] = {
		resId = "$UI_Node_BattleUI_SimpleBtn.prefab",
		parentNode = "uiNode",
		excludedComponent = {
			cfg.componentName.exploreBtn
		}
	},
	[cfg.componentName.mobileSkill] = {
		resId = "$UI_Node_Hud_BtnSkillPanel_Mobile.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobile3C] = {
		resId = "$UI_Node_Hud_MainBtnPanel_Mobile.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobileBallBtn] = {
		resId = "$UI_Node_Hud_BallBtnPanel_Mobile.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.focus] = {
		resId = "$UI_Pb_Hud_Focus.prefab",
		parentNode = "uiWorldNode"
	},
	[cfg.componentName.exploreBtn] = {
		resId = "$UI_Node_Hud_PanelExplore.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.aim] = {
		resId = "$UI_Node_Hud_Aim.prefab",
		parentNode = "uiWorldNode",
		subCanvasMode = cfg.SubCanvasMode.RenderOnly
	},
	[cfg.componentName.aimSense] = {
		resId = "$UI_Node_Hud_Frame_Sense.prefab",
		parentNode = "uiCoverNode"
	},
	[cfg.componentName.npcDuelInCombat] = {
		resId = "$UI_Node_HUD_BattleRoom_Toast.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.RenderOnly
	},
	[cfg.componentName.playerDuelInCombat] = {
		resId = "$UI_Node_HUD_BattleRoom_Toast.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.RenderOnly
	},
	[cfg.componentName.interactGesture] = {
		resId = "$UI_Pb_EmoticonPanel.prefab",
		parentNode = "uiNode",
		excludedComponent = {
			cfg.componentName.skillRD,
			cfg.componentName.mobileSkill,
			cfg.componentName.aim,
			cfg.componentName.mobileBallBtn,
			cfg.componentName.mobile3C,
			cfg.componentName.exploreBtn
		},
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobileAddonBtn] = {
		resId = "$UI_Node_Hud_AddonPanel_Mobile.prefab",
		parentNode = "uiNode"
	},
	[cfg.componentName.bossRushInfo] = {
		resId = "$UI_Node_Hud_BossMod.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.TowerInfo] = {
		resId = "$UI_Node_Hud_Quest_ModTower.prefab",
		parentNode = "uiNode"
	},
	[cfg.componentName.robEggSprite] = {
		resId = "$UI_Node_Hud_AddonPanel_GrabEggs.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.mobileExplore] = {
		resId = "$UI_Node_Hud_BattleUI_Explore_Mobile.prefab",
		parentNode = "uiNode"
	},
	[cfg.componentName.aimMobile] = {
		resId = "$UI_Node_Hud_AimPanel_Mobile.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.Interactive
	},
	[cfg.componentName.interactSign] = {
		resId = "$UI_Node_Hud_Interaction_Sign_Root.prefab",
		parentNode = "uiWorldNode"
	},
	[cfg.componentName.mobileCarryEntOperate] = {
		resId = "$UI_Node_Hud_InteractionBtn.prefab",
		parentNode = "uiNode",
		excludedComponent = {
			cfg.componentName.exploreBtn
		}
	},
	[cfg.componentName.switchMode] = {
		resId = "$UI_Pb_Switch.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.RenderOnly
	},
	[cfg.componentName.focusFrame] = {
		resId = "$UI_Node_Hud_FocusFrame.prefab",
		parentNode = "uiWorldNode"
	},
	[cfg.componentName.syncope] = {
		resId = "$UI_Node_Hud_PanelSyncope.prefab",
		parentNode = "uiNode"
	},
	[cfg.componentName.chatBullet] = {
		resId = "$UI_Node_Hud_ChatBarrage.prefab",
		parentNode = "uiNode",
		subCanvasMode = cfg.SubCanvasMode.RenderOnly
	}
}
cfg.mobileResConfig = {}

return cfg
