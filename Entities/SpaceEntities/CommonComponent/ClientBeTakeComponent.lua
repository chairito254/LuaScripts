-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientBeTakeComponent.lua

local Class = require("Core.Framework.Class")
local ClientBeTakeComponent = Class.Component("ClientBeTakeComponent")
local InteractionConst = require("Common.Const.InteractionConst")
local Utils = require("Common.Utils.Utils")
local InteractData = require("Data.interact_data")
local PetAttachFuncData = require("Data.pet_attach_func_data")
local ItemAttachData = require("Data.item_attach_data")
local PetBeAttachFuncData = require("Data.pet_be_attach_func_data")
local StateConflictData = require("Data.state_conflict_data")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local Const = require("Common.Const.Const")

function ClientBeTakeComponent:getTakeInteractionListData()
	local interactionId = self:getInteractionId()

	if interactionId == 0 or not self:getPassengerAttachConfig(pg.pawn) then
		return
	end

	local dist = self:getBeTakeDistance()

	return {
		isTakeInteraction = true,
		actionPrototypeId = interactionId,
		interactionType = InteractionConst.INTERACTION_TYPE_ENT_FUNC,
		globalId = self:getGlobalId(),
		interactFunc = function()
			self:doTake()
		end,
		overrideInteractDis = dist,
		canInteractiveFunc = function()
			return self:canTake() == true and self:checkTakeDistance()
		end
	}
end

function ClientBeTakeComponent:getInteractionId()
	local player = pg.me

	if player == nil or pg.pawn == nil or not player:isControllingPet() or pg.pawn.id == nil then
		return 0
	end

	local pet = pg.pawn
	local petConfig = pet:getConfigData()

	if not petConfig then
		return 0
	end

	local mountType = petConfig.petMountType
	local attachInfo = PetAttachFuncData[mountType]

	if not attachInfo then
		return 0
	end

	if attachInfo.interactId == nil then
		return 0
	end

	return attachInfo.interactId
end

function ClientBeTakeComponent:canTakeLegacy()
	local player = pg.me
	local pet = pg.pawn

	if not player or not pet or not pet.eModel or not player:isControllingPet() or pet.id == nil or self:isTake() then
		return false
	end

	if self.id == nil or not self.eModel then
		return false
	end

	local petConfig = pet:getConfigData()

	if not petConfig then
		return false
	end

	local mountType = petConfig.petMountType

	if not mountType then
		return false
	end

	local attachInfo = PetAttachFuncData[mountType]

	if not attachInfo or not attachInfo.mountPoint then
		return false
	end

	if self:isTake() then
		return false
	end

	if attachInfo.allowFSMState == nil then
		return false
	end

	local sourceState = pet.characterState
	local stateMatched = false

	for index, stateName in ipairs(attachInfo.allowFSMState) do
		local allowedState = CharacterStateConst[stateName]

		if CharacterStateConst.isChildOfState(sourceState, allowedState) then
			stateMatched = true

			break
		end
	end

	if stateMatched == false then
		return false
	end

	if attachInfo.blockConflictState ~= nil then
		for _, stateName in ipairs(attachInfo.blockConflictState) do
			if pet:checkInState(stateName) then
				return false
			end
		end
	end

	if self:IsEnvObj() == false then
		for _, rule in ipairs(attachInfo.tgtPuppet or {}) do
			local tag = rule[1]
			local beMountId = rule[2]

			if self:hasEntityTag(tag) then
				if beMountId == nil then
					return false
				end

				for _, beMountId in ipairs(beMountId) do
					local beAttachInfo = PetBeAttachFuncData[beMountId]

					if beAttachInfo then
						local stateMatched = false

						if beAttachInfo.allowFSMState == nil then
							return false
						end

						local targetState = self.characterState

						for index, stateName in ipairs(beAttachInfo.allowFSMState) do
							local allowedState = CharacterStateConst[stateName]

							if CharacterStateConst.isChildOfState(targetState, allowedState) then
								stateMatched = true

								break
							end
						end

						local stateBlocked = false

						if beAttachInfo.blockConflictState ~= nil then
							for index, stateName in ipairs(beAttachInfo.blockConflictState or {}) do
								if self:checkInState(stateName) then
									stateBlocked = true

									break
								end
							end
						end

						if stateMatched and stateBlocked == false and beAttachInfo.beMountPoint then
							return true, beAttachInfo
						end
					end
				end
			end
		end
	end

	if self:IsEnvObj() == true then
		for _, rule in ipairs(attachInfo.tgtEnvObj or {}) do
			local tag = rule[1]
			local beMountId = rule[2]

			if self:hasEntityTag(tag) then
				if beMountId == nil then
					return false
				end

				for _, beMountId in ipairs(beMountId) do
					local itemAttachInfo = ItemAttachData[beMountId]

					if itemAttachInfo then
						local beAttachInfo = {}

						for key, value in pairs(itemAttachInfo) do
							beAttachInfo[key] = value
						end

						beAttachInfo.beMountPoint = itemAttachInfo.selfHP

						if beAttachInfo.beMountPoint == "" then
							return false
						end

						return true, beAttachInfo
					end
				end
			end
		end
	end

	return false
end

function ClientBeTakeComponent:getBeTakeDistance()
	local config = self:getConfigData()
	local configuredDistance = config and config.interactiveDist
	local interactionId = self:getInteractionId()
	local targetField = Utils.isEnvObj(self) and "tgtEnvObj" or "tgtPuppet"
	local maxDistance = 0
	local takeDistance, currentDistance

	for _, mount in pairs(PetAttachFuncData) do
		local action = InteractData[mount.interactId]

		if action then
			local distance = action.interactiveDist or 0

			maxDistance = math.max(maxDistance, distance)

			for _, target in ipairs(mount[targetField] or {}) do
				if Utils.hasEntityTag(self, target[1]) then
					takeDistance = math.max(takeDistance or 0, distance)

					if mount.interactId == interactionId then
						currentDistance = distance
					end

					break
				end
			end
		end
	end

	if not takeDistance then
		return configuredDistance or maxDistance
	end

	local function radius(entity)
		local value = entity and entity.eModel and entity.eModel.radius

		return value and value > 0 and value or 0.3
	end

	return (configuredDistance or currentDistance or takeDistance) + radius(pg.me) + radius(self)
end

function ClientBeTakeComponent:checkTakeDistance()
	local distance = self:getBeTakeDistance()

	return Utils.squareDistNoYAxis(pg.pawn:getPosition(), self:getPosition()) <= distance * distance
end

function ClientBeTakeComponent:isTake()
	local pet = pg.pawn

	return pet ~= nil and not string.isNilOrEmpty(pet.passengerId)
end

function ClientBeTakeComponent:doTake()
	if not self:canTake() or not self:checkTakeDistance() then
		return
	end

	local pet = pg.pawn

	pet:playAnimation("Take_Start")
	self:tryAttachToCarrier(pet, true)
end

function ClientBeTakeComponent:OnPlayerStateChange()
	local player = pg.me
	local pet = pg.pawn

	if not player or not pet or not pet.eModel or not player:isControllingPet() or pet.id == nil then
		self:ForceDetach()

		return
	end

	if self.id == nil or not self.eModel then
		self:ForceDetach()

		return
	end

	local petConfig = pet:getConfigData()

	if not petConfig then
		self:ForceDetach()

		return
	end

	local mountType = petConfig.petMountType

	if not mountType then
		self:ForceDetach()

		return
	end

	local attachInfo = PetAttachFuncData[mountType]

	if not attachInfo or not attachInfo.mountPoint then
		self:ForceDetach()

		return
	end

	if attachInfo.allowFSMState == nil then
		self:ForceDetach()

		return
	end

	local sourceState = pet.characterState
	local stateMatched = false

	for index, stateName in ipairs(attachInfo.keepFSMState) do
		local allowedState = CharacterStateConst[stateName]

		if CharacterStateConst.isChildOfState(sourceState, allowedState) then
			stateMatched = true

			break
		end
	end

	if stateMatched == false then
		self:ForceDetach()

		return
	end
end

function ClientBeTakeComponent:ForceDetach()
	local pet = pg.pawn

	if pet == nil then
		return
	end

	pet.eModel:TryForceDetach(Const.COMPONENT_INDEX_CHARACETER_CONTROLLER)
end

function ClientBeTakeComponent:IsEnvObj()
	return Utils.isEnvObj(self)
end

function ClientBeTakeComponent:getIsBeTaken()
	self.isBeTaken = self.eModel ~= nil and self.eModel.attachAttaching == true

	return self.isBeTaken
end

function ClientBeTakeComponent:SteamSpout()
	local carrier = pg.pawn
	local isEnvObj = self:IsEnvObj()
	local _, attachId = self:getPassengerAttachConfig(carrier)
	local config

	if isEnvObj then
		config = ItemAttachData[attachId]
	else
		config = PetBeAttachFuncData[attachId]
	end

	if not config then
		return false
	end

	local direction = self:getDetachThrowDirection(carrier, config)
	local speed = config.outInitSpeed or 0
	local ignoreTime = 0.5

	self:detach()

	if isEnvObj then
		self.eModel:ThrowWithDirAndSpeed(carrier.eModel, direction, speed, ignoreTime)

		return true
	elseif self.tryDetachFromCarrierWithVelocity then
		self:tryDetachFromCarrierWithVelocity(carrier, direction * speed, ignoreTime)

		return true
	end

	return false
end

local function refreshConfiguredStates(entity, states)
	if states then
		for _, state in ipairs(states) do
			entity:updateStateCache(state)
		end
	end
end

local function checkTakeAction(entity, action)
	local rule = StateConflictData[action]

	if rule then
		refreshConfiguredStates(entity, rule.block)
		refreshConfiguredStates(entity, rule.group)
	end

	return entity:checkStatus_check(action, false)
end

function ClientBeTakeComponent:canTake()
	local carrier = pg.pawn

	if not pg.me or not pg.me:isControllingPet() or not carrier or not carrier.eModel or self.attachRequest and self.attachRequest.state or not string.isNilOrEmpty(carrier.passengerId) or carrier.beAttachInPassenger or carrier.beAttachOutPassenger then
		return false
	end

	local mount = PetAttachFuncData[carrier:getConfigData().petMountType]

	if not mount or not mount.interactId or not mount.mountPoint or not mount.allowFSMState then
		return false
	end

	refreshConfiguredStates(carrier, mount.blockConflictState)

	if not carrier:checkAttachStates(mount, true) or not checkTakeAction(carrier, "TAKE") then
		return false
	end

	if self.checkStatus_check and not checkTakeAction(self, "BE_TAKE") then
		return false
	end

	if Utils.isPet(self) or Utils.isPuppet(self) then
		local _, attachId = self:getPassengerAttachConfig(carrier)
		local passengerRule = PetBeAttachFuncData[attachId]

		if passengerRule then
			refreshConfiguredStates(self, passengerRule.blockConflictState)
		end
	end

	return self:canBeAttach(carrier) == true
end

return ClientBeTakeComponent
