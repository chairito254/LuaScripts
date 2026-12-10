-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientCarrierComponent.lua

local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local petAttachData = require("Data.pet_attach_func_data")
local AutoPathFindUtils = require("Common.Utils.AutoPathFindUtils")
local AnimationUtils = require("Common.Utils.AnimationUtils")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local AIControllerUtils = require("Common.Utils.AIControllerUtils")
local PlayableConst = require("Common.Const.PlayableConst")
local CommonConst = require("Common.Const.Const")
local DetachReason = CommonConst.DetachReason
local EBTRootState = require("Common.Data.BehaviacData.BaseEnum.BaseEnum").EBTRootState
local ClientCarrierComponent = Class.Component("ClientCarrierComponent")
local tableStateCache = {
	CharacterStateConst.LOCOMOTION,
	CharacterStateConst.SWIMMING,
	CharacterStateConst.FLYING
}

function ClientCarrierComponent:onEnterSpace()
	self:syncCarryLoopAnimation()
	self:restoreAttachedPassenger()
end

function ClientCarrierComponent:restoreAttachedPassenger()
	local passenger = pg.getEntity(self.passengerId)

	if not passenger or passenger.attachTargetId ~= self.id or not passenger.eModel then
		return
	end

	if passenger.attachTargetEntId ~= self.id or not passenger.eModel.attachAttaching then
		passenger:attach(self.id, passenger.attachId)
	end

	passenger:restorePassengerAttachState()
end

function ClientCarrierComponent:canAttachPassenger(passenger)
	if self:isAttachEntityInvalid(self) or not self.eModel or not passenger or self == passenger then
		return false
	end

	if self:isInCombat() or self.isInCapture or self.captureTrapped then
		return false
	end

	local request = self.carryRequest

	if request and request.cancelled then
		return false
	end

	local attaching = request and request.state == CharacterStateConst.CARRYIN

	if attaching and request.passenger ~= passenger then
		return false
	end

	if not attaching and not self:getCarryReturnState() then
		return false
	end

	if self:hasAttachId(self.passengerId) or self:hasAttachId(self.attachTargetId) or self:hasAttachId(self.attachToStaticId) then
		return false
	end

	local canBeAttach, config, attachId = passenger:canBeAttach(self)

	if not canBeAttach then
		return false
	end

	local mount = petAttachData[self:getConfigData().petMountType]

	if not self:checkAttachStates(mount, not attaching) then
		return false
	end

	return true, config, attachId
end

function ClientCarrierComponent:beginCarryInMotion(passenger, config, animation, request)
	local returnState = self:getCarryReturnState()

	if not returnState then
		return
	end

	local mount = petAttachData[self:getConfigData().petMountType]
	local warpConfig = animation ~= 0 and mount.startAnimMotionWarp and config or nil

	if not self.eModel:BeginCarryInMotion(CommonConst.COMPONENT_AI_CONTROLLER, returnState, passenger.eModel, warpConfig, animation, mount.startAnimEventTime or -1) then
		return
	end

	return self:startCarryMotion(CharacterStateConst.CARRYIN, animation, request)
end

function ClientCarrierComponent:beginCarryOutMotion(animation, request, eventTime)
	local returnState = self:getCarryReturnState()

	if not returnState then
		return
	end

	if not self.eModel:BeginCarryOutMotion(CommonConst.COMPONENT_AI_CONTROLLER, returnState, animation, eventTime or -1) then
		return
	end

	return self:startCarryMotion(CharacterStateConst.CARRYOUT, animation, request)
end

function ClientCarrierComponent:getCarryReturnState()
	if self.carryRequest and self.carryRequest.state or self:isAttachEntityInvalid(self) or not self.eModel or not pg.me or self.authorityId ~= pg.me.id then
		return
	end

	local current = AIControllerUtils.getCurrentAnimationState(self)

	for _, mode in ipairs(tableStateCache) do
		if CharacterStateConst.isChildOfState(current, mode) then
			return mode
		end
	end
end

function ClientCarrierComponent:startCarryMotion(state, animation, request)
	self.carryRequest = request
	request.state = state
	request.motionStarted = true

	AutoPathFindUtils.stopAutoPathFind(self)

	if not AnimationUtils.playAnimationState(self, state, animation) then
		self:cancelCarryMotion()

		return
	end

	return request
end

function ClientCarrierComponent:getAttachedPassengerActorId()
	local passenger = pg.getEntity(self.passengerId)

	if passenger and passenger.attachTargetId == self.id then
		return passenger.actorId
	end

	return 0
end

function ClientCarrierComponent:syncCarryLoopAnimation()
	if not self.eModel then
		return
	end

	local config = self:hasAttachId(self.passengerId) and petAttachData[self:getConfigData().petMountType]
	local animation = config and config.loopAnim and PlayableConst[config.loopAnim] or 0

	self.eModel:SetCarryLoopAnimation(CommonConst.COMPONENT_AI_CONTROLLER, animation)
end

function ClientCarrierComponent:cancelCarryMotion(reason)
	local request = self.carryRequest

	if not request or not request.state then
		return
	end

	request.cancelReason = reason or request.cancelReason

	if request.cancelled then
		return
	end

	local model, state, motionStarted = self.eModel, request.state, request.motionStarted

	request.cancelled = true

	if not motionStarted or not model or model.destroyed then
		return
	end

	model:CancelCarryMotion(CommonConst.COMPONENT_AI_CONTROLLER)
	AnimationUtils.cancelAnimationState(self, state)
end

function ClientCarrierComponent:on_passengerId_changed(oldv)
	if self.isMainAuthority and not self:hasAttachId(self.passengerId) then
		local passenger = pg.getEntity(oldv)
		local request = passenger and passenger.attachRequest

		if passenger and (not request or request.carrier ~= self or request.state ~= CharacterStateConst.BEATTACHOUT) and passenger.eModel and self.eModel then
			passenger.eModel:CancelCarryRestoreCollision(CommonConst.COMPONENT_ATTACH, self.eModel)
		end
	end

	self:syncCarryLoopAnimation()
	self:restoreAttachedPassenger()

	if self.beAttachInPassenger then
		self.beAttachInPassenger:tryCompleteAttachToCarrier()
	end

	if self.beAttachOutPassenger then
		self.beAttachOutPassenger:tryCompleteDetachFromCarrier()
	end
end

function ClientCarrierComponent:EVENT_OnAnimatorReady()
	self:cancelCarrierRequests()
	self:syncCarryLoopAnimation()
end

function ClientCarrierComponent:cancelCarrierRequests(reason)
	local request = self.carryRequest

	self:cancelCarryMotion(reason)

	local passenger = reason and pg.getEntity(self.passengerId)

	if passenger and pg.me and self.authorityId == pg.me.id then
		self:serverMsg("RPC_CS_CancelAttachPassenger", passenger.actorId, reason)

		if request and request.passenger == passenger then
			request.cancelSent = true
		end
	end

	if self.beAttachInPassenger then
		self.beAttachInPassenger:cancelBeAttachIn(self)
	end

	if self.beAttachOutPassenger then
		self.beAttachOutPassenger:cancelDetachFromCarrier(self)
	end
end

function ClientCarrierComponent:interruptCarrierRequests(reason)
	local request = self.carryRequest
	local passenger = request and request.passenger or pg.getEntity(self.passengerId)

	self:cancelCarrierRequests(reason)

	local passengerState = passenger and passenger.attachRequest and passenger.attachRequest.state

	if passengerState == CharacterStateConst.BEATTACHIN then
		passenger:cancelBeAttachIn(self)
	elseif passengerState == CharacterStateConst.BEATTACHOUT then
		passenger:cancelDetachFromCarrier(self)
	end
end

function ClientCarrierComponent:onAIStateChange(oldRootState, newRootState)
	if oldRootState == newRootState or newRootState ~= EBTRootState.ST_Root_Sensed or self.authorityId ~= pg.me.id then
		return
	end

	local passenger = pg.getEntity(self.passengerId)

	self:interruptCarrierRequests(DetachReason.CarrierSensed)

	if passenger and passenger.attachTargetEntId == self.id then
		passenger:detach()

		if Utils.isPuppet(passenger) then
			passenger.eModel:SetPassengerAttachState(CommonConst.COMPONENT_AI_CONTROLLER, false, 0)
		end
	end
end

function ClientCarrierComponent:onEnterCombat()
	self:interruptCarrierRequests(DetachReason.CarrierEnteredCombat)
end

function ClientCarrierComponent:EVENT_OnHit()
	self:interruptCarrierRequests(DetachReason.CarrierHit)
end

function ClientCarrierComponent:EVENT_BeTrapped()
	self:interruptCarrierRequests(DetachReason.CarrierCaptured)
end

function ClientCarrierComponent:EVENT_OnAuthorityChanged()
	self:cancelCarrierRequests()
end

function ClientCarrierComponent:onLeaveSpace()
	self:cancelCarrierRequests()
end

function ClientCarrierComponent:EVENT_OnLifeDead()
	self:interruptCarrierRequests(DetachReason.CarrierDead)
end

function ClientCarrierComponent:destroy()
	self:cancelCarrierRequests()
end

return ClientCarrierComponent
