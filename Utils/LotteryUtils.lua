-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LotteryUtils.lua

local CommonSwitch = require("Common.CommonSwitch")
local Utils = require("Common.Utils.Utils")
local GachaEntryData = require("Data.gacha_entry_data")
local ShopMallRecommendationData = require("Data.shopmall_recommendation_data")
local ShopMallCommodityData = require("Data.shopmall_commodity_data")
local ItemData = require("Data.item_data")
local GachaTimesData = require("Data.gacha_times_data")
local Time = require("Core.Common.Time")
local ItemEffectData = require("Data.item_effect_data")
local SysEventData = require("Data.sys_event_data")
local PlayerHeadIconData = require("Data.player_head_icon_data")
local PlayerHeadFrameData = require("Data.player_head_frame_data")
local LotteryUtils = {}

function LotteryUtils.canSwitchDisplay(entry)
	return Utils.isTable(entry) and Utils.isPositiveInteger(entry.changeSuit) and type(entry.changeScene) == "string" and entry.changeScene ~= "" and entry.changeScene ~= "0"
end

function LotteryUtils.getRecommendedCommodityId(drawId)
	if not drawId then
		return nil
	end

	for _, recommendation in pairs(ShopMallRecommendationData) do
		if recommendation.drawId == drawId and recommendation.commodityId then
			return recommendation.commodityId
		end
	end
end

function LotteryUtils.getFeaturedSuitQuality(drawId)
	drawId = tonumber(drawId)

	if not drawId or not GachaEntryData[drawId] then
		return nil
	end

	local commodityId = LotteryUtils.getRecommendedCommodityId(drawId)
	local commodity = commodityId and ShopMallCommodityData[commodityId]
	local item = commodity and ItemData[commodity.itemId]

	return item and item.quality
end

function LotteryUtils.hasDrawnShopCommodity(drawId, commodityConfig, player)
	local entry = drawId and GachaEntryData[drawId]
	local shopTagId = entry and tonumber(entry.shopItemId)

	if not shopTagId or not Utils.isTable(commodityConfig) or commodityConfig.tag ~= shopTagId or commodityConfig.limitNum ~= 1 then
		return false
	end

	local gacha = player and player.gachaMap and player.gachaMap[drawId]
	local records = gacha and gacha.itemRecords
	local itemId = tonumber(commodityConfig.itemId)

	return (tonumber(records and itemId and records[itemId]) or 0) > 0
end

function LotteryUtils.normalizeScheduleOverrides(data)
	if not Utils.isTable(data) then
		return nil, "overrides must be a table"
	end

	local normalized = {}

	for key, value in pairs(data) do
		if type(key) ~= "number" and type(key) ~= "string" then
			return nil, "invalid gachaId key type"
		end

		local id = tonumber(key)

		if not id or id <= 0 or id % 1 ~= 0 or not Utils.isTable(GachaEntryData[id]) then
			return nil, "invalid gachaId: " .. tostring(key)
		end

		if not Utils.isTable(value) or normalized[id] ~= nil then
			return nil, "invalid or duplicate schedule: " .. tostring(key)
		end

		local openTime, closeTime = value.openTime, value.closeTime

		if type(openTime) ~= "number" or openTime <= 0 or openTime % 1 ~= 0 or type(closeTime) ~= "number" or closeTime <= 0 or closeTime % 1 ~= 0 or closeTime < openTime then
			return nil, "invalid schedule times: " .. tostring(key)
		end

		normalized[id] = {
			openTime = openTime,
			closeTime = closeTime
		}
	end

	return normalized
end

function LotteryUtils.applyScheduleSnapshot(player, snapshot)
	if not player or not Utils.isTable(snapshot) or type(snapshot.scope) ~= "string" or snapshot.scope == "" then
		return false, "invalid schedule scope"
	end

	local schedules, err = LotteryUtils.normalizeScheduleOverrides(snapshot.schedules)

	if not schedules then
		return false, err
	end

	local previous = player._gachaScheduleOverrides
	local changed = previous == nil or player._gachaScheduleScope ~= snapshot.scope

	previous = previous or {}

	for drawId, schedule in pairs(schedules) do
		local old = previous[drawId]

		if not old or old.openTime ~= schedule.openTime or old.closeTime ~= schedule.closeTime then
			changed = true
		end
	end

	for drawId in pairs(previous) do
		if not schedules[drawId] then
			changed = true
		end
	end

	player._gachaScheduleOverrides = schedules
	player._gachaScheduleScope = snapshot.scope

	return true, changed
end

function LotteryUtils.getScheduleOverride(drawId, player)
	player = player or pg.me

	local schedules = player and player._gachaScheduleOverrides

	drawId = tonumber(drawId)

	return schedules and drawId and schedules[drawId] or nil
end

function LotteryUtils.getScheduleTimes(drawId, player)
	drawId = tonumber(drawId)

	local entry = drawId and GachaEntryData[drawId]

	if not Utils.isTable(entry) then
		return nil, nil
	end

	local schedule = LotteryUtils.getScheduleOverride(drawId, player)

	if schedule then
		return schedule.openTime, schedule.closeTime
	end

	local openTime = Utils.getConfigTimeOfArea(entry, "openTime")
	local closeTime = Utils.getConfigTimeOfArea(entry, "closeTime")

	if type(openTime) ~= "number" or type(closeTime) ~= "number" or closeTime < openTime then
		return nil, nil
	end

	return openTime, closeTime
end

function LotteryUtils.getNextScheduleChangeTime(player)
	local now = Time.getSecond()
	local nextTime

	for drawId in pairs(GachaEntryData) do
		local openTime, closeTime = LotteryUtils.getScheduleTimes(drawId, player)

		if openTime and closeTime then
			local changeTime = now < openTime and openTime or closeTime + 1

			if now < changeTime and (not nextTime or changeTime < nextTime) then
				nextTime = changeTime
			end
		end
	end

	return nextTime
end

function LotteryUtils.isEnabled()
	return CommonSwitch.EnableGacha == true
end

function LotteryUtils.isOpen(drawId)
	if not LotteryUtils.isEnabled() then
		return false
	end

	drawId = tonumber(drawId)

	if not drawId or drawId <= 0 then
		return false
	end

	local entryConfig = GachaEntryData[drawId]

	if not Utils.isTable(entryConfig) then
		return false
	end

	local openTime, closeTime = LotteryUtils.getScheduleTimes(drawId)

	if type(openTime) ~= "number" or type(closeTime) ~= "number" or closeTime < openTime then
		return false
	end

	local now = Time.getSecond()

	return openTime <= now and now <= closeTime
end

function LotteryUtils.getEntryDrawId(functionParam)
	if functionParam ~= nil then
		if not Utils.isTable(functionParam) then
			return nil
		end

		if functionParam[1] ~= nil then
			return tonumber(functionParam[1])
		end
	end

	local drawId

	for id in pairs(GachaEntryData) do
		if (not drawId or id < drawId) and LotteryUtils.isOpen(id) then
			drawId = id
		end
	end

	return drawId
end

function LotteryUtils.getCurCanShareCount(drawId)
	drawId = tonumber(drawId)

	local gachaMap = pg.me and pg.me.gachaMap or nil
	local gachaBase = drawId and Utils.isTable(gachaMap) and gachaMap[drawId] or nil

	if not Utils.isTable(gachaBase) or type(gachaBase.getCurCanShareCount) ~= "function" then
		return 0
	end

	local count = tonumber(gachaBase:getCurCanShareCount()) or 0

	return math.max(math.floor(count), 0)
end

function LotteryUtils.hasFreeDraw(drawId)
	drawId = tonumber(drawId)

	if not LotteryUtils.isOpen(drawId) then
		return false
	end

	local entry = GachaEntryData[drawId]

	if not Utils.isPositiveInteger(entry.freeNum) then
		return false
	end

	local freeType = entry.freeType

	if freeType ~= nil and freeType ~= 1 and freeType ~= 2 and freeType ~= 3 then
		return false
	end

	local gachaMap = pg.me and pg.me.gachaMap or nil
	local gachaBase = Utils.isTable(gachaMap) and gachaMap[drawId] or nil

	return Utils.isTable(gachaBase) and Utils.isPositiveInteger(gachaBase.freeNum)
end

function LotteryUtils.hasClaimableTimesReward(drawId)
	drawId = tonumber(drawId)

	if not LotteryUtils.isOpen(drawId) then
		return false
	end

	local gachaMap = pg.me and pg.me.gachaMap or nil
	local gachaBase = drawId and Utils.isTable(gachaMap) and gachaMap[drawId] or nil
	local rewardConfigs = drawId and GachaTimesData[drawId] or nil

	if not Utils.isTable(gachaBase) or not Utils.isTable(rewardConfigs) then
		return false
	end

	local drawCount = tonumber(gachaBase.drawCount) or 0
	local claimedTimesRewardNums = gachaBase.claimedTimesRewardNums

	for _, rewardConfig in ipairs(rewardConfigs) do
		local requiredNum = tonumber(rewardConfig.num)
		local claimed = Utils.isTable(claimedTimesRewardNums) and claimedTimesRewardNums[requiredNum] == true or false

		if requiredNum and requiredNum <= drawCount and not claimed then
			return true
		end
	end

	return false
end

function LotteryUtils.getHeadRewardOwned(player, itemId)
	local effectConfig = ItemEffectData[itemId]

	if not effectConfig or not Utils.isTable(effectConfig.eventId) or #effectConfig.eventId == 0 then
		return nil
	end

	local owned = true

	for _, eventId in ipairs(effectConfig.eventId) do
		local eventConfig = SysEventData[eventId]
		local configData, unlockDict, timedDict

		if eventConfig and eventConfig.eventType == "addHeadIcon" then
			configData = PlayerHeadIconData
			unlockDict = player and player.headIconDicts
			timedDict = player and player.headIconTimedDicts
		elseif eventConfig and eventConfig.eventType == "addHeadFrame" then
			configData = PlayerHeadFrameData
			unlockDict = player and player.headFrameDicts
			timedDict = player and player.headFrameTimedDicts
		else
			return nil
		end

		local unlockId = eventConfig.eventParam and eventConfig.eventParam[1]
		local config = unlockId and configData[unlockId]
		local unlocked = player ~= nil and config ~= nil and (config.defaultUnlock == 1 or unlockDict and unlockDict[unlockId] == true)

		if not unlocked and player and config then
			local timeInfo = timedDict and timedDict[unlockId]

			if timeInfo then
				local endTime = tonumber(timeInfo.endTime) or 0

				unlocked = endTime <= 0 or endTime - Time.getSecond() >= 1
			end
		end

		if not unlocked then
			owned = false
		end
	end

	return owned
end

return LotteryUtils
