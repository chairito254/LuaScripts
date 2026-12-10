-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationBuild\\HomeSeasonStationBuildModel.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local Utils = require("Common.Utils.Utils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local HomeSeasonConstructionRewardData = require("Data.home_season_construction_reward_data")
local HomeSeasonCombinedConstructionRewardData = require("Data.home_season_construction_combined_reward_data")
local HomeSeasonStationBuildModel = Class.LightClass("HomeSeasonStationBuildModel", UIModel)

HomeSeasonStationBuildModel.MAX_STATION_REWARD_COUNT = 5
HomeSeasonStationBuildModel.MAX_MEMBER_COUNT = 6
HomeSeasonStationBuildModel.REWARD_STATE_RECEIVED = 1

function HomeSeasonStationBuildModel.sortRewardById(left, right)
	return left.id < right.id
end

function HomeSeasonStationBuildModel.sortPersonalReward(left, right)
	if left.threshold ~= right.threshold then
		return left.threshold < right.threshold
	end

	return HomeSeasonStationBuildModel.sortRewardById(left, right)
end

function HomeSeasonStationBuildModel.sortMemberByContribution(left, right)
	if left.contribution ~= right.contribution then
		return left.contribution > right.contribution
	end

	return tostring(left.uid) < tostring(right.uid)
end

function HomeSeasonStationBuildModel.isBigReward(config)
	return tonumber(config.isBigReward) == 1
end

function HomeSeasonStationBuildModel.isConfigInSeasonStage(config, seasonStageId)
	for _, configuredStageId in ipairs(config.stageIds) do
		if configuredStageId == seasonStageId then
			return true
		end
	end

	return false
end

function HomeSeasonStationBuildModel.getRewardFlags(state, reached)
	state = tonumber(state) or 0

	return reached and state ~= HomeSeasonStationBuildModel.REWARD_STATE_RECEIVED, state == HomeSeasonStationBuildModel.REWARD_STATE_RECEIVED
end

function HomeSeasonStationBuildModel:setInfo(info)
	info = info or EMPTY_TABLE

	local player = pg.me

	self.seasonId = info.seasonId or player.homeSeasonId
	self.seasonStageId = info.stageId or player.homeSeasonStageId
	self.stationId = info.stationId or player.curCampStaticId
	self.moduleId = info.moduleId

	local state, memberMap = HomeSeasonUtils.getVisibleHomeSeasonConstruction(player, self.seasonId, self.stationId)

	if not state then
		state = {
			submitConstruction = 0,
			campConstruction = 0,
			seasonId = self.seasonId,
			stationId = self.stationId
		}
		memberMap = EMPTY_TABLE
	end

	self.buildData = state
	self.memberMap = memberMap
	self.hasData = true
end

function HomeSeasonStationBuildModel:getStationRewards()
	if not self.hasData then
		return EMPTY_TABLE
	end

	local rewardStateMap = pg.me.homeSeasonCombinedRewardState or EMPTY_TABLE
	local stationConstruction = (tonumber(self.buildData.campConstruction) or 0) + (tonumber(self.buildData.submitConstruction) or 0)
	local personalConstruction = (tonumber(pg.me.homeSeasonSubmitConstruction) or 0) + math.max(0, tonumber(pg.me.homeSeasonCampFurnitureConstruction) or 0)
	local result = {}

	for configId, config in pairs(HomeSeasonCombinedConstructionRewardData) do
		if HomeSeasonStationBuildModel.isConfigInSeasonStage(config, self.seasonStageId) then
			local stationReached = stationConstruction >= config.needCampConstruction
			local personalReached = personalConstruction >= config.needPersonalConstruction
			local rewardState = rewardStateMap[configId] or rewardStateMap[tostring(configId)]
			local canReceive, hasReceived = HomeSeasonStationBuildModel.getRewardFlags(rewardState, stationReached and personalReached)

			result[#result + 1] = {
				id = configId,
				stationThreshold = config.needCampConstruction,
				personalThreshold = config.needPersonalConstruction,
				stationReached = stationReached,
				personalReached = personalReached,
				rewardId = config.rewardId,
				canReceive = canReceive,
				hasReceived = hasReceived
			}
		end
	end

	table.sort(result, HomeSeasonStationBuildModel.sortRewardById)

	while #result > HomeSeasonStationBuildModel.MAX_STATION_REWARD_COUNT do
		table.remove(result)
	end

	return result
end

function HomeSeasonStationBuildModel:getPersonalRewards()
	if not self.hasData then
		return EMPTY_TABLE, nil
	end

	local rewardStateMap = pg.me.homeSeasonConstructionRewardState or EMPTY_TABLE
	local personalConstruction = (tonumber(pg.me.homeSeasonSubmitConstruction) or 0) + math.max(0, tonumber(pg.me.homeSeasonCampFurnitureConstruction) or 0)
	local allRewards = {}

	for configId, config in pairs(HomeSeasonConstructionRewardData) do
		if HomeSeasonStationBuildModel.isConfigInSeasonStage(config, self.seasonStageId) then
			local reached = personalConstruction >= config.needPersonalConstruction
			local canReceive, hasReceived = HomeSeasonStationBuildModel.getRewardFlags(rewardStateMap[configId], reached)

			allRewards[#allRewards + 1] = {
				id = configId,
				threshold = config.needPersonalConstruction,
				reached = reached,
				rewardId = config.rewardId,
				isBigReward = HomeSeasonStationBuildModel.isBigReward(config),
				canReceive = canReceive,
				hasReceived = hasReceived
			}
		end
	end

	table.sort(allRewards, HomeSeasonStationBuildModel.sortPersonalReward)

	local bigReward

	for index, reward in ipairs(allRewards) do
		if reward.isBigReward then
			bigReward = reward

			if not reward.hasReceived then
				for hiddenIndex = #allRewards, index + 1, -1 do
					table.remove(allRewards, hiddenIndex)
				end

				table.remove(allRewards, index)
			end

			break
		end
	end

	if bigReward and bigReward.hasReceived then
		bigReward = nil
	end

	return allRewards, bigReward
end

function HomeSeasonStationBuildModel:getMembers()
	if not self.hasData then
		return EMPTY_TABLE
	end

	local memberMap = self.memberMap

	if not Utils.isTable(memberMap) then
		return EMPTY_TABLE
	end

	local player = pg.me
	local personalConstruction = (tonumber(player.homeSeasonSubmitConstruction) or 0) + math.max(0, tonumber(player.homeSeasonCampFurnitureConstruction) or 0)
	local mergedMembers = HomeSeasonUtils.mergeStationResidentMembers(player, memberMap)
	local result = {}
	local hasSelf = false

	for uid, contribution in pairs(mergedMembers) do
		local normalizedUid = tonumber(uid) or uid
		local uidKey = tostring(normalizedUid)
		local playerInfo = pg.game.chat:getPlayerInfo(uidKey) or pg.game.chat:getPlayerInfo(normalizedUid) or EMPTY_TABLE
		local isSelf = uidKey == tostring(player.uid)

		hasSelf = hasSelf or isSelf

		local playerName = playerInfo.playerName
		local hasPlayerName = isSelf or not string.isNilOrEmpty(playerName)

		result[#result + 1] = {
			uid = normalizedUid,
			name = isSelf and player.playerName or hasPlayerName and playerName or uidKey,
			contribution = isSelf and personalConstruction or tonumber(contribution) or 0,
			isSelf = isSelf,
			hasPlayerName = hasPlayerName
		}
	end

	if not hasSelf then
		result[#result + 1] = {
			isSelf = true,
			hasPlayerName = true,
			uid = player.uid,
			name = player.playerName,
			contribution = personalConstruction
		}
	end

	table.sort(result, HomeSeasonStationBuildModel.sortMemberByContribution)

	while #result > HomeSeasonStationBuildModel.MAX_MEMBER_COUNT do
		table.remove(result)
	end

	return result
end

return HomeSeasonStationBuildModel
