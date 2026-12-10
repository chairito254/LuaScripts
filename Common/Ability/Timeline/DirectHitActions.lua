-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitActions.lua

local AbilityConst = require("Common.Const.AbilityConst")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ImpulseData = require("Data.impulse_data")
local CombatLogger = require("Common.Ability.CombatLogger")
local Lume = require("Core.Common.lume")
local DirectHitActions = {
	enabled = true
}
local statePool = {}
local EMPTY_TABLE = {}

DirectHitActions.handlers = {
	[100] = require("Common.Ability.Timeline.DirectHitTimeline100"),
	[101] = require("Common.Ability.Timeline.DirectHitTimeline101"),
	[102] = require("Common.Ability.Timeline.DirectHitTimeline102"),
	[103] = require("Common.Ability.Timeline.DirectHitTimeline103"),
	[104] = require("Common.Ability.Timeline.DirectHitTimeline104"),
	[105] = require("Common.Ability.Timeline.DirectHitTimeline105"),
	[106] = require("Common.Ability.Timeline.DirectHitTimeline106"),
	[109] = require("Common.Ability.Timeline.DirectHitTimeline109")
}

function DirectHitActions.find(owner, id, contextId)
	if not owner then
		return
	end

	for _, state in ipairs(owner.directHitStates or EMPTY_TABLE) do
		if state.id == id and (not contextId or state.context.id == contextId) then
			return state
		end
	end
end

function DirectHitActions.cancelTimer(state)
	if state.timerId then
		state.owner:removeEntityTimer(state.timerId)

		state.timerId = nil
	end
end

function DirectHitActions.updateTime(state)
	local now = state.owner.entityTimer.elapsed
	local delta = now - state.timerTime

	state.timerTime = now

	if state.freezeDuration then
		local frozen = math.min(delta, math.max(0, state.freezeDuration))

		state.time = state.time + frozen * state.rate + delta - frozen
		state.freezeDuration = state.freezeDuration - delta

		if state.freezeDuration <= 0 then
			state.freezeDuration = nil
			state.rate = 1
		end
	else
		state.time = state.time + delta * state.rate
	end
end

function DirectHitActions.schedule(state)
	DirectHitActions.cancelTimer(state)

	local delay = math.huge

	if state.rate > 0 then
		if state.length ~= -1 then
			delay = math.max(0, state.length - state.time) / state.rate
		end

		if not state.notified and state.handler.notifyTime then
			delay = math.min(delay, math.max(0, state.handler.notifyTime - state.time) / state.rate)
		end
	end

	if state.freezeDuration then
		delay = math.min(delay, math.max(0, state.freezeDuration))
	end

	if delay < math.huge then
		state.timerId = state.owner:addEntityTimer(delay, state.callback)
	end
end

function DirectHitActions.run(state, method, event, notifyTime)
	local ctx = state.context

	if not ctx then
		return
	end

	state.executing = true
	ctx.timelineEventStr, ctx.timelineNotifyTime = event, notifyTime

	local ok, err = xpcall(method, debug.traceback, state)

	ctx.timelineEventStr, ctx.timelineNotifyTime = nil
	state.executing = nil

	if not ok then
		CombatLogger.logException("direct hit action error", err)
	end
end

function DirectHitActions.enter(state)
	local owner, params, ctx = state.owner, state.params, state.context

	if not Utils.isCreation(owner) and not Utils.isSpellField(owner) and params.attackForceType ~= AbilityConst.ATTACK_FORCE_KNOCK_NONE and params.attackForceType ~= AbilityConst.ATTACK_FORCE_KNOCK_SHAKE then
		owner:setActionMask(AbilityConst.ACTION_MASK_IN_HIT, true)

		if state.stopRequested then
			return
		end
	end

	if pg.component == "client" then
		if owner == pg.pawn and owner.sendRazerEventOnHit then
			owner:sendRazerEventOnHit(state.id)
		end

		if not owner.deformData and state.ability and state.ability:isStolenAbility() then
			owner:doAbilityDeform(state.ability)
		end
	end

	state.handler:enter(owner.combatAction, ctx)

	if owner.playModelShake then
		local attacker = pg.getEntityByActorId(params.attackerActorId)
		local impulse = ImpulseData[params.impulseId]

		if impulse and impulse.modelShakeId and (params.attackerActorId == 0 or attacker and (attacker.isMainPlayer or attacker.isMainPet)) then
			owner:playModelShake(impulse.modelShakeId, params)
		end
	end

	if owner.addHitImpulse and params.attackForceType == AbilityConst.ATTACK_FORCE_KNOCK_UP then
		local h, v = params:getImpulse(owner:isInAir())

		owner:addHitImpulse(h, v, params.impulseDir, params.impulseId, params.airAttackLevel)

		params.impulseH, params.impulseV, params.impulseDir = nil
	end
end

function DirectHitActions.notify(state)
	state.handler:notify(state.owner.combatAction, state.context)
end

function DirectHitActions.exit(state)
	if state.handler.exit then
		state.handler:exit(state.owner.combatAction, state.context)
	end
end

function DirectHitActions.cleanup(state)
	state.handler:cleanup(state.owner.combatAction, state.context)
end

function DirectHitActions.returnPendingParams(params)
	local pool = params.classKind == AbilityConst.TIMELINE_HIT and pg.global.abilityMgr.hitParamsPool or pg.global.abilityMgr.combatParamsPool

	pool:returnObject(params)
end

function DirectHitActions.stop(state, interrupt)
	if state.stopping then
		return
	end

	if state.executing then
		state.stopRequested, state.interrupt = true, interrupt

		return
	end

	state.stopping = true

	DirectHitActions.updateTime(state)
	DirectHitActions.cancelTimer(state)

	local owner, ctx, params = state.owner, state.context, state.params

	if interrupt == false and pg.component == "client" and owner.authority == Const.AUTHORITY_MASTER and (not ctx.constCasterInfo or ctx.constCasterInfo.castSource ~= AbilityConst.CAST_SOURCE.DIALOGUE_GRAPH) then
		owner:serverMsg("RPC_CS_StopTimelineByTime", ctx.id, state.time, state.id)
	end

	DirectHitActions.run(state, DirectHitActions.exit, AbilityConst.TIMELINE_EVENT_EXIT)

	if state.handler.cleanup then
		DirectHitActions.run(state, DirectHitActions.cleanup)
	end

	Lume.removeFromArr(owner.directHitStates, state)

	ctx.directHitParams = nil

	owner:returnCombatContext(ctx, true)
	owner:refreshAbilityMask(state.ability)
	owner:setActionMask(AbilityConst.ACTION_MASK_IN_HIT, false)
	owner:setActionMask(AbilityConst.ACTION_MASK_IN_HIT_BACKSWING, false)

	if owner.updateStateCache then
		owner:updateStateCache("THORNS_HIT_ST")
	end

	pg.global.abilityMgr.hitParamsPool:returnObject(params)

	local pending, callback = state.pending, state.callback

	Lume.clear(state)

	state.callback = callback
	statePool[#statePool + 1] = state

	if pending then
		local accepted = not owner.isAbilityComDestroyed and not owner.isDestroyed and owner.actorTimeline:setTimeline(pending.id, pending.rate, pending.params, pending.layer)

		if not accepted then
			DirectHitActions.returnPendingParams(pending.params)
		end
	end
end

function DirectHitActions.defer(owner, layer, id, rate, params)
	if not owner then
		return false
	end

	for _, state in ipairs(owner.directHitStates or EMPTY_TABLE) do
		if state.layer == layer and state.executing and layer ~= AbilityConst.ACTION_TIMELINE_LAYER_PARALLEL then
			if state.pending then
				DirectHitActions.returnPendingParams(state.pending.params)
			end

			state.pending = {
				id = id,
				rate = rate,
				params = params,
				layer = layer
			}
			state.stopRequested, state.interrupt = true, true

			return true
		end
	end

	return false
end

function DirectHitActions.stopLayer(owner, layer, id, interrupt)
	local states = owner and owner.directHitStates

	if not states then
		return
	end

	local allIds = not ToBool(id)

	for index = #states, 1, -1 do
		local state = states[index]

		if state and (not layer or state.layer == layer) then
			local pending = state.pending

			if pending and (allIds or pending.id == id) then
				state.pending = nil

				DirectHitActions.returnPendingParams(pending.params)
			end

			if allIds or state.id == id then
				DirectHitActions.stop(state, interrupt)
			end
		end
	end
end

function DirectHitActions.setFrameFreeze(owner, id, rate, duration)
	if duration <= 0 or not owner then
		return
	end

	for _, state in ipairs(owner.directHitStates or EMPTY_TABLE) do
		if state.id == id then
			DirectHitActions.updateTime(state)

			state.rate, state.freezeDuration = rate, duration

			DirectHitActions.schedule(state)
		end
	end
end

function DirectHitActions:onTimer(state)
	state.timerId = nil

	DirectHitActions.updateTime(state)

	local time = state.handler.notifyTime

	if not state.notified and time and time < state.time then
		state.notified = true

		DirectHitActions.run(state, DirectHitActions.notify, tostring(time), time)
	end

	if state.stopRequested then
		DirectHitActions.stop(state, state.interrupt)
	elseif state.length ~= -1 and state.time > state.length then
		DirectHitActions.stop(state, false)
	else
		DirectHitActions.schedule(state)
	end
end

function DirectHitActions.play(owner, id, rate, params, layer)
	if not owner then
		return false
	end

	local handler = DirectHitActions.handlers[id]
	local ctx = owner:getCombatContextFromCache(AbilityConst.COMBAT_CONTEXT_TYPE_TIMELINE, params.combatContextId)

	if not ctx then
		return false
	end

	local state = statePool[#statePool]

	if state then
		statePool[#statePool] = nil
	else
		state = {}
	end

	state.callback = state.callback or function()
		DirectHitActions:onTimer(state)
	end
	state.owner, state.id, state.params, state.context, state.handler = owner, id, params, ctx, handler
	state.layer, state.rate, state.time = layer or handler.layer, rate or 1, 0
	state.timerTime = owner.entityTimer.elapsed
	state.length = params.overrideTimeLength or handler.length

	if owner.authority == Const.AUTHORITY_SIMULATED_PROXY and state.length ~= -1 then
		state.length = state.length + AbilityConst.MAX_DELAY_TIME
	end

	local attacker = pg.getEntityByActorId(params.attackerActorId)
	local ability = attacker and attacker:getRawAbility(params.attackerAbilityId, params.attackerAbilityStoreType)

	state.ability = ability
	ctx.BPName = "timeline_" .. id
	ctx.timelineId = id
	ctx.srcCombatContextId, ctx.srcCastingCombatContextId = ctx.id, owner.srcCastingCombatContextId

	ctx:setConstCasterInfo(params.constCasterInfo, params.attackerActorId)

	ctx.abilityId, ctx.abilityStoreType = ability and ability.abilityId, ability and ability.storeType
	ctx.srcType, ctx.ctxType = params.srcType, AbilityConst.COMBAT_CONTEXT_TYPE_TIMELINE
	ctx.directHitParams, params.combatContextId = params, ctx.id

	if ToBool(params.targetActorId) then
		ctx.runtimeTargetInfo = pg.global.abilityMgr.runtimeTargetInfoPool:get(true)

		ctx.runtimeTargetInfo:initTarget(params.targetActorId, params.targetHitPos, params.hitIdx, params.targetHitPartIdx, true)
	else
		ctx.runtimeTargetInfo = nil
	end

	owner.directHitStates = owner.directHitStates or {}
	owner.directHitStates[#owner.directHitStates + 1] = state

	DirectHitActions.run(state, DirectHitActions.enter, AbilityConst.TIMELINE_EVENT_ENTER)

	if state.stopRequested then
		DirectHitActions.stop(state, state.interrupt)
	else
		DirectHitActions.schedule(state)
	end

	owner:refreshAbilityMask(ability)

	if owner.updateStateCache then
		owner:updateStateCache("THORNS_HIT_ST")
	end

	return true
end

return DirectHitActions
