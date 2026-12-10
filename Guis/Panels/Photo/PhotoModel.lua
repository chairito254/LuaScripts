-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Photo\\PhotoModel.lua

local PhotoIdentifyData = require("Data.photo_identify_data")
local UIModel = require("Guis.UIModel")
local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local TimerManager = require("Core.Timer.TimerManager")
local PhotoModel = Class.LightClass("PhotoModel", UIModel)
local json = require("json")
local Lume = require("Core.Common.lume")
local Utils = require("Common.Utils.Utils")
local ClientUtils = require("Utils.ClientUtils")
local ClientConst = require("Const.ClientConst")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local PetData = require("Data.pet_data")
local PhotoOfficialPresetData = require("Data.photo_official_preset_data")
local PhotoPrefabData = require("Data.photo_prefab_data")
local StudioSceneId = 521
local PRESET_IMG_CACHE_POLICY = {
	TRANSIENT = 1,
	LRU = 2
}
local PRESET_IMG_DESTROY_DELAY = 10
local PRESET_IMG_POLICY_PRIORITY = {
	[PRESET_IMG_CACHE_POLICY.TRANSIENT] = 1,
	[PRESET_IMG_CACHE_POLICY.LRU] = 2
}
local PRESET_IMG_CACHE_LIMITS = {
	[ClientConst.RealPlatform.Mobile] = 3,
	[ClientConst.RealPlatform.PC] = 6,
	[ClientConst.RealPlatform.Console] = 6
}

PhotoModel.PRESET_IMG_CACHE_POLICY = PRESET_IMG_CACHE_POLICY
PhotoModel.CameraModeIds = {
	FreeCamera = 0,
	FishEye = 2,
	WideAngle = 1
}
PhotoModel.TemplateType = {
	Official = 1,
	Saved = 4,
	Liked = 3,
	Hot = 2
}

function PhotoModel:ctor()
	UIModel.ctor(self)

	self.curCameraMode = self.CameraModeIds.FreeCamera
	self.templateCache = {}
	self.templateIdMap = {}
	self.presetImgSpriteMap = {}
	self.presetImgCachePolicyMap = {}
	self.presetImgRefCountMap = {}
	self.presetImgLruQueue = {}
	self.presetImgDestroyMap = {}
	self.presetImgDestroyTimer = nil
	self.presetImgRequestSerial = 0
	self.officialKey2Data = nil
	self.studioPreset = nil
	self.studioAssetsId = nil
end

function PhotoModel:getPresetImgCacheLimit(policy)
	local platformId = ClientUtils.getRealPlatformId()

	return PRESET_IMG_CACHE_LIMITS[platformId]
end

function PhotoModel:touchPresetImgLru(key)
	local queue = self.presetImgLruQueue

	self:removePresetImgLru(key)

	queue[#queue + 1] = key
end

function PhotoModel:removePresetImgLru(key)
	local queue = self.presetImgLruQueue

	for index = #queue, 1, -1 do
		if queue[index] == key then
			table.remove(queue, index)
		end
	end
end

function PhotoModel:destroyPresetImg(key)
	self:cancelPresetImgDestroy(key)
	self:removePresetImgLru(key)

	local sprite = self.presetImgSpriteMap[key]

	if sprite then
		pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
	end

	self.presetImgSpriteMap[key] = nil
	self.presetImgCachePolicyMap[key] = nil
end

function PhotoModel:findEvictablePresetImg()
	local queue = self.presetImgLruQueue

	for index = #queue, 1, -1 do
		local key = queue[index]
		local hasSprite = self.presetImgSpriteMap[key] ~= nil
		local isLruPolicy = self.presetImgCachePolicyMap[key] == PRESET_IMG_CACHE_POLICY.LRU

		if not hasSprite or not isLruPolicy then
			table.remove(queue, index)
		end
	end

	for _, key in ipairs(queue) do
		local hasReference = (self.presetImgRefCountMap[key] or 0) > 0
		local isPendingDestroy = self.presetImgDestroyMap[key] == true

		if not hasReference and not isPendingDestroy then
			return key
		end
	end

	return nil
end

function PhotoModel:cancelPresetImgDestroy(key)
	self.presetImgDestroyMap[key] = nil

	if next(self.presetImgDestroyMap) == nil and self.presetImgDestroyTimer then
		TimerManager.removeTimer(self.presetImgDestroyTimer)

		self.presetImgDestroyTimer = nil
	end
end

function PhotoModel:destroyPendingPresetImgs()
	self.presetImgDestroyTimer = nil

	local destroyKey = next(self.presetImgDestroyMap)

	while destroyKey ~= nil do
		self.presetImgDestroyMap[destroyKey] = nil

		if (self.presetImgRefCountMap[destroyKey] or 0) == 0 then
			self:destroyPresetImg(destroyKey)
		end

		destroyKey = next(self.presetImgDestroyMap)
	end
end

function PhotoModel:schedulePresetImgDestroy(key)
	self:removePresetImgLru(key)

	self.presetImgDestroyMap[key] = true

	if self.presetImgDestroyTimer then
		return
	end

	self.presetImgDestroyTimer = TimerManager.addTimer(PRESET_IMG_DESTROY_DELAY, CallbackHandler(self, "destroyPendingPresetImgs"))
end

function PhotoModel:trimPresetImgCache(policy)
	if policy ~= PRESET_IMG_CACHE_POLICY.LRU then
		return
	end

	local limit = self:getPresetImgCacheLimit(policy)

	if not limit then
		return
	end

	local cacheCount = 0

	for key in pairs(self.presetImgSpriteMap) do
		local isLruPolicy = self.presetImgCachePolicyMap[key] == PRESET_IMG_CACHE_POLICY.LRU
		local isPendingDestroy = self.presetImgDestroyMap[key] == true

		if isLruPolicy and not isPendingDestroy then
			cacheCount = cacheCount + 1
		end
	end

	while limit < cacheCount do
		local evictKey = self:findEvictablePresetImg()

		if not evictKey then
			return
		end

		self:schedulePresetImgDestroy(evictKey)

		cacheCount = cacheCount - 1
	end
end

function PhotoModel:retainPresetImg(key, policy)
	self:cancelPresetImgDestroy(key)

	local currentPolicy = self.presetImgCachePolicyMap[key]
	local shouldUpdatePolicy = currentPolicy == nil

	shouldUpdatePolicy = shouldUpdatePolicy or PRESET_IMG_POLICY_PRIORITY[policy] > PRESET_IMG_POLICY_PRIORITY[currentPolicy]

	if shouldUpdatePolicy then
		self.presetImgCachePolicyMap[key] = policy
	end

	local hasCachedSprite = self.presetImgSpriteMap[key] ~= nil
	local isLruPolicy = self.presetImgCachePolicyMap[key] == PRESET_IMG_CACHE_POLICY.LRU

	if hasCachedSprite and isLruPolicy then
		self:touchPresetImgLru(key)
	end

	self.presetImgRefCountMap[key] = (self.presetImgRefCountMap[key] or 0) + 1
end

function PhotoModel:releasePresetImg(key)
	local refCount = self.presetImgRefCountMap[key]

	if not refCount then
		return
	end

	refCount = refCount - 1

	if refCount > 0 then
		self.presetImgRefCountMap[key] = refCount

		return
	end

	self.presetImgRefCountMap[key] = nil

	local policy = self.presetImgCachePolicyMap[key]

	self:schedulePresetImgDestroy(key)
end

function PhotoModel:getTableDataByOfficialKey(officialId)
	if not self.officialKey2Data then
		self.officialKey2Data = {}

		for k, v in pairs(PhotoOfficialPresetData) do
			self.officialKey2Data[v.key] = v
		end
	end

	return self.officialKey2Data[officialId]
end

function PhotoModel:getCameraMode()
	return self.curCameraMode
end

function PhotoModel:setCameraMode(mode)
	self.curCameraMode = mode
end

function PhotoModel:setStudioPreset(preset)
	self.studioPreset = preset
end

function PhotoModel:getStudioPreset()
	return self.studioPreset
end

function PhotoModel:setStudioAssetsId(assetsId)
	if self.studioAssetsId == assetsId then
		return
	end

	self.studioAssetsId = assetsId

	if tonumber(self.studioAssetsId) then
		pg.global.prefsCacheUtils:setInt(ClientConst.PrefKey.PhotoStudioPrefab, self.studioAssetsId)
	else
		pg.global.prefsCacheUtils:deleteKey(ClientConst.PrefKey.PhotoStudioPrefab)
	end
end

function PhotoModel:getStudioAssetsId()
	if not self.studioAssetsId then
		self.studioAssetsId = pg.global.prefsCacheUtils:getInt(ClientConst.PrefKey.PhotoStudioPrefab, -1)
	end

	if self.studioAssetsId and self.studioAssetsId >= 0 then
		return self.studioAssetsId
	end

	return nil
end

function PhotoModel:tryGetPhotoTitle()
	local quickPhoto = pg.global.ui.hudV2.quickPhoto
	local photoId = quickPhoto.quickPhotoId or quickPhoto.curAITraitPhotoId

	if photoId then
		local identifyData = PhotoIdentifyData[photoId] or {}

		return identifyData.desc
	end
end

function PhotoModel:getPreparePetList()
	local player = pg.me
	local petPrepareInfoList = player:isTeamPlayerInWorld() and player:getTeamPetIds() or player.petPrepareList
	local infoList = {}

	if not petPrepareInfoList then
		return infoList
	end

	local curPet = pg.me:getCurPetEntity()
	local curPetId = curPet and curPet.id

	for index, petId in ipairs(petPrepareInfoList) do
		local petInfo = pg.me:getPetInfo(petId)

		if petInfo ~= nil then
			local pData = PetData[petInfo.templateId]

			infoList[#infoList + 1] = {
				entityId = petId,
				config = pData,
				templateId = petInfo.templateId,
				isCurPet = petId == curPetId
			}
		end
	end

	return infoList
end

function PhotoModel:getCurPetIndex()
	local player = pg.me
	local curPet = pg.me:getCurPetEntity()
	local curPetId = curPet and curPet.id
	local petPrepareInfoList = player:isTeamPlayerInWorld() and player:getTeamPetIds() or player.petPrepareList

	for index, petId in ipairs(petPrepareInfoList) do
		if petId == curPetId then
			return index
		end
	end

	return 1
end

function PhotoModel:getAssetsData(assetTable, type2Data, type2Name)
	for k, data in pairs(assetTable) do
		local type = data.type or 1

		if not type2Data[type] then
			type2Data[type] = {}
		end

		if data.name and not type2Name[type] then
			type2Name[type] = data.name
		end

		local list = type2Data[type]

		list[#list + 1] = Lume.clone(data)
	end

	for k, dataList in pairs(type2Data) do
		table.sort(dataList, function(a, b)
			return a.id < b.id
		end)
	end
end

function PhotoModel:isLikedTemplate(id)
	return pg.me.photoPresetInfo.likedIdMap[id] and true or false
end

function PhotoModel:likeTemplate(id, isLike, callback)
	if isLike then
		pg.me:likePhotoPresetAdd(id, callback)
	else
		pg.me:likePhotoPresetDel(id, callback)
	end
end

function PhotoModel:isSavedTemplate(id)
	return pg.me.photoPresetInfo.savedIdMap[id] and true or false
end

function PhotoModel:deleteSavedTemplate(id, imgKey, callback)
	pg.me:deleteMyPhotoPreset(id, imgKey, callback)
end

function PhotoModel:getOfficialTemplate(isStudio)
	local ret = {}

	if isStudio then
		for k, v in pairs(PhotoPrefabData) do
			ret[#ret + 1] = Lume.clone(v)
		end

		PhotographyAssetRedDotUtils.sortUnlockedFirst(ret, PhotographyAssetRedDotUtils.AssetType.StudioPrefab)
	else
		for k, v in pairs(PhotoOfficialPresetData) do
			ret[#ret + 1] = self:genOfficialTemplateData(v.key)
		end
	end

	return ret
end

function PhotoModel.readOfficialPreset(key, sceneId)
	local cameraMgr = pg.global.cameraMgr
	local vc = cameraMgr and cameraMgr.vcManager

	if not vc or string.isNilOrEmpty(key) then
		return nil
	end

	local ok, text = pcall(function()
		return vc:GetOfficialPresetJson(key)
	end)

	if ok and text == "" then
		return nil
	end

	if ok and not string.isNilOrEmpty(text) then
		local decodedOk, preset = pcall(json.decode, text)

		if decodedOk and type(preset) == "table" then
			if sceneId ~= nil and tonumber(preset.sceneId) ~= sceneId then
				return nil
			end

			return preset
		end
	end

	if sceneId == nil then
		return vc:GetPhotoPreset(key)
	end

	return vc:GetPhotoPreset(key, sceneId)
end

function PhotoModel:genOfficialTemplateData(key)
	local id = Utils.genPhotoPresetUniqueId(true, key)

	if self.templateIdMap[id] then
		return self.templateIdMap[id]
	end

	local tableData = self:getTableDataByOfficialKey(key)
	local data = {}

	data.preset = self.readOfficialPreset(key)
	data.title = tableData.name
	data.desc = tableData.describe
	data.time = nil
	data.userName = tableData.owner
	data.id = id
	data.isOfficial = true
	data.picUrl = tableData.pic
	self.templateIdMap[id] = data

	return data
end

function PhotoModel:getHotTemplate(isStudioType)
	return {}
end

function PhotoModel:filterTemplateList(list, isStudioType)
	local ret = {}

	for i = 1, #list do
		local data = list[i]

		if isStudioType then
			if data.preset.sceneId == StudioSceneId then
				ret[#ret + 1] = data
			end
		elseif data.preset.sceneId ~= StudioSceneId then
			ret[#ret + 1] = data
		end
	end

	return ret
end

function PhotoModel:getLikedTemplate(callback, isStudioType)
	if self.isQueryingLiked then
		return
	end

	local callback = function(list)
		local ret = self:filterTemplateList(list, isStudioType)

		callback(ret)
	end

	if not self.templateCache[self.TemplateType.Liked] then
		self.templateCache[self.TemplateType.Liked] = {}
	end

	local likeList = self.templateCache[self.TemplateType.Liked]
	local likedIdMap = pg.me.photoPresetInfo.likedIdMap

	local function sortList()
		table.sort(likeList, function(a, b)
			return likedIdMap[a.id] > likedIdMap[b.id]
		end)
	end

	local requestSerial = self.presetImgRequestSerial
	local count = 0

	for k, v in pairs(likedIdMap) do
		count = count + 1
	end

	for i = #likeList, 1, -1 do
		local id = likeList[i].id

		if not self:isLikedTemplate(id) then
			self.templateIdMap[id] = nil

			table.remove(likeList, i)
		end
	end

	if #likeList == count then
		sortList()
		callback(likeList)

		return
	end

	local map = {}

	for i = 1, #likeList do
		map[likeList[i].id] = true
	end

	for presetId, _ in pairs(likedIdMap) do
		if not map[presetId] then
			if self.templateIdMap[presetId] then
				likeList[#likeList + 1] = self.templateIdMap[presetId]
				map[presetId] = true

				if #likeList == count then
					self.isQueryingLiked = false

					sortList()
					callback(likeList)
				end
			else
				local isOfficial, rawId = Utils.parsePhotoPresetUniqueId(presetId)

				if isOfficial then
					likeList[#likeList + 1] = self:genOfficialTemplateData(rawId)

					sortList()
					callback(likeList)
				else
					pg.me:_queryPhotoPreset(presetId, function(content)
						if requestSerial ~= self.presetImgRequestSerial or not content then
							return
						end

						content.id = presetId
						self.templateIdMap[presetId] = content
						map[presetId] = true
						likeList[#likeList + 1] = content
						self.isQueryingLiked = true

						if #likeList == count then
							self.isQueryingLiked = false

							sortList()
							callback(likeList)
						end
					end)
				end
			end
		end
	end
end

function PhotoModel:getSavedTemplate(callback, isStudioType)
	if self.isQueryingSaved then
		return
	end

	local callback = function(list)
		local ret = self:filterTemplateList(list, isStudioType)

		callback(ret)
	end

	if not self.templateCache[self.TemplateType.Saved] then
		self.templateCache[self.TemplateType.Saved] = {}
	end

	local list = self.templateCache[self.TemplateType.Saved]
	local savedIdMap = pg.me.photoPresetInfo.savedIdMap

	local function sortList()
		table.sort(list, function(a, b)
			return savedIdMap[a.id] > savedIdMap[b.id]
		end)
	end

	local requestSerial = self.presetImgRequestSerial
	local count = 0

	for k, v in pairs(savedIdMap) do
		count = count + 1
	end

	for i = #list, 1, -1 do
		local id = list[i].id

		if not self:isSavedTemplate(id) then
			self.templateIdMap[id] = nil

			table.remove(list, i)
		end
	end

	if #list == count then
		sortList()
		callback(list)

		return
	end

	local map = {}

	for i = 1, #list do
		map[list[i].id] = true
	end

	for presetId, _ in pairs(savedIdMap) do
		if not map[presetId] then
			if self.templateIdMap[presetId] then
				list[#list + 1] = self.templateIdMap[presetId]
				map[presetId] = true

				if #list == count then
					self.isQueryingSaved = false

					sortList()
					callback(list)
				end
			else
				pg.me:_queryPhotoPreset(presetId, function(content)
					if requestSerial ~= self.presetImgRequestSerial or not content then
						return
					end

					content.id = presetId

					if content.iconData then
						content.icon = pg.global.mobileCameraMgr:GetSpriteByCompressByte(content.iconData)
						content.iconData = nil
					end

					self.templateIdMap[presetId] = content
					map[presetId] = true
					list[#list + 1] = content
					self.isQueryingSaved = true

					if #list == count then
						self.isQueryingSaved = false

						sortList()
						callback(list)
					end
				end)
			end
		end
	end
end

function PhotoModel:getPresetByQRCode(str, callback, notDecode)
	local presetId = notDecode and str or str and Utils.decodeFromStr(str)

	if presetId then
		pg.me:_queryPhotoPreset(presetId, function(content)
			if content then
				content.id = presetId

				callback(content.preset)
			else
				pg.global.showBubbleMessageRaw(pg.getGameString("PHOTO_SCAN_FAILED"))
			end
		end)
	else
		pg.global.showBubbleMessageRaw(pg.getGameString("PHOTO_SCAN_FAILED"))
	end
end

function PhotoModel:queryTemplateByPresetId(presetId, callback)
	local isOfficial, rawId = Utils.parsePhotoPresetUniqueId(presetId)

	if isOfficial then
		callback(self:genOfficialTemplateData(rawId))
	elseif self.templateIdMap[presetId] then
		callback(self.templateIdMap[presetId])
	else
		local requestSerial = self.presetImgRequestSerial

		pg.me:_queryPhotoPreset(presetId, function(content)
			if requestSerial ~= self.presetImgRequestSerial or not content then
				return
			end

			content.id = presetId

			if content.iconData then
				content.icon = pg.global.mobileCameraMgr:GetSpriteByCompressByte(content.iconData)
				content.iconData = nil
			end

			self.templateIdMap[presetId] = content

			callback(content)
		end)
	end
end

function PhotoModel:queryPresetImg(key, callback, id, policy)
	policy = policy or PRESET_IMG_CACHE_POLICY.LRU

	self:retainPresetImg(key, policy)

	local cachedSprite = self.presetImgSpriteMap[key]

	if cachedSprite then
		callback(cachedSprite, id)

		return
	end

	local requestSerial = self.presetImgRequestSerial

	ClientUtils.pullPicture(key, function(resultKey, sprite)
		if requestSerial ~= self.presetImgRequestSerial then
			if sprite then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		if resultKey ~= key or not sprite then
			if sprite then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			callback(nil, id)

			return
		end

		local currentSprite = self.presetImgSpriteMap[key]

		if currentSprite then
			pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			callback(currentSprite, id)

			return
		end

		if not self.presetImgRefCountMap[key] then
			pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			callback(nil, id)

			return
		end

		self.presetImgSpriteMap[key] = sprite

		if self.presetImgCachePolicyMap[key] == PRESET_IMG_CACHE_POLICY.LRU then
			self:touchPresetImgLru(key)
		end

		self:trimPresetImgCache(self.presetImgCachePolicyMap[key])
		callback(sprite, id)
	end)
end

function PhotoModel:releaseTemplateContent(content)
	if content and content.icon then
		pg.global.mobileCameraMgr:DestroySpriteTexture(content.icon)

		content.icon = nil
	end
end

function PhotoModel:clearTemplateCache()
	self.presetImgRequestSerial = self.presetImgRequestSerial + 1
	self.isQueryingLiked = false
	self.isQueryingSaved = false

	for _, content in pairs(self.templateIdMap) do
		self:releaseTemplateContent(content)
	end

	self.templateCache = {}
	self.templateIdMap = {}

	for key in pairs(self.presetImgSpriteMap) do
		local refCount = self.presetImgRefCountMap[key] or 0

		if refCount <= 0 then
			self:schedulePresetImgDestroy(key)
		end
	end
end

function PhotoModel:isArriveTrackPos(sceneId, x, y, z)
	if pg.me.space.sceneId ~= sceneId then
		return false
	end

	local tarPos = Vector3(x, y, z)

	if Vector3.Distance(tarPos, pg.me:getPosition()) >= 6 then
		return false
	end

	return true
end

return PhotoModel
