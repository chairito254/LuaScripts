-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Input\\Ps5FlightControl.lua

local Ps5FlightControl = {}

Ps5FlightControl.__index = Ps5FlightControl

local WHEEL, AIRCRAFT = 1, 2
local TURN_DEGREES_PER_SECOND = 100
local ATTITUDE_FOLLOW_SECONDS, ATTITUDE_LEVEL_SECONDS = 0.35, 0.75
local ATTITUDE_REVERSE_BRAKE_SECONDS = 0.1
local BANK_FOLLOW_SECONDS, BANK_LEVEL_SECONDS = 0.12, 0.1
local BANK_REBOUND_AXIS, BANK_REVERSE_CONFIRM_SECONDS = 0.08, 0.08
local CAMERA_PITCH_TIME_CONSTANT = 0.18
local BANK_ALIGN_QUIET_DEGREES, BANK_ALIGN_FULL_DEGREES = 1.5, 12
local MOTION_NEUTRAL = 0.05

local function clampAxis(v)
	return math.max(-1, math.min(1, v))
end

local function targetAxis(v)
	return math.abs(v) <= MOTION_NEUTRAL and 0 or clampAxis(v)
end

local function follow(current, target, dt)
	if current * target < 0 then
		local stopTime = math.abs(current) * ATTITUDE_REVERSE_BRAKE_SECONDS

		if dt < stopTime then
			return current * (1 - dt / stopTime)
		end

		current, dt = 0, dt - stopTime
	end

	local step = dt / (target == 0 and ATTITUDE_LEVEL_SECONDS or ATTITUDE_FOLLOW_SECONDS)

	if current < target then
		return math.min(current + step, target)
	end

	return math.max(current - step, target)
end

local function followBank(current, target, dt)
	local tau = target == 0 and BANK_LEVEL_SECONDS or BANK_FOLLOW_SECONDS
	local remaining = (current - target) * math.exp(-dt / tau)

	if math.abs(remaining) < 0.001 then
		return target
	end

	return target + remaining
end

local function bankIntent(self, target, dt)
	if self.lastBankInput * target < 0 and self.roll * target < 0 and math.abs(self.roll) > 0.02 then
		self.returnSide, self.reverseTime = self.roll, 0
	end

	self.lastBankInput = target

	if target == 0 then
		self.returnSide = self.roll ~= 0 and self.roll or nil
		self.reverseTime = 0
	elseif self.returnSide and self.returnSide * target < 0 and math.abs(target) <= BANK_REBOUND_AXIS then
		self.reverseTime = self.reverseTime + math.min(dt, 0.03333333333333333)

		if self.reverseTime < BANK_REVERSE_CONFIRM_SECONDS then
			return 0
		end

		self.returnSide = nil
	else
		self.returnSide = nil
	end

	return target
end

function Ps5FlightControl.new(controllerIndex)
	return setmetatable({
		controllerIndex = controllerIndex
	}, Ps5FlightControl)
end

function Ps5FlightControl:setPitchOrbit(orbit)
	local prev = self.pitchOrbit

	if prev ~= orbit then
		if prev then
			if prev.minPitch == -90 then
				prev.minPitch = self.savedMinPitch
			end

			if prev.maxPitch == 90 then
				prev.maxPitch = self.savedMaxPitch
			end
		end

		self.pitchOrbit = orbit

		if orbit then
			self.savedMinPitch, self.savedMaxPitch = orbit.minPitch, orbit.maxPitch
		end
	end

	if orbit then
		if orbit.minPitch ~= -90 then
			self.savedMinPitch, orbit.minPitch = orbit.minPitch, -90
		end

		if orbit.maxPitch ~= 90 then
			self.savedMaxPitch, orbit.maxPitch = orbit.maxPitch, 90
		end
	end
end

function Ps5FlightControl:clear()
	self:setPitchOrbit(nil)

	if self.pawn and not self.pawn.isDestroyed then
		self.pawn:clearPs5FlightMotionVertical()
	end

	self.pawn, self.mode = nil
	self.orbit, self.orbitPawnYaw = nil
	self.roll, self.pitch, self.manualYawOffset = 0, 0, 0
	self.returnSide, self.reverseTime, self.lastBankInput = nil, 0, 0
	self.gyroStickAngle, self.releaseAlignment = nil
	self.angleRecoveryArmed = false
end

function Ps5FlightControl:armAngleRecovery()
	self.angleRecoveryArmed = true
end

function Ps5FlightControl:update(pawn, valid, turn, vertical, manualX, manualY, dt, cameraYaw, canRotate, mode, orbit, pitchUpDegrees, manualLook)
	if not valid or not pawn or pawn.isDestroyed or not pawn.eModel or mode ~= WHEEL and mode ~= AIRCRAFT or not dt or not (dt > 0) or not (dt <= 0.5) or pawn.isMotionDisable and pawn:isMotionDisable() or pawn.checkIsMotionDisableByAnim and pawn:checkIsMotionDisableByAnim() then
		self:clear()

		return
	end

	local angleRecovered = self.angleRecoveryArmed

	if self.pawn ~= pawn or self.mode ~= mode then
		self:clear()

		self.pawn, self.mode = pawn, mode
	end

	self.angleRecoveryArmed = false

	local moveBlocked = pawn.checkMove and pawn.canMove and not pawn:checkMove() and not pawn:canMove()

	if moveBlocked and (not pawn.canRotate or not pawn:canRotate()) then
		self:clear()

		return
	end

	if UNITY_EDITOR and CS.UnityEngine.Application.platform == CS.UnityEngine.RuntimePlatform.WindowsEditor then
		turn, vertical = -turn, -vertical
	end

	local plane = mode == AIRCRAFT
	local mapAxis = plane and clampAxis or targetAxis

	turn, vertical = mapAxis(turn), mapAxis(vertical)

	if not canRotate then
		turn, self.roll = 0, 0
	end

	if moveBlocked then
		vertical, self.pitch = 0, 0
	end

	local levelling = false

	if plane then
		turn = bankIntent(self, turn, dt)
		levelling = turn == 0
		self.roll, self.pitch = followBank(self.roll, turn, dt), follow(self.pitch, vertical, dt)
		turn, vertical = self.roll, self.pitch
	end

	local step = TURN_DEGREES_PER_SECOND * dt
	local yaw = pawn:getYaw()
	local x, y = manualX or 0, manualY or 0
	local magnitude = math.min(1, math.sqrt(x * x + y * y))
	local manualTurn, stickAngle = 0, math.deg(math.atan2(x, y))
	local holdHeading = false
	local poseStickWeight = 1

	if levelling and canRotate and magnitude > 0 and self.gyroStickAngle then
		local previous = self.releaseAlignment or 1
		local alignment = math.max(0, math.cos(math.rad(stickAngle - self.gyroStickAngle)))

		if previous < 1e-06 or alignment < 1e-06 then
			self.manualYawOffset = 0
		elseif alignment < previous then
			self.manualYawOffset = self.manualYawOffset * (alignment / previous)
		end

		self.releaseAlignment = math.min(previous, alignment)
		holdHeading = math.abs(self.manualYawOffset) > 1e-06

		if not holdHeading then
			self.manualYawOffset = 0
		end
	end

	if magnitude > 0 and canRotate then
		local target = cameraYaw + stickAngle + self.manualYawOffset
		local error = (target - yaw + 180) % 360 - 180

		manualTurn = math.max(-magnitude, math.min(magnitude, error / step))

		if levelling then
			poseStickWeight = math.max(0, math.min(1, (math.abs(error) - BANK_ALIGN_QUIET_DEGREES) / (BANK_ALIGN_FULL_DEGREES - BANK_ALIGN_QUIET_DEGREES)))
		end
	end

	local combined = clampAxis(manualTurn + turn)

	if turn ~= 0 and magnitude > 0 and canRotate then
		self.manualYawOffset = (self.manualYawOffset + turn * step + 180) % 360 - 180

		if not levelling then
			self.gyroStickAngle, self.releaseAlignment = plane and stickAngle or nil
		end
	elseif not holdHeading then
		self.manualYawOffset = 0
		self.gyroStickAngle, self.releaseAlignment = nil
	end

	if moveBlocked then
		pawn:clearPs5FlightMotionVertical()
	else
		local poseBank = plane and turn + (combined - turn) * poseStickWeight or nil

		pawn:setPs5FlightMotionVertical(vertical, angleRecovered, poseBank, plane and vertical or nil)
	end

	if turn ~= 0 or holdHeading then
		local radians = math.rad(yaw + combined * step - cameraYaw)

		pawn.eModel:OnHandleMoveDirection(self.controllerIndex, math.sin(radians), math.cos(radians), 0, false)
	end

	self:updateOrbit(plane and canRotate and orbit or nil, manualLook, pitchUpDegrees, yaw, step, turn, combined, magnitude, dt, holdHeading)
end

function Ps5FlightControl:updateOrbit(orbit, manualLook, pitchUpDegrees, yaw, step, turn, combined, magnitude, dt, holdHeading)
	local hasPitch = type(pitchUpDegrees) == "number" and math.abs(pitchUpDegrees) < math.huge

	self:setPitchOrbit(hasPitch and orbit or nil)

	if manualLook then
		orbit = nil
	end

	local delta = 0

	if orbit and self.orbit == orbit and self.orbitPawnYaw then
		local measured = (yaw - self.orbitPawnYaw + 180) % 360 - 180

		if math.abs(measured) > 0.0001 and math.abs(measured) <= math.max(12, 2 * step) then
			delta = measured
		end
	end

	if orbit and (hasPitch or delta ~= 0) then
		local dir = orbit:GetControlDir()
		local x = dir.x

		if hasPitch then
			local current = (dir.x + 180) % 360 - 180
			local target = math.max(-90, math.min(90, -pitchUpDegrees))
			local gap = target - current

			x = math.abs(gap) < 0.01 and target or current + gap * (1 - math.exp(-dt / CAMERA_PITCH_TIME_CONSTANT))
		end

		if math.abs(dir.x - x) > 0.0001 or delta ~= 0 then
			dir.x, dir.y = x, dir.y + delta

			orbit:SetControlDir(dir)
		end

		if delta ~= 0 and (turn ~= 0 or holdHeading) and magnitude > 0 then
			self.manualYawOffset = (self.manualYawOffset - delta + 180) % 360 - 180
		end
	end

	self.orbit = turn ~= 0 and combined ~= 0 and orbit or nil
	self.orbitPawnYaw = self.orbit and yaw or nil
end

return Ps5FlightControl
