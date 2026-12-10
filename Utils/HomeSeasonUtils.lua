-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\HomeSeasonUtils.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Time = require("Core.Common.Time")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ItemUtils = require("Common.Utils.ItemUtils")
local HomeSeasonData = require("Data.home_season_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonStageData = require("Data.home_season_stage_data")
local HomeSeasonModuleData = require("Data.home_season_module_data")
local HomeSeasonDescData = require("Data.home_season_desc_data")
local HomeSeasonCollectionItemData = require("Data.home_season_collection_item_data")
local HomeSeasonCollectionRewardData = require("Data.home_season_collection_reward_data")
local RedDotConst = require("Const.RedDotConst")
local QuestCommonUtils = require("Common.Utils.QuestCommonUtils")
local QuestConst = require("Common.Const.QuestConst")
local HomeSeasonMutationCollectionData = require("Data.home_season_mutation_collection_data")
local HomeSeasonMutationCollectionRewardData = require("Data.home_season_mutation_collection_reward_data")
local HomeSeasonDailyTaskData = require("Data.home_season_daily_task_data")
local HomeSeasonConstructionData = require("Data.home_season_construction_combined_reward_data")
local HomeSeasonConstructionRewardData = require("Data.home_season_construction_reward_data")
local ActivityConst = require("Common.Const.ActivityConst")
local RedDotUtils = require("Utils.RedDotUtils")
local ItemSourceData = require("Data.item_source_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeSeasonChristmasRewardData = require("Data.home_season_christmas_reward_data")
local HomeSeasonChristmasTreeData = require("Data.home_season_christmas_tree_data")
local HomeSeasonChristmasItemData = require("Data.home_season_christmas_item_data")
local HomeCampUtils = require("Common.Utils.HomeCampUtils")
local logger = require("Core.Log.LoggerManager").getLogger("HomeSeasonUtils")
local HomeSeasonUtils = {}

HomeSeasonUtils.COLLECTION_REWARD_STATE_CAN_RECEIVE = 1

function HomeSeasonUtils.getModuleRuleDesc(moduleId)
	local moduleInfo = HomeSeasonModuleData[moduleId]
	local descId = moduleInfo and moduleInfo.ruleDescId
	local descInfo = HomeSeasonDescData[descId]

	if not descInfo then
		logger:error("home season module rule desc missing moduleId=%s descId=%s", tostring(moduleId), tostring(descId))

		return nil
	end

	local tabDes = pg.getLocalizationText(descInfo.tabDes)
	local timeParams = {}
	local timeParamCount = 0

	for index = 1, 10 do
		timeParams[index] = ""

		local refTimeId = descInfo["refTimeId" .. index]

		if refTimeId and refTimeId ~= 0 then
			timeParamCount = index

			local timestamp = Utils.getConfigTimeOfAreaByData(nil, refTimeId)

			if timestamp then
				timeParams[index] = LuaUIUtils.timeStampToUtcString(timestamp)
			end
		end
	end

	if timeParamCount > 0 then
		tabDes = pg.getFormatText(tabDes, unpack(timeParams, 1, timeParamCount))
	end

	return tabDes
end

function HomeSeasonUtils.isSeasonOpen(seasonId, now)
	local seasonInfo = HomeSeasonData[seasonId]

	if not seasonInfo or seasonInfo.seasonalPlotsEnable ~= 1 then
		return false
	end

	now = now or Time.secondCache or Time.getSecond()

	local startTime = Utils.getConfigTimeOfAreaByData(seasonInfo.startDayTime, seasonInfo.startDayTimeRefId)
	local endTime = Utils.getConfigTimeOfAreaByData(seasonInfo.endDayTime, seasonInfo.endDayTimeRefId)

	return startTime ~= nil and endTime ~= nil and startTime <= now and now <= endTime
end

function HomeSeasonUtils.isSeasonAvailable(player, now)
	local seasonId = player and (player.homeSeasonId or 0) or 0

	if seasonId == 0 or (player.homeSeasonUnlockTs or 0) <= 0 then
		return false
	end

	return HomeSeasonUtils.isSeasonOpen(seasonId, now)
end

function HomeSeasonUtils.getSeasonMoneyId(player)
	local seasonId = player and (player.homeSeasonId or 0) or 0

	if seasonId == 0 then
		return
	end

	local seasonInfo = HomeSeasonData[seasonId]

	return seasonInfo and seasonInfo.seasonMoneyId
end

function HomeSeasonUtils.isSeasonUnlockConditionMet(player)
	local seasonId = player and (player.homeSeasonId or 0) or 0
	local seasonInfo = HomeSeasonData[seasonId]

	if not player or not seasonInfo then
		return false
	end

	if (player.homeSeasonUnlockTs or 0) > 0 then
		return true
	end

	return player.triggerMap ~= nil and player.triggerMap:isCompleteOrMeetCondition(seasonInfo.seasonUnlock)
end

function HomeSeasonUtils.isSeasonShopOpen(player, now)
	if not HomeSeasonUtils.isSeasonAvailable(player, now) then
		return false
	end

	local seasonId = player.homeSeasonId
	local seasonInfo = HomeSeasonData[seasonId]

	return seasonInfo ~= nil and HomeSeasonUtils.isModuleOpen(seasonId, seasonInfo.shopRefId, now)
end

function HomeSeasonUtils.getProgressRewardRedDotStyle(player, seasonId)
	seasonId = seasonId or player and player.homeSeasonId or 0

	if not HomeSeasonUtils.isSeasonAvailable(player) or player.homeSeasonId ~= seasonId then
		return RedDotConst.RedDotStyle.NONE
	end

	local rewardStateMap = player.homeSeasonCollectionRewardStateMap or {}

	for rewardRowId, rewardInfo in pairs(HomeSeasonCollectionRewardData) do
		if rewardInfo.seasonId == seasonId and rewardStateMap[rewardRowId] == HomeSeasonUtils.COLLECTION_REWARD_STATE_CAN_RECEIVE then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function HomeSeasonUtils.hasReceivableHomeSeasonDailyTaskReward(player, seasonId)
	seasonId = seasonId or player and player.homeSeasonId or 0

	if not HomeSeasonUtils.isSeasonAvailable(player) or player.homeSeasonId ~= seasonId then
		return false
	end

	local stageId = player.homeSeasonStageId
	local taskStateMap = player.homeSeasonTaskStateMap or EMPTY_TABLE
	local pendingRewardMap = player.homeSeasonTaskPendingRewardMap or EMPTY_TABLE

	for taskId, taskInfo in pairs(HomeSeasonDailyTaskData) do
		if taskInfo.seasonId == seasonId then
			local pendingRewardCount = pendingRewardMap[taskId] or 0
			local isCurrentStage = false
			local configuredStageIds = taskInfo.stageId

			if type(configuredStageIds) == "number" then
				isCurrentStage = configuredStageIds == stageId
			elseif type(configuredStageIds) == "table" or type(configuredStageIds) == "userdata" then
				for _, configuredStageId in pairs(configuredStageIds) do
					if configuredStageId == stageId then
						isCurrentStage = true

						break
					end
				end
			end

			if (pendingRewardCount > 0 or isCurrentStage) and (pendingRewardCount > 0 or taskStateMap[taskId] == ActivityConst.TaskState.Finihed_CanRecv) then
				return true
			end
		end
	end

	return false
end

function HomeSeasonUtils.isHomeSeasonStationBuildStage(seasonId, stageId)
	local stageInfo = HomeSeasonStageData[stageId]

	if not stageInfo or stageInfo.seasonId ~= seasonId then
		return false
	end

	for _, config in pairs(HomeSeasonConstructionData) do
		for _, configuredStageId in ipairs(config.stageIds) do
			if configuredStageId == stageId then
				return true
			end
		end
	end

	return false
end

function HomeSeasonUtils.getHomeSeasonConstructionStage(state, seasonStageId)
	local totalConstruction = (tonumber(state and state.campConstruction) or 0) + (tonumber(state and state.submitConstruction) or 0)
	local currentConfig, currentThreshold, finalConfig
	local finalThreshold = 0
	local stageIndex = 1
	local stageCount = 0

	for _, config in pairs(HomeSeasonConstructionData) do
		for _, configuredStageId in ipairs(config.stageIds) do
			if configuredStageId == seasonStageId then
				local threshold = tonumber(config.needCampConstruction) or 0

				stageCount = stageCount + 1

				if threshold <= totalConstruction then
					stageIndex = stageIndex + 1
				end

				if finalThreshold < threshold then
					finalConfig = config
					finalThreshold = threshold
				end

				if totalConstruction < threshold and (not currentThreshold or threshold < currentThreshold) then
					currentConfig = config
					currentThreshold = threshold
				end

				break
			end
		end
	end

	return currentConfig or finalConfig, totalConstruction, finalThreshold, math.min(stageIndex, stageCount)
end

function HomeSeasonUtils.getStationChangeConfirmText(player)
	if not HomeSeasonUtils.isSeasonAvailable(player) then
		return nil
	end

	if not HomeSeasonUtils.isHomeSeasonStationBuildStage(player.homeSeasonId, player.homeSeasonStageId) then
		return nil
	end

	return pg.getGameString("HOME_SEASON_STATION_CHANGE_CONFIRM")
end

function HomeSeasonUtils.copyHomeSeasonMemberConstructionMap(memberMap)
	if not Utils.isTable(memberMap) then
		return nil
	end

	local copied = {}

	for uid, contribution in pairs(memberMap) do
		copied[tonumber(uid) or uid] = tonumber(contribution) or 0
	end

	return copied
end

function HomeSeasonUtils.addStationResidentUid(uids, uid)
	if uid == nil or uid == "" then
		return
	end

	local numberUid = tonumber(uid)

	if numberUid == 0 then
		return
	end

	uids[tostring(numberUid or uid)] = numberUid or uid
end

function HomeSeasonUtils.collectStationResidentUids(player)
	local uids = {}
	local space = pg.space

	if player and space and space.isHomeCamp and space:isHomeCamp() and space:isSelfHomeCamp(player) then
		if Utils.isTable(space.campCarCreatedMap) then
			for rawUid, entId in pairs(space.campCarCreatedMap) do
				local carEnt = entId and pg.getEntity(entId)
				local uid = carEnt and not carEnt.destroyed and carEnt.ownerUid or rawUid

				HomeSeasonUtils.addStationResidentUid(uids, uid)
			end
		end

		return uids
	end

	if player and player.getPlayerHomeCampInfo then
		local campInfo = player:getPlayerHomeCampInfo()
		local carList = campInfo and campInfo.carList

		if Utils.isTable(carList) then
			for _, carInfo in pairs(carList) do
				if Utils.isTable(carInfo) then
					HomeSeasonUtils.addStationResidentUid(uids, carInfo.playerUid)
				end
			end
		end

		local loginUids = campInfo and campInfo.lineInfo and campInfo.lineInfo.loginUids

		if Utils.isTable(loginUids) then
			for _, loginUid in pairs(loginUids) do
				HomeSeasonUtils.addStationResidentUid(uids, loginUid)
			end
		end
	end

	return uids
end

function HomeSeasonUtils.mergeStationResidentMembers(player, memberMap)
	local contributions = HomeSeasonUtils.copyHomeSeasonMemberConstructionMap(memberMap) or {}
	local residents = HomeSeasonUtils.collectStationResidentUids(player)
	local merged = {}

	for _, uid in pairs(residents) do
		merged[uid] = contributions[uid] or contributions[tostring(uid)] or 0
	end

	return merged
end

function HomeSeasonUtils.isSameHomeSeasonId(left, right)
	if left == right then
		return true
	end

	local leftNumber = tonumber(left)
	local rightNumber = tonumber(right)

	return leftNumber ~= nil and leftNumber == rightNumber
end

function HomeSeasonUtils.getVisibleHomeSeasonConstruction(player, seasonId, stationId)
	if not player then
		return nil
	end

	seasonId = tonumber(seasonId or player.homeSeasonId) or 0
	stationId = tonumber(stationId or player.curCampStaticId) or 0

	local space = pg.space
	local state = space and space.homeSeasonConstructionState

	if state and space:isHomeCamp() and space:isSelfHomeCamp(player) and HomeSeasonUtils.isSameHomeSeasonId(state.seasonId, seasonId) and (stationId == 0 or HomeSeasonUtils.isSameHomeSeasonId(space.staticId, stationId)) then
		return state, space.homeSeasonMemberConstructionMap
	end

	state = player.homeSeasonConstructionState

	if not state or not HomeSeasonUtils.isSameHomeSeasonId(state.seasonId, seasonId) then
		return nil
	end

	local playerStationId = tonumber(player.curCampStaticId) or 0

	if stationId ~= 0 and playerStationId ~= 0 and not HomeSeasonUtils.isSameHomeSeasonId(playerStationId, stationId) then
		return nil
	end

	return state, player.homeSeasonMemberConstructionMap
end

function HomeSeasonUtils.hasReceivableHomeSeasonStationReward(player, seasonId)
	seasonId = seasonId or player and player.homeSeasonId or 0

	if not HomeSeasonUtils.isSeasonAvailable(player) or player.homeSeasonId ~= seasonId then
		return false
	end

	local state = HomeSeasonUtils.getVisibleHomeSeasonConstruction(player, seasonId, player.curCampStaticId)
	local stageId = player.homeSeasonStageId
	local stationConstruction = state and (tonumber(state.campConstruction) or 0) + (tonumber(state.submitConstruction) or 0) or 0
	local personalConstruction = (tonumber(player.homeSeasonSubmitConstruction) or 0) + math.max(0, tonumber(player.homeSeasonCampFurnitureConstruction) or 0)
	local combinedState = player.homeSeasonCombinedRewardState or EMPTY_TABLE

	for rewardId, config in pairs(HomeSeasonConstructionData) do
		if HomeSeasonUtils.isConfigInSeasonStage(config, stageId) and combinedState[rewardId] ~= 1 and stationConstruction >= (tonumber(config.needCampConstruction) or 0) and personalConstruction >= (tonumber(config.needPersonalConstruction) or 0) then
			return true
		end
	end

	local personalState = player.homeSeasonConstructionRewardState or EMPTY_TABLE
	local bigRewardThreshold

	for rewardId, config in pairs(HomeSeasonConstructionRewardData) do
		if HomeSeasonUtils.isConfigInSeasonStage(config, stageId) and tonumber(config.isBigReward) == 1 and personalState[rewardId] ~= 1 then
			local threshold = tonumber(config.needPersonalConstruction) or 0

			if not bigRewardThreshold or threshold < bigRewardThreshold then
				bigRewardThreshold = threshold
			end
		end
	end

	for rewardId, config in pairs(HomeSeasonConstructionRewardData) do
		if HomeSeasonUtils.isConfigInSeasonStage(config, stageId) and personalState[rewardId] ~= 1 and (not bigRewardThreshold or bigRewardThreshold >= (tonumber(config.needPersonalConstruction) or 0)) and personalConstruction >= (tonumber(config.needPersonalConstruction) or 0) then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.isConfigInSeasonStage(config, seasonStageId)
	for _, configuredStageId in ipairs(config.stageIds or EMPTY_TABLE) do
		if configuredStageId == seasonStageId then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.isStageModuleEnabled(seasonId, stageId, moduleId)
	if not seasonId or not stageId or not moduleId then
		return false
	end

	local stageInfo = HomeSeasonStageData[stageId]

	if not stageInfo or stageInfo.seasonId ~= seasonId then
		return false
	end

	for _, configId in ipairs(stageInfo.moduleList or EMPTY_TABLE) do
		if configId == moduleId then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.getCurrentStageId(seasonId, now)
	now = now or Time.secondCache or Time.getSecond()

	if not HomeSeasonUtils.isSeasonOpen(seasonId, now) then
		return 0
	end

	local matchedStageId = 0

	for stageId, stageInfo in pairs(HomeSeasonStageData) do
		if stageInfo.seasonId == seasonId then
			local startTime = Utils.getConfigTimeOfAreaByData(stageInfo.startDayTime, stageInfo.startDayTimeRefId)
			local endTime = Utils.getConfigTimeOfAreaByData(stageInfo.endDayTime, stageInfo.endDayTimeRefId)

			if startTime and endTime and startTime <= now and now <= endTime and matchedStageId < stageId then
				matchedStageId = stageId
			end
		end
	end

	return matchedStageId
end

function HomeSeasonUtils.getUnfinishedPreQuestId(player)
	local questId = HomeSeasonConfigData.homeSeasonPreQuest

	if player and questId and questId ~= 0 and not QuestCommonUtils.questCompleted(player, questId) then
		return questId
	end

	return nil
end

function HomeSeasonUtils.getSortedStages(seasonId)
	local stageList = {}

	for stageId, stageInfo in pairs(HomeSeasonStageData) do
		if stageInfo.seasonId == seasonId then
			table.insert(stageList, {
				id = stageId,
				info = stageInfo,
				startTime = Utils.getConfigTimeOfAreaByData(stageInfo.startDayTime, stageInfo.startDayTimeRefId)
			})
		end
	end

	table.sort(stageList, function(lhs, rhs)
		if lhs.startTime ~= rhs.startTime then
			if lhs.startTime == nil then
				return false
			elseif rhs.startTime == nil then
				return true
			end

			return lhs.startTime < rhs.startTime
		end

		return lhs.id < rhs.id
	end)

	return stageList
end

function HomeSeasonUtils.getFirstUnfinishedStageQuestId(player, now)
	local seasonId = player and (player.homeSeasonId or 0) or 0
	local currentStageId = HomeSeasonUtils.getCurrentStageId(seasonId, now)
	local currentStageInfo = HomeSeasonStageData[currentStageId]

	if not player or not currentStageInfo or currentStageInfo.seasonId ~= seasonId then
		return nil
	end

	for _, stage in ipairs(HomeSeasonUtils.getSortedStages(seasonId)) do
		local questId = stage.info.stageQuestId

		if questId and questId ~= 0 and not QuestCommonUtils.questCompleted(player, questId) then
			return questId
		end

		if stage.id == currentStageId then
			break
		end
	end

	return nil
end

function HomeSeasonUtils.getTraceableHomeSeasonQuestId(player, questId, visitedQuestIds)
	if not player or not questId or questId == 0 then
		return nil
	end

	visitedQuestIds = visitedQuestIds or {}

	if visitedQuestIds[questId] then
		return nil
	end

	visitedQuestIds[questId] = true

	local questState = QuestCommonUtils.getQuestState(player, questId)

	if questState == QuestConst.QUEST_STATE.UNRECEIVE or questState == QuestConst.QUEST_STATE.RECEIVED then
		return questId
	end

	if questState ~= QuestConst.QUEST_STATE.INIT then
		return nil
	end

	local QuestUtils = require("GameApp.Quest.QuestUtils")
	local questConfig = QuestUtils.getQuestConfig(questId)

	for _, preQuestIds in pairs(questConfig and questConfig.preQuests or {}) do
		if Utils.isTable(preQuestIds) then
			for _, preQuestId in ipairs(preQuestIds) do
				local traceQuestId = HomeSeasonUtils.getTraceableHomeSeasonQuestId(player, preQuestId, visitedQuestIds)

				if traceQuestId then
					return traceQuestId
				end
			end
		end
	end

	return nil
end

function HomeSeasonUtils.acceptAndTraceHomeSeasonQuest(player, questId)
	local traceQuestId = HomeSeasonUtils.getTraceableHomeSeasonQuestId(player, questId)

	if not traceQuestId then
		return false
	end

	local QuestUtils = require("GameApp.Quest.QuestUtils")
	local questState = QuestCommonUtils.getQuestState(player, traceQuestId)

	if questState == QuestConst.QUEST_STATE.UNRECEIVE then
		player:acceptQuest(traceQuestId, function(retStatus, acceptedQuestId)
			if retStatus and retStatus.status then
				QuestUtils.questManualForce(acceptedQuestId or traceQuestId, 1)
			end
		end)

		return true
	elseif questState == QuestConst.QUEST_STATE.RECEIVED then
		QuestUtils.questManualForce(traceQuestId, 1)

		return true
	end

	return false
end

function HomeSeasonUtils.getNextStageChangeTime(seasonId, now)
	now = now or Time.secondCache or Time.getSecond()

	local nextChangeTime

	for _, stageInfo in pairs(HomeSeasonStageData) do
		if stageInfo.seasonId == seasonId then
			local startTime = Utils.getConfigTimeOfAreaByData(stageInfo.startDayTime, stageInfo.startDayTimeRefId)
			local endTime = Utils.getConfigTimeOfAreaByData(stageInfo.endDayTime, stageInfo.endDayTimeRefId)

			if startTime and now < startTime and (not nextChangeTime or startTime < nextChangeTime) then
				nextChangeTime = startTime
			end

			local closeTime = endTime and endTime + 1

			if closeTime and now < closeTime and (not nextChangeTime or closeTime < nextChangeTime) then
				nextChangeTime = closeTime
			end
		end
	end

	return nextChangeTime
end

function HomeSeasonUtils.isModuleOpen(seasonId, moduleId, now)
	if not seasonId or not moduleId then
		return false
	end

	now = now or Time.secondCache or Time.getSecond()

	if not HomeSeasonUtils.isSeasonOpen(seasonId, now) then
		return false
	end

	local stageId = HomeSeasonUtils.getCurrentStageId(seasonId, now)

	if stageId == 0 then
		return false
	end

	local moduleInfo = HomeSeasonModuleData[moduleId]

	if not moduleInfo or moduleInfo.seasonId ~= seasonId or not HomeSeasonUtils.isStageModuleEnabled(seasonId, stageId, moduleId) then
		return false
	end

	local startTime = Utils.getConfigTimeOfAreaByData(moduleInfo.startDayTime, moduleInfo.startDayTimeRefId)
	local endTime = Utils.getConfigTimeOfAreaByData(moduleInfo.endDayTime, moduleInfo.endDayTimeRefId)

	if moduleInfo.startDayTimeRefId and moduleInfo.startDayTimeRefId ~= 0 and startTime == nil or moduleInfo.endDayTimeRefId and moduleInfo.endDayTimeRefId ~= 0 and endTime == nil then
		return false
	end

	return (not startTime or startTime <= now) and (not endTime or now <= endTime)
end

function HomeSeasonUtils.isCollectionModuleOpen(seasonId, now)
	local seasonInfo = HomeSeasonData[seasonId]

	return seasonInfo ~= nil and HomeSeasonUtils.isModuleOpen(seasonId, seasonInfo.progressRefId, now)
end

function HomeSeasonUtils.getCollectionPointPerItem(itemId, now)
	if not itemId then
		return nil
	end

	now = now or Time.secondCache or Time.getSecond()

	for _, collectionInfo in pairs(HomeSeasonCollectionItemData) do
		if collectionInfo.itemId == itemId and (collectionInfo.pointPerItem or 0) > 0 and HomeSeasonUtils.isCollectionModuleOpen(collectionInfo.seasonId, now) then
			return collectionInfo.pointPerItem, collectionInfo.seasonId
		end
	end

	return nil
end

function HomeSeasonUtils.isHomeSeasonMutationCropItem(seasonId, itemId)
	local cropInfo = itemId and HomeSeasonMutationCollectionData[itemId]

	return cropInfo ~= nil and cropInfo.seasonId == seasonId
end

function HomeSeasonUtils.getHomeSeasonMutationItemCount(player, itemId)
	if not player or not itemId then
		return 0
	end

	local itemCount = ItemUtils.getItemCountById(player, itemId)

	if player:isInSelfHomeland() then
		itemCount = itemCount + ItemUtils.getWareHouseItemCount(player, itemId)
	end

	return itemCount
end

function HomeSeasonUtils.hasCollectableHomeSeasonMutationCrop(player, seasonId, typeId)
	if not player then
		return false
	end

	local collectedMap = player.homeSeasonMutationCollectedMap or {}

	for itemId, cropInfo in pairs(HomeSeasonMutationCollectionData) do
		if cropInfo.seasonId == seasonId and (typeId == nil or cropInfo.typeid == typeId) and collectedMap[itemId] == nil and HomeSeasonUtils.getHomeSeasonMutationItemCount(player, itemId) > 0 then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.hasReceivableHomeSeasonMutationReward(player, seasonId)
	if not player then
		return false
	end

	local starBySeason = player.homeSeasonMutationStarBySeason or {}
	local receivedMap = player.homeSeasonMutationRewardReceived or {}
	local currentStar = starBySeason[seasonId] or 0

	for rewardId, rewardInfo in pairs(HomeSeasonMutationCollectionRewardData) do
		if rewardInfo.seasonId == seasonId and currentStar >= (rewardInfo.needPoint or 0) and receivedMap[rewardId] ~= true then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.hasReceivableChristmasTreeReward(player, moduleId)
	local rewards = HomeSeasonChristmasRewardData[moduleId]

	if not player or not rewards then
		return false
	end

	local buildingId = player.campVoteResultMap[Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_VOTE]
	local slots = buildingId and player.seasonBuildingDecorationMap[buildingId]

	if not slots then
		return false
	end

	local score = #slots
	local claimed = player.seasonBuildingRewardMap[moduleId] or EMPTY_TABLE

	for rewardIndex, reward in pairs(rewards) do
		if score >= reward.score and not claimed[rewardIndex] then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.hasReceivableHomeSeasonVoteReward(player, moduleId)
	local moduleInfo = HomeSeasonModuleData[moduleId]

	if not moduleInfo or not HomeCampUtils.getVoteConfig(moduleId) or not HomeSeasonUtils.isSeasonAvailable(player) or player.homeSeasonId ~= moduleInfo.seasonId then
		return false
	end

	local totalVotes = HomeCampUtils.getModuleVoteTotalCount(moduleId, player.homeSeasonVoteCountMap)
	local claimedRewards = player.voteRewardMap[moduleId] or EMPTY_TABLE

	for index, reward in ipairs(HomeSeasonConfigData.homeSeasonVoteTotalRewards) do
		if totalVotes >= reward[1] and claimedRewards[index] ~= true then
			return true
		end
	end

	return false
end

function HomeSeasonUtils.isHomeSeasonModuleEntryNew(player, redDotPath)
	if not player or not redDotPath then
		return false
	end

	return player:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, redDotPath, true)
end

function HomeSeasonUtils.markHomeSeasonModuleEntryViewed(player, redDotPath)
	if not player or not redDotPath then
		return false
	end

	return player:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, redDotPath, false)
end

function HomeSeasonUtils.getHomeSeasonModuleRedDotPath(seasonId, moduleType, moduleId)
	if HomeCampUtils.getVoteConfig(moduleId) then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_VOTE_ENTRY, seasonId, moduleId)
	elseif moduleId == Const.HOMELAND_SEASON_MODULE_ID.STATION_BUILD then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_STATION_BUILD_ENTRY, seasonId)
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.DAILY_QUEST then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_DAILY_QUEST_ENTRY, seasonId)
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.ITEM_COLLECT then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_ITEM_COLLECT_ENTRY, seasonId)
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.PREPARE_QUEST then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_PREPARE_QUEST_ENTRY, seasonId)
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.PARTY then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_PARTY_ENTRY, seasonId)
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.DECORATION then
		return string.format(RedDotConst.RedDotPath.HOME_SEASON_DECORATION_ENTRY, seasonId)
	end
end

function HomeSeasonUtils.tryTriggerModuleSource(moduleId)
	local moduleInfo = HomeSeasonModuleData[moduleId]

	if not moduleInfo then
		return false
	end

	local sourceId = moduleInfo.sourceId

	if type(sourceId) ~= "number" or sourceId <= 0 then
		return false
	end

	local sourceData = ItemSourceData[sourceId]

	if not sourceData then
		return false
	end

	local isOpenUI = sourceData.type == LuaUIUtils.ITEM_SOURCE_TYPE_EVENT and LuaUIUtils.findItemSourceEvent(sourceData.param, {
		openUI = true
	}) ~= nil

	if not isOpenUI then
		pg.global.ui:closeAllNormalPanel()
	end

	LuaUIUtils.clueSeek(sourceData, nil, nil, sourceId)

	return true
end

function HomeSeasonUtils.getHomeSeasonModuleRedDotStyle(player, seasonId, moduleId, moduleType, redDotPath)
	if not HomeSeasonUtils.isModuleOpen(seasonId, moduleId) then
		return RedDotConst.RedDotStyle.NONE
	end

	if HomeCampUtils.getVoteConfig(moduleId) then
		if HomeSeasonUtils.hasReceivableHomeSeasonVoteReward(player, moduleId) then
			return RedDotConst.RedDotStyle.REWARD
		end
	elseif moduleId == Const.HOMELAND_SEASON_MODULE_ID.STATION_BUILD then
		if HomeSeasonUtils.hasReceivableHomeSeasonStationReward(player, seasonId) then
			return RedDotConst.RedDotStyle.REWARD
		end
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.DAILY_QUEST then
		if HomeSeasonUtils.hasReceivableHomeSeasonDailyTaskReward(player, seasonId) then
			return RedDotConst.RedDotStyle.REWARD
		end
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.ITEM_COLLECT then
		if HomeSeasonUtils.hasReceivableHomeSeasonMutationReward(player, seasonId) then
			return RedDotConst.RedDotStyle.REWARD
		end

		if HomeSeasonUtils.hasCollectableHomeSeasonMutationCrop(player, seasonId) then
			return RedDotConst.RedDotStyle.POINT
		end
	elseif moduleType == Const.HOMELAND_SEASON_MODULE_TYPE.DECORATION then
		local space = player and player.space

		if space and space:isHomeCamp() and HomeSeasonUtils.hasReceivableChristmasTreeReward(player, moduleId) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	redDotPath = redDotPath or HomeSeasonUtils.getHomeSeasonModuleRedDotPath(seasonId, moduleType, moduleId)

	if HomeSeasonUtils.isHomeSeasonModuleEntryNew(player, redDotPath) then
		return RedDotConst.RedDotStyle.NEW
	end

	return RedDotConst.RedDotStyle.NONE
end

function HomeSeasonUtils.getHomeSeasonRedDotStyle(player, seasonId)
	seasonId = seasonId or player and player.homeSeasonId or 0

	if not HomeSeasonUtils.isSeasonAvailable(player) or player.homeSeasonId ~= seasonId then
		return RedDotConst.RedDotStyle.NONE
	end

	local seasonInfo = HomeSeasonData[seasonId]
	local styleList = {
		HomeSeasonUtils.getProgressRewardRedDotStyle(player, seasonId)
	}

	for _, moduleId in ipairs(seasonInfo.funcRefIds or EMPTY_TABLE) do
		local moduleInfo = HomeSeasonModuleData[moduleId]

		if moduleInfo and moduleInfo.seasonId == seasonId then
			styleList[#styleList + 1] = HomeSeasonUtils.getHomeSeasonModuleRedDotStyle(player, seasonId, moduleId, moduleInfo.type)
		end
	end

	local redDotStyle = RedDotUtils.calculateRedDotPriority(styleList)

	if redDotStyle == RedDotConst.RedDotStyle.NEW then
		return RedDotConst.RedDotStyle.NONE
	end

	return redDotStyle
end

function HomeSeasonUtils.readChristmasTreeDecorations(slots)
	local decorations = {}

	if not slots then
		return decorations
	end

	for slotId, slot in pairs(slots) do
		local pointInfo

		for _, areaPoints in pairs(HomeSeasonChristmasTreeData) do
			pointInfo = areaPoints[slotId]

			if pointInfo then
				break
			end
		end

		if pointInfo then
			local itemInfo = HomeSeasonChristmasItemData[slot.itemId]

			decorations[slotId] = {
				itemId = slot.itemId,
				instanceId = pointInfo.name .. "_" .. slot.itemId,
				pointName = pointInfo.name,
				prefabResId = itemInfo.PrefabResId,
				scale = slot.scale,
				uid = slot.uid
			}
		end
	end

	return decorations
end

function HomeSeasonUtils.applyChristmasTreeDecorations(modelView, previous, decorations)
	local modelInfo = modelView.modelInfo
	local changed = false

	for slotId, old in pairs(previous) do
		local current = decorations[slotId]

		if not current or current.instanceId ~= old.instanceId then
			modelInfo:RemoveAttachInfoWithId(old.instanceId)

			changed = true
		end
	end

	if next(decorations) then
		modelView:InitAttachModel()
	end

	for slotId, current in pairs(decorations) do
		local old = previous[slotId]

		if not old or old.instanceId ~= current.instanceId or old.scale ~= current.scale then
			modelInfo:AddAttachInfo(current.prefabResId, current.instanceId, current.pointName, Vector3.zero, Vector3.zero, Vector3.New(current.scale, current.scale, current.scale), false)

			changed = true
		end
	end

	return changed
end

return HomeSeasonUtils
