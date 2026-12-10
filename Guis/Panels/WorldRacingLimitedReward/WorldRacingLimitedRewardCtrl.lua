-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\WorldRacingLimitedReward\\WorldRacingLimitedRewardCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("WorldRacingLimitedRewardCtrl")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local MessageName = require("Const.MessageName")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local TriggerConst = require("Common.Const.TriggerConst")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local RedDotConst = require("Const.RedDotConst")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local CustomTriggerData = require("Data.custom_trigger_data")
local EventTaskData = require("Data.event_task_data")
local ItemSourceData = require("Data.item_source_data")
local WorldRacingTrackData = require("Data.world_racing_track_data")
local WorldRacingLimitedRewardCtrl = Class.LightClass("WorldRacingLimitedRewardCtrl", UICtrl)
local TITLE_TEXT_KEY = "OPEN_WORLD_RACING_LIMITED_REWARD"
local REWARD_TAB = ClientActivityUtils.WORLD_RACE_REWARD_TAB
local TAB_TEXT_KEYS = {
	[REWARD_TAB.WEEKLY] = "OPEN_WORLD_RACING_WEEKLY_TASK",
	[REWARD_TAB.ACHIEVEMENT] = "OPEN_WORLD_RACING_ACHIEVEMENT_TASK"
}
local MODE_ORDER = {
	WorldRaceDungeonConst.MODE.SINGLE,
	WorldRaceDungeonConst.MODE.MULTI
}
local MODE_TEXT_KEYS = {
	[WorldRaceDungeonConst.MODE.SINGLE] = "OPEN_WORLD_RACING_SINGLE_MODE",
	[WorldRaceDungeonConst.MODE.MULTI] = "OPEN_WORLD_RACING_MULTI_MODE"
}
local COMPLEX_ARG_NONE = 0
local COMPLEX_ARG_RATING = 1
local COMPLEX_ARG_RANK = 2
local COMPLEX_ARG_DURATION = 3
local TRACK_TRIGGER_COMPLEX_ARGS = {
	[TriggerConst.TRIGGER_TARGET_TRACK_COMPLETE_RACE_COUNT] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_TRACK_PET_COMPLETE_RACE_COUNT] = COMPLEX_ARG_DURATION,
	[TriggerConst.TRIGGER_TARGET_TRACK_PET_ELEMENT_COMPLETE_RACE_COUNT] = COMPLEX_ARG_DURATION,
	[TriggerConst.TRIGGER_TARGET_TRACK_RATING_COUNT] = COMPLEX_ARG_RATING,
	[TriggerConst.TRIGGER_TARGET_TRACK_SURPRISE_EVENT_COUNT] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_TRACK_TOP_RANK_COUNT] = COMPLEX_ARG_RANK,
	[TriggerConst.TRIGGER_TARGET_RACING_TRANS_THUNDER] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_SCENE_CONTROL_PET_ADD_BUFF] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_UNLOCK_DIALOGUE_GRAPH_SCENE] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_TRACK_USE_PROP_COUNT] = COMPLEX_ARG_NONE,
	[TriggerConst.TRIGGER_TARGET_TRIGGER_RACING_LIKE_COUNT] = COMPLEX_ARG_NONE
}
local STATE_PAGE_GO = 0
local STATE_PAGE_GOT = 1
local STATE_PAGE_GET = 2
local STATE_PAGE_LOCKED = 3
local STATE_SORT_PRIORITY = {
	[STATE_PAGE_GET] = 1,
	[STATE_PAGE_GO] = 2,
	[STATE_PAGE_LOCKED] = 3,
	[STATE_PAGE_GOT] = 4
}
local RATING_TEXTS = {
	[WorldRaceDungeonConst.SINGLE_RATING.S] = "S",
	[WorldRaceDungeonConst.SINGLE_RATING.A] = "A",
	[WorldRaceDungeonConst.SINGLE_RATING.B] = "B"
}

WorldRacingLimitedRewardCtrl.messages = {
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
		"refreshDataAndView",
		true
	},
	[MessageName.EVENT_TASK_STATE_CHANGE] = {
		"refreshDataAndView",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"refreshDataAndView",
		true
	}
}

function WorldRacingLimitedRewardCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.eventId = info and info.eventId

	if not self.eventId then
		logger:error("onOpen: eventId is required")
		self:dismiss()

		return
	end

	self.selectedTabIndex = REWARD_TAB.WEEKLY
	self.selectedModeIndex = 1
	self.configErrorKey = nil
	self.weeklyResetTime = ClientActivityUtils.getWorldRaceNextWeeklyResetTime()

	ClientTextUtils.setText(self.view.titleUBaseText, pg.getGameString(TITLE_TEXT_KEY))
	self:refreshData()

	for _, tabData in ipairs(self.tabList) do
		if ClientActivityUtils.getWorldRaceRewardRedDotStyle(self.eventId, nil, tabData.tab) == RedDotConst.RedDotStyle.REWARD then
			self.selectedTabIndex = tabData.tab

			break
		end
	end

	for index, modeData in ipairs(self.modeList) do
		if ClientActivityUtils.getWorldRaceRewardRedDotStyle(self.eventId, modeData.mode, REWARD_TAB.ACHIEVEMENT) == RedDotConst.RedDotStyle.REWARD then
			self.selectedModeIndex = index

			break
		end
	end

	self:refreshSelectedTab()
	self:killTimer(self.taskOpenStateTimerId)

	self.taskOpenStateTimerId = self:startTimer(function()
		self:refreshTaskOpenState()
	end, 1, true)
end

function WorldRacingLimitedRewardCtrl:onVisibleChange(visible)
	UICtrl.onVisibleChange(self, visible)

	if visible then
		self:refreshDataAndView()
	end
end

function WorldRacingLimitedRewardCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:dismiss()
	end

	function self.view.tabListUList.luaRenderItem(button, index, data)
		self:renderRewardTab(button, data)
	end

	function self.view.modeTabListUList.luaRenderItem(button, index, data)
		self:renderModeTab(button, data)
	end

	function self.view.taskListUList.luaRenderItem(button, index, data)
		self:renderTaskItem(button, data)
	end
end

function WorldRacingLimitedRewardCtrl:getComplexArgValue(complexArg)
	if complexArg == nil then
		return nil
	end

	return tonumber(complexArg) or tonumber(complexArg[1])
end

function WorldRacingLimitedRewardCtrl:getTrackName(trackId)
	local trackConfig = trackId and WorldRacingTrackData[trackId]

	return trackConfig and pg.getLocalizationText(trackConfig.name) or ""
end

function WorldRacingLimitedRewardCtrl:getComplexArgText(triggerInfo)
	local complexArgType = TRACK_TRIGGER_COMPLEX_ARGS[triggerInfo.trigger]

	if complexArgType == COMPLEX_ARG_RATING then
		return RATING_TEXTS[triggerInfo.complexValue] or ""
	end

	if complexArgType == COMPLEX_ARG_RANK or complexArgType == COMPLEX_ARG_DURATION then
		return triggerInfo.complexValue and tostring(triggerInfo.complexValue) or ""
	end

	return ""
end

function WorldRacingLimitedRewardCtrl:getTaskTriggerInfo(taskInfo, taskCfg)
	local conditionId = taskInfo.taskCondition
	local conditionCfg = conditionId and CustomTriggerData[conditionId]
	local condition = conditionCfg and conditionCfg.condition and conditionCfg.condition[1]

	if not condition then
		logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1], condition is missing, taskId=%s", tostring(conditionId), tostring(taskInfo.taskId))

		return nil
	end

	local trigger, trackId, complexArg = TriggerConst.getTriggerInfo(condition)

	if not trigger or TRACK_TRIGGER_COMPLEX_ARGS[trigger] == nil then
		logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][1], unsupported trigger=%s, taskId=%s", tostring(conditionId), tostring(condition[TriggerConst.CUSTOM_TRIGGER_NAME_POS]), tostring(taskInfo.taskId))

		return nil
	end

	local targetCount = tonumber(condition[TriggerConst.CUSTOM_TRIGGER_NUM_POS])

	if not targetCount or targetCount <= 0 or targetCount % 1 ~= 0 then
		logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][5], positive integer count is required, value=%s", tostring(conditionId), tostring(condition[TriggerConst.CUSTOM_TRIGGER_NUM_POS]))

		return nil
	end

	local complexValue

	if trigger == TriggerConst.TRIGGER_TARGET_SCENE_CONTROL_PET_ADD_BUFF or trigger == TriggerConst.TRIGGER_TARGET_UNLOCK_DIALOGUE_GRAPH_SCENE then
		local sceneId = tonumber(trackId)

		trackId = taskCfg.param

		local trackConfig = trackId and WorldRacingTrackData[trackId]

		if not trackConfig then
			logger:error("getTaskTriggerInfo: table=event_task_data, id=%s, field=param, world_racing_track_data id=%s not found", tostring(taskInfo.taskId), tostring(trackId))

			return nil
		end

		if not sceneId or sceneId <= 0 or sceneId % 1 ~= 0 or sceneId ~= trackConfig.sceneId then
			logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][2], positive integer sceneId matching the track is required, sceneId=%s, world_racing_track_data id=%s sceneId=%s", tostring(conditionId), tostring(sceneId), tostring(trackId), tostring(trackConfig.sceneId))

			return nil
		end

		local isDialogue = trigger == TriggerConst.TRIGGER_TARGET_UNLOCK_DIALOGUE_GRAPH_SCENE

		if isDialogue then
			if not Utils.isTable(complexArg) then
				logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][3], dialogue id/branch array is required", tostring(conditionId))

				return nil
			end

			complexValue = tonumber(complexArg[1])
		else
			complexValue = tonumber(complexArg)
		end

		if not complexValue or complexValue <= 0 or complexValue % 1 ~= 0 then
			logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][3], positive integer Buff/dialogue id is required, value=%s", tostring(conditionId), tostring(complexArg))

			return nil
		end

		if isDialogue and complexArg[2] ~= nil then
			local branch = tonumber(complexArg[2])

			if not branch or branch < 0 or branch % 1 ~= 0 then
				logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][3][2], non-negative integer dialogue branch is required, value=%s", tostring(conditionId), tostring(complexArg[2]))

				return nil
			end
		end
	elseif TRACK_TRIGGER_COMPLEX_ARGS[trigger] == COMPLEX_ARG_DURATION then
		if not Utils.isTable(complexArg) then
			logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][3], {petFamilyId/elementName, requiredSeconds} array is required", tostring(conditionId))

			return nil
		end

		complexValue = complexArg[2]

		if type(complexValue) ~= "number" or complexValue < 0 or complexValue ~= complexValue or complexValue == math.huge then
			logger:error("getTaskTriggerInfo: table=custom_trigger_data, id=%s, field=condition[1][3][2], finite non-negative usage seconds are required, value=%s", tostring(conditionId), tostring(complexValue))

			return nil
		end
	else
		complexValue = self:getComplexArgValue(complexArg)
	end

	return {
		trigger = trigger,
		trackId = trackId,
		complexValue = complexValue,
		targetCount = targetCount
	}
end

function WorldRacingLimitedRewardCtrl:getTaskProgress(taskInfo, taskCfg)
	local triggerMap = pg.me and pg.me.triggerMap

	if not triggerMap or not taskInfo.taskCondition then
		return 0, 0
	end

	local target = taskCfg.taskFinishCnt or taskInfo.triggerInfo and taskInfo.triggerInfo.targetCount or 0
	local progress = triggerMap:getConditionFinishCount(taskInfo.taskCondition, 1) or 0

	if taskInfo.taskState ~= ActivityConst.TaskState.UnFinished then
		progress = target
	end

	return progress, target
end

function WorldRacingLimitedRewardCtrl:getTaskDesText(taskInfo)
	local taskDes = pg.getLocalizationText(taskInfo.taskDes)
	local triggerInfo = taskInfo.triggerInfo

	return pg.getFormatText(taskDes, taskInfo.target or triggerInfo.targetCount, self:getTrackName(triggerInfo.trackId), self:getComplexArgText(triggerInfo))
end

function WorldRacingLimitedRewardCtrl:getTaskOpenTime(taskInfo)
	if taskInfo.rewardTab == REWARD_TAB.WEEKLY or taskInfo.trackId == TriggerConst.TRIGGER_ID_ANY or ActivityUtils.getForceOprActivityOpen(self.eventId) == true then
		return 0
	end

	local trackConfig = WorldRacingTrackData[taskInfo.trackId]

	if not trackConfig then
		logger:error("getTaskOpenTime: table=world_racing_track_data, id=%s, field=trackId, track not found, taskId=%s", tostring(taskInfo.trackId), tostring(taskInfo.taskId))

		return nil
	end

	local openTime = Utils.getConfigTimeOfArea(trackConfig, "trackStartTime")

	if type(openTime) ~= "number" or openTime <= 0 then
		logger:error("getTaskOpenTime: table=world_racing_track_data, id=%s, field=trackStartTime[%s], positive timestamp is required, taskId=%s", tostring(taskInfo.trackId), tostring(pg.me.serverArea), tostring(taskInfo.taskId))

		return nil
	end

	return openTime
end

function WorldRacingLimitedRewardCtrl:refreshData()
	self.tabList = {}
	self.modeList = {}

	local taskGroups = ClientActivityUtils.getWorldRaceRewardTaskGroups(self.eventId)

	if not taskGroups then
		return
	end

	local configErrors = {}
	local modeDataMap = {}
	local tabList = {}

	for tab = REWARD_TAB.WEEKLY, REWARD_TAB.ACHIEVEMENT do
		tabList[tab] = {
			completedCount = 0,
			tab = tab,
			textKey = TAB_TEXT_KEYS[tab],
			taskList = {}
		}
	end

	for _, taskGroup in ipairs(taskGroups) do
		local taskIds = ActivityUtils.getActTaskIdsByGroupId(taskGroup.taskGroupId)

		if #taskIds == 0 then
			logger:error("refreshData: table=event_task_map_group_data, id=%s, field=taskIds, task group is empty, eventId=%s", tostring(taskGroup.taskGroupId), tostring(self.eventId))

			return
		end

		local taskInfoList = ClientActivityUtils.getTaskInfoList(taskGroup.taskGroupId, true)

		if #taskInfoList ~= #taskIds then
			logger:error("refreshData: table=event_task_map_group_data, id=%s, field=taskIds, referenced event_task_data entries are missing, eventId=%s", tostring(taskGroup.taskGroupId), tostring(self.eventId))

			return
		end

		for _, taskInfo in ipairs(taskInfoList) do
			local taskCfg = EventTaskData[taskInfo.taskId]
			local mode = ClientActivityUtils.getWorldRaceRewardTaskMode(taskInfo.taskId, taskCfg, taskGroup.taskType)

			if mode == nil then
				return
			elseif mode ~= false then
				taskInfo.taskGroupId = taskGroup.taskGroupId
				taskInfo.taskSubType = taskCfg.actSubTaskType
				taskInfo.rewardTab = taskGroup.tab
				taskInfo.mode = mode
				taskInfo.triggerInfo = self:getTaskTriggerInfo(taskInfo, taskCfg)

				if not taskInfo.triggerInfo then
					return
				end

				taskInfo.trackId = taskInfo.triggerInfo.trackId
				taskInfo.openTime = self:getTaskOpenTime(taskInfo)

				if not taskInfo.openTime then
					return
				end

				taskInfo.progress, taskInfo.target = self:getTaskProgress(taskInfo, taskCfg)

				self:collectTaskConfigError(taskInfo, mode, configErrors)

				local tabData = tabList[taskGroup.tab]

				tabData.taskList[#tabData.taskList + 1] = taskInfo

				if taskInfo.taskState ~= ActivityConst.TaskState.UnFinished then
					tabData.completedCount = tabData.completedCount + 1
				end

				if taskGroup.tab == REWARD_TAB.ACHIEVEMENT then
					local modeData = modeDataMap[mode]

					if not modeData then
						modeData = {
							mode = mode,
							textKey = MODE_TEXT_KEYS[mode],
							taskList = {}
						}
						modeDataMap[mode] = modeData
					end

					modeData.taskList[#modeData.taskList + 1] = taskInfo
				end
			end
		end
	end

	for _, tabData in ipairs(tabList) do
		tabData.taskCount = #tabData.taskList
	end

	for _, mode in ipairs(MODE_ORDER) do
		local modeData = modeDataMap[mode]

		if modeData then
			modeData.modeIndex = #self.modeList + 1
			modeData.tIndex = mode == WorldRaceDungeonConst.MODE.SINGLE and 0 or 1
			self.modeList[#self.modeList + 1] = modeData
		end
	end

	self.tabList = tabList

	if self.selectedModeIndex > #self.modeList then
		self.selectedModeIndex = 1
	end

	self:reportConfigErrors(configErrors)
end

function WorldRacingLimitedRewardCtrl:collectTaskConfigError(taskInfo, mode, configErrors)
	local taskId = tostring(taskInfo.taskId)
	local triggerInfo = taskInfo.triggerInfo

	if not ActivityUtils.getActTaskData(pg.me, taskInfo.taskId) then
		configErrors[#configErrors + 1] = string.format("%s:notAccepted", taskId)
	end

	if not triggerInfo then
		configErrors[#configErrors + 1] = string.format("%s:condition=%s", taskId, tostring(taskInfo.taskCondition))

		return
	end

	local complexArgType = TRACK_TRIGGER_COMPLEX_ARGS[triggerInfo.trigger]

	if complexArgType == nil then
		configErrors[#configErrors + 1] = string.format("%s:trigger=%s", taskId, tostring(triggerInfo.trigger))

		return
	end

	if taskInfo.rewardTab == REWARD_TAB.ACHIEVEMENT and triggerInfo.trackId ~= TriggerConst.TRIGGER_ID_ANY then
		local trackConfig = triggerInfo.trackId and WorldRacingTrackData[triggerInfo.trackId]

		if not trackConfig or trackConfig.trackType ~= mode then
			configErrors[#configErrors + 1] = string.format("%s:trackId=%s", taskId, tostring(triggerInfo.trackId))
		end
	end

	if complexArgType ~= COMPLEX_ARG_NONE and self:getComplexArgText(triggerInfo) == "" then
		configErrors[#configErrors + 1] = string.format("%s:complexArg=%s", taskId, tostring(triggerInfo.complexValue))
	end

	if not taskInfo.taskEvent and not taskInfo.sourceId then
		configErrors[#configErrors + 1] = string.format("%s:jump", taskId)
	end
end

function WorldRacingLimitedRewardCtrl:reportConfigErrors(configErrors)
	local errorKey = table.concat(configErrors, ",")

	if errorKey ~= "" and errorKey ~= self.configErrorKey then
		logger:error("refreshData: invalid task config, eventId=%s, errors=%s", tostring(self.eventId), errorKey)
	end

	self.configErrorKey = errorKey
end

function WorldRacingLimitedRewardCtrl:refreshDataAndView()
	if not self.eventId then
		return
	end

	self.weeklyResetTime = ClientActivityUtils.getWorldRaceNextWeeklyResetTime()

	self:refreshData()
	self:refreshSelectedTab()
end

function WorldRacingLimitedRewardCtrl:getTaskStatePage(taskInfo)
	if taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
		return STATE_PAGE_GET
	end

	if taskInfo.taskState == ActivityConst.TaskState.UnFinished then
		return Time.secondCache < taskInfo.openTime and STATE_PAGE_LOCKED or STATE_PAGE_GO
	end

	return STATE_PAGE_GOT
end

function WorldRacingLimitedRewardCtrl:compareTaskOrder(a, b)
	local aPriority = STATE_SORT_PRIORITY[a.statePage]
	local bPriority = STATE_SORT_PRIORITY[b.statePage]

	if aPriority ~= bPriority then
		return aPriority < bPriority
	end

	if a.showIndex ~= b.showIndex then
		return a.showIndex < b.showIndex
	end

	return a.taskId < b.taskId
end

function WorldRacingLimitedRewardCtrl:refreshSelectedTab()
	local tabData = self.tabList[self.selectedTabIndex]

	self.view.tabListUList:SetList(self.tabList)
	self.view.weeklyResetUCountDown:Stop()
	self.view.weeklyResetUWidget:SetActive(tabData ~= nil and self.selectedTabIndex == REWARD_TAB.WEEKLY)
	self.view.modeTabUComponent:SetActive(tabData ~= nil and self.selectedTabIndex == REWARD_TAB.ACHIEVEMENT)

	if not tabData then
		self.view.modeTabListUList:SetList({})
		self:refreshTaskList({})

		return
	end

	self.view.rootUComponent:TryChangePage("Page", self.selectedTabIndex - 1)

	if self.selectedTabIndex == REWARD_TAB.WEEKLY then
		self.view.weeklyResetUCountDown.formatText = pg.getGameString("RANK_RESET_COUNTDOWN")

		self.view.weeklyResetUCountDown:Play(self.weeklyResetTime - Time.secondCache)
		self:refreshTaskList(tabData.taskList)
		self:markWeeklyTasksViewed()
	else
		self:refreshSelectedMode()
	end
end

function WorldRacingLimitedRewardCtrl:markWeeklyTasksViewed()
	if self.selectedTabIndex == REWARD_TAB.WEEKLY and self:checkUIShow() then
		ClientActivityUtils.clearWorldRaceWeeklyNew(self.eventId)
	end
end

function WorldRacingLimitedRewardCtrl:refreshSelectedMode()
	self.view.modeTabListUList:SetList(self.modeList)

	local modeData = self.modeList[self.selectedModeIndex]

	self:refreshTaskList(modeData and modeData.taskList or {})
end

function WorldRacingLimitedRewardCtrl:refreshTaskList(taskList)
	self.selectedTaskList = taskList

	for _, taskInfo in ipairs(taskList) do
		taskInfo.statePage = self:getTaskStatePage(taskInfo)
	end

	table.sort(taskList, function(a, b)
		return self:compareTaskOrder(a, b)
	end)
	self.view.taskListUList:SetList(taskList)
end

function WorldRacingLimitedRewardCtrl:refreshTaskLockTime(button, taskInfo)
	local objectReference = button:GetComponent("ObjectReference")
	local lockTimeUBaseText = objectReference:GetRefValue("lockTimeUBaseText")
	local remainTime = math.ceil(taskInfo.openTime - Time.secondCache)
	local timeText = LuaUIUtils.getCountDownString(remainTime, UIConst.TimeType.Short, true)

	ClientTextUtils.setText(lockTimeUBaseText, pg.getFormatText(pg.getGameString("START_TIME_DESC"), timeText) .. "\n" .. pg.getGameString("COMMODITY_STATE_LOCKED"))
end

function WorldRacingLimitedRewardCtrl:refreshTaskOpenState()
	local nextResetTime = ClientActivityUtils.getWorldRaceNextWeeklyResetTime()

	if nextResetTime ~= self.weeklyResetTime then
		self.weeklyResetTime = nextResetTime

		self:refreshDataAndView()
		ClientActivityUtils.refreshWorldRaceRewardRedDotState(self.eventId)
	end

	if not self.selectedTaskList then
		return
	end

	if self.tabList[self.selectedTabIndex] then
		self:markWeeklyTasksViewed()
	end

	for index, taskInfo in ipairs(self.selectedTaskList) do
		if taskInfo.statePage == STATE_PAGE_LOCKED then
			if Time.secondCache >= taskInfo.openTime then
				self:refreshSelectedTab()

				return
			end

			local found, button = self.view.taskListUList:TryGetChildAt(index - 1)

			if found then
				self:refreshTaskLockTime(button, taskInfo)
			end
		end
	end
end

function WorldRacingLimitedRewardCtrl:renderRewardTab(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local nameUBaseText = objectReference:GetRefValue("txtNameUBaseText")
	local progressUBaseText = objectReference:GetRefValue("txtProgressUBaseText")

	ClientTextUtils.setText(nameUBaseText, pg.getGameString(data.textKey))
	ClientTextUtils.setText(progressUBaseText, string.format("%d/%d", data.completedCount, data.taskCount))

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_REWARD_TAB, self.eventId, data.tab)

	pg.global.setPreViewRedDot(treePath, button, function()
		return ClientActivityUtils.getWorldRaceRewardRedDotStyle(self.eventId, nil, data.tab)
	end)
	button:SetSelected(data.tab == self.selectedTabIndex)

	function button.luaClick()
		if self.selectedTabIndex == data.tab then
			return
		end

		self.selectedTabIndex = data.tab

		self:refreshSelectedTab()
	end
end

function WorldRacingLimitedRewardCtrl:renderModeTab(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local nameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

	ClientTextUtils.setText(nameUBaseText, pg.getGameString(data.textKey))

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_MODE_TAB, self.eventId, data.mode)

	pg.global.setPreViewRedDot(treePath, button, function()
		return ClientActivityUtils.getWorldRaceRewardRedDotStyle(self.eventId, data.mode, REWARD_TAB.ACHIEVEMENT)
	end)
	button:SetSelected(data.modeIndex == self.selectedModeIndex)

	function button.luaClick()
		if self.selectedModeIndex == data.modeIndex then
			return
		end

		self.selectedModeIndex = data.modeIndex

		self:refreshSelectedMode()
	end
end

function WorldRacingLimitedRewardCtrl:renderTaskItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local taskTitleUBaseText = objectReference:GetRefValue("txtTitleUBaseText")
	local rewardListUList = objectReference:GetRefValue("rewardListUList")
	local progressUBaseText = objectReference:GetRefValue("progressUBaseText")
	local progressUImage = objectReference:GetRefValue("progressUImage")
	local gotoObjectReference = objectReference:GetRefValue("gotoObjectReference")
	local receiveObjectReference = objectReference:GetRefValue("receiveObjectReference")
	local gotoUButton = gotoObjectReference:GetRefValue("uIBtn1stConfirmUButton")
	local gotoNameUBaseText = gotoObjectReference:GetRefValue("txtNameUText")
	local receiveUButton = receiveObjectReference:GetRefValue("uIBtn1stConfirmUButton")
	local receiveNameUBaseText = receiveObjectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(taskTitleUBaseText, self:getTaskDesText(data))
	ClientTextUtils.setText(progressUBaseText, string.format("%d/%d", data.progress, data.target))
	ClientTextUtils.setText(gotoNameUBaseText, pg.getGameString("GOTO"))
	ClientTextUtils.setText(receiveNameUBaseText, pg.getGameString("BUTTON_NAME_2"))

	progressUImage.fillAmount = data.target > 0 and math.min(data.progress / data.target, 1) or 0

	local received = data.taskState == ActivityConst.TaskState.Received or data.taskState == ActivityConst.TaskState.Received_SendMail
	local canReceive = data.taskState == ActivityConst.TaskState.Finihed_CanRecv

	gotoUButton.luaClick = nil
	receiveUButton.luaClick = nil

	if canReceive then
		button:TryChangePage("State", STATE_PAGE_GET)

		function receiveUButton.luaClick()
			pg.me:reqActReceiveGroupTaskReward(data.taskGroupId, self.eventId)
		end
	elseif data.statePage == STATE_PAGE_LOCKED then
		button:TryChangePage("State", STATE_PAGE_LOCKED)
		self:refreshTaskLockTime(button, data)
	elseif data.taskState == ActivityConst.TaskState.UnFinished then
		button:TryChangePage("State", STATE_PAGE_GO)

		local canJump = data.sourceId ~= nil or data.taskEvent ~= nil

		gotoUButton.interactable = canJump
		gotoUButton.visualInteractable = canJump

		if canJump then
			function gotoUButton.luaClick()
				self:jumpToTask(data)
			end
		end
	else
		button:TryChangePage("State", STATE_PAGE_GOT)
	end

	function rewardListUList.luaRenderItem(rewardButton, index, rewardData)
		LuaUIUtils.renderRewardItem(rewardButton, rewardData)
	end

	rewardListUList:SetList(LuaUIUtils.getRewardItemByDropId(data.taskAward, received, canReceive))

	local treePath

	if data.rewardTab == REWARD_TAB.WEEKLY then
		treePath = string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_WEEKLY_TASK, self.eventId, data.taskId)
	else
		treePath = string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_TASK, self.eventId, data.mode, data.taskId)
	end

	pg.global.setRedDot(treePath, receiveUButton, canReceive, RedDotConst.RedDotStyle.REWARD)
end

function WorldRacingLimitedRewardCtrl:jumpToTask(taskInfo)
	if taskInfo.sourceId then
		local sourceData = ItemSourceData[taskInfo.sourceId]

		if not sourceData then
			logger:error("jumpToTask: ItemSourceData is missing, taskId=%s, sourceId=%s", tostring(taskInfo.taskId), tostring(taskInfo.sourceId))

			return
		end

		LuaUIUtils.clueSeek(sourceData)
		self:dismiss()
	elseif taskInfo.taskEvent then
		pg.me:doEvent(taskInfo.taskEvent)
		self:dismiss()
	else
		logger:error("jumpToTask: task event/sourceId is missing, taskId=%s", tostring(taskInfo.taskId))
	end
end

function WorldRacingLimitedRewardCtrl:onDestroy()
	self:killTimer(self.taskOpenStateTimerId)

	self.taskOpenStateTimerId = nil

	self.view.weeklyResetUCountDown:Stop()
	UICtrl.onDestroy(self)
end

return WorldRacingLimitedRewardCtrl
