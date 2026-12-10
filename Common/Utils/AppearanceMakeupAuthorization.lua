-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AppearanceMakeupAuthorization.lua

local AppearanceData = require("Data.appearance_data")
local MakeupPresetData = require("Data.appearance_makeup_preset_data")
local ReactionData = require("Data.appearance_reaction_data")
local Utils = require("Common.Utils.Utils")
local Ownership = require("Common.Utils.AppearanceOwnershipUtils")
local FacePresetUtils = require("Common.Utils.AppearanceFacePresetUtils")
local json = require("json")
local AppearanceMakeupAuthorization = {}
local suitsByPart = {}

for suitId, suit in pairs(MakeupPresetData) do
	for _, partId in ipairs(suit.makeupList or {}) do
		suitsByPart[partId] = suitsByPart[partId] or {}
		suitsByPart[partId][suitId] = true
	end
end

local suitPartsByReaction = {}

for _, mapping in pairs(ReactionData[4] or {}) do
	for reactionId, partIds in pairs(mapping) do
		if type(partIds) == "number" then
			partIds = {
				partIds
			}
		end

		for _, partId in ipairs(partIds) do
			if suitsByPart[partId] then
				suitPartsByReaction[reactionId] = suitPartsByReaction[reactionId] or {}
				suitPartsByReaction[reactionId][partId] = true
			end
		end
	end
end

local function listPartIds(partIds)
	if type(partIds) == "number" then
		return {
			partIds
		}
	end

	if Utils.isTable(partIds) then
		return partIds
	end
end

local function makeReactionValidator(player)
	local owned = {}

	local function isOwned(id)
		if owned[id] == nil then
			owned[id] = Ownership.isOwned(player, id) == true
		end

		return owned[id]
	end

	local bodyMapping = (ReactionData[4] or {})[player.body]

	return function(reactionId)
		local partIds = bodyMapping and listPartIds(bodyMapping[reactionId])

		if not partIds then
			return suitPartsByReaction[reactionId] == nil
		end

		local suitRestricted = false

		for _, partId in ipairs(partIds) do
			local data = AppearanceData[partId]

			if data and data.initialClaim == 1 and table.contains(data.body or {}, player.body) then
				return true
			end

			if isOwned(partId) then
				return true
			end

			local suits = suitsByPart[partId]

			if suits then
				suitRestricted = true

				for suitId in pairs(suits) do
					if isOwned(suitId) then
						return true
					end
				end
			end
		end

		return not suitRestricted
	end
end

function AppearanceMakeupAuthorization.validate(player, customData)
	if not Utils.isTable(customData) then
		return false
	end

	local isAllowed = makeReactionValidator(player)

	for _, entries in pairs(customData) do
		if not Utils.isTable(entries) then
			return false
		end

		for _, entry in ipairs(entries) do
			if not Utils.isTable(entry) then
				return false
			end

			if not isAllowed(entry.id) then
				return false, entry.id
			end
		end
	end

	return true
end

function AppearanceMakeupAuthorization.filterConfig(player, avatarConfig)
	if not FacePresetUtils.buildMakeupSnapshot(avatarConfig) then
		return nil
	end

	local config = FacePresetUtils.decodeConfig(avatarConfig)

	if not config then
		return nil
	end

	local isAllowed = makeReactionValidator(player)
	local changed = false
	local skippedReactionIds, lockedItemIds, seenItems = {}, {}, {}

	for _, entries in pairs(config.makeupCustomData) do
		if not Utils.isTable(entries) then
			return nil
		end

		for index = #entries, 1, -1 do
			local entry = entries[index]

			if not Utils.isTable(entry) or type(entry.id) ~= "number" then
				return nil
			end

			if not isAllowed(entry.id) then
				skippedReactionIds[#skippedReactionIds + 1] = entry.id

				local partIds = listPartIds(((ReactionData[4] or {})[player.body] or {})[entry.id])

				if not partIds then
					partIds = {}

					for partId in pairs(suitPartsByReaction[entry.id] or {}) do
						partIds[#partIds + 1] = partId
					end
				end

				for _, partId in ipairs(partIds) do
					if not seenItems[partId] then
						seenItems[partId] = true
						lockedItemIds[#lockedItemIds + 1] = partId
					end
				end

				table.remove(entries, index)

				changed = true
			end
		end
	end

	if (config.makeupSuitId or -1) > 0 and player.avatarSuitUnlockMap[config.makeupSuitId] ~= true and not Ownership.isOwned(player, config.makeupSuitId) then
		config.makeupSuitId = -1
		changed = true
	end

	table.sort(lockedItemIds)

	if not changed then
		return avatarConfig, lockedItemIds, skippedReactionIds
	end

	local ok, result = pcall(function()
		return compressToStr(json.encode(config))
	end)

	return ok and result or nil, lockedItemIds, skippedReactionIds
end

return AppearanceMakeupAuthorization
