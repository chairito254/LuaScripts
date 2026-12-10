-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\RankReward\\RankRewardModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local RankRewardData = require("Data.rank_reward_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local RankRewardModel = Class.LightClass("RankRewardModel", UIModel)
local PERCENTILE_POINTS_PER_PERCENT = 100

local function formatRankRate(rankRate)
	local rateText = string.format("%.2f", rankRate / PERCENTILE_POINTS_PER_PERCENT)

	return rateText:gsub("0+$", ""):gsub("%.$", "")
end

function RankRewardModel:getRewardList(rewardId, currentRank, currentPercentile)
	local config = RankRewardData[rewardId]
	local rewardList = {}

	self:appendRankRewards(rewardList, config.rankSet, config.rankReward, currentRank)
	self:appendPercentileRewards(rewardList, config.rankRateSet, config.rankRateReward, currentRank, currentPercentile)

	return rewardList
end

function RankRewardModel:appendRankRewards(rewardList, rankSet, rewardData, currentRank)
	if rankSet == nil or rewardData == nil then
		return
	end

	for index, rankRange in ipairs(rankSet) do
		local dropId = rewardData[index]

		rewardList[#rewardList + 1] = {
			title = self:getRankRangeText(rankRange),
			isCurrent = self:isCurrentRank(rankRange, currentRank or 0),
			rewards = LuaUIUtils.getRewardItemByDropId(dropId) or {}
		}
	end
end

function RankRewardModel:appendPercentileRewards(rewardList, rankRateSet, rewardData, currentRank, currentPercentile)
	if rankRateSet == nil or rewardData == nil then
		return
	end

	local canUsePercentile = (currentRank or 0) <= 0 and currentPercentile ~= nil
	local previousRankRate

	for index, rewardPoint in ipairs(rankRateSet) do
		local dropId = rewardData[index]

		rewardList[#rewardList + 1] = {
			title = self:getRankRateText(rewardPoint),
			isCurrent = canUsePercentile and self:isCurrentRankRate(rewardPoint, currentPercentile, previousRankRate) or false,
			rewards = LuaUIUtils.getRewardItemByDropId(dropId) or {}
		}
		previousRankRate = rewardPoint
	end
end

function RankRewardModel:getRankRangeText(rankRange)
	return pg.getFormatText(pg.getGameString("RANK_REWARD_RANGE"), rankRange[1], rankRange[2])
end

function RankRewardModel:getRankRateText(rankRate)
	return pg.getFormatText(pg.getGameString("RANK_REWARD_RATE"), formatRankRate(rankRate))
end

function RankRewardModel:isCurrentRank(rankRange, currentRank)
	return currentRank >= rankRange[1] and currentRank <= rankRange[2]
end

function RankRewardModel:isCurrentRankRate(rankRate, currentPercentile, previousRankRate)
	local previousPoint = previousRankRate or 0
	local isAbovePrevious = previousRankRate == nil or previousPoint < currentPercentile

	return isAbovePrevious and currentPercentile <= rankRate
end

return RankRewardModel
