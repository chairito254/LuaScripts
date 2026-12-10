-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PhotographyStudioUtils.lua

local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local FacePresetUtils = require("Common.Utils.AppearanceFacePresetUtils")
local AvatarPresetData = require("Data.avatar_preset_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AppearanceVariableData = require("Data.appearance_variable_data")
local PhotoOrnamentData = require("Data.photo_ornament_data")
local FilterData = require("Data.photo_filter_data")
local DIYData = require("Data.photo_diy_data")
local AddressDataConst = require("Const.AddressDataConst")
local UIConst = require("Const.UIConst")
local ClientConst = require("Const.ClientConst")
local Time = require("Core.Common.Time")
local ClientUtils = require("Utils.ClientUtils")
local Utils = require("Common.Utils.Utils")
local lume = require("Core.Common.lume")
local CommonSwitch = require("Common.CommonSwitch")
local FuncIdConfigData = require("Data.func_index_config_data")
local FunctionEnum = require("Data.function_unlock_enum")
local PhotoLightDiyModel = require("Guis.Panels.PhotoLightDiy.PhotoLightDiyModel")
local PetJewelryOssCache = require("Utils.PetJewelryOssCache")
local PetTransmogUtils = require("GameApp.PetTransmog.PetTransmogUtils")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local PlayableConst = require("Common.Const.PlayableConst")
local AppearanceAction = require("Data.appearance_action_data")
local Const = require("Common.Const.Const")
local StyleCollectionData = require("Data.style_collection_data")
local json = require("json")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local PhotographyStudioUtils = {}
local LightingData = require("Data.photo_lighting_data")
local AppearanceBackgroundData = require("Data.appearance_background_data")
local readonlyDIYPrefabObjects = setmetatable({}, {
	__mode = "k"
})
local readonlyDIYPrefabResources = setmetatable({}, {
	__mode = "k"
})

function PhotographyStudioUtils.getExtraSlotCount(player)
	local currentLevel, currentRow = 0

	for id, row in pairs(StyleCollectionData) do
		if player.fashionScore >= row.needNum and currentLevel < id then
			currentLevel, currentRow = id, row
		end
	end

	if currentRow and currentRow.type then
		for index, privilegeType in ipairs(currentRow.type) do
			if privilegeType == Const.FashionCollectionPrivilegeType.PHOTO_STUDIO then
				return currentRow.addNum[index]
			end
		end
	end

	return 0
end

function PhotographyStudioUtils.isDIYPrefabResource(res)
	return type(res) == "string" and string.match(res, "%.prefab$") ~= nil
end

PhotographyStudioUtils.CONTENT_VERSION = 1
PhotographyStudioUtils.DEFAULT_FOCUS_DISTANCE = 5000
PhotographyStudioUtils.DEFAULT_LIGHT_INTENSITY = 1.5
PhotographyStudioUtils.ENTITY_HEIGHT_MIN = 0
PhotographyStudioUtils.ENTITY_HEIGHT_MAX = AppearanceVariableData.MODEL_HEIGHT_RANGE or 3
PhotographyStudioUtils.ENTITY_HEIGHT_STEP = 0.1
PhotographyStudioUtils.ENTITY_SCALE_STEP = 0.1

function PhotographyStudioUtils.getStudioEntityScaleRange(entity)
	local range

	if entity and entity.studioOrnamentId then
		local configData = PhotoOrnamentData[entity.studioOrnamentId]

		range = configData and configData.scale
	elseif entity and entity.isPet and entity:isPet() then
		range = AppearanceVariableData.PET_MODEL_SCALE_RANGE
	else
		range = AppearanceVariableData.CHARACTER_MODEL_SCALE_RANGE
	end

	if not Utils.isTable(range) then
		return 1, 3
	end

	return range[1], range[2]
end

function PhotographyStudioUtils.getStudioEntityScale(entity)
	if not entity or not entity.eModel then
		return 1
	end

	local scale = entity.eModel:GetPositionAgentLocalScaleEx()

	return scale
end

function PhotographyStudioUtils.setStudioEntityScale(entity, scale)
	if not entity or not entity.eModel then
		return
	end

	local minScale, maxScale = PhotographyStudioUtils.getStudioEntityScaleRange(entity)

	scale = math.clamp(tonumber(scale) or 1, minScale, maxScale)

	entity:setPositionAgentScale(scale, scale, scale)
end

PhotographyStudioUtils.STUDIO_PET_KEY_PREFIX = "studioPet_"
PhotographyStudioUtils.SEVEN_DAY_CONFIRM_TYPE = {
	Invite = "Invite",
	ImportOverwrite = "ImportOverwrite",
	Unsaved = "Unsaved",
	Leave = "Leave",
	RemoveMember = "RemoveMember"
}

local SEVEN_DAY_SECONDS = 604800
local SEVEN_DAY_CONFIRM_PREF_KEY_PREFIX = "PhotographyStudioSevenDayConfirm_"
local ONE_DAY_SECONDS = 86400
local ONE_DAY_CONFIRM_PREF_KEY_PREFIX = "PhotographyStudioOneDayConfirm_"
local STUDIO_COVER_KEY_PREFIX = "photographyStudioCover_"
local STUDIO_UID_PREFIX = "photographystudio_"
local INITIAL_STUDIO_CAMERA_POSITION = {
	y = 0.8450012,
	x = 0,
	z = 2.92
}
local INITIAL_STUDIO_CAMERA_ROTATION = {
	y = -180,
	x = 0.89,
	z = 0
}
local INITIAL_STUDIO_CAMERA_FOV = 5
local studioCoverCache = {}
local studioCoverLoading = {}
local studioCoverRequestSerial = {}

local function compareDefaultStudioInfo(a, b)
	if a.isMine ~= b.isMine then
		return a.isMine
	end

	if a.isMine and a.slotId ~= b.slotId then
		return (a.slotId or math.huge) < (b.slotId or math.huge)
	end

	return tostring(a.studioUid) < tostring(b.studioUid)
end

function PhotographyStudioUtils.checkFunctionEnabled(needNotify)
	local functionName = FunctionEnum.PHOTOGRAPHYSTUDIO

	if pg.me:isFunctionAndSwitchEnable(functionName) then
		return true
	end

	if not needNotify then
		return false
	end

	if CommonSwitch[functionName] == false then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTIONAL_MAINTENANCE"))

		return false
	end

	local config = FuncIdConfigData[functionName]

	if config and config.unlockDesc then
		pg.global.ui.tips:showTextTip(pg.getLocalizationText(config.unlockDesc))
	else
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_NOT_OPEN"))
	end

	return false
end

function PhotographyStudioUtils.getPhotographyStudioShareCode(studioUid)
	if type(studioUid) ~= "string" then
		return nil
	end

	if string.sub(studioUid, 1, #STUDIO_UID_PREFIX) == STUDIO_UID_PREFIX then
		return string.sub(studioUid, #STUDIO_UID_PREFIX + 1)
	end

	return studioUid
end

function PhotographyStudioUtils.getPhotographyStudioUidByShareCode(code)
	if type(code) ~= "string" or code == "" then
		return nil
	end

	if string.match(code, "^photographystudio_%w+$") then
		return code
	end

	if string.match(code, "^%w+$") then
		return STUDIO_UID_PREFIX .. code
	end

	return nil
end

function PhotographyStudioUtils.genPhotographyStudioCoverImageId(studioUid)
	if studioUid == nil or studioUid == "" then
		return nil
	end

	return STUDIO_COVER_KEY_PREFIX .. tostring(studioUid)
end

function PhotographyStudioUtils.getDefaultPhotographyStudioUid()
	if not pg.me then
		return nil
	end

	local studioInfos = {}
	local studios = pg.me:getAllStudios() or EMPTY_TABLE

	for studioUid, info in pairs(studios) do
		if info then
			studioInfos[#studioInfos + 1] = {
				studioUid = tostring(studioUid),
				isMine = tostring(info.masterUid) == tostring(pg.me.uid),
				slotId = info.slotId
			}
		end
	end

	table.sort(studioInfos, compareDefaultStudioInfo)

	return studioInfos[1] and studioInfos[1].studioUid or nil
end

local function destroyStudioCoverSprite(sprite)
	if sprite then
		pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
	end
end

function PhotographyStudioUtils.loadPhotographyStudioCover(studioUid, coverVersion, callback)
	local coverImageId = PhotographyStudioUtils.genPhotographyStudioCoverImageId(studioUid)
	local version = tonumber(coverVersion)

	if not coverImageId or not version or version <= 0 then
		if callback then
			callback(nil, false)
		end

		return
	end

	local cached = studioCoverCache[studioUid]

	if cached and cached.version == version then
		if callback then
			callback(cached.sprite, true)
		end

		return
	end

	local loading = studioCoverLoading[studioUid]

	if loading and loading.version == version then
		if callback then
			loading.callbacks[#loading.callbacks + 1] = callback
		end

		return
	end

	local callbacks = {}

	if callback then
		callbacks[1] = callback
	end

	local serial = (studioCoverRequestSerial[studioUid] or 0) + 1

	studioCoverRequestSerial[studioUid] = serial
	studioCoverLoading[studioUid] = {
		version = version,
		serial = serial,
		callbacks = callbacks
	}

	ClientUtils.pullPicture(coverImageId, function(_, sprite)
		local currentLoading = studioCoverLoading[studioUid]

		if not currentLoading or currentLoading.serial ~= serial then
			destroyStudioCoverSprite(sprite)

			return
		end

		studioCoverLoading[studioUid] = nil

		if sprite then
			local oldCached = studioCoverCache[studioUid]

			if oldCached and oldCached.sprite ~= sprite then
				destroyStudioCoverSprite(oldCached.sprite)
			end

			studioCoverCache[studioUid] = {
				version = version,
				sprite = sprite
			}
		end

		for _, cb in ipairs(currentLoading.callbacks) do
			cb(sprite, sprite ~= nil)
		end
	end)
end

function PhotographyStudioUtils.invalidatePhotographyStudioCover(studioUid)
	if studioUid == nil then
		return
	end

	studioCoverRequestSerial[studioUid] = (studioCoverRequestSerial[studioUid] or 0) + 1
	studioCoverLoading[studioUid] = nil

	local cached = studioCoverCache[studioUid]

	if cached then
		destroyStudioCoverSprite(cached.sprite)

		studioCoverCache[studioUid] = nil
	end
end

function PhotographyStudioUtils.clearPhotographyStudioCoverCache()
	for _, cached in pairs(studioCoverCache) do
		destroyStudioCoverSprite(cached.sprite)
	end

	table.clear(studioCoverCache)
	table.clear(studioCoverLoading)
	table.clear(studioCoverRequestSerial)
end

function PhotographyStudioUtils.showSevenDayConfirm(confirmType, title, desc, okCb)
	local prefsKey = SEVEN_DAY_CONFIRM_PREF_KEY_PREFIX .. confirmType
	local lastConfirmTime = pg.global.prefsCacheUtils:getInt(prefsKey, 0, ClientConst.CACHE_TYPE_FLAG.USER)

	if lastConfirmTime + SEVEN_DAY_SECONDS > Time.secondCache then
		okCb()

		return
	end

	local hideForSevenDays = false

	pg.global.showConfirmMsgRaw(title, desc, function()
		if hideForSevenDays then
			pg.global.prefsCacheUtils:setInt(prefsKey, Time.secondCache, ClientConst.CACHE_TYPE_FLAG.USER)
			pg.global.prefsCacheUtils:save()
		end

		okCb()
	end, nil, nil, nil, nil, {
		hint = true,
		hintDesc = string.format(pg.getGameString("DISABLE_HINT"), 7),
		hintCb = function(isSelected)
			hideForSevenDays = isSelected
		end
	})
end

function PhotographyStudioUtils.showOneDayConfirm(confirmType, title, desc, okCb)
	local prefsKey = ONE_DAY_CONFIRM_PREF_KEY_PREFIX .. confirmType
	local lastConfirmTime = pg.global.prefsCacheUtils:getInt(prefsKey, 0, ClientConst.CACHE_TYPE_FLAG.USER)

	if lastConfirmTime + ONE_DAY_SECONDS > Time.secondCache then
		okCb()

		return
	end

	local hideForOneDay = false

	pg.global.showConfirmMsgRaw(title, desc, function()
		if hideForOneDay then
			pg.global.prefsCacheUtils:setInt(prefsKey, Time.secondCache, ClientConst.CACHE_TYPE_FLAG.USER)
			pg.global.prefsCacheUtils:save()
		end

		okCb()
	end, nil, nil, nil, nil, {
		hint = true,
		hintDesc = string.format(pg.getGameString("DISABLE_HINT"), 1),
		hintCb = function(isSelected)
			hideForOneDay = isSelected
		end
	})
end

function PhotographyStudioUtils.showLockedAssetTip(assetId, targetRect)
	if assetId == nil then
		return
	end

	pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
		id = assetId,
		targetRect = targetRect
	})
end

function PhotographyStudioUtils.bindTabEnterFirstItem(button, targetList)
	function button.luaClick()
		if not pg.game.input:isUsingGamepad() or not button.isSelected then
			return
		end

		local success, firstButton = targetList:TryGetChildAt(0)

		if success then
			pg.global.navMgr:PushFocusItem(firstButton)
		end
	end
end

function PhotographyStudioUtils.filterLockedStudioAssets(content, isBackgroundUnlocked, isAssetAvailable)
	if type(content) ~= "table" then
		return content, {}
	end

	local filteredContent = Utils.deepCopyTable(content)
	local common = filteredContent.common
	local lockedAssetIds = {}
	local lockedAssetSet = {}

	local function addLockedAsset(assetId)
		assetId = tonumber(assetId)

		if not assetId or assetId <= 0 or lockedAssetSet[assetId] then
			return
		end

		lockedAssetSet[assetId] = true
		lockedAssetIds[#lockedAssetIds + 1] = assetId
	end

	local function isPhotoAssetUnlocked(assetType, assetId)
		assetId = tonumber(assetId)

		if not assetId or assetId <= 0 then
			return true
		end

		if isAssetAvailable then
			return isAssetAvailable(assetType, assetId)
		end

		return PhotographyAssetRedDotUtils.isAssetUnlocked(assetType, assetId)
	end

	if type(common) == "table" then
		local backgroundId = tonumber(common.backgroundId)

		if backgroundId and backgroundId > 0 and isBackgroundUnlocked and not isBackgroundUnlocked(backgroundId) then
			addLockedAsset(backgroundId)

			common.backgroundId = nil
			common.backgroundLightDisabled = nil
		end

		local filterId = tonumber(common.filterId)

		if filterId and filterId > 0 and not isPhotoAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Filter, filterId) then
			addLockedAsset(filterId)

			common.filterId = nil
			common.filterValue = nil
		end

		local lightId = tonumber(common.lightId)

		if lightId and lightId > 0 and not isPhotoAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Lighting, lightId) then
			addLockedAsset(lightId)

			common.lightId = nil
			common.lightValue = nil
		end

		if type(common.diyInfo) == "table" then
			local diyInfo = {}

			for _, data in ipairs(common.diyInfo) do
				local assetId = type(data) == "table" and tonumber(data.id)

				if assetId and not isPhotoAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.DIY, assetId) then
					addLockedAsset(assetId)
				else
					diyInfo[#diyInfo + 1] = data
				end
			end

			common.diyInfo = diyInfo
		end

		if type(common.ornaments) == "table" then
			local ornaments = {}

			for _, data in ipairs(common.ornaments) do
				local assetId = type(data) == "table" and tonumber(data.ornamentId)

				if assetId and not isPhotoAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Ornament, assetId) then
					addLockedAsset(assetId)
				else
					ornaments[#ornaments + 1] = data
				end
			end

			common.ornaments = ornaments
		end
	end

	table.sort(lockedAssetIds)

	return filteredContent, lockedAssetIds
end

function PhotographyStudioUtils.buildStudioPetEntityId(ownerUid, petId)
	if ownerUid == nil or petId == nil then
		return nil
	end

	return PhotographyStudioUtils.STUDIO_PET_KEY_PREFIX .. tostring(ownerUid) .. "_" .. tostring(petId)
end

function PhotographyStudioUtils.parseStudioPetEntityId(entityId)
	if type(entityId) ~= "string" then
		return nil, nil
	end

	local prefix = PhotographyStudioUtils.STUDIO_PET_KEY_PREFIX

	if string.sub(entityId, 1, string.len(prefix)) ~= prefix then
		return nil, nil
	end

	local body = string.sub(entityId, string.len(prefix) + 1)
	local separatorIndex = string.find(body, "_", 1, true)

	if separatorIndex == nil then
		return nil, nil
	end

	local ownerUid = string.sub(body, 1, separatorIndex - 1)
	local petId = string.sub(body, separatorIndex + 1)

	if ownerUid == "" or petId == "" then
		return nil, nil
	end

	return ownerUid, petId
end

local APPEARANCE_SLOT_RANGES = {
	{
		AppearancePointEnum.Coat,
		AppearancePointEnum.Cloak
	},
	{
		AppearancePointEnum.Fringe,
		AppearancePointEnum.Plait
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

function PhotographyStudioUtils.serializeAppearance(entity)
	local map = {}

	if not entity or not entity.getAppearanceConfigId then
		return map
	end

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			local configId = entity:getAppearanceConfigId(slotId, true, true)

			if configId and configId ~= 0 then
				map[slotId] = configId
			end
		end
	end

	return map
end

function PhotographyStudioUtils.serializeUsableAppearance(entity)
	local list = {}

	if not entity or not entity.getAppearanceConfigId then
		return list
	end

	local appearanceInfo = pg.me and pg.me.appearanceInfo

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			local configId = entity:getAppearanceConfigId(slotId, true, true)
			local actualConfigId = entity:getAppearanceConfigId(slotId, false, true)

			if configId ~= actualConfigId and configId and configId ~= 0 and not AppearanceOwnershipUtils.isOwned(pg.me, configId) then
				configId = actualConfigId
			end

			if configId and configId ~= 0 then
				list[#list + 1] = {
					s = slotId,
					c = configId
				}
			end
		end
	end

	return list
end

function PhotographyStudioUtils.hasUnownedAppearancePreview(entity)
	if not entity or not entity.getAppearanceConfigId or not pg.me or not pg.me.appearanceInfo then
		return false
	end

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			local previewConfigId = entity:getAppearanceConfigId(slotId, true, true)
			local actualConfigId = entity:getAppearanceConfigId(slotId, false, true)

			if previewConfigId ~= actualConfigId and previewConfigId and previewConfigId ~= 0 and not AppearanceOwnershipUtils.isOwned(pg.me, previewConfigId) then
				return true
			end
		end
	end

	return false
end

function PhotographyStudioUtils.clearUnownedAppearancePreview(entity)
	if not PhotographyStudioUtils.hasUnownedAppearancePreview(entity) then
		return false
	end

	if entity.customShowPreview then
		table.clear(entity.customShowPreview)
	end

	entity.previewOutfitId = nil

	return true
end

function PhotographyStudioUtils.serializeAppearanceFromCustomShow(customShow)
	local list = {}

	if type(customShow) ~= "table" then
		return list
	end

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			local configId = customShow[slotId]

			if configId and configId ~= 0 then
				list[#list + 1] = {
					s = slotId,
					c = configId
				}
			end
		end
	end

	return list
end

function PhotographyStudioUtils.appearanceArrayToMap(list)
	local map = {}

	if type(list) ~= "table" then
		return map
	end

	for _, item in ipairs(list) do
		local slotId = tonumber(item.s)
		local configId = tonumber(item.c)

		if slotId and configId and configId ~= 0 then
			map[slotId] = configId
		end
	end

	return map
end

function PhotographyStudioUtils.isStudioPreviewPlayerDataEqual(left, right)
	if Utils.isTableEqual(left, right) then
		return true
	end

	if type(left) ~= "table" or type(right) ~= "table" then
		return false
	end

	for key, value in pairs(left) do
		if key ~= "avatarConfig" and not Utils.isTableEqual(value, right[key]) then
			return false
		end
	end

	for key in pairs(right) do
		if key ~= "avatarConfig" and left[key] == nil then
			return false
		end
	end

	if type(left.avatarConfig) ~= "string" or left.avatarConfig == "" or type(right.avatarConfig) ~= "string" or right.avatarConfig == "" then
		return false
	end

	local function decodeAvatarConfig(value)
		return json.decode(decompressFromStr(value))
	end

	local leftOk, leftConfig = pcall(decodeAvatarConfig, left.avatarConfig)
	local rightOk, rightConfig = pcall(decodeAvatarConfig, right.avatarConfig)

	return leftOk and rightOk and type(leftConfig) == "table" and type(rightConfig) == "table" and Utils.isTableEqual(leftConfig, rightConfig)
end

local function getStudioPlayerBody(data)
	local model = type(data.model) == "table" and data.model or EMPTY_TABLE

	for _, source in ipairs({
		data,
		model
	}) do
		local _, body = FacePresetUtils.getLegacyDefaultPreset(tonumber(source.templateId))
		local preset = AvatarPresetData[tonumber(source.avatarPresetKey)]

		if body or preset and preset.body then
			return body or preset.body
		end
	end

	local config = FacePresetUtils.decodeConfig(data.avatarConfig or model.avatarConfig)

	if config then
		local _, body = FacePresetUtils.getLegacyDefaultPreset(tonumber(config.templateId))
		local preset = AvatarPresetData[tonumber(config.basePresetKey or config.presetKey)]

		return body or preset and preset.body
	end
end

function PhotographyStudioUtils.buildStudioPreviewPlayerData(content, entity, settings)
	local players = content and content.players
	local studioData

	if type(players) == "table" then
		local uid = pg.me and pg.me.uid

		studioData = players[uid] or players[tostring(uid)]
	end

	return PhotographyStudioUtils.buildStudioPreviewPlayerDataFromSegment(studioData, entity, settings)
end

function PhotographyStudioUtils.applyStudioOwnerDisplay(data, saved, player, display)
	local model = saved.model or EMPTY_TABLE

	if not saved.avatarPresetKey and not saved.templateId and not model.avatarPresetKey and not model.templateId then
		saved = lume.clone(saved)
		saved.avatarPresetKey = player.avatarPresetKey
		saved.templateId = player.templateId
	end

	local settings = {
		applyAppearance = display.applyAppearance == true and (type(saved.appearance) == "table" or type(saved.curShow) == "table"),
		applyMakeup = display.applyMakeup == true,
		applyFace = display.applyFace == true
	}
	local outfit = PhotographyStudioUtils.buildStudioPreviewPlayerDataFromSegment(saved, player, settings, true)

	data.templateId = outfit.templateId
	data.avatarPresetKey = outfit.avatarPresetKey
	data.avatarConfig = outfit.avatarConfig
	data.curShow = outfit.curShow
	data.appearance = outfit.appearance
	data.jewelryLastInfos = outfit.jewelryLastInfos
	data.model = nil
end

function PhotographyStudioUtils.buildStudioPreviewPlayerDataFromSegment(studioData, entity, settings, ignoreUnlock)
	if type(settings) ~= "table" then
		settings = EMPTY_TABLE
	end

	local originalState = entity and entity.studioMainPlayerOriginalState
	local currentData

	if originalState then
		currentData = Utils.deepCopyTable(originalState.data)
	else
		local source = entity or pg.me
		local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(PhotographyStudioUtils.serializeJsonSafeTable(source.curShow))

		curShow = curShow or {}

		local appearance

		if entity and entity.getAppearanceConfigId then
			appearance = PhotographyStudioUtils.serializeUsableAppearance(entity)

			PhotographyStudioUtils.applyAppearanceMapToCurShow(curShow, PhotographyStudioUtils.appearanceArrayToMap(appearance))
		else
			appearance = PhotographyStudioUtils.serializeAppearanceFromCustomShow(curShow.customShow)
		end

		currentData = {
			templateId = source.templateId,
			avatarPresetKey = source.avatarPresetKey,
			avatarConfig = settings.avatarConfig or source.avatarConfig,
			curShow = PhotographyStudioUtils.serializeJsonSafeTable(curShow),
			jewelryLastInfos = PhotographyStudioUtils.serializeJsonSafeTable(source.jewelryLastInfos or source.copyEntity and source.copyEntity.jewelryLastInfos),
			appearance = appearance
		}
	end

	if not studioData then
		return currentData
	end

	local studioBody = getStudioPlayerBody(studioData)

	if studioBody == nil or studioBody ~= getStudioPlayerBody(currentData) then
		return currentData
	end

	local result = Utils.deepCopyTable(currentData)

	if settings.applyAppearance then
		local appearanceMap = PhotographyStudioUtils.appearanceArrayToMap(studioData.appearance)

		if next(appearanceMap) == nil and type(studioData.curShow) == "table" then
			local studioCurShow = PhotographyStudioUtils.deserializeJsonSafeTable(studioData.curShow)

			if type(studioCurShow) == "table" and type(studioCurShow.customShow) == "table" then
				appearanceMap = studioCurShow.customShow
			else
				appearanceMap = EMPTY_TABLE
			end
		end

		local ownedAppearance = {}

		for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
			for slotId = range[1], range[2] do
				local configId = appearanceMap[slotId] or appearanceMap[tostring(slotId)] or 0
				local isOwned = ignoreUnlock or not configId or configId == 0 or not pg.me or not pg.me.appearanceInfo or AppearanceOwnershipUtils.isOwned(pg.me, configId)

				ownedAppearance[slotId] = isOwned and configId or 0
			end
		end

		result.curShow = PhotographyStudioUtils.deserializeJsonSafeTable(studioData.curShow)

		if type(result.curShow) ~= "table" then
			result.curShow = Utils.deepCopyTable(EMPTY_TABLE)
		end

		PhotographyStudioUtils.applyAppearanceMapToCurShow(result.curShow, ownedAppearance)

		result.appearance = {}

		for slotId, configId in pairs(ownedAppearance) do
			if configId and configId ~= 0 then
				result.appearance[#result.appearance + 1] = {
					s = slotId,
					c = configId
				}
			end
		end

		table.sort(result.appearance, function(left, right)
			return left.s < right.s
		end)

		result.jewelryLastInfos = PhotographyStudioUtils.deserializeJsonSafeTable(studioData.jewelryLastInfos)
	end

	if settings.applyMakeup or settings.applyFace then
		local studioAvatarConfig = studioData.avatarConfig

		if not studioAvatarConfig and studioData.model then
			studioAvatarConfig = studioData.model.avatarConfig
		end

		local currentAvatarConfig

		if not string.isNilOrEmpty(currentData.avatarConfig) then
			local decodeOk, raw = pcall(decompressFromStr, currentData.avatarConfig)

			if decodeOk and not string.isNilOrEmpty(raw) then
				local jsonOk, data = pcall(json.decode, raw)

				if jsonOk and type(data) == "table" then
					currentAvatarConfig = data
				end
			end
		end

		local studioAvatarConfigTable

		if not string.isNilOrEmpty(studioAvatarConfig) then
			local decodeOk, raw = pcall(decompressFromStr, studioAvatarConfig)

			if decodeOk and not string.isNilOrEmpty(raw) then
				local jsonOk, data = pcall(json.decode, raw)

				if jsonOk and type(data) == "table" then
					studioAvatarConfigTable = data
				end
			end
		end

		if studioAvatarConfigTable then
			currentAvatarConfig = currentAvatarConfig or Utils.deepCopyTable(EMPTY_TABLE)

			if settings.applyFace == true then
				if studioAvatarConfigTable.bodyCustomData ~= nil then
					currentAvatarConfig.bodyCustomData = Utils.deepCopyTable(studioAvatarConfigTable.bodyCustomData)
				end

				if studioAvatarConfigTable.faceCustomData ~= nil then
					currentAvatarConfig.faceCustomData = Utils.deepCopyTable(studioAvatarConfigTable.faceCustomData)
				end

				if studioAvatarConfigTable.bodySize ~= nil then
					currentAvatarConfig.bodySize = studioAvatarConfigTable.bodySize
				end

				if studioAvatarConfigTable.bodyPartAssetId ~= nil then
					currentAvatarConfig.bodyPartAssetId = studioAvatarConfigTable.bodyPartAssetId
				end

				if studioAvatarConfigTable.facePartAssetId ~= nil then
					currentAvatarConfig.facePartAssetId = studioAvatarConfigTable.facePartAssetId
				end
			end

			if settings.applyMakeup == true then
				if studioAvatarConfigTable.makeupCustomData ~= nil then
					currentAvatarConfig.makeupCustomData = Utils.deepCopyTable(studioAvatarConfigTable.makeupCustomData)
				end

				if studioAvatarConfigTable.makeupSuitId ~= nil then
					currentAvatarConfig.makeupSuitId = studioAvatarConfigTable.makeupSuitId
				end

				if studioAvatarConfigTable.makeupPartAssetId ~= nil then
					currentAvatarConfig.makeupPartAssetId = studioAvatarConfigTable.makeupPartAssetId
				end
			end

			local encodeOk, raw = pcall(json.encode, currentAvatarConfig)

			if encodeOk and not string.isNilOrEmpty(raw) then
				result.avatarConfig = compressToStr(raw)
			end
		end
	end

	return result
end

function PhotographyStudioUtils.applyAppearanceMapToCurShow(curShow, appearanceMap)
	if not curShow then
		return
	end

	local customShow = curShow.customShow

	if type(customShow) ~= "table" then
		customShow = {}
		curShow.customShow = customShow
	end

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			customShow[slotId] = nil
		end
	end

	if type(appearanceMap) == "table" then
		for slotId, configId in pairs(appearanceMap) do
			customShow[slotId] = configId
		end
	end
end

function PhotographyStudioUtils.toRawTable(data)
	if not data then
		return nil
	end

	if data.getRawTable then
		return data:getRawTable()
	end

	if type(data) == "table" then
		return data
	end

	return nil
end

local function copyJsonSafeTable(data)
	if type(data) ~= "table" then
		return data
	end

	local count = 0
	local maxIndex = 0
	local isArray = true

	for key in pairs(data) do
		if type(key) ~= "number" or key < 1 or key % 1 ~= 0 then
			isArray = false

			break
		end

		count = count + 1
		maxIndex = math.max(maxIndex, key)
	end

	isArray = isArray and count == maxIndex

	local result = {}

	for key, value in pairs(data) do
		local resultKey = key

		if not isArray and type(key) == "number" then
			resultKey = tostring(key)
		end

		result[resultKey] = copyJsonSafeTable(value)
	end

	return result
end

function PhotographyStudioUtils.serializeJsonSafeTable(data)
	local rawTable = PhotographyStudioUtils.toRawTable(data)

	if type(rawTable) ~= "table" then
		return nil
	end

	return copyJsonSafeTable(rawTable)
end

function PhotographyStudioUtils.serializePetJewelryInfo(data, petId)
	local rawTable = PhotographyStudioUtils.toRawTable(data)

	if type(rawTable) ~= "table" then
		return nil
	end

	local result = copyJsonSafeTable(rawTable)

	if petId == nil or type(rawTable.customPresets) ~= "table" then
		return result
	end

	for slot, accessoryId in pairs(rawTable.customPresets) do
		local savedTransform = PetJewelryOssCache.get(petId, accessoryId)

		if savedTransform then
			result[tostring(slot)] = copyJsonSafeTable(savedTransform)
		end
	end

	return result
end

function PhotographyStudioUtils.buildImportedStudioPets(sourcePets, player)
	player = player or pg.me

	local importedPets = {}

	if type(sourcePets) ~= "table" or not player or type(player.pets) ~= "table" then
		return importedPets
	end

	local ownedPetsByTemplateId = {}

	for petId, petInfo in pairs(player.pets) do
		local templateId = petInfo and petInfo.templateId

		if templateId then
			local templateKey = tostring(templateId)
			local ownedPets = ownedPetsByTemplateId[templateKey]

			if not ownedPets then
				ownedPets = {}
				ownedPetsByTemplateId[templateKey] = ownedPets
			end

			ownedPets[#ownedPets + 1] = {
				petId = petId,
				petInfo = petInfo
			}
		end
	end

	for _, ownedPets in pairs(ownedPetsByTemplateId) do
		table.sort(ownedPets, function(left, right)
			return tostring(left.petId) < tostring(right.petId)
		end)
	end

	local usedCountByTemplateId = {}

	for _, sourcePetData in ipairs(sourcePets) do
		local templateId = type(sourcePetData) == "table" and sourcePetData.templateId or nil
		local templateKey = templateId and tostring(templateId) or nil
		local ownedPets = templateKey and ownedPetsByTemplateId[templateKey] or nil

		if ownedPets then
			local usedCount = usedCountByTemplateId[templateKey] or 0
			local ownedPet = ownedPets[usedCount + 1]

			if ownedPet then
				usedCountByTemplateId[templateKey] = usedCount + 1

				local importedPetData = Utils.deepCopyTable(sourcePetData)
				local petId, petInfo = ownedPet.petId, ownedPet.petInfo
				local petJewelryInfo = player.petJewelryInfos and player.petJewelryInfos[petId]

				importedPetData.petId = petId
				importedPetData.ownerUid = player.uid
				importedPetData.templateId = petInfo.templateId
				importedPetData.label = petInfo.label
				importedPetData.gender = petInfo.gender
				importedPetData.shinyStyle = petInfo.shinyStyle
				importedPetData.shinyEffectReplace = petInfo.shinyEffectReplace or ""
				importedPetData.petJewelryInfo = PhotographyStudioUtils.serializePetJewelryInfo(petJewelryInfo, petId)
				importedPetData.selectTransmogScheme = PhotographyStudioUtils.serializeJsonSafeTable(PetTransmogUtils.getSelectedScheme(petInfo))
				importedPets[#importedPets + 1] = importedPetData
			end
		end
	end

	return importedPets
end

function PhotographyStudioUtils.normalizeNumberKeyTable(data)
	if type(data) ~= "table" then
		return data
	end

	local numberKeys

	for key, value in pairs(data) do
		PhotographyStudioUtils.normalizeNumberKeyTable(value)

		if type(key) == "string" then
			local numberKey = tonumber(key)

			if numberKey then
				numberKeys = numberKeys or {}
				numberKeys[#numberKeys + 1] = {
					key = key,
					numberKey = numberKey,
					value = value
				}
			end
		end
	end

	if numberKeys then
		for _, item in ipairs(numberKeys) do
			data[item.numberKey] = item.value
			data[item.key] = nil
		end
	end

	return data
end

function PhotographyStudioUtils.deserializeJsonSafeTable(data)
	if type(data) ~= "table" then
		return data
	end

	return PhotographyStudioUtils.normalizeNumberKeyTable(Utils.deepCopyTable(data))
end

function PhotographyStudioUtils.applyAppearance(entity, appearanceMap)
	if not entity or not entity.setCustomShow then
		return
	end

	appearanceMap = appearanceMap or EMPTY_TABLE

	for _, range in ipairs(APPEARANCE_SLOT_RANGES) do
		for slotId = range[1], range[2] do
			entity:cancelCustomShow(slotId, true)
		end
	end

	for slotId, configId in pairs(appearanceMap) do
		if configId and configId ~= 0 then
			entity:setCustomShow(configId, true, slotId)
		end
	end

	if entity.refreshAppearance and entity.eModel then
		entity:refreshAppearance()
	end
end

function PhotographyStudioUtils.renderReadonlyDIY(view, root, diyInfo, objs, ignoreUnlock)
	if type(objs) ~= "table" then
		objs = {}
	end

	local keepInstanceUids = {}

	local function renderOne(data, index)
		if not data or not data.id or not data.position or not ignoreUnlock and not PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.DIY, data.id) then
			return
		end

		local cfg = DIYData[data.id]

		if not cfg then
			return
		end

		local instanceUid = type(data) == "table" and data.instanceUid

		if instanceUid == nil or tostring(instanceUid) == "" then
			instanceUid = string.format("legacy_%s_%s", tostring(data.id), tostring(index))
		else
			instanceUid = tostring(instanceUid)
		end

		local obj = objs[instanceUid]

		if IsNil(obj) and view and NotNil(root) then
			local objInfo = view:addPrefabWithPathSync(root, AddressDataConst.PHOTO_DIY_FRAME)

			obj = objInfo and objInfo.gameObject

			if NotNil(obj) then
				objs[instanceUid] = obj
			end
		end

		if IsNil(obj) then
			return
		end

		keepInstanceUids[instanceUid] = true

		local objectReference = obj:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local rootUButton = objectReference:GetRefValue("rootUButton")
		local btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
		local btnZoomUWidget = objectReference:GetRefValue("btnZoomUWidget")
		local btnRotateUButton = objectReference:GetRefValue("btnRotateUButton")
		local nodePrefabRectTransform = objectReference:GetRefValue("nodePrefabRectTransform")
		local oldPrefab = readonlyDIYPrefabObjects[obj]
		local oldPrefabRes = readonlyDIYPrefabResources[obj]

		if PhotographyStudioUtils.isDIYPrefabResource(cfg.res) then
			iconUImage:SetActive(false)

			if oldPrefabRes ~= cfg.res then
				if view and NotNil(oldPrefab) then
					view:destroyInstance(oldPrefab)
				end

				local prefabInfo = view:addPrefabWithPathSync(nodePrefabRectTransform, cfg.res)

				readonlyDIYPrefabObjects[obj] = prefabInfo and prefabInfo.gameObject
				readonlyDIYPrefabResources[obj] = cfg.res
			end
		else
			if view and NotNil(oldPrefab) then
				view:destroyInstance(oldPrefab)
			end

			readonlyDIYPrefabObjects[obj] = nil
			readonlyDIYPrefabResources[obj] = nil

			iconUImage:SetActive(true)

			iconUImage.url = cfg.res
		end

		local rectTrans = obj:GetComponent("RectTransform")
		local scale = data.scale or 1

		rectTrans.anchoredPosition = Vector2(data.position.x, data.position.y)
		rectTrans.localRotation = Quaternion.Euler(0, 0, data.rotation or 0)
		rectTrans.localScale = Vector3(scale, scale, scale)

		btnCloseUButton:SetActive(false)
		btnZoomUWidget:SetActive(false)
		btnRotateUButton:SetActive(false)
		rootUButton:TryChangePage("Status", 1)

		rootUButton.interactable = false
		rootUButton.draggable = false

		obj.transform:SetAsLastSibling()
	end

	if type(diyInfo) == "userdata" then
		for i = 0, diyInfo.Count - 1 do
			renderOne(diyInfo[i], i + 1)
		end
	elseif type(diyInfo) == "table" then
		for i = 1, #diyInfo do
			renderOne(diyInfo[i], i)
		end
	end

	for instanceUid, obj in pairs(objs) do
		if not keepInstanceUids[instanceUid] then
			if view and NotNil(obj) then
				view:destroyInstance(obj)
			end

			objs[instanceUid] = nil
		end
	end

	return objs
end

function PhotographyStudioUtils.clearReadonlyDIY(view, objs)
	if not view or type(objs) ~= "table" then
		return
	end

	for _, obj in pairs(objs) do
		if NotNil(obj) then
			view:destroyInstance(obj)
		end
	end
end

function PhotographyStudioUtils.applyPostProcessingToCamera(mode, common, ignoreUnlock)
	if not mode or not mode.cameraMode then
		return
	end

	common = common or EMPTY_TABLE

	local cameraMode = mode.cameraMode

	cameraMode:EnableFishEye(false)

	local hasFocalDistance = common.focalDistance ~= nil

	cameraMode:SetDof(hasFocalDistance and common.dof or 10)
	cameraMode:SetDofRange(hasFocalDistance and common.dofRange or 0)
	cameraMode:SetStudioFocalDistance(common.focalDistance or PhotographyStudioUtils.DEFAULT_FOCUS_DISTANCE)
	cameraMode:SetExposure(common.exposure or 0)
	cameraMode:SetSaturation(common.saturation or 0)
	cameraMode:SetBrightness(common.brightness or 0)
	cameraMode:SetContrast(common.contrast or 0)
	cameraMode:SetVignette((common.vignette or 0) + 0.2)

	if common.filterId and (ignoreUnlock or PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Filter, common.filterId)) then
		local filterData = FilterData[tonumber(common.filterId)]

		if filterData then
			cameraMode:SetLUT(filterData.res)
			cameraMode:SetLUTIntensity(common.filterValue)
		else
			cameraMode:clearLUT()
		end
	else
		cameraMode:clearLUT()
	end
end

function PhotographyStudioUtils.applyCustomLightingToCamera(cameraMode, slot, savedScheme)
	slot = tonumber(slot)

	if not slot or slot < 1 or not cameraMode.ApplyDiyCameraLight then
		return false
	end

	local scheme

	if type(savedScheme) == "table" then
		scheme = PhotoLightDiyModel:normalizeScheme(slot, Utils.deepCopyTable(savedScheme))
	else
		local count = pg.me and tonumber(pg.me.photoLightSchemeCount) or 0

		if count < slot then
			return false
		end

		scheme = PhotoLightDiyModel:normalizeScheme(slot, pg.me:getPhotoLightScheme(slot))
	end

	for lightIndex = 1, PhotoLightDiyModel.LightCount do
		local lightData = scheme.lights[lightIndex]

		if type(lightData) ~= "table" or type(lightData.color) ~= "table" then
			return false
		end
	end

	cameraMode:HiddenCameraLight()

	for lightIndex = 1, PhotoLightDiyModel.LightCount do
		local lightData = scheme.lights[lightIndex]
		local color = lightData.color

		if cameraMode.ApplyDiyCameraLightTransform then
			cameraMode:ApplyDiyCameraLightTransform(lightIndex, lightData.distance, lightData.height, lightData.direction, lightData.tilt)
		end

		cameraMode:ApplyDiyCameraLight(lightIndex, lightData.enabled, lightData.intensity, color.r, color.g, color.b, lightData.colorIntensity)
	end

	return true
end

function PhotographyStudioUtils.getBackgroundDefaultLight(backgroundId)
	local background = AppearanceBackgroundData[tonumber(backgroundId)]

	return background and background.defaultLight
end

function PhotographyStudioUtils.applyLightingToCamera(mode, common, ignoreUnlock)
	if not mode or not mode.cameraMode then
		return false
	end

	common = common or EMPTY_TABLE

	local cameraMode = mode.cameraMode

	if common.customLightSlot ~= nil then
		if common.lightValue ~= nil then
			cameraMode.lightIntensityRate = tonumber(common.lightValue) or 1
		end

		if PhotographyStudioUtils.applyCustomLightingToCamera(cameraMode, common.customLightSlot, common.customLightScheme) then
			return true
		end
	end

	if cameraMode.HiddenDiyCameraLight then
		cameraMode:HiddenDiyCameraLight()
	end

	local lightId = tonumber(common.lightId)
	local intensity = tonumber(common.lightValue) or 1

	if not LightingData[lightId] or not ignoreUnlock and not PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Lighting, lightId) then
		lightId = not common.backgroundLightDisabled and PhotographyStudioUtils.getBackgroundDefaultLight(common.backgroundId)
		intensity = PhotographyStudioUtils.DEFAULT_LIGHT_INTENSITY
	end

	local lightData = lightId and LightingData[lightId]

	if lightData then
		cameraMode.lightIntensityRate = intensity

		cameraMode:ApplyCameraLight(lightData.res)

		return true
	else
		cameraMode:HiddenCameraLight()

		return false
	end
end

function PhotographyStudioUtils.applyCameraModeToCamera(mode, cameraModeId, fov)
	if not mode or not mode.cameraMode then
		return
	end

	cameraModeId = tonumber(cameraModeId) or 0

	mode.cameraMode:EnableFishEye(cameraModeId == 2)

	if fov ~= nil then
		local vcManager = pg.global.cameraMgr.vcManager
		local curve

		if cameraModeId == 1 then
			curve = vcManager:GetPhotoCameraZoomUpdateCurveWideAngle()
		elseif cameraModeId == 2 then
			curve = vcManager:GetPhotoCameraZoomUpdateCurveFishEye()
		else
			curve = vcManager:GetPhotoCameraZoomUpdateCurve()
		end

		mode:zoom(curve and curve:Evaluate(fov) or fov)
	end
end

function PhotographyStudioUtils.applyCommonToCamera(mode, common, ignoreUnlock)
	if not mode or not mode.cameraMode then
		return
	end

	common = common or EMPTY_TABLE

	mode:rotateZ(common.rotate or 0)
	PhotographyStudioUtils.applyPostProcessingToCamera(mode, common, ignoreUnlock)
	PhotographyStudioUtils.applyCameraModeToCamera(mode, common.photoCameraMode, common.fov)

	return PhotographyStudioUtils.applyLightingToCamera(mode, common, ignoreUnlock)
end

function PhotographyStudioUtils.ensureInitialCameraPreset(content)
	if type(content) ~= "table" or content.version ~= nil then
		return type(content) == "table" and content.common or nil
	end

	local common = content.common

	if type(common) ~= "table" then
		common = {}
		content.common = common
	end

	if type(common.cameraPos) ~= "table" then
		common.cameraPos = {
			x = INITIAL_STUDIO_CAMERA_POSITION.x,
			y = INITIAL_STUDIO_CAMERA_POSITION.y,
			z = INITIAL_STUDIO_CAMERA_POSITION.z
		}
	end

	if type(common.cameraRot) ~= "table" then
		common.cameraRot = {
			x = INITIAL_STUDIO_CAMERA_ROTATION.x,
			y = INITIAL_STUDIO_CAMERA_ROTATION.y,
			z = INITIAL_STUDIO_CAMERA_ROTATION.z
		}
	end

	if common.fov == nil then
		common.fov = INITIAL_STUDIO_CAMERA_FOV
	end

	return common
end

function PhotographyStudioUtils.packContent(masterUid, common, playersMap)
	return {
		version = PhotographyStudioUtils.CONTENT_VERSION,
		masterUid = masterUid,
		common = common or EMPTY_TABLE,
		players = playersMap or EMPTY_TABLE
	}
end

function PhotographyStudioUtils.unpackContent(content)
	if type(content) ~= "table" then
		return {}, {}, nil, nil
	end

	return content.common or EMPTY_TABLE, content.players or EMPTY_TABLE, content.version, content.masterUid
end

function PhotographyStudioUtils.getPlayerSegment(content, uid)
	if type(content) ~= "table" or type(content.players) ~= "table" then
		return nil
	end

	return content.players[uid]
end

function PhotographyStudioUtils.buildPlayerSegment(info)
	info = info or EMPTY_TABLE

	return {
		pos = info.pos,
		rot = info.rot,
		poseId = info.poseId,
		gazeType = info.gazeType,
		visible = info.visible,
		appearance = info.appearance,
		model = info.model,
		pets = info.pets
	}
end

function PhotographyStudioUtils.serializePlayerModel(entity)
	if not entity then
		return nil
	end

	return {
		avatarConfig = entity.avatarConfig,
		avatarPresetKey = entity.avatarPresetKey,
		templateId = entity.templateId
	}
end

PhotographyStudioUtils.PlayerExpressionPhotoType = 3

function PhotographyStudioUtils.getPlayerExpressionKey(expressionId)
	local config = expressionId and AppearanceAction[expressionId]

	if not config or config.photo ~= PhotographyStudioUtils.PlayerExpressionPhotoType then
		return nil
	end

	local resName = config.res1 and config.res1[1]

	return resName and PlayableConst[resName] or nil
end

local function setFacialStubEnabled(entity, enabled)
	if entity.eModel and entity.hasEModelComponent and entity:hasEModelComponent(Const.COMPONENT_IDX_PLAYABLE) then
		entity.eModel:SetFacialStubEnabled(Const.COMPONENT_IDX_PLAYABLE, enabled)
	end
end

function PhotographyStudioUtils.applyPlayerFacialExpression(entity)
	if not entity or not entity.playFacialAnim then
		return
	end

	local key = PhotographyStudioUtils.getPlayerExpressionKey(entity.studioPlayerExpressionId)

	if not key then
		setFacialStubEnabled(entity, true)

		if entity.stopFacialAnim then
			entity:stopFacialAnim()
		end

		return
	end

	setFacialStubEnabled(entity, false)

	if not entity:playFacialAnim(key) then
		setFacialStubEnabled(entity, true)
	end
end

return PhotographyStudioUtils
