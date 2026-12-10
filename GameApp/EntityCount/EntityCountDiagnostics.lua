-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\EntityCount\\EntityCountDiagnostics.lua

local Config = require("GameApp.EntityCount.Config.EntityCountConfig")
local Index = Config.InfoIndex
local Score = require("GameApp.EntityCount.EntityCountScore")
local ClientConst = require("Const.ClientConst")
local SceneUtils = require("Common.Utils.SceneUtils")
local PuppetData = require("Data.puppet_data")
local Diagnostics = {}
local groups = {
	{
		"NPC",
		"NPC"
	},
	{
		"Puppet",
		"ClientPuppet"
	}
}
local tiers = {
	[0] = "S",
	"A",
	"B"
}
local regions = {
	[0] = "加载区外",
	"近圈前方",
	"近圈后方",
	"前方扩展区",
	"普通加载区"
}
local states = {
	[ClientConst.EntityCount.NOT_CREATED] = "NotCreated",
	[ClientConst.EntityCount.CREATING] = "Creating",
	[ClientConst.EntityCount.CREATED] = "Created",
	[ClientConst.EntityCount.BILLBOARD] = "Billboard"
}

local function copy(source)
	local result = {}

	for key, value in pairs(source or {}) do
		result[key] = value
	end

	return result
end

local function number(value)
	if value == nil then
		return "-"
	end

	if value == math.huge then
		return "+inf"
	end

	if value == -math.huge then
		return "-inf"
	end

	return string.format("%.2f", value)
end

local function text(value)
	return (tostring(value or "-"):gsub("[\r\n\t]", " "))
end

local function exemptionReasons(owner, info)
	local reasons, staticId = {}, info[Index.STATIC_ID]

	if staticId == nil or staticId == 0 then
		reasons[#reasons + 1] = "missingStaticId"
	end

	if owner.ignoreCountLimitStaticIdMap[staticId] ~= nil then
		reasons[#reasons + 1] = "whitelist"
	end

	if info[Index.DISPLAY_LEVEL] >= 1 and not info[Index.DISTANCE_LIMITED] then
		reasons[#reasons + 1] = "displayLevel(" .. info[Index.DISPLAY_LEVEL] .. ")"
	end

	if owner:hasTracingQuest(staticId) then
		reasons[#reasons + 1] = "tracingQuest"
	end

	if #reasons == 0 and info[Index.DISTANCE_LIMITED] then
		reasons[1] = "distanceExempt"
	end

	if #reasons == 0 and info[Index.NO_MODEL] then
		reasons[1] = "noModel"
	end

	return table.concat(reasons, ",")
end

local function collectRow(owner, entityType, entityId, info, mgr, context, sceneData, spawners, tierS)
	local entity = mgr and mgr.getEntity and mgr.getEntity(entityId)
	local created = info[Index.STATE] == ClientConst.EntityCount.CREATED
	local exempt, resolvedPos, x, z = owner:isCullingExempt(entityType, info[Index.STATIC_ID], info[Index.DISPLAY_LEVEL], entityId, info[Index.POSITION], context.playerPos, info)
	local position = resolvedPos or created and entity and entity:getPosition() or info[Index.POSITION]
	local source = created and entity and "live" or "summary"

	if not created and owner.rememberCulledPosition and info[Index.CULLED_X] then
		x, z = info[Index.CULLED_X], info[Index.CULLED_Z]
	end

	if x ~= nil then
		position, source = {
			x,
			0,
			z
		}, "culledCache"
	end

	local row = {
		id = entityId,
		info = info,
		entity = entity,
		exempt = exempt,
		source = source
	}

	local function measure(pos, retained)
		local weight, region, distanceSqr, inFront = Score.calculateWeight(nil, context.playerPos, context.fx, context.fz, context.lengthSqr, pos, owner.npcLoadWeightConfig, retained, context.cx, context.cz)
		local config = owner.npcLoadWeightConfig
		local bonus = inFront and distanceSqr > config.nearSqr and config.frontDistanceDiscount * (distanceSqr - config.nearSqr) or 0

		return weight, region, distanceSqr, bonus
	end

	if position and context.playerPos then
		local dx, dz = position[1] - context.playerPos[1], position[3] - context.playerPos[3]

		row.currentDistance = math.sqrt(dx * dx + dz * dz)
		row.distanceSqr = dx * dx + dz * dz

		if context.scoring then
			row.score, row.region, row.distanceSqr, row.bonus = measure(position, created)

			local birth = info[Index.POSITION]

			if created and not exempt and not info[Index.NO_MODEL] and not info[Index.DISTANCE_LIMITED] and (position[1] ~= birth[1] or position[3] ~= birth[3]) then
				local weight, region, distanceSqr, bonus = measure(birth, false)

				if weight > row.score then
					row.score, row.region, row.distanceSqr, row.bonus = weight, region, distanceSqr, bonus
					row.source = "creationFloor"
				end
			end
		end
	end

	row.tierBonus = owner.npcLoadWeightConfig and Score.getNpcTierBonus(info, owner.npcLoadWeightConfig)

	if row.score ~= nil then
		row.score = row.score + row.tierBonus
	end

	if exempt then
		row.score = math.huge
	elseif (info[Index.NO_MODEL] or info[Index.DISTANCE_LIMITED]) and context.playerPos then
		row.score, row.region = -math.huge, 0
	end

	row.reasons = exempt and exemptionReasons(owner, info) or "-"

	local staticId, tier = info[Index.STATIC_ID], info[Index.NPC_TIER] or 0

	row.tier = tiers[tier] or tostring(tier)

	local config, template = sceneData[staticId], PuppetData[info[Index.TEMPLATE_ID]]
	local tierIndex = tier == 1 and owner.npcTierA or tier == 2 and owner.npcTierB or tierS
	local spawner = config and spawners[config.spawnerId] or spawners[tierIndex and tierIndex[staticId]]
	local configuredTier = spawner and (spawner.npcTier or -1)

	row.configTier = configuredTier == -1 and "未配置" or tiers[configuredTier] or tier ~= Config.defaultNpcTier and tiers[tier] or "未知(含未配置默认)"
	row.name = config and config.editorShowName

	if not row.name or row.name == "" then
		row.name = template and template.name and pg.getLocalizationText(template.name)
	end

	if not row.name or row.name == "" then
		row.name = "未命名NPC(" .. tostring(info[Index.TEMPLATE_ID]) .. ")"
	end

	return row
end

local function higherPriority(a, b)
	if a.score == nil or b.score == nil then
		if a.score ~= b.score then
			return a.score ~= nil
		end
	else
		if Score.isHigherPriority(a.score, b.score) then
			return true
		end

		if Score.isHigherPriority(b.score, a.score) then
			return false
		end
	end

	return tostring(a.id) < tostring(b.id)
end

function Diagnostics.appendQueues(lines, entityCount, mgr)
	lines[#lines + 1] = "NPC/Puppet full quota queues (all client summaries; +inf=豁免, -inf=不可加载):"

	if not entityCount or not entityCount.entityInfo then
		lines[#lines + 1] = "Entity count queues unavailable."

		return
	end

	local owner = setmetatable({
		entityInfo = {},
		entityTracingQuestInfo = copy(entityCount.entityTracingQuestInfo)
	}, {
		__index = entityCount
	})

	for _, group in ipairs(groups) do
		local entities = {}

		for id, info in pairs(entityCount.entityInfo[group[2]] or {}) do
			entities[id] = copy(info)
		end

		owner.entityInfo[group[2]] = entities
	end

	local playerPos, fx, fz, lengthSqr, cx, cz = owner:getNpcLoadWeightContext()
	local context = {
		playerPos = playerPos or pg.playerPos,
		fx = fx,
		fz = fz,
		lengthSqr = lengthSqr,
		cx = cx,
		cz = cz,
		scoring = playerPos ~= nil and owner.npcLoadWeightConfig ~= nil
	}
	local space = pg.space
	local sceneData = space and SceneUtils.getSceneEntityData(space.sceneId, space.id) or {}
	local spawners = space and SceneUtils.getSceneSpawnerData(space.sceneId, space.id) or {}
	local tierS = space and SceneUtils.getSceneData(space.sceneId, "scene_npc_tier_0_data", space.id) or {}

	lines[#lines + 1] = "quotaResult=当前快照的配额预计结果；runtimeState=实际状态。分片调度、pending、置换分差可能使两者暂时不同。"
	lines[#lines + 1] = "豁免优先，普通候选按距离分加有限等级分后的总分降序；tier为原等级(未配置使用默认值)，configTier为原始配置。同分按id稳定输出。distanceXZ/区域/分项来自scoreSource，currentDistanceXZ为当前水平距离。"
	lines[#lines + 1] = "baseScore=" .. number(owner.npcLoadWeightConfig and owner.npcLoadWeightConfig.baseScore) .. " replaceScoreMargin=" .. number(owner.replaceScoreMargin) .. " scoring=" .. (context.scoring and "camera" or "unavailable(no player/camera/config)")

	for _, group in ipairs(groups) do
		local name, entityType = group[1], group[2]
		local rows, exemptCount, createdCount, pendingCount, unknownPending = {}, 0, 0, 0, {}
		local pending = owner.requestCreateMap[entityType] or {}

		for id, info in pairs(owner.entityInfo[entityType]) do
			local row = collectRow(owner, entityType, id, info, mgr, context, sceneData, spawners, tierS)

			row.pending = pending[id] ~= nil
			rows[#rows + 1] = row

			if row.exempt then
				exemptCount = exemptCount + 1
			end

			if info[Index.STATE] == ClientConst.EntityCount.CREATED then
				createdCount = createdCount + 1
			end
		end

		for id in pairs(pending) do
			pendingCount = pendingCount + 1

			if not owner.entityInfo[entityType][id] then
				unknownPending[#unknownPending + 1] = tostring(id)
			end
		end

		table.sort(rows, higherPriority)
		table.sort(unknownPending)

		local limit = owner.entityCountLimit[entityType]
		local snapshotLimit = entityType == "NPC" and limit > 0 and math.max(limit, exemptCount + math.min(limit, Config.ordinaryNpcReserve)) or limit
		local slots = math.max(0, snapshotLimit - exemptCount - #unknownPending)

		lines[#lines + 1] = string.format("[%s quota queue] total=%d limit=%d currentEffectiveLimit=%d snapshotLimit=%d exempt=%d ordinarySlots=%d created=%d pending=%d unknownPending=%d", name, #rows + #unknownPending, limit, owner:getEffectiveCountLimit(entityType), snapshotLimit, exemptCount, slots, createdCount, pendingCount, #unknownPending)

		local rank = 0

		for index, row in ipairs(rows) do
			local result, ordinaryRank = "评分不可用", "-"

			if row.exempt then
				result = "豁免显示"
			elseif row.score == -math.huge then
				result = row.info[Index.DISTANCE_LIMITED] and "不可加载(豁免距离)" or row.info[Index.NO_MODEL] and "不可加载(无模型距离)" or "不可加载"
			elseif row.score ~= nil then
				rank = rank + 1
				ordinaryRank = tostring(rank)
				result = rank <= slots and "显示" or "名额不足-" .. (row.tier == "S" and "S" or "A/B")
			end

			local state = states[row.info[Index.STATE]] or tostring(row.info[Index.STATE])

			if row.entity and row.entity._isDestroyingEntity then
				state = state .. "/Destroying"
			end

			lines[#lines + 1] = string.format("[%s #%d] name=%s actorId=%s id=%s staticId=%s templateId=%s configTier=%s tier=%s distanceXZ=%s region=%s distanceScore=%s frontBonus=%s tierBonus=%s score=%s quotaResult=%s ordinaryRank=%s runtimeState=%s pending=%s scoreSource=%s currentDistanceXZ=%s reasons=%s", name, index, text(row.name), text(row.entity and row.entity.actorId), text(row.id), text(row.info[Index.STATIC_ID]), text(row.info[Index.TEMPLATE_ID]), row.configTier, row.tier, number(row.distanceSqr and math.sqrt(row.distanceSqr)), regions[row.region] or "-", number(row.distanceSqr and -row.distanceSqr), number(row.bonus), number(row.tierBonus), number(row.score), result, ordinaryRank, state, tostring(row.pending), row.source, number(row.currentDistance), row.reasons) .. " distanceLimited=" .. tostring(row.info[Index.DISTANCE_LIMITED] or false)
		end

		for _, id in ipairs(unknownPending) do
			lines[#lines + 1] = "[" .. name .. " pending] id=" .. id .. " runtimeState=Creating summary=unavailable quotaResult=预占名额"
		end

		if #rows == 0 and #unknownPending == 0 then
			lines[#lines + 1] = "[" .. name .. "] No candidates."
		end
	end
end

return Diagnostics
