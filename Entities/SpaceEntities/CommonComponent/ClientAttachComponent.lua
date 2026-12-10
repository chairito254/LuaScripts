-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientAttachComponent.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local CommonConst = require("Common.Const.Const")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Class = require("Core.Framework.Class")
local castItemData = require("Data.cast_item_data")
local ClientConst = require("Const.ClientConst")
local itemAttachData = require("Data.item_attach_data")
local petAttachData = require("Data.pet_attach_func_data")
local petBeAttachData = require("Data.pet_be_attach_func_data")
local Utils = require("Common.Utils.Utils")
local AbilityUtils = require("Common.Utils.AbilityUtils")
local AbilityConst = require("Common.Const.AbilityConst")
local AiConst = require("Common.Const.AiConst")
local AIUtils = require("Common.Utils.AIUtils")
local PerceptibilityConst = require("Common.Const.PerceptibilityConst")
local Vector3 = require("Common.Math.vector3")
local AIControllerUtils = require("Common.Utils.AIControllerUtils")
local AutoPathFindUtils = require("Common.Utils.AutoPathFindUtils")
local AnimationUtils = require("Common.Utils.AnimationUtils")
local VoxelUtils = require("Common.Utils.VoxelUtils")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local PlayableConst = require("Common.Const.PlayableConst")
local TablePool = require("Common.Container.TablePool")
local ClientAttachComponent = Class.Component("ClientAttachComponent")
local detachReplySequence = 0

function ClientAttachComponent:onEnterSpace()
	self:restorePassengerAttachState()
end

function ClientAttachComponent:EVENT_AddEComponent()
	self:addEModelComponent(CommonConst.COMPONENT_ATTACH)

	self.attachTargetEntId = nil

	if self.attachToStaticId and self.attachToStaticId > 0 then
		self:attachTo(self.attachToStaticId, self.attachId)
	elseif self.attachTargetId and self.attachTargetId ~= "" then
		self:attach(self.attachTargetId, self.attachId)
	end

	self:syncPassengerAttachState()
end

function ClientAttachComponent:hasAttachId(id)
	return id ~= nil and id ~= "" and id ~= 0
end

function ClientAttachComponent:isAttachEntityInvalid(ent)
	return not ent or ent.destroyed or ent.isDestroyed == true or ent.isDead and ent:isDead()
end

function ClientAttachComponent:checkAttachStates(config, checkFSMState)
	for _, state in ipairs(config.blockConflictState or EMPTY_TABLE) do
		if self:checkInState(state) then
			return false
		end
	end

	local allowed = checkFSMState and config.allowFSMState

	if not allowed or #allowed == 0 then
		return true
	end

	local currentState = AIControllerUtils.getCurrentAnimationState(self)

	for _, state in ipairs(allowed) do
		if CharacterStateConst.isChildOfState(currentState, CharacterStateConst[state]) then
			return true
		end
	end

	return false
end

function ClientAttachComponent:canBeAttach(carrier)
	if self:isAttachEntityInvalid(self) or not self.eModel then
		return false
	end

	if self.isInCapture or self.captureTrapped or self.isInCombat and self:isInCombat() then
		return false
	end

	local request = self.attachRequest
	local attaching = request and request.state == CharacterStateConst.BEATTACHIN

	if attaching and request.carrier ~= carrier then
		return false
	end

	if self:hasAttachId(self.attachTargetId) or self:hasAttachId(self.attachToStaticId) or self:hasAttachId(self.moveUser) or self:hasAttachId(self.controller) then
		return false
	end

	local config, attachId = self:getPassengerAttachConfig(carrier)

	if not config then
		return false
	end

	if Utils.isPuppet(self) and not self:checkAttachStates(petBeAttachData[attachId], not attaching) then
		return false
	end

	return true, config, attachId
end

function ClientAttachComponent:getPassengerAttachConfig(carrier)
	local attachId = self.attachId

	if carrier then
		if not Utils.isPuppet(carrier) and not Utils.isPet(carrier) then
			return
		end

		local mount = petAttachData[carrier:getConfigData().petMountType]

		if not mount then
			return
		end

		local targetMountIds

		if Utils.isEnvObj(self) then
			targetMountIds = mount.tgtEnvObj
		elseif Utils.isPuppet(self) then
			targetMountIds = mount.tgtPuppet
		else
			return
		end

		attachId = nil

		for _, target in ipairs(targetMountIds or EMPTY_TABLE) do
			if Utils.hasEntityTag(self, target[1]) then
				attachId = target[2][1]

				break
			end
		end

		if not attachId then
			return
		end
	else
		local request = self.attachRequest

		if request and request.state == CharacterStateConst.BEATTACHOUT then
			return request.config, attachId
		end

		local beAttachIn = request and request.state == CharacterStateConst.BEATTACHIN and request

		carrier = beAttachIn and beAttachIn.carrier or pg.getEntity(self.attachTargetEntId or self.attachTargetId)
		attachId = beAttachIn and beAttachIn.attachId or attachId
	end

	return self:getAttachConfig(carrier, attachId), attachId
end

function ClientAttachComponent:getAttachConfig(carrier, attachId)
	local mount = carrier and petAttachData[carrier:getConfigData().petMountType]
	local isPuppet = mount and (Utils.isPuppet(self) or Utils.isPet(self))
	local config

	if isPuppet then
		config = petBeAttachData[attachId]
	else
		config = itemAttachData[attachId]
	end

	if not config or not mount then
		return config
	end

	self.attachConfigCache = self.attachConfigCache or TablePool.getTable()

	local cache = self.attachConfigCache[mount]

	if not cache then
		cache = TablePool.getTable()
		self.attachConfigCache[mount] = cache
	end

	if cache[config] then
		return cache[config]
	end

	local result = TablePool.getTable()

	if isPuppet then
		result.selfHP = config.beMountPoint
		result.offset = config.offset
		result.rotate = config.rotate
		result.modelScale = config.modelScale
		result.loopAnim = config.loopAnim
		result.startAnim = config.startAnim
		result.endAnim = config.endAnim
		result.startAnimMotionWarp = config.startAnimMotionWarp
		result.endAnimMotionWarp = config.endAnimMotionWarp
		result.outInitSpeed = config.outInitSpeed
		result.outAngle = config.outAngle
		result.noHitBox = config.noHitBox
	else
		for key, value in pairs(config) do
			result[key] = value
		end
	end

	result.targetHP = mount.mountPoint
	cache[config] = result

	return result
end

function ClientAttachComponent:clearAttachConfigCache()
	local caches = self.attachConfigCache

	if not caches then
		return
	end

	local request = self.attachRequest

	for _, cache in pairs(caches) do
		for _, config in pairs(cache) do
			if request and request.config == config then
				request.recycleConfig = true
			else
				TablePool.returnTable(config)
			end
		end

		TablePool.returnTable(cache)
	end

	TablePool.returnTable(caches)

	self.attachConfigCache = nil
end

function ClientAttachComponent:clearAttachRequest()
	local request = self.attachRequest
	local configToRecycle = request.recycleConfig and request.config

	table.clear(request)

	if configToRecycle then
		TablePool.returnTable(configToRecycle)
	end
end

function ClientAttachComponent:notifyAttachRequestFailed()
	if self.eModel and not self.eModel.destroyed then
		self.eModel:OnAttachRequestFailed(CommonConst.COMPONENT_ATTACH)
	end
end

function ClientAttachComponent:tryAttachToCarrier(carrier, forceNoMotionWarp)
	local isEnvObj = Utils.isEnvObj(self)

	if self:isAttachEntityInvalid(carrier) or carrier.authorityId ~= pg.me.id or self:hasAttachId(carrier.passengerId) or self.attachRequest and self.attachRequest.state or carrier.beAttachInPassenger or carrier.beAttachOutPassenger or carrier.carryRequest and carrier.carryRequest.state or not isEnvObj and not Utils.isPuppet(self) then
		self:notifyAttachRequestFailed()

		return
	end

	local allowed, config, attachId = self:canBeAttach(carrier)

	if not allowed then
		self:notifyAttachRequestFailed()

		return
	end

	local request
	local immediate = forceNoMotionWarp or isEnvObj

	if not immediate then
		request = self:beginBeAttachIn(carrier, config, attachId)
	else
		self.attachRequest = self.attachRequest or TablePool.getTable()
		request = self.attachRequest
		request.state = CharacterStateConst.BEATTACHIN
		request.carrier = carrier
		request.attachId = attachId
	end

	if not request then
		self:notifyAttachRequestFailed()

		return
	end

	carrier.beAttachInPassenger = self

	if immediate then
		self:onBeAttachInMotionReady()
	end
end

function ClientAttachComponent:onBeAttachInMotionReady()
	local request = self.attachRequest

	if not request or request.state ~= CharacterStateConst.BEATTACHIN or request.carrier.beAttachInPassenger ~= self or request.rpcSent then
		return
	end

	request.rpcSent = true

	request.carrier:serverMsg("RPC_CS_TryAttachPassenger", self.actorId)
end

function ClientAttachComponent:tryCompleteAttachToCarrier()
	local request = self.attachRequest

	if not request or not request.rpcSent then
		return
	end

	local carrier = request.carrier

	if self.attachTargetId ~= carrier.id or carrier.passengerId ~= self.id or self.attachTargetEntId ~= carrier.id or not self.eModel or not self.eModel.attachAttaching then
		return
	end

	local instantPuppet = not request.motionStarted and Utils.isPuppet(self)

	request.rpcSent = nil
	carrier.beAttachInPassenger = nil

	self:cancelBeAttachIn(carrier)

	if instantPuppet then
		self:restorePassengerAttachState()
	end
end

function ClientAttachComponent:cancelAttachToCarrier(carrier)
	if carrier and carrier.beAttachInPassenger == self then
		self:cancelBeAttachIn(carrier)
	end
end

function ClientAttachComponent:beginBeAttachIn(carrier, config, attachId)
	if self.attachRequest and self.attachRequest.state then
		return
	end

	local animationName = config.startAnim
	local hasAnimation = animationName and animationName ~= "" and animationName ~= "_"
	local animation = hasAnimation and PlayableConst[animationName] or 0

	if hasAnimation and animation == 0 then
		return
	end

	local useWarp = animation ~= 0 and config.startAnimMotionWarp == true

	if not self.eModel:BeginBeAttachInMotion(CommonConst.COMPONENT_AI_CONTROLLER, carrier.eModel, config, animation, useWarp) then
		return
	end

	self.attachRequest = self.attachRequest or TablePool.getTable()

	local request = self.attachRequest

	request.state = CharacterStateConst.BEATTACHIN
	request.motionStarted = true
	request.carrier = carrier
	request.attachId = attachId

	self:pauseBt(AiConst.PauseBtReason.Attach)
	AutoPathFindUtils.stopAutoPathFind(self)

	if not AnimationUtils.playAnimationState(self, CharacterStateConst.BEATTACHIN, 0) then
		self:cancelBeAttachIn(carrier)

		return
	end

	return request
end

function ClientAttachComponent:finishBeAttachIn(carrier)
	local request = self.attachRequest

	if not request or request.carrier ~= carrier or request.state ~= CharacterStateConst.BEATTACHIN or not self.eModel or self.eModel.destroyed or not self.eModel:FinishBeAttachInMotion(CommonConst.COMPONENT_AI_CONTROLLER) then
		return false
	end

	request.attachSubmitted = true

	self:attach(request.carrier.id, request.attachId)
	self:syncPassengerAttachState()

	return true
end

function ClientAttachComponent:RPC_SC_AttachByConfigId(attachToActorId, attachConfigId)
	if LoggerManager.checkLogger(LoggerConst.DEBUG, "AI") then
		self.logger:debug("[AI Attach] RPC_SC_AttachByConfigId", attachToActorId, attachConfigId)
	end

	local attachToTargetEntity = pg.getEntityByActorId(attachToActorId)

	if not attachToTargetEntity then
		return
	end

	attachToTargetEntity.carryId = self.id

	self:attach(attachToTargetEntity.id, attachConfigId)
	self:beAttached()
end

function ClientAttachComponent:attachCastItem(throwerId, castId)
	local ballData = castItemData[castId]

	self:attachByTable({
		staticId = 0,
		isPhysics = false,
		offset = ballData.offset,
		rotate = ballData.rotationOffset,
		entId = throwerId,
		targetHP = ballData.bone,
		selfHP = ballData.bone
	})
end

function ClientAttachComponent:attachTo(staticId, attachId)
	self:setWaitingAttach(true)

	local attachConfig = itemAttachData[attachId]

	if not attachConfig then
		self:detach()
	else
		attachConfig = Utils.deepCopyTable(attachConfig)
		attachConfig.staticId = staticId

		self:attachByTable(attachConfig)
	end
end

function ClientAttachComponent:attach(id, attachId)
	self:setWaitingAttach(true)

	local carrier = pg.getEntity(id)

	if not carrier then
		self.eModel:Detach(CommonConst.COMPONENT_ATTACH)

		self.attachTargetEntId = nil

		return
	end

	self:applyEntityAttachConfig(id, self:getAttachConfig(carrier, attachId))
end

function ClientAttachComponent:applyEntityAttachConfig(id, attachConfig)
	if not attachConfig then
		self:detach()
	else
		attachConfig = Utils.deepCopyTable(attachConfig)
		attachConfig.entId = id
		self.attachTargetEntId = id

		self:attachByTable(attachConfig)
	end
end

function ClientAttachComponent:setWaitingAttach(waiting)
	if self.setIsKinematic then
		self:setIsKinematic(waiting, ClientConst.IsKinematicKey.WaitingAttach)
	end

	self:setVisible(ClientConst.MODEL_VISIBLE_KEY.WAITING_ATTACH, nil, not waiting)
end

function ClientAttachComponent:attachByTable(attachConfig)
	self.eModel:AttachByTable(CommonConst.COMPONENT_ATTACH, attachConfig)
end

function ClientAttachComponent:onAttach(isPhysics)
	AIUtils.pausePerception(self, PerceptibilityConst.PauseReason.BeAttach)
	self:setWaitingAttach(false)

	local config = self:getPassengerAttachConfig()

	if self.setModelScale then
		self:setModelScale(ClientConst.MODEL_SCALE_KEY.ATTACH, config and config.modelScale)
	end

	if self.pauseBt then
		self:pauseBt(AiConst.PauseBtReason.Attach)
	end

	if not isPhysics and (Utils.isPuppet(self) or config and config.nonPhysicsNoCollider) then
		self:setCollideEnable(ClientConst.MODEL_VISIBLE_KEY.ATTACH, false)
	end

	if self.setIsKinematic then
		self:setIsKinematic(not isPhysics, ClientConst.IsKinematicKey.Attach)
	end

	self:restorePassengerAttachState()
	self:tryCompleteAttachToCarrier()
end

function ClientAttachComponent:syncPassengerAttachState()
	local carrier = pg.getEntity(self.attachTargetId)
	local carried = carrier ~= nil and carrier.passengerId == self.id
	local carriedConfig = carried and self:getAttachConfig(carrier, self.attachId)
	local noHitBox = carriedConfig and carriedConfig.noHitBox

	AbilityUtils.setAbilityInvalidTarget(self, AbilityConst.INVALID_TARGET_REASONS.BE_ATTACHED, noHitBox)
	AbilityUtils.setAbilityInvalidLock(self, AbilityConst.INVALID_LOCK_REASONS.BE_ATTACHED, noHitBox)

	if not Utils.isPuppet(self) and not Utils.isPet(self) or not self.eModel then
		return
	end

	local config = self:getPassengerAttachConfig()
	local animation = config and config.loopAnim and PlayableConst[config.loopAnim] or 0
	local request = self.attachRequest
	local beAttachIn = request and request.state == CharacterStateConst.BEATTACHIN and request
	local beAttachOut = request and request.state == CharacterStateConst.BEATTACHOUT and request
	local remain = config ~= nil and (carried or beAttachIn and beAttachIn.attachSubmitted or beAttachOut and not beAttachOut.motionStarted)

	return self.eModel:SetPassengerAttachState(CommonConst.COMPONENT_AI_CONTROLLER, remain, animation), remain, animation
end

function ClientAttachComponent:restorePassengerAttachState()
	local ready, remain, animation = self:syncPassengerAttachState()

	if not ready or not remain or self:isAttachEntityInvalid(self) or self.isServerAI or not self:hasAttachId(self.attachTargetId) or not self.eModel.attachAttaching or self.authorityId ~= pg.me.id or self.attachRequest and self.attachRequest.state then
		return
	end

	if AIControllerUtils.getCurrentAnimationState(self) == CharacterStateConst.BEATTACHED then
		local playing = self:getCurrentPlayableState(0)

		if not playing or playing.Key ~= (animation ~= 0 and animation or PlayableConst.Idle) then
			self.eModel:ReEnterStateSelf(CommonConst.COMPONENT_AI_CONTROLLER)
		end
	else
		AnimationUtils.forceChangeState(self, CharacterStateConst.BEATTACHED)
	end
end

function ClientAttachComponent:attaching()
	local attachConfig = self:getAttachConfig(pg.getEntity(self.attachTargetEntId or self.attachTargetId), self.attachId)

	if attachConfig and attachConfig.noBreak then
		return false
	end

	return self.eModel.attachAttaching or false
end

function ClientAttachComponent:cancelBeAttachIn(carrier)
	local request = self.attachRequest

	if not request or request.state ~= CharacterStateConst.BEATTACHIN or carrier and request.carrier ~= carrier then
		return
	end

	local model, carrier, rpcSent = self.eModel, request.carrier, request.rpcSent
	local motionStarted = request.motionStarted
	local notifyFailure = carrier.beAttachInPassenger == self

	self:clearAttachRequest()

	if notifyFailure then
		carrier.beAttachInPassenger = nil
	end

	if rpcSent and not self:isAttachEntityInvalid(carrier) and carrier.authorityId == pg.me.id then
		carrier:serverMsg("RPC_CS_CancelAttachPassenger", self.actorId, CommonConst.DetachReason.Cancelled)
	end

	local confirmed = self.attachTargetId == carrier.id

	if motionStarted and model and not confirmed and not model.destroyed then
		model:CancelBeAttachMotion(CommonConst.COMPONENT_AI_CONTROLLER)
	end

	if not self.destroyed and self.isDestroyed ~= true then
		if motionStarted and model and not model.destroyed and not confirmed then
			if self.attachTargetEntId == carrier.id then
				self:detach()
			end

			if self.authorityId == pg.me.id then
				AnimationUtils.cancelAnimationState(self, CharacterStateConst.BEATTACHIN)
			end
		end

		if not confirmed and self.resumeBt then
			self:resumeBt(AiConst.PauseBtReason.Attach)
		end

		self:syncPassengerAttachState()
	end

	if notifyFailure then
		self:notifyAttachRequestFailed()
	end
end

function ClientAttachComponent:getDetachThrowDirection(carrier, config)
	local angle = math.rad(config.outAngle or 0)

	return carrier:getRotation() * Vector3(0, math.sin(angle), math.cos(angle))
end

function ClientAttachComponent:tryDetachFromCarrier(carrier)
	self:tryDetachFromCarrierWithVelocity(carrier, nil, 0.15)
end

function ClientAttachComponent:tryDetachFromCarrierWithVelocity(carrier, velocity, ignoreTime)
	if self:isAttachEntityInvalid(self) or self:isAttachEntityInvalid(carrier) or not self.eModel or carrier.authorityId ~= pg.me.id or carrier.passengerId ~= self.id or carrier.beAttachInPassenger or carrier.beAttachOutPassenger or carrier.carryRequest and carrier.carryRequest.state then
		self:notifyAttachRequestFailed()

		return false
	end

	local request = self:beginDetachFromCarrier(carrier, ignoreTime, velocity, true)

	if not request then
		self:notifyAttachRequestFailed()

		return false
	end

	detachReplySequence = detachReplySequence + 1

	local replyId = detachReplySequence

	request.detachReplyId = replyId
	carrier.beAttachOutPassenger = self

	carrier:serverMsg("RPC_CS_TryDetachPassenger", self.actorId, 6, function(approved)
		self:onDetachFromCarrierReply(request, replyId, approved)
	end)

	return true
end

function ClientAttachComponent:throwFromCarrier(carrier)
	local config = self:getPassengerAttachConfig()

	if not config then
		return false
	end

	local velocity = self:getDetachThrowDirection(carrier, config) * (config.outInitSpeed or 0)

	return self:tryDetachFromCarrierWithVelocity(carrier, velocity, 0.15)
end

function ClientAttachComponent:onDetachFromCarrierReply(request, replyId, approved)
	if self.attachRequest ~= request or request.detachReplyId ~= replyId then
		return
	end

	request.detachReplyId = nil

	if approved then
		self:tryCompleteDetachFromCarrier()
	else
		self:cancelDetachFromCarrier(request.carrier)
	end
end

function ClientAttachComponent:tryCompleteDetachFromCarrier()
	local request = self.attachRequest

	if not request or request.state ~= CharacterStateConst.BEATTACHOUT or request.detachReplyId or request.carrier.beAttachOutPassenger ~= self then
		return
	end

	local carrier = request.carrier
	local result = self:finishDetachFromCarrier(carrier, carrier.passengerId ~= self.id)

	if result == nil then
		return
	end

	if result == false then
		self:cancelDetachFromCarrier(carrier)
	else
		carrier.beAttachOutPassenger = nil
	end
end

function ClientAttachComponent:beginDetachFromCarrier(carrier, ignoreTime, velocity, forceNoMotionWarp)
	local request = self.attachRequest

	if request and request.state == CharacterStateConst.BEATTACHOUT or self.attachTargetId ~= carrier.id then
		return
	end

	local config = self:getPassengerAttachConfig()

	if not config then
		return
	end

	local animation, targetPos

	if Utils.isPuppet(self) or Utils.isPet(self) then
		animation = not velocity and config.endAnim and PlayableConst[config.endAnim] or 0

		if not forceNoMotionWarp and animation ~= 0 and config.endAnimMotionWarp then
			local forward = carrier:getForward()
			local target = self:getPosition() + Vector3(forward.x, 0, forward.z).normalized * 3
			local foundGround

			targetPos, foundGround = VoxelUtils.getGroundPos(self.space.id, target)

			if not foundGround then
				return
			end
		end

		self:cancelBeAttachIn(carrier)
		self:pauseBt(AiConst.PauseBtReason.BeCarry)
		AutoPathFindUtils.stopAutoPathFind(self)
	elseif Utils.isEnvObj(self) then
		self:setIsKinematic(true, ClientConst.IsKinematicKey.DetachPassenger)
	else
		return
	end

	self.attachRequest = self.attachRequest or TablePool.getTable()
	request = self.attachRequest
	request.state = CharacterStateConst.BEATTACHOUT
	request.carrier = carrier
	request.config = config
	request.ignoreTime = ignoreTime
	request.throwVelocity = velocity
	request.animation = animation
	request.targetPos = targetPos

	self:syncPassengerAttachState()

	return request
end

function ClientAttachComponent:RPC_SC_Detach()
	if LoggerManager.checkLogger(LoggerConst.DEBUG, "AI") then
		self.logger:debug("[AI Attach] RPC_SC_Detach")
	end

	local attachToEnt = pg.getEntity(self.attachTargetEntId)

	if attachToEnt then
		if attachToEnt.eModel then
			attachToEnt.eModel.carrayItemInt = 0
		end

		attachToEnt.carryId = nil
	end

	self:detach()
	self:beDetached()
end

function ClientAttachComponent:detach()
	local wasAttached = self.eModel.attachAttaching or self:hasAttachId(self.attachTargetEntId)

	self:setWaitingAttach(false)
	self.eModel:Detach(CommonConst.COMPONENT_ATTACH)

	self.attachTargetEntId = nil

	if wasAttached and self.isMainAuthority and not self.isClientEnt then
		pg.world.setIsSyncPosThisFrame(self.actorId, true)
	end
end

function ClientAttachComponent:onDetach()
	AIUtils.resumePerception(self, PerceptibilityConst.PauseReason.BeAttach)

	if self.setModelScale then
		self:setModelScale(ClientConst.MODEL_SCALE_KEY.ATTACH)
	end

	self:setCollideEnable(ClientConst.MODEL_VISIBLE_KEY.ATTACH, true)
	self:syncPassengerAttachState()

	if self.resumeBt then
		self:resumeBt(AiConst.PauseBtReason.Attach)
	end

	if self.setIsKinematic then
		self:setIsKinematic(false, ClientConst.IsKinematicKey.Attach)
	end
end

function ClientAttachComponent:finishDetachFromCarrier(carrier, confirmed)
	local request = self.attachRequest

	if not request or request.carrier ~= carrier or request.state ~= CharacterStateConst.BEATTACHOUT or not self.eModel or self.eModel.destroyed or self:hasAttachId(self.attachTargetId) and self.attachTargetId ~= carrier.id then
		return false
	end

	if not confirmed or self:hasAttachId(self.attachTargetId) or self:hasAttachId(self.attachTargetEntId) or self.eModel.attachAttaching then
		return nil
	end

	if Utils.isPuppet(self) or Utils.isPet(self) then
		if request.animation ~= 0 then
			request.motionStarted = self.eModel:BeginBeAttachOutMotion(CommonConst.COMPONENT_AI_CONTROLLER, request.targetPos or Vector3.zero, request.animation, request.targetPos ~= nil)
		else
			local velocity = request.throwVelocity or self:getDetachThrowDirection(carrier, request.config) * (request.config.outInitSpeed or 0)

			request.motionStarted = self.eModel:BeginBeAttachOutThrowMotion(CommonConst.COMPONENT_AI_CONTROLLER, carrier.eModel, velocity, request.ignoreTime)
		end

		if not request.motionStarted then
			return false
		end

		if not AnimationUtils.playAnimationState(self, CharacterStateConst.BEATTACHOUT, request.animation) then
			return false
		end

		self:syncPassengerAttachState()

		return true
	end

	if bit.band(self.isKinematicFlag, ClientConst.IsKinematicKey.DetachPassenger) ~= 0 then
		self:setIsKinematic(false, ClientConst.IsKinematicKey.DetachPassenger)
	end

	if self:getIsKinematic() then
		return nil
	end

	if request.throwVelocity then
		self.eModel:ThrowWithDirAndSpeed(carrier.eModel, request.throwVelocity, request.throwVelocity.magnitude, request.ignoreTime)
	else
		self.eModel:ThrowWithDirAndSpeed(carrier.eModel, self:getDetachThrowDirection(carrier, request.config), request.config.outInitSpeed or 0, request.ignoreTime)
	end

	self:clearAttachRequest()

	return true
end

function ClientAttachComponent:cancelDetachFromCarrier(carrier)
	local request = self.attachRequest

	if not request or request.state ~= CharacterStateConst.BEATTACHOUT or carrier and request.carrier ~= carrier then
		return
	end

	local model, motionStarted = self.eModel, request.motionStarted
	local notifyFailure = request.carrier.beAttachOutPassenger == self

	if notifyFailure then
		request.carrier.beAttachOutPassenger = nil
	end

	self:clearAttachRequest()

	if motionStarted and model and not model.destroyed then
		model:CancelBeAttachMotion(CommonConst.COMPONENT_AI_CONTROLLER)
	end

	if not self.destroyed and self.isDestroyed ~= true then
		if Utils.isEnvObj(self) and self.eModel and bit.band(self.isKinematicFlag, ClientConst.IsKinematicKey.DetachPassenger) ~= 0 then
			self:setIsKinematic(false, ClientConst.IsKinematicKey.DetachPassenger)
		end

		if Utils.isPuppet(self) or Utils.isPet(self) then
			if model and not model.destroyed then
				AnimationUtils.cancelAnimationState(self, CharacterStateConst.BEATTACHOUT)
			end

			self:resumeBt(AiConst.PauseBtReason.BeCarry)
		end

		self:syncPassengerAttachState()
	end

	if notifyFailure then
		self:notifyAttachRequestFailed()
	end
end

function ClientAttachComponent:onAttachBreak()
	self:postComponentMethod("EVENT_OnAttachBreak")
	self:serverMsg("RPC_CS_OnAttachBreak")
end

function ClientAttachComponent:on_attachToStaticId_changed(oldv, newv)
	if newv ~= 0 then
		self:attachTo(self.attachToStaticId, self.attachId)
	else
		self:detach()
	end
end

function ClientAttachComponent:on_attachTargetId_changed(oldv, newv)
	if self.attachTargetId and self.attachTargetId ~= "" then
		self:attach(self.attachTargetId, self.attachId)
	else
		self:detach()
	end

	self:syncPassengerAttachState()

	if self.onAttachTargetIdChanged then
		self:onAttachTargetIdChanged(oldv, newv)
	end

	self:tryCompleteAttachToCarrier()
	self:tryCompleteDetachFromCarrier()
end

function ClientAttachComponent:on_attachId_changed()
	local request = self.attachRequest

	if request and request.state == CharacterStateConst.BEATTACHIN and request.attachId ~= self.attachId then
		self:cancelBeAttachIn()
	end

	if self:hasAttachId(self.attachTargetId) then
		self:attach(self.attachTargetId, self.attachId)
	end

	self:syncPassengerAttachState()
end

function ClientAttachComponent:EVENT_PostReload()
	self:clearAttachConfigCache()
end

function ClientAttachComponent:EVENT_OnCharacterStateChange(oldState, newState)
	if oldState == CharacterStateConst.BEATTACHIN and newState ~= CharacterStateConst.BEATTACHED then
		local request = self.attachRequest

		if request and request.carrier and request.carrier.beAttachInPassenger == self then
			self:cancelBeAttachIn(request.carrier)
		end
	elseif oldState == CharacterStateConst.BEATTACHOUT and newState ~= CharacterStateConst.BEATTACHOUT then
		self:cancelDetachFromCarrier()
	end
end

function ClientAttachComponent:EVENT_OnAnimatorReady()
	self:cancelBeAttachIn()
	self:cancelDetachFromCarrier()
	self:restorePassengerAttachState()
end

function ClientAttachComponent:EVENT_OnAuthorityChanged()
	if self.authorityId ~= pg.me.id then
		self:cancelBeAttachIn()
		self:cancelDetachFromCarrier()
	end

	self:restorePassengerAttachState()
	self:tryCompleteDetachFromCarrier()
end

function ClientAttachComponent:onLeaveSpace()
	self:cancelBeAttachIn()
	self:cancelDetachFromCarrier()
end

function ClientAttachComponent:interruptBeAttach(reason)
	local request = self.attachRequest
	local carrier = request and request.carrier or pg.getEntity(self.attachTargetEntId or self.attachTargetId)

	if carrier and (carrier.passengerId == self.id or carrier.carryRequest and carrier.carryRequest.passenger == self) then
		carrier:interruptCarrierRequests(reason)

		return
	end

	self:cancelBeAttachIn(carrier)
	self:cancelDetachFromCarrier(carrier)
end

function ClientAttachComponent:onEnterCombat()
	self:interruptBeAttach(CommonConst.DetachReason.PassengerEnteredCombat)
end

function ClientAttachComponent:EVENT_OnHit()
	self:interruptBeAttach(CommonConst.DetachReason.PassengerHit)
end

function ClientAttachComponent:EVENT_BeTrapped()
	self:interruptBeAttach(CommonConst.DetachReason.PassengerCaptured)
end

function ClientAttachComponent:EVENT_OnLifeDead()
	self:interruptBeAttach(CommonConst.DetachReason.PassengerDead)
end

function ClientAttachComponent:destroy()
	self:cancelBeAttachIn()
	self:cancelDetachFromCarrier()

	if self.attachRequest then
		TablePool.returnTable(self.attachRequest)

		self.attachRequest = nil
	end

	self:clearAttachConfigCache()
end

return ClientAttachComponent
