-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Utils\\AppearanceFacePresetPhotoService.lua

local TimerManager = require("Core.Timer.TimerManager")
local Utils = require("Common.Utils.Utils")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local ClientUtils = require("Utils.ClientUtils")
local UIConst = require("Const.UIConst")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local AppearanceFacePresetPhotoService = {}
local activeCapture
local publishByPhotoId = {}

function AppearanceFacePresetPhotoService.getPhotoId(player, category, slotId)
	if not player or not player.uid or type(player.body) ~= "number" or player.body <= 0 or type(slotId) ~= "number" or slotId < 1 or slotId % 1 ~= 0 then
		return nil
	end

	local custom = category == "face" and "avatarConfigCustom" or category == "makeupCustom" and "makeUpCustom"

	return custom and Utils.getAppearanceCustomPhotoId(player.uid, custom, slotId, player.body) or nil
end

local function destroySprite(sprite)
	if NotNil(sprite) then
		pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
	end
end

local function deleteUnreferencedPhoto(handle)
	if handle.imageKey and not handle.referenceSent and not handle.imageDeleted then
		handle.imageDeleted = true

		ClientUtils.deletePicture(handle.imageKey)
	end
end

local function clearTimer(handle, key)
	if handle[key] then
		TimerManager.removeTimer(handle[key])

		handle[key] = nil
	end
end

local function captureIsCurrent(handle)
	return not handle.cancelled and pg.me and handle.body == pg.me.body and handle.ctrl.avatarScene == handle.scene and not handle.scene.expire and handle.scene:getCurEntity() == handle.entity and handle.isCurrent()
end

local function restoreCapture(handle)
	if handle.restored then
		return
	end

	handle.restored = true

	clearTimer(handle, "captureTimer")
	clearTimer(handle, "captureTimeout")

	if activeCapture == handle then
		activeCapture = nil

		pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.PRESET_SNAPSHOT)
		pg.game.input:setEnabledViewCtrl(true, ClientConst.ViewControl.PRESET_SNAPSHOT)

		local sameOwner = handle.ctrl.view == handle.view and handle.ctrl.openData == handle.openData and handle.ctrl._appearancePresetSession == handle.sourceSession

		if sameOwner and handle.ctrl.avatarScene == handle.scene and not handle.scene.expire and handle.scene:getCurEntity() == handle.entity then
			if handle.cameraState then
				handle.scene:applyCameraState(handle.cameraState)
			end

			if handle.rotation ~= nil then
				handle.scene:setEntityRot(handle.entityId, handle.rotation)
			end
		end
	end
end

function AppearanceFacePresetPhotoService.cancel(handle)
	if not handle or handle.cancelled then
		return
	end

	restoreCapture(handle)

	handle.cancelled = true

	clearTimer(handle, "verifyTimer")
	clearTimer(handle, "publishTimeout")

	if handle.photoId and publishByPhotoId[handle.photoId] == handle then
		publishByPhotoId[handle.photoId] = nil
	end

	if not handle.uploading then
		destroySprite(handle.sprite)

		handle.sprite = nil
	end

	deleteUnreferencedPhoto(handle)
end

function AppearanceFacePresetPhotoService.capture(ctrl, isCurrent, callback)
	local scene = ctrl and ctrl.avatarScene
	local entity = scene and scene:getCurEntity()

	if not entity or scene.expire or not scene.curCameraMode or not isCurrent or not isCurrent() then
		if callback then
			callback(nil, "avatar_not_ready")
		end

		return nil
	end

	if activeCapture then
		if callback then
			callback(nil, "photo_busy")
		end

		return nil
	end

	local handle = {
		ctrl = ctrl,
		scene = scene,
		entity = entity,
		entityId = scene:getCurEntityId(),
		isCurrent = isCurrent,
		view = ctrl.view,
		openData = ctrl.openData,
		sourceSession = ctrl._appearancePresetSession,
		body = pg.me and pg.me.body
	}

	handle.cameraState = scene:getCameraState()
	handle.rotation = scene:getEntityRotY(handle.entityId)
	activeCapture = handle

	local function finish(sprite, err)
		if handle.captureFinished then
			destroySprite(sprite)

			return
		end

		handle.captureFinished = true

		local current = captureIsCurrent(handle)

		restoreCapture(handle)

		if not current or not captureIsCurrent(handle) then
			destroySprite(sprite)

			if not handle.cancelled and callback then
				callback(nil, "session_expired")
			end

			return
		end

		handle.sprite = sprite

		if callback then
			callback(sprite and handle or nil, err)
		end
	end

	pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.PRESET_SNAPSHOT)
	pg.game.input:setEnabledViewCtrl(false, ClientConst.ViewControl.PRESET_SNAPSHOT)
	scene:setCurEntityRot(0, 0.5)
	scene:setAvatarCameraModeCloseHead()

	handle.captureTimeout = TimerManager.addTimer(10, function()
		finish(nil, "capture_timeout")
	end)

	local function captureReady()
		if not captureIsCurrent(handle) then
			finish(nil, "session_expired")

			return
		end

		local modelView = entity.eModel and entity.eModel.modelModelView

		if not modelView or not modelView.firstLoaded then
			handle.captureTimer = TimerManager.addTimer(0.1, captureReady)

			return
		end

		local side = math.min(Screen.width, Screen.height)
		local size = Vector2.New(side, side)
		local position = Vector2.New((Screen.width - side) / 2, (Screen.height - side) / 2)
		local ok = pcall(function()
			pg.global.mobileCameraMgr:CaptureScreenDelaySave(function(sprite)
				if not NotNil(sprite) then
					finish(nil, "capture_failed")

					return
				end

				if handle.captureFinished or not captureIsCurrent(handle) then
					destroySprite(sprite)
					finish(nil, "session_expired")

					return
				end

				local copyOk, copy = pcall(function()
					local texture = sprite.texture

					return pg.global.mobileCameraMgr:GetSpriteCover(sprite, texture.width, texture.height)
				end)

				destroySprite(sprite)

				if not copyOk or not NotNil(copy) then
					finish(nil, "capture_copy_failed")

					return
				end

				finish(copy, nil)
			end, position, size, 3, false, true)
		end)

		if not ok then
			finish(nil, "capture_failed")
		end
	end

	handle.captureTimer = TimerManager.addTimer(math.max(scene.cameraDuration or 1, 0.5), captureReady)

	return handle
end

local function getSavedValue(player, info)
	local presets = player[info.category == "face" and "avatarConfigCustom" or "makeUpCustom"]
	local preset = presets and presets[info.slotId]

	if not preset then
		return nil
	end

	return info.category == "face" and preset.avatarConfig or preset.makeupSnapshot
end

function AppearanceFacePresetPhotoService.publish(handle, player, savedInfo, callback)
	local photoId = savedInfo and AppearanceFacePresetPhotoService.getPhotoId(player, savedInfo.category, savedInfo.slotId)

	if not handle or handle.cancelled or not NotNil(handle.sprite) or not photoId or player ~= pg.me or handle.body ~= player.body then
		if handle then
			AppearanceFacePresetPhotoService.cancel(handle)
		end

		if callback then
			callback(false, "photo_not_ready")
		end

		return false, "photo_not_ready"
	end

	if handle.publishing then
		return false, "photo_busy"
	end

	handle.publishing = true
	handle.photoId = photoId
	handle.savedValue = getSavedValue(player, savedInfo)
	publishByPhotoId[photoId] = handle

	local function isCurrent()
		return captureIsCurrent(handle) and player == pg.me and publishByPhotoId[photoId] == handle and handle.savedValue == getSavedValue(player, savedInfo)
	end

	local function finish(success, err)
		if handle.publishFinished then
			return
		end

		handle.publishFinished = true

		clearTimer(handle, "verifyTimer")
		clearTimer(handle, "publishTimeout")

		if not handle.uploading then
			destroySprite(handle.sprite)

			handle.sprite = nil
		end

		if publishByPhotoId[photoId] == handle then
			publishByPhotoId[photoId] = nil
		end

		if not success then
			deleteUnreferencedPhoto(handle)
		end

		if not handle.cancelled and callback then
			callback(success, err)
		end
	end

	local function verify(attempt)
		if not isCurrent() then
			finish(false, "session_expired")

			return
		end

		ServiceUtils.kvServiceFind(photoId, function(status, response)
			if handle.publishFinished then
				return
			end

			if not isCurrent() then
				finish(false, "session_expired")

				return
			end

			if status and status.status and response and response.value == handle.imageKey then
				finish(true)
			elseif attempt < 5 then
				handle.verifyTimer = TimerManager.addTimer(0.3, function()
					verify(attempt + 1)
				end)
			else
				finish(false, "photo_reference_failed")
			end
		end)
	end

	handle.publishTimeout = TimerManager.addTimer(45, function()
		finish(false, "photo_upload_timeout")
	end)
	handle.uploading = true

	player:addPhotoImgSprite(handle.sprite, function(imageKey, success, imgUrl)
		handle.uploading = false

		destroySprite(handle.sprite)

		handle.sprite = nil

		if handle.publishFinished or not isCurrent() then
			if success and imageKey then
				ClientUtils.deletePicture(imageKey)
			end

			finish(false, "session_expired")

			return
		end

		if not success or not imageKey or not imgUrl then
			finish(false, "photo_upload_failed")

			return
		end

		handle.imageKey = imageKey

		Utils.checkPhoto(Const.PhotoCheckScene.Share, imgUrl, function(passed)
			if handle.publishFinished then
				return
			end

			if not isCurrent() then
				finish(false, "session_expired")

				return
			end

			if not passed then
				finish(false, "photo_check_failed")

				return
			end

			local sent = pcall(function()
				player:serverMsg("RPC_CS_UploadAppearancePhoto", photoId, imageKey)
			end)

			if not sent then
				finish(false, "photo_reference_failed")

				return
			end

			handle.referenceSent = true

			verify(0)
		end, imageKey)
	end)

	return true
end

return AppearanceFacePresetPhotoService
