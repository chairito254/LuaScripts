-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\GrabEggCollectionConst.lua

local showcaseGroupBySeason = require("Common.Const.GrabEggCollectionConst")
local GrabEggCollectionConst = {
	SCENE_CLASS = "IllustratedGuideScene",
	DEFAULT_SEASON_ID = 2,
	SEASONS = {
		{
			defaultSlotLocation = "100106",
			rewardBarPage = 0,
			sceneResId = "$P_IllustratedGuide_Scene.prefab",
			sceneName = "IllustratedGuideScene",
			seasonName = "S1",
			seasonId = 1,
			caseId = showcaseGroupBySeason[1],
			navigationRows = {
				{
					100101
				},
				{
					100102,
					100103,
					100104
				},
				{
					100108,
					100105,
					100106,
					100107,
					100109
				},
				{
					100110,
					100111
				}
			},
			arrowOffsets = {
				[100106] = -40,
				[100105] = 20,
				[100103] = -40
			},
			cameraFocusOffsets = {
				[100102] = {
					y = 0.3
				},
				[100103] = {
					y = 0.3
				},
				[100106] = {
					y = 0.3
				}
			},
			boundsSizeScales = {
				[100103] = {
					y = 0.8,
					z = 0.8,
					x = 0.8
				}
			},
			placeTipOffsets = {
				[100102] = 80
			}
		},
		{
			defaultSlotLocation = "100203",
			rewardBarPage = 1,
			sceneResId = "$P_IllustratedGuide_S2_Scene.prefab",
			sceneName = "IllustratedGuideScene_S2",
			seasonName = "S2",
			seasonId = 2,
			caseId = showcaseGroupBySeason[2],
			navigationRows = {
				{
					100201
				},
				{
					100202,
					100203,
					100204
				},
				{
					100205,
					100206,
					100207
				}
			},
			arrowOffsets = {
				[100201] = {
					y = 40,
					x = -125
				},
				[100203] = {
					y = -240
				}
			},
			cameraFocusOffsets = {
				[100201] = {
					y = 0.4,
					x = -0.3
				},
				[100202] = {
					y = 0.25,
					x = 0.12
				},
				[100203] = {
					y = 0.35
				},
				[100204] = {
					y = 0.35
				},
				[100205] = {
					x = 0.12
				},
				[100206] = {
					y = 0.3
				}
			},
			boundsMinSizes = {
				[100201] = {
					y = 0.35,
					z = 0.35,
					x = 1.1
				}
			},
			worldBoundsPickingSlots = {
				[100201] = true
			},
			placeTipOffsets = {
				[100201] = {
					y = -105,
					x = -185
				},
				[100203] = {
					y = 180,
					x = -15
				},
				[100204] = {
					y = -70,
					x = -100
				},
				[100205] = {
					y = 55,
					x = -20
				},
				[100207] = {
					y = -95
				}
			}
		}
	}
}

return GrabEggCollectionConst
