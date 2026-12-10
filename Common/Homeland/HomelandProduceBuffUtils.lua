-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Homeland\\HomelandProduceBuffUtils.lua

local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local HomeSeasonBuffData = require("Data.home_season_buff_data")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local HomelandProduceBuffUtils = {}

HomelandProduceBuffUtils.TIME_PROGRESS_EPSILON = 1e-07
HomelandProduceBuffUtils.CROP_EXTRA_ITEM_EFFECT_TYPE = 12
HomelandProduceBuffUtils.ENERGY_EFFECT_TYPE = 1
HomelandProduceBuffUtils.BONUS_FIELDS = {
	nil,
	"workEfficiency",
	nil,
	"electricSupply",
	"growTimeReduction",
	"workloadReduction",
	"wishingStarEfficiency"
}

function HomelandProduceBuffUtils.getActiveBuffData(buffId, state, timestamp)
	local row = HomeSeasonBuffData[buffId]

	if row and (HomelandProduceBuffUtils.BONUS_FIELDS[row.effectType] or row.effectType == HomelandProduceBuffUtils.CROP_EXTRA_ITEM_EFFECT_TYPE) and timestamp < (state.buffTime or 0) and ((state.effectCountLimit or 0) <= 0 or (state.effectCount or 0) < state.effectCountLimit) then
		return row
	end
end

function HomelandProduceBuffUtils.getBonuses(space, ornamentId, timestamp)
	local states = space.homeOwnerBuffStateMap

	if not states then
		return nil
	end

	local facilityId

	if ornamentId ~= nil then
		local ornament = space.ornament and space.ornament[ornamentId]

		facilityId = ornament and Utils.getHomeOrnamentCurLevelInfo(ornament.homeId)

		if not facilityId then
			return nil
		end
	end

	local bonuses

	for buffId, state in pairs(states) do
		local row = HomelandProduceBuffUtils.getActiveBuffData(buffId, state, timestamp)

		if row and HomelandProduceBuffUtils.BONUS_FIELDS[row.effectType] then
			local field = HomelandProduceBuffUtils.BONUS_FIELDS[row.effectType]
			local matched = field == "wishingStarEfficiency" and ornamentId == nil

			if field ~= "wishingStarEfficiency" and facilityId then
				local targets = row.effectFacilityId

				matched = not targets or #targets == 0

				for _, targetId in ipairs(targets or EMPTY_TABLE) do
					if targetId == facilityId then
						matched = true

						break
					end
				end
			end

			if matched then
				local value = (state.buffValue or 0) / 100

				bonuses = bonuses or {}
				bonuses[field] = math.max(bonuses[field] or value, value)
			end
		end
	end

	return bonuses
end

function HomelandProduceBuffUtils.getEnergyCostRatio(space, timestamp)
	timestamp = timestamp or Time.secondCache

	local reduction = 0

	if space.getHomeSeasonBuffEffectValue then
		reduction = space:getHomeSeasonBuffEffectValue(HomelandProduceBuffUtils.ENERGY_EFFECT_TYPE, nil, timestamp) or 0
	else
		for buffId, state in pairs(space.homeOwnerBuffStateMap or EMPTY_TABLE) do
			local row = HomeSeasonBuffData[buffId]

			if row and row.effectType == HomelandProduceBuffUtils.ENERGY_EFFECT_TYPE and timestamp < state.buffTime and (state.effectCountLimit <= 0 or state.effectCount < state.effectCountLimit) then
				reduction = math.max(reduction, state.buffValue)
			end
		end
	end

	return 1 - math.max(0, math.min(100, reduction)) / 100
end

function HomelandProduceBuffUtils.getCropExtraItemBuff(space, timestamp)
	local selectedId, selectedState, selectedRow

	for buffId, state in pairs(space.homeOwnerBuffStateMap or EMPTY_TABLE) do
		local row = HomelandProduceBuffUtils.getActiveBuffData(buffId, state, timestamp)

		if row and row.effectType == HomelandProduceBuffUtils.CROP_EXTRA_ITEM_EFFECT_TYPE and (state.effectCountLimit or 0) > (state.effectCount or 0) and (not selectedState or state.buffValue > selectedState.buffValue or state.buffValue == selectedState.buffValue and buffId < selectedId) then
			selectedId, selectedState, selectedRow = buffId, state, row
		end
	end

	return selectedId, selectedState, selectedRow
end

function HomelandProduceBuffUtils.getNextChangeTs(space, timestamp)
	local nextChangeTs

	for buffId, state in pairs(space.homeOwnerBuffStateMap or EMPTY_TABLE) do
		if HomelandProduceBuffUtils.getActiveBuffData(buffId, state, timestamp) and (not nextChangeTs or nextChangeTs > state.buffTime) then
			nextChangeTs = state.buffTime
		end
	end

	return nextChangeTs
end

function HomelandProduceBuffUtils.getTimestamp(space)
	return space._homelandProduceTs or Time.getSecond()
end

function HomelandProduceBuffUtils.getWishingStarRatio(space, timestamp)
	local bonuses = HomelandProduceBuffUtils.getBonuses(space, nil, timestamp or HomelandProduceBuffUtils.getTimestamp(space))
	local ratio = 1 + (bonuses and bonuses.wishingStarEfficiency or 0)

	assert(ratio >= 1 and ratio < math.huge, "invalid homeland wishing star buff ratio")

	return ratio
end

function HomelandProduceBuffUtils.getRatios(space, ornamentId)
	local bonuses = HomelandProduceBuffUtils.getBonuses(space, ornamentId, space._homelandProduceBuffTs or HomelandProduceBuffUtils.getTimestamp(space))

	if not bonuses then
		return 1, 0, 1, 1
	end

	local workRatio = 1 + (bonuses.workEfficiency or 0)
	local electricBonus = bonuses.electricSupply or 0
	local timeRatio = 1 - (bonuses.growTimeReduction or 0)
	local workloadRatio = 1 - (bonuses.workloadReduction or 0)

	assert(workRatio >= 1 and workRatio < math.huge and electricBonus >= 0 and electricBonus < math.huge and timeRatio > 0 and timeRatio <= 1 and workloadRatio > 0 and workloadRatio <= 1, "invalid homeland produce buff ratios")

	return workRatio, electricBonus, timeRatio, workloadRatio
end

function HomelandProduceBuffUtils.getWorkRatio(space, ornamentId, facilityInfo, opId, buffWorkRatio)
	local workRatio = buffWorkRatio or HomelandProduceBuffUtils.getRatios(space, ornamentId)

	return Utils.getFinalEnvWorkRatio(facilityInfo, opId) * workRatio
end

function HomelandProduceBuffUtils.getFormulaTime(space, ornamentId, formulaInfo, timeRatio)
	if timeRatio == nil then
		local _, _, currentTimeRatio = HomelandProduceBuffUtils.getRatios(space, ornamentId)

		timeRatio = currentTimeRatio
	end

	return math.ceil(formulaInfo.time * timeRatio)
end

function HomelandProduceBuffUtils.getFormulaWorkload(space, ornamentId, formulaInfo, workloadRatio)
	if workloadRatio == nil then
		local _, _, _, currentWorkloadRatio = HomelandProduceBuffUtils.getRatios(space, ornamentId)

		workloadRatio = currentWorkloadRatio
	end

	return math.ceil((formulaInfo.workload or 0) * workloadRatio)
end

function HomelandProduceBuffUtils.getElectricWorkRatio(space, groupInfo, homeEnvMap, maxWorkRate)
	if groupInfo.totalCost <= 0 or groupInfo.totalProduce <= 0 then
		return 0
	end

	local extraSupply = 0

	for _, ornamentId in pairs(groupInfo.mainOrnaments) do
		local _, electricBonus = HomelandProduceBuffUtils.getRatios(space, ornamentId)

		extraSupply = extraSupply + homeEnvMap[ornamentId].envProduce * electricBonus
	end

	return math.min(maxWorkRate, groupInfo.totalProduce / groupInfo.totalCost) + extraSupply / groupInfo.totalProduce
end

return HomelandProduceBuffUtils
