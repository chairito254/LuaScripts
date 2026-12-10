-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\EntityCount\\EntityCountScore.lua

local InfoIndex = require("GameApp.EntityCount.Config.EntityCountConfig").InfoIndex
local STATIC_ID, POSITION, STATE = InfoIndex.STATIC_ID, InfoIndex.POSITION, InfoIndex.STATE
local DISPLAY_LEVEL, NO_MODEL = InfoIndex.DISPLAY_LEVEL, InfoIndex.NO_MODEL
local NPC_TIER, DISTANCE_LIMITED = InfoIndex.NPC_TIER, InfoIndex.DISTANCE_LIMITED
local EntityManager = require("Core.Common.EntityManager")
local SysConfigData = require("Data.sys_config_data")
local ClientConst = require("Const.ClientConst")
local ClientSwitch = require("Common.ClientSwitch")
local EntityCountScore = {}
local NEGATIVE_INFINITY = -math.huge

function EntityCountScore.getNpcTierBonus(info, loadConfig)
	local tier = info[NPC_TIER]

	if tier == 0 then
		return loadConfig.tierSBonus
	end

	if tier == 1 then
		return loadConfig.tierABonus
	end

	return loadConfig.tierBBonus
end

function EntityCountScore.isHigherPriority(weight, otherWeight, margin)
	if weight == math.huge or weight == NEGATIVE_INFINITY or otherWeight == math.huge or otherWeight == NEGATIVE_INFINITY then
		return otherWeight < weight
	end

	return weight > otherWeight + (margin or 0)
end

function EntityCountScore.isInCameraSector(npcPos, cameraX, cameraZ, forwardX, forwardZ, forwardLengthSqr, loadConfig, isCreated, npcX, npcZ)
	local viewOffsetX = (npcX or npcPos[1]) - cameraX
	local viewOffsetZ = (npcZ or npcPos[3]) - cameraZ
	local viewDistanceSqr = viewOffsetX * viewOffsetX + viewOffsetZ * viewOffsetZ

	if viewDistanceSqr <= loadConfig.epsilon then
		return true
	elseif forwardLengthSqr > loadConfig.epsilon then
		local dot = forwardX * viewOffsetX + forwardZ * viewOffsetZ
		local dotSqr = dot * dot
		local cosHalfAngle = loadConfig.cosHalfAngle
		local cosHalfAngleSqr = loadConfig.cosHalfAngleSqr

		if isCreated then
			cosHalfAngle = loadConfig.cosRetainHalfAngle
			cosHalfAngleSqr = loadConfig.cosRetainHalfAngleSqr
		end

		local thresholdSqr = cosHalfAngleSqr * forwardLengthSqr * viewDistanceSqr

		if cosHalfAngle >= 0 then
			return dot >= 0 and thresholdSqr <= dotSqr
		else
			return dot >= 0 or dotSqr <= thresholdSqr
		end
	end

	return false
end

function EntityCountScore:calculateWeight(playerPos, forwardX, forwardZ, forwardLengthSqr, npcPos, loadConfig, isCreated, cameraX, cameraZ, weightOnly, npcX, npcZ)
	local offsetX = (npcX or npcPos[1]) - playerPos[1]
	local offsetZ = (npcZ or npcPos[3]) - playerPos[3]
	local distanceSqr = offsetX * offsetX + offsetZ * offsetZ
	local isNear = distanceSqr <= loadConfig.nearSqr

	if isNear and weightOnly then
		return loadConfig.baseScore - distanceSqr
	elseif weightOnly and distanceSqr > loadConfig.frontSqr and distanceSqr > loadConfig.farSqr then
		return NEGATIVE_INFINITY
	end

	local inFront

	if self then
		inFront = self:_isNpcInCameraSector(npcPos, cameraX, cameraZ, forwardX, forwardZ, forwardLengthSqr, loadConfig, isCreated, npcX, npcZ)
	else
		inFront = EntityCountScore.isInCameraSector(npcPos, cameraX, cameraZ, forwardX, forwardZ, forwardLengthSqr, loadConfig, isCreated, npcX, npcZ)
	end

	local region

	if isNear then
		region = inFront and 1 or 2
	elseif inFront and distanceSqr <= loadConfig.frontSqr then
		region = 3
	elseif distanceSqr <= loadConfig.farSqr then
		region = 4
	else
		return NEGATIVE_INFINITY, 0, distanceSqr, inFront
	end

	local weight = loadConfig.baseScore - distanceSqr

	if inFront and not isNear then
		weight = weight + loadConfig.frontDistanceDiscount * (distanceSqr - loadConfig.nearSqr)
	end

	if weightOnly then
		return weight
	end

	return weight, region, distanceSqr, inFront
end

function EntityCountScore:getCandidateWeight(entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, loadConfig, cameraX, cameraZ, resolvedPos, resolvedX, resolvedZ)
	local isCreated = info[STATE] == ClientConst.EntityCount.CREATED
	local npcPos = resolvedPos or info[POSITION]

	if isCreated and resolvedPos == nil and resolvedX == nil then
		local entity = EntityManager.getEntity(entityId)

		if entity ~= nil then
			npcPos = entity:getPosition()
		end
	end

	local weight

	if self then
		weight = self:_calcNpcLoadWeight(playerPos, forwardX, forwardZ, forwardLengthSqr, npcPos, loadConfig, isCreated, cameraX, cameraZ, true, resolvedX, resolvedZ)
	else
		weight = EntityCountScore.calculateWeight(nil, playerPos, forwardX, forwardZ, forwardLengthSqr, npcPos, loadConfig, isCreated, cameraX, cameraZ, true, resolvedX, resolvedZ)
	end

	if isCreated and ((resolvedX or npcPos[1]) ~= info[POSITION][1] or (resolvedZ or npcPos[3]) ~= info[POSITION][3]) then
		local creationWeight

		if self then
			creationWeight = self:_calcNpcLoadWeight(playerPos, forwardX, forwardZ, forwardLengthSqr, info[POSITION], loadConfig, false, cameraX, cameraZ, true)
		else
			creationWeight = EntityCountScore.calculateWeight(nil, playerPos, forwardX, forwardZ, forwardLengthSqr, info[POSITION], loadConfig, false, cameraX, cameraZ, true)
		end

		weight = math.max(weight, creationWeight)
	end

	return weight + EntityCountScore.getNpcTierBonus(info, loadConfig)
end

function EntityCountScore.getScheduledWeight(owner, entityType, entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, cameraX, cameraZ)
	if info[NO_MODEL] or info[DISTANCE_LIMITED] then
		return owner:getDistanceExemptionDecision(entityType, entityId, info, playerPos)
	end

	local ignored, resolvedPos, resolvedX, resolvedZ = owner:isCullingExempt(entityType, info[STATIC_ID], info[DISPLAY_LEVEL], entityId, info[POSITION], playerPos, info)

	if ignored then
		return owner:isCreationCandidate(entityType, entityId, info) and math.huge or nil
	end

	return EntityCountScore.getCandidateWeight(nil, entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, owner.npcLoadWeightConfig, cameraX, cameraZ, resolvedPos, resolvedX, resolvedZ)
end

function EntityCountScore:getSelectionWeight(entityType, entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, cameraX, cameraZ)
	if info[NO_MODEL] or info[DISTANCE_LIMITED] then
		return self:getDistanceExemptionDecision(entityType, entityId, info, playerPos)
	end

	local ignored, resolvedPos, resolvedX, resolvedZ = self:isCullingExempt(entityType, info[STATIC_ID], info[DISPLAY_LEVEL], entityId, info[POSITION], playerPos, info)

	if ignored then
		return self:isCreationCandidate(entityType, entityId, info) and math.huge or nil
	end

	return self:_getNpcCandidateWeight(entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, self.npcLoadWeightConfig, cameraX, cameraZ, resolvedPos, resolvedX, resolvedZ)
end

function EntityCountScore:createConfig(defaults, target)
	local scoreDefaults = defaults.score
	local rNear = self:_getNpcLoadConfigNumber("NPC_LOAD_R_NEAR", scoreDefaults.near)
	local rFront = self:_getNpcLoadConfigNumber("NPC_LOAD_R_FRONT", scoreDefaults.front)
	local rFar = self:_getNpcLoadConfigNumber("NPC_LOAD_R_FAR", scoreDefaults.far)
	local halfAngle = self:_getNpcLoadConfigNumber("NPC_LOAD_HALF_ANGLE", scoreDefaults.halfAngle)
	local cosHalfAngle = math.cos(halfAngle * math.pi / 180)
	local cosRetainHalfAngle = math.cos(math.min(halfAngle + scoreDefaults.retainAngleMargin, 180) * math.pi / 180)

	target = target or {}
	target.nearSqr = rNear * rNear
	target.frontSqr = rFront * rFront
	target.farSqr = rFar * rFar
	target.cosHalfAngle = cosHalfAngle
	target.cosHalfAngleSqr = cosHalfAngle * cosHalfAngle
	target.cosRetainHalfAngle = cosRetainHalfAngle
	target.cosRetainHalfAngleSqr = cosRetainHalfAngle * cosRetainHalfAngle
	target.epsilon = defaults.epsilon
	target.baseScore = scoreDefaults.base
	target.frontDistanceDiscount = scoreDefaults.frontDiscount

	assert(scoreDefaults.tierBBonus >= 0 and scoreDefaults.tierABonus >= scoreDefaults.tierBBonus and scoreDefaults.tierSBonus >= scoreDefaults.tierABonus and scoreDefaults.tierSBonus < math.huge, "NPC tier bonuses must be finite and S >= A >= B >= 0")

	target.tierSBonus, target.tierABonus, target.tierBBonus = scoreDefaults.tierSBonus, scoreDefaults.tierABonus, scoreDefaults.tierBBonus

	return target
end

function EntityCountScore:findCandidates(entityType, entities, playerPos, forwardX, forwardZ, forwardLengthSqr, cameraX, cameraZ)
	local createEntityId
	local createWeight = NEGATIVE_INFINITY
	local destroyEntityId
	local destroyWeight = math.huge

	for entityId, info in pairs(entities) do
		local entityState = info[STATE]
		local isCreated = entityState == ClientConst.EntityCount.CREATED
		local canCreate = not isCreated and self:isCreationCandidate(entityType, entityId, info)
		local weight

		if isCreated or canCreate then
			weight = EntityCountScore.getSelectionWeight(self, entityType, entityId, info, playerPos, forwardX, forwardZ, forwardLengthSqr, cameraX, cameraZ)
		end

		if weight ~= nil then
			if canCreate then
				createEntityId, createWeight = self:selectCreationCandidate(entityType, entities, entityId, weight, createEntityId, createWeight)
			elseif isCreated and EntityCountScore.isHigherPriority(destroyWeight, weight) then
				destroyEntityId = entityId
				destroyWeight = weight
			end
		end
	end

	return createEntityId, createWeight, destroyEntityId, destroyWeight
end

function EntityCountScore.readConfigNumber(configKey, defaultValue)
	if IS_MOBILE then
		local mobileValue = SysConfigData[configKey .. "_MOBILE"]

		if mobileValue ~= nil then
			return mobileValue
		end
	end

	return SysConfigData[configKey] or defaultValue
end

function EntityCountScore.sampleContext()
	local centerPos = pg.playerPos
	local cameraMgr = pg.global and pg.global.cameraMgr

	if centerPos == nil or cameraMgr == nil then
		return nil
	end

	local context = ClientSwitch.EnableBigBallEntityLoadCenter and ClientConst.ENABLE_BILLBOARD_ENTITY and pg.me and pg.me.currentContext

	if context and context.className == "DriveBallContext" and context._inControl then
		local ball = context.ballEnt

		if ball and ball:isBallReady() then
			centerPos = ball:getPositionAgentPosition()
		end
	end

	local cameraX, _, cameraZ, forwardX, _, forwardZ = cameraMgr:GetWorldCameraPositionAndForwardEx()

	forwardX = forwardX or 0
	forwardZ = forwardZ or 0

	local forwardLengthSqr = forwardX * forwardX + forwardZ * forwardZ

	return centerPos, forwardX, forwardZ, forwardLengthSqr, cameraX, cameraZ
end

return EntityCountScore
