-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventStarWishCollection\\EventStarWishCollectionModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ActivateTasksData = require("Data.activate_tasks_data")
local EventStarWishData = require("Data.event_starwish_data")
local EventTaskData = require("Data.event_task_data")
local GameEventData = require("Data.game_event_data")
local MapBlockConfigData = require("Data.map_block_config_data")
local EventStarWishCollectionModel = Class.LightClass("EventStarWishCollectionModel", UIModel)

EventStarWishCollectionModel.BADGE_COUNT = 9

function EventStarWishCollectionModel:getConfig(eventId)
	local event = GameEventData[eventId]

	return event and event.eventType == ActivityConst.EventType.StarWish and EventStarWishData[event.phase]
end

function EventStarWishCollectionModel:isOpen(eventId)
	return self:getConfig(eventId) and ClientActivityUtils.isGameEventTabOpen(eventId)
end

function EventStarWishCollectionModel:getActivity(eventId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.StarWish)

	if activity and activity.activityBase and activity.activityBase.activityId == eventId then
		return activity
	end
end

function EventStarWishCollectionModel:getCollection(eventId)
	local config = self:getConfig(eventId)
	local activity = self:getActivity(eventId)
	local collected = activity and activity.collectedNpcs or EMPTY_TABLE
	local badges, count = {}, 0

	for index = 1, self.BADGE_COUNT do
		local npcId = config and config.npcList and config.npcList[index]

		badges[index] = npcId ~= nil and collected[npcId] == 1

		if badges[index] then
			count = count + 1
		end
	end

	return badges, count
end

function EventStarWishCollectionModel:getDestination(eventId)
	local activity = self:getActivity(eventId)
	local base = activity and activity.activityBase

	if not base or base.todayRandomSandboxScene <= 0 or base.todayRandomSandboxId <= 0 then
		return
	end

	local sceneId, sandboxId = base.todayRandomSandboxScene, base.todayRandomSandboxId
	local markId, mark = ClientActivityUtils.getStarWishDestinationMark(base)
	local sandbox = SceneUtils.getSceneSandboxIdData(sceneId, sandboxId)
	local position = sandbox and sandbox.position or mark and mark.markPosition

	if mark then
		return {
			sceneId = sceneId,
			markType = mark.markType,
			markId = markId
		}, position
	end

	return nil, position
end

function EventStarWishCollectionModel:getRewardTasks(eventId, subType)
	local tasks = {}
	local groups = ActivateTasksData[eventId]

	for _, groupId in ipairs(groups and groups.foreverTaskGroup or EMPTY_TABLE) do
		for _, taskId in ipairs(ActivityUtils.getActTaskIdsByGroupId(groupId)) do
			local config = EventTaskData[taskId]

			if config and config.actSubTaskType == subType then
				tasks[#tasks + 1] = {
					taskId = taskId,
					config = config
				}
			end
		end
	end

	table.sort(tasks, function(a, b)
		local left, right = a.config.sort or a.taskId, b.config.sort or b.taskId

		if left == right then
			return a.taskId < b.taskId
		end

		return left < right
	end)

	return tasks
end

function EventStarWishCollectionModel:getRedDotPath(eventId)
	local path = string.format("starWish_%d", eventId)
	local overviewId = ClientActivityUtils.getEventIdByEventType(ActivityConst.EventType.Christmas)

	if overviewId and ClientActivityUtils.getChristmasStarWishEventId(overviewId) == eventId then
		return ClientActivityUtils.getChristmasEntryRedDotPath(overviewId, 2) .. "." .. path
	end

	return path
end

function EventStarWishCollectionModel:getRewardListRedDotPath(eventId, subType)
	return string.format("%s.list_%d", self:getRedDotPath(eventId), subType)
end

function EventStarWishCollectionModel:getRewardList(eventId, subType)
	local list = {}
	local path = self:getRewardListRedDotPath(eventId, subType)
	local previous, count = 0, 0
	local trigger = pg.me and pg.me.triggerMap
	local collection = subType == ActivityConst.ActivityTaskSubType.CompendProgress

	for _, task in ipairs(self:getRewardTasks(eventId, subType)) do
		local condition = task.config.taskCondition
		local target = trigger and trigger:getConditionTargetCount(condition, 1) or 0
		local value = trigger and trigger:getConditionFinishCount(condition, 1) or 0
		local state = ActivityUtils.getActTaskState(pg.me, task.taskId) or ActivityConst.TaskState.UnFinished
		local complete = state >= ActivityConst.TaskState.Finihed_CanRecv
		local canClaim = state == ActivityConst.TaskState.Finihed_CanRecv
		local received = state >= ActivityConst.TaskState.Received

		count = math.max(count, value, complete and target or 0)
		list[#list + 1] = {
			taskId = task.taskId,
			target = target,
			previous = previous,
			redDotPath = string.format("%s.task_%d", path, task.taskId),
			statePage = canClaim and 2 or received and 1 or 0,
			colorPage = complete and (collection and 1 or 0) or collection and 3 or 2,
			reward = LuaUIUtils.getRewardItemByDropId(task.config.award, received, canClaim)[1]
		}
		previous = target
	end

	for _, row in ipairs(list) do
		row.maxValue = math.max(row.target - row.previous, 1)
		row.value = math.max(0, math.min(count, row.target) - row.previous)
	end

	return list, count
end

function EventStarWishCollectionModel:getPageData(eventId)
	local config = self:getConfig(eventId)
	local activity = self:getActivity(eventId)
	local sandboxId = activity and activity.activityBase.todayRandomSandboxId
	local destination, pos = self:getDestination(eventId)
	local blockId = pos and pg.game.map:inWhichBlock(activity.activityBase.todayRandomSandboxScene, false, {
		x = pos[1],
		y = pos[2],
		z = pos[3]
	}, true)
	local block = blockId and MapBlockConfigData[blockId]
	local _, collected = self:getCollection(eventId)
	local rewards, eggs = self:getRewardList(eventId, ActivityConst.ActivityTaskSubType.ItemProgress)

	return {
		place = block and pg.getLocalizationText(block.areaName) or "",
		icon = config and config.petImgList and config.petImgList[sandboxId],
		canGo = destination ~= nil,
		collection = string.format("%d/%d", collected, self.BADGE_COUNT),
		collectionRedDotPath = self:getRewardListRedDotPath(eventId, ActivityConst.ActivityTaskSubType.CompendProgress),
		rewards = rewards,
		eggs = eggs,
		tasks = {
			{
				description = pg.getGameString("XMAS_EVENT_WORLD_DAILY_1"),
				progress = string.format("%d/%d", activity and activity.dailyCatchNpcCount or 0, config and config.catchLimit or 0),
				reward = config and config.catchRewad and LuaUIUtils.getRewardFixedItemsByDropId(config.catchRewad)[1]
			},
			{
				description = pg.getGameString("XMAS_EVENT_WORLD_DAILY_2"),
				progress = string.format("%d/1", activity and activity.dailyPickEggCount or 0),
				reward = config and config.eggGetRewad and LuaUIUtils.getRewardFixedItemsByDropId(config.eggGetRewad)[1]
			}
		}
	}
end

return EventStarWishCollectionModel
