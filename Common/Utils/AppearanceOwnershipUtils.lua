-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AppearanceOwnershipUtils.lua

local Time = require("Core.Common.Time")
local SuitData = require("Data.appearance_suit_data")
local HairSuitData = require("Data.avatar_hair_suit_data")
local MakeupSuitData = require("Data.appearance_makeup_preset_data")
local PetJewelryData = require("Data.appearance_jewelry_pet_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local AppearanceOwnershipUtils = {}

function AppearanceOwnershipUtils.getExpireTime(unit)
	if not unit then
		return 0
	end

	local legacy, trial = unit.expiredTime or 0, unit.nonStackExpiredTime or 0

	return math.max(legacy, trial)
end

function AppearanceOwnershipUtils.isUnitOwned(unit, now)
	if not unit then
		return false
	end

	local expiry = AppearanceOwnershipUtils.getExpireTime(unit)

	return expiry == 0 or expiry > (now or Time.secondCache)
end

local function petState(player, id, now)
	local bag = player.petJewelryItemBag

	if not bag or not bag.items then
		return false, false
	end

	local owned, temporary, latestExpiry = false, false, 0

	for _, item in bag:items() do
		if item.id == id then
			local startTime, endTime = item:getValidStartTime(), item:getValidEndTime()

			if startTime <= now and (endTime == 0 or now < endTime) then
				if endTime == 0 then
					return true, false, 0
				end

				owned, temporary = true, true
				latestExpiry = math.max(latestExpiry, endTime)
			end
		end
	end

	return owned, temporary, latestExpiry
end

local function getParts(id)
	local hair, makeup, suit = HairSuitData[id], MakeupSuitData[id], SuitData[id]

	if hair then
		return hair.appearanceList
	end

	if makeup then
		return makeup.makeupList
	end

	if suit then
		return suit.appearanceList
	end
end

local function state(player, id, now, visiting)
	if not player or type(id) ~= "number" or id <= 0 then
		return false, false
	end

	if PetJewelryData[id] then
		return petState(player, id, now)
	end

	local unit = player.appearanceInfo and player.appearanceInfo[id]

	if unit then
		local owned = AppearanceOwnershipUtils.isUnitOwned(unit, now)
		local expiry = AppearanceOwnershipUtils.getExpireTime(unit)

		return owned, owned and expiry > 0, owned and expiry or 0
	end

	if visiting[id] then
		return false, false
	end

	local parts = getParts(id)

	if parts and #parts > 0 then
		visiting[id] = true

		local temporary, owned, earliestExpiry = false, true, 0

		for _, part in ipairs(parts) do
			local partOwned, partTemporary, partExpiry = state(player, part, now, visiting)

			owned, temporary = owned and partOwned, temporary or partTemporary

			if partExpiry and partExpiry > 0 and (earliestExpiry == 0 or partExpiry < earliestExpiry) then
				earliestExpiry = partExpiry
			end
		end

		visiting[id] = nil

		if owned then
			return true, temporary, earliestExpiry
		end
	end

	if player.itemCountBindMap and (MakeupSuitData[id] or player.itemCountBindMap[id]) then
		return ItemUtils.getItemCountByIdCanUse(player, id, true, false) > 0, false
	end

	return false, false
end

function AppearanceOwnershipUtils.isOwned(player, id, now)
	local owned = state(player, id, now or Time.secondCache, {})

	return owned
end

function AppearanceOwnershipUtils.isTemporary(player, id, now)
	local owned, temporary = state(player, id, now or Time.secondCache, {})

	return owned and temporary
end

function AppearanceOwnershipUtils.getTemporaryExpireTime(player, id, now)
	local _, temporary, expiry = state(player, id, now or Time.secondCache, {})

	return temporary and expiry or 0
end

function AppearanceOwnershipUtils.canCustomize(player, id, now)
	local owned, temporary = state(player, id, now or Time.secondCache, {})

	return owned and not temporary
end

return AppearanceOwnershipUtils
