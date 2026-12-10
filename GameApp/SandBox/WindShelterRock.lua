-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\WindShelterRock.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local WindShelterUtils = require("Common.Utils.WindShelterUtils")
local WindState = require("Common.Const.SandboxStateDef").WindShelterRock
local ColdWindAreaRegistry = require("GameApp.Sandbox.ClientColdWindAreaRegistry")
local WindShelterRock = Class.LightClass("WindShelterRock", LevelItem)

function WindShelterRock:onInit()
	self.majorCompId = self.spawnInfo.majorCompId
	self.state = WindState.Calm

	local config = self:getMajorConfig()

	self.coldWindSandboxId = config.coldWindSandboxId or 0
	self.coldWindItemId = config.coldWindItemId or 0

	if self.coldWindSandboxId == 0 then
		self.coldWindSandboxId = self.sandbox.id
	end

	self._observedWindSpace = nil
	self.localMembers = {}
	self.regionEnabled = false
	self.shellReady = false
	self.destroying = false
	self.sourceId = "wind_shelter:" .. tostring(self.sandbox.id) .. ":" .. tostring(self.id) .. ":" .. tostring(self)
end

function WindShelterRock:onInitShareMem()
	WindShelterRock.super.onInitShareMem(self)
	self.shareMem:set("state", self.state)
end

function WindShelterRock:onValueChange(key, oldValue, value, isInit)
	if key == "state" then
		return
	end

	WindShelterRock.super.onValueChange(self, key, oldValue, value, isInit)
end

function WindShelterRock:_getMajorComp()
	if self.shellReady and NotNil(self.shell) then
		return self.shell:GetComponentById(self.majorCompId)
	end
end

function WindShelterRock:onSandboxReady()
	if self.destroying then
		return
	end

	self.shellReady = true

	self:_applyRegionState()
	self:_bindWindObserver()
end

function WindShelterRock:_bindWindObserver()
	local space = self.sandbox.space

	if self.destroying or not self.shellReady or space == nil or self._observedWindSpace == space then
		return
	end

	if self.coldWindItemId <= 0 then
		return
	end

	self:_unbindWindObserver()

	self._observedWindSpace = space

	ColdWindAreaRegistry.subscribe(space, self.coldWindSandboxId, self.coldWindItemId, self)
end

function WindShelterRock:_unbindWindObserver()
	self._observedWindSpace = nil

	ColdWindAreaRegistry.unsubscribe(self)
	self:_setWindPresentationState(false)
end

function WindShelterRock:onColdWindPhaseChanged(context)
	if self.destroying or self._observedWindSpace ~= self.sandbox.space then
		return
	end

	local active = context ~= nil and context.sandboxId == self.coldWindSandboxId and context.levelItemId == self.coldWindItemId and context.active == true

	self:_setWindPresentationState(active)
end

function WindShelterRock:_setWindPresentationState(active)
	local state = active and WindState.BlockingWind or WindState.Calm

	if self.state == state then
		return
	end

	self.state = state

	self.shareMem:set("state", self.state)
	self.shareMem:flush()
end

function WindShelterRock:onLevelItemValueChange(key, oldValue, value)
	if key == "regionEnabled" then
		self:_applyRegionState()
	end
end

function WindShelterRock:_applyRegionState()
	if self.destroying or not self.shellReady then
		return
	end

	local info = self.syncInfo or {}
	local enabled = info.regionEnabled == true
	local stateChanged = enabled ~= self.regionEnabled

	if not stateChanged then
		return
	end

	local comp = self:_getMajorComp()

	if not enabled then
		if NotNil(comp) then
			comp:SetRegionEnabled(false)
		end

		self:_clearLocalMembers()
	end

	self.regionEnabled = enabled

	if enabled and NotNil(comp) then
		comp:SetRegionEnabled(true)
	end
end

function WindShelterRock:onEntityEnter(actorId)
	if self.destroying or not self.regionEnabled or not self.sourceId then
		return
	end

	local entity = pg.getEntityByActorId(actorId)

	if not entity or entity.destroyed or entity.space ~= self.sandbox.space then
		return
	end

	local old = self.localMembers[actorId]

	if old == entity then
		return
	end

	if old then
		self:onEntityLeave(actorId)
	end

	local sourceId = self.sourceId

	self.localMembers[actorId] = entity

	WindShelterUtils.setShelterSource(entity, sourceId, true)
end

function WindShelterRock:onEntityLeave(actorId)
	local entity = self.localMembers[actorId]

	if not entity then
		return
	end

	self.localMembers[actorId] = nil

	WindShelterUtils.setShelterSource(entity, self.sourceId, false)
end

function WindShelterRock:_clearLocalMembers()
	local members, sourceId = self.localMembers, self.sourceId

	self.localMembers = {}

	for _, entity in pairs(members) do
		WindShelterUtils.setShelterSource(entity, sourceId, false)
	end
end

function WindShelterRock:onRegionDetectionStopped()
	self:_clearLocalMembers()
end

function WindShelterRock:destroy()
	if self.destroying then
		return
	end

	self.destroying = true

	self:_unbindWindObserver()

	local comp = self:_getMajorComp()

	if NotNil(comp) then
		comp:SetRegionEnabled(false)
	end

	self:_clearLocalMembers()

	self.shellReady = false

	WindShelterRock.super.destroy(self)
end

return WindShelterRock
