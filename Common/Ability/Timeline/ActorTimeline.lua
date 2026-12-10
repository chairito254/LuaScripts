-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\ActorTimeline.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Class = require("Core.Framework.Class")
local AbilityConst = require("Common.Const.AbilityConst")
local ActionTimeline = require("Common.Ability.Timeline.ActionTimeline")
local CombatLogger = require("Common.Ability.CombatLogger")
local ActionTimelineParams = require("Common.Ability.Timeline.ActionTimelineParams")
local DirectHitActions = require("Common.Ability.Timeline.DirectHitActions")
local ActorTimeline = Class.LiteClass("ActorTimeline")
local pg = pg
local ToBool = ToBool

function ActorTimeline:ctor(owner)
	self.owner = owner
	self.baseTimeline = ActionTimeline(owner, AbilityConst.ACTION_TIMELINE_LAYER_BASE)
	self.additiveTimeline = ActionTimeline(owner, AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE)
	self.parallelTimelines = {}
end

function ActorTimeline:init()
	self.baseTimeline:init()
	self.additiveTimeline:init()

	for _, timeline in ipairs(self.parallelTimelines) do
		timeline:init()
	end
end

function ActorTimeline:activate(deltaSeconds)
	self.baseTimeline:tick(deltaSeconds)
	self.additiveTimeline:tick(deltaSeconds)

	for pos = #self.parallelTimelines, 1, -1 do
		self.parallelTimelines[pos]:tick(deltaSeconds)

		if self.owner.isDestroyed then
			return
		end

		if self.parallelTimelines[pos] and not self.parallelTimelines[pos].isPlaying then
			table.remove(self.parallelTimelines, pos)
		end
	end
end

function ActorTimeline:setTimeline(timelineId, playRate, timelineParams, overrideLayer)
	local entity = self.owner

	if not entity then
		return false
	end

	local direct = DirectHitActions.enabled and timelineParams.classKind == AbilityConst.TIMELINE_HIT and DirectHitActions.handlers[timelineId]
	local timelineTemplate = direct or pg.global.abilityMgr:getTimelineTemplate(timelineId)

	if not timelineTemplate then
		if LoggerManager.checkLogger(LoggerConst.WARN) then
			CombatLogger.warn("@jqj timelineTemplate not found", timelineId)
		end

		return false
	end

	self:tryHandleAttackData(timelineParams)

	local layer = timelineTemplate.layer

	layer = overrideLayer or layer

	self:cancelPendingDirectHit(layer)

	if DirectHitActions.defer(entity, layer, timelineId, playRate, timelineParams) then
		return true
	end

	if layer ~= AbilityConst.ACTION_TIMELINE_LAYER_PARALLEL then
		DirectHitActions.stopLayer(entity, layer, nil, true)
	end

	if direct then
		local current = layer == AbilityConst.ACTION_TIMELINE_LAYER_BASE and self.baseTimeline or layer == AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE and self.additiveTimeline

		if current and current.lock > 0 then
			self.pendingDirectHits = self.pendingDirectHits or {}

			local pending = {
				id = timelineId,
				rate = playRate,
				params = timelineParams,
				timeline = current
			}

			self.pendingDirectHits[layer] = pending

			function current.pendingHandoff()
				self:playPendingDirectHit(layer)
			end

			return true
		end

		if layer == AbilityConst.ACTION_TIMELINE_LAYER_BASE and self.baseTimeline.isPlaying then
			self.baseTimeline:stopTimeline()
		elseif layer == AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE and self.additiveTimeline.isPlaying then
			self.additiveTimeline:stopTimeline()
		end

		local accepted = DirectHitActions.play(entity, timelineId, playRate, timelineParams, layer)

		return accepted
	end

	if layer == AbilityConst.ACTION_TIMELINE_LAYER_BASE then
		self.baseTimeline:setTimeline(timelineId, playRate, timelineParams)
	elseif layer == AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE then
		self.additiveTimeline:setTimeline(timelineId, playRate, timelineParams)
	elseif layer == AbilityConst.ACTION_TIMELINE_LAYER_PARALLEL then
		local actionTimeline = ActionTimeline.new(self.owner, layer)

		self.parallelTimelines[#self.parallelTimelines + 1] = actionTimeline

		actionTimeline:setTimeline(timelineId, playRate, timelineParams)
	else
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			CombatLogger.error("ActorTimeline:setCombatActionTimeline layer error", timelineId, layer)
		end

		return false
	end

	return true
end

function ActorTimeline:playPendingDirectHit(layer)
	local pending = self.pendingDirectHits[layer]

	self.pendingDirectHits[layer] = nil
	pending.timeline.pendingHandoff = nil

	pending.timeline.pendingTimelineCmdParams:clear()

	if not self:setTimeline(pending.id, pending.rate, pending.params, layer) then
		pg.global.abilityMgr.hitParamsPool:returnObject(pending.params)
	end
end

function ActorTimeline:cancelPendingDirectHit(layer, id)
	if not self.pendingDirectHits then
		return
	end

	for pendingLayer, pending in pairs(self.pendingDirectHits) do
		if (not layer or pendingLayer == layer) and (not ToBool(id) or pending.id == id) then
			pending.timeline.pendingHandoff = nil

			pg.global.abilityMgr.hitParamsPool:returnObject(pending.params)

			self.pendingDirectHits[pendingLayer] = nil
		end
	end
end

function ActorTimeline:tryHandleAttackData(timelineParams)
	if timelineParams.srcCalcResultNodeId and timelineParams.getAttackDataByServerRef then
		local attackData = timelineParams:getAttackDataByServerRef(timelineParams.srcCtxType, timelineParams.srcTemplateId, timelineParams.srcCalcResultNodeId)

		if attackData then
			timelineParams.attackData = attackData
		else
			if LoggerManager.checkLogger(LoggerConst.ERROR) then
				CombatLogger.error("HitActionTimelineParam ref lookup failed", timelineParams.srcCtxType, timelineParams.srcTemplateId, timelineParams.srcCalcResultNodeId)
			end

			timelineParams.attackData = timelineParams.attackData or {}
		end
	end
end

function ActorTimeline:stopTimeline(layer, timelineId)
	self:cancelPendingDirectHit(layer, timelineId)

	local entity = self.owner

	if not entity then
		return false
	end

	DirectHitActions.stopLayer(entity, layer, timelineId, true)

	if layer == AbilityConst.ACTION_TIMELINE_LAYER_BASE then
		if self.baseTimeline.isPlaying and (not ToBool(timelineId) or self.baseTimeline.timelineId == timelineId) then
			if LoggerManager.checkLogger(LoggerConst.DEBUG) then
				CombatLogger.debug("stop base layer timeline", self.baseTimeline.timeline.id)
			end

			self.baseTimeline:stopTimeline()
		end
	elseif layer == AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE then
		if self.additiveTimeline.isPlaying and (not ToBool(timelineId) or self.additiveTimeline.timelineId == timelineId) then
			if LoggerManager.checkLogger(LoggerConst.DEBUG) then
				CombatLogger.debug("stop additive layer timeline", self.additiveTimeline.timeline.id)
			end

			self.additiveTimeline:stopTimeline()
		end
	else
		for idx, timeline in ipairs(self.parallelTimelines) do
			if not ToBool(timelineId) or timeline.timelineId == timelineId then
				timeline:stopTimeline()
			end
		end
	end

	return true
end

function ActorTimeline:resetTimeline(layer, timelineId)
	self:cancelPendingDirectHit(layer, timelineId)

	local entity = self.owner

	if not entity then
		return false
	end

	DirectHitActions.stopLayer(entity, layer, timelineId, false)

	if layer == AbilityConst.ACTION_TIMELINE_LAYER_BASE then
		if self.baseTimeline.isPlaying and (not ToBool(timelineId) or self.baseTimeline.timelineId == timelineId) then
			if LoggerManager.checkLogger(LoggerConst.DEBUG) then
				CombatLogger.debug("@hyj reset base layer timeline", self.baseTimeline.timeline.id)
			end

			self.baseTimeline:resetTimeline()
		end
	elseif layer == AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE then
		if self.additiveTimeline.isPlaying and (not ToBool(timelineId) or self.additiveTimeline.timelineId == timelineId) then
			if LoggerManager.checkLogger(LoggerConst.DEBUG) then
				CombatLogger.debug("@hyj reset additive layer timeline", self.additiveTimeline.timeline.id)
			end

			self.additiveTimeline:resetTimeline()
		end
	else
		for idx, timeline in ipairs(self.parallelTimelines) do
			if not ToBool(timelineId) or timeline.timelineId == timelineId then
				timeline:resetTimeline()
			end
		end
	end

	return true
end

function ActorTimeline:stopCombatActionTimeline()
	local timeline = self.baseTimeline

	if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
		self:stopTimeline(AbilityConst.ACTION_TIMELINE_LAYER_BASE, timeline.timelineId)
	end

	timeline = self.additiveTimeline

	if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
		self:stopTimeline(AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE, timeline.timelineId)
	end

	for idx, timeline in ipairs(self.parallelTimelines) do
		if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
			self:stopTimeline(AbilityConst.ACTION_TIMELINE_LAYER_PARALLEL, timeline.timelineId)
		end
	end
end

function ActorTimeline:resetCombatActionTimeline()
	local timeline = self.baseTimeline

	if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
		self:resetTimeline(AbilityConst.ACTION_TIMELINE_LAYER_BASE, timeline.timelineId)
	end

	timeline = self.additiveTimeline

	if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
		self:resetTimeline(AbilityConst.ACTION_TIMELINE_LAYER_ADDITIVE, timeline.timelineId)
	end

	for idx, timeline in ipairs(self.parallelTimelines) do
		if timeline.timelineParams.timelineKind == AbilityConst.TIMELINE_COMBAT then
			self:resetTimeline(AbilityConst.ACTION_TIMELINE_LAYER_PARALLEL, timeline.timelineId)
		end
	end
end

function ActorTimeline:stopTimelineByTime(layer, timelineId)
	self:cancelPendingDirectHit(layer, timelineId)
	DirectHitActions.stopLayer(self.owner, layer, timelineId, false)

	local timeline = self.baseTimeline

	if timeline.layer == layer and timeline.timelineId == timelineId then
		timeline:stopTimelineByTime()
	end

	timeline = self.additiveTimeline

	if timeline.layer == layer and timeline.timelineId == timelineId then
		timeline:stopTimelineByTime()
	end

	for idx, timeline in ipairs(self.parallelTimelines) do
		if timeline.layer == layer and timeline.timelineId == timelineId then
			timeline:stopTimelineByTime()
		end
	end
end

function ActorTimeline:stopAll()
	self:cancelPendingDirectHit()
	DirectHitActions.stopLayer(self.owner, nil, nil, true)
	self.baseTimeline:stopTimeline()
	self.additiveTimeline:stopTimeline()

	for _, timeline in ipairs(self.parallelTimelines) do
		timeline:stopTimeline()
	end

	self.parallelTimelines = {}
end

function ActorTimeline:setFrameFreeze(timelineId, playRate, duration)
	DirectHitActions.setFrameFreeze(self.owner, timelineId, playRate, duration)

	if self.baseTimeline.timelineId == timelineId and self.baseTimeline.isPlaying then
		self.baseTimeline:setFrameFreeze(playRate, duration)
	elseif self.additiveTimeline.timelineId == timelineId and self.additiveTimeline.isPlaying then
		self.additiveTimeline:setFrameFreeze(playRate, duration)
	else
		for _, timeline in ipairs(self.parallelTimelines) do
			if timeline.isPlaying and timeline.timelineId == timelineId then
				timeline:setFrameFreeze(playRate, duration)
			end
		end
	end
end

function ActorTimeline:getTimelineInstance(timelineId)
	if self.baseTimeline.isPlaying and self.baseTimeline.timelineId == timelineId then
		return self.baseTimeline
	end

	if self.additiveTimeline.isPlaying and self.additiveTimeline.timelineId == timelineId then
		return self.additiveTimeline
	end

	for _, timeline in ipairs(self.parallelTimelines) do
		if timeline.isPlaying and timeline.timelineId == timelineId then
			return timeline
		end
	end
end

return ActorTimeline
