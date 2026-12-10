-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientColdWindRecipientComponent.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local ConflictTypes = require("Common.ConflictTypes")
local Utils = require("Common.Utils.Utils")
local ClientColdWindRecipientComponent = Class.Component("ClientColdWindRecipientComponent")

local function toWindVector(value)
	if value == nil then
		return
	end

	if not Utils.isTable(value) then
		return value
	end

	return Vector3(value[1] or value.x or 0, value[2] or value.y or 0, value[3] or value.z or 0)
end

function ClientColdWindRecipientComponent:ctor()
	self._coldWindContext = nil
	self._coldWindEffectApplied = false
	self._coldWindEffectModel = nil
	self._coldWindEffectContext = nil
	self._coldWindShelterSources = {}
	self._coldWindRegisteredSettlementOwner = nil
	self._coldWindRecipientDestroyed = false
	self._coldWindRecipientLeavingSpace = false
	self._coldWindVisualEffectKeys = {}
	self._coldWindDetectionReported = false
end

function ClientColdWindRecipientComponent:EVENT_AddEComponent()
	self:_clearColdWindEffect()
	self:addEModelComponent(Const.COMPONENT_COLD_WIND_EFFECT)
	self:addEModelComponent(Const.COMPONENT_COLD_WIND_AREA_DETECTOR)
	self:refreshColdWindRecipient()
end

function ClientColdWindRecipientComponent:applyColdWindContext(context)
	if self._coldWindRecipientDestroyed or self._coldWindRecipientLeavingSpace or self.destroyed then
		return
	end

	local oldContext = self._coldWindContext

	self._coldWindContext = context
	self._coldWindDetectionReported = true

	self:refreshColdWindRecipient()

	if oldContext ~= nil and self == pg.pawn and pg.me ~= nil and not pg.me.destroyed and (context == nil or context.areaKey ~= oldContext.areaKey) then
		pg.me:serverMsg("RPC_CS_NotifyColdWindAreaExit", oldContext.sandboxId, oldContext.levelItemId)
	end
end

function ClientColdWindRecipientComponent:getColdWindContext()
	return self._coldWindContext
end

function ClientColdWindRecipientComponent:hasColdWindDetectionReported()
	return self._coldWindDetectionReported == true
end

function ClientColdWindRecipientComponent:isColdWindExposed()
	local context = self._coldWindContext

	if self._coldWindRecipientDestroyed or self._coldWindRecipientLeavingSpace or self.destroyed or context == nil or not context.active or not self.isMainAuthority then
		return false
	end

	if Utils.isPet(self) and (self ~= pg.pawn or self.master ~= pg.me) then
		return false
	end

	return Utils.isPlayer(self) or Utils.isPet(self) or Utils.isPuppet(self)
end

function ClientColdWindRecipientComponent:canApplyColdWindForce()
	return self:isColdWindExposed() and not self:isColdWindShelterImmune() and self:checkStatus_check(ConflictTypes.CT_COLD_WIND_FORCE, false)
end

function ClientColdWindRecipientComponent:setColdWindShelterImmune(sourceId, enabled)
	if sourceId == nil or self._coldWindRecipientDestroyed then
		return
	end

	self._coldWindShelterSources[sourceId] = enabled == true and true or nil

	self:refreshColdWindRecipient()
	self:_refreshColdWindVisualEffectOwner()
end

function ClientColdWindRecipientComponent:isColdWindShelterImmune()
	return next(self._coldWindShelterSources) ~= nil
end

function ClientColdWindRecipientComponent:tryGetColdWindTemperature()
	if self.eModel == nil then
		return false
	end

	local success, temperature = self.eModel:TryGetColdWindTemperature(Const.COMPONENT_COLD_WIND_EFFECT)

	if not success then
		return false
	end

	return true, temperature
end

function ClientColdWindRecipientComponent:_submitColdWindEffect()
	local context, model = self._coldWindContext, self.eModel

	if model == nil or context == nil then
		return
	end

	if self._coldWindEffectApplied and self._coldWindEffectModel == model and self._coldWindEffectContext == context then
		return
	end

	self:_clearColdWindEffect()

	local config = context.config
	local direction = config and toWindVector(config.windDirection)

	if direction == nil then
		return
	end

	model:SetColdWindEffect(Const.COMPONENT_COLD_WIND_EFFECT, direction, config.windForce, config.fixedTemperature, config.heatRadiationRate)

	self._coldWindEffectApplied = true
	self._coldWindEffectModel = model
	self._coldWindEffectContext = context
end

function ClientColdWindRecipientComponent:_clearColdWindEffect()
	local model, applied = self._coldWindEffectModel, self._coldWindEffectApplied

	self._coldWindEffectApplied = false
	self._coldWindEffectModel = nil
	self._coldWindEffectContext = nil

	if applied and model ~= nil then
		model:ClearColdWindEffect(Const.COMPONENT_COLD_WIND_EFFECT)
	end
end

function ClientColdWindRecipientComponent:_getColdWindExposureEntity()
	local pawn = pg.pawn

	if pawn ~= nil and pawn ~= self and not pawn.destroyed and Utils.getMasterPlayer(pawn) == self and type(pawn.isColdWindShelterImmune) == "function" then
		return pawn
	end

	return self
end

function ClientColdWindRecipientComponent:isColdWindVisualActive()
	local context = self._coldWindContext

	return context ~= nil and (context.active == true or context.visualActive == true)
end

function ClientColdWindRecipientComponent:_canPlayColdWindVisualEffect()
	local context = self._coldWindContext

	return not self._coldWindRecipientDestroyed and not self._coldWindRecipientLeavingSpace and not self.destroyed and self == pg.pawn and context ~= nil and context.config ~= nil
end

function ClientColdWindRecipientComponent:_isColdWindVisualSlotActive(slot)
	local context = self._coldWindContext

	if context == nil then
		return false
	end

	if slot == "screen" then
		return context.active == true
	end

	return self:isColdWindVisualActive()
end

function ClientColdWindRecipientComponent:_shouldHardStopColdWindVisualEffect(slot)
	return slot == "screen" or self.destroyed or self._coldWindRecipientDestroyed or self._coldWindRecipientLeavingSpace
end

function ClientColdWindRecipientComponent:_setColdWindVisualEffect(slot, effectKey, vanishTime)
	if type(effectKey) ~= "string" or effectKey == "" then
		effectKey = nil
	end

	local currentKey = self._coldWindVisualEffectKeys[slot]

	if currentKey == effectKey then
		return
	end

	if currentKey ~= nil then
		self:stopEffect(currentKey, self:_shouldHardStopColdWindVisualEffect(slot))
	end

	self._coldWindVisualEffectKeys[slot] = nil

	if effectKey ~= nil then
		local extInfo = {
			duration = -1
		}

		if type(vanishTime) == "number" and vanishTime > 0 then
			extInfo.vanishTime = vanishTime
		end

		if slot == "player" then
			local config = self._coldWindContext and self._coldWindContext.config
			local direction = config and toWindVector(config.windDirection)

			if direction ~= nil and Vector3.Magnitude(direction) > 0 then
				extInfo.rotation = Quaternion.LookRotation(direction, Vector3.up):ToEulerAngles()
			end
		end

		local effectId = self:playEffect(effectKey, extInfo)

		if effectId ~= nil and effectId ~= 0 then
			self._coldWindVisualEffectKeys[slot] = effectKey
		end
	end
end

function ClientColdWindRecipientComponent:refreshColdWindVisualEffects()
	local playerEffectKey, screenEffectKey, playerVanishTime
	local canPlay = self:_canPlayColdWindVisualEffect()

	if canPlay then
		local config = self._coldWindContext.config

		if self:_isColdWindVisualSlotActive("player") then
			playerEffectKey = config.playerWindEffectKey
			playerVanishTime = config.playerWindEffectVanishTime
		end

		if self:_isColdWindVisualSlotActive("screen") and not self:_getColdWindExposureEntity():isColdWindShelterImmune() then
			screenEffectKey = config.screenWindEffectKey
		end
	end

	self:_setColdWindVisualEffect("player", playerEffectKey, playerVanishTime)
	self:_setColdWindVisualEffect("screen", screenEffectKey)
end

function ClientColdWindRecipientComponent:_refreshColdWindVisualEffectOwner()
	if self ~= pg.pawn or self.destroyed or self._coldWindRecipientDestroyed then
		return
	end

	local player = pg.me

	if player == nil or player == self or player.destroyed then
		return
	end

	if type(player.refreshColdWindVisualEffects) ~= "function" or type(player._getColdWindExposureEntity) ~= "function" then
		return
	end

	if player:_getColdWindExposureEntity() ~= self then
		return
	end

	player:refreshColdWindVisualEffects()
end

function ClientColdWindRecipientComponent:refreshColdWindRecipient()
	if self:isColdWindExposed() then
		self:_submitColdWindEffect()
	else
		self:_clearColdWindEffect()
	end

	local owner = self:getColdWindSettlementOwner()
	local previous = self._coldWindRegisteredSettlementOwner
	local registeredOwner

	if self._coldWindContext ~= nil and not self._coldWindRecipientDestroyed and not self._coldWindRecipientLeavingSpace then
		registeredOwner = owner
	end

	self._coldWindRegisteredSettlementOwner = registeredOwner

	if previous ~= registeredOwner and previous ~= nil and not previous.destroyed and not previous._coldWindSettlementDestroyed then
		previous:setColdWindTeamRecipient(self, false)
		previous:refreshColdWindSettlement()
	end

	if registeredOwner ~= nil then
		registeredOwner:setColdWindTeamRecipient(self, true)
	end

	if owner ~= nil and not owner.destroyed and not owner._coldWindSettlementDestroyed then
		owner:refreshColdWindSettlement()
	end

	self:refreshColdWindVisualEffects()
end

function ClientColdWindRecipientComponent:EVENT_OnAuthorityChanged()
	self:refreshColdWindRecipient()
end

function ClientColdWindRecipientComponent:EVENT_OnCharacterStateChange(oldState, newState)
	self:refreshColdWindRecipient()
end

function ClientColdWindRecipientComponent:onEnterSpace()
	self._coldWindRecipientLeavingSpace = false
	self._coldWindDetectionReported = false
end

function ClientColdWindRecipientComponent:onLeaveSpace()
	self._coldWindRecipientLeavingSpace = true
	self._coldWindContext = nil
	self._coldWindDetectionReported = false

	self:refreshColdWindRecipient()
end

function ClientColdWindRecipientComponent:destroy()
	if self._coldWindRecipientDestroyed then
		return
	end

	self._coldWindRecipientDestroyed = true
	self._coldWindContext = nil

	self:refreshColdWindRecipient()

	self._coldWindShelterSources = {}
end

return ClientColdWindRecipientComponent
