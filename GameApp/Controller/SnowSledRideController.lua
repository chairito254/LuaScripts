-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Controller\\SnowSledRideController.lua

local Class = require("Core.Framework.Class")
local AnimationUtils = require("Common.Utils.AnimationUtils")
local BenchController = require("GameApp.Controller.BenchController")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local Const = require("Common.Const.Const")
local PlayableConst = require("Common.Const.PlayableConst")
local SpecialVehicleRideConst = require("Common.Const.SpecialVehicleRideConst")
local TimerManager = require("Core.Timer.TimerManager")
local VehicleRiderAnimationController = require("GameApp.Controller.VehicleRiderAnimationController")
local VehicleUtils = require("Common.Utils.VehicleUtils")
local MotionState = SpecialVehicleRideConst.MotionState
local AnimationState = VehicleRiderAnimationController.AnimationState
local StartRunState = 4
local MotionStateByAnimation = {
	[AnimationState.IDLE] = MotionState.IDLE,
	[AnimationState.START] = MotionState.MOVE_START,
	[StartRunState] = MotionState.MOVE,
	[AnimationState.LOOP] = MotionState.MOVE,
	[AnimationState.ENDING] = MotionState.MOVE_END
}
local PositionSyncReason = Const.TEMP_POS_SYNC_REASON.SPECIAL_VEHICLE_RIDE
local SnowSledRiderAnimationController = Class.LightClass("SnowSledRiderAnimationController", VehicleRiderAnimationController)

function SnowSledRiderAnimationController:ctor(pawn, animationData, onPhaseChanged)
	SnowSledRiderAnimationController.super.ctor(self, pawn, animationData)

	self.idleKey = PlayableConst.Idle
	self.startRunKey = animationData.startRunAnim and AnimationUtils.getID(animationData.startRunAnim)
	self.onPhaseChanged = onPhaseChanged
end

function SnowSledRiderAnimationController:playPhase(state, key, isLoop)
	local playableState, revision = SnowSledRiderAnimationController.super.playPhase(self, state, key, isLoop)

	if NotNil(playableState) then
		self.onPhaseChanged(state)
	end

	return playableState, revision
end

function SnowSledRiderAnimationController:setMoving(isMoving)
	if self.state == AnimationState.START or self.state == StartRunState then
		self.wantMoving = isMoving

		return
	end

	SnowSledRiderAnimationController.super.setMoving(self, isMoving)
end

function SnowSledRiderAnimationController:playStart()
	local playableState, revision = self:playPhase(AnimationState.START, self.startKey, false)

	if IsNil(playableState) then
		return
	end

	self:bindPhaseEnd(playableState, revision, function()
		if self.wantMoving then
			self:playStartRun()
		else
			self:playIdle()
		end
	end)
end

function SnowSledRiderAnimationController:playStartRun()
	if not self.startRunKey then
		self:playLoop()

		return
	end

	local playableState, revision = self:playPhase(StartRunState, self.startRunKey, false)
	local canBindEnd = self.active and self.playRevision == revision and NotNil(playableState)

	if canBindEnd then
		self:bindPhaseEnd(playableState, revision, function()
			if self.wantMoving then
				self:playLoop()
			else
				self:playIdle()
			end
		end)
	end
end

local function resolveRideController(self)
	local currentController = rawget(self, "curController")

	if currentController and currentController ~= self then
		return currentController
	end

	return self
end

local SnowSledRideController = Class.LightClass("SnowSledRideController", BenchController)

function SnowSledRideController:ctor(pawn, vehicle)
	SnowSledRideController.super.ctor(self, pawn, vehicle)

	self.riderAnimationController = SnowSledRiderAnimationController.new(pawn, self.controllerData.characterAnimation, function(state)
		self:onRiderPhaseChanged(state)
	end)
	self.mountLoopEntered = pawn.characterState == CharacterStateConst.MOUNT or pawn.characterState == CharacterStateConst.MOUNTSPECIAL
	self.driveEnabled = false
	self.airborneCheckTimer = nil
	self.driveInputX = 0
	self.driveInputY = 0
	self.moving = false
	self.exited = false
	self.controlActive = false
end

function SnowSledRideController:isVehicle()
	return true
end

function SnowSledRideController:enter()
	self.exited = false

	self:refreshVehicleRideAuthority()
end

function SnowSledRideController:canDrive()
	return self.pawn.isMainAuthority and self.vehicle:isActiveVehicleRideDriver(self.pawn.actorId) and not self.pawn:isVehicleRideExitPending()
end

function SnowSledRideController:refreshVehicleRideAuthority()
	local authorized = self:canDrive()

	if authorized and not self.controlActive then
		self:activateVehicleControl()
	elseif not authorized and self.controlActive then
		self:deactivateVehicleControl()
	end
end

function SnowSledRideController:clearAirborneCheck()
	if self.airborneCheckTimer then
		TimerManager.delFrameCb(self.airborneCheckTimer)

		self.airborneCheckTimer = nil
	end
end

function SnowSledRideController:startAirborneCheck()
	self:clearAirborneCheck()

	self.airborneCheckTimer = TimerManager.addRepeatNextFrameCb(function()
		if self.exited or not self.controlActive then
			self:clearAirborneCheck()

			return
		end

		self:updateAirborneMotionFromPhysics()
	end)
end

function SnowSledRideController:activateVehicleControl()
	self.controlActive = true

	self.vehicle:setTempPosSync(true, PositionSyncReason)
	self.pawn:setTempPosSync(true, PositionSyncReason)

	if NotNil(self.vehicle.featureVehicle) then
		self.vehicle.featureVehicle:BeginControl(self.pawn.actorId)
	end

	if self.mountLoopEntered then
		self.riderAnimationController:enter(self.moving)
	end

	self:startAirborneCheck()
end

function SnowSledRideController:deactivateVehicleControl()
	local wasActive = self.controlActive

	self:clearAirborneCheck()

	self.controlActive = false

	self.riderAnimationController:exit()

	self.driveEnabled = false
	self.moving = false
	self.driveInputX = 0
	self.driveInputY = 0

	if not wasActive then
		return
	end

	if NotNil(self.vehicle.featureVehicle) then
		self.vehicle.featureVehicle:Drive(0, 0)
		self.vehicle.featureVehicle:EndControl(self.pawn.actorId)
	end

	self.pawn:clearTempPosSync(PositionSyncReason)
	self:setMotionState(MotionState.IDLE)
end

function SnowSledRideController:exit()
	self.exited = true

	self:deactivateVehicleControl()
end

function SnowSledRideController:onRiderPhaseChanged(state)
	self.driveEnabled = state == StartRunState or state == AnimationState.LOOP

	if self.driveEnabled then
		self:updateAirborneMotionFromPhysics()

		if not self.controlActive or self.pawn:isVehicleRideExitPending() then
			return
		end
	end

	self:applyDriveInput()
	self:setMotionState(MotionStateByAnimation[state])
end

function SnowSledRideController:applyDriveInput()
	local featureVehicle = self.vehicle.featureVehicle

	if IsNil(featureVehicle) or not self.controlActive then
		return
	end

	if self.driveEnabled and self.moving and not self.pawn:isVehicleRideExitPending() then
		featureVehicle:Drive(self.driveInputX, self.driveInputY)
	else
		featureVehicle:Drive(0, 0)
	end
end

function SnowSledRideController:setMotionState(motionState)
	if self.pawn then
		self.pawn:reportVehicleRideMotionState(motionState)
	end
end

function SnowSledRideController:checkHandleReachability()
	if not self:canDrive() then
		return false
	end

	if not self.mountLoopEntered or self.pawn.characterState == CharacterStateConst.MOUNTENTER then
		return true
	end

	local featureVehicle = self.vehicle.featureVehicle

	if IsNil(featureVehicle) or featureVehicle:IsDriverHandleReachable(self.pawn.actorId) then
		return true
	end

	self.driveEnabled = false

	featureVehicle:Drive(0, 0)
	self.pawn:requestVehicleRideExit("snow_sled_handle_unreachable")

	return false
end

function SnowSledRideController:updateAirborneMotionFromPhysics()
	if not self:canDrive() then
		return
	end

	local featureVehicle = self.vehicle.featureVehicle

	if IsNil(featureVehicle) then
		return
	end

	if featureVehicle:ConsumeDriverGroundLost() then
		self.pawn:requestVehicleRideExit("driver_ground_lost")
	else
		self:checkHandleReachability()
	end
end

function SnowSledRideController:onVehicleMountLoopEntered()
	self.mountLoopEntered = true

	if self.controlActive then
		self.riderAnimationController:enter(self.moving)
	end
end

function SnowSledRideController:onHandleMove(x, y, z)
	local controller = resolveRideController(self)

	if controller ~= self then
		return controller:onHandleMove(x, y, z)
	end

	local cannotHandleMove = self.exited or not self.controlActive or not self:checkPawn() or self.pawn:isVehicleRideExitPending()

	if cannotHandleMove then
		return
	end

	if not self.mountLoopEntered or self.pawn.characterState == CharacterStateConst.MOUNTENTER then
		return
	end

	self:updateAirborneMotionFromPhysics()

	if not self.controlActive or self.pawn:isVehicleRideExitPending() then
		return
	end

	local deadzone = self.controllerData.inputDeadzone or 0.05
	local hasMoveInput = x * x + y * y > deadzone * deadzone

	self.driveInputX = x
	self.driveInputY = y

	if self.moving ~= hasMoveInput then
		self.moving = hasMoveInput

		if not hasMoveInput then
			self:applyDriveInput()
		end

		self.riderAnimationController:setMoving(hasMoveInput)
	else
		self:applyDriveInput()
	end
end

return SnowSledRideController
