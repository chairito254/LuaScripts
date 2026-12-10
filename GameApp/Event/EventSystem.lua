-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Event\\EventSystem.lua

local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("DialogueItemCmd")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local SceneData = require("Data.scene_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Const = require("Common.Const.Const")
local SystemBase = require("GameApp.Core.SystemBase")
local ClientConst = require("Const.ClientConst")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local PuppetData = require("Data.puppet_data")
local PetPrototypeData = require("Data.pet_prototype_data")
local EventArkCarnData = require("Data.event_ark_carn_data")
local TimerManager = require("Core.Timer.TimerManager")
local SandboxConst = require("Common.Const.SandboxConst")
local EventTaskData = require("Data.event_task_data")
local EventTaskMapMarkData = require("Data.event_task_map_mark_data")
local GameEventData = require("Data.game_event_data")
local EventConst = require("Common.Const.EventConst")
local Time = require("Core.Common.Time")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local EffectData = require("Data.effect_data")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local EventSystem = Class.LightClass("EventSystem", SystemBase)

function EventSystem:onCtor()
	SystemBase.onCtor(self)

	self._eliteEffectTargets = {}
	self._weekCatchTargets = {}
	self.worldSceneId = 3000
	self.sunWeatherId = 1
	self.todTimes = {}
	self.playingDialogues = {}
	self.arkSceneId = 501
	self.dialogueDeltaTime = 7
	self.dialogueCurTime = 0
	self.maxDialogueCount = 10
end

function EventSystem:onInit()
	SystemBase.onInit(self)
	self:onClear()
	self:initTaskMarkSync()
end

local taskMapNames = {
	areaActivityTasks = true,
	arkCarnTasks = true,
	activityTasks = true
}

function EventSystem:initTaskMarkSync()
	for markId in pairs(self._configuredTaskMarkIds or {}) do
		if not EventTaskMapMarkData[markId] then
			self._dirtyTaskMarkIds = self._dirtyTaskMarkIds or {}
			self._dirtyTaskMarkIds[markId] = true
		end
	end

	if not next(EventTaskMapMarkData) then
		if self.taskMarkSyncRoots then
			pg.game:unregisterAfterNetworkUpdate(self)

			self.taskMarkSyncRoots = nil
			self._taskMarkActivities = nil
			self._taskMarkSwitchesByType = nil
			self._configuredTaskMarkIds = nil
			self._taskMarkEndTime = nil
			self._taskMarkFullRefresh = nil

			self:flushDirtyTaskMarkIds()
		end

		return
	end

	self.taskMarkSyncRoots = {
		forceOprActivityStage = true,
		activityStageInfo = true
	}
	self._taskMarkActivities = {}
	self._taskMarkSwitchesByType = {}
	self._configuredTaskMarkIds = {}

	for markId, taskIds in pairs(EventTaskMapMarkData) do
		self._configuredTaskMarkIds[markId] = true

		for _, taskId in ipairs(taskIds) do
			local task = EventTaskData[taskId]
			local event = task and GameEventData[task.activityId]

			if event then
				self._taskMarkActivities[task.activityId] = event

				local actType = event.eventType
				local switch = self._taskMarkSwitchesByType[actType]

				if not switch then
					switch = {
						open = ActivityUtils.checkActSwitch(actType),
						markIds = {}
					}
					self._taskMarkSwitchesByType[actType] = switch
				end

				switch.markIds[markId] = true

				if actType == ActivityConst.EventType.ArkCarn then
					self.taskMarkSyncRoots.arkCarnTasks = true
					self.taskMarkSyncRoots.arkcarnCurActId = true
					self.taskMarkSyncRoots.arkcarnCurPhaseId = true
				elseif actType == ActivityConst.EventType.AreaActivity then
					self.taskMarkSyncRoots.areaActivityTasks = true
					self.taskMarkSyncRoots.areaActCurActId = true
					self.taskMarkSyncRoots.areaActCurPhaseId = true
				else
					local root = ActivityConst.NewFrameEventAttriName[actType] or "activityMapGuidePreheat"

					self.taskMarkSyncRoots[root] = true
				end
			end
		end
	end

	self._taskMarkFullRefresh = true

	pg.game:registerAfterNetworkUpdate(self)
end

function EventSystem:EVENT_PostReload()
	self:initTaskMarkSync()
end

function EventSystem:onTaskMarkSwitchesUpdated()
	if not self._taskMarkSwitchesByType then
		return
	end

	for actType, switch in pairs(self._taskMarkSwitchesByType) do
		local open = ActivityUtils.checkActSwitch(actType)

		if open ~= switch.open then
			switch.open = open
			self._dirtyTaskMarkIds = self._dirtyTaskMarkIds or {}

			for markId in pairs(switch.markIds) do
				self._dirtyTaskMarkIds[markId] = true
			end
		end
	end
end

function EventSystem:onTaskMarkPropertySynced(container, key)
	if self._taskMarkFullRefresh then
		return
	end

	local root = container and container._root
	local rootName = root and root._name or key

	if not self.taskMarkSyncRoots[rootName] then
		return
	end

	local taskId

	if container and taskMapNames[container._name] then
		taskId = tonumber(key)
	elseif container and container._parent and taskMapNames[container._parent._name] then
		if key ~= "state" then
			return
		end

		taskId = container._name
	elseif not container or rootName == "activityStageInfo" or rootName == "forceOprActivityStage" or rootName == "activityMapGuidePreheat" and container == root or key == "activityBase" or key == "activityTasks" or key == "activityId" or key == "activityPhase" or key == "closeCondCompleteTm" or key == "recvedAllRewardTm" then
		self._taskMarkFullRefresh = true

		return
	else
		return
	end

	local task = taskId and EventTaskData[taskId]

	if task and task.MarkId and task.MarkId > 0 then
		self._dirtyTaskMarkIds = self._dirtyTaskMarkIds or {}
		self._dirtyTaskMarkIds[task.MarkId] = true
	end
end

function EventSystem:onPlayerInit()
	self._taskMarkFullRefresh = true
end

function EventSystem:onConnected()
	self._taskMarkFullRefresh = true
end

function EventSystem:afterNetworkUpdate()
	if not pg.me then
		return
	end

	local now = Time.secondCache

	if self._taskMarkFullRefresh or self._taskMarkEndTime and now >= self._taskMarkEndTime then
		self._taskMarkFullRefresh = nil
		self._dirtyTaskMarkIds = self._dirtyTaskMarkIds or {}

		for markId in pairs(self._configuredTaskMarkIds) do
			self._dirtyTaskMarkIds[markId] = true
		end

		self._taskMarkEndTime = nil

		for _, event in pairs(self._taskMarkActivities) do
			local endTime = Utils.getConfigTimeOfArea(event, "tabEndDayTime")

			if endTime and now < endTime and (not self._taskMarkEndTime or endTime < self._taskMarkEndTime) then
				self._taskMarkEndTime = endTime
			end
		end
	end

	if self._dirtyTaskMarkIds then
		self:flushDirtyTaskMarkIds()
	end
end

function EventSystem:flushDirtyTaskMarkIds()
	local dirty = self._dirtyTaskMarkIds

	self._dirtyTaskMarkIds = nil

	if not pg.me or not dirty or not next(dirty) then
		return
	end

	local markIds = {}

	for markId in pairs(dirty) do
		markIds[#markIds + 1] = markId
	end

	table.sort(markIds)
	pg.global.eventEmitter:emit(EventConst.ON_EVENT_TASK_MAP_MARK_DIRTY, {
		markIds = markIds
	})
end

function EventSystem:onSceneLoaded(sceneId, sceneName)
	self:refreshStagePets(sceneId)
	self:refreshWeekCatch()
end

function EventSystem:getMessageBindMap()
	return {
		[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = "onActivityDayUpdated",
		[MessageName.ON_PLAYER_ENTER_SPACE] = "refreshWeekCatchEliteWorld",
		[MessageName.ON_PLAYER_LEAVE_SPACE] = "refreshWeekCatchEliteWorld"
	}
end

function EventSystem:onLogin()
	self.loginPopRecords = {}
	self._weekCatchSnapshot = nil

	self:refreshWeekCatch()
end

function EventSystem:onActivityDayUpdated()
	self._taskMarkFullRefresh = true

	self:refreshWeekCatch()
end

function EventSystem:onSceneUnloaded(sceneId, sceneName)
	if self.stageTimer then
		TimerManager.removeTimer(self.stageTimer)
	end
end

function EventSystem:playArkCarnDialogueGraph(dialogueId)
	if self.stageTimer and #self.playingDialogues < self.maxDialogueCount then
		table.insert(self.playingDialogues, dialogueId)
		pg.game.dialogue:playDialogueGraph(dialogueId)
	end
end

function EventSystem:refreshStagePets(sceneId)
	if sceneId == self.arkSceneId then
		if self.stageTimer then
			TimerManager.removeTimer(self.stageTimer)
		end

		self.stageTimer = TimerManager.addRepeatTimer(1, function()
			self:refreshStagePetsInner()

			self.dialogueCurTime = self.dialogueCurTime + 1

			if self.dialogueCurTime % self.dialogueDeltaTime == 0 then
				if #self.playingDialogues > 0 then
					table.remove(self.playingDialogues, 1)
				end

				self.dialogueCurTime = 0
			end
		end)
	else
		self.hasInitStage = false
	end
end

function EventSystem:refreshStagePetsInner()
	local phaseId = pg.me.arkcarnCurPhaseId

	if phaseId and phaseId > 0 then
		local eventArkCarnData1 = EventArkCarnData[phaseId][1]
		local eventArkCarnData3 = EventArkCarnData[phaseId][3]
		local entity

		if pg.me.space then
			entity = pg.me.space:getEntityByStaticId(eventArkCarnData3.carnivalStageId)
		end

		if entity then
			if self.hasInitStage then
				return
			end

			local modelRoot = entity.eModel.modelRoot
			local stageController = modelRoot:GetComponentInChildren(typeof(CS.FunPlus.WorldX.GameApp.Sandbox.Components.ArkCarnStageController))

			if stageController then
				local templateIds = self:getVotedPetTemplateIds()

				if not self:hasPullVoteData() then
					self:pullVoteData()

					return
				end

				local prefabIds = {}
				local accompanyIndex = 0

				for _, id in ipairs(templateIds) do
					local prefabId = PetPrototypeData[id].prefabResID

					table.insert(prefabIds, prefabId)

					if accompanyIndex == 0 then
						for index, configId in pairs(eventArkCarnData1.votePetListAccompany) do
							local targetId = self:getPetPrototypeId(configId)

							if targetId == id then
								accompanyIndex = index

								break
							end
						end
					end
				end

				if accompanyIndex > 0 then
					local id2 = eventArkCarnData1.petListAccompany2[accompanyIndex]
					local templateId2 = self:getPetPrototypeId(id2)

					table.insert(templateIds, templateId2)
					table.insert(prefabIds, PetPrototypeData[templateId2].prefabResID)

					local id3 = eventArkCarnData1.petListAccompany3[accompanyIndex]
					local templateId3 = self:getPetPrototypeId(id3)

					table.insert(templateIds, templateId3)
					table.insert(prefabIds, PetPrototypeData[templateId3].prefabResID)
				end

				local fixedStagePetList = eventArkCarnData1.petFixAtmosId

				if fixedStagePetList then
					for _, configId in ipairs(fixedStagePetList) do
						local fixedPrototypeData = PetPrototypeData[configId]

						if fixedPrototypeData then
							table.insert(templateIds, configId)
							table.insert(prefabIds, fixedPrototypeData.prefabResID)
						else
							logger:error("[ArkCarn] fixedStagePetList 宠物原型缺失,已跳过 configId=%s", tostring(configId))
						end
					end
				end

				local startTime = (Time.secondCache - Utils.getConfigTimeOfAreaByData(eventArkCarnData3.startTime)) % eventArkCarnData3.carnivalTimelineTime[1]

				if startTime < 0 then
					startTime = 0
				end

				stageController:SetPets(templateIds, prefabIds, startTime)

				self.hasInitStage = true
			end
		elseif self.hasInitStage then
			self.hasInitStage = false
		end
	end
end

function EventSystem:pullVoteData()
	if pg.me.arkcarnCurPhaseId and pg.me.arkcarnCurPhaseId > 0 then
		local eventArkCarnData = EventArkCarnData[pg.me.arkcarnCurPhaseId][1]

		if eventArkCarnData then
			pg.me:pullActivityVotePetData(eventArkCarnData.voteDrummerKey, ActivityConst.EventType.ArkCarn)
			pg.me:pullActivityVotePetData(eventArkCarnData.voteDancerKey, ActivityConst.EventType.ArkCarn)
			pg.me:pullActivityVotePetData(eventArkCarnData.voteAccompanyKey, ActivityConst.EventType.ArkCarn)
			pg.me:pullActivityVotePetData(eventArkCarnData.voteAtmosKey, ActivityConst.EventType.ArkCarn)
		end
	end
end

function EventSystem:hasPullVoteData()
	local phaseId = pg.me.arkcarnCurPhaseId

	if phaseId and phaseId > 0 then
		local eventArkCarnData = EventArkCarnData[phaseId][1]
		local id1, num1 = self:getArkPartyVoteInfo(eventArkCarnData.voteDrummerKey)
		local id2, num2 = self:getArkPartyVoteInfo(eventArkCarnData.voteDancerKey)
		local id3, num3 = self:getArkPartyVoteInfo(eventArkCarnData.voteAccompanyKey)
		local id4, num4 = self:getArkPartyVoteInfo(eventArkCarnData.voteAtmosKey)

		if not id1 then
			return false
		end

		if not id2 then
			return false
		end

		if not id3 then
			return false
		end

		if not id4 then
			return false
		end

		return true
	end

	return false
end

function EventSystem:setArkPartyVoteInfo(voteInfo)
	if not voteInfo then
		return
	end

	self.arkPartyVoteInfo = self.arkPartyVoteInfo or {}

	local activityId = voteInfo.activityId and tonumber(voteInfo.activityId)

	if not activityId then
		return
	end

	self.arkPartyVoteInfo[activityId] = {}

	local votePets = {}

	for id, num in pairs(voteInfo.votePets) do
		votePets[tonumber(id)] = num
	end

	self.arkPartyVoteInfo[activityId].votePets = votePets

	local sumNum = 0

	for _, num in pairs(votePets) do
		sumNum = sumNum + num
	end

	self.arkPartyVoteInfo[activityId].sumNum = sumNum

	local infoCount = 0

	for _, voteInfo in pairs(self.arkPartyVoteInfo) do
		infoCount = infoCount + 1
	end
end

function EventSystem:getArkPartyVoteSumNum(voteKey)
	local key = tonumber(voteKey)

	if not self.arkPartyVoteInfo then
		return nil
	end

	local voteInfo = self.arkPartyVoteInfo[key]

	if not voteInfo then
		return nil
	end

	return voteInfo.sumNum
end

function EventSystem:getArkPartyVoteNum(voteKey, petId)
	local key = tonumber(voteKey)

	if not self.arkPartyVoteInfo then
		return nil
	end

	local voteInfo = self.arkPartyVoteInfo[key]

	if not voteInfo then
		return nil
	end

	if not voteInfo.votePets then
		return nil
	end

	return voteInfo.votePets[petId]
end

function EventSystem:getArkPartyVoteInfo(voteKey)
	local key = tonumber(voteKey)

	if not self.arkPartyVoteInfo then
		return nil
	end

	local voteInfo = self.arkPartyVoteInfo[key]

	if not voteInfo then
		return nil
	end

	local keys = {}

	for key in pairs(voteInfo.votePets) do
		table.insert(keys, key)
	end

	table.sort(keys)

	local petId = 0
	local voteNum = 0

	for i = 1, #keys do
		local id = keys[i]
		local num = voteInfo.votePets[id]

		if petId == 0 then
			petId = id
			voteNum = num
		end

		if voteNum < num then
			petId = id
			voteNum = num
		end
	end

	return petId, voteNum
end

function EventSystem:getVotedPetTemplateIds()
	local templateIds = {}
	local petIds = self:getVotedPetIds()

	for _, id in ipairs(petIds) do
		table.insert(templateIds, self:getPetPrototypeId(id))
	end

	return templateIds
end

function EventSystem:getVotedPetIds()
	local petIds = {}
	local phaseId = pg.me.arkcarnCurPhaseId

	if phaseId and phaseId > 0 then
		local eventArkCarnData = EventArkCarnData[phaseId][1]
		local id1, num1 = self:getArkPartyVoteInfo(eventArkCarnData.voteDrummerKey)
		local id2, num2 = self:getArkPartyVoteInfo(eventArkCarnData.voteDancerKey)
		local id3, num3 = self:getArkPartyVoteInfo(eventArkCarnData.voteAccompanyKey)
		local id4, num4 = self:getArkPartyVoteInfo(eventArkCarnData.voteAtmosKey)

		if not id1 then
			id1 = eventArkCarnData.votePetListeDrummer[1]
			num1 = 0
		end

		if not id2 then
			id2 = eventArkCarnData.votePetListDancer[1]
			num2 = 0
		end

		if not id3 then
			id3 = eventArkCarnData.votePetListAccompany[1]
			num3 = 0
		end

		if not id4 then
			id4 = eventArkCarnData.votePetListAtmos[1]
			num4 = 0
		end

		if id1 and id2 and id3 and id4 then
			local id5 = eventArkCarnData.petMainDancerId

			table.insert(petIds, id1)
			table.insert(petIds, id2)
			table.insert(petIds, id3)
			table.insert(petIds, id4)
			table.insert(petIds, id5)
		end
	end

	return petIds
end

function EventSystem:takePetPhoto(pets, isSelfie, photoPath)
	local phaseId = pg.me.arkcarnCurPhaseId

	if phaseId and phaseId > 0 then
		local targetPets = self:getVotedPetTemplateIds()

		for _, petId in pairs(pets) do
			if table.contains(targetPets, petId) then
				pg.me:serverMsg("RPC_CS_ActArkCarnTakePhotePet", {
					petId
				})

				if not string.isNilOrEmpty(photoPath) then
					local keyId = pg.me.id .. "_ARKCARN_PHOTO_PATH_" .. petId

					pg.global.prefsCacheUtils:setString(keyId, photoPath)
				end
			end
		end

		local stageId = 3

		if isSelfie and pg.me.arkCarnStageState and pg.me.arkCarnStageState[stageId] and pg.me.arkCarnStageState[stageId] == 1 and pg.me.space.sceneId == 501 then
			local photoTask = self:getPhotoTask(pg.me.arkcarnCurActId, stageId * 1000)

			if photoTask then
				local curPos = pg.me:getPosition()
				local targetPos = Vector3(photoTask.carnivalScopeId[1], photoTask.carnivalScopeId[2], photoTask.carnivalScopeId[3])

				if Vector3.Distance(curPos, targetPos) < photoTask.carnivalScopeId[4] then
					pg.me:serverMsg("RPC_CS_ActArkCarnTakePhotoStagePet")
				end
			end
		end
	end
end

function EventSystem:getPetPhoto(petId)
	local keyId = pg.me.id .. "_ARKCARN_PHOTO_PATH_" .. petId
	local path = pg.global.prefsCacheUtils:getString(keyId)

	return pg.global.mobileCameraMgr:GetSpriteByFilePath(path)
end

function EventSystem:getPhotoTask(activityId, groupId)
	for id, taskInfo in pairs(EventTaskData) do
		if taskInfo.activityId == activityId and taskInfo.groupId == groupId and taskInfo.taskCondition == 9048 then
			return taskInfo
		end
	end

	return nil
end

function EventSystem:getPetPrototypeId(id)
	local puppetData = PuppetData[id]

	if puppetData then
		return puppetData.petPrototypeId
	end

	return id
end

function EventSystem:onClear()
	self._taskMarkFullRefresh = nil
	self._dirtyTaskMarkIds = nil
	self._taskMarkEndTime = nil
	self.fishingCapturePortalEffect = nil

	if self._weekCatchTimer then
		self:killTimer(self._weekCatchTimer)

		self._weekCatchTimer = nil
	end

	self._weekCatchSnapshot = nil
	self._weekCatchTargets = {}

	self:clearAllEliteEffectTargets()
end

function EventSystem:onDestroy()
	if self.taskMarkSyncRoots then
		pg.game:unregisterAfterNetworkUpdate(self)
	end

	self:onClear()
end

function EventSystem:refreshWeekCatch()
	if not pg.me then
		return
	end

	if not self._weekCatchTimer then
		self._weekCatchTimer = self:startTimer(function()
			self:checkWeekCatchTime()
		end, 1, true)
	end

	local activity = ClientActivityUtils.getWeekCatchActivity()
	local eventId = activity and activity.activityBase.activityId
	local isOpen = eventId and ClientActivityUtils.isEventOpen(eventId) or false
	local resetTime = ClientActivityUtils.getWeekCatchNextResetTime()
	local previous = self._weekCatchSnapshot
	local snapshot = {
		eventId = eventId,
		resetTime = resetTime,
		isOpen = isOpen,
		states = {}
	}
	local completedTaskIds = {}
	local samePeriod = previous and previous.eventId == eventId and previous.resetTime == resetTime

	if isOpen then
		for taskId, task in pairs(activity.activityBase.activityTasks or EMPTY_TABLE) do
			snapshot.states[taskId] = task.state

			local wasUnfinished = samePeriod and previous.states[taskId] == ActivityConst.TaskState.UnFinished
			local completed = task.state == ActivityConst.TaskState.Finihed_CanRecv or task.state == ActivityConst.TaskState.Received or task.state == ActivityConst.TaskState.Received_SendMail

			if wasUnfinished and completed then
				completedTaskIds[#completedTaskIds + 1] = taskId
			end
		end
	end

	self._weekCatchSnapshot = snapshot

	self:refreshWeekCatchEliteWorld()
	ClientActivityUtils.refreshWeekCatchRedDot(eventId)

	for _, taskId in ipairs(completedTaskIds) do
		self:showWeekCatchTaskCompleted(eventId, taskId)
	end
end

function EventSystem:checkWeekCatchTime()
	local previous = self._weekCatchSnapshot

	if not pg.me or not previous then
		return
	end

	local isOpen = previous.eventId and ClientActivityUtils.isEventOpen(previous.eventId) or false

	if previous.resetTime ~= ClientActivityUtils.getWeekCatchNextResetTime() or previous.isOpen ~= isOpen then
		self:refreshWeekCatch()
		facade:sendMsgToUI(MessageName.EVENT_CUR_PAGE_REFRESH)
		facade:sendMsgToUI(MessageName.EVENT_REFRESH_REDDOT)
	else
		self:refreshWeekCatchEliteWorld()
	end
end

function EventSystem:showWeekCatchTaskCompleted(eventId, taskId)
	local config = EventTaskData[taskId]

	if not config or not config.eventTitle then
		return
	end

	local weekCatchConfig = ClientActivityUtils.getWeekCatchConfig(eventId)

	pg.global.ui.tips:showWeeklyBossCompletionPrompt({
		eventId = eventId,
		taskTitle = pg.getLocalizationText(config.eventTitle),
		taskIcon = config.eventdownIcon,
		duration = weekCatchConfig and weekCatchConfig.taskShowTime
	})
end

function EventSystem:refreshWeekCatchEliteWorld()
	local snapshot = self._weekCatchSnapshot

	if not snapshot then
		return
	end

	local player = pg.me
	local canShow = snapshot.isOpen and player ~= nil and not player.isLeavingSpace and ClientActivityUtils.canShowEventTaskMarksInSpace(player)

	if canShow ~= snapshot.canShowEliteEffects then
		snapshot.canShowEliteEffects = canShow

		self:refreshWeekCatchEliteTargets(canShow and snapshot.eventId or nil)
	end
end

function EventSystem:refreshWeekCatchEliteTargets(eventId)
	local targets = eventId and ClientActivityUtils.getWeekCatchEliteTargets(eventId) or {}

	for taskId, oldTarget in pairs(self._weekCatchTargets) do
		local target = targets[taskId]

		if not target or target.sceneId ~= oldTarget.sceneId or target.sandboxId ~= oldTarget.sandboxId or target.effectKey ~= oldTarget.effectKey then
			self:clearEliteEffectTarget(taskId)

			self._weekCatchTargets[taskId] = nil
		end
	end

	for taskId, target in pairs(targets) do
		if not self._weekCatchTargets[taskId] then
			local success, reason = self:setEliteEffectTarget(taskId, target.sceneId, target.sandboxId, target.effectKey)

			if success then
				self._weekCatchTargets[taskId] = target
			else
				logger:warn("[WeekCatch] 头目标记配置无效 taskId=%s reason=%s", tostring(taskId), reason)
			end
		end
	end
end

function EventSystem:setEliteEffectTarget(taskId, sceneId, sandboxId, effectKey)
	local validIds = Utils.isPositiveInteger(taskId) and Utils.isPositiveInteger(sceneId) and Utils.isPositiveInteger(sandboxId)

	if not validIds or type(effectKey) ~= "string" or effectKey == "" then
		return false, "任务、场景、沙盒 ID 或特效 key 无效"
	end

	if not EventTaskData[taskId] then
		return false, "未找到运营活动任务配置"
	end

	if not EffectData[effectKey] or #EffectData[effectKey] == 0 then
		return false, "未找到特效配置"
	end

	local sandbox = SceneUtils.getSceneSandboxIdData(sceneId, sandboxId)

	if not sandbox then
		return false, "未找到沙盒配置"
	end

	local spawnerData = SceneUtils.getSceneSpawnerData(sceneId)
	local entityData = SceneUtils.getSceneEntityData(sceneId)
	local staticIds = {}

	for _, spawnerId in ipairs(sandbox.spawners or EMPTY_TABLE) do
		local spawner = spawnerData[spawnerId]

		for _, group in ipairs(spawner and spawner.spawnGroups or EMPTY_TABLE) do
			for _, staticId in ipairs(group.spawnIds or EMPTY_TABLE) do
				local entityConfig = entityData[staticId]
				local template = entityConfig and entityConfig.subType == "Puppet" and PuppetData[entityConfig.idInType]

				if template and Utils.isLabelElite(template.label) then
					staticIds[staticId] = true
				end
			end
		end
	end

	if not next(staticIds) then
		return false, "沙盒中没有配置 ELITE 头目"
	end

	local oldTarget = self._eliteEffectTargets[taskId]
	local target = {
		sceneId = sceneId,
		sandboxId = sandboxId,
		effectKey = effectKey,
		staticIds = staticIds
	}

	self._eliteEffectTargets[taskId] = target

	self:_refreshEliteEffectTarget(oldTarget)
	self:_refreshEliteEffectTarget(target)

	return true
end

function EventSystem:clearEliteEffectTarget(taskId)
	local target = self._eliteEffectTargets[taskId]

	self._eliteEffectTargets[taskId] = nil

	self:_refreshEliteEffectTarget(target)
end

function EventSystem:clearAllEliteEffectTargets()
	local targets = self._eliteEffectTargets

	self._eliteEffectTargets = {}

	for _, target in pairs(targets or EMPTY_TABLE) do
		self:_refreshEliteEffectTarget(target)
	end
end

function EventSystem:_refreshEliteEffectTarget(target)
	local space = pg.me and pg.me.space

	if not target or not space or space.sceneId ~= target.sceneId then
		return
	end

	for staticId in pairs(target.staticIds) do
		local entity = space:getEntityByStaticId(staticId)

		if entity and entity.space == space and entity.refreshEventEliteEffects then
			entity:refreshEventEliteEffects()
		end
	end
end

function EventSystem:getEliteEffectKeys(entity)
	local effectKeys = {}

	if not entity.space or not Utils.isElite(entity) then
		return effectKeys
	end

	for _, target in pairs(self._eliteEffectTargets) do
		local matches = target.sceneId == entity.space.sceneId and target.sandboxId == entity.sandboxId and target.staticIds[entity.staticId]

		if matches then
			effectKeys[target.effectKey] = true
		end
	end

	return effectKeys
end

return EventSystem
