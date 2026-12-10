-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\SceneUIPreloadConst.lua

local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local SceneUIPreloadConst = {}

function SceneUIPreloadConst.getHudPrefab(componentName)
	local config = assert(HudSplicingCfg.resConfig[componentName], "Missing HUD preload configuration: " .. tostring(componentName))
	local path = config.resId

	assert(type(path) == "string" and path ~= "", "Invalid HUD preload resId: " .. tostring(componentName))

	return path
end

function SceneUIPreloadConst.getPrefabPaths(config)
	local paths = {}

	local function addPath(path)
		assert(type(path) == "string" and path ~= "", "Invalid UI preload resource for " .. tostring(config.module) .. " at index " .. tostring(#paths + 1))

		paths[#paths + 1] = path
	end

	for _, uiId in ipairs(config.uiIds or EMPTY_TABLE) do
		local uiConfig = assert(UIConst.UI_CONFIGS[uiId], "Missing UI preload configuration: " .. tostring(uiId))

		addPath(assert(uiConfig.resID, "Missing UI preload resource: " .. tostring(uiId)))

		if uiConfig.uiSceneResId then
			addPath(uiConfig.uiSceneResId)
		end
	end

	for _, path in ipairs(config.prefabs or EMPTY_TABLE) do
		addPath(path)
	end

	return paths
end

SceneUIPreloadConst.PET_MANAGEMENT = {
	normalPrewarmDelay = 0.3,
	module = "SceneUI/PetManagement",
	normalPrewarmCount = 10,
	prefabs = {
		"$UI_Node_PetHead_Manage160.prefab",
		"$UI_PanelCP.prefab",
		"$UI_PetQuality.prefab",
		"$UI_Com_RedTag_New.prefab"
	},
	filterCreation = {
		budgetMs = 5,
		maxCreatesPerFrame = 12,
		prewarmCount = 10,
		placeholderIndex = 2
	}
}
SceneUIPreloadConst.GRAB_EGG = {
	module = "SceneUI/GrabEgg",
	uiIds = {
		UIConst.UI_ID_GRAB_EGGS_BAG
	},
	prefabs = {
		SceneUIPreloadConst.getHudPrefab(HudSplicingCfg.componentName.robEggSprite),
		"$UI_Node_GrabEggs_PlayerBagWidget.prefab",
		"$UI_Node_GarbEggs_Robot.prefab",
		"$UI_Node_GrabEggs_PlayerBagWidget_Search.prefab"
	}
}
SceneUIPreloadConst.RACING_TEMPLE = {
	module = "SceneUI/RacingTemple",
	uiIds = {
		UIConst.UI_ID_RACING_DUNGEON
	},
	prefabs = {
		"$UI_Node_CountDown_Single.prefab",
		"$UI_Node_RacingDungeon_CountDown.prefab",
		"$UI_Node_RacingDungeon_Begin.prefab",
		"$UI_Node_RacingDungeon_Finish.prefab"
	}
}
SceneUIPreloadConst.BY_SPACE_TYPE = {
	[Const.SPACE_TYPE_ROBEGG] = SceneUIPreloadConst.GRAB_EGG,
	[Const.SPACE_TYPE_ROBEGG_UNDERGROUND] = SceneUIPreloadConst.GRAB_EGG,
	[Const.SPACE_TYPE_ROGUE_DUNGEON] = {
		module = "SceneUI/Rogue",
		uiIds = {
			UIConst.UI_ID_ROG_BUFF_SELECT
		},
		prefabs = {
			SceneUIPreloadConst.getHudPrefab(HudSplicingCfg.componentName.TowerInfo)
		}
	},
	[Const.SPACE_TYPE_BOSS_RUSH] = {
		module = "SceneUI/BossRush",
		uiIds = {
			UIConst.UI_ID_TEAM_ROOM,
			UIConst.UI_ID_BOSS_RUSH_BATTLE_RESULT
		},
		prefabs = {
			"$UI_Pb_TeamRoom_Frame.prefab",
			"$UI_Node_TeamRoom_Four.prefab",
			"$UI_Node_Hud_ChatBarrage.prefab",
			"$UI_Node_TeamRoom_GrabEggs_Btn.prefab",
			"$UI_Node_TeamRoom_Boss_Frame.prefab",
			"$UI_Node_TeamRoom_Target.prefab",
			"$UI_Node_TeamRoom_Chat.prefab",
			SceneUIPreloadConst.getHudPrefab(HudSplicingCfg.componentName.bossRushInfo)
		}
	},
	[Const.SPACE_TYPE_PVP_DUNGEON] = {
		module = "SceneUI/PVP",
		uiIds = {
			UIConst.UI_ID_PVP_BATTLE
		}
	}
}
SceneUIPreloadConst.BY_SCENE_ID = {
	[2008] = SceneUIPreloadConst.RACING_TEMPLE,
	[2028] = SceneUIPreloadConst.RACING_TEMPLE
}

return SceneUIPreloadConst
