-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AppearanceOwnershipUtils.lua

local Time = require("Core.Common.Time")
local Const = require("Common.Const.Const")
local AppearanceSuitData = require("Data.appearance_suit_data")
local HairSuitData = require("Data.avatar_hair_suit_data")
local MakeupSuitData = require("Data.appearance_makeup_preset_data")
local PetJewelryData = require("Data.appearance_jewelry_pet_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local Utils = require("Common.Utils.Utils")
local AvatarPresetData = require("Data.avatar_preset_data")
local AppearanceData = require("Data.appearance_data")
local AppearanceActionData = require("Data.appearance_action_data")
local AppearanceConvertData = require("Data.appearance_convert_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local AppearanceSuitFormData = require("Data.appearance_suit_form_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local SysConfigData = require("Data.sys_config_data")
local ItemData = require("Data.item_data")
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
	local hair, makeup, suit = HairSuitData[id], MakeupSuitData[id], AppearanceSuitData[id]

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
	local expiredUnit = unit and not AppearanceOwnershipUtils.isUnitOwned(unit, now)

	if expiredUnit then
		unit = nil
	end

	if unit then
		local expiry = AppearanceOwnershipUtils.getExpireTime(unit)

		return true, expiry > 0, expiry
	end

	if expiredUnit then
		return false, false
	end

	local data = AppearanceData[id]
	local legacyBody = player.body == Const.PLAYER_BODY_FEMALE and 10 or player.body == Const.PLAYER_BODY_MALE and 20

	if legacyBody and data and data.type == 4 and data.initialClaim == 1 and table.contains(data.body or {}, legacyBody) then
		return true, false, 0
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

function AppearanceOwnershipUtils.isRoleTransformSuitOwned(player, suitId, now)
	local suit = AppearanceSuitData[suitId]

	if not player or not suit then
		return false
	end

	now = now or Time.secondCache

	local hasParts = false

	for _, parts in ipairs({
		suit.appearanceList or {},
		suit.jewelryList or {},
		suit.kit or {}
	}) do
		for _, partId in ipairs(parts) do
			hasParts = true

			if not AppearanceOwnershipUtils.isOwned(player, partId, now) then
				return false
			end
		end
	end

	if suit.hair and suit.hair > 0 then
		hasParts = true

		if not AppearanceOwnershipUtils.isOwned(player, suit.hair, now) then
			return false
		end
	end

	return hasParts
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

AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT = {
	INVALID_REQUEST = 1,
	SUCCESS = 0,
	IN_APPEARANCE_ACTION = 5,
	IN_DIALOGUE = 6,
	BUSY = 7,
	COOLDOWN = 14,
	DISABLED = 13,
	NOT_IN_LINE = 12,
	INTERNAL_ERROR = 11,
	CONVERT_CONFIG_ERROR = 10,
	COST_NOT_ENOUGH = 9,
	COST_CONFIG_ERROR = 8,
	IN_INTERACT_ACTION = 4,
	IN_TEAM = 3,
	IN_COMBAT = 2
}

local ROLE_TRANSFORM_TARGETS = {
	[3] = {
		templateId = 4,
		body = Const.PLAYER_BODY_MALE
	},
	[4] = {
		templateId = 3,
		body = Const.PLAYER_BODY_FEMALE
	}
}
local ROLE_TRANSFORM_DEFAULTS = {
	[Const.PLAYER_BODY_FEMALE] = {
		presetKey = 310007,
		defaultHairSuitId = 1100600
	},
	[Const.PLAYER_BODY_MALE] = {
		presetKey = 410007,
		defaultHairSuitId = 1202500
	}
}

function AppearanceOwnershipUtils.roleTransformContains(values, target, includeHairBody)
	if values == nil then
		return true
	end

	if type(values) ~= "table" then
		return values == target
	end

	for _, value in ipairs(values) do
		if value == target or includeHairBody and value == target + 1 then
			return true
		end
	end

	return false
end

function AppearanceOwnershipUtils.getRoleTransformDefaultPresetKey(targetBody)
	local default = ROLE_TRANSFORM_DEFAULTS[targetBody]
	local preset = default and AvatarPresetData[default.presetKey]

	return preset and preset.body == targetBody and default.presetKey or nil
end

function AppearanceOwnershipUtils.getRoleTransformConvertedIds(configId, targetBody, includeHairBody)
	local config = AppearanceConvertData[configId]
	local targets = config and config.targets

	return targets and (targets[targetBody] or includeHairBody and targets[targetBody + 1]) or nil
end

function AppearanceOwnershipUtils.resolveRoleTransformIds(configId, targetBody, dataTable, point)
	if type(configId) ~= "number" or configId <= 0 then
		return {
			configId or 0
		}
	end

	local source = dataTable[configId]

	if not source then
		return nil
	end

	local includeHairBody = dataTable == HairSuitData
	local ids

	if AppearanceConvertData[configId] then
		ids = AppearanceOwnershipUtils.getRoleTransformConvertedIds(configId, targetBody, includeHairBody)
	elseif AppearanceOwnershipUtils.roleTransformContains(source.body, targetBody, includeHairBody) then
		ids = {
			configId
		}
	end

	local result = {}

	for _, id in ipairs(ids or {}) do
		local target = dataTable[id]

		if not target or not AppearanceOwnershipUtils.roleTransformContains(target.body, targetBody, includeHairBody) then
			return nil
		end

		if not point or dataTable ~= AppearanceData or AppearanceOwnershipUtils.roleTransformContains(target.points or target.optionalPoints, point) then
			result[#result + 1] = id
		end
	end

	return #result > 0 and result or nil
end

function AppearanceOwnershipUtils.selectRoleTransformId(ids, sourceId)
	if not ids then
		return nil
	end

	for _, id in ipairs(ids) do
		if id == sourceId then
			return id
		end
	end

	return ids[1]
end

function AppearanceOwnershipUtils.resolveRoleTransformId(configId, targetBody, dataTable, point)
	return AppearanceOwnershipUtils.selectRoleTransformId(AppearanceOwnershipUtils.resolveRoleTransformIds(configId, targetBody, dataTable, point), configId)
end

function AppearanceOwnershipUtils.getRoleTransformTarget(templateId)
	local target = ROLE_TRANSFORM_TARGETS[templateId]

	return target and {
		templateId = target.templateId,
		body = target.body,
		avatarPresetKey = AppearanceOwnershipUtils.getRoleTransformDefaultPresetKey(target.body)
	} or nil
end

function AppearanceOwnershipUtils.getRoleTransformAppearanceIds(configId, targetBody, point)
	if AppearanceSuitFormData[configId] then
		local sourceSuitId = math.floor(configId / 100)
		local sourceSuit = AppearanceSuitData[sourceSuitId]
		local targetSuitIds = AppearanceOwnershipUtils.resolveRoleTransformIds(sourceSuitId, targetBody, AppearanceSuitData)
		local result = {}

		for index, formId in ipairs(sourceSuit and sourceSuit.form or {}) do
			if formId == configId then
				for _, suitId in ipairs(targetSuitIds or {}) do
					local suit = AppearanceSuitData[suitId]
					local targetId = suit.form and suit.form[index]

					if targetId and AppearanceSuitFormData[targetId] then
						result[#result + 1] = targetId
					end
				end

				return #result > 0 and result or nil
			end
		end

		return nil
	end

	local dataTable = AppearanceSuitData[configId] and AppearanceSuitData or HairSuitData[configId] and HairSuitData or MakeupSuitData[configId] and MakeupSuitData or AppearanceActionData[configId] and AppearanceActionData or AppearanceData

	return AppearanceOwnershipUtils.resolveRoleTransformIds(configId, targetBody, dataTable, point)
end

function AppearanceOwnershipUtils.getRoleTransformAppearanceId(configId, targetBody, point)
	return AppearanceOwnershipUtils.selectRoleTransformId(AppearanceOwnershipUtils.getRoleTransformAppearanceIds(configId, targetBody, point), configId)
end

function AppearanceOwnershipUtils.isRoleTransformSharedAppearance(configId)
	local config = AppearanceConvertData[configId]

	if config then
		local female, male = config.targets[Const.PLAYER_BODY_FEMALE], config.targets[Const.PLAYER_BODY_MALE]

		return female ~= nil and male ~= nil and female[2] == nil and male[2] == nil and female[1] == configId and male[1] == configId
	end

	local data = AppearanceData[configId] or HairSuitData[configId] or MakeupSuitData[configId] or AppearanceActionData[configId]

	if AppearanceSuitFormData[configId] then
		data = AppearanceSuitData[math.floor(configId / 100)]
	end

	return data ~= nil and AppearanceOwnershipUtils.roleTransformContains(data.body, Const.PLAYER_BODY_FEMALE) and AppearanceOwnershipUtils.roleTransformContains(data.body, Const.PLAYER_BODY_MALE)
end

function AppearanceOwnershipUtils.appendRoleTransformIds(result, ids)
	for _, id in ipairs(ids or {}) do
		if not table.contains(result, id) then
			result[#result + 1] = id
		end
	end
end

function AppearanceOwnershipUtils.getRoleTransformSuitParts(configId)
	local suit = AppearanceSuitData[configId]

	if not suit then
		return getParts(configId)
	end

	local parts = {}

	AppearanceOwnershipUtils.appendRoleTransformIds(parts, suit.appearanceList)
	AppearanceOwnershipUtils.appendRoleTransformIds(parts, suit.jewelryList)
	AppearanceOwnershipUtils.appendRoleTransformIds(parts, suit.kit)

	if suit.hair and suit.hair > 0 then
		local hair = HairSuitData[suit.hair]

		if not hair or not hair.appearanceList then
			return nil
		end

		AppearanceOwnershipUtils.appendRoleTransformIds(parts, hair.appearanceList)
	end

	return parts
end

function AppearanceOwnershipUtils.getRoleTransformSources(configId, targetIds, currentBody)
	local result = {
		configId
	}
	local checkIds = {
		configId
	}

	AppearanceOwnershipUtils.appendRoleTransformIds(checkIds, targetIds)

	for _, id in ipairs(checkIds) do
		local ids

		if AppearanceSuitFormData[id] then
			ids = AppearanceOwnershipUtils.getRoleTransformAppearanceIds(id, currentBody)
		else
			ids = AppearanceOwnershipUtils.getRoleTransformConvertedIds(id, currentBody, true)
		end

		AppearanceOwnershipUtils.appendRoleTransformIds(result, ids)
	end

	return result
end

local makeupSuitsByPart = {}

for suitId, suit in pairs(MakeupSuitData) do
	for _, partId in ipairs(suit.makeupList or {}) do
		makeupSuitsByPart[partId] = makeupSuitsByPart[partId] or {}
		makeupSuitsByPart[partId][suitId] = true
	end
end

function AppearanceOwnershipUtils.addRoleTransformAssetGroup(appearanceInfo, result, converted, sourceIds, targetIds, remainingOnly)
	if #sourceIds == 0 or #targetIds == 0 then
		return false
	end

	for _, id in ipairs(sourceIds) do
		if not AppearanceOwnershipUtils.isUnitOwned(appearanceInfo[id]) then
			return false
		end

		if remainingOnly and converted[id] and not AppearanceOwnershipUtils.isRoleTransformSharedAppearance(id) then
			return false
		end
	end

	for _, id in ipairs(targetIds) do
		if AppearanceOwnershipUtils.getRoleTransformAppearanceId(id, result.targetBody) ~= id then
			return false
		end
	end

	result.groups[#result.groups + 1] = {
		sourceIds = sourceIds,
		targetIds = targetIds
	}

	for _, id in ipairs(sourceIds) do
		converted[id] = true

		local targets = result.assetIdMap[id] or {}

		result.assetIdMap[id] = targets

		if AppearanceOwnershipUtils.isRoleTransformSharedAppearance(id) then
			AppearanceOwnershipUtils.appendRoleTransformIds(targets, {
				id
			})
		else
			AppearanceOwnershipUtils.appendRoleTransformIds(targets, targetIds)
		end
	end

	return true
end

function AppearanceOwnershipUtils.getRoleTransformAssetMapping(appearanceInfo, currentBody)
	local targetBody = currentBody == Const.PLAYER_BODY_FEMALE and Const.PLAYER_BODY_MALE or currentBody == Const.PLAYER_BODY_MALE and Const.PLAYER_BODY_FEMALE or nil

	if not targetBody then
		return nil
	end

	appearanceInfo = appearanceInfo or {}

	local result = {
		targetBody = targetBody,
		assetIdMap = {},
		sharedIds = {},
		unavailableIds = {},
		groups = {},
		suitIdMap = {}
	}
	local converted = {}
	local candidateSuits = {
		{},
		{},
		{}
	}

	for configId, unit in pairs(appearanceInfo) do
		local data = AppearanceData[configId]

		if data and AppearanceOwnershipUtils.isUnitOwned(unit) then
			for _, suitId in ipairs(data.suit or {}) do
				candidateSuits[1][suitId] = true
			end

			if data.hairId then
				candidateSuits[2][data.hairId] = true
			end

			for suitId in pairs(makeupSuitsByPart[configId] or {}) do
				candidateSuits[3][suitId] = true
			end
		end
	end

	for index, dataTable in ipairs({
		AppearanceSuitData,
		HairSuitData,
		MakeupSuitData
	}) do
		local suitIds = {}

		for id in pairs(candidateSuits[index]) do
			local data = dataTable[id]

			if data and AppearanceOwnershipUtils.roleTransformContains(data.body, currentBody, dataTable == HairSuitData) then
				suitIds[#suitIds + 1] = id
			end
		end

		table.sort(suitIds)

		for _, suitId in ipairs(suitIds) do
			local targetSuitIds = AppearanceOwnershipUtils.resolveRoleTransformIds(suitId, targetBody, dataTable)

			if targetSuitIds then
				local sourceIds, targetIds, valid = {}, {}, true

				for _, id in ipairs(AppearanceOwnershipUtils.getRoleTransformSources(suitId, targetSuitIds, currentBody)) do
					local parts = AppearanceOwnershipUtils.getRoleTransformSuitParts(id)

					if not dataTable[id] or not parts or parts[1] == nil then
						valid = false

						break
					end

					AppearanceOwnershipUtils.appendRoleTransformIds(sourceIds, parts)
				end

				for _, id in ipairs(targetSuitIds) do
					local parts = AppearanceOwnershipUtils.getRoleTransformSuitParts(id)

					if not parts or parts[1] == nil then
						valid = false

						break
					end

					AppearanceOwnershipUtils.appendRoleTransformIds(targetIds, parts)
				end

				if valid and AppearanceOwnershipUtils.addRoleTransformAssetGroup(appearanceInfo, result, converted, sourceIds, targetIds, dataTable ~= AppearanceSuitData) then
					result.suitIdMap[suitId] = targetSuitIds
				end
			end
		end
	end

	for configId in pairs(appearanceInfo) do
		if type(configId) == "number" then
			if AppearanceOwnershipUtils.isRoleTransformSharedAppearance(configId) then
				result.sharedIds[#result.sharedIds + 1] = configId
				result.assetIdMap[configId] = {
					configId
				}
			elseif not converted[configId] then
				local targetIds = AppearanceOwnershipUtils.getRoleTransformAppearanceIds(configId, targetBody)

				if targetIds then
					local sourceIds

					if table.contains(targetIds, configId) and AppearanceOwnershipUtils.getRoleTransformAppearanceId(configId, currentBody) ~= configId then
						sourceIds, targetIds = {
							configId
						}, {
							configId
						}
					else
						sourceIds = AppearanceOwnershipUtils.getRoleTransformSources(configId, targetIds, currentBody)
					end

					AppearanceOwnershipUtils.addRoleTransformAssetGroup(appearanceInfo, result, converted, sourceIds, targetIds, true)
				end
			end
		end
	end

	for configId in pairs(appearanceInfo) do
		if type(configId) == "number" and not result.assetIdMap[configId] then
			result.unavailableIds[#result.unavailableIds + 1] = configId
		end
	end

	table.sort(result.sharedIds)
	table.sort(result.unavailableIds)

	return result
end

function AppearanceOwnershipUtils.mergeRoleTransformAssets(sourceProfile, targetProfile)
	local dict = AppearanceOwnershipUtils.getRoleTransformAssetMapping(sourceProfile.appearanceInfo, sourceProfile.body)
	local targetAssets = targetProfile.appearanceInfo or {}

	targetProfile.appearanceInfo = targetAssets

	for _, id in ipairs(dict.sharedIds) do
		targetAssets[id] = Utils.deepCopyTable(sourceProfile.appearanceInfo[id])
	end

	local newAssetIds = {}

	for _, group in ipairs(dict.groups) do
		local createdTime, expiry, useLegacy = math.huge, 0, false

		for _, id in ipairs(group.sourceIds) do
			local source = sourceProfile.appearanceInfo[id]

			createdTime = math.min(createdTime, source.createdTime or 0)

			local partExpiry = AppearanceOwnershipUtils.getExpireTime(source)

			if partExpiry > 0 and (expiry == 0 or partExpiry < expiry) then
				expiry, useLegacy = partExpiry, (source.expiredTime or 0) > 0
			end
		end

		local expiredTime, nonStackExpiredTime = useLegacy and expiry or 0, useLegacy and 0 or expiry

		for _, id in ipairs(group.targetIds) do
			local target = targetAssets[id]

			if not target then
				local existing = sourceProfile.appearanceInfo[id]

				target = existing and Utils.deepCopyTable(existing) or {
					createdTime = createdTime,
					expiredTime = expiredTime,
					nonStackExpiredTime = nonStackExpiredTime,
					designList = {}
				}
				targetAssets[id] = target
				newAssetIds[id] = not existing
			end

			if newAssetIds[id] then
				target.createdTime = math.min(target.createdTime or 0, createdTime)
			end

			local targetExpiry = AppearanceOwnershipUtils.getExpireTime(target)

			if targetExpiry > 0 and (expiry == 0 or targetExpiry < expiry) then
				target.expiredTime, target.nonStackExpiredTime = expiredTime, nonStackExpiredTime
			end

			target.designList = target.designList or {}

			if not AppearanceOwnershipUtils.isRoleTransformSharedAppearance(id) then
				for _, sourceId in ipairs(group.sourceIds) do
					local sourceData, targetData = AppearanceData[sourceId], AppearanceData[id]
					local samePoint = false

					for _, point in ipairs(sourceData and sourceData.points or {}) do
						if targetData and table.contains(targetData.points or {}, point) then
							samePoint = true

							break
						end
					end

					if samePoint then
						for index in pairs(sourceProfile.appearanceInfo[sourceId].designList or {}) do
							if type(index) == "number" and target.designList[index] == nil then
								target.designList[index] = {}
							end
						end
					end
				end
			end
		end
	end

	local targetActions = targetProfile.actionShowIds or {}

	targetProfile.actionShowIds = targetActions

	local sourceActions = sourceProfile.actionShowIds or {}

	for id, owned in pairs(sourceActions) do
		local ids = owned and AppearanceOwnershipUtils.resolveRoleTransformIds(id, targetProfile.body, AppearanceActionData)

		if ids and table.contains(ids, id) and AppearanceOwnershipUtils.resolveRoleTransformId(id, sourceProfile.body, AppearanceActionData) ~= id then
			targetActions[id] = true
		elseif ids then
			local complete = true

			for _, requiredId in ipairs(AppearanceOwnershipUtils.getRoleTransformSources(id, ids, sourceProfile.body)) do
				if not sourceActions[requiredId] then
					complete = false

					break
				end
			end

			if complete then
				for _, targetId in ipairs(ids) do
					targetActions[targetId] = true
				end
			end
		end
	end

	local actionId = targetProfile.actionShowId

	if actionId == nil then
		actionId = AppearanceOwnershipUtils.resolveRoleTransformId(sourceProfile.actionShowId or 0, targetProfile.body, AppearanceActionData) or 0
	end

	local action = AppearanceActionData[actionId]

	targetProfile.actionShowId = action and AppearanceOwnershipUtils.roleTransformContains(action.body, targetProfile.body) and (action.initialClaim == 1 or targetActions[actionId]) and actionId or 0

	return dict.unavailableIds
end

function AppearanceOwnershipUtils.getRoleTransformCost()
	local itemId = AppearanceVariableData.BODY_TRANSFORM_ITEM
	local count = 1

	return {
		[itemId] = count
	}, {
		itemId,
		count
	}
end

function AppearanceOwnershipUtils.buildRoleTransformDefaultShow(targetPresetKey)
	local result = {}
	local preset = AvatarPresetData[targetPresetKey] or {}
	local default = ROLE_TRANSFORM_DEFAULTS[preset.body] or {}
	local hairSuit = HairSuitData[default.defaultHairSuitId] or {}

	for _, configId in ipairs(hairSuit.appearanceList or {}) do
		local config = AppearanceData[configId]

		for _, point in ipairs(config and config.points or {}) do
			result[point] = configId
		end
	end

	return result
end

function AppearanceOwnershipUtils.fillRoleTransformDefaultShow(result, defaultShow)
	for point, configId in pairs(defaultShow) do
		if result.customShow[point] == nil then
			result.customShow[point] = configId
			result.clothesDesigns[point] = nil
			result.hairInfo[point] = nil
			result[point] = nil
		end
	end
end

function AppearanceOwnershipUtils.addRoleTransformMissing(missingSet, configId)
	if type(configId) == "number" and configId > 0 then
		missingSet[configId] = true
	end
end

function AppearanceOwnershipUtils.canShowRoleTransformClothes(source, sourceId, targetId, mapping)
	if sourceId == targetId then
		return true
	end

	local target = AppearanceData[targetId]
	local coat, trousers = AppearancePointEnum.Coat, AppearancePointEnum.Trousers

	if not target or target.type ~= 2 or not target.points or not AppearanceOwnershipUtils.roleTransformContains(target.points, coat) or not AppearanceOwnershipUtils.roleTransformContains(target.points, trousers) then
		return true
	end

	local coatId, trousersId = source.customShow[coat], source.customShow[trousers]

	if not coatId or not trousersId then
		return false
	end

	if coatId ~= trousersId then
		local coatData, trousersData = AppearanceData[coatId], AppearanceData[trousersId]
		local sameSuit = false

		for _, suitId in ipairs(coatData and coatData.suit or {}) do
			if table.contains(trousersData and trousersData.suit or {}, suitId) then
				sameSuit = true

				break
			end
		end

		if not sameSuit then
			return false
		end
	end

	for _, group in ipairs(mapping.groups) do
		if table.contains(group.targetIds, targetId) and table.contains(group.sourceIds, coatId) and table.contains(group.sourceIds, trousersId) then
			return true
		end
	end

	return false
end

function AppearanceOwnershipUtils.setRoleTransformClothes(show, configId)
	local part = AppearanceData[configId]

	if not part or part.type ~= 2 then
		return
	end

	for _, point in ipairs(part.points or {}) do
		local oldId = show[point]
		local old = AppearanceData[oldId]

		for _, oldPoint in ipairs(old and old.points or {}) do
			if show[oldPoint] == oldId then
				show[oldPoint] = 0
			end
		end
	end

	for _, point in ipairs(part.points or {}) do
		show[point] = configId
	end
end

function AppearanceOwnershipUtils.deduplicateRoleTransformJewelry(show)
	local slots = show and show.customShow

	if not slots then
		return
	end

	local worn = {}

	for point = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		local id = slots[point]

		if id and id > 0 then
			if worn[id] then
				slots[point] = 0
				show[point] = nil
			else
				worn[id] = true
			end
		end
	end
end

function AppearanceOwnershipUtils.convertRoleTransformShow(source, defaultShow, missingSet, mapping)
	local result = {
		customShow = {},
		clothesDesigns = {},
		hairInfo = {},
		isShowBag = source and source.isShowBag
	}

	for point, configId in pairs(source and source.customShow or {}) do
		local isMakeup = point >= (AppearancePointEnum.Makeup or AppearancePointEnum.Eyebrow) and point <= (AppearancePointEnum.Fingernail or AppearancePointEnum.Skin)
		local targetId = (isMakeup or configId == 0) and 0 or nil

		if targetId == nil then
			for _, id in ipairs(mapping.assetIdMap[configId] or {}) do
				local part = AppearanceData[id]

				if part and AppearanceOwnershipUtils.roleTransformContains(part.points or part.optionalPoints or {}, point) and AppearanceOwnershipUtils.canShowRoleTransformClothes(source, configId, id, mapping) then
					targetId = id

					break
				end
			end
		end

		if targetId == nil then
			targetId = defaultShow[point] or 0

			AppearanceOwnershipUtils.addRoleTransformMissing(missingSet, configId)
		end

		result.customShow[point] = targetId
	end

	local multiPointClothes = {}

	for _, configId in pairs(result.customShow) do
		local part = AppearanceData[configId]

		if part and part.type == 2 and part.points and #part.points > 1 then
			AppearanceOwnershipUtils.appendRoleTransformIds(multiPointClothes, {
				configId
			})
		end
	end

	table.sort(multiPointClothes)

	for _, configId in ipairs(multiPointClothes) do
		AppearanceOwnershipUtils.setRoleTransformClothes(result.customShow, configId)
	end

	local checkedClothes = {}

	for point = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local sourceId = source and source.customShow and source.customShow[point]
		local part = AppearanceData[sourceId]
		local ownedTargets = mapping.assetIdMap[sourceId]

		if part and part.type == 2 and ownedTargets and not checkedClothes[sourceId] then
			checkedClothes[sourceId] = true

			local targetIds = AppearanceOwnershipUtils.getRoleTransformAppearanceIds(sourceId, mapping.targetBody)

			for _, targetId in ipairs(targetIds or {}) do
				local target = AppearanceData[targetId]
				local points = target and target.type == 2 and target.points
				local canWear = points and #points > 0 and table.contains(ownedTargets, targetId) and AppearanceOwnershipUtils.canShowRoleTransformClothes(source, sourceId, targetId, mapping)

				for _, targetPoint in ipairs(canWear and points or {}) do
					local wornId = result.customShow[targetPoint]

					if wornId and wornId ~= 0 then
						canWear = false

						break
					end
				end

				if canWear then
					AppearanceOwnershipUtils.setRoleTransformClothes(result.customShow, targetId)

					missingSet[sourceId] = nil
				end
			end
		end
	end

	local sourceSuitId = tonumber(source and source.suitId) or 0

	if sourceSuitId > 0 then
		local targetSuitId = AppearanceOwnershipUtils.selectRoleTransformId(mapping.suitIdMap[sourceSuitId], sourceSuitId)

		if not targetSuitId then
			AppearanceOwnershipUtils.addRoleTransformMissing(missingSet, sourceSuitId)
		end

		result.suitId = targetSuitId or 0

		if targetSuitId ~= sourceSuitId then
			result.formId = 0
		end

		local sourceSuit, targetSuit = AppearanceSuitData[sourceSuitId], AppearanceSuitData[targetSuitId]
		local complete = sourceSuit ~= nil and targetSuit ~= nil

		for _, configId in ipairs(complete and sourceSuit.appearanceList or {}) do
			local part = AppearanceData[configId]

			if not part then
				complete = false

				break
			end

			for _, point in ipairs(part.points or {}) do
				if source.customShow[point] ~= configId then
					complete = false

					break
				end
			end

			if not complete then
				break
			end
		end

		if complete then
			for _, configId in ipairs(targetSuit.appearanceList or {}) do
				AppearanceOwnershipUtils.setRoleTransformClothes(result.customShow, configId)
			end
		end
	end

	AppearanceOwnershipUtils.fillRoleTransformDefaultShow(result, defaultShow)
	AppearanceOwnershipUtils.deduplicateRoleTransformJewelry(result)

	return result
end

function AppearanceOwnershipUtils.getRoleTransformPreview(sourceProfile)
	if type(sourceProfile) ~= "table" then
		return {
			result = AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.INVALID_REQUEST
		}
	end

	local target = AppearanceOwnershipUtils.getRoleTransformTarget(sourceProfile.templateId)

	if not target then
		return {
			result = AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.CONVERT_CONFIG_ERROR
		}
	end

	local targetPresetKey = target.avatarPresetKey

	if not targetPresetKey then
		return {
			result = AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.CONVERT_CONFIG_ERROR
		}
	end

	local missingSet = {}
	local mapping = AppearanceOwnershipUtils.getRoleTransformAssetMapping(sourceProfile.appearanceInfo, sourceProfile.body)

	if not mapping then
		return {
			result = AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.INVALID_REQUEST
		}
	end

	for _, id in ipairs(mapping.unavailableIds) do
		missingSet[id] = true
	end

	local defaultShow = AppearanceOwnershipUtils.buildRoleTransformDefaultShow(targetPresetKey)
	local targetProfile = {
		curAvatarSuit = 0,
		avatarConfig = "",
		templateId = target.templateId,
		body = target.body,
		avatarPresetKey = targetPresetKey,
		curShow = AppearanceOwnershipUtils.convertRoleTransformShow(sourceProfile.curShow, defaultShow, missingSet, mapping)
	}

	AppearanceOwnershipUtils.mergeRoleTransformNewSlots(sourceProfile, targetProfile, mapping)

	local missingIds = {}

	for configId in pairs(missingSet) do
		missingIds[#missingIds + 1] = configId
	end

	table.sort(missingIds)

	local _, cost = AppearanceOwnershipUtils.getRoleTransformCost()

	return {
		result = AppearanceOwnershipUtils.ROLE_TRANSFORM_RESULT.SUCCESS,
		targetProfile = targetProfile,
		cost = cost,
		missingIds = missingIds
	}
end

function AppearanceOwnershipUtils.mergeRoleTransformPoints(source, target)
	if type(source) ~= "table" or type(source.customShow) ~= "table" or type(target) ~= "table" then
		return
	end

	target.customShow = target.customShow or {}

	for point in pairs(source.customShow or {}) do
		if target.customShow[point] == nil then
			target.customShow[point] = 0
		end
	end
end

function AppearanceOwnershipUtils.mergeRoleTransformSlots(source, target)
	for index, custom in pairs(source or {}) do
		if type(index) == "number" then
			if target[index] == nil then
				target[index] = {}
			end

			AppearanceOwnershipUtils.mergeRoleTransformPoints(custom, target[index])
		end
	end
end

function AppearanceOwnershipUtils.mergeRoleTransformNewSlots(sourceProfile, targetProfile, mapping)
	AppearanceOwnershipUtils.mergeRoleTransformPoints(sourceProfile.curShow, targetProfile.curShow)

	for _, field in ipairs({
		"appearanceCustom",
		"makeUpCustom",
		"avatarConfigCustom"
	}) do
		targetProfile[field] = targetProfile[field] or {
			index = 0
		}

		AppearanceOwnershipUtils.mergeRoleTransformSlots(sourceProfile[field], targetProfile[field])
	end

	targetProfile.hairCustom = targetProfile.hairCustom or {}

	for hairSuitId, customs in pairs(sourceProfile.hairCustom or {}) do
		if type(hairSuitId) == "number" then
			mapping = mapping or AppearanceOwnershipUtils.getRoleTransformAssetMapping(sourceProfile.appearanceInfo, sourceProfile.body)

			local targetHairSuitIds, mapped = {}, false
			local hair = HairSuitData[hairSuitId]

			for _, partId in ipairs(hair and hair.appearanceList or {}) do
				for _, targetId in ipairs(mapping.assetIdMap[partId] or {}) do
					mapped = true

					local targetPart = AppearanceData[targetId]

					if targetPart and targetPart.hairId then
						AppearanceOwnershipUtils.appendRoleTransformIds(targetHairSuitIds, {
							targetPart.hairId
						})
					end
				end
			end

			if not mapped then
				targetHairSuitIds = AppearanceOwnershipUtils.resolveRoleTransformIds(hairSuitId, targetProfile.body, HairSuitData) or {}
			end

			for _, targetHairSuitId in ipairs(targetHairSuitIds) do
				local targetCustoms = targetProfile.hairCustom[targetHairSuitId]

				if not targetCustoms then
					targetCustoms = {
						index = 0
					}
					targetProfile.hairCustom[targetHairSuitId] = targetCustoms
				end

				AppearanceOwnershipUtils.mergeRoleTransformSlots(customs, targetCustoms)
			end
		end
	end
end

return AppearanceOwnershipUtils
