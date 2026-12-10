-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarFacePresetSaving\\AvatarFacePresetSavingCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIView = require("Guis.UIView")
local MessageName = require("Const.MessageName")
local ItemUtils = require("Common.Utils.ItemUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local ClientUtils = require("Utils.ClientUtils")
local TimerManager = require("Core.Timer.TimerManager")
local AppearanceFacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local AppearanceFacePresetPhotoService = require("Guis.Utils.AppearanceFacePresetPhotoService")
local AvatarFacePresetSavingCtrl = Class.LightClass("AvatarFacePresetSavingCtrl", UICtrl)

AvatarFacePresetSavingCtrl.messages = {
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"refreshView",
		true
	}
}

function AvatarFacePresetSavingCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function AvatarFacePresetSavingCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:onBack()
	end

	function self.view.btnSaveUButton.luaClick()
		self:onSave()
	end

	for saveType, button in ipairs({
		self.view.type1Btn,
		self.view.type2Btn
	}) do
		local selectedType = saveType

		function button.luaClick()
			self:selectSaveType(selectedType)
		end

		function button.luaSelectChanged(selected)
			if self.refreshingView then
				return
			end

			if selected then
				self:selectSaveType(selectedType)
			else
				self:refreshView()
			end
		end
	end

	function self.view.listItemsUList.luaRenderItem(button, index, data)
		LuaUIUtils.renderItemWithCountCheck(button, data, function(numText)
			local owned = pg.me and ItemUtils.getItemCountById(pg.me, data.id) or 0

			LuaUIUtils.renderConsumeText(numText, owned, data.num, 1, nil, nil, true)
		end, true)
	end

	function self.view.fullUList.luaRenderItem(button, index, data)
		self:renderSlot(button, data)
	end

	function self.view.fullUList.luaClick(button, data)
		if self.view.fullUList:GetData(button) == data then
			self:onSlotClick(data)
		end
	end
end

function AvatarFacePresetSavingCtrl:onOpen(info)
	self:restoreCamera()
	self:clearSlotPhotos()
	UICtrl.onOpen(self, info)
	self.model:setInfo(info)

	self.closing = false
	self.confirming = false
	self.confirmed = false
	self.pendingAction = nil

	self.view:setTexts(AppearanceFacePresetService.TEXT_KEY)
	self:focusCamera()
	self:refreshView()
end

function AvatarFacePresetSavingCtrl:isCurrent()
	local info = self.model and self.model.info

	return self.view ~= nil and info ~= nil and info.isCurrent ~= nil and info.isCurrent()
end

function AvatarFacePresetSavingCtrl:isBusy()
	return self.closing or self.confirming or self.confirmed or self.pendingAction ~= nil
end

function AvatarFacePresetSavingCtrl:reportError(err)
	local info = self.model and self.model.info

	if info and info.reportError then
		info.reportError(err)
	end
end

function AvatarFacePresetSavingCtrl:selectSaveType(saveType)
	if self:isBusy() or not self:isCurrent() or self.model.showSlots then
		return
	end

	self.model:setSaveType(saveType)
	self:refreshView()
end

function AvatarFacePresetSavingCtrl:refreshView()
	if self.refreshingView or not self:isCurrent() then
		return
	end

	if self.closing or self.confirmed then
		return
	end

	self.refreshingView = true

	self.view:refreshSelection(self.model.saveType, self.model:getConsumeList(), self:isBusy(), self.model.showSlots)

	if self.model.showSlots then
		local slots = self.model:getSlots()
		local token = self:getSlotListToken(slots)

		if token ~= self.slotListToken or not self:syncSlotItems(slots) then
			self.view:refreshSlots(slots)

			self.slotListToken = token
		else
			self:resumeSlotPhotos(slots)
		end
	end

	self.refreshingView = false
end

function AvatarFacePresetSavingCtrl:getSlotListToken(slots)
	local parts = {
		tostring(slots.used or 0),
		tostring(slots.total or 0)
	}

	for _, item in ipairs(slots.items or {}) do
		parts[#parts + 1] = string.format("%s#%s#%s#%s#%s#%s#%s", item.category or "", item.slotId or "", item.state or "", item.hasContent and 1 or 0, item.name or "", item.costItemId or "", item.costNum or "")
	end

	return table.concat(parts, "|")
end

function AvatarFacePresetSavingCtrl:syncSlotItems(slots)
	local list = self.view and self.view.fullUList
	local items = slots.items or {}

	if not list or list:TryGetChildAt(#items) then
		return false
	end

	local busy = self:isBusy()

	for index, data in ipairs(items) do
		local ok, button = list:TryGetChildAt(index - 1)

		if not ok or not NotNil(button) then
			return false
		end

		button:SetSelected(data.isSelected == true)

		button.interactable = not busy
	end

	return true
end

function AvatarFacePresetSavingCtrl:resumeSlotPhotos(slots)
	for _, data in ipairs(slots.items or {}) do
		if data.hasContent then
			local photoId = AppearanceFacePresetPhotoService.getPhotoId(pg.me, data.category, data.slotId)
			local cached = photoId and self.slotPhotoCache and self.slotPhotoCache[photoId]
			local pending = photoId and self.slotPhotoPending and self.slotPhotoPending[photoId]
			local target = photoId and self.slotPhotoTargets and self.slotPhotoTargets[photoId]

			if photoId and not pending and (not cached or not NotNil(cached)) and target and NotNil(target.button) and self.view.fullUList:GetData(target.button) == target.data then
				self:loadSlotPhoto(photoId)
			end
		end
	end
end

function AvatarFacePresetSavingCtrl:onBack()
	if self:isBusy() then
		return
	end

	if self.model.showSlots and self.model.info.allowTypeSelection then
		self.model.showSlots = false

		self.model:clearSelectedSlot()
		self:refreshView()

		return
	end

	self:closePanel()
end

function AvatarFacePresetSavingCtrl:onSave()
	if self:isBusy() then
		return
	end

	if not self:isCurrent() then
		self:reportError("invalid_preset_context")

		return
	end

	if self.model.showSlots then
		local current = self.model:getSelectedSlot()

		if not current then
			return
		end

		local prepared, err = self.model:prepareSlot(current.slotId)

		if not prepared then
			self:reportError(err or "invalid_preset_context")
			self:refreshView()

			return
		end

		self:confirmWithCosts(prepared)

		return
	end

	if self.model:getSlots().full then
		self.model.showSlots = true

		self.model:clearSelectedSlot()
		self:refreshView()

		return
	end

	local displayedCosts = {}

	for _, consume in ipairs(self.model:getConsumeList()) do
		displayedCosts[consume.id] = consume.num
	end

	local prepared, err = self.model:getPrepared()

	if not prepared then
		if err == "no_empty_slot" then
			self.model.showSlots = true

			self.model:clearSelectedSlot()
			self:refreshView()
		else
			self:reportError(err or "invalid_preset_context")
		end

		return
	end

	for itemId, count in pairs(prepared.costs or {}) do
		if count > (displayedCosts[itemId] or 0) then
			self:confirmWithCosts(prepared)

			return
		end
	end

	self:confirmPrepared(prepared)
end

function AvatarFacePresetSavingCtrl:validatePrepared(prepared)
	if not self:isCurrent() or not prepared or pg.me ~= prepared.player or prepared.saveType ~= self.model.saveType then
		return false, "invalid_preset_context"
	end

	for itemId, count in pairs(prepared.costs or {}) do
		if count > (ItemUtils.getItemCountById(pg.me, itemId) or 0) then
			return false, "insufficient_items"
		end
	end

	return true
end

function AvatarFacePresetSavingCtrl:confirmPrepared(prepared)
	if self:isBusy() then
		return
	end

	local valid, err = self:validatePrepared(prepared)

	if not valid then
		self:refreshView()
		self:reportError(err)

		return
	end

	local info = self.model.info

	if not info.confirm then
		self:reportError("invalid_preset_context")

		return
	end

	self.confirming = true

	local accepted = info.confirm(prepared)

	if not self.model or self.model.info ~= info then
		return
	end

	self.confirming = false

	if accepted ~= true then
		self:refreshView()

		return
	end

	self.confirmed = true

	self:closePanel()
end

function AvatarFacePresetSavingCtrl:isActionCurrent(action)
	return self.pendingAction == action and not self.closing and not self.confirmed and self:isCurrent() and self.model.info == action.info and self.model.saveType == action.saveType and pg.me == action.player
end

function AvatarFacePresetSavingCtrl:openActionConfirm(options, onConfirm)
	local action = {
		phase = "confirm",
		info = self.model.info,
		saveType = self.model.saveType,
		player = pg.me
	}

	self.pendingAction = action

	self:refreshView()

	local function cancel()
		if not self:isActionCurrent(action) or action.phase ~= "confirm" then
			return
		end

		self.pendingAction = nil

		self:refreshView()
	end

	function options.confirmCb()
		if not self:isActionCurrent(action) or action.phase ~= "confirm" then
			return
		end

		action.phase = "accepted"

		onConfirm(action)
	end

	options.cancelCb = cancel

	pg.global.ui.commonUseConfirm:open(options, nil, function()
		TimerManager.addNextFrameCb(cancel)
	end)
end

function AvatarFacePresetSavingCtrl:onSlotClick(data)
	if self:isBusy() or not self:isCurrent() or not self.model.showSlots or not data then
		return
	end

	local current

	for _, slot in ipairs(self.model:getSlots().items) do
		if slot.slotId == data.slotId and slot.category == data.category then
			current = slot

			break
		end
	end

	if not current then
		self:refreshView()

		return
	end

	if not current.unlocked then
		self:confirmUnlockSlot(current)

		return
	end

	self.model:selectSlot(current.slotId)
	self:refreshView()
end

function AvatarFacePresetSavingCtrl:confirmWithCosts(prepared)
	if self:isBusy() then
		return
	end

	local valid, validationError = self:validatePrepared(prepared)

	if not valid then
		self:reportError(validationError)
		self:refreshView()

		return
	end

	local consumes = {}

	for itemId, count in pairs(prepared.costs or {}) do
		if count > 0 then
			consumes[#consumes + 1] = {
				itemId,
				count
			}
		end
	end

	if #consumes == 0 then
		self:confirmPrepared(prepared)

		return
	end

	table.sort(consumes, function(left, right)
		return left[1] < right[1]
	end)
	self:openActionConfirm({
		title = pg.getGameString("SAVE_PRESET"),
		tipTop = pg.getGameString("UNLOCK_DESC"),
		data = consumes
	}, function()
		self.pendingAction = nil

		self:confirmPrepared(prepared)
	end)
end

function AvatarFacePresetSavingCtrl:confirmUnlockSlot(data)
	local keys = AppearanceFacePresetService.TEXT_KEY
	local costText = LuaUIUtils.getItemCountConsumeShowText(data.costItemId, data.costNum, true)

	self:openActionConfirm({
		type = 4,
		title = pg.getGameString(keys.UNLOCK_TITLE),
		tipTop = string.format(pg.getGameString(keys.UNLOCK_DESC), costText),
		data = {
			{
				data.costItemId,
				data.costNum
			}
		}
	}, function(action)
		action.phase = "unlocking"

		local function complete(success, err)
			if not self:isActionCurrent(action) then
				return
			end

			self.pendingAction = nil

			self:refreshView()

			if not success then
				self:reportError(err or "unlock_failed")
			end
		end

		local started, err = AppearanceFacePresetService.unlockPresetSlot(action.player, action.saveType, data.slotId, data.costItemId, data.costNum, complete)

		if started == false then
			complete(false, err)
		end
	end)
end

function AvatarFacePresetSavingCtrl:renderSlot(button, data)
	local refs = button:GetComponent("ObjectReference")
	local photo = refs:GetRefValue("imgPhotoUImage")
	local keys = AppearanceFacePresetService.TEXT_KEY

	button:TryChangePage("State", data.state)

	button.isSelected = data.isSelected == true
	button.interactable = not self:isBusy()

	ClientTextUtils.setText(refs:GetRefValue("txtNameUSDFText"), data.name or "")
	ClientTextUtils.setText(refs:GetRefValue("txtNullUSDFText"), data.name or "")
	ClientTextUtils.setText(refs:GetRefValue("textUSDFText"), pg.getGameString(keys.SLOT_UNLOCK))
	ClientTextUtils.setText(refs:GetRefValue("textMoneyUSDFText"), data.costNum or "")

	refs:GetRefValue("moneyIconUImage").url = data.costItemId and LuaUIUtils.getIconByItemId(data.costItemId) or nil

	local photoId = data.hasContent and AppearanceFacePresetPhotoService.getPhotoId(pg.me, data.category, data.slotId) or nil
	local cached = photoId and self.slotPhotoCache and self.slotPhotoCache[photoId] or nil

	if cached and NotNil(cached) then
		photo.sprite = cached

		self:trackSlotPhotoTarget(photoId, button, data, photo)

		return
	end

	photo.sprite = nil
	photo.url = AppearanceFacePresetService.getPresetDefaultIcon(data.category, data.slotId, data.hasContent and data.unlocked)

	if not photoId then
		return
	end

	self:trackSlotPhotoTarget(photoId, button, data, photo)

	if not self.slotPhotoPending or not self.slotPhotoPending[photoId] then
		self:loadSlotPhoto(photoId)
	end
end

function AvatarFacePresetSavingCtrl:trackSlotPhotoTarget(photoId, button, data, image)
	self.slotPhotoTargets = self.slotPhotoTargets or {}
	self.slotPhotoTargets[photoId] = {
		button = button,
		data = data,
		image = image
	}
	self.slotPhotoImages = self.slotPhotoImages or {}

	for _, existing in ipairs(self.slotPhotoImages) do
		if existing == image then
			return
		end
	end

	self.slotPhotoImages[#self.slotPhotoImages + 1] = image
end

function AvatarFacePresetSavingCtrl:isSlotPhotoTargetCurrent(photoId)
	local target = self.slotPhotoTargets and self.slotPhotoTargets[photoId]

	if not target or not self:isCurrent() or self.closing then
		return false
	end

	if not NotNil(target.image) or not NotNil(target.button) or not target.data then
		return false
	end

	if self.view.fullUList:GetData(target.button) ~= target.data then
		return false
	end

	local currentId = target.data.hasContent and AppearanceFacePresetPhotoService.getPhotoId(pg.me, target.data.category, target.data.slotId)

	return currentId == photoId
end

function AvatarFacePresetSavingCtrl:clearSlotPhotos(keepDisplayedUntilViewDestroyed)
	self.slotPhotoGeneration = (self.slotPhotoGeneration or 0) + 1
	self.slotListToken = nil
	self.slotPhotoPending = {}
	self.slotPhotoTargets = {}

	if not keepDisplayedUntilViewDestroyed then
		for _, image in ipairs(self.slotPhotoImages or {}) do
			if NotNil(image) then
				image.sprite = nil
			end
		end
	end

	local sprites = self.slotPhotoCache or {}

	local function destroySprites()
		for _, sprite in pairs(sprites) do
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end
		end
	end

	if keepDisplayedUntilViewDestroyed then
		TimerManager.addSpecificFrameCb(UIView.DESTROY_DELAY_FRAME + 1, false, destroySprites)
	else
		destroySprites()
	end

	self.slotPhotoImages = {}
	self.slotPhotoCache = {}
end

function AvatarFacePresetSavingCtrl:loadSlotPhoto(photoId)
	self.slotPhotoPending = self.slotPhotoPending or {}
	self.slotPhotoCache = self.slotPhotoCache or {}

	local cached = self.slotPhotoCache[photoId]

	if self.slotPhotoPending[photoId] or cached and NotNil(cached) then
		return
	end

	self.slotPhotoPending[photoId] = true

	local generation = self.slotPhotoGeneration or 0

	local function isCurrentGeneration()
		return (self.slotPhotoGeneration or 0) == generation
	end

	ServiceUtils.kvServiceFind(photoId, function(status, response)
		if not isCurrentGeneration() then
			return
		end

		if not status or not status.status or not response or not response.value or response.value == "" then
			self.slotPhotoPending[photoId] = nil

			return
		end

		ClientUtils.pullPicture(response.value, function(_, sprite)
			if self.slotPhotoPending and isCurrentGeneration() then
				self.slotPhotoPending[photoId] = nil
			end

			if not isCurrentGeneration() or not NotNil(sprite) then
				if NotNil(sprite) then
					pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
				end

				return
			end

			self.slotPhotoCache[photoId] = sprite

			if not self:isSlotPhotoTargetCurrent(photoId) then
				return
			end

			local image = self.slotPhotoTargets[photoId].image

			image.url = nil
			image.sprite = sprite
		end)
	end)
end

function AvatarFacePresetSavingCtrl:focusCamera()
	if self.cameraSnapshot or self.closing or not self:isCurrent() then
		return
	end

	local info = self.model.info
	local scene, entity = info.avatarScene, info.entity

	if not scene or scene.expire or scene:getCurEntity() ~= entity then
		return
	end

	self.cameraSnapshot = {
		info = info,
		scene = scene,
		entity = entity,
		cameraMode = scene.curCameraMode,
		state = scene:getCameraState(),
		rotation = scene:getEntityRotY(scene:getCurEntityId()),
		entityId = scene:getCurEntityId()
	}

	scene:setCurEntityRot(0, 0.5)
	scene:setAvatarCameraModeCloseHead()
end

function AvatarFacePresetSavingCtrl:restoreCamera(smooth, callback)
	local restoreTweenId = LuaUIUtils.TweenId("facePresetCameraRestore")

	if self.cameraRestoreTarget then
		DoTweenAnimMgr.Kill(self.cameraRestoreTarget, restoreTweenId)

		self.cameraRestoreTarget = nil
	end

	local snapshot = self.cameraSnapshot

	if not snapshot then
		if callback then
			callback()
		end

		return
	end

	local info = self.model and self.model.info
	local scene = snapshot.scene

	local function isCurrent()
		return self.cameraSnapshot == snapshot and self.model and self.model.info == info and info == snapshot.info and info.isCurrent and info.isCurrent() and info.avatarScene == scene and not scene.expire and scene:getCurEntity() == snapshot.entity and scene.curCameraMode == snapshot.cameraMode
	end

	local function finish()
		if self.cameraSnapshot ~= snapshot then
			return
		end

		if isCurrent() then
			if snapshot.state then
				scene:applyCameraState(snapshot.state)
			end

			if snapshot.rotation ~= nil then
				scene:setEntityRot(snapshot.entityId, snapshot.rotation)
			end
		end

		self.cameraSnapshot = nil
		self.cameraRestoreTarget = nil

		if callback then
			callback()
		end
	end

	if not isCurrent() then
		finish()

		return
	end

	if snapshot.entity.actorId then
		DoTweenAnimMgr.Kill(snapshot.entity.actorId, LuaUIUtils.TweenId("entityRotationTween"))
	end

	if scene.camera then
		DoTweenAnimMgr.Kill(scene.camera.gameObject, LuaUIUtils.TweenId("armLenTween"))
	end

	local fromState = smooth and snapshot.state and scene:getCameraState()

	if not fromState or not scene.camera then
		finish()

		return
	end

	local fromRotation = scene:getEntityRotY(snapshot.entityId)
	local duration = math.max(scene.cameraDuration or 1, 0.5)

	self.cameraRestoreTarget = scene.camera.gameObject

	DoTweenAnimMgr.DoFloat(self.cameraRestoreTarget, 0, 1, restoreTweenId, duration, 0, CS.DG.Tweening.Ease.__CastFrom(1), function()
		return
	end, function(progress)
		if not isCurrent() then
			return
		end

		local state = {}

		for key, target in pairs(snapshot.state) do
			local from = fromState[key]

			if type(from) == "number" and type(target) == "number" then
				local delta = target - from

				if key == "dirX" or key == "dirY" or key == "dirZ" then
					delta = (delta + 180) % 360 - 180
				end

				state[key] = from + delta * progress
			else
				state[key] = target
			end
		end

		scene:applyCameraState(state)

		if fromRotation ~= nil and snapshot.rotation ~= nil then
			local delta = (snapshot.rotation - fromRotation + 180) % 360 - 180

			scene:setEntityRot(snapshot.entityId, fromRotation + delta * math.min(progress * duration / 0.5, 1))
		end
	end, finish, false)
end

function AvatarFacePresetSavingCtrl:closePanel()
	if self.closing or self.confirming or self.pendingAction then
		return
	end

	self.closing = true

	self:restoreCamera(false, function()
		self:close()
	end)
end

function AvatarFacePresetSavingCtrl:onShow()
	self:focusCamera()
	self:refreshView()
end

function AvatarFacePresetSavingCtrl:onHide()
	if not self.closing then
		self:clearSlotPhotos()
	end

	local interruptedReturn = self.cameraRestoreTarget ~= nil

	self:restoreCamera()

	if interruptedReturn then
		self.closing = false
	end
end

function AvatarFacePresetSavingCtrl:onVisibleChange(visible)
	if visible then
		self:focusCamera()
		self:refreshView()
	end
end

function AvatarFacePresetSavingCtrl:onDestroy()
	self.pendingAction = nil

	self:clearSlotPhotos(true)
	self:restoreCamera()

	if self.view then
		self.view:clearListeners()
	end

	if self.model then
		self.model:clear()
	end

	UICtrl.onDestroy(self)
end

return AvatarFacePresetSavingCtrl
