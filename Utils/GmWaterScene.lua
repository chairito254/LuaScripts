-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\GmWaterScene.lua

local Const = require("Common.Const.Const")
local QuestCommonUtils = require("Common.Utils.QuestCommonUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local ClientUtils = require("Utils.ClientUtils")
local UIConst = require("Const.UIConst")
local Time = require("Core.Common.Time")
local TimerManager = require("Core.Timer.TimerManager")
local logger = require("Core.Log.LoggerManager").getLogger("GmWaterScene")
local GmWaterScene = {}
local SCENE = 3003
local ENTRY_QUEST = 6205012
local TREE_QUEST = 6204080
local TREE_CONDITION = 1202125
local FIRST_PORTAL = 91333495
local TREE_PORTAL = 91012179
local TREE = 200027
local TREE_GRAPH = 91136882
local QUEST_GRAPH = 91136880
local TREE_TIMELINE = "P_TL_Water_P14_TeleportFlower"
local active

local function canEnter()
	return SceneUtils.checkSceneEnterCondition(pg.me, SCENE)
end

local function canOpenTree()
	return pg.me.triggerMap:isCompleteOrMeetCondition(TREE_CONDITION)
end

local function treeActive()
	local info = pg.me.leylineTreeInfoMap[TREE]

	return info ~= nil and info.leylineTreeLevel >= 0
end

local function markOpen(markType, id)
	return pg.me.mapMarkStatusMap:getStatus(SCENE, markType, id) >= Const.MAP_MARK_STATUS_UNLOCKED
end

local function interact(portal, action)
	for _, units in pairs(pg.game.interaction.unitMap) do
		for _, unit in ipairs(units) do
			if unit.actionPrototypeId == action then
				local ent = unit:getEntity()

				if ent and ent.sandboxId == portal and unit:canInteractive() and unit:checkConditionId() then
					unit:doInteract()

					return true
				end
			end
		end
	end

	return false
end

local function skipGraph(id)
	local cmd = pg.game.dialogue.dialogueRunningList[id]

	if cmd and cmd:canSkip() and not cmd:isSkipping() then
		cmd:startSkip()
	end

	return cmd ~= nil or pg.game.dialogue:isDialogueGraphPrepareToPlay(id)
end

local function getTreeEntity()
	local entityId = pg.me.space.leylineTreeMap[TREE]

	return entityId and pg.getEntity(entityId)
end

local function treePresentationFinished()
	if skipGraph(QUEST_GRAPH) then
		return false
	end

	local ui = pg.global.ui
	local panel = ui:tryGetCtrlByUid(UIConst.UI_ID_SKIP_PANEL)
	local info = panel and panel.info

	if info and info.skipInfoKey == TREE_TIMELINE and panel:checkUIShow() and panel.canSkip and not panel.isShowConfirmMsg and info.skipFunc then
		local skip = info.skipFunc

		if info.startSkipFunc then
			info.startSkipFunc()
		end

		panel:dismiss()
		skip()
	end

	if skipGraph(TREE_GRAPH) then
		return false
	end

	local tree = getTreeEntity()

	return treeActive() and markOpen(Const.MAP_MARK_LEYLINETREE, TREE_PORTAL) and tree and (tree.ownerId ~= pg.me.id or tree.level >= 0)
end

local function atPortal(portal, radius)
	if pg.me.space.sceneId ~= SCENE then
		return false
	end

	local found, pos = ClientUtils.getPortalPosInfo(SCENE, portal)

	return found and radius > Vector3.Distance(pg.me:getPosition(), pos)
end

local function travel(run, portal)
	if run.sent then
		return
	end

	run.sent = true
	run.travelling = true

	logger:info("3003 GM 传送 portal=%s", portal)
	run.teleport(SCENE, portal)
end

local function acceptIfNeeded(run, questId, ignoreEvents)
	if run.sent or QuestCommonUtils.questAccepted(pg.me, questId) then
		return
	end

	run.sent = true

	local stage = run.stage

	logger:info("3003 GM 接任务 quest=%s", questId)
	pg.me:doGmCmd2("playerQuestAccept", {
		questId,
		0,
		ignoreEvents
	}, function(result)
		if active ~= run or run.stage ~= stage then
			return
		end

		logger:info("3003 GM 接任务回执 quest=%s result=%s", questId, tostring(result))

		if result ~= "success" then
			run.failure = string.format("任务 %s 接取失败，服务端回执 %s", questId, tostring(result))
		end
	end)
end

local ENTRY = "检查进岛条件 6205012"
local REPAIR = "同步地脉树地图点"
local QUEST = "接取任务 6204080"
local FIRST = "抵达传送点 91333495"
local UNLOCK = "解锁传送点 91333495"
local MAP = "等待传送点开图表现"
local ARRIVE = "抵达树旁 91012179"
local SUBMIT = "抵达潮汐之柱顶并交付 6204080"
local INTERACT = "地脉树交互"
local PRESENT = "地脉树激活与演出收尾"
local DONE = "完成"
local steps = {}

steps[ENTRY] = function(run)
	if not canEnter() then
		acceptIfNeeded(run, ENTRY_QUEST, 2)

		return
	end

	if not treeActive() then
		return QUEST
	end

	if markOpen(Const.MAP_MARK_LEYLINETREE, TREE_PORTAL) then
		run.teleport(SCENE, 0)

		return DONE
	end

	return REPAIR
end
steps[REPAIR] = function(run)
	if pg.me.space.sceneId ~= SCENE then
		travel(run, 0)

		return
	end

	if run.travelling then
		run.travelling = false
		run.sent = false
	end

	run.inWaterScene = true

	if markOpen(Const.MAP_MARK_LEYLINETREE, TREE_PORTAL) then
		return DONE
	end

	if not run.sent then
		run.sent = true

		pg.me:doGmCmd("unlockMapMark", Const.MAP_MARK_LEYLINETREE, TREE_PORTAL, Const.MAP_MARK_STATUS_UNLOCKED)
	end
end
steps[QUEST] = function(run)
	if canOpenTree() or QuestCommonUtils.questAccepted(pg.me, TREE_QUEST) then
		return FIRST
	end

	acceptIfNeeded(run, TREE_QUEST, 0)
end
steps[FIRST] = function(run)
	if not run.needsUnlock and markOpen(0, FIRST_PORTAL) then
		return MAP
	end

	run.needsUnlock = true

	if atPortal(FIRST_PORTAL, run.sent and 6 or 1.5) then
		run.travelling = false
		run.inWaterScene = true

		return UNLOCK
	end

	travel(run, FIRST_PORTAL)
end
steps[UNLOCK] = function(run)
	if markOpen(0, FIRST_PORTAL) then
		return MAP
	end

	if not run.sent then
		run.sent = interact(FIRST_PORTAL, 785)
	end
end
steps[MAP] = function(run)
	if pg.me.space.sceneId ~= SCENE then
		return ARRIVE
	end

	local mapSystem = pg.game.map
	local areaId = pg.me:getFirstInAreaId(FIRST_PORTAL, mapSystem:getMarkInfo(FIRST_PORTAL))

	if areaId and mapSystem.curUnlockedLargeAreaId == areaId then
		return
	end

	if run.needsUnlock and areaId and not pg.me:getAreaFirstInData(areaId) then
		return
	end

	if run.needsUnlock or atPortal(FIRST_PORTAL, 6) then
		local map = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_MAP)

		if map and map:checkUIOpen() and map.isUnlockArea then
			if map.bitMaskComponent and (not map.activatedVX or not map.view:checkInstanceExists(map.activatedVX.gameObject)) then
				map:closePanel()
			end

			return
		end
	end

	return ARRIVE
end
steps[ARRIVE] = function(run)
	if run.sent and atPortal(TREE_PORTAL, 6) then
		run.travelling = false
		run.inWaterScene = true

		return SUBMIT
	end

	travel(run, TREE_PORTAL)
end
steps[SUBMIT] = function()
	if canOpenTree() then
		return INTERACT
	end
end
steps[INTERACT] = function()
	if skipGraph(QUEST_GRAPH) then
		return
	end

	local tree = getTreeEntity()

	if treeActive() or tree and tree.gameObject and interact(TREE_PORTAL, 465) then
		return PRESENT
	end
end
steps[PRESENT] = function()
	if treePresentationFinished() then
		ClientUtils.showBubbleMessageRaw("3003 地脉树已解锁", 2)

		return DONE
	end
end

local function stop(run, reason)
	active = nil

	TimerManager.removeTimer(run.timer)
	logger:info("3003 GM 结束，阶段=%s，结果=%s", run.stage, reason)
end

local function tick(run)
	if active ~= run then
		return
	end

	local me = pg.me

	if me and me.uid ~= run.uid then
		stop(run, "角色切换")

		return
	end

	if Time.realtimeSinceStartup > run.deadline then
		run.failure = "等待超时：" .. run.stage .. "，可再次点击继续"
	end

	if run.failure then
		stop(run, run.failure)

		if me then
			ClientUtils.showBubbleMessageRaw("3003 GM " .. run.failure, 4)
		end

		return
	end

	if not me or me.destroyed or me:isServerLost() then
		if not run.travelling then
			stop(run, "角色连接已断开")
		end

		return
	end

	if not me.space or not pg.pawn or not pg.game.loading:isFinished() then
		return
	end

	if run.inWaterScene and me.space.sceneId ~= SCENE then
		stop(run, "已离开水板块")

		return
	end

	local ok, nextStage = xpcall(steps[run.stage], debug.traceback, run)

	if not ok then
		logger:error("3003 GM 阶段异常 %s: %s", run.stage, nextStage)
		stop(run, "异常")
		ClientUtils.showBubbleMessageRaw("3003 GM 中止：" .. run.stage, 4)
	elseif nextStage == DONE then
		stop(run, DONE)
	elseif nextStage then
		run.stage = nextStage
		run.sent = false
		run.deadline = Time.realtimeSinceStartup + 90

		logger:info("3003 GM 阶段=%s", nextStage)
	end
end

function GmWaterScene.tryPrepare(sceneId, teleport)
	if active then
		if sceneId == SCENE and active.uid == pg.me.uid then
			ClientUtils.showBubbleMessageRaw("3003 GM 正在" .. active.stage, 2)

			return true
		end

		stop(active, "另选场景")
	end

	if sceneId ~= SCENE then
		return false
	end

	if canEnter() and treeActive() and markOpen(Const.MAP_MARK_LEYLINETREE, TREE_PORTAL) then
		logger:info("3003 GM 条件已满足，使用原传送")

		return false
	end

	local run = {
		uid = pg.me.uid,
		stage = ENTRY,
		teleport = teleport,
		deadline = Time.realtimeSinceStartup + 90
	}

	active = run

	logger:info("3003 GM 启动，当前场景=%s", pg.me.space.sceneId)

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_CONFIG) then
		pg.global.ui:close(UIConst.UI_ID_CONFIG)
	end

	run.timer = TimerManager.addRepeatTimer(0.25, function()
		tick(run)
	end)

	tick(run)

	return true
end

return GmWaterScene
