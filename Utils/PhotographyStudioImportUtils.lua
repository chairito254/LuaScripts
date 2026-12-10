-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PhotographyStudioImportUtils.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Utils = require("Common.Utils.Utils")
local ItemConst = require("Common.Const.ItemConst")
local ItemData = require("Data.item_data")
local CommodityData = require("Data.shopmall_commodity_data")
local AppearanceData = require("Data.appearance_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local ItemConditionConvertData = require("Data.item_condition_convert_data")
local ItemTypeShowData = require("Data.item_type_show_data")
local AppearancePurchaseUtils = require("Utils.AppearancePurchaseUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientUtils = require("Utils.ClientUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local AppearanceFacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local PhotographyStudioSlotData = require("Data.photography_studio_slot_data")
local AppearanceCustomData = require("Data.appearance_custom_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local FacePresetUtils = require("Common.Utils.AppearanceFacePresetUtils")
local AppearanceDesignPresetUtils = require("Common.Utils.AppearanceDesignPresetUtils")
local AppearanceFacePresetPhotoService = require("Guis.Utils.AppearanceFacePresetPhotoService")
local BackgroundData = require("Data.appearance_background_data")
local FilterData = require("Data.photo_filter_data")
local LightingData = require("Data.photo_lighting_data")
local DIYData = require("Data.photo_diy_data")
local OrnamentData = require("Data.photo_ornament_data")
local json = require("json")
local PhotoStudioImportUtils = {}
local COLOR_CUSTOM_ITEM_ID = 640021
local BODY_FEMALE = 11
local BODY_MALE = 21
local SECTION_TITLE = {
	OUTFIT = "APPEARANCE_OUTFIT",
	STUDIO = "PHOTO_STUDIO"
}
local ASSET_TITLE = {
	[PhotographyAssetRedDotUtils.AssetType.Filter] = "PHOTO_FILTER",
	[PhotographyAssetRedDotUtils.AssetType.Lighting] = "PHOTO_LIGHTING",
	[PhotographyAssetRedDotUtils.AssetType.DIY] = "PHOTO_DIY"
}
local PLAN_TITLE = {
	HAIR = "PHOTOGRAPHY_STUDIO_PLAN_HAIR",
	PHOTO = "PHOTOGRAPHY_STUDIO_PLAN_PHOTO",
	CLOTHES = "PHOTOGRAPHY_STUDIO_PLAN_CLOTHES",
	MAKEUP = "PHOTOGRAPHY_STUDIO_PLAN_MAKEUP",
	FACE = "PHOTOGRAPHY_STUDIO_PLAN_FACE"
}

PhotoStudioImportUtils.ItemState = {
	NUMBER = 4,
	NOT_MONEY = 3,
	MONEY = 2,
	HAVE = 1,
	NOT_BUY = 0
}

local function uidKey(uid)
	if uid == nil then
		-- block empty
	end

	return (tostring(uid))
end

local function getSourceOwner(content)
	if type(content) ~= "table" or type(content.players) ~= "table" then
		return nil
	end

	local masterKey = uidKey(content.masterUid)

	if masterKey then
		for uid, data in pairs(content.players) do
			if uidKey(uid) == masterKey and type(data) == "table" then
				return data
			end
		end
	end

	local players = {}

	for uid, data in pairs(content.players) do
		if type(data) == "table" then
			players[#players + 1] = {
				uid = uidKey(uid),
				data = data
			}
		end
	end

	table.sort(players, function(left, right)
		return left.uid < right.uid
	end)

	return players[1] and players[1].data or nil
end

local function getAppearanceList(player)
	if type(player) ~= "table" then
		return EMPTY_TABLE
	end

	if type(player.appearance) == "table" and #player.appearance > 0 then
		return player.appearance
	end

	local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(player.curShow)

	if type(curShow) == "table" and type(curShow.customShow) == "table" then
		return PhotographyStudioUtils.serializeAppearanceFromCustomShow(curShow.customShow)
	end

	return EMPTY_TABLE
end

local function decodeAvatarConfig(owner)
	local avatarConfig = owner and owner.avatarConfig

	if not avatarConfig and owner and type(owner.model) == "table" then
		avatarConfig = owner.model.avatarConfig
	end

	if type(avatarConfig) ~= "string" or avatarConfig == "" then
		return nil
	end

	local decodeOk, raw = pcall(decompressFromStr, avatarConfig)

	if not decodeOk or type(raw) ~= "string" or raw == "" then
		return nil
	end

	local jsonOk, data = pcall(json.decode, raw)

	if jsonOk and type(data) == "table" then
		return data
	end

	return nil
end

local function findDirectCommodityId(itemId)
	local commodityId

	for id, commodity in pairs(CommodityData) do
		if tonumber(commodity.itemId) == itemId and ClientCashShopUtils.isCommodityOnShelf(commodity, id) then
			commodityId = id

			break
		end
	end

	return commodityId
end

local function getIcon(itemId, config)
	if config and config.icon then
		return LuaUIUtils.getConditionConvertedImage(config.icon)
	end

	local itemConfig = ItemData[itemId]

	if itemConfig and itemConfig.icon then
		return itemConfig.icon
	end

	return LuaUIUtils.getIconByItemId(itemId, nil, true)
end

local function appearanceMatchesPlayerBody(config)
	if not config or not Utils.isTable(config.body) then
		return true
	end

	local playerBody = ClientCashShopUtils.getPlayerGender()

	for _, body in ipairs(config.body) do
		if body == playerBody then
			return true
		end
	end

	return false
end

local function isSourceBodyDifferent(owner)
	if type(owner) ~= "table" then
		return false
	end

	local playerBody = ClientCashShopUtils.getPlayerGender()
	local playerTemplateId = tonumber(pg.me and pg.me.templateId)
	local _, playerTemplateBody = FacePresetUtils.getLegacyDefaultPreset(playerTemplateId)

	if playerTemplateBody then
		playerBody = playerTemplateBody
	end

	local avatarConfigTable = decodeAvatarConfig(owner)
	local sourceBody
	local sourceTemplateId = tonumber(owner.templateId)

	if (not sourceTemplateId or sourceTemplateId == 0) and type(owner.model) == "table" then
		sourceTemplateId = tonumber(owner.model.templateId)
	end

	if (not sourceTemplateId or sourceTemplateId == 0) and avatarConfigTable then
		sourceTemplateId = tonumber(avatarConfigTable.templateId)
	end

	if sourceTemplateId then
		local _, templateBody = FacePresetUtils.getLegacyDefaultPreset(sourceTemplateId)

		sourceBody = templateBody
	end

	local presetKey = tonumber(owner.avatarPresetKey)

	if (not presetKey or presetKey == 0) and type(owner.model) == "table" then
		presetKey = tonumber(owner.model.avatarPresetKey)
	end

	if (not presetKey or presetKey == 0) and avatarConfigTable then
		presetKey = tonumber(avatarConfigTable.basePresetKey or avatarConfigTable.presetKey)
	end

	if not sourceBody and presetKey and presetKey ~= 0 and pg.game.avatar and pg.game.avatar.getAvatarPresetData then
		local presetData = pg.game.avatar:getAvatarPresetData(presetKey)

		if presetData and presetData.body then
			sourceBody = presetData.body
		end
	end

	if sourceBody then
		return sourceBody ~= playerBody
	end

	for _, appearance in ipairs(getAppearanceList(owner)) do
		local config = AppearanceData[tonumber(appearance.c)]

		if config and Utils.isTable(config.body) and not appearanceMatchesPlayerBody(config) then
			return true
		end
	end

	local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner.curShow)
	local customShow = type(curShow) == "table" and curShow.customShow or nil

	if type(customShow) == "table" then
		for _, configId in pairs(customShow) do
			local config = AppearanceData[tonumber(configId)]

			if config and Utils.isTable(config.body) and not appearanceMatchesPlayerBody(config) then
				return true
			end
		end
	end

	return false
end

local HAIR_APPEARANCE_TYPE = 3

local function convertItemIdForPlayer(itemId)
	itemId = tonumber(itemId)

	if not itemId or itemId <= 0 then
		return itemId
	end

	local convertedId = ClientCashShopUtils.getGenderConvertedItemId(itemId, ClientCashShopUtils.getPlayerGender())

	if convertedId then
		return convertedId
	end

	return itemId
end

local function resolvePlayerSuit(sourceSuitId)
	sourceSuitId = tonumber(sourceSuitId)

	if not sourceSuitId then
		return nil, nil
	end

	local function accept(itemId)
		local playerSuitId = convertItemIdForPlayer(itemId)
		local playerSuit = AppearanceSuitData[playerSuitId]

		if not playerSuit then
			return nil, nil
		end

		if playerSuitId ~= tonumber(itemId) or appearanceMatchesPlayerBody(playerSuit) then
			return playerSuitId, playerSuit
		end

		return nil, nil
	end

	local playerSuitId, playerSuit = accept(sourceSuitId)

	if playerSuit then
		return playerSuitId, playerSuit
	end

	for itemId, convertData in pairs(ItemConditionConvertData) do
		local matched = itemId == sourceSuitId

		if not matched and convertData.targetItem then
			for _, entry in ipairs(convertData.targetItem) do
				if entry[2] == sourceSuitId then
					matched = true

					break
				end
			end
		end

		if matched then
			playerSuitId, playerSuit = accept(itemId)

			if playerSuit then
				return playerSuitId, playerSuit
			end
		end
	end

	return nil, nil
end

local function convertLooseAppearance(sourceId, slotId)
	sourceId = tonumber(sourceId)

	local config = AppearanceData[sourceId]

	if not config then
		return nil
	end

	if appearanceMatchesPlayerBody(config) then
		return {
			id = sourceId,
			slotId = config.partId or slotId,
			sourceItemId = sourceId
		}
	end

	if config.type == HAIR_APPEARANCE_TYPE then
		return nil
	end

	local convertedId = convertItemIdForPlayer(sourceId)
	local convertedConfig = AppearanceData[convertedId]

	if convertedId == sourceId or not convertedConfig then
		return nil
	end

	return {
		id = convertedId,
		slotId = convertedConfig.partId or slotId,
		sourceItemId = sourceId
	}
end

local function addConvertedPiece(pieces, seen, appearanceId, slotId, sourceItemId)
	appearanceId = tonumber(appearanceId)

	local config = AppearanceData[appearanceId]

	if not appearanceId or not config or seen[appearanceId] or not appearanceMatchesPlayerBody(config) then
		return
	end

	seen[appearanceId] = true
	pieces[#pieces + 1] = {
		id = appearanceId,
		slotId = config.partId or slotId,
		sourceItemId = sourceItemId or appearanceId
	}
end

local function findPlayerSuitPart(partList, partId)
	if not partId then
		return nil
	end

	local coveringId

	for _, appearanceId in ipairs(partList or EMPTY_TABLE) do
		local partConfig = AppearanceData[appearanceId]

		if partConfig and appearanceMatchesPlayerBody(partConfig) then
			if partConfig.partId == partId then
				return appearanceId
			end

			for _, point in ipairs(partConfig.points or EMPTY_TABLE) do
				if point == partId then
					coveringId = coveringId or appearanceId
				end
			end
		end
	end

	return coveringId
end

local function mapUsedSuitPart(playerSuit, sourceSuitId, sourceId, slotId, config)
	local otherSuit = AppearanceSuitData[sourceSuitId]
	local partId = config.partId or slotId

	if appearanceMatchesPlayerBody(config) then
		return sourceId
	end

	if config.type ~= HAIR_APPEARANCE_TYPE then
		local clothesId = findPlayerSuitPart(playerSuit.appearanceList, partId)

		if clothesId then
			return clothesId
		end
	end

	if config.type == HAIR_APPEARANCE_TYPE or otherSuit and (config.hairId == otherSuit.hair or sourceId == otherSuit.hair) then
		if appearanceMatchesPlayerBody(config) then
			return sourceId
		end

		return nil
	end

	if slotId and slotId >= AppearancePointEnum.Jewelry1 and slotId <= AppearancePointEnum.Jewelry10 and otherSuit and playerSuit.jewelryList then
		for index, jewelryId in ipairs(otherSuit.jewelryList or EMPTY_TABLE) do
			if jewelryId == sourceId then
				return playerSuit.jewelryList[index]
			end
		end

		for _, jewelryId in ipairs(playerSuit.jewelryList) do
			if jewelryId == sourceId then
				return jewelryId
			end
		end
	end

	return nil
end

local function getStudioUsedAppearances(player)
	local list = {}
	local seenSlot = {}

	local function add(slotId, configId)
		slotId = tonumber(slotId)
		configId = tonumber(configId)

		if not slotId or not configId or configId <= 0 or seenSlot[slotId] then
			return
		end

		seenSlot[slotId] = true
		list[#list + 1] = {
			s = slotId,
			c = configId
		}
	end

	for _, appearance in ipairs(getAppearanceList(player)) do
		add(appearance.s, appearance.c)
	end

	local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(player and player.curShow)
	local customShow = type(curShow) == "table" and curShow.customShow or nil

	if type(customShow) == "table" then
		for slotId, configId in pairs(customShow) do
			add(slotId, configId)
		end
	end

	return list
end

local function buildConvertedAppearanceGroups(owner)
	local groups = {}
	local suitGroups = {}
	local suitOrder = {}

	for _, appearance in ipairs(getStudioUsedAppearances(owner)) do
		local sourceId = tonumber(appearance.c)
		local slotId = tonumber(appearance.s)
		local config = AppearanceData[sourceId]
		local sourceSuitId = config and config.suit

		if sourceSuitId and AppearanceSuitData[sourceSuitId] then
			local playerSuitId, playerSuit = resolvePlayerSuit(sourceSuitId)
			local displayId = playerSuit and mapUsedSuitPart(playerSuit, sourceSuitId, sourceId, slotId, config)

			if playerSuitId and displayId then
				local group = suitGroups[playerSuitId]

				if not group then
					local sourceSuit = AppearanceSuitData[sourceSuitId]

					group = {
						suit = playerSuit,
						bodyDifferent = not appearanceMatchesPlayerBody(sourceSuit),
						sourceIds = {},
						pieces = {},
						seen = {},
						coveredSlots = {}
					}
					suitGroups[playerSuitId] = group
					suitOrder[#suitOrder + 1] = playerSuitId
				end

				group.sourceIds[#group.sourceIds + 1] = sourceId

				addConvertedPiece(group.pieces, group.seen, displayId, slotId, sourceId)

				group.sourceSuitId = group.sourceSuitId or sourceSuitId

				if config.type ~= HAIR_APPEARANCE_TYPE then
					local function coverSlot(partId)
						if partId and partId >= AppearancePointEnum.Coat and partId <= AppearancePointEnum.Cloak and not group.coveredSlots[partId] then
							group.coveredSlots[partId] = sourceId
						end
					end

					coverSlot(config.partId)

					for _, point in ipairs(config.points or EMPTY_TABLE) do
						coverSlot(point)
					end
				end
			end
		else
			local piece = convertLooseAppearance(sourceId, slotId)

			if piece then
				groups[#groups + 1] = {
					pieces = {
						piece
					},
					sourceIds = {
						sourceId
					}
				}
			end
		end
	end

	for _, playerSuitId in ipairs(suitOrder) do
		local group = suitGroups[playerSuitId]

		if group.bodyDifferent and group.coveredSlots then
			local sourceSuit = AppearanceSuitData[group.sourceSuitId]
			local sourceHasSocks = false

			for _, appearanceId in ipairs(sourceSuit and sourceSuit.appearanceList or EMPTY_TABLE) do
				local sourceConfig = AppearanceData[appearanceId]

				if sourceConfig and sourceConfig.partId == AppearancePointEnum.Socks then
					sourceHasSocks = true

					break
				end
			end

			local playerBody = ClientCashShopUtils.getPlayerGender()
			local sourceIsMale = false

			if sourceSuit and Utils.isTable(sourceSuit.body) then
				for _, body in ipairs(sourceSuit.body) do
					if body == BODY_MALE then
						sourceIsMale = true

						break
					end
				end
			end

			for _, appearanceId in ipairs(group.suit.appearanceList or EMPTY_TABLE) do
				local partConfig = AppearanceData[appearanceId]
				local partId = partConfig and partConfig.partId
				local sourceId = partId and group.coveredSlots[partId]

				if not sourceId and partId == AppearancePointEnum.Socks and not sourceHasSocks and sourceIsMale and playerBody == BODY_FEMALE then
					sourceId = group.sourceIds[1]
				end

				if sourceId then
					addConvertedPiece(group.pieces, group.seen, appearanceId, partId, sourceId)
				end
			end
		end

		groups[#groups + 1] = group
	end

	return groups
end

local function ownsAppearanceId(appearanceId)
	return appearanceId ~= nil and pg.me and pg.me.appearanceInfo and pg.me.appearanceInfo[appearanceId] ~= nil
end

local function placeConvertedPiece(appearanceMap, appearanceSourceMap, piece)
	local displayConfig = AppearanceData[piece.id]
	local slots = displayConfig and displayConfig.points

	if not Utils.isTable(slots) or #slots == 0 then
		slots = {
			displayConfig and displayConfig.partId or piece.slotId
		}
	end

	for _, slotId in ipairs(slots) do
		if slotId and appearanceMap[slotId] == nil then
			appearanceMap[slotId] = piece.id

			if appearanceSourceMap then
				appearanceSourceMap[slotId] = piece.sourceItemId
			end
		end
	end
end

local function getAppearanceItemState(appearanceId)
	local owned = ownsAppearanceId(appearanceId)
	local purchaseInfo = AppearancePurchaseUtils.GetPurchaseInfo(appearanceId)

	if owned then
		return PhotoStudioImportUtils.ItemState.HAVE, nil, 0, true
	end

	if not purchaseInfo or not purchaseInfo.isOnSale or type(purchaseInfo.cost) ~= "table" or not purchaseInfo.cost[1] then
		return PhotoStudioImportUtils.ItemState.NOT_BUY, nil, 0, false
	end

	local cost = purchaseInfo.cost[1]
	local costItemId = tonumber(cost[1])
	local costNum = tonumber(cost[2]) or 0
	local ownNum = costItemId and ClientUtils.getItemCountById(costItemId, true) or 0
	local state = costNum <= ownNum and PhotoStudioImportUtils.ItemState.MONEY or PhotoStudioImportUtils.ItemState.NOT_MONEY

	return state, costItemId, costNum, false
end

local function getPhotoAssetItem(assetType, assetId, config, extra)
	local state, costItemId, costNum, owned = getAppearanceItemState(assetId)

	if assetType == PhotographyAssetRedDotUtils.AssetType.Background and AvatarUtils.isBgUnlocked(assetId) then
		state, costItemId, costNum, owned = PhotoStudioImportUtils.ItemState.HAVE, nil, 0, true
	elseif state == PhotoStudioImportUtils.ItemState.NOT_BUY and PhotographyAssetRedDotUtils.isAssetUnlocked(assetType, assetId) then
		state = PhotoStudioImportUtils.ItemState.HAVE
		owned = true
	end

	local name

	if ItemData[assetId] then
		name = LuaUIUtils.getNameByItemId(assetId)
	elseif config.name then
		name = pg.getLocalizationText(config.name)
	else
		name = pg.getGameString(ASSET_TITLE[assetType] or SECTION_TITLE.STUDIO)
	end

	local item = {
		id = assetId,
		kind = assetType,
		icon = getIcon(assetId, config),
		name = name,
		state = state,
		costItemId = costItemId,
		costNum = costNum,
		owned = owned
	}

	if extra then
		for key, value in pairs(extra) do
			item[key] = value
		end
	end

	return item
end

local function appendPhotoAsset(items, assetType, assetId, config, extra)
	assetId = tonumber(assetId)

	if not assetId or assetId <= 0 or not config then
		return
	end

	items[#items + 1] = getPhotoAssetItem(assetType, assetId, config, extra)
end

function PhotoStudioImportUtils.getSourceOwner(content)
	return getSourceOwner(content)
end

function PhotoStudioImportUtils.isDefaultHair(owner)
	if not owner then
		return false
	end

	local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner.curShow)

	if type(curShow) ~= "table" then
		return false
	end

	local customShow, hairInfo = curShow.customShow or EMPTY_TABLE, curShow.hairInfo or EMPTY_TABLE
	local current, defaults = {}, {
		customShow = {},
		hairInfo = {}
	}
	local hasHair = false

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = customShow[partId] or 0

		current[partId] = {
			configId = configId,
			hairInfo = hairInfo[partId] or ""
		}
		defaults.customShow[partId] = configId

		if configId > 0 then
			local config = AppearanceData[configId]
			local suit = config and AvatarHairSuitData[config.hairId]

			if not suit then
				return false
			end

			local raw = pg.global.avatarMgr:GetDefaultHairCustomDataString(partId, suit.assetId)

			if string.isNilOrEmpty(raw) then
				return false
			end

			defaults.hairInfo[partId] = compressToStr(raw)
			hasHair = true
		end
	end

	return hasHair and AppearanceDesignPresetUtils.findHairPreset(current, nil, defaults) == 0
end

local function hairDataMatchesAppearance(hairData, configId)
	local config = configId and AppearanceData[configId]
	local hairSuit = config and AvatarHairSuitData[config.hairId]

	if not hairSuit or type(hairData) ~= "string" or hairData == "" then
		return false
	end

	local decodeOk, raw = pcall(decompressFromStr, hairData)

	if not decodeOk or type(raw) ~= "string" or raw == "" then
		return false
	end

	local jsonOk, data = pcall(json.decode, raw)

	return jsonOk and type(data) == "table" and tonumber(data.assetId) == hairSuit.assetId
end

function PhotoStudioImportUtils.normalizeSourceContent(content)
	local result = Utils.deepCopyTable(content)

	for _, player in pairs(result.players or EMPTY_TABLE) do
		if type(player) == "table" and type(player.appearance) == "table" then
			local appearanceMap = PhotographyStudioUtils.appearanceArrayToMap(player.appearance)
			local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(player.curShow)

			if type(curShow) ~= "table" then
				curShow = {}
			end

			local customShow = curShow.customShow or EMPTY_TABLE

			for partId in pairs(curShow.clothesDesigns or EMPTY_TABLE) do
				local slotId = tonumber(partId)
				local configId = appearanceMap[slotId]

				if not configId or tonumber(customShow[slotId]) ~= configId then
					curShow.clothesDesigns[partId] = nil
				end
			end

			for partId, hairData in pairs(curShow.hairInfo or EMPTY_TABLE) do
				local slotId = tonumber(partId)
				local configId = appearanceMap[slotId]

				if not hairDataMatchesAppearance(hairData, configId) then
					curShow.hairInfo[partId] = nil
				end
			end

			PhotographyStudioUtils.applyAppearanceMapToCurShow(curShow, appearanceMap)

			player.curShow = PhotographyStudioUtils.serializeJsonSafeTable(curShow)
		end
	end

	return result
end

function PhotoStudioImportUtils.isSourceBodyDifferent(owner)
	return isSourceBodyDifferent(owner)
end

local IMPORT_MEMBER_LAYOUT_FIELDS = {
	"playerPos",
	"playerRot",
	"scale",
	"playerPoseId",
	"playerPoseStop",
	"playerExpressionId",
	"visible",
	"gazeType",
	"gazePos"
}

local function getOrderedOtherPlayers(players, owner)
	local result = {}

	for uid, data in pairs(players) do
		if type(data) == "table" and data ~= owner then
			result[#result + 1] = {
				uid = uidKey(uid),
				data = data
			}
		end
	end

	table.sort(result, function(left, right)
		return left.uid < right.uid
	end)

	return result
end

function PhotoStudioImportUtils.buildImportedPlayers(content, targetContent, player, owner)
	local targetPlayers = {}

	if type(targetContent) == "table" and type(targetContent.players) == "table" then
		targetPlayers = Utils.deepCopyTable(targetContent.players)
	end

	local ownKey = uidKey(player.uid)

	for uid in pairs(targetPlayers) do
		if uidKey(uid) == ownKey then
			ownKey = uid

			break
		end
	end

	local sourceMembers = getOrderedOtherPlayers(content.players, getSourceOwner(content))
	local targetMembers = getOrderedOtherPlayers(targetPlayers, targetPlayers[ownKey])

	for index = 1, math.min(#sourceMembers, #targetMembers) do
		local sourceData, targetData = sourceMembers[index].data, targetMembers[index].data

		for _, field in ipairs(IMPORT_MEMBER_LAYOUT_FIELDS) do
			local value = sourceData[field]

			targetData[field] = type(value) == "table" and Utils.deepCopyTable(value) or value
		end
	end

	targetPlayers[ownKey] = owner

	return targetPlayers
end

function PhotoStudioImportUtils.buildImportedPets(content, player)
	local sourcePets = {}
	local owner = getSourceOwner(content)

	if not owner then
		return sourcePets
	end

	local function appendPets(playerData)
		for _, petData in ipairs(playerData.pets or EMPTY_TABLE) do
			sourcePets[#sourcePets + 1] = petData
		end
	end

	appendPets(owner)

	return PhotographyStudioUtils.buildImportedStudioPets(sourcePets, player)
end

function PhotoStudioImportUtils.buildSections(content)
	local owner = getSourceOwner(content)
	local ownerShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner and owner.curShow)

	if type(ownerShow) ~= "table" then
		ownerShow = EMPTY_TABLE
	end

	local clothesDesigns = ownerShow.clothesDesigns or EMPTY_TABLE
	local hairInfo = ownerShow.hairInfo or EMPTY_TABLE
	local defaultHair = PhotoStudioImportUtils.isDefaultHair(owner)
	local outfitItems = {}
	local seenAppearance = {}

	for _, group in ipairs(buildConvertedAppearanceGroups(owner)) do
		for _, piece in ipairs(group.pieces) do
			local appearanceId = piece.id
			local slotId = piece.slotId
			local design = clothesDesigns[slotId]
			local hair = hairInfo[slotId]
			local hasDye = type(design) == "table" and design.isChange == true or not defaultHair and type(hair) == "string" and hair ~= ""

			if seenAppearance[appearanceId] then
				seenAppearance[appearanceId].hasDye = seenAppearance[appearanceId].hasDye or hasDye
			elseif appearanceId and appearanceId > 0 then
				local state, costItemId, costNum, owned = getAppearanceItemState(appearanceId)
				local item = {
					kind = "appearance",
					id = appearanceId,
					slotId = slotId,
					icon = getIcon(appearanceId, AppearanceData[appearanceId]),
					state = state,
					costItemId = costItemId,
					costNum = costNum,
					owned = owned,
					hasDye = hasDye
				}

				outfitItems[#outfitItems + 1] = item
				seenAppearance[appearanceId] = item
			end
		end
	end

	table.sort(outfitItems, function(left, right)
		return (left.slotId or 0) < (right.slotId or 0)
	end)

	local studioItems = {}
	local common = type(content) == "table" and content.common or EMPTY_TABLE

	appendPhotoAsset(studioItems, PhotographyAssetRedDotUtils.AssetType.Background, common.backgroundId, BackgroundData[tonumber(common.backgroundId)])
	appendPhotoAsset(studioItems, PhotographyAssetRedDotUtils.AssetType.Filter, common.filterId, FilterData[tonumber(common.filterId)])

	local lightingId = common.lightingId or common.lightId

	appendPhotoAsset(studioItems, PhotographyAssetRedDotUtils.AssetType.Lighting, lightingId, LightingData[tonumber(lightingId)])

	local diyInfo = common.diyInfo

	if type(diyInfo) ~= "table" then
		diyInfo = EMPTY_TABLE
	end

	for _, diy in ipairs(diyInfo) do
		local diyId = type(diy) == "table" and diy.id or diy

		appendPhotoAsset(studioItems, PhotographyAssetRedDotUtils.AssetType.DIY, diyId, DIYData[tonumber(diyId)], {
			diy = true
		})
	end

	local ornaments = common.ornaments

	if type(ornaments) ~= "table" then
		ornaments = EMPTY_TABLE
	end

	for _, ornament in ipairs(ornaments) do
		local ornamentId = type(ornament) == "table" and (ornament.ornamentId or ornament.id) or ornament

		appendPhotoAsset(studioItems, PhotographyAssetRedDotUtils.AssetType.Ornament, ornamentId, OrnamentData[tonumber(ornamentId)])
	end

	return {
		{
			titleKey = SECTION_TITLE.OUTFIT,
			items = outfitItems
		},
		{
			titleKey = SECTION_TITLE.STUDIO,
			items = studioItems
		}
	}
end

local function getCommodityPrimaryCost(commodityId, buyCount)
	local cost = ClientCashShopUtils.getCommodityPrimaryCost(commodityId, 1)
	local costItemId = tonumber(cost[1])
	local unitCostNum = tonumber(cost[2])
	local costNum = unitCostNum * buyCount
	local ownNum = ClientUtils.getItemCountById(costItemId, true)
	local state = costNum <= ownNum and PhotoStudioImportUtils.ItemState.MONEY or PhotoStudioImportUtils.ItemState.NOT_MONEY

	return state, costItemId, costNum
end

local function buildCartAppearanceItem(appearanceId, sourceId)
	local state, costItemId, costNum, owned = getAppearanceItemState(sourceId or appearanceId)

	return {
		id = appearanceId,
		icon = getIcon(appearanceId, AppearanceData[appearanceId]),
		name = LuaUIUtils.getNameByItemId(appearanceId),
		state = state,
		costItemId = costItemId,
		costNum = costNum,
		owned = owned
	}
end

local function buildCartCommodityItem(commodityId, sourceIds, convertedGroups)
	local commodity = ClientCashShopUtils.getCommodityData(commodityId)
	local appearanceItems = ClientCashShopUtils.getAppearanceItemsByCommodityId(commodityId)

	if not commodity or not appearanceItems then
		return nil
	end

	local baseItemId = tonumber(commodity.itemId)
	local playerSuitId, resolvedSuit = resolvePlayerSuit(baseItemId)

	if not resolvedSuit then
		for _, sourceId in ipairs(sourceIds) do
			local purchaseInfo = AppearancePurchaseUtils.GetPurchaseInfo(sourceId)
			local sourceSuitId = purchaseInfo and purchaseInfo.suitId

			if sourceSuitId then
				playerSuitId, resolvedSuit = resolvePlayerSuit(sourceSuitId)

				if resolvedSuit then
					break
				end
			end
		end
	end

	local sourceIdSet = {}

	for _, appearanceId in ipairs(sourceIds) do
		appearanceId = tonumber(appearanceId)

		if appearanceId then
			sourceIdSet[appearanceId] = true
		end
	end

	local sourceIdByDisplayId = {}

	for _, appearanceId in ipairs(sourceIds) do
		appearanceId = tonumber(appearanceId)

		if appearanceId then
			local config = AppearanceData[appearanceId]

			if not config or appearanceMatchesPlayerBody(config) then
				sourceIdByDisplayId[appearanceId] = appearanceId

				if config and config.hairId and (not sourceIdByDisplayId[config.hairId] or not ownsAppearanceId(appearanceId)) then
					sourceIdByDisplayId[config.hairId] = appearanceId
				end
			end
		end
	end

	local displayItems = appearanceItems

	if resolvedSuit then
		local fullSuitItems = ClientCashShopUtils.getSuitAppearanceItems(playerSuitId)

		if fullSuitItems and #fullSuitItems > 0 then
			displayItems = fullSuitItems
		end
	end

	local subItems = {}
	local hasUnowned = false
	local seenPiece = {}

	local function appendPiece(displayId, sourceId)
		displayId = tonumber(displayId)

		if not displayId or seenPiece[displayId] then
			return
		end

		local displayConfig = AppearanceData[displayId]

		if displayConfig and not appearanceMatchesPlayerBody(displayConfig) then
			return
		end

		seenPiece[displayId] = true

		local ownershipId = sourceId or sourceIdByDisplayId[displayId]
		local item = buildCartAppearanceItem(displayId, ownershipId)

		subItems[#subItems + 1] = item

		if ownershipId then
			hasUnowned = hasUnowned or not item.owned
		end
	end

	for _, group in ipairs(convertedGroups or EMPTY_TABLE) do
		local matched = false

		for _, sourceId in ipairs(group.sourceIds or EMPTY_TABLE) do
			if sourceIdSet[sourceId] then
				matched = true

				break
			end
		end

		if matched then
			for _, piece in ipairs(group.pieces) do
				sourceIdByDisplayId[piece.id] = piece.id

				if not resolvedSuit then
					appendPiece(piece.id, piece.id)
				end
			end
		end
	end

	if resolvedSuit then
		for _, appearanceItem in ipairs(displayItems) do
			appendPiece(appearanceItem.id)
		end
	elseif #subItems == 0 then
		for _, appearanceItem in ipairs(appearanceItems) do
			local appearanceId = tonumber(appearanceItem.id)

			if sourceIdSet[appearanceId] then
				appendPiece(appearanceId)
			end
		end
	end

	local state, costItemId, costNum = getCommodityPrimaryCost(commodityId, 1)

	if not resolvedSuit then
		local itemConfig = AppearanceData[baseItemId]

		if itemConfig and not appearanceMatchesPlayerBody(itemConfig) then
			return nil
		end
	end

	local mainDisplayId = playerSuitId or baseItemId
	local mainItem = buildCartAppearanceItem(mainDisplayId)

	if resolvedSuit then
		local iconPartId = resolvedSuit.appearanceList and resolvedSuit.appearanceList[1]
		local iconConfig = AppearanceData[iconPartId]

		if iconConfig then
			mainItem.icon = getIcon(iconPartId, iconConfig)
		elseif resolvedSuit.previewIcon then
			mainItem.icon = resolvedSuit.previewIcon
		end

		local suitName = LuaUIUtils.getNameByItemId(playerSuitId or baseItemId)

		if suitName and suitName ~= "" then
			mainItem.name = suitName
		end
	end

	if hasUnowned then
		mainItem.state = state
		mainItem.costItemId = costItemId
		mainItem.costNum = costNum
		mainItem.owned = false
	else
		mainItem.state = PhotoStudioImportUtils.ItemState.HAVE
		mainItem.costItemId = nil
		mainItem.costNum = 0
		mainItem.owned = true
	end

	return {
		selected = true,
		commodityId = commodityId,
		sourceIds = sourceIds,
		hiddenState = resolvedSuit and 1 or #subItems > 1 and 1 or 0,
		main = mainItem,
		subItems = {},
		partItems = subItems,
		mainPurchase = hasUnowned and {
			count = 1,
			commodityId = commodityId
		} or nil,
		tagKey = resolvedSuit and "APPEARANCE_SUIT" or "GLAMOUR_EVENT_ACC_SINGLE"
	}
end

local function appendCartMaterial(items, commodityId, itemId, item, needCount, targets)
	if item and item.hasMaterial then
		item = nil
	end

	local material = {
		owned = false,
		costNum = 0,
		id = itemId,
		num = needCount,
		icon = getIcon(itemId, ItemData[itemId]),
		name = LuaUIUtils.getNameByItemId(itemId),
		state = PhotoStudioImportUtils.ItemState.HAVE,
		commodityId = commodityId
	}
	local itemConfig = ItemData[itemId]
	local itemShowType = itemConfig and ItemTypeShowData[itemConfig.displayType]

	if itemShowType then
		material.tagName = pg.getLocalizationText(itemShowType.type)
	end

	if item then
		item.hiddenState = 3
		item.subItems = {
			material
		}
		item.hasMaterial = true
		item.materialTargets = targets

		return
	end

	items[#items + 1] = {
		selected = true,
		hiddenState = 0,
		hasMaterial = true,
		commodityId = commodityId,
		main = material,
		subItems = {},
		partItems = EMPTY_TABLE,
		materialTargets = targets,
		tagName = material.tagName
	}
end

function PhotoStudioImportUtils.refreshCartMaterialPurchases(cartItems)
	local remaining = {}

	for _, row in ipairs(cartItems) do
		if row.hasMaterial then
			local material = row.subItems[1] or row.main
			local field = row.subItems[1] and "subPurchase" or "mainPurchase"
			local selected = row.mainSelected ~= false and (not row.subItems[1] or row.subSelected ~= false and row.main.state ~= PhotoStudioImportUtils.ItemState.NOT_BUY)
			local count = remaining[material.id]

			if count == nil then
				count = ClientUtils.getItemCountById(material.id, true)
			end

			local buyCount = selected and math.max(0, material.num - count) or 0

			if selected then
				remaining[material.id] = math.max(0, count - material.num)
			end

			row[field] = nil
			material.state, material.costItemId, material.costNum = PhotoStudioImportUtils.ItemState.HAVE, nil, 0

			if buyCount > 0 then
				if material.commodityId then
					material.state, material.costItemId, material.costNum = getCommodityPrimaryCost(material.commodityId, buyCount)
					row[field] = {
						commodityId = material.commodityId,
						count = buyCount
					}
				else
					material.state = PhotoStudioImportUtils.ItemState.NOT_BUY
				end
			end
		end
	end
end

local function getMaterialTargetKey(category, configId, sourceSlotId)
	return category .. ":" .. tostring(sourceSlotId or configId or 0)
end

local function getCartMaterials(content)
	local owner = PhotoStudioImportUtils.getSourceOwner(content)
	local ownerShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner and owner.curShow)
	local materials = {}

	for _, section in ipairs(PhotoStudioImportUtils.buildPlanSections(content)) do
		local consumes = EMPTY_TABLE
		local sourceIds = {}

		if section.category == "clothes" then
			sourceIds[1] = section.configId

			local designs = ownerShow.clothesDesigns
			local design = designs[section.sourceSlotId] or designs[tostring(section.sourceSlotId)]
			local appearance = pg.me.appearanceInfo[section.configId]

			consumes = Utils.calculateWsStainConsume(design, true, appearance and appearance.designList, section.configId)
		elseif section.category == "hair" then
			local hairCustomInfo = {}
			local customShow, hairInfo = ownerShow.customShow, ownerShow.hairInfo

			for point = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
				hairCustomInfo[point] = {
					configId = customShow[point] or customShow[tostring(point)] or 0,
					hairInfo = hairInfo[point] or hairInfo[tostring(point)] or ""
				}

				if hairCustomInfo[point].configId > 0 then
					sourceIds[#sourceIds + 1] = hairCustomInfo[point].configId
				end
			end

			consumes = Utils.calculateWsHairConsume(hairCustomInfo, pg.me.hairCustom[section.configId])
		elseif section.category == "face" then
			local avatarConfig = owner.avatarConfig or owner.model and owner.model.avatarConfig
			local faceConfig = FacePresetUtils.buildFaceConfig(avatarConfig)
			local selected = section.items[section.selectedIndex]

			if faceConfig and FacePresetUtils.needsBonePayment(pg.me, faceConfig, selected and selected.slotId) then
				consumes = Utils.calculateWsAvatarConfigConsume()
			end
		end

		for itemId, count in pairs(consumes) do
			if count > 0 then
				materials[#materials + 1] = {
					id = itemId,
					num = count,
					category = section.category,
					configId = section.configId,
					targetKey = getMaterialTargetKey(section.category, section.configId, section.sourceSlotId),
					sourceIds = sourceIds
				}
			end
		end
	end

	if isSourceBodyDifferent(owner) then
		return {}
	end

	return materials
end

function PhotoStudioImportUtils.buildPreviewContent(content, cartItems, ownedOnly, originalData)
	local sourceOwner = getSourceOwner(content)

	if not sourceOwner then
		return nil
	end

	local selectedItems, selectedTargets = {}, {}
	local unselectedItems = {}

	for _, row in ipairs(cartItems or EMPTY_TABLE) do
		local selected = row.mainSelected ~= false and row.main.state ~= PhotoStudioImportUtils.ItemState.NOT_BUY

		for _, itemId in ipairs(row.sourceIds or EMPTY_TABLE) do
			selectedItems[itemId] = selected

			if not selected then
				unselectedItems[itemId] = true
			end
		end

		if row.hasMaterial then
			local material = row.subItems[1] or row.main
			local materialSelected = selected and (not row.subItems[1] or row.subSelected ~= false) and material.state ~= PhotoStudioImportUtils.ItemState.NOT_BUY

			for key in pairs(row.materialTargets or EMPTY_TABLE) do
				if selectedTargets[key] ~= false then
					selectedTargets[key] = materialSelected
				end
			end
		end
	end

	local function canPreviewAsset(assetType, assetId)
		if not ownedOnly and selectedItems[assetId] ~= nil then
			return selectedItems[assetId]
		end

		if assetType == PhotographyAssetRedDotUtils.AssetType.Background then
			return AvatarUtils.isBgUnlocked(assetId)
		end

		return PhotographyAssetRedDotUtils.isAssetUnlocked(assetType, assetId)
	end

	local result = PhotographyStudioUtils.filterLockedStudioAssets(content, function(assetId)
		return canPreviewAsset(PhotographyAssetRedDotUtils.AssetType.Background, assetId)
	end, canPreviewAsset)
	local owner = getSourceOwner(result)

	for uid, player in pairs(result.players) do
		if player == owner then
			result.masterUid = uid

			break
		end
	end

	local originalMap = PhotographyStudioUtils.appearanceArrayToMap(getAppearanceList(originalData))
	local appearanceMap = {}
	local appearanceSourceMap = {}
	local preservedSlots = {}

	for _, appearance in ipairs(getStudioUsedAppearances(sourceOwner)) do
		local sourceId = tonumber(appearance.c)

		if unselectedItems[sourceId] or selectedItems[sourceId] == nil and not ownsAppearanceId(sourceId) then
			local config = AppearanceData[sourceId]
			local slots = config and config.points or EMPTY_TABLE

			if not Utils.isTable(slots) or #slots == 0 then
				slots = {
					config and config.partId or appearance.s
				}
			end

			for _, slotId in ipairs(slots) do
				if slotId and (slotId >= AppearancePointEnum.Coat and slotId <= AppearancePointEnum.Cloak or slotId >= AppearancePointEnum.Fringe and slotId <= AppearancePointEnum.Plait) and originalMap[slotId] ~= nil then
					preservedSlots[slotId] = true
				end
			end
		end
	end

	for _, group in ipairs(buildConvertedAppearanceGroups(sourceOwner)) do
		local selected = false
		local explicitlyOff = false

		for _, sourceId in ipairs(group.sourceIds) do
			if not ownedOnly and selectedItems[sourceId] == false then
				explicitlyOff = true
			end

			local available = ownsAppearanceId(sourceId)

			if not ownedOnly and selectedItems[sourceId] ~= nil then
				available = selectedItems[sourceId]
			end

			if available then
				selected = true

				break
			end
		end

		if not selected and not explicitlyOff then
			for _, piece in ipairs(group.pieces) do
				if ownsAppearanceId(piece.id) then
					selected = true

					break
				end
			end
		end

		if selected then
			for _, piece in ipairs(group.pieces) do
				if not ownedOnly or ownsAppearanceId(piece.id) then
					placeConvertedPiece(appearanceMap, appearanceSourceMap, piece)
				end
			end
		end
	end

	local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner.curShow) or {}

	PhotographyStudioUtils.applyAppearanceMapToCurShow(curShow, appearanceMap)

	owner.appearance = PhotographyStudioUtils.serializeAppearanceFromCustomShow(curShow.customShow)
	owner.curShow = curShow

	for partId in pairs(curShow.clothesDesigns or EMPTY_TABLE) do
		if not appearanceMap[partId] then
			curShow.clothesDesigns[partId] = nil
		end
	end

	for partId in pairs(curShow.hairInfo or EMPTY_TABLE) do
		if not appearanceMap[partId] then
			curShow.hairInfo[partId] = nil
		end
	end

	local bodyDifferent = isSourceBodyDifferent(sourceOwner)
	local materials = getCartMaterials(result)
	local costsByTarget, selectedCosts = {}, {}

	for _, material in ipairs(materials) do
		local costs = costsByTarget[material.targetKey]

		if not costs then
			costs = {}
			costsByTarget[material.targetKey] = costs
		end

		costs[material.id] = (costs[material.id] or 0) + material.num

		if selectedTargets[material.targetKey] ~= false then
			selectedCosts[material.id] = (selectedCosts[material.id] or 0) + material.num
		end
	end

	local function canPreviewTarget(category, configId, sourceSlotId)
		local key = getMaterialTargetKey(category, configId, sourceSlotId)
		local selected = selectedTargets[key]

		if selected == false then
			return false
		end

		if not ownedOnly and selected then
			return true
		end

		for itemId, count in pairs(costsByTarget[key] or EMPTY_TABLE) do
			if ClientUtils.getItemCountById(itemId, true) < (selectedCosts[itemId] or count) then
				return false
			end
		end

		return true
	end

	local hairSuitId = LuaUIUtils.tryGetHairSuitId(curShow.customShow or EMPTY_TABLE)
	local mergedMap = Utils.deepCopyTable(originalMap)
	local mergedShow = PhotographyStudioUtils.deserializeJsonSafeTable(originalData.curShow) or {}

	mergedShow.clothesDesigns = mergedShow.clothesDesigns or {}
	mergedShow.hairInfo = mergedShow.hairInfo or {}

	local jewelryInfos = PhotographyStudioUtils.deserializeJsonSafeTable(originalData.jewelryLastInfos) or {}
	local sourceJewelryInfos = PhotographyStudioUtils.deserializeJsonSafeTable(sourceOwner.jewelryLastInfos) or {}
	local occupiedSlots = {}

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local config = AppearanceData[appearanceMap[partId]]

		for _, slotId in ipairs(config and config.points or EMPTY_TABLE) do
			occupiedSlots[slotId] = true
		end
	end

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local config = AppearanceData[originalMap[partId]]

		for _, slotId in ipairs(config and config.points or EMPTY_TABLE) do
			if occupiedSlots[slotId] then
				mergedMap[partId] = nil
				mergedShow.clothesDesigns[partId] = nil

				break
			end
		end
	end

	local originalShow = PhotographyStudioUtils.deserializeJsonSafeTable(originalData.curShow) or {}

	for partId, itemId in pairs(appearanceMap) do
		mergedMap[partId] = itemId

		local sameItem = originalMap[partId] == itemId

		if partId >= AppearancePointEnum.Coat and partId <= AppearancePointEnum.Cloak then
			local config = AppearanceData[itemId]
			local stainSlotId = config and config.points and config.points[1] or partId

			if partId == stainSlotId then
				local design

				if not bodyDifferent and canPreviewTarget("clothes", itemId, partId) then
					design = curShow.clothesDesigns and curShow.clothesDesigns[partId]
				elseif sameItem then
					design = originalShow.clothesDesigns and originalShow.clothesDesigns[partId]
				end

				mergedShow.clothesDesigns[partId] = design or {
					isChange = false
				}
			else
				mergedShow.clothesDesigns[partId] = nil
			end
		elseif partId >= AppearancePointEnum.Fringe and partId <= AppearancePointEnum.Plait then
			if not bodyDifferent and canPreviewTarget("hair", hairSuitId) then
				mergedShow.hairInfo[partId] = curShow.hairInfo and curShow.hairInfo[partId] or ""
			elseif not sameItem then
				mergedShow.hairInfo[partId] = ""
			end
		end

		local sourceItemId = appearanceSourceMap[partId] or itemId

		if sourceJewelryInfos[sourceItemId] ~= nil then
			jewelryInfos[itemId] = sourceJewelryInfos[sourceItemId]
		end
	end

	local importedHair = false

	for slotId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		if appearanceMap[slotId] ~= nil then
			importedHair = true

			break
		end
	end

	local clearRanges = {
		{
			AppearancePointEnum.Coat,
			AppearancePointEnum.Cloak
		},
		{
			AppearancePointEnum.Jewelry1,
			AppearancePointEnum.Jewelry10
		},
		{
			AppearancePointEnum.FootPrint,
			AppearancePointEnum.Effect
		}
	}

	if not bodyDifferent or importedHair then
		clearRanges[#clearRanges + 1] = {
			AppearancePointEnum.Fringe,
			AppearancePointEnum.Plait
		}
	end

	for _, range in ipairs(clearRanges) do
		for slotId = range[1], range[2] do
			if appearanceMap[slotId] == nil and not preservedSlots[slotId] then
				mergedMap[slotId] = nil
				mergedMap[tostring(slotId)] = nil

				if mergedShow.clothesDesigns then
					mergedShow.clothesDesigns[slotId] = nil
					mergedShow.clothesDesigns[tostring(slotId)] = nil
				end

				if mergedShow.hairInfo then
					mergedShow.hairInfo[slotId] = nil
					mergedShow.hairInfo[tostring(slotId)] = nil
				end
			end
		end
	end

	local usedAppearanceIds = {}

	for _, itemId in pairs(mergedMap) do
		if itemId and itemId ~= 0 then
			usedAppearanceIds[itemId] = true
		end
	end

	local removedJewelryIds = {}

	for itemId in pairs(jewelryInfos) do
		if not usedAppearanceIds[itemId] and not usedAppearanceIds[tonumber(itemId)] then
			removedJewelryIds[#removedJewelryIds + 1] = itemId
		end
	end

	for _, itemId in ipairs(removedJewelryIds) do
		jewelryInfos[itemId] = nil
	end

	PhotographyStudioUtils.applyAppearanceMapToCurShow(mergedShow, mergedMap)

	owner.appearance = PhotographyStudioUtils.serializeAppearanceFromCustomShow(mergedShow.customShow)
	owner.curShow = PhotographyStudioUtils.serializeJsonSafeTable(mergedShow)
	owner.jewelryLastInfos = PhotographyStudioUtils.serializeJsonSafeTable(jewelryInfos)

	if bodyDifferent or not canPreviewTarget("face") then
		owner.templateId = originalData.templateId
		owner.avatarPresetKey = originalData.avatarPresetKey
		owner.avatarConfig = originalData.avatarConfig
	end

	owner.pets = PhotoStudioImportUtils.buildImportedPets(content, pg.me)

	for _, playerData in pairs(result.players) do
		if type(playerData) == "table" and playerData ~= owner then
			playerData.pets = nil
		end
	end

	return result
end

function PhotoStudioImportUtils.buildShoppingCart(content)
	local owner = getSourceOwner(content)
	local cartItems = {}
	local commoditySources = {}
	local convertedGroups = buildConvertedAppearanceGroups(owner)

	for _, appearance in ipairs(getStudioUsedAppearances(owner)) do
		local appearanceId = tonumber(appearance.c)
		local purchaseInfo = appearanceId and AppearancePurchaseUtils.GetPurchaseInfo(appearanceId)

		if appearanceId and purchaseInfo and purchaseInfo.commodityId and (purchaseInfo.isOnSale or ownsAppearanceId(appearanceId)) then
			local sourceIds = commoditySources[purchaseInfo.commodityId]

			if not sourceIds then
				sourceIds = {}
				commoditySources[purchaseInfo.commodityId] = sourceIds
			end

			sourceIds[#sourceIds + 1] = appearanceId
		end
	end

	local commodityIds = {}

	for commodityId in pairs(commoditySources) do
		commodityIds[#commodityIds + 1] = commodityId
	end

	table.sort(commodityIds)

	for _, commodityId in ipairs(commodityIds) do
		local sourceIds = commoditySources[commodityId]
		local item = buildCartCommodityItem(commodityId, sourceIds, convertedGroups)

		if item then
			cartItems[#cartItems + 1] = item
		end
	end

	local studioItems = PhotoStudioImportUtils.buildSections(content)[2].items

	for _, studioItem in ipairs(studioItems) do
		if studioItem.state == PhotoStudioImportUtils.ItemState.MONEY or studioItem.state == PhotoStudioImportUtils.ItemState.NOT_MONEY then
			local commodityIds = ClientCashShopUtils.getCommodityIdsByAppearanceItemId(studioItem.id)

			if commodityIds and commodityIds[1] then
				local commodityId = commodityIds[1]
				local item = buildCartCommodityItem(commodityId, {
					studioItem.id
				}, convertedGroups)

				if item then
					item.main = studioItem
					item.mainPurchase = item.mainPurchase or {
						count = 1,
						commodityId = commodityId
					}
					item.tagKey = "PHOTO_STUDIO"
					cartItems[#cartItems + 1] = item
				end
			end
		end
	end

	local rowBySourceId = {}

	for _, row in ipairs(cartItems) do
		for _, sourceId in ipairs(row.sourceIds or EMPTY_TABLE) do
			rowBySourceId[sourceId] = row
		end
	end

	local materials = getCartMaterials(content)

	table.sort(materials, function(a, b)
		if a.id == b.id then
			return a.targetKey < b.targetKey
		end

		if a.id == COLOR_CUSTOM_ITEM_ID then
			return true
		end

		if b.id == COLOR_CUSTOM_ITEM_ID then
			return false
		end

		return a.id < b.id
	end)

	local groups, groupsByRow = {}, {}

	for _, material in ipairs(materials) do
		local row

		if material.category ~= "face" then
			for _, sourceId in ipairs(material.sourceIds) do
				row = rowBySourceId[sourceId]

				if row then
					break
				end
			end

			if not row then
				local parts, owned = {}, true

				for _, sourceId in ipairs(material.sourceIds) do
					local part = buildCartAppearanceItem(sourceId)

					parts[#parts + 1] = part
					owned = owned and part.owned
				end

				local main = buildCartAppearanceItem(material.configId)

				main.owned, main.costItemId, main.costNum = owned, nil, 0
				main.state = owned and PhotoStudioImportUtils.ItemState.HAVE or PhotoStudioImportUtils.ItemState.NOT_BUY
				row = {
					main = main,
					sourceIds = material.sourceIds,
					subItems = {},
					partItems = #parts > 1 and parts or {},
					hiddenState = #parts > 1 and 1 or 0,
					selected = owned,
					mainSelected = owned,
					subSelected = owned,
					tagKey = material.category == "hair" and "APPEARANCE_HAIR" or "GLAMOUR_EVENT_ACC_SINGLE"
				}
				cartItems[#cartItems + 1] = row

				for _, sourceId in ipairs(material.sourceIds) do
					rowBySourceId[sourceId] = row
				end
			end
		end

		local key = row or material.category
		local byItem = groupsByRow[key]

		if not byItem then
			byItem = {}
			groupsByRow[key] = byItem
		end

		local group = byItem[material.id]

		if not group then
			group = {
				num = 0,
				row = row,
				id = material.id,
				targets = {}
			}
			byItem[material.id] = group
			groups[#groups + 1] = group
		end

		group.num = group.num + material.num
		group.targets[material.targetKey] = true
	end

	for _, group in ipairs(groups) do
		appendCartMaterial(cartItems, findDirectCommodityId(group.id), group.id, group.row, group.num, group.targets)
	end

	local result = {}

	for _, item in ipairs(cartItems) do
		if item.mainPurchase or item.subPurchase or item.hasMaterial then
			result[#result + 1] = item
		end
	end

	PhotoStudioImportUtils.refreshCartMaterialPurchases(result)

	return result
end

function PhotoStudioImportUtils.getCurrencyItemIds(content, cartItems)
	local currencySet = {}

	local function addPurchaseCurrencies(purchase)
		if not purchase then
			return
		end

		local costs = ClientCashShopUtils.getCommodityCostList(purchase.commodityId, purchase.count)

		if not costs then
			return
		end

		for _, cost in ipairs(costs) do
			if cost.totalPrice > 0 then
				currencySet[cost.itemId] = true
			end
		end
	end

	for _, item in ipairs(cartItems) do
		addPurchaseCurrencies(item.mainPurchase)
		addPurchaseCurrencies(item.subPurchase)
	end

	for _, section in ipairs(PhotoStudioImportUtils.buildPlanSections(content)) do
		for _, item in ipairs(section.items) do
			if item.costItemId and item.costNum > 0 then
				currencySet[item.costItemId] = true
			end
		end
	end

	if currencySet[ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND] then
		currencySet[ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND] = true
	end

	local currencyIds = {}

	for itemId in pairs(currencySet) do
		currencyIds[#currencyIds + 1] = itemId
	end

	table.sort(currencyIds)

	return currencyIds
end

function PhotoStudioImportUtils.buildDesignPlanSlots(configId, category)
	local custom

	if category == "clothes" then
		local appearance = pg.me.appearanceInfo[configId]

		custom = appearance and appearance.designList
	else
		custom = pg.me.hairCustom[configId]
	end

	custom = custom or EMPTY_TABLE

	local items = {}
	local lockedCosts = {}

	for slotId, config in ipairs(AppearanceCustomData) do
		local costItemId = config[category .. "CostType"]
		local costNum = config[category .. "CostNum"]

		if costItemId and costNum then
			local preset = custom and custom[slotId]
			local unlocked = preset ~= nil or costNum == 0

			if not unlocked then
				lockedCosts[costItemId] = (lockedCosts[costItemId] or 0) + costNum
			end

			local hasContent = false
			local photoId

			if preset then
				if category == "clothes" then
					hasContent = preset.isChange == true
					photoId = Utils.getAppearanceClothesPhotoId(pg.me.uid, configId, slotId)
				else
					hasContent = #preset.hairInfo > 0
					photoId = Utils.getAppearanceHairPhotoId(pg.me.uid, configId, slotId)
				end
			end

			items[#items + 1] = {
				id = slotId,
				slotId = slotId,
				icon = LuaUIUtils.getIconByItemId(configId),
				photoId = hasContent and photoId or nil,
				unlocked = unlocked,
				hasContent = hasContent,
				costItemId = not unlocked and costItemId or nil,
				costNum = not unlocked and lockedCosts[costItemId] or nil
			}

			if not unlocked then
				break
			end
		end
	end

	return items
end

function PhotoStudioImportUtils.buildFacePlanSlots(category)
	local custom = category == "face" and pg.me.avatarConfigCustom or pg.me.makeUpCustom

	custom = custom or EMPTY_TABLE

	local prefix = category == "face" and "face" or "makeUp"
	local items = {}
	local lockedCosts = {}

	for slotId, config in ipairs(AppearanceCustomData) do
		local costItemId, costNum = config[prefix .. "CostType"], config[prefix .. "CostNum"]

		if costItemId and costNum then
			local unlocked = custom[slotId] ~= nil or costNum == 0

			if not unlocked then
				lockedCosts[costItemId] = (lockedCosts[costItemId] or 0) + costNum
			end

			local display = AppearanceFacePresetService.getPresetDisplayData(pg.me, category, slotId)

			items[#items + 1] = {
				id = slotId,
				slotId = slotId,
				unlocked = unlocked,
				hasContent = unlocked and display.hasContent,
				state = not unlocked and 2 or display.hasContent and 1 or 0,
				name = display.hasContent and display.name or pg.getGameString(AppearanceFacePresetService.TEXT_KEY.PRESET_UNSET),
				icon = AppearanceFacePresetService.getPresetDefaultIcon(category, slotId, unlocked and display.hasContent),
				photoId = display.hasContent and AppearanceFacePresetPhotoService.getPhotoId(pg.me, category, slotId) or nil,
				costItemId = not unlocked and costItemId or nil,
				costNum = not unlocked and lockedCosts[costItemId] or nil
			}

			if not unlocked then
				break
			end
		end
	end

	return items
end

function PhotoStudioImportUtils.buildPlanSections(content, cartItems)
	local owner = getSourceOwner(content)
	local sections = {}

	if not owner then
		return sections
	end

	local appearanceMap = {}

	for _, appearance in ipairs(getAppearanceList(owner)) do
		local slotId = tonumber(appearance.s)
		local appearanceId = tonumber(appearance.c)

		if slotId and appearanceId then
			appearanceMap[slotId] = appearanceId
		end
	end

	local ownerShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner.curShow)

	if type(ownerShow) ~= "table" then
		ownerShow = EMPTY_TABLE
	end

	local bodyDifferent = isSourceBodyDifferent(owner)
	local clothesDesigns = ownerShow.clothesDesigns

	if not bodyDifferent and type(clothesDesigns) == "table" then
		local clothesParts = {}

		for partId in pairs(clothesDesigns) do
			clothesParts[#clothesParts + 1] = tonumber(partId)
		end

		table.sort(clothesParts)

		for _, partId in ipairs(clothesParts) do
			local design = clothesDesigns[partId]

			design = design or clothesDesigns[tostring(partId)]

			if type(design) == "table" and design.isChange then
				local clothesId = appearanceMap[partId]

				if clothesId then
					local targetItems = PhotoStudioImportUtils.buildDesignPlanSlots(clothesId, "clothes")

					if #targetItems > 0 then
						sections[#sections + 1] = {
							tIndex = 0,
							category = "clothes",
							sourceSlotId = partId,
							configId = clothesId,
							titleKey = PLAN_TITLE.CLOTHES,
							items = targetItems
						}
					end
				end
			end
		end
	end

	local hairInfo = ownerShow.hairInfo
	local hairSuitId
	local customShow = ownerShow.customShow

	if type(hairInfo) == "table" and type(customShow) == "table" then
		for _, hairData in pairs(hairInfo) do
			if hairData and hairData ~= "" then
				hairSuitId = LuaUIUtils.tryGetHairSuitId(customShow)

				break
			end
		end
	end

	if not bodyDifferent and hairSuitId and not PhotoStudioImportUtils.isDefaultHair(owner) then
		local targetItems = PhotoStudioImportUtils.buildDesignPlanSlots(hairSuitId, "hair")

		if #targetItems > 0 then
			sections[#sections + 1] = {
				tIndex = 0,
				category = "hair",
				configId = hairSuitId,
				titleKey = PLAN_TITLE.HAIR,
				items = targetItems
			}
		end
	end

	local avatarConfigTable = decodeAvatarConfig(owner)
	local hasFaceCustomData = avatarConfigTable and type(avatarConfigTable.faceCustomData) == "table" and next(avatarConfigTable.faceCustomData) ~= nil

	if not bodyDifferent and hasFaceCustomData then
		local targetItems = PhotoStudioImportUtils.buildFacePlanSlots("face")

		if #targetItems > 0 then
			sections[#sections + 1] = {
				tIndex = 1,
				category = "face",
				titleKey = PLAN_TITLE.FACE,
				items = targetItems
			}
		end
	end

	local hasMakeupCustomData = avatarConfigTable and type(avatarConfigTable.makeupCustomData) == "table" and next(avatarConfigTable.makeupCustomData) ~= nil

	if not bodyDifferent and hasMakeupCustomData then
		local targetItems = PhotoStudioImportUtils.buildFacePlanSlots("makeupCustom")

		if #targetItems > 0 then
			sections[#sections + 1] = {
				tIndex = 1,
				category = "makeup",
				titleKey = PLAN_TITLE.MAKEUP,
				items = targetItems
			}
		end
	end

	local common = content and content.common

	if type(common) == "table" then
		local studios = pg.me:getAllStudios()
		local studioBySlot = {}

		for uid, studio in pairs(studios) do
			if studio.masterUid == pg.me.uid and studio.slotId then
				local cachedContent = pg.me:getCachedPhotographyStudioContent(uid)
				local coverVersion

				if type(cachedContent) == "table" then
					coverVersion = tonumber(cachedContent.coverVersion) or 0
				end

				studioBySlot[tonumber(studio.slotId)] = {
					uid = uid,
					info = studio,
					coverVersion = coverVersion
				}
			end
		end

		local photoItems = {}
		local lockedCosts = {}
		local extraCount = PhotographyStudioUtils.getExtraSlotCount(pg.me)
		local unlockCount = (pg.me.photographyUnlockCount or 0) + extraCount

		for slotId = 1, #PhotographyStudioSlotData + extraCount do
			local slotCfg = PhotographyStudioSlotData[slotId - extraCount]
			local studio = studioBySlot[slotId]
			local unlocked = slotId <= unlockCount

			if not unlocked then
				lockedCosts[slotCfg.costType] = (lockedCosts[slotCfg.costType] or 0) + slotCfg.costNum
			end

			local item = {
				id = slotId,
				studioUid = studio and studio.uid,
				slotId = slotId,
				name = studio and studio.info.name,
				coverVersion = studio and studio.coverVersion,
				unlocked = unlocked,
				hasContent = studio ~= nil,
				state = not unlocked and 2 or studio and 1 or 0,
				costItemId = not unlocked and slotCfg and slotCfg.costType,
				costNum = not unlocked and lockedCosts[slotCfg.costType]
			}

			photoItems[#photoItems + 1] = item

			if not unlocked then
				break
			end
		end

		if #photoItems > 0 then
			sections[#sections + 1] = {
				tIndex = 2,
				category = "photo",
				titleKey = PLAN_TITLE.PHOTO,
				items = photoItems
			}
		end
	end

	local disabledTargets, disabledAppearances = {}, {}

	local function disableAppearance(itemId)
		disabledAppearances[itemId] = true

		local config = AppearanceData[itemId]

		if config and config.hairId then
			disabledAppearances[config.hairId] = true
		end
	end

	for _, cartItem in ipairs(cartItems or EMPTY_TABLE) do
		if cartItem.mainSelected == false or cartItem.main.state == PhotoStudioImportUtils.ItemState.NOT_BUY then
			for _, part in ipairs(cartItem.partItems) do
				disableAppearance(part.id)
			end

			for _, itemId in ipairs(cartItem.sourceIds or EMPTY_TABLE) do
				disableAppearance(itemId)
			end
		end

		local material = cartItem.hasMaterial and (cartItem.subItems[1] or cartItem.main)

		if material and (cartItem.mainSelected == false or material.state == PhotoStudioImportUtils.ItemState.NOT_BUY or cartItem.main.state == PhotoStudioImportUtils.ItemState.NOT_BUY or cartItem.subItems[1] and cartItem.subSelected == false) then
			for key in pairs(cartItem.materialTargets or EMPTY_TABLE) do
				disabledTargets[key] = true
			end
		end
	end

	for index = #sections, 1, -1 do
		local section = sections[index]
		local disabled = disabledAppearances[section.configId] or disabledTargets[getMaterialTargetKey(section.category, section.configId, section.sourceSlotId)]

		if disabled then
			table.remove(sections, index)
		end
	end

	for _, section in ipairs(sections) do
		local firstUnlocked, firstEmpty

		for index, item in ipairs(section.items) do
			if item.unlocked then
				firstUnlocked = firstUnlocked or index

				if not item.hasContent then
					firstEmpty = firstEmpty or index
				end
			end
		end

		section.selectedIndex = firstEmpty or firstUnlocked

		local reuseSlotId

		if section.category == "clothes" then
			local appearance = pg.me.appearanceInfo[section.configId]

			reuseSlotId = AppearanceDesignPresetUtils.findClothesPreset(clothesDesigns[section.sourceSlotId], appearance and appearance.designList, true)
		elseif section.category == "hair" then
			local hairCustomInfo = {}

			for point = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
				hairCustomInfo[point] = {
					configId = customShow[point] or 0,
					hairInfo = hairInfo[point] or ""
				}
			end

			reuseSlotId = AppearanceDesignPresetUtils.findHairPreset(hairCustomInfo, pg.me.hairCustom[section.configId])
		elseif section.category == "face" or section.category == "makeup" then
			local isFace = section.category == "face"
			local avatarConfig = owner.avatarConfig or owner.model and owner.model.avatarConfig
			local builder = isFace and FacePresetUtils.buildFaceConfig or FacePresetUtils.buildMakeupSnapshot
			local sourceConfig = builder(avatarConfig)
			local custom = isFace and pg.me.avatarConfigCustom or pg.me.makeUpCustom
			local configField = isFace and "avatarConfig" or "makeupSnapshot"
			local isSameConfig = isFace and FacePresetUtils.isSameBoneConfig or FacePresetUtils.isSameMakeupConfig

			if sourceConfig then
				for index, item in ipairs(section.items) do
					local preset = custom[item.slotId]

					if item.unlocked and item.hasContent and preset and isSameConfig(sourceConfig, preset[configField]) then
						section.selectedIndex = index
						section.reuseExisting = true

						break
					end
				end
			end
		end

		if reuseSlotId then
			for index, item in ipairs(section.items) do
				if item.slotId == reuseSlotId and item.unlocked and item.hasContent then
					section.selectedIndex = index
					section.reuseExisting = true

					break
				end
			end
		end

		section.expanded = true

		for index, item in ipairs(section.items) do
			item.selected = index == section.selectedIndex
		end
	end

	return sections
end

return PhotoStudioImportUtils
