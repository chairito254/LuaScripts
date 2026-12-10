-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\VehicleUtils.lua

local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local vehicle_seat_data = require("Data.vehicle_seat_data")
local PetPrototypeData = require("Data.pet_prototype_data")
local VehicleUtils = {}

function VehicleUtils.getGenderPresentation(config, entity)
	if not Utils.isPlayer(entity) then
		return config
	end

	local gender = entity:getTemplateData().gender
	local overrides

	if gender == Const.GENDER_TYPE_MALE then
		overrides = config.maleOverrides
	elseif gender == Const.GENDER_TYPE_FEMALE then
		overrides = config.femaleOverrides
	end

	if not overrides then
		return config
	end

	local presentation = {}

	for key, value in pairs(config) do
		presentation[key] = value
	end

	for key, value in pairs(overrides) do
		presentation[key] = value
	end

	return presentation
end

local PUPPET_SEAT_FILTER_BIT = {
	WILD_MONSTER = 2,
	HOME_PET = 1,
	BOSS = 16,
	ELITE = 8,
	NPC = 4
}

function VehicleUtils.getPuppetSeatFilterBit(entity)
	if Utils.isHomePet(entity) then
		return PUPPET_SEAT_FILTER_BIT.HOME_PET
	elseif Utils.isNpc(entity) then
		return PUPPET_SEAT_FILTER_BIT.NPC
	elseif Utils.isBoss(entity) then
		return PUPPET_SEAT_FILTER_BIT.BOSS
	elseif Utils.isElite(entity) then
		return PUPPET_SEAT_FILTER_BIT.ELITE
	end

	return PUPPET_SEAT_FILTER_BIT.WILD_MONSTER
end

function VehicleUtils.isSeatUnitWhitelisted(entity, seatConfig)
	if not entity or entity.staticId == nil or not seatConfig then
		return false
	end

	return table.contains(seatConfig.unitWhiteList, entity.staticId)
end

function VehicleUtils.isSeatActorAllowed(entity, seatConfig)
	if not entity or not seatConfig then
		return false
	end

	if VehicleUtils.isSeatUnitWhitelisted(entity, seatConfig) then
		return true
	end

	local actorFilter = seatConfig.actorFilter or 0

	if not Utils.isPuppet(entity) then
		return bit.band(2^(entity.actorType or 0), actorFilter) ~= 0
	end

	local puppetFilter = seatConfig.puppetFilter or 0

	return bit.band(VehicleUtils.getPuppetSeatFilterBit(entity), puppetFilter) ~= 0
end

function VehicleUtils.isPetOnlyVehicleConfig(vehicleConfig)
	local seats = vehicleConfig and vehicleConfig.seats

	if not seats or #seats == 0 then
		return false
	end

	local petActorFilter = 2^Const.ACTOR_TYPE_PET

	for _, seatId in ipairs(seats) do
		local seatConfig = vehicle_seat_data[seatId]

		if not seatConfig or seatConfig.actorFilter ~= petActorFilter or not seatConfig.petAttachId and not seatConfig.homePetAttachId then
			return false
		end
	end

	return true
end

function VehicleUtils.isPetOnlyVehicle(vehicle)
	if not vehicle or not vehicle.getVehicleConfig then
		return false
	end

	return VehicleUtils.isPetOnlyVehicleConfig(vehicle:getVehicleConfig())
end

function VehicleUtils.hasPetSeat(vehicleConfig)
	local seats = vehicleConfig and vehicleConfig.seats

	if not seats or vehicleConfig.petMountType == Const.PET_MOUNT_TYPE.DisablePet then
		return false
	end

	local petFilter = 2^Const.ACTOR_TYPE_PET

	for _, seatId in ipairs(seats) do
		local seatConfig = vehicle_seat_data[seatId]
		local actorFilter = seatConfig and seatConfig.actorFilter or 0

		if bit.band(actorFilter, petFilter) ~= 0 then
			return true
		end
	end

	return false
end

function VehicleUtils.shouldShowRideJump(vehicleConfig)
	if not vehicleConfig or vehicleConfig.specialVehicleRide ~= true then
		return false
	end

	local canJump = vehicleConfig.controllerData and vehicleConfig.controllerData.canJump

	if canJump == nil then
		return true
	end

	return canJump == true or canJump == 1
end

function VehicleUtils.shouldFollowOnSpecialVehicleRide(vehicleConfig)
	return vehicleConfig ~= nil and vehicleConfig.specialVehicleRide == true and not VehicleUtils.hasPetSeat(vehicleConfig)
end

function VehicleUtils.isEntityOnSpecialRideWithoutPetSeat(entity)
	if not entity or not entity.onVehicleActorId or entity.onVehicleActorId == 0 then
		return false
	end

	local vehicle = pg.getEntityByActorId(entity.onVehicleActorId)

	if not vehicle or not vehicle.getVehicleConfig then
		return false
	end

	return VehicleUtils.shouldFollowOnSpecialVehicleRide(vehicle:getVehicleConfig())
end

function VehicleUtils.isPetBodyAllowedOnSeat(pet, seatConfig)
	if not pet or not seatConfig then
		return false
	end

	local petInfo = pet.petInfo
	local prototypeId = petInfo and petInfo.petPrototypeId
	local prototype = prototypeId and PetPrototypeData[prototypeId] or {}
	local cameraDistModeId = prototype.cameraDistModeId or 1

	if seatConfig.forbidBigBodyLevel and cameraDistModeId >= seatConfig.forbidBigBodyLevel then
		return false
	end

	if seatConfig.forbidSmallBodyLevel and cameraDistModeId <= seatConfig.forbidSmallBodyLevel then
		return false
	end

	return true
end

local function isPetBodyKnownAndAllowed(pet, seatConfig)
	local petInfo = pet and pet.petInfo
	local prototypeId = petInfo and petInfo.petPrototypeId
	local prototype = prototypeId and PetPrototypeData[prototypeId]

	if not prototype or prototype.cameraDistModeId == nil then
		return false
	end

	return VehicleUtils.isPetBodyAllowedOnSeat(pet, seatConfig)
end

local function readVehicleSeatOccupied(vehicle, seatIndex)
	if vehicle.getActorOnSeat then
		local actorId = vehicle:getActorOnSeat(seatIndex)

		return actorId ~= nil and actorId ~= 0
	end

	if vehicle.seat2Actor ~= nil then
		local actorId = vehicle.seat2Actor[seatIndex]

		if actorId == nil then
			return nil
		end

		return actorId ~= 0
	end

	if vehicle.entityMap ~= nil then
		for _, occupiedIndex in pairs(vehicle.entityMap) do
			if occupiedIndex == seatIndex then
				return true
			end
		end

		return false
	end

	return nil
end

function VehicleUtils.shouldPetFollowSpecialRide(pet, master)
	if not master or not master.onVehicleActorId or master.onVehicleActorId == 0 then
		return false
	end

	if pet and pet.onVehicleActorId and pet.onVehicleActorId ~= 0 then
		return false
	end

	local vehicle = pg.getEntityByActorId(master.onVehicleActorId)

	if not vehicle or not vehicle.getVehicleConfig then
		return false
	end

	local vehicleConfig = vehicle:getVehicleConfig()

	if not vehicleConfig or vehicleConfig.specialVehicleRide ~= true then
		return false
	end

	if not VehicleUtils.hasPetSeat(vehicleConfig) then
		return true
	end

	if not Utils.isPet(pet) then
		return false
	end

	local driverActorId = vehicle.rideDriverActorId

	if driverActorId == nil or driverActorId == 0 then
		driverActorId = vehicle.vehicleRideDriverActorId
	end

	if driverActorId == nil or driverActorId == 0 or driverActorId ~= master.actorId then
		return true
	end

	local seats = vehicleConfig.seats

	if not seats then
		return true
	end

	local playerMask = 2^Const.ACTOR_TYPE_PLAYER

	for seatIndex, seatId in ipairs(seats) do
		local seatConfig = vehicle_seat_data[seatId]
		local actorFilter = seatConfig and seatConfig.actorFilter or 0
		local petOnlySeat = seatConfig and bit.band(actorFilter, playerMask) == 0

		if petOnlySeat and VehicleUtils.isSeatActorAllowed(pet, seatConfig) and isPetBodyKnownAndAllowed(pet, seatConfig) and readVehicleSeatOccupied(vehicle, seatIndex) == false then
			return false
		end
	end

	return true
end

function VehicleUtils.shouldHidePassengerPets(vehicleConfig)
	if not vehicleConfig or vehicleConfig.specialVehicleRide == true then
		return false
	end

	local seats = vehicleConfig.seats

	if not seats then
		return false
	end

	local playerFilter = 2^Const.ACTOR_TYPE_PLAYER
	local petFilter = 2^Const.ACTOR_TYPE_PET
	local allowPet = vehicleConfig.petMountType ~= Const.PET_MOUNT_TYPE.DisablePet
	local playerSeatCount = 0

	for _, seatId in ipairs(seats) do
		local seatConfig = vehicle_seat_data[seatId]
		local actorFilter = seatConfig.actorFilter or 0

		if allowPet and bit.band(actorFilter, petFilter) ~= 0 then
			return false
		end

		if bit.band(actorFilter, playerFilter) ~= 0 then
			playerSeatCount = playerSeatCount + 1
		end
	end

	return playerSeatCount >= 2
end

function VehicleUtils.arePlayersOnSameVehicle(player, target)
	if player == target or not Utils.isPlayer(player) or not Utils.isPlayer(target) then
		return false
	end

	local vehicleActorId = player.onVehicleActorId

	return vehicleActorId ~= nil and vehicleActorId ~= 0 and vehicleActorId == target.onVehicleActorId
end

return VehicleUtils
