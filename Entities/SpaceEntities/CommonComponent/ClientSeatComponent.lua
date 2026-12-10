-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientSeatComponent.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local class = require("Core.Framework.Class")
local vehicle_data = require("Data.vehicle_data")
local ClientSeatComponent = class.Component("ClientSeatComponent")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Vector3 = Vector3
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local VehicleUtils = require("Common.Utils.VehicleUtils")
local vehicle_seat_data = require("Data.vehicle_seat_data")
local vehicle_seat_attach_data = require("Data.vehicle_seat_attach_data")
local item_attach_data = require("Data.item_attach_data")
local MessageName = require("Const.MessageName")
local ConflictTypes = require("Common.ConflictTypes")
local InteractionConst = require("Common.Const.InteractionConst")
local ClientConst = require("Const.ClientConst")
local AddressDataConst = require("Const.AddressDataConst")
local NoticeDef = require("Common.NoticeDef")
local SysConfigData = require("Data.sys_config_data")

local function getSeatAttachId(seatData, attachType)
	if attachType == "player" then
		return seatData.playerAttachId
	elseif attachType == "homePet" then
		return seatData.homePetAttachId or seatData.petAttachId
	end

	return seatData.petAttachId
end

function ClientSeatComponent:ctor()
	return
end

function ClientSeatComponent:init(dict)
	return true
end

function ClientSeatComponent:EVENT_onModelLoaded()
	if self.entityMap then
		for k, v in pairs(self.entityMap) do
			local entity = pg.getEntityByActorId(k)

			if entity and entity.refreshVehicle then
				entity:refreshVehicle()
			end
		end
	end

	self:refreshFullSeatEffect()
	self:refreshVehicleRideSound()
end

function ClientSeatComponent:start()
	self:refreshVehicleRideSound()
end

function ClientSeatComponent:refreshVehicleRideSound()
	local controllerData = self:getVehicleConfig().controllerData
	local sound = controllerData and controllerData.rideSound
	local passengerCount = self.vehicleBodyAnimationPassengerCount or 0

	if string.isNilOrEmpty(sound) or passengerCount == 0 then
		self:stopVehicleRideSound()

		return
	end

	local emitter = self.eModel and self.eModel.audioEmitter

	if IsNil(emitter) then
		self:stopVehicleRideSound()

		return
	end

	if self.vehicleRideSound == sound and self.vehicleRideSoundEmitter == emitter then
		return
	end

	self:stopVehicleRideSound()

	self.vehicleRideSound = sound
	self.vehicleRideSoundEmitter = emitter
	self.vehicleRideSoundFadeOutTime = controllerData.rideSoundFadeOutTime or 0.5

	pg.game.audio:playEventWithFadeIn(sound, emitter, controllerData.rideSoundFadeInTime or 0.5)
end

function ClientSeatComponent:stopVehicleRideSound()
	local sound = self.vehicleRideSound
	local emitter = self.vehicleRideSoundEmitter
	local fadeOutTime = self.vehicleRideSoundFadeOutTime

	self.vehicleRideSound = nil
	self.vehicleRideSoundEmitter = nil
	self.vehicleRideSoundFadeOutTime = nil

	if sound and NotNil(emitter) then
		pg.game.audio:stopEvent(sound, emitter, fadeOutTime, true)
	end
end

function ClientSeatComponent:EVENT_OnModelVisibleChange(visible)
	local effectIds = self.vehicleBodyEffectIds
	local eModel = self.eModel

	if effectIds and eModel then
		for _, effectId in ipairs(effectIds) do
			eModel:SetEffectVisibleById(Const.COMPONENT_INDEX_EFFECT, effectId, visible)
		end
	end

	for k, v in pairs(self.entityMap) do
		local entity = pg.getEntityByActorId(k)

		if entity and entity.refreshMountVisible then
			entity:refreshMountVisible()
		end
	end
end

function ClientSeatComponent:getSeatInteractionList()
	local vehicleConfig = self:getVehicleConfig()
	local enterInteractId = vehicleConfig.enterInteractId
	local isRidePassenger = vehicleConfig.specialVehicleRide == true and not self:isVehicleRideOwner(pg.me.uid)

	if enterInteractId then
		return {
			{
				checkEntity = true,
				actionPrototypeId = enterInteractId,
				actionName = isRidePassenger and pg.getGameString("VEHICLE_RIDE_APPLY") or nil,
				overrideType = InteractionConst.INTERACTION_TYPE_SWITCH,
				globalId = self:getGlobalId(),
				interactFunc = function()
					if VehicleUtils.isPetOnlyVehicle(self) and Utils.isPlayer(pg.pawn) then
						self:tryMountCurrentPet(pg.pawn)
					else
						self:tryMount(pg.pawn)
					end
				end,
				canInteractiveFunc = function()
					if not self:checkBodyAnimationAllowsMount() then
						return false
					end

					if (pg.pawn.onVehicleActorId or 0) ~= 0 then
						return false
					end

					local vehicleConfig = self:getVehicleConfig()

					if vehicleConfig.specialVehicleRide == true then
						if isRidePassenger and not self:canApplySpecialVehicleRide() then
							return false
						end

						if pg.pawn:SWIM_ST() then
							return false
						end

						return pg.pawn:checkEnterVehicle(true, vehicleConfig.enterConflictType)
					end

					return pg.pawn:checkEnterVehicle(true, vehicleConfig.enterConflictType)
				end
			}
		}
	end
end

function ClientSeatComponent:canApplySpecialVehicleRide()
	if not self:isActiveVehicleRideDriver(self.vehicleRideDriverActorId) then
		return false
	end

	local pawn = pg.pawn

	if pawn then
		if Utils.isPet(pawn) and pawn.isInControl then
			return false
		end

		if pawn.isControllingPet and pawn:isControllingPet() then
			return false
		end
	end

	local seats = self:getVehicleConfig().seats
	local driverSeatIndex = SysConfigData.VehicleRideDriverSeatIndex or 1
	local playerMask = 2^Const.ACTOR_TYPE_PLAYER

	for seatIndex, seatId in ipairs(seats) do
		local seatData = vehicle_seat_data[seatId]
		local isPlayerSeat = bit.band(seatData.actorFilter, playerMask) ~= 0

		if seatIndex ~= driverSeatIndex and isPlayerSeat then
			local occupantId = self:getActorOnSeat(seatIndex)

			if not occupantId or occupantId == 0 then
				return true
			end

			local occupant = pg.getEntityByActorId(occupantId)

			if occupant and Utils.isPet(occupant) then
				return true
			end
		end
	end

	return false
end

function ClientSeatComponent:checkBodyAnimationAllowsMount()
	if self.canMountByBodyAnimation then
		return self:canMountByBodyAnimation()
	end

	return true
end

function ClientSeatComponent:tryMountCurrentPet(player)
	if not self:checkBodyAnimationAllowsMount() then
		return
	end

	if not player.isMainAuthority or not player.isMainPlayer then
		return
	end

	if (player.onVehicleActorId or 0) ~= 0 then
		return
	end

	if player.checkEnterVehicle and not player:checkEnterVehicle(nil, self:getVehicleConfig().enterConflictType) then
		return
	end

	local pet = player:getCurPetEntity()

	if not pet or not pet.checkSummon or not pet:checkSummon() then
		pg.global.showBubbleMessage(NoticeDef.VEHICLE_MOUNT_FAIL_PLAYER_NO_PET)

		return
	end

	if pet.isInControl then
		return
	end

	local playerPos = player:getPosition()
	local vehiclePos = self:getPosition()
	local dist = Vector3.Distance(playerPos, vehiclePos)

	if dist > 10 then
		pg.global.showBubbleMessage(NoticeDef.ERROR_INVALID_DISTANCE)

		return
	end

	local seatIndex, failReason = self:getClosestSeat(pet)

	pet:mountVehicle(self.actorId, seatIndex)
end

function ClientSeatComponent:tryPetMount(pet, seatIndex)
	if not self:checkBodyAnimationAllowsMount() then
		return false, "vehicle body animation is stopping"
	end

	if not Utils.isHomePet(pet) or not self.getVehicleConfig then
		return false, "invalid home pet or furniture"
	end

	if not self.eModel or not self.eModel then
		return false, "pet or furniture model is not loaded"
	end

	local vehicleConfig = self:getVehicleConfig()
	local seatId = vehicleConfig.seats and vehicleConfig.seats[seatIndex]
	local seatData = seatId and vehicle_seat_data[seatId]
	local attachId = seatData and getSeatAttachId(seatData, "homePet")

	if not attachId then
		return false, "seat does not support pet attachment"
	end

	if self.getActorOnSeat and self:getActorOnSeat(seatIndex) then
		return false, "seat is occupied"
	end

	pet:mountVehicle(self.actorId, seatIndex)

	return true
end

local function isLinkSwitching(ent)
	local owner = ent

	if Utils.isPet(ent) and ent.getMasterEntity then
		owner = ent:getMasterEntity() or ent
	end

	if not owner then
		return false
	end

	return owner.isInLinkAnim or owner.isInSwitchFlying
end

function ClientSeatComponent:tryMount(ent)
	if not self:checkBodyAnimationAllowsMount() then
		return
	end

	if isLinkSwitching(ent) then
		return
	end

	if Utils.isPlayer(ent) and ent.isControllingPet and ent:isControllingPet() then
		return
	end

	if ent.onVehicleActorId and ent.onVehicleActorId ~= 0 then
		return
	end

	local vehicleConfig = self:getVehicleConfig()
	local isSpecialVehicleRide = vehicleConfig.specialVehicleRide == true

	if isSpecialVehicleRide and Utils.isPet(ent) and ent.isInControl then
		pg.global.showBubbleMessage(NoticeDef.VEHICLE_EXCHANGE_SEAT_INVAILD_SEAT)

		return
	end

	local isRidePassenger = isSpecialVehicleRide and not self:isVehicleRideOwner(pg.me.uid)

	if isRidePassenger and not self:canApplySpecialVehicleRide() then
		return
	end

	if isSpecialVehicleRide and ent:SWIM_ST() then
		return
	end

	if ent.checkEnterVehicle and not ent:checkEnterVehicle(nil, vehicleConfig.enterConflictType) then
		return
	end

	local playerPos = ent:getPosition()
	local vehiclePos = self:getPosition()
	local dist = Vector3.Distance(playerPos, vehiclePos)
	local mountDistance = 10

	mountDistance = isSpecialVehicleRide and vehicleConfig.specialVehicleRideInteractDistance or mountDistance

	if mountDistance < dist then
		if ent.isMainAuthority then
			pg.global.showBubbleMessage(NoticeDef.ERROR_INVALID_DISTANCE)
		end

		return
	end

	if Utils.isPet(ent) then
		if ent.isMainAuthority and ent:getMasterEntity().isMainPlayer and ent.isInControl then
			self:tryMountInControl(ent)
		end
	elseif Utils.isPlayer(ent) then
		if self.isManagedVehicleRide and self:isManagedVehicleRide() then
			if ent.isMainAuthority and ent.isMainPlayer then
				if self:isVehicleRideOwner(ent.uid) then
					ent:mainPlayerMountVehicle(self.actorId)
				else
					ent:applyRideVehicle(self.actorId)
				end
			end
		elseif ent.isMainAuthority and ent.isMainPlayer then
			ent:mountVehicle(self.actorId, (self:getClosestSeat(ent)))
		end
	else
		ent:mountVehicle(self.actorId, (self:getClosestSeat(ent)))
	end
end

function ClientSeatComponent:tryMountInControl(petEnt)
	local player = petEnt:getMasterEntity()
	local seatIndex, failReason = self:getClosestSeat(petEnt)
	local seatId = seatIndex ~= 0 and self:getVehicleConfig().seats[seatIndex] or nil
	local seatConf = seatId and vehicle_seat_data[seatId] or nil

	if not seatConf or not seatConf.petInControl then
		if failReason == NoticeDef.VEHICLE_EXCHANGE_SEAT_INVAILD_SEAT then
			pg.global.showBubbleMessage(failReason)
		end

		return
	end

	local needSwitchToPlayer = seatConf.autoSwitchToPlayer or player.inExploreState
	local actorFilter = seatConf.actorFilter or 0
	local canPlayerSit = bit.band(2^Const.ACTOR_TYPE_PLAYER, actorFilter) ~= 0
	local canPetSit = bit.band(2^Const.ACTOR_TYPE_PET, actorFilter) ~= 0 or VehicleUtils.isSeatUnitWhitelisted(petEnt, seatConf)

	if needSwitchToPlayer and canPlayerSit then
		player:requestSwitchToPlayer(Const.CLIENT_SWITCH_REASON.Vehicle, {
			[ConflictTypes.FALL_ST] = true
		}, function()
			if not self.eModel then
				return
			end

			player:mountVehicle(self.actorId, (self:getClosestSeat(player)))
		end)
	elseif canPetSit then
		petEnt:mountVehicle(self.actorId, seatIndex)
	else
		pg.global.showBubbleMessage(NoticeDef.VEHICLE_EXCHANGE_SEAT_INVAILD_SEAT)
	end
end

function ClientSeatComponent:entityMount(entity, seatId)
	if self.onEntityMount then
		self:onEntityMount(entity, seatId)
	end
end

function ClientSeatComponent:entityDismount(entity, seatId)
	if self.onEntityDismount then
		self:onEntityDismount(entity, seatId)
	end
end

function ClientSeatComponent:doSkill1()
	if self.onDoSkill1 then
		self:onDoSkill1()
	end
end

function ClientSeatComponent:doSkill2()
	if self.onDoSkill2 then
		self:onDoSkill2()
	end
end

local FixedCameraMode = require("GameApp.Camera.CameraMode.FixedCameraMode")
local CameraConst = require("GameApp.Camera.CameraConst")

function ClientSeatComponent:enterControl()
	if self.vehicleCam ~= nil then
		self.vehicleCam:onCanceled()

		self.vehicleCam.cameraMode.defaultBlendTime = 0.5

		pg.game.camera:removeCamera(self.vehicleCam)

		self.vehicleCam = nil
	end

	local camLocalPos = self:getVehicleConfig().fixCameraPos
	local camLocalDir = self:getVehicleConfig().fixCameraDir

	if camLocalPos then
		local _cpx, _cpy, _cpz = self.eModel:PositionAgentTransformPointEx(camLocalPos[1], camLocalPos[2], camLocalPos[3])
		local _cdx, _cdy, _cdz = self.eModel:PositionAgentTransformDirectionEx(camLocalDir[1], camLocalDir[2], camLocalDir[3])
		local camPos = Vector3.New(_cpx, _cpy, _cpz)
		local camDir = Vector3.New(_cdx, _cdy, _cdz)
		local cam = FixedCameraMode.new()

		self.vehicleCam = cam

		cam:setPosition(camPos)
		cam:setRotation(Quaternion.LookRotation(camDir, Vector3.up))
		cam:setCameraName("vehicleCam")

		cam.cameraMode.defaultBlendTime = 0.5

		cam:setFov(self:getVehicleConfig().fixCameraFov)
		pg.game.camera:addCamera(cam, CameraConst.PRIORITY_VEHICLE)
	end

	if self.onEnterControl then
		self:onEnterControl()
	end
end

function ClientSeatComponent:exitControl()
	if self.onExitControl then
		self:onExitControl()
	end

	if self.vehicleCam ~= nil then
		self.vehicleCam:onCanceled()

		self.vehicleCam.cameraMode.defaultBlendTime = 0.5

		pg.game.camera:removeCamera(self.vehicleCam)

		self.vehicleCam = nil
	end
end

function ClientSeatComponent:isFreeRotation()
	return self:getVehicleConfig().isFreeRotation or false
end

function ClientSeatComponent:getClosestSeat(ent)
	local closeDist = 999999
	local closeSeatIndex = 0
	local switchToPlayerDist = 999999
	local switchToPlayerSeatIndex = 0
	local failReason
	local isInControlPet = Utils.isPet(ent) and ent.isInControl
	local masterPlayer = isInControlPet and ent:getMasterEntity() or nil

	for seatIndex, seatId in ipairs(self:getVehicleConfig().seats) do
		local seatData = vehicle_seat_data[seatId]

		if seatData then
			local actorFilter = seatData.actorFilter or 0
			local canPlayerSit = bit.band(2^Const.ACTOR_TYPE_PLAYER, actorFilter) ~= 0
			local switchTriggered = isInControlPet and (seatData.autoSwitchToPlayer or masterPlayer and masterPlayer.inExploreState)
			local useAsPlayer = Utils.isPlayer(ent) or switchTriggered and canPlayerSit
			local isSwitchToPlayerSeat = switchTriggered and canPlayerSit
			local attachData = useAsPlayer and vehicle_seat_attach_data[seatData.playerAttachId] or vehicle_seat_attach_data[seatData.petAttachId]

			if useAsPlayer then
				attachData = attachData and VehicleUtils.getGenderPresentation(attachData, masterPlayer or ent)
			end

			local canSit = true
			local actorCheck = VehicleUtils.isSeatActorAllowed(ent, seatData) or seatData.petInControl and ent.actorType == Const.ACTOR_TYPE_PET

			if not actorCheck then
				canSit = false
				failReason = failReason or NoticeDef.VEHICLE_EXCHANGE_SEAT_INVAILD_SEAT
			end

			if self:getActorOnSeat(seatIndex) then
				canSit = false

				if actorCheck and attachData then
					failReason = NoticeDef.VEHICLE_MOUNT_FAIL_SEAT_USED
				end
			end

			if canSit and attachData then
				local skeletonView = self.eModel and self.eModel.skeletonView

				if skeletonView then
					local valid, matrix = skeletonView:TryGetBoneMatrix(attachData.seatHP)

					if valid then
						local bonePos = matrix:MultiplyPoint(attachData.offset)
						local dist = Vector3.Distance(bonePos, pg.pawn:getPosition())

						if isSwitchToPlayerSeat and dist < switchToPlayerDist then
							switchToPlayerDist = dist
							switchToPlayerSeatIndex = seatIndex
						elseif not isSwitchToPlayerSeat and dist < closeDist then
							closeDist = dist
							closeSeatIndex = seatIndex
						end
					elseif isSwitchToPlayerSeat and switchToPlayerSeatIndex == 0 then
						switchToPlayerSeatIndex = seatIndex
					elseif not isSwitchToPlayerSeat and closeSeatIndex == 0 then
						closeSeatIndex = seatIndex
					end
				end
			end
		end
	end

	closeSeatIndex = switchToPlayerSeatIndex ~= 0 and switchToPlayerSeatIndex or closeSeatIndex

	if closeSeatIndex ~= 0 then
		failReason = nil
	end

	return closeSeatIndex, failReason
end

function ClientSeatComponent:getActorOnSeat(index)
	for k, v in pairs(self.entityMap) do
		if v == index then
			return k
		end
	end
end

function ClientSeatComponent:anyActor()
	for _, _ in pairs(self.entityMap or EMPTY_TABLE) do
		return true
	end

	return false
end

function ClientSeatComponent:anyMainActor()
	for k, _ in pairs(self.entityMap or EMPTY_TABLE) do
		local entity = pg.getEntityByActorId(k)

		if entity ~= nil and (entity.isMainPlayer == true or entity.isMainPet == true) then
			return true
		end
	end

	return false
end

function ClientSeatComponent:getVehicleConfig()
	if self.vehicleId == nil then
		return {}
	end

	return vehicle_data[self.vehicleId] or {}
end

function ClientSeatComponent:getSeatWorldPositionBySeatIndex(seatIndex, attachType, passenger)
	local skeletonView = self.eModel and self.eModel.skeletonView

	if not skeletonView then
		return nil
	end

	local seats = self:getVehicleConfig().seats or {}

	if seats[seatIndex] then
		local seatData = vehicle_seat_data[seats[seatIndex]]

		if seatData then
			local attachId = getSeatAttachId(seatData, attachType)

			if attachId then
				local attachData = vehicle_seat_attach_data[attachId]

				if attachType == "player" then
					attachData = attachData and VehicleUtils.getGenderPresentation(attachData, passenger or pg.me)
				end

				if attachData and attachData.seatHP then
					local valid, matrix = skeletonView:TryGetBoneMatrix(attachData.seatHP)

					if valid then
						return matrix:MultiplyPoint(attachData.offset or {
							0,
							0,
							0
						})
					end
				end
			end
		end
	end

	return nil
end

function ClientSeatComponent:getSeatWorldPositionMap(attachType, passenger)
	local skeletonView = self.eModel and self.eModel.skeletonView

	if not skeletonView then
		return {}, string.format("vehicle model is not loaded, vehicleId=%s", tostring(self.id))
	end

	local result = {}

	attachType = attachType or "pet"

	local seats = self:getVehicleConfig().seats or {}

	for _, seatId in ipairs(seats) do
		local seatData = vehicle_seat_data[seatId]

		if seatData then
			local attachId = getSeatAttachId(seatData, attachType)

			if attachId then
				local attachData = vehicle_seat_attach_data[attachId]

				if attachType == "player" then
					attachData = attachData and VehicleUtils.getGenderPresentation(attachData, passenger or pg.me)
				end

				if attachData and attachData.seatHP then
					local valid, matrix = skeletonView:TryGetBoneMatrix(attachData.seatHP)

					if valid then
						result[seatId] = matrix:MultiplyPoint(attachData.offset or {
							0,
							0,
							0
						})
					end
				end
			end
		end
	end

	return result
end

function ClientSeatComponent:on_entityMap_changed(oldv, newv)
	if self.setIsOtherPlaying then
		self:setIsOtherPlaying(self:anyActor() == true and self:anyMainActor() ~= true)
	end

	self:refreshFullSeatEffect()
	facade:SendMessageCommand(MessageName.ON_CEHICLE_SEAT_MAP_CHANGED)
end

function ClientSeatComponent:on_entityCount_changed(oldv, newv)
	if LoggerManager.checkLogger(LoggerConst.INFO) then
		self.logger:info("entityCount changed from %s to %s", oldv, newv)
	end

	self:refreshFullSeatEffect()
end

function ClientSeatComponent:stopFullSeatEffect()
	if self.fullSeatEffectId ~= nil and self.fullSeatEffectId ~= 0 then
		pg.game.effect:stopEffect(0, self.fullSeatEffectId)

		self.fullSeatEffectId = nil
	end
end

function ClientSeatComponent:playFullSeatEffect(effectKey)
	if string.isNilOrEmpty(effectKey) == true then
		return nil
	end

	if string.startsWith(effectKey, "$") == true or string.endsWith(effectKey, ".prefab") == true then
		return pg.game.effect:playRawEffectAt(nil, effectKey, self:getPosition(), {
			duration = -1
		})
	end

	return pg.game.effect:playEffectAt(nil, effectKey, self:getPosition(), Quaternion.Euler(0, 0, 0):ToEulerAngles(), nil)
end

function ClientSeatComponent:getFullSeatPlayerCount()
	local count = 0

	for actorId, _ in pairs(self.entityMap or EMPTY_TABLE) do
		local ent = pg.getEntityByActorId(actorId)

		if ent ~= nil and Utils.isPlayer(ent) == true then
			count = count + 1
		end
	end

	return count
end

function ClientSeatComponent:getFullSeatCapacity(vehicleConfig)
	local playerSeatCount = 0

	for _, seatId in ipairs(vehicleConfig.seats or EMPTY_TABLE) do
		local seatData = vehicle_seat_data[seatId]

		if seatData ~= nil and bit.band(2^Const.ACTOR_TYPE_PLAYER, seatData.actorFilter or 0) ~= 0 then
			playerSeatCount = playerSeatCount + 1
		end
	end

	if playerSeatCount > 0 then
		return playerSeatCount, self:getFullSeatPlayerCount()
	end

	return vehicleConfig.capacityLimit or #(vehicleConfig.seats or {}), self.entityCount or 0
end

function ClientSeatComponent:refreshFullSeatEffect()
	local vehicleConfig = self:getVehicleConfig()
	local effectKey = vehicleConfig.fullSeatEffect

	if string.isNilOrEmpty(effectKey) == true then
		self:stopFullSeatEffect()

		return
	end

	local capacityLimit, entityCount = self:getFullSeatCapacity(vehicleConfig)

	if capacityLimit <= 0 then
		self:stopFullSeatEffect()

		return
	end

	if capacityLimit <= entityCount then
		if self.fullSeatEffectId == nil or self.fullSeatEffectId == 0 then
			self.fullSeatEffectId = self:playFullSeatEffect(effectKey)
		end
	else
		self:stopFullSeatEffect()
	end
end

function ClientSeatComponent:getSeatMountAttachInfo(actorId)
	local seatIndex = self.entityMap[actorId]

	if not seatIndex then
		return nil
	end

	local seatId = self:getVehicleConfig().seats[seatIndex]

	if not seatId then
		return nil
	end

	local seatData = vehicle_seat_data[seatId]
	local ent = pg.getEntityByActorId(actorId)

	if not seatData or not ent then
		return nil
	end

	if Utils.isPlayer(ent) or Utils.isPet(ent) or Utils.isHomePet(ent) or Utils.isPuppet(ent) then
		local attachData = ent:getSeatAttachData(seatId)

		if attachData then
			return ent:buildVehicleMountAttachInfo(self, attachData)
		end
	elseif Utils.isChest(ent) or Utils.isEnvObj(ent) then
		return item_attach_data[seatData.itemAttachId]
	end
end

function ClientSeatComponent:destroy()
	self:stopVehicleRideSound()
	self:stopFullSeatEffect()
end

function ClientSeatComponent:checkEnableMountAnimState()
	if self:getVehicleConfig().disableSyncAnimState then
		return false
	end

	return true
end

function ClientSeatComponent:syncChildMountAnimState()
	if not self:checkEnableMountAnimState() then
		return false
	end

	local syncState

	if self.getMountAnimSyncState then
		syncState = self:getMountAnimSyncState()
	end

	for k, v in pairs(self.entityMap) do
		local entity = pg.getEntityByActorId(k)

		if entity and entity.syncMountAnimState then
			entity:syncMountAnimState(true, syncState)
		end
	end
end

return ClientSeatComponent
