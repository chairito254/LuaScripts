-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearancePrivilegePreviewComponent.lua

local PlayableConst = require("Common.Const.PlayableConst")
local Class = require("Core.Framework.Class")
local AvatarPreviewComponent = require("Guis.Panels.CashShop.Component.AvatarPreviewComponent")
local ClientSimpleVirtualPet = require("Entities.ClientSimpleVirtualPet")
local PetData = require("Data.pet_data")
local Const = require("Common.Const.Const")
local EffectConst = require("Const.EffectConst")
local Preview = Class.LightClass("AppearancePrivilegePreviewComponent", AvatarPreviewComponent)

Preview.messages = {}
Preview.PET_ENTITY_ID = "appearance-privilege-preview-pet"

function Preview:onCtor()
	return
end

function Preview:initView()
	self.avatarScene = self.ctrl.avatarScene
	self.curPresetKey = self.ctrl.curPresetKey
	self._lastPlayerPreviewEntityId = self.curPresetKey
	self.playerEntity = self.avatarScene and self.avatarScene:getEntity(self.curPresetKey)
	self._suitPowerPreviewVersion = 0
	self._suitPowerInteractionRotationBlocked = false
end

function Preview:isSceneAlive()
	return self.avatarScene and not self.avatarScene.expire and self.avatarScene.entPool ~= nil
end

function Preview:isCurrentPlayer()
	return self:isSceneAlive() and self.playerEntity and self.avatarScene:getCurEntity() == self.playerEntity
end

function Preview:_getSuitPowerPlayerEntity()
	if self:isSceneAlive() and self.avatarScene:getEntity(self.curPresetKey) == self.playerEntity then
		return self.playerEntity
	end
end

function Preview:discardExpiredScene()
	self._suitPowerPreviewVersion = (self._suitPowerPreviewVersion or 0) + 1
	self._petRequest = nil
	self._showingPet = false
	self._suitPowerInteractionRotationBlocked = false
	self._suitPowerPendingInteraction = nil
	self._suitPowerInteractionContext = nil
	self._suitPowerInteractionManager = nil
	self._suitPowerInteractionSession = nil
	self._suitPowerInteractionPetTemplateId = nil
	self._suitPowerEffectEntityId = nil
	self._suitPowerEffectId = nil
	self._suitPowerEffectKey = nil
	self._suitPowerEffectRawKey = nil
	self._suitPowerIdleEntityId = nil
	self.playerEntity = nil
	self.avatarScene = nil
end

function Preview:isShowingPet()
	return self._showingPet == true
end

function Preview:clearSuitPowerPreviewState()
	if not self:isSceneAlive() then
		self:discardExpiredScene()

		return
	end

	if not self:_getSuitPowerPlayerEntity() then
		self._suitPowerInteractionContext = nil
	end

	AvatarPreviewComponent.clearSuitPowerPreviewState(self)

	if self:isShowingPet() then
		self._suitPowerInteractionRotationBlocked = true
	end
end

function Preview:switchToPet(petTemplateId, onLoaded)
	local config = PetData[petTemplateId]

	if not config or not self:isCurrentPlayer() then
		return false
	end

	self:reset()

	local scene = self.avatarScene
	local request = {}

	self._petRequest = request

	local pet = scene:createEntity(Preview.PET_ENTITY_ID, ClientSimpleVirtualPet, {
		templateId = petTemplateId
	})

	pet:setConfigData(config)
	pet.eModel:SetTransformParent(scene.entityRootTransform, false)
	pet:setScaleNumber(config.scale or 1)
	pet:setDisableEffectLod(true)

	pet.eModel.enableCameraHitCheck = false
	self._showingPet = true
	self._suitPowerInteractionRotationBlocked = true

	scene:hideEntityWithId(self.curPresetKey)
	scene:showEntityWithId(Preview.PET_ENTITY_ID)

	local completed = false

	local function ready()
		if self._petRequest ~= request or not self:isCurrentPlayer() then
			return
		end

		scene:runWhenAnimatorReady(pet, function()
			if completed or self._petRequest ~= request or not self:isCurrentPlayer() then
				return
			end

			completed = true

			if onLoaded then
				onLoaded()
			end
		end)
	end

	function pet.modelLoadedCallback()
		pet.modelLoadedCallback = nil

		ready()
	end

	if pet.isModelLoaded then
		ready()
	end

	return true
end

function Preview:switchToPlayer(onLoaded)
	self._petRequest = nil
	self._showingPet = false

	self:clearSuitPowerPreviewState()

	if not self.avatarScene then
		return false
	end

	self.avatarScene:removeEntity(Preview.PET_ENTITY_ID)

	if not self:isCurrentPlayer() then
		return false
	end

	self.avatarScene:showEntityWithId(self.curPresetKey)

	if onLoaded then
		onLoaded()
	end

	return true
end

function Preview:reset()
	self:switchToPlayer()
end

function Preview:previewFashionSwitchEffect(functionData, isPetTarget)
	if not functionData or not self:isCurrentPlayer() then
		return false
	end

	self:clearSuitPowerPreviewState()

	local targetId = isPetTarget and Preview.PET_ENTITY_ID or self.curPresetKey
	local target = self.avatarScene:getEntity(targetId)
	local effectResId = isPetTarget and functionData.petEffId or functionData.roleEffId

	if not target or not target.playEffect or not effectResId or effectResId == "" then
		return false
	end

	local rawKey = self:_getSuitPowerRawEffectResId(effectResId)
	local effectKey = target:getRealEffectKey(effectResId)

	if target.stopEffect then
		target:stopEffect(effectKey, true)

		if rawKey ~= effectKey then
			target:stopEffect(rawKey, true)
		end
	end

	local version = self._suitPowerPreviewVersion
	local extra = {
		loadCallback = function(effect)
			self:onSuitPowerSwitchEffectLoaded(effect, version)
		end
	}
	local effectId = target:playEffect(effectResId, extra)

	if (not effectId or effectId == 0) and target.playEffectRaw then
		effectKey = rawKey
		extra.mountType = EffectConst.MountType.Entity
		effectId = target:playEffectRaw(effectKey, extra)
	end

	if not effectId or effectId == 0 then
		return false
	end

	self._suitPowerEffectEntityId = targetId
	self._suitPowerEffectId = effectId
	self._suitPowerEffectKey = effectKey
	self._suitPowerEffectRawKey = rawKey

	return true
end

function Preview:previewPetIdle(functionData)
	if not functionData or not functionData.petState or functionData.petState == "" or not self:isCurrentPlayer() or not self:isShowingPet() then
		return false
	end

	local pet = self.avatarScene:getEntity(Preview.PET_ENTITY_ID)

	if not pet then
		return false
	end

	local component = Const.COMPONENT_INDEX_CHARACETER_CONTROLLER

	if not pet:hasEModelComponent(component) then
		pet:addEModelComponent(component)
	end

	if not pet:hasEModelComponent(component) then
		return false
	end

	self._suitPowerIdleEntityId = Preview.PET_ENTITY_ID

	local version, request = self._suitPowerPreviewVersion, self._petRequest

	self.avatarScene:runWhenAnimatorReady(pet, function()
		if version ~= self._suitPowerPreviewVersion or request ~= self._petRequest or not self:isCurrentPlayer() then
			return
		end

		local stateKey = PlayableConst[functionData.petState]

		if not stateKey then
			return
		end

		pet.eModel:SetOverrideIdleSpecial(component, stateKey)
		pet:playAnimation(functionData.petState)
	end)

	return true
end

function Preview:onDestroy()
	self:reset()

	self.playerEntity = nil
	self.avatarScene = nil
end

return Preview
