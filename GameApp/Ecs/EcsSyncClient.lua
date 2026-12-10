-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Ecs\\EcsSyncClient.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local StateSchema = require("Common.Ecs.EcsSyncStateSchema")
local EcsSyncClient = Class.LightClass("EcsSyncClient")

function EcsSyncClient:ctor()
	self.enabled = false

	self:_clearState()
end

function EcsSyncClient:_clearState()
	if self.channel then
		self.channel:bindNative()
	end

	self.channel = nil
end

function EcsSyncClient:shutdown()
	self.enabled = false

	if appFacade.ecsMgr then
		appFacade.ecsMgr:ConfigureEcsSync(false, "")
	end

	self:_clearState()
end

function EcsSyncClient:initialize(fullState)
	if type(fullState) ~= "table" or type(fullState.syncSessionId) ~= "string" then
		self:shutdown()

		return false
	end

	local token = fullState.nativeUploadToken

	if type(token) ~= "string" or #token ~= 16 or not appFacade.ecsMgr or not pg.world or type(pg.world.createEcsUploadSession) ~= "function" then
		self:shutdown()

		return false
	end

	if not self.channel or self.channel:roomId() ~= fullState.syncSessionId or self.channel:token() ~= token then
		self:shutdown()

		self.channel = pg.world.createEcsUploadSession(fullState.syncSessionId, token)
	end

	if not self.channel then
		self:shutdown()

		return false
	end

	self.enabled = true

	if not appFacade.ecsMgr:ConfigureEcsSync(true, tostring(self.channel:bridgeId())) then
		self:shutdown()

		return false
	end

	if not self:applyFullState(fullState) then
		self:shutdown()

		return false
	end

	self.channel:bindNative(pg.me.actorId, pg.me.id, Time, self:_isSinglePlayerWorld())

	return true
end

function EcsSyncClient:_isSinglePlayerWorld()
	return pg.space and pg.space.isMultiPlayerEnv and not pg.space:isMultiPlayerEnv()
end

function EcsSyncClient.validObject(object)
	if not StateSchema.validateSyncObject(object) then
		return false
	end

	local seen = {}

	for _, part in ipairs(object.parts or EMPTY_TABLE) do
		if not StateSchema.validateServerState(part) or seen[part.partId] then
			return false
		end

		seen[part.partId] = true
	end

	return true
end

function EcsSyncClient:registerSyncObject(object)
	if not self.enabled then
		return
	end

	if not self.validObject(object) then
		if type(object) == "table" then
			self:requestFullSync(object.syncId)
		end

		return
	end

	return self.channel:upsert(object, pg.me and pg.me.id, Time.realSecondCache)
end

function EcsSyncClient:applyFullState(fullState, resumingUploads)
	if not self.enabled then
		return false
	end

	return self.channel:receiveSnapshot(fullState, pg.me and pg.me.id, Time.realSecondCache, resumingUploads)
end

function EcsSyncClient:queueTemperatureChange(syncId, temperature, adaptabilityId, now)
	if not self.enabled then
		return false
	end

	return self.channel:queueTemperatureChange(syncId, temperature, adaptabilityId, now)
end

function EcsSyncClient:resumeNativeUploads(fullState)
	if not self.channel or not fullState or fullState.nativeUploadToken ~= self.channel:token() or fullState.syncSessionId ~= self.channel:roomId() then
		self:initialize(fullState)

		return
	end

	if not self:applyFullState(fullState, true) then
		self:requestFullSync()

		return
	end

	self.channel:bindNative(pg.me.actorId, pg.me.id, Time, self:_isSinglePlayerWorld())
	self.channel:resend()
end

function EcsSyncClient:requestFullSync(syncIds)
	if self.enabled and pg.me then
		self.channel:queueRepair(syncIds)
	end
end

function EcsSyncClient:tick()
	if not self.enabled or not pg.space or not pg.me then
		return
	end

	self.channel:advanceControls(Time.realSecondCache, self:_isSinglePlayerWorld())
end

return EcsSyncClient
