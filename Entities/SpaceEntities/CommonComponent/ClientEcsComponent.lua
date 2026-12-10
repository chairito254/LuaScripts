-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientEcsComponent.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local CommonConst = require("Common.Const.Const")
local class = require("Core.Framework.Class")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local Utils = require("Common.Utils.Utils")
local SysConfigData = require("Data.sys_config_data")
local EventConst = require("Common.Const.EventConst")
local MessageName = require("Const.MessageName")
local ECSConst = require("Common.Const.ECSConst")
local NoticeDef = require("Common.NoticeDef")
local ElementBuffData = require("Data.element_buff_data")
local Time = require("Core.Common.Time")
local AbilityConst = require("Common.Const.AbilityConst")
local Const = require("Common.Const.Const")
local TemperatureUtils = require("Common.Utils.TemperatureUtils")
local ClientEcsComponent = class.Component("ClientEcsComponent")

function ClientEcsComponent:ctor()
	self.ecsAmountCache = {}
	self.ecsAmountNotifyOwners = {}
end

function ClientEcsComponent:init(dict)
	local syncObject = dict.ecsCreation and dict.ecsCreation.syncObject or dict.ecsSyncObject

	self.ecsSyncId = syncObject and syncObject.syncId

	if dict.ecsCreation then
		if clientEcsUtils.registerPrefabCreation(self, dict.ecsCreation) and self.refreshEcsPrefab then
			self.refreshEcsPrefab()
		end
	else
		pg.game.ecs:registerSyncObject(dict.ecsSyncObject)
	end
end

function ClientEcsComponent:EVENT_PostInitialized()
	if not self.eModel then
		return
	end

	self.eModel.spawnIceHeightCorrection = SysConfigData.spawnIceHeightCorrection
end

function ClientEcsComponent:EVENT_AddEComponent()
	if not self.eModel then
		return
	end

	self:addEModelComponent(CommonConst.COMPONENT_ECS_AREA_HANDLER)
	self:addEModelComponent(CommonConst.COMPONENT_CHEM_MATERIAL)
end

function ClientEcsComponent:onEnterSpace()
	self:_initChemMaterials()

	if Utils.isPlayer(self) or Utils.isPuppet(self) or Utils.isPet(self) and not Utils.isHomePet(self) then
		pg.game.ecs:registerTemperatureEntity(self)
	end
end

function ClientEcsComponent:onLeaveSpace()
	if pg.game and pg.game.ecs then
		pg.game.ecs:unregisterTemperatureEntity(self)
	end

	if not self.eModel then
		return
	end

	self.eModel:ClearMain(CommonConst.COMPONENT_ECS, self.delayDestroyReason or 0)
end

function ClientEcsComponent:_initChemMaterials()
	if Utils.isStaticNpc(self) then
		return
	end

	local cfg = self:getConfigData()

	if cfg.ecsBodyMaterialId and self.eModel and not Utils.isNpc(self) then
		self:addEModelComponent(CommonConst.COMPONENT_ECS)
		self.eModel:InitECSBody(CommonConst.COMPONENT_ECS, self:getConfigData().ecsBodyMaterialId, cfg.initEcsState or 0, cfg.initEcsElements or {})
	end
end

function ClientEcsComponent:resetMaterialByRevive()
	return
end

function ClientEcsComponent:isChemStateActive(stateName, state)
	if not ECSConst.AI_STATE_CONVERTER[stateName] then
		return false
	end

	if self.ecsShare == nil then
		return false
	end

	return bit.band(state or self.ecsShare.state, ECSConst.AI_STATE_CONVERTER[stateName]) ~= 0
end

function ClientEcsComponent:isChemAbilityActive(stateName)
	if not ECSConst.AI_ABILITY_CONVERTER[stateName] then
		return false
	end

	if self.ecsShare == nil then
		return false
	end

	return bit.band(self.ecsShare.ability, ECSConst.AI_ABILITY_CONVERTER[stateName]) ~= 0
end

function ClientEcsComponent:setEcsId(ecsId)
	self.ecsId = ecsId

	if pg.space then
		self.ecsShare = pg.game.ecs:getEcsShares(ecsId)
	else
		self.ecsShare = {
			ability = 0,
			state = 0
		}
	end
end

function ClientEcsComponent:destroy()
	self.ecsPrefabKey = nil
	self.ecsPrefabSession = false
	self.refreshEcsPrefab = nil

	if pg.game and pg.game.ecs then
		pg.game.ecs:unregisterTemperatureEntity(self)
	end

	self.ecsShare = nil
end

function ClientEcsComponent:sampleEcsTemperature(sync, now)
	if not self.ecsId or not self.eModel or self.space ~= pg.space or self.isClientEnt or self.DEAD_ST and self:DEAD_ST() or Utils.isPet(self) and not self.isSummon then
		return
	end

	if not sync.enabled or Utils.isPlayer(self) and self.controlState == Const.CONTROL_STATE_CONTROL then
		return
	end

	local writable, syncId = sync.channel:canSimulate(self.ecsId)

	syncId = syncId or self.ecsSyncId

	if not writable or not syncId then
		return
	end

	local success, temperature = appFacade.ecsMgr:TryGetTargetTemperature(self.ecsId)

	if not success or not TemperatureUtils.isFinite(temperature) then
		return
	end

	sync:queueTemperatureChange(syncId, temperature, TemperatureUtils.getEntityAdaptabilityId(self) or 0, now)
end

function ClientEcsComponent:castIce(abilityId, pos, rot, shapeKind, shapeArgs)
	if not self.eModel then
		return
	end

	self.eModel:CastIce(CommonConst.COMPONENT_CHEM_MATERIAL, abilityId, SysConfigData.floatIceCreateInterval, pos, rot, shapeKind, shapeArgs)
end

function ClientEcsComponent:spawnIce(position, rot)
	local iceTemplateId = SysConfigData.IceTemplated

	pg.game.envObj:createServerEntAt(iceTemplateId, position, rot)
end

function ClientEcsComponent:createPaintFieldEntity(templateId, position, rotation, paintFieldColor)
	if not pg.game.ecs:canSimulate(self.ecsId) or not templateId or templateId <= 0 or not position or not rotation then
		return
	end

	pg.game.envObj:createServerPaintField(templateId, position, rotation, paintFieldColor or 0)
end

function ClientEcsComponent:onEcsStateChange()
	local state

	state = not self.ecsShare and 0 or self.ecsShare.state

	if self.lastEcsState ~= state then
		self:postComponentMethod("EVENT_OnEcsStateChange", state)
		pg.game.ecs:onEcsStateChange(self, self.lastEcsState or 0, state)

		self.lastEcsState = state
	end
end

function ClientEcsComponent:onReceiveImpulse(impulse, reachThreshold)
	if reachThreshold then
		self:postComponentMethod("EVENT_OnReachImpulseThreshold", impulse)
		pg.game.ecs:notifyImpulse(self.ecsId)
	end

	if self.ShiningItemFeature then
		self.ShiningItemFeature:onReceiveImpulse(impulse, reachThreshold)
	end
end

function ClientEcsComponent:onEcsAmountChange(maxElementType, maxValue)
	self.ecsAmountCache.maxElementType = maxElementType
	self.ecsAmountCache.maxValue = maxValue

	if Utils.isPlayer(self) then
		-- block empty
	else
		facade:SendMessageCommand(MessageName.ECS_MAX_AMOUNT_CHANGE, self)
		self.eventEmitter:emit(EventConst.ECS_MAX_AMOUNT_CHANGE, self)
	end
end

function ClientEcsComponent:canBreakByImpulse(impulse)
	return appFacade.ecsMgr:CanBreakByImpulse(self.ecsId, impulse)
end

function ClientEcsComponent:EVENT_onModelLoaded()
	local mode = self.getDetectionMode and self:getDetectionMode()

	if mode and self.eModel then
		self.eModel:SetCollisionDetectionMode(Const.COMPONENT_IDX_PHYSX, mode)
	end
end

local AbilityUtils = require("Common.Utils.AbilityUtils")
local TriggerConst = require("Common.Const.TriggerConst")

function ClientEcsComponent:onEcsSkillHit(ret, abilityId, elementType, srcActorId)
	if ret == 2 then
		clientEcsUtils.showFailBubble(NoticeDef.ECS_ADD_ELEMENT_FAILED)
	elseif elementType < 5 then
		pg.pawn.eventEmitter:emit(EventConst.CAST_CHEM_SKILL_ON_TARGET, self:getGlobalId(), abilityId)
	end

	if ToBool(srcActorId) then
		local srcEntity = pg.getEntityByActorId(srcActorId)
		local srcPet = AbilityUtils.getPet(srcEntity)

		if srcPet and Utils.isChest(self) and srcPet:getConfigData().petPrototypeId and ToBool(abilityId) then
			pg.me:tryClientTrigger(TriggerConst.TRIGGER_TARGET_CHEST_REACH_IMPULSE_THRESHOLD, srcPet:getConfigData().baseFormPet, 1, AbilityUtils.getAbilityParamId(abilityId))
		end
	end

	pg.game.ecs:onEcsSkillHit(self, ret, abilityId, elementType, srcActorId)
end

function ClientEcsComponent:enableNotifyEcsAmount(value, owner)
	owner = owner or ECSConst.ECS_AMOUNT_NOTIFY_OWNER.LEGACY
	self.ecsAmountNotifyOwners = self.ecsAmountNotifyOwners or {}

	if value then
		self.ecsAmountNotifyOwners[owner] = true
	else
		self.ecsAmountNotifyOwners[owner] = nil
	end

	self:applyEcsAmountNotify()
end

function ClientEcsComponent:onInConstraintWind(inConstraintWind)
	local ent = self

	if Utils.isPet(self) then
		ent = self.master
	end

	ent.inConstraintWind = inConstraintWind

	facade:SendMessageCommand(MessageName.HIGH_GRASS_STATE_CHANGE)
end

function ClientEcsComponent:EVENT_OnCharacterStateChange(oldState, newState)
	if CharacterStateConst.isChildOfState(oldState, CharacterStateConst.GLIDING) then
		facade:sendMsgToUI(MessageName.HIGH_GRASS_STATE_CHANGE)
	elseif CharacterStateConst.isChildOfState(newState, CharacterStateConst.GLIDING) then
		facade:sendMsgToUI(MessageName.HIGH_GRASS_STATE_CHANGE)
	end
end

function ClientEcsComponent:onPetSummon()
	self.eModel:WakeUp(CommonConst.COMPONENT_ECS)
end

function ClientEcsComponent:EVENT_BeControlled()
	self.eModel:WakeUp(CommonConst.COMPONENT_ECS)
end

function ClientEcsComponent:RPC_SC_ClearElement(elementType, layer)
	return
end

function ClientEcsComponent:ecsFilterCamp(otherActor)
	if Utils.isPlayer(self) or Utils.isPet(self) then
		local target = pg.getEntityByActorId(otherActor)

		return not Utils.isPartner(self, target)
	end

	return true
end

function ClientEcsComponent:applyEcsAmountNotify()
	local enabled = self.ecsAmountNotifyOwners and next(self.ecsAmountNotifyOwners) ~= nil or false

	if self.eModel and self.eModel.enableNotifyEcsAmount ~= enabled then
		self.eModel.enableNotifyEcsAmount = enabled
	end
end

return ClientEcsComponent
