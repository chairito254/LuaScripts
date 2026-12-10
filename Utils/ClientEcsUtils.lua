-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\ClientEcsUtils.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("ClientEcsUtils")
local TopLogoElementSwitchItem = require("Guis.Panels.TopLogo.Node.TopLogoElementSwitchItem")
local ECSConst = require("Common.Const.ECSConst")
local Utils = require("Common.Utils.Utils")
local VoxelUtils = require("Common.Utils.VoxelUtils")
local AbilityConst = require("Common.Const.AbilityConst")
local LxGeometry = require("Common.Ability.LxGeometry")
local SysConfigData = require("Data.sys_config_data")
local breakable_grade_data = require("Data.breakable_grade_data")
local Vector3 = Vector3
local ClientEcsUtils = {}

function ClientEcsUtils.getTemperatureElementRate(elementType, growthThreshold, decreaseThreshold, bodyTemperature, sourceRate, capacity)
	return Utils.formulaSafeCall(0, 1128, elementType, growthThreshold, decreaseThreshold, bodyTemperature, sourceRate, capacity) or 0
end

function ClientEcsUtils.getTemperatureFormulaBuffer(slots)
	local buffer = ClientEcsUtils.temperatureFormulaBuffer

	if not buffer or slots > #buffer then
		buffer = require("Utils.LuaCSharpArr").New(slots)
		ClientEcsUtils.temperatureFormulaBuffer = buffer
	end

	return buffer:GetCSharpAccess()
end

function ClientEcsUtils.evaluateTemperatureFormulaBuffer(count)
	local buffer = ClientEcsUtils.temperatureFormulaBuffer

	for i = 1, count * 6, 6 do
		buffer[i] = ClientEcsUtils.getTemperatureElementRate(buffer[i], buffer[i + 1], buffer[i + 2], buffer[i + 3], buffer[i + 4], buffer[i + 5])
	end
end

function ClientEcsUtils.registerPrefabCreation(host, info)
	local ecs = pg.game.ecs
	local session = ecs.prefabCreationSession

	if not session or host.ecsPrefabSession ~= nil and host.ecsPrefabSession ~= session then
		return
	end

	local prefab = require("Common.Ecs.EcsPrefabConfig").get(info.key)

	if not prefab then
		logger:error("ECS 创建配置不存在: %s", tostring(info.key))

		return
	end

	local syncId = info.syncObject and info.syncObject.syncId or 0

	if host.ecsPrefabSession == session and syncId > 0 and syncId < host.ecsPrefabSyncId then
		return
	end

	host.ecsPrefabSession = session
	host.ecsPrefabKey = info.key
	host.ecsPrefabSyncId = syncId

	if info.syncObject then
		ecs:registerSyncObject(info.syncObject)
		appFacade.ecsMgr:RequestPrefabCreation()
	end

	return prefab
end

function ClientEcsUtils.getPrefabPart(host, kind, node, componentIndex)
	local ecs = pg.game and pg.game.ecs

	if not ecs or not host.ecsPrefabKey or host.ecsPrefabSession ~= ecs.prefabCreationSession then
		return
	end

	local catalog = require("Common.Ecs.EcsPrefabConfig")
	local config

	if kind == "EcsPartSB" or kind == "SkillBreakableSB" then
		config = catalog.findComponent(host.ecsPrefabKey, kind, componentIndex)
	else
		config = catalog.findPart(host.ecsPrefabKey, kind, node, componentIndex)
	end

	if not config then
		logger:error("ECS 部件不在创建配置中: key=%s kind=%s node=%s index=%s", host.ecsPrefabKey, kind, node, componentIndex)

		return
	end

	return type(config) == "userdata" and bdd2DeepTable(config) or config
end

ClientEcsUtils.failBubbleCooldown = 5
ClientEcsUtils.lastFailBubbleTimes = {}

function ClientEcsUtils.showFailBubble(noticeId)
	local now = UnityTime.time
	local lastTime = ClientEcsUtils.lastFailBubbleTimes[noticeId]

	if lastTime and now - lastTime < ClientEcsUtils.failBubbleCooldown then
		return
	end

	ClientEcsUtils.lastFailBubbleTimes[noticeId] = now

	pg.global.showBubbleMessage(noticeId)
end

function ClientEcsUtils.doChemFunc(funcId, globalId, partId, arg1)
	local ent = pg.getEntityByGlobalId(globalId)

	if not ent then
		return
	end
end

function ClientEcsUtils.showElementActiveTopLogo(attachTrans, type, distance)
	local elementTopLogo = TopLogoElementSwitchItem.new(attachTrans, type, distance)

	elementTopLogo:createTopLogo()

	return elementTopLogo
end

function ClientEcsUtils.getWaterVoxelTemperatureConfigs()
	local ok, configs = pcall(require, "Data.voxel_config_data")
	local tags, temperatures, heatRates = {}, {}, {}

	if ok and type(configs) == "table" then
		for id, row in pairs(configs) do
			if type(row) == "table" then
				local tag, temperature, heatRate = row.tag, row.waterVoxelTemperature, row.waterTempConductRatio

				if tag ~= nil and tag ~= "" and temperature ~= nil and temperature ~= "" and heatRate ~= nil and heatRate ~= "" then
					if type(tag) == "string" and Utils.isFiniteNumber(temperature) and Utils.isFiniteNumber(heatRate) and heatRate >= 0 then
						tags[#tags + 1] = tag
						temperatures[#temperatures + 1] = temperature
						heatRates[#heatRates + 1] = heatRate
					elseif LoggerManager.checkLogger(LoggerConst.WARN) then
						logger:warn("体素配置无效，忽略该行并沿用区域水温: %s", tostring(id))
					end
				end
			end
		end
	end

	return {
		tags = tags,
		temperatures = temperatures,
		heatRates = heatRates
	}
end

function ClientEcsUtils.getEcsFireVoxelInfo()
	local info = SysConfigData.ECS_FIRE_VOXEL_INFO
	local forceInfo = info[4] or {}

	return {
		info[1][1],
		info[1][2],
		info[2][1],
		info[2][2],
		info[3][1],
		info[3][2],
		forceInfo[1] or 0,
		forceInfo[2] or 0
	}
end

function ClientEcsUtils.getEcsBreakGradeInfo()
	local ret = {}

	for id, data in pairs(breakable_grade_data) do
		ret[data.level + 1] = data.impulseRange
	end

	return ret
end

function ClientEcsUtils.getVoxelShape(isSphereCollider, radius)
	if isSphereCollider then
		return LxGeometry.LxCircle3D(Vector3.zero, 0, radius / 2, radius, radius)
	else
		return LxGeometry.LxCircle3D(Vector3.zero, 0, radius, radius, radius)
	end
end

function ClientEcsUtils.modifyVoxels(shape, x, y, z)
	if pg.me == nil then
		return
	end

	shape.center:Set(x, y, z)

	local space = pg.me.space

	if space then
		VoxelUtils.doVoxelReact(space.id, "ignite", AbilityConst.LX_GEOMETRY_TYPE_CIRCLE3D, shape)
	end
end

function ClientEcsUtils.getChemTagList(entity, outTagList)
	outTagList = outTagList or {}

	if entity and entity.ecsShare then
		for stateName, b in pairs(ECSConst.EcsStateDef) do
			if bit.band(entity.ecsShare.state, b) > 0 then
				outTagList[#outTagList + 1] = stateName
			end
		end

		for abilityName, b in pairs(ECSConst.EcsAbilityDef) do
			if bit.band(entity.ecsShare.ability, b) > 0 then
				outTagList[#outTagList + 1] = abilityName
			end
		end
	end

	return outTagList
end

function ClientEcsUtils.setTemperaturePointer(temperature)
	if pg.pawn then
		pg.pawn.lastHudTargetTemperature = temperature
	end

	local hudV2 = pg.global and pg.global.ui and pg.global.ui.hudV2
	local temperatureComp = hudV2 and hudV2.LU and hudV2.LU.temperature

	if temperatureComp and temperatureComp.setPointerDegree then
		temperatureComp:setPointerDegree(temperature)
	end
end

function ClientEcsUtils.createEcsShare(id)
	local ecsShare = pg.game.ecs:registerEcsShares(id)

	return ecsShare.shell
end

function ClientEcsUtils.destroyEcsShare(id)
	pg.game.ecs:unregisterEcsShares(id)
end

return ClientEcsUtils
