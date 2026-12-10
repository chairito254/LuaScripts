-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientDynamicVoxelComponent.lua

local Class = require("Core.Framework.Class")
local VoxelUtils = require("Common.Utils.VoxelUtils")
local VoxelConst = require("Common.Const.VoxelConst")
local logger = require("Core.Log.LoggerManager").getLogger("ClientDynamicVoxel")
local ClientDynamicVoxelComponent = Class.Component("ClientDynamicVoxelComponent")
local DESTROY_RETRY_INTERVAL = 1
local DESTROY_RETRY_MAX = 5
local FOOTPRINT_EPSILON = 0.001

local function nowSeconds()
	return CS.UnityEngine.Time.realtimeSinceStartup
end

function ClientDynamicVoxelComponent:ctor()
	self.dynamicVoxelObjects = {}
	self._destroyRetryQueue = {}
	self._retryTickerId = nil
end

function ClientDynamicVoxelComponent:_destroyNativeVoxelBox(obj)
	local objectId = obj.objectId

	if objectId > 2147483647 and type(obj.shareKey) == "string" and obj.shareKey:sub(1, 9) == "DynVoxSB_" and self:_isWaterBox(obj) then
		objectId = objectId - 4294967296
	end

	return VoxelUtils.destroyDynamicVoxelObject(self.id, objectId)
end

function ClientDynamicVoxelComponent:destroy()
	if self._retryTickerId then
		require("Core.Timer.TimerManager").removeTimer(self._retryTickerId)

		self._retryTickerId = nil
	end

	self._destroyRetryQueue = {}

	for handleId, obj in pairs(self.dynamicVoxelObjects) do
		if obj.objectId ~= 0 then
			self:_destroyNativeVoxelBox(obj)
		end
	end

	self.dynamicVoxelObjects = {}
end

function ClientDynamicVoxelComponent:init(initDict)
	if not initDict then
		return
	end

	local list = initDict.dynamicVoxelObjects

	if not list then
		return
	end

	local remote = {}

	for i = 1, #list do
		local entry = list[i]

		if entry and entry.handleId ~= nil then
			remote[entry.handleId] = entry
		end
	end

	local toRemove = {}

	for handleId in pairs(self.dynamicVoxelObjects) do
		if not remote[handleId] then
			toRemove[#toRemove + 1] = handleId
		end
	end

	for i = 1, #toRemove do
		local handleId = toRemove[i]

		if not self:_destroyLocal(handleId) then
			self:_enqueueDestroyRetry(handleId)
		end
	end

	for handleId, entry in pairs(remote) do
		local localBox = self.dynamicVoxelObjects[handleId]

		if not localBox then
			self:_createBox(handleId, entry)
		else
			localBox.boundMin = entry.boundMin
			localBox.boundMax = entry.boundMax

			if localBox.enable ~= entry.enable then
				localBox.enable = entry.enable

				VoxelUtils.setDynamicVoxelObjectEnable(self.id, localBox.objectId, entry.enable)
			end
		end
	end
end

function ClientDynamicVoxelComponent:_createBox(handleId, entry)
	if not entry then
		return
	end

	if self.dynamicVoxelObjects[handleId] and not self:_destroyLocal(handleId) then
		self:_enqueueDestroyRetry(handleId)

		return
	end

	local objectId = VoxelUtils.createDynamicBoxVoxelObject(self.id, entry.shareKey, entry.boundMin, entry.boundMax, entry.customData, entry.position, entry.yaw, entry.size)

	if objectId == 0 then
		self.dynamicVoxelObjects[handleId] = nil

		logger:warn("[DynVox] create box failed handle=%s space=%s", tostring(handleId), tostring(self.id))

		return
	end

	if not entry.enable then
		VoxelUtils.setDynamicVoxelObjectEnable(self.id, objectId, false)
	end

	self.dynamicVoxelObjects[handleId] = {
		objectId = objectId,
		shareKey = entry.shareKey,
		boundMin = entry.boundMin,
		boundMax = entry.boundMax,
		customData = entry.customData,
		position = entry.position,
		yaw = entry.yaw,
		size = entry.size,
		enable = entry.enable
	}

	self:_replaceStaleBoxes(entry)
end

function ClientDynamicVoxelComponent:_sameFootprint(a, b)
	if not a or not b then
		return false
	end

	if not a.position or not b.position or not a.boundMin or not b.boundMin or not a.boundMax or not b.boundMax then
		return false
	end

	local pa, pb = a.position, b.position

	if math.abs((pa[1] or 0) - (pb[1] or 0)) > FOOTPRINT_EPSILON or math.abs((pa[2] or 0) - (pb[2] or 0)) > FOOTPRINT_EPSILON or math.abs((pa[3] or 0) - (pb[3] or 0)) > FOOTPRINT_EPSILON then
		return false
	end

	local ba, bb = a.boundMin, b.boundMin
	local ma, mb = a.boundMax, b.boundMax

	if math.abs((ba[1] or 0) - (bb[1] or 0)) > FOOTPRINT_EPSILON or math.abs((ba[3] or 0) - (bb[3] or 0)) > FOOTPRINT_EPSILON or math.abs((ma[1] or 0) - (mb[1] or 0)) > FOOTPRINT_EPSILON or math.abs((ma[3] or 0) - (mb[3] or 0)) > FOOTPRINT_EPSILON then
		return false
	end

	return math.abs((a.yaw or 0) - (b.yaw or 0)) <= FOOTPRINT_EPSILON
end

function ClientDynamicVoxelComponent:_isWaterBox(obj)
	if not obj or not obj.customData then
		return false
	end

	return bit.band(obj.customData, VoxelConst.VoxelMaterialDef.Water) ~= 0
end

function ClientDynamicVoxelComponent:_replaceStaleBoxes(entry)
	if not self:_isWaterBox(entry) then
		return
	end

	local newTop = entry.boundMax and entry.boundMax[2] or 0
	local stale = {}

	for handleId, obj in pairs(self.dynamicVoxelObjects) do
		if self:_isWaterBox(obj) and self:_sameFootprint(obj, entry) then
			local oldTop = obj.boundMax and obj.boundMax[2] or 0

			if oldTop > newTop + FOOTPRINT_EPSILON then
				stale[#stale + 1] = handleId
			end
		end
	end

	for i = 1, #stale do
		local handleId = stale[i]

		if not self:_destroyLocal(handleId) then
			self:_enqueueDestroyRetry(handleId)
		end
	end
end

function ClientDynamicVoxelComponent:_destroyLocal(handleId)
	local obj = self.dynamicVoxelObjects[handleId]

	if not obj then
		return true
	end

	local ok = true

	if obj.objectId ~= 0 then
		ok = self:_destroyNativeVoxelBox(obj)
		ok = ok ~= false
	end

	if ok then
		self.dynamicVoxelObjects[handleId] = nil
		self._destroyRetryQueue[handleId] = nil
	end

	return ok
end

function ClientDynamicVoxelComponent:_enqueueDestroyRetry(handleId)
	if not self.dynamicVoxelObjects[handleId] then
		return
	end

	local item = self._destroyRetryQueue[handleId]

	if not item then
		item = {
			attempts = 0,
			nextTime = nowSeconds() + DESTROY_RETRY_INTERVAL
		}
		self._destroyRetryQueue[handleId] = item
	end

	self:_ensureRetryTicker()
end

function ClientDynamicVoxelComponent:_ensureRetryTicker()
	if self._retryTickerId then
		return
	end

	local TimerManager = require("Core.Timer.TimerManager")

	self._retryTickerId = TimerManager.addRepeatTimer(DESTROY_RETRY_INTERVAL, function()
		if not self._retryTickerId then
			return
		end

		self:_flushDestroyRetry()
	end)
end

function ClientDynamicVoxelComponent:_flushDestroyRetry()
	local now = nowSeconds()
	local pending = {}

	for handleId in pairs(self._destroyRetryQueue) do
		pending[#pending + 1] = handleId
	end

	for i = 1, #pending do
		local handleId = pending[i]
		local item = self._destroyRetryQueue[handleId]

		if item and now >= item.nextTime then
			if self:_destroyLocal(handleId) then
				self._destroyRetryQueue[handleId] = nil
			else
				item.attempts = item.attempts + 1
				item.nextTime = now + DESTROY_RETRY_INTERVAL

				if item.attempts >= DESTROY_RETRY_MAX then
					self._destroyRetryQueue[handleId] = nil

					logger:error("[DynVox] destroy box failed after %s retries, handle=%s space=%s", tostring(item.attempts), tostring(handleId), tostring(self.id))
				end
			end
		end
	end

	local empty = true

	for _ in pairs(self._destroyRetryQueue) do
		empty = false

		break
	end

	if empty and self._retryTickerId then
		require("Core.Timer.TimerManager").removeTimer(self._retryTickerId)

		self._retryTickerId = nil
	end
end

function ClientDynamicVoxelComponent:RPC_SC_CreateDynamicVoxelObject(handleId, shareKey, boundMin, boundMax, customData, position, yaw, size, enable)
	self:_createBox(handleId, {
		shareKey = shareKey,
		boundMin = boundMin,
		boundMax = boundMax,
		customData = customData,
		position = position,
		yaw = yaw,
		size = size,
		enable = enable
	})
end

function ClientDynamicVoxelComponent:RPC_SC_DestroyDynamicVoxelObject(handleId)
	if not self:_destroyLocal(handleId) then
		self:_enqueueDestroyRetry(handleId)
	end
end

function ClientDynamicVoxelComponent:RPC_SC_UpdateDynamicVoxelObject(handleId, position, yaw, size)
	local obj = self.dynamicVoxelObjects[handleId]

	if not obj or obj.objectId == 0 then
		return
	end

	obj.position = position
	obj.yaw = yaw
	obj.size = size

	VoxelUtils.updateDynamicVoxelObject(self.id, obj.objectId, position, yaw, size)
end

function ClientDynamicVoxelComponent:RPC_SC_SetDynamicVoxelObjectEnable(handleId, enable)
	local obj = self.dynamicVoxelObjects[handleId]

	if not obj or obj.objectId == 0 then
		return
	end

	if obj.enable == enable then
		return
	end

	obj.enable = enable

	VoxelUtils.setDynamicVoxelObjectEnable(self.id, obj.objectId, enable)
end

return ClientDynamicVoxelComponent
