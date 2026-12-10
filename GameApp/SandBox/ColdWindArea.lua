-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\ColdWindArea.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local Time = require("Core.Common.Time")
local CallbackHandler = require("Core.Common.CallbackHandler")
local AreaUtils = require("Common.Utils.ColdWindAreaUtils")
local Registry = require("GameApp.Sandbox.ClientColdWindAreaRegistry")
local ColdWindArea = Class.LightClass("ColdWindArea", LevelItem)

function ColdWindArea:onInit()
	ColdWindArea.super.onInit(self)

	self.majorCompId = self.spawnInfo.majorCompId
	self.areaKey = AreaUtils.makeAreaKey(self.sandbox.id, self.id)
	self.config = AreaUtils.readConfig(self:getMajorConfig())
	self.localMembers = {}
	self.memberEntryOrders = {}
	self._shellReady, self._destroying, self._regionEnabled = false, false, false
	self._phaseTimerId, self._context = nil
	self._phaseRevision = 0
	self._detectionAvailable = false

	Registry.registerArea(self)
end

function ColdWindArea:_getMajorComp()
	if self._shellReady and NotNil(self.shell) then
		return self.shell:GetComponentById(self.majorCompId)
	end
end

function ColdWindArea:onSandboxReady()
	if self._destroying then
		return
	end

	ColdWindArea.super.onSandboxReady(self)

	self._shellReady = true

	self:_applyRegionState()
end

function ColdWindArea:onLevelItemValueChange(key, oldValue, value)
	ColdWindArea.super.onLevelItemValueChange(self, key, oldValue, value)

	if key == "regionEnabled" then
		self:_applyRegionState()
	elseif key == "windStarted" or key == "windEpoch" then
		self:_refreshPhase()
	end
end

function ColdWindArea:_applyRegionState()
	if self._destroying or not self._shellReady then
		return
	end

	local enabled = self.config ~= nil and self.syncInfo.regionEnabled == true

	self._regionEnabled = enabled

	local comp = self:_getMajorComp()

	if NotNil(comp) then
		comp:SetRegionEnabled(enabled)
	end

	if not enabled then
		self:_clearMembers()
	end

	self:_refreshPhase()
end

function ColdWindArea:onEntityEnter(actorId)
	if self._destroying or not self._regionEnabled or not self._shellReady then
		return
	end

	local entity = pg.getEntityByActorId(actorId)

	if not entity or entity.destroyed or entity.space ~= self.sandbox.space or type(entity.applyColdWindContext) ~= "function" then
		return
	end

	if self.localMembers[actorId] == entity then
		return
	end

	if self.localMembers[actorId] then
		self:onEntityLeave(actorId)
	end

	self.localMembers[actorId] = entity
	self.memberEntryOrders[actorId] = Registry.allocateEntityEntryOrder()

	entity:applyColdWindContext(self:getColdWindContext())
end

local function isCurrentSource(entity, area)
	local context = entity:getColdWindContext()

	return context and context.areaKey == area.areaKey and context._source == area
end

function ColdWindArea:onEntityLeave(actorId)
	local entity = self.localMembers[actorId]

	if not entity then
		return
	end

	self.localMembers[actorId] = nil
	self.memberEntryOrders[actorId] = nil

	if type(entity.getColdWindContext) == "function" and isCurrentSource(entity, self) then
		self:_applyFallbackContext(actorId, entity)
	end
end

function ColdWindArea:_applyFallbackContext(actorId, entity)
	if not entity or entity.destroyed or type(entity.applyColdWindContext) ~= "function" then
		return
	end

	local area = Registry.pickLatestAreaForEntity(self.sandbox.space, actorId, entity, self)

	if area then
		entity:applyColdWindContext(area:getColdWindContext())
	else
		entity:applyColdWindContext(nil)
	end
end

function ColdWindArea:onRegionDetectionStarted()
	if self._destroying then
		return
	end

	self._detectionAvailable = true

	self:_refreshPhase()
end

function ColdWindArea:onRegionDetectionStopped()
	self._detectionAvailable = false

	self:_clearMembers()
	self:_refreshPhase()
end

function ColdWindArea:getColdWindContext()
	if self._destroying or not self._regionEnabled or not self._shellReady or not self._detectionAvailable then
		return
	end

	return self._context
end

function ColdWindArea:getColdWindCycleState(now)
	local info = self.syncInfo or {}

	return AreaUtils.getCycleState(self.config, self._regionEnabled and self._detectionAvailable and info.windStarted == true, info.windEpoch, now or Time.secondCache)
end

function ColdWindArea:getWindLeadState(now)
	local info = self.syncInfo or {}

	return AreaUtils.getWindLeadState(self.config, self._regionEnabled and self._detectionAvailable and info.windStarted == true, info.windEpoch, now or Time.secondCache)
end

function ColdWindArea:_refreshPhase()
	if self._destroying then
		return
	end

	local now = Time.secondCache
	local active, serial, first, last, nextTransition = self:getColdWindCycleState(now)
	local visualActive, visualNextTransition = self:getWindLeadState(now)
	local context = {
		areaKey = self.areaKey,
		sandboxId = self.sandbox.id,
		levelItemId = self.id,
		config = self.config,
		active = active,
		visualActive = visualActive == true,
		cycleSerial = serial,
		phaseStart = first,
		phaseEnd = last,
		epoch = self.syncInfo.windEpoch,
		_source = self
	}

	self._context = context

	local members = {}

	for actorId, entity in pairs(self.localMembers) do
		members[#members + 1] = {
			actorId,
			entity
		}
	end

	for _, entry in ipairs(members) do
		local actorId, entity = entry[1], entry[2]

		if self._destroying then
			return
		end

		if self.localMembers[actorId] == entity and not entity.destroyed and type(entity.getColdWindContext) == "function" and (isCurrentSource(entity, self) or entity:getColdWindContext() == nil) then
			entity:applyColdWindContext(context)
		end
	end

	Registry.notifyAreaChanged(self)

	if not self._destroying then
		self:_scheduleTransition(visualNextTransition or nextTransition)
	end
end

function ColdWindArea:_scheduleTransition(nextTransition)
	self._phaseRevision = self._phaseRevision + 1

	if self._phaseTimerId ~= nil then
		self:removeTimer(self._phaseTimerId)

		self._phaseTimerId = nil
	end

	if not nextTransition or not self._regionEnabled or not self._shellReady then
		return
	end

	self._phaseTimerId = self:addTimer(math.max(nextTransition - Time.secondCache, 0.001), CallbackHandler(self, "_onTransition", self._phaseRevision))
end

function ColdWindArea:_onTransition(revision)
	if self._destroying or revision ~= self._phaseRevision then
		return
	end

	local timerId = self._phaseTimerId

	self._phaseTimerId = nil

	if timerId ~= nil then
		self:removeTimer(timerId)
	end

	self:_refreshPhase()
end

function ColdWindArea:_clearMembers()
	local members = self.localMembers

	self.localMembers = {}
	self.memberEntryOrders = {}

	for actorId, entity in pairs(members) do
		if type(entity.getColdWindContext) == "function" and isCurrentSource(entity, self) then
			self:_applyFallbackContext(actorId, entity)
		end
	end
end

function ColdWindArea:destroy()
	if self._destroying then
		return
	end

	self._destroying = true

	self:_scheduleTransition(nil)
	Registry.unregisterArea(self)

	local comp = self:_getMajorComp()

	if NotNil(comp) then
		comp:SetRegionEnabled(false)
	end

	self:_clearMembers()

	self._shellReady, self._regionEnabled = false, false
	self._context = nil

	ColdWindArea.super.destroy(self)
end

return ColdWindArea
