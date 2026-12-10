-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientEntityCacheValComponent.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Class = require("Core.Framework.Class")
local EntityCacheValueUtils = require("Common.Utils.EntityCacheValueUtils")
local AbilityConst = require("Common.Const.AbilityConst")
local ClientEntityCacheValComponent = Class.Component("ClientEntityCacheValComponent")

function ClientEntityCacheValComponent:init(dict)
	self.serverEntityCacheVal = dict.serverEntityCacheVal or {}
end

function ClientEntityCacheValComponent:EVENT_EnterScene()
	if self.subject then
		for k, v in pairs(self.serverEntityCacheVal) do
			self.subject:notify(AbilityConst.COMBAT_EVENT_ON_SERVER_CACHE_VAL_CHANGE, k)
		end
	end
end

function ClientEntityCacheValComponent:RPC_SC_SyncEntityCacheValNumber(key, val)
	self:setServerEntityCacheVal(key, val)
end

function ClientEntityCacheValComponent:setServerEntityCacheVal(key, val)
	local oldVal = EntityCacheValueUtils.getCacheValue(self, key)

	if EntityCacheValueUtils.innerSetCacheValue(self, key, val) then
		self:postComponentMethod("EVENT_OnEntityCacheValChanged", key, val, oldVal)
	end
end

function ClientEntityCacheValComponent:RPC_SC_SyncEntityCacheVal(key, payload)
	self:setServerEntityCacheVal(key, payload[1])
end

function ClientEntityCacheValComponent:syncAllServerEntityCacheVal(cacheVals)
	local oldCacheVals = self.serverEntityCacheVal

	self.serverEntityCacheVal = cacheVals

	for key, oldVal in pairs(oldCacheVals) do
		if self.serverEntityCacheVal[key] == nil then
			self:postComponentMethod("EVENT_OnEntityCacheValChanged", key, nil, oldVal)
		end
	end

	for key, val in pairs(self.serverEntityCacheVal) do
		self:postComponentMethod("EVENT_OnEntityCacheValChanged", key, val, oldCacheVals[key])
	end
end

function ClientEntityCacheValComponent:RPC_SC_SyncAllEntityCacheVal(cacheVals)
	self:syncAllServerEntityCacheVal(cacheVals)
end

function ClientEntityCacheValComponent:RPC_SC_SyncRemoveEntityCacheVal(key)
	local oldVal = EntityCacheValueUtils.getCacheValue(self, key)

	if EntityCacheValueUtils.innerRemoveCacheValue(self, key) then
		self:postComponentMethod("EVENT_OnEntityCacheValChanged", key, nil, oldVal)
	end
end

return ClientEntityCacheValComponent
