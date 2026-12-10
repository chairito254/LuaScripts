-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\RobEggSeasonUtils.lua

local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local SeasonStageData = require("Data.season_stage_data")
local SeasonFunctionData = require("Data.egg_season_function_data")
local RobEggSeasonUtils = {}

function RobEggSeasonUtils.getSeasonName(seasonId)
	local season = SeasonStageData[seasonId]

	if season then
		for stageId = 1, 2 do
			local stage = season[stageId]
			local name = stage and stage.seasonName and pg.getLocalizationText(stage.seasonName)

			if name and name ~= "" and name ~= tostring(stage.seasonName) then
				return name
			end
		end
	end

	return string.format("S%d", seasonId)
end

function RobEggSeasonUtils.getSeasonLogo(seasonId)
	local config = SeasonFunctionData[seasonId]

	return config and config.logo
end

local function duration(value)
	local result = tonumber(value)

	if result and result >= 0 and result < math.huge then
		return result
	end
end

function RobEggSeasonUtils.getSeasonInfo(seasonId, now)
	local stages = SeasonStageData[seasonId]
	local firstStage = stages and stages[1]
	local lastStage = stages and stages[2]

	if not firstStage or not lastStage then
		return
	end

	local startTime = Utils.getConfigTimeOfArea(firstStage, "startDayTime")
	local endTime = Utils.getConfigTimeOfArea(lastStage, "endDayTime")

	if not startTime or not endTime or endTime <= startTime then
		return
	end

	now = now or Time.getSecond()

	local config = SeasonFunctionData[seasonId] or {}
	local countdownTime = duration(config.CountDownTime)
	local closeTime = duration(config.closeTime)
	local countdownStartTime = countdownTime and endTime - countdownTime
	local closeAt = closeTime and endTime - closeTime

	return {
		seasonId = seasonId,
		startTime = startTime,
		endTime = endTime,
		countdownStartTime = countdownStartTime,
		closeTime = closeTime,
		closeAt = closeAt,
		mainBanner = config.mainBanner,
		dailyBoxBanner = config.dailyBoxBanner,
		countdownVisible = countdownTime ~= nil and countdownTime > 0 and startTime <= now and countdownStartTime <= now and now < endTime,
		entryClosed = startTime <= now and (endTime <= now or closeAt ~= nil and closeAt <= now)
	}
end

function RobEggSeasonUtils.getCurrentSeasonInfo(now)
	local player = pg and pg.me
	local seasonId = player and player.curRobEggSeasonId
	local stageId = player and player.curRobEggSeasonStage

	if type(seasonId) ~= "number" or seasonId < 1 or seasonId >= math.huge or seasonId ~= math.floor(seasonId) or stageId ~= 1 and stageId ~= 2 then
		return
	end

	local info = RobEggSeasonUtils.getSeasonInfo(seasonId, now)

	if not info then
		return
	end

	info.stageId = stageId

	return info
end

function RobEggSeasonUtils.isEntryClosed(now)
	local info = RobEggSeasonUtils.getCurrentSeasonInfo(now)

	return info ~= nil and info.entryClosed == true
end

function RobEggSeasonUtils.getEntryClosedText(now)
	now = now or Time.getSecond()

	local info = RobEggSeasonUtils.getCurrentSeasonInfo(now)

	if not info or not info.entryClosed then
		return ""
	end

	return pg.getGameString("GRAB_EGG_SEASON_ENTRY_CLOSED")
end

function RobEggSeasonUtils.getCountdownText(now)
	now = now or Time.getSecond()

	local info = RobEggSeasonUtils.getCurrentSeasonInfo(now)

	if not info or not info.countdownVisible then
		return ""
	end

	local ClientTextUtils = require("Utils.ClientTextUtils")
	local remaining = math.max(0, math.ceil(info.endTime - now))
	local concat = ClientTextUtils.concatCountDownUnitsByLanguage

	if remaining >= 86400 then
		return concat(math.floor(remaining / 86400), pg.getGameString("DAY"), math.floor(remaining % 86400 / 3600), pg.getGameString("HOUR"))
	end

	return concat(math.floor(remaining / 3600), pg.getGameString("HOUR"), math.floor(remaining % 3600 / 60), pg.getGameString("MINUTE"))
end

return RobEggSeasonUtils
