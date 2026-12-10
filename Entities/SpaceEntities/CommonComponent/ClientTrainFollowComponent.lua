-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientTrainFollowComponent.lua

local Class = require("Core.Framework.Class")
local AiConst = require("Common.Const.AiConst")
local Const = require("Common.Const.Const")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local AIControllerUtils = require("Common.Utils.AIControllerUtils")
local AnimationUtils = require("Common.Utils.AnimationUtils")
local Utils = require("Common.Utils.Utils")
local EModelUtils = require("Entities.Utils.EModelUtils")
local TimerManager = require("Core.Timer.TimerManager")
local WeakRefCallbackHandle = require("Core.Common.WeakRefCallbackHandle")
local CTRPool = require("Common.AICt.CTRPool")
local DEFAULT_LEADER_SPACING = 2
local DEFAULT_MEMBER_SPACING = 1.5
local DEFAULT_MAX_COUNT = 8
local DEFAULT_FOLLOW_SPEED = 12
local TARGET_RESPONSE = 3
local MAX_PREDICTION_TIME = 0.1
local MAX_PREDICTION_DISTANCE = 0.5
local MAX_PREDICTION_SPEED_SCALE = 1.5
local MIN_WAIT_SPEED_SCALE = 0.15
local LATERAL_RESPONSE = 5
local SPEED_UP_RESPONSE = 8
local SLOW_DOWN_RESPONSE = 15
local MIN_ROTATION_SPEED = 0.1
local ClientTrainFollowComponent = Class.Component("ClientTrainFollowComponent")

function ClientTrainFollowComponent:ctor()
	self.clientTrainFollowSessionId = nil
	self.trainFollowFrameTimer = nil
	self.isTrainFollowLeader = false
end

function ClientTrainFollowComponent:start()
	self:setClientTrainFollowLeader((self.trainMemberCount or 0) > 0)

	local isSessionIdEmpty = string.isNilOrEmpty(self.trainSessionId)

	if self.setStateCacheValue then
		self:setStateCacheValue("TRAIN_FOLLOW_ST", not isSessionIdEmpty)
	end

	if not isSessionIdEmpty then
		self:enterClientTrainFollow()
	end
end

function ClientTrainFollowComponent:setClientTrainFollowLeader(isLeader)
	if self.isTrainFollowLeader == isLeader then
		return
	end

	self.isTrainFollowLeader = isLeader

	self:refreshPosSyncState()
	self:refreshSyncFpsRange()
end

function ClientTrainFollowComponent:enterClientTrainFollow()
	local sessionId = self.trainSessionId

	if string.isNilOrEmpty(sessionId) then
		return
	end

	if self.clientTrainFollowSessionId ~= sessionId then
		self:exitClientTrainFollow()

		self.clientTrainFollowSessionId = sessionId

		if self.setStateCacheValue then
			self:setStateCacheValue("TRAIN_FOLLOW_ST", true)
		end

		if self.setTempPosSync then
			self:setTempPosSync(false, Const.TEMP_POS_SYNC_REASON.TRAIN_FOLLOW)
		end

		if self.eModel and Utils.isServerPuppet(self) then
			self.eModel:SetPuppetGhostTrainFollowPresentation(true, self.trainLeaderId)
		end

		if self.pauseBt then
			self:pauseBt(AiConst.PauseBtReason.TrainFollow)
		end
	end

	self:enterClientTrainFollowState()
	self:startClientTrainFollowTimer()
end

function ClientTrainFollowComponent:enterClientTrainFollowState()
	if not self.eModel then
		return
	end

	if self.characterState == CharacterStateConst.TRAINFOLLOW then
		return
	end

	AnimationUtils.forceChangeState(self, CharacterStateConst.TRAINFOLLOW)
end

function ClientTrainFollowComponent:exitClientTrainFollowState()
	if not self.eModel then
		return
	end

	if self.characterState ~= CharacterStateConst.TRAINFOLLOW then
		return
	end

	AnimationUtils.forceChangeState(self, CharacterStateConst.LOCOMOTION)
end

function ClientTrainFollowComponent:clearClientTrainFollowTarget()
	self.clientTrainFollowTargetX = nil
	self.clientTrainFollowTargetY = nil
	self.clientTrainFollowTargetZ = nil
	self.clientTrainFollowTangentX = nil
	self.clientTrainFollowTangentZ = nil
	self.clientTrainFollowTargetTime = nil
	self.clientTrainFollowTargetVelocityX = 0
	self.clientTrainFollowTargetVelocityY = 0
	self.clientTrainFollowTargetVelocityZ = 0
	self.clientTrainFollowSpeed = 0
	self.clientTrainFollowMoveVelocityX = 0
	self.clientTrainFollowMoveVelocityZ = 0
	self.clientTrainFollowNeedsReset = false
end

function ClientTrainFollowComponent:exitClientTrainFollow()
	if self.eModel and self.clientTrainFollowTargetX ~= nil then
		EModelUtils.setAgentPositionXYZ(self, self.clientTrainFollowTargetX, self.clientTrainFollowTargetY, self.clientTrainFollowTargetZ)
	end

	self:exitClientTrainFollowState()
	self:stopClientTrainFollowTimer()

	if self.eModel and Utils.isServerPuppet(self) then
		self.eModel:SetPuppetGhostTrainFollowPresentation(false, "")
	end

	if self.clearTempPosSync then
		self:clearTempPosSync(Const.TEMP_POS_SYNC_REASON.TRAIN_FOLLOW)
	end

	if self.resumeBt then
		self:resumeBt(AiConst.PauseBtReason.TrainFollow)
	end

	self.clientTrainFollowSessionId = nil

	self:clearClientTrainFollowTarget()

	if self.setStateCacheValue then
		self:setStateCacheValue("TRAIN_FOLLOW_ST", false)
	end
end

function ClientTrainFollowComponent:startClientTrainFollowTimer()
	if self.trainFollowFrameTimer then
		return
	end

	self.trainFollowLastTime = self:getGameTime()

	local weakHandle = WeakRefCallbackHandle.new(ClientTrainFollowComponent.onClientTrainFollowFrame, self)
	local timerId = TimerManager.addRepeatNextFrameCb(weakHandle)

	self.trainFollowFrameTimer = timerId

	weakHandle:setClearFun(function()
		TimerManager.delFrameCb(timerId)
	end)
end

function ClientTrainFollowComponent:stopClientTrainFollowTimer()
	if self.trainFollowFrameTimer then
		TimerManager.delFrameCb(self.trainFollowFrameTimer)

		self.trainFollowFrameTimer = nil
	end
end

function ClientTrainFollowComponent:applyClientTrainFollowTarget(targetX, targetY, targetZ, tangentX, tangentZ, followSpeed, resetPosition)
	local now = self:getGameTime()
	local lastTargetTime = self.clientTrainFollowTargetTime
	local needsReset = resetPosition == true or self.clientTrainFollowNeedsReset
	local targetVelocityX, targetVelocityY, targetVelocityZ = 0, 0, 0

	if not needsReset and self.clientTrainFollowTargetX ~= nil and lastTargetTime and lastTargetTime < now then
		local deltaTime = now - lastTargetTime

		targetVelocityX = (targetX - self.clientTrainFollowTargetX) / deltaTime
		targetVelocityY = (targetY - self.clientTrainFollowTargetY) / deltaTime
		targetVelocityZ = (targetZ - self.clientTrainFollowTargetZ) / deltaTime

		local tangentLengthSq = tangentX * tangentX + tangentZ * tangentZ

		if tangentLengthSq > math.epsilon then
			local tangentVelocityScale = (targetVelocityX * tangentX + targetVelocityZ * tangentZ) / tangentLengthSq

			if tangentVelocityScale > 0 then
				targetVelocityX = tangentX * tangentVelocityScale
				targetVelocityZ = tangentZ * tangentVelocityScale
			else
				targetVelocityX = 0
				targetVelocityZ = 0
			end
		end

		local velocityLength = math.sqrt(targetVelocityX * targetVelocityX + targetVelocityY * targetVelocityY + targetVelocityZ * targetVelocityZ)
		local maxPredictionSpeed = followSpeed * MAX_PREDICTION_SPEED_SCALE

		if maxPredictionSpeed < velocityLength and velocityLength > math.epsilon then
			local scale = maxPredictionSpeed / velocityLength

			targetVelocityX = targetVelocityX * scale
			targetVelocityY = targetVelocityY * scale
			targetVelocityZ = targetVelocityZ * scale
		end
	end

	self.clientTrainFollowTargetX = targetX
	self.clientTrainFollowTargetY = targetY
	self.clientTrainFollowTargetZ = targetZ
	self.clientTrainFollowTangentX = tangentX
	self.clientTrainFollowTangentZ = tangentZ
	self.clientTrainFollowTargetTime = now
	self.clientTrainFollowTargetVelocityX = targetVelocityX
	self.clientTrainFollowTargetVelocityY = targetVelocityY
	self.clientTrainFollowTargetVelocityZ = targetVelocityZ
	self.clientTrainFollowSpeed = followSpeed
	self.clientTrainFollowNeedsReset = needsReset

	if self.clientTrainFollowNeedsReset and self.eModel then
		EModelUtils.setAgentPositionXYZ(self, targetX, targetY, targetZ)

		self.clientTrainFollowMoveVelocityX = 0
		self.clientTrainFollowMoveVelocityZ = 0
		self.clientTrainFollowNeedsReset = false
	end
end

function ClientTrainFollowComponent:setClientTrainFollowTarget(sessionId, targetX, targetY, targetZ, tangentX, tangentZ, followSpeed, resetPosition)
	if self.trainSessionId ~= sessionId then
		return
	end

	self:enterClientTrainFollow()
	self:applyClientTrainFollowTarget(targetX, targetY, targetZ, tangentX, tangentZ, followSpeed, resetPosition)
end

function ClientTrainFollowComponent:onClientTrainFollowFrame()
	local now = self:getGameTime()
	local deltaTime = now - self.trainFollowLastTime

	self.trainFollowLastTime = now

	if self.trainSessionId ~= self.clientTrainFollowSessionId then
		return
	end

	if not self.clientTrainFollowTargetTime or not self.eModel then
		return
	end

	if self.clientTrainFollowNeedsReset then
		EModelUtils.setAgentPositionXYZ(self, self.clientTrainFollowTargetX, self.clientTrainFollowTargetY, self.clientTrainFollowTargetZ)

		self.clientTrainFollowMoveVelocityX = 0
		self.clientTrainFollowMoveVelocityZ = 0
		self.clientTrainFollowNeedsReset = false
	end

	if deltaTime <= 0 or deltaTime > 0.5 then
		return
	end

	local current = self:getPosition()
	local targetAge = math.max(now - self.clientTrainFollowTargetTime, 0)
	local predictionTime = math.min(targetAge, MAX_PREDICTION_TIME)
	local predictionX = self.clientTrainFollowTargetVelocityX * predictionTime
	local predictionY = self.clientTrainFollowTargetVelocityY * predictionTime
	local predictionZ = self.clientTrainFollowTargetVelocityZ * predictionTime
	local predictionLength = math.sqrt(predictionX * predictionX + predictionY * predictionY + predictionZ * predictionZ)

	if predictionLength > MAX_PREDICTION_DISTANCE then
		local predictionScale = MAX_PREDICTION_DISTANCE / predictionLength

		predictionX = predictionX * predictionScale
		predictionY = predictionY * predictionScale
		predictionZ = predictionZ * predictionScale
	end

	local predictedTargetX = self.clientTrainFollowTargetX + predictionX
	local predictedTargetY = self.clientTrainFollowTargetY + predictionY
	local predictedTargetZ = self.clientTrainFollowTargetZ + predictionZ
	local tangentX = self.clientTrainFollowTangentX
	local tangentZ = self.clientTrainFollowTangentZ
	local motionDirectionX, motionDirectionZ
	local tangentLengthSq = tangentX * tangentX + tangentZ * tangentZ

	if tangentLengthSq > math.epsilon then
		local tangentLength = math.sqrt(tangentLengthSq)
		local forwardX = tangentX / tangentLength
		local forwardZ = tangentZ / tangentLength
		local dx = predictedTargetX - current[1]
		local dy = predictedTargetY - current[2]
		local dz = predictedTargetZ - current[3]
		local alongDistance = dx * forwardX + dz * forwardZ
		local targetForwardSpeed = math.max(self.clientTrainFollowTargetVelocityX * forwardX + self.clientTrainFollowTargetVelocityZ * forwardZ, 0)
		local maxMoveSpeed = self.clientTrainFollowSpeed * MAX_PREDICTION_SPEED_SCALE
		local desiredSpeed

		if alongDistance >= 0 then
			desiredSpeed = math.min(targetForwardSpeed + alongDistance * TARGET_RESPONSE, maxMoveSpeed)
		else
			local aheadRatio = math.clamp(-alongDistance / MAX_PREDICTION_DISTANCE, 0, 1)
			local waitSpeedScale = 1 - aheadRatio * (1 - MIN_WAIT_SPEED_SCALE)

			desiredSpeed = targetForwardSpeed * waitSpeedScale
		end

		local lateralX = dx - forwardX * alongDistance
		local lateralZ = dz - forwardZ * alongDistance
		local desiredVelocityX = forwardX * desiredSpeed + lateralX * LATERAL_RESPONSE
		local desiredVelocityZ = forwardZ * desiredSpeed + lateralZ * LATERAL_RESPONSE
		local desiredVelocityLengthSq = desiredVelocityX * desiredVelocityX + desiredVelocityZ * desiredVelocityZ

		if desiredVelocityLengthSq > maxMoveSpeed * maxMoveSpeed and desiredVelocityLengthSq > math.epsilon then
			local velocityScale = maxMoveSpeed / math.sqrt(desiredVelocityLengthSq)

			desiredVelocityX = desiredVelocityX * velocityScale
			desiredVelocityZ = desiredVelocityZ * velocityScale
			desiredVelocityLengthSq = maxMoveSpeed * maxMoveSpeed
		end

		local moveVelocityX = self.clientTrainFollowMoveVelocityX or 0
		local moveVelocityZ = self.clientTrainFollowMoveVelocityZ or 0
		local moveVelocityLengthSq = moveVelocityX * moveVelocityX + moveVelocityZ * moveVelocityZ
		local velocityResponse = desiredVelocityLengthSq < moveVelocityLengthSq and SLOW_DOWN_RESPONSE or SPEED_UP_RESPONSE
		local velocityRatio = 1 - math.exp(-velocityResponse * deltaTime)

		moveVelocityX = moveVelocityX + (desiredVelocityX - moveVelocityX) * velocityRatio
		moveVelocityZ = moveVelocityZ + (desiredVelocityZ - moveVelocityZ) * velocityRatio

		local moveForwardSpeed = moveVelocityX * forwardX + moveVelocityZ * forwardZ

		if moveForwardSpeed < 0 then
			moveVelocityX = moveVelocityX - forwardX * moveForwardSpeed
			moveVelocityZ = moveVelocityZ - forwardZ * moveForwardSpeed
		end

		self.clientTrainFollowMoveVelocityX = moveVelocityX
		self.clientTrainFollowMoveVelocityZ = moveVelocityZ

		local correctionRatio = 1 - math.exp(-TARGET_RESPONSE * deltaTime)
		local nextX = current[1] + moveVelocityX * deltaTime
		local nextY = current[2] + dy * correctionRatio
		local nextZ = current[3] + moveVelocityZ * deltaTime
		local moveX = nextX - current[1]
		local moveY = nextY - current[2]
		local moveZ = nextZ - current[3]

		if moveX * moveX + moveY * moveY + moveZ * moveZ > math.epsilon then
			EModelUtils.setAgentPositionXYZ(self, nextX, nextY, nextZ)
		end

		if moveVelocityX * moveVelocityX + moveVelocityZ * moveVelocityZ >= MIN_ROTATION_SPEED * MIN_ROTATION_SPEED then
			motionDirectionX = moveVelocityX
			motionDirectionZ = moveVelocityZ
		end
	end

	if motionDirectionX == nil then
		return
	end

	local rotX, rotY, rotZ, rotW = Quaternion.LookRotationHoriXYZWNoGC(motionDirectionX, motionDirectionZ)

	if rotX then
		EModelUtils.setMotionRotationXYZW(self, rotX, rotY, rotZ, rotW, true)
	end
end

function ClientTrainFollowComponent:requestAddTrainFollowTargetByEcology(targetEntityId, leaderSpacing, memberSpacing, maxCount, followSpeed, duration)
	if not Utils.checkIsAuthorityMaster(self) or string.isNilOrEmpty(targetEntityId) then
		return
	end

	self:serverMsg("RPC_CS_RequestAddTrainFollowTargetByEcology", targetEntityId, leaderSpacing or DEFAULT_LEADER_SPACING, memberSpacing or DEFAULT_MEMBER_SPACING, maxCount or DEFAULT_MAX_COUNT, followSpeed or DEFAULT_FOLLOW_SPEED, duration or 0)
end

function ClientTrainFollowComponent:requestJoinTrainFollowByEcology(targetEntityId, leaderSpacing, memberSpacing, maxCount, followSpeed, duration)
	if not Utils.checkIsAuthorityMaster(self) or string.isNilOrEmpty(targetEntityId) then
		return
	end

	self:serverMsg("RPC_CS_RequestJoinTrainFollowByEcology", targetEntityId, leaderSpacing or DEFAULT_LEADER_SPACING, memberSpacing or DEFAULT_MEMBER_SPACING, maxCount or DEFAULT_MAX_COUNT, followSpeed or DEFAULT_FOLLOW_SPEED, duration or 0)
end

function ClientTrainFollowComponent:requestStopTrainFollowByEcology()
	if not Utils.checkIsAuthorityMaster(self) then
		return
	end

	self:serverMsg("RPC_CS_RequestStopTrainFollowByEcology")
end

function ClientTrainFollowComponent:on_trainSessionId_changed(oldValue, newValue)
	local isSessionIdEmpty = string.isNilOrEmpty(newValue)

	if self.setStateCacheValue then
		self:setStateCacheValue("TRAIN_FOLLOW_ST", not isSessionIdEmpty)
	end

	if isSessionIdEmpty then
		self:exitClientTrainFollow()
	else
		self:enterClientTrainFollow()
	end
end

function ClientTrainFollowComponent:on_trainMemberCount_changed(oldValue, newValue)
	self:setClientTrainFollowLeader(newValue > 0)

	if oldValue == newValue or not Utils.checkIsAuthorityMaster(self) then
		return
	end

	local context = CTRPool.getContext()

	context.oldValue = oldValue
	context.newValue = newValue

	AIControllerUtils.sendAIEvent(self, "OnTrainFollowMemberChangeTrigger", context)
end

function ClientTrainFollowComponent:onEnterSpace()
	self:setClientTrainFollowLeader((self.trainMemberCount or 0) > 0)
end

function ClientTrainFollowComponent:onLeaveSpace()
	self:setClientTrainFollowLeader(false)
	self:exitClientTrainFollow()
end

function ClientTrainFollowComponent:RPC_SC_TrainFollowTarget(sessionId, targetX, targetY, targetZ, tangentX, tangentZ, followSpeed, resetPosition)
	self:setClientTrainFollowTarget(sessionId, targetX, targetY, targetZ, tangentX, tangentZ, followSpeed, resetPosition)
end

function ClientTrainFollowComponent:destroy()
	self:setClientTrainFollowLeader(false)
	self:exitClientTrainFollow()
end

return ClientTrainFollowComponent
