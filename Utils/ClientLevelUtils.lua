-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\ClientLevelUtils.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local MessageName = require("Const.MessageName")
local SceneUtils = require("Common.Utils.SceneUtils")
local InteractionConst = require("Common.Const.InteractionConst")
local VirtualEntUtils = require("Common.Utils.VirtualEntUtils")
local ClientUtils = require("Utils.ClientUtils")
local logger = LoggerManager.getLogger("ClientLevelUtils")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local SandboxConst = require("Common.Const.SandboxConst")
local RandomMapBatchUtils = require("Common.Utils.RandomMapBatchUtils")
local ClientLevelUtils = {}

function ClientLevelUtils.onSwitchInteract(switch, isEnter, actionPrototypeId, pos, id)
	if isEnter then
		facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
			dist = 1,
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			interactFunc = function()
				local space = pg.space

				if not space then
					return
				end

				if not space:checkPermission(SandboxConst.Permission.OwnerInScene, true) then
					return
				end

				switch:Toggle()
			end,
			actionPrototypeId = actionPrototypeId,
			targetPos = pos,
			globalId = id
		})
	else
		facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			actionPrototypeId = actionPrototypeId,
			globalId = id
		})
	end
end

function ClientLevelUtils.onPushInteract(switch, isEnter, actionPrototypeId, pos, id)
	if isEnter then
		facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
			dist = 1,
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			interactFunc = function()
				local space = pg.space

				if not space then
					return
				end

				if not space:checkPermission(SandboxConst.Permission.OwnerInScene, true) then
					return
				end

				switch:TryPush()
			end,
			actionPrototypeId = actionPrototypeId,
			targetPos = pos,
			globalId = id
		})
	else
		facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			actionPrototypeId = actionPrototypeId,
			globalId = id
		})
	end
end

local Time = require("Core.Common.Time")

function ClientLevelUtils.onInteract(cb, isEnter, actionPrototypeId, pos, id, cd)
	local context = {}

	if isEnter then
		facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
			dist = 1,
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			interactFunc = function()
				local space = pg.space

				if not space then
					return
				end

				xpcall(cb, debug.traceback)

				context.lastInteractTime = Time.realSecondCache

				ClientLevelUtils.doInteractCustom(actionPrototypeId)
			end,
			canInteractiveFunc = function(interactUnit)
				if cd and cd > 0 then
					local lastTime = context.lastInteractTime or 0
					local now = Time.realSecondCache

					if now - lastTime < cd then
						return false
					end
				end

				return true
			end,
			actionPrototypeId = actionPrototypeId,
			targetPos = pos,
			globalId = id
		})
	else
		facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			actionPrototypeId = actionPrototypeId,
			globalId = id
		})
	end
end

local ItemConst = require("Common.Const.ItemConst")

function ClientLevelUtils.doInteractCustom(actionPrototypeId)
	if actionPrototypeId == ItemConst.ROB_EGG_INTERACT_TYPE.EGG_END_ORGAN and ToBool(pg.me) and ToBool(pg.space) and pg.space:isGrabEgg() then
		pg.me:serverMsg("RPC_CS_RobEggActivateDG")
	end
end

function ClientLevelUtils.getPawnEModel()
	return pg.pawn.eModel
end

function ClientLevelUtils.getEthnicGroup(actorId)
	local entity = pg.getEntityByActorId(actorId)

	if not entity then
		return 0
	end

	local configData = entity:getConfigData()

	return configData and configData.ethnicGroup or 0
end

function ClientLevelUtils.forceLeavePet()
	pg.me:serverMsg("RPC_CS_LeavePet")
end

function ClientLevelUtils.setFogMaskRadius(radius)
	pg.me:setFogMaskRadius(radius)
end

function ClientLevelUtils.enterMeteorArea(meteorId)
	pg.me:onEnterMeteorArea(meteorId)
end

function ClientLevelUtils.unlockHomeZone(zoneId)
	pg.global.ui:open(UIConst.UI_ID_HOME_PLATEINFO, {
		zoneId = zoneId
	})
end

function ClientLevelUtils.onMicrophoneInteract(luaObj, isEnter, actionPrototypeId, pos)
	if LoggerManager.checkLogger(LoggerConst.DEBUG) then
		logger:debug("onMicrophoneInteract", isEnter, actionPrototypeId)
	end

	if isEnter then
		facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
			faceToTarget = true,
			needCheckDis = false,
			interactionType = InteractionConst.INTERACTION_TYPE_MICROPHONE,
			interactFunc = function()
				luaObj:StartCamera()
				facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
					interactionType = InteractionConst.INTERACTION_TYPE_MICROPHONE,
					actionPrototypeId = actionPrototypeId
				})
			end,
			actionPrototypeId = actionPrototypeId,
			targetPos = pos
		})
	else
		facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
			interactionType = InteractionConst.INTERACTION_TYPE_MICROPHONE,
			actionPrototypeId = actionPrototypeId
		})
	end
end

function ClientLevelUtils.createVirtualTarget(position)
	return ClientUtils.createClientEntity("ClientVirtualTarget", VirtualEntUtils.getNewVirtualEntityId(), {
		position = position
	})
end

function ClientLevelUtils.createLevelItemEnvObject(levelItem, entityTag, position, rotation, state)
	local ClientLevelItemEnvObject = require("Entities.ClientLevelItemEnvObject")
	local entity = ClientLevelItemEnvObject(VirtualEntUtils.getNewVirtualEntityId())
	local ok, err = xpcall(function()
		ClientUtils.entityInitCall(entity, {
			levelItem = levelItem,
			entityTag = entityTag,
			position = position,
			rotation = rotation,
			state = state
		})
		entity:enterSpace(levelItem.sandbox.space)
		ClientUtils.onClientEntityCreated(entity)
	end, debug.traceback)

	if not ok then
		ClientLevelUtils.destroyLevelItemEnvObject(entity)
		error(err)
	end

	return entity
end

function ClientLevelUtils.destroyLevelItemEnvObject(entity)
	if entity then
		ClientUtils.safeDestroy(entity)

		entity.levelItem = nil
	end
end

local GET_SKILL_ACCUMULATE_FUNC_ID = 3010
local GET_SKILL_ACCUMULATE_SKILL_FUNC_ID = 3069
local ecs_global_const_data = require("Data.ecs_global_const_data")

function ClientLevelUtils.getSkillAccumulate(atkLevel, defLevel, power, srcElementLv, abilityId, instanceDmgRateV)
	local atkValue = ecs_global_const_data.elementCriterion[atkLevel] or 0
	local defValue = ecs_global_const_data.materialBarrier[defLevel] or 0

	if abilityId and abilityId ~= 0 then
		local paramData = pg.global.abilityMgr:getAbilityParamData(abilityId)
		local epCost = paramData.epCost or 0
		local ecsChange = paramData.ecsChange or 0

		return Utils.formulaSafeCall(0, GET_SKILL_ACCUMULATE_SKILL_FUNC_ID, atkValue, defValue, power, srcElementLv, epCost, instanceDmgRateV or 0, ecsChange)
	end

	local ret = Utils.formulaSafeCall(0, GET_SKILL_ACCUMULATE_FUNC_ID, atkValue, defValue, power, srcElementLv)

	return ret
end

local GET_SKILL_ACCUMULATE_ON_BODY_FUNC_ID = 3019

function ClientLevelUtils.getSkillAccumulateOnBody(atkLevel, defLevel, power, srcElementLv, abilityId)
	local atkValue = ecs_global_const_data.elementCriterion[atkLevel] or 0
	local defValue = ecs_global_const_data.materialBarrier[defLevel] or 0
	local ret = Utils.formulaSafeCall(0, GET_SKILL_ACCUMULATE_ON_BODY_FUNC_ID, atkValue, defValue, power, srcElementLv, abilityId)

	return ret
end

function ClientLevelUtils.registerEntityAIEventInfo(staticId, behaviorName)
	if not pg.me then
		return
	end

	pg.me:registerEntityAIEventInfo(staticId, behaviorName)
end

function ClientLevelUtils.playCameraShakeById(shakeId)
	if shakeId == nil or shakeId == 0 then
		return
	end

	pg.game.camera:playCameraShakeById(pg.me, shakeId)
end

function ClientLevelUtils.unRegisterEntityAIEventInfo(staticId, behaviorName)
	if not pg.me then
		return
	end

	pg.me:unRegisterEntityAIEventInfo(staticId, behaviorName)
end

local ClientConst = require("Const.ClientConst")

function ClientLevelUtils.setIsKinematicByFlowCanvas(staticId, isKinematic)
	local entity = pg.me.space:getEntityByStaticId(staticId)

	if entity and entity.setIsKinematic then
		entity:setIsKinematic(isKinematic, ClientConst.IsKinematicKey.FlowCanvas)
	end
end

function ClientLevelUtils.getWeather()
	if not pg.me then
		return 1
	end

	if not pg.me.getWeather then
		return 1
	end

	return pg.me:getWeather()
end

function ClientLevelUtils.notifyEcsWeather()
	if not appFacade or not appFacade.ecsMgr then
		return
	end

	local weatherId = ClientLevelUtils.getWeather()
	local info = ClientLevelUtils.getWeatherElementInfo(weatherId)

	appFacade.ecsMgr:SetWeather(info[1] or 0, info[2] or 0, info[3] or 0)
	ClientLevelUtils.notifyEcsTemperature()
end

function ClientLevelUtils.notifyEcsTemperature()
	if not appFacade or not appFacade.ecsMgr or not pg.me or not pg.game or not pg.game.weather or not pg.game.map then
		return
	end

	ClientLevelUtils.registerTemperatureAreaProfiles()

	local temperature, waterTemperature, waterHeatRate, airHeatRate = ClientLevelUtils.calcEnvTemperature()

	appFacade.ecsMgr:SetEnvTemperature(temperature, airHeatRate)
	appFacade.ecsMgr:SetWaterVoxelTemperature(waterTemperature, waterHeatRate)
end

function ClientLevelUtils.calcEnvTemperature()
	local blockId = pg.game.map:getCurBlockAreaId()
	local block = require("Data.map_block_config_data")[blockId]
	local profileId = block and block.temperatureProfileId or 0
	local bucket = pg.me.areaStateMap and pg.me.areaStateMap.Temperature
	local bestPriority

	for _, state in ipairs(bucket and bucket.list or {}) do
		local priority = state[3] or 0

		if (state[2] or 0) > 0 and (not bestPriority or bestPriority < priority) then
			bestPriority = priority
			profileId = state[2]
		end
	end

	return ClientLevelUtils.resolveTemperatureProfile(profileId)
end

function ClientLevelUtils.registerTemperatureAreaProfiles(force)
	local manager = appFacade and appFacade.ecsMgr
	local weather = pg.game and pg.game.weather

	if not manager or not pg.me or not weather then
		return
	end

	local weatherId, timePeriod = ClientLevelUtils.getWeather(), weather:getTimePeriod()

	if weatherId == nil or timePeriod == nil then
		return
	end

	local ok, profiles = pcall(require, "Data.temperature_profile_data")

	profiles = ok and profiles or nil

	local previous = ClientLevelUtils.temperatureAreaRegistration

	if not force and previous and previous.manager == manager and previous.profiles == profiles and previous.weatherId == weatherId and previous.timePeriod == timePeriod then
		return
	end

	local values = {}

	for profileId in pairs(profiles or {}) do
		if profileId > 0 then
			values[profileId] = {
				ClientLevelUtils.resolveTemperatureProfile(profileId)
			}
		end
	end

	local pushed, err = pcall(function()
		manager:ConfigureTemperatureAreaProfiles(values)
	end)

	if not pushed then
		local message = tostring(err)

		if ClientLevelUtils.temperatureAreaRegistrationError ~= message and LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("区域温度方案注册失败: %s", message)
		end

		ClientLevelUtils.temperatureAreaRegistrationError = message

		return false
	end

	ClientLevelUtils.temperatureAreaRegistrationError = nil
	ClientLevelUtils.temperatureAreaRegistration = {
		manager = manager,
		profiles = profiles,
		weatherId = weatherId,
		timePeriod = timePeriod
	}
end

function ClientLevelUtils.getDefaultTemperatureProfile()
	return 25, 20, 1, 1
end

function ClientLevelUtils.resolveTemperatureProfile(profileId)
	local weather = pg.game.weather

	if not profileId or profileId == 0 or not weather then
		return ClientLevelUtils.getDefaultTemperatureProfile()
	end

	local weatherId, timePeriod = ClientLevelUtils.getWeather(), weather:getTimePeriod()

	if weatherId == nil or timePeriod == nil then
		return ClientLevelUtils.getDefaultTemperatureProfile()
	end

	local ok, profiles = pcall(require, "Data.temperature_profile_data")
	local profile = ok and profiles[profileId]
	local periods = profile and profile[weatherId]
	local defaults = profile and profile[-1]
	local row = periods and (periods[timePeriod] or periods[-1]) or defaults and (defaults[timePeriod] or defaults[-1])

	if row and Utils.isFiniteNumber(row.temperature) and Utils.isFiniteNumber(row.waterVoxelTemperature) and Utils.isFiniteNumber(row.waterTempConductRatio) and row.waterTempConductRatio >= 0 and Utils.isFiniteNumber(row.airTempConductRatio) and row.airTempConductRatio >= 0 then
		ClientLevelUtils.temperatureConfigError = nil

		return row.temperature, row.waterVoxelTemperature, row.waterTempConductRatio, row.airTempConductRatio
	end

	local lastError = ClientLevelUtils.temperatureConfigError

	if not lastError or lastError.profileId ~= profileId or lastError.weatherId ~= weatherId or lastError.timePeriod ~= timePeriod then
		ClientLevelUtils.temperatureConfigError = {
			profileId = profileId,
			weatherId = weatherId,
			timePeriod = timePeriod
		}

		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("环境温度配置缺失，请导出温度方案表: 方案=%d 天气=%d 时段=%d", profileId, weatherId, timePeriod)
		end
	end

	return ClientLevelUtils.getDefaultTemperatureProfile()
end

local WeatherData = require("Data.weather_data")

function ClientLevelUtils.getWeatherElementInfo(weatherId)
	local wtd = WeatherData[weatherId]

	if not wtd or not wtd.ecsInfo then
		return {
			0,
			0,
			0
		}
	end

	return Utils.deepCopyTable(wtd.ecsInfo)
end

function ClientLevelUtils.setDungeonGoalStr(key)
	if not key then
		return
	end

	local str = pg.getGameString(key)

	facade:sendMsgToUI(MessageName.DUNGEON_GOAL_REFRESH, {
		goal = str
	})
end

function ClientLevelUtils.isSelfSpace()
	if pg.me and pg.me.space then
		if pg.me.space.ownerPlayerId and not string.isNilOrEmpty(pg.me.space.ownerPlayerId) then
			return pg.me.space.ownerPlayerId == pg.me.id
		else
			return true
		end
	end

	return false
end

function ClientLevelUtils.initSubComps()
	if ClientLevelUtils.factoryCls then
		return
	end

	ClientLevelUtils.factoryCls = {}

	for _, levelItemType in pairs(SandboxConst.SUB_COMPONENT_TYPE) do
		local status, cls = pcall(require, "GameApp.Sandbox.SubComponents." .. levelItemType)

		if status then
			ClientLevelUtils.factoryCls[levelItemType] = cls
		else
			logger:error("failed to load level item subcomponent %s: %s", levelItemType, tostring(cls))
		end
	end
end

function ClientLevelUtils.getLastDittoDungeonState()
	local state = pg.global.prefsCacheUtils:getInt(pg.me.uid .. ClientConst.PrefKey.DittoState, 0)

	if state > 0 then
		pg.global.prefsCacheUtils:setInt(pg.me.uid .. ClientConst.PrefKey.DittoState, SandboxConst.DITTO_DUNGEON_RESULT.DEFAULT)
	end

	return state
end

function ClientLevelUtils.playCfgAnimation(staticId, startAni, loopAni, endAni)
	if not pg.me or not pg.me.space then
		return
	end

	local entity = pg.me.space:getEntityByStaticId(staticId)

	if entity then
		entity:playCfgAnimation({
			startAni,
			loopAni,
			endAni,
			{
				true
			}
		})
	end
end

function ClientLevelUtils.getSubCompCls(name)
	ClientLevelUtils.initSubComps()

	local cls = ClientLevelUtils.factoryCls[name]

	if not cls then
		logger:error("can't find level item subcomponent %s", name)

		return
	end

	return cls
end

return ClientLevelUtils
