-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PhotographyStudioImportSaveUtils.lua

local Utils = require("Common.Utils.Utils")
local Const = require("Common.Const.Const")
local ClientUtils = require("Utils.ClientUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local TimerManager = require("Core.Timer.TimerManager")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AppearanceCustomData = require("Data.appearance_custom_data")
local FacePresetUtils = require("Common.Utils.AppearanceFacePresetUtils")
local AppearanceDesignPresetUtils = require("Common.Utils.AppearanceDesignPresetUtils")
local FacePhotoService = require("Guis.Utils.AppearanceFacePresetPhotoService")
local FacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local ImportUtils = require("Utils.PhotographyStudioImportUtils")
local logger = require("Core.Log.LoggerManager").getLogger("PhotographyStudioImportSaveUtils")
local PhotographyStudioImportSaveUtils = {}
local SaveTask = {}

SaveTask.__index = SaveTask

local function getPreset(player, target, slotId)
	local category = target.category

	if category == "clothes" then
		local appearance = player.appearanceInfo[target.configId]

		return appearance and appearance.designList[slotId]
	elseif category == "hair" then
		local custom = player.hairCustom[target.configId]

		return custom and custom[slotId]
	elseif category == "face" then
		return player.avatarConfigCustom[slotId]
	elseif category == "makeup" then
		return player.makeUpCustom[slotId]
	end
end

local function getStudioUid(player, slotId)
	for uid, info in pairs(player:getAllStudios()) do
		if tostring(info.masterUid) == tostring(player.uid) and tonumber(info.slotId) == slotId then
			return uid
		end
	end
end

local function addCosts(total, costs)
	for id, count in pairs(costs) do
		total[id] = (total[id] or 0) + count
	end
end

function PhotographyStudioImportSaveUtils.prepare(content, sections, previewPlayerData)
	local player = pg.me
	local owner = ImportUtils.getSourceOwner(content)

	if not owner or not previewPlayerData then
		return nil
	end

	local ownerShow = PhotographyStudioUtils.deserializeJsonSafeTable(owner.curShow) or {}
	local avatarConfig = owner.avatarConfig or owner.model and owner.model.avatarConfig
	local targets, costs = {}, {}
	local bodyDifferent = ImportUtils.isSourceBodyDifferent(owner)
	local validSections = {}

	for _, section in ipairs(sections) do
		if not bodyDifferent or section.category ~= "face" and section.category ~= "makeup" then
			validSections[#validSections + 1] = section
		end
	end

	for _, section in ipairs(validSections) do
		local selected = section.items[section.selectedIndex]

		if not selected or not selected.unlocked then
			return nil
		end

		local target = {
			category = section.category,
			slotId = selected.slotId,
			configId = section.configId,
			sourceSlotId = section.sourceSlotId,
			item = selected,
			reuseExisting = section.reuseExisting == true
		}
		local preset = getPreset(player, target, target.slotId)

		if target.category == "photo" then
			local unlockCount = player.photographyUnlockCount + PhotographyStudioUtils.getExtraSlotCount(player)

			if unlockCount < target.slotId then
				return nil
			end
		elseif not preset then
			local config = AppearanceCustomData[target.slotId]
			local prefix = target.category == "makeup" and "makeUp" or target.category

			if not config or config[prefix .. "CostNum"] ~= 0 then
				return nil
			end
		end

		if target.category == "clothes" then
			local appearance = player.appearanceInfo[target.configId]
			local designs = ownerShow.clothesDesigns or {}
			local design = designs[target.sourceSlotId] or designs[tostring(target.sourceSlotId)]

			if not appearance or not design then
				return nil
			end

			local name = preset and preset.isChange and preset.name or ""

			target.displayName = ClientTextUtils.removeRichText(name)
			target.payload = {
				name = name,
				stainMatMap = design.stainMatMap or "",
				decalMatMap = design.decalMatMap or ""
			}

			if target.reuseExisting and (not preset or AppearanceDesignPresetUtils.findClothesPreset(target.payload, {
				[target.slotId] = preset
			}, true) ~= target.slotId) then
				return nil
			end

			addCosts(costs, Utils.calculateWsStainConsume(target.payload, true, appearance.designList, target.configId))

			target.photoId = Utils.getAppearanceClothesPhotoId(player.uid, target.configId, target.slotId)
		elseif target.category == "hair" then
			target.payload = {}

			local customShow, hairInfo = ownerShow.customShow or {}, ownerShow.hairInfo or {}

			for point = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
				local configId = customShow[point] or customShow[tostring(point)] or 0

				if configId > 0 and not player.appearanceInfo[configId] then
					return nil
				end

				target.payload[point] = {
					configId = configId,
					hairInfo = hairInfo[point] or hairInfo[tostring(point)] or ""
				}
			end

			local saved = preset and #preset.hairInfo > 0

			target.name = saved and preset.customName or ""
			target.displayName = ClientTextUtils.removeRichText(target.name)

			if target.reuseExisting and (not preset or AppearanceDesignPresetUtils.findHairPreset(target.payload, {
				[target.slotId] = preset
			}) ~= target.slotId) then
				return nil
			end

			addCosts(costs, Utils.calculateWsHairConsume(target.payload, player.hairCustom[target.configId]))

			target.photoId = Utils.getAppearanceHairPhotoId(player.uid, target.configId, target.slotId)
		elseif target.category == "face" or target.category == "makeup" then
			local builder = target.category == "face" and FacePresetUtils.buildFaceConfig or FacePresetUtils.buildMakeupSnapshot

			target.payload = builder(avatarConfig)

			if not target.payload then
				return nil
			end

			local category = target.category == "face" and "face" or "makeupCustom"
			local display = FacePresetService.getPresetDisplayData(player, category, target.slotId)

			if display.hasContent then
				target.name, target.displayName = display.rawName, display.name
			else
				target.name = FacePresetService.getPresetName(nil, target.slotId, category)
				target.displayName = target.name
			end

			if target.reuseExisting then
				local isFace = target.category == "face"
				local configField = isFace and "avatarConfig" or "makeupSnapshot"
				local isSameConfig = isFace and FacePresetUtils.isSameBoneConfig or FacePresetUtils.isSameMakeupConfig

				if not preset or not isSameConfig(target.payload, preset[configField]) then
					return nil
				end
			end

			if target.category == "face" then
				local needsPayment = FacePresetUtils.needsBonePayment(player, target.payload, target.slotId)

				if needsPayment == nil then
					return nil
				end

				if needsPayment then
					addCosts(costs, Utils.calculateWsAvatarConfigConsume())
				end
			end

			target.photoId = FacePhotoService.getPhotoId(player, category, target.slotId)
		elseif target.category ~= "photo" then
			return nil
		end

		targets[#targets + 1] = target
	end

	local previewAppearance = Utils.deepCopyTable({
		appearance = previewPlayerData.appearance,
		curShow = previewPlayerData.curShow,
		jewelryLastInfos = previewPlayerData.jewelryLastInfos
	})
	local task = setmetatable({
		stepId = 0,
		player = player,
		source = Utils.deepCopyTable(content),
		targets = targets,
		previewAppearance = previewAppearance,
		costs = costs,
		savedPhotos = {}
	}, SaveTask)

	return task
end

function SaveTask:checkCosts()
	for itemId, count in pairs(self.costs) do
		if count > (ClientUtils.getItemCountById(itemId) or 0) then
			return false
		end
	end

	return true
end

function SaveTask:clearTimers()
	if self.timeout then
		TimerManager.removeTimer(self.timeout)

		self.timeout = nil
	end

	if self.pollTimer then
		TimerManager.removeTimer(self.pollTimer)

		self.pollTimer = nil
	end
end

function SaveTask:releaseSprite()
	if not self.uploading and NotNil(self.sprite) then
		pg.global.mobileCameraMgr:DestroySpriteTexture(self.sprite)

		self.sprite = nil
	end
end

function SaveTask:finish(success, tip)
	if self.finished then
		return
	end

	self.finished = true

	self:clearTimers()

	if self.audit then
		self.audit.cancel()

		self.audit = nil
	end

	self:releaseSprite()

	local pending = self.pendingStudio

	if pending and self.player:getCachedPhotographyStudioContent(pending.uid) == pending.content then
		self.player.contentCache[pending.uid] = pending.previous
	end

	self.pendingStudio = nil

	if self.imageKey and not self.referenceSent then
		ClientUtils.deletePicture(self.imageKey)
	end

	if self.callback then
		self.callback(success, tip)
	end
end

function SaveTask:cancel()
	self.callback = nil

	self:finish(false)
end

function SaveTask:step(callback, tip)
	self:clearTimers()

	self.stepId = self.stepId + 1

	local stepId = self.stepId

	self.timeout = TimerManager.addTimer(30, function()
		self:finish(false, tip)
	end)

	return function(...)
		if self.finished or self.stepId ~= stepId then
			return
		end

		self:clearTimers()

		self.stepId = self.stepId + 1

		if pg.me ~= self.player then
			self:finish(false)

			return
		end

		local ok, err = pcall(callback, ...)

		if not ok then
			logger:error("import preset save callback failed: %s", tostring(err))
			self:finish(false)
		end
	end
end

function SaveTask:waitFor(read, callback, tip)
	local done = self:step(callback, tip)
	local stepId = self.stepId

	local function poll()
		if self.finished or self.stepId ~= stepId then
			return
		end

		if pg.me ~= self.player then
			self:finish(false)

			return
		end

		read(function(ready)
			if self.finished or self.stepId ~= stepId then
				return
			end

			if ready then
				done()
			else
				self.pollTimer = TimerManager.addTimer(0.3, poll)
			end
		end)
	end

	poll()
end

function SaveTask:request(rpc, args, callback)
	args[#args + 1] = self:step(function(success)
		if success ~= true then
			self:finish(false)

			return
		end

		callback()
	end)

	local ok = pcall(self.player.serverMsg, self.player, rpc, unpack(args))

	if not ok then
		self:finish(false)
	end
end

function SaveTask:start(sprite, callback)
	if self.finished then
		if NotNil(sprite) then
			pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
		end

		return
	end

	self.sprite, self.callback = sprite, callback
	self.uploading = true

	local onUploaded = self:step(function(imageKey, success, imgUrl)
		if not success or not imageKey or string.isNilOrEmpty(imgUrl) then
			self:finish(false, "VERIFY_PIC_UPLOAD_FAIL")

			return
		end

		self.imageKey = imageKey

		local onAudit = self:step(function(passed)
			self.audit = nil

			if not passed then
				self:finish(false, "PHOTO_AUDIT_SAVE_REJECTED")

				return
			end

			self:saveNext(1)
		end, "PHOTO_AUDIT_SAVE_REJECTED")

		self.audit = self.player:requestPhotoCoverAudit(Const.PhotoCheckScene.Share, imgUrl, imageKey, onAudit)

		if not self.audit then
			self:finish(false, "PHOTO_AUDIT_SAVE_REJECTED")
		end
	end, "VERIFY_PIC_UPLOAD_FAIL")
	local ok = pcall(self.player.addPhotoImgSprite, self.player, sprite, function(imageKey, success, imgUrl)
		self.uploading = false

		if self.finished then
			self:releaseSprite()

			if success and imageKey then
				ClientUtils.deletePicture(imageKey)
			end

			return
		end

		onUploaded(imageKey, success, imgUrl)
	end)

	if not ok then
		self.uploading = false

		self:finish(false, "VERIFY_PIC_UPLOAD_FAIL")
	end
end

function SaveTask:saveNext(index)
	local target = self.targets[index]

	if not target then
		self:finish(true)

		return
	end

	if target.reuseExisting then
		self:saveNext(index + 1)

		return
	end

	if target.category == "photo" then
		self:saveStudio(target, function()
			self:saveNext(index + 1)
		end)

		return
	end

	local rpc, args

	if target.category == "clothes" then
		rpc, args = "RPC_CS_DesignClothes", {
			target.configId,
			target.slotId,
			target.payload,
			self.imageKey
		}
	elseif target.category == "hair" then
		rpc, args = "RPC_CS_SaveHairCustom", {
			target.configId,
			target.slotId,
			target.payload,
			target.name,
			self.imageKey
		}
	elseif target.category == "face" then
		rpc, args = "RPC_CS_SaveAvatarConfigCustom", {
			target.slotId,
			target.name,
			target.payload
		}
	else
		rpc, args = "RPC_CS_SaveMakeUpCustom", {
			target.slotId,
			{
				schemaVersion = FacePresetUtils.SCHEMA_VERSION,
				makeupSnapshot = target.payload,
				customName = target.name
			}
		}
	end

	if target.category == "clothes" or target.category == "hair" then
		self.referenceSent = true
	end

	self:request(rpc, args, function()
		if target.category == "face" or target.category == "makeup" then
			self.referenceSent = true

			self.player:serverMsg("RPC_CS_UploadAppearancePhoto", target.photoId, self.imageKey)
		end

		self:waitFor(function(done)
			ServiceUtils.kvServiceFind(target.photoId, function(status, response)
				done(status.status and response.value == self.imageKey)
			end)
		end, function()
			self.savedPhotos[target.photoId] = true
			target.item.photoId = target.photoId
			target.item.unlocked, target.item.hasContent = true, true
			target.item.state = 1
			target.item.name = target.displayName

			self:saveNext(index + 1)
		end, "VERIFY_PIC_UPLOAD_FAIL")
	end)
end

function SaveTask:ensureStudio(slotId, callback)
	local studioUid = getStudioUid(self.player, slotId)

	if studioUid then
		callback(studioUid)

		return
	end

	local nextSlot = self.player.currentPhotographyCount + 1

	self.player:serverMsg("RPC_CS_CreatePhotographyStudio")
	self:waitFor(function(done)
		done(getStudioUid(self.player, nextSlot) ~= nil)
	end, function()
		self:ensureStudio(slotId, callback)
	end)
end

function SaveTask:saveStudio(target, callback)
	self:ensureStudio(target.slotId, function(studioUid)
		self.player:fetchStudioContent(studioUid, self:step(function(targetContent, success)
			if not success then
				self:finish(false)

				return
			end

			local content = self:buildStudioContent(targetContent)

			self.pendingStudio = {
				uid = studioUid,
				content = content,
				previous = targetContent
			}

			local onSynced = self:step(function()
				self.pendingStudio = nil

				self:updateStudioCover(studioUid, content.version, function()
					self.savedStudioUid = studioUid
					target.item.studioUid, target.item.coverVersion = studioUid, content.version
					target.item.unlocked, target.item.hasContent = true, true

					callback()
				end)
			end)

			self.player:saveStudioContent(studioUid, content, function(ok)
				if ok == false then
					self:finish(false)
				end
			end, false)
			self.player:waitPhotographyStudioContentSynced(studioUid, content.version, onSynced)
		end))
	end)
end

function SaveTask:buildStudioContent(targetContent)
	local content = PhotographyStudioUtils.filterLockedStudioAssets(self.source, AvatarUtils.isBgUnlocked)
	local owner = Utils.deepCopyTable(ImportUtils.getSourceOwner(content))

	owner.pets = ImportUtils.buildImportedPets(content, self.player)

	local previewAppearance = Utils.deepCopyTable(self.previewAppearance)

	owner.appearance = previewAppearance.appearance
	owner.curShow = previewAppearance.curShow
	owner.jewelryLastInfos = previewAppearance.jewelryLastInfos

	local settings = {
		applyAppearance = true
	}

	for _, target in ipairs(self.targets) do
		if target.category == "face" then
			settings.applyFace = true
		elseif target.category == "makeup" then
			settings.applyMakeup = true
		end
	end

	if owner.playerPoseId and not PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.PlayerPose, owner.playerPoseId) then
		owner.playerPoseId = nil
	end

	if owner.playerExpressionId and not PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.PlayerPose, owner.playerExpressionId) then
		owner.playerExpressionId = nil
	end

	content.players = ImportUtils.buildImportedPlayers(content, targetContent, self.player, owner)

	if type(content.common) ~= "table" then
		content.common = {}
	end

	local appearance = PhotographyStudioUtils.buildStudioPreviewPlayerData(content, nil, settings)

	for key, value in pairs(appearance) do
		owner[key] = value
	end

	content.masterUid = self.player.uid
	content.version = type(targetContent) == "table" and targetContent.version or PhotographyStudioUtils.CONTENT_VERSION
	content.coverImageId = nil
	content.coverVersion = nil

	return PhotographyStudioUtils.serializeJsonSafeTable(content)
end

function SaveTask:updateStudioCover(studioUid, version, callback)
	local imageId = PhotographyStudioUtils.genPhotographyStudioCoverImageId(studioUid)

	self.uploading = true

	local onUploaded = self:step(function(_, success)
		if not success then
			self:finish(false, "VERIFY_PIC_UPLOAD_FAIL")

			return
		end

		PhotographyStudioUtils.invalidatePhotographyStudioCover(studioUid)
		self.player:saveStudioIncrementalContent(studioUid, {
			coverImageId = imageId,
			coverVersion = version
		}, nil, false)
		self:waitFor(function(done)
			self.player:fetchStudioContent(studioUid, function(content, ok)
				done(ok and content and content.coverImageId == imageId and content.coverVersion == version)
			end)
		end, callback, "VERIFY_PIC_UPLOAD_FAIL")
	end, "VERIFY_PIC_UPLOAD_FAIL")
	local ok = pcall(ClientUtils.uploadPicture, imageId, self.sprite, function(...)
		self.uploading = false

		if self.finished then
			self:releaseSprite()

			return
		end

		onUploaded(...)
	end, 90)

	if not ok then
		self.uploading = false

		self:finish(false, "VERIFY_PIC_UPLOAD_FAIL")
	end
end

return PhotographyStudioImportSaveUtils
