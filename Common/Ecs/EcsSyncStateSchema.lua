-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ecs\\EcsSyncStateSchema.lua

local EcsSyncStateSchema = {}

EcsSyncStateSchema.VERSION = 5
EcsSyncStateSchema.ELEMENT_COUNT = 6
EcsSyncStateSchema.MAX_UINT8 = 255
EcsSyncStateSchema.MAX_UINT16 = 65535
EcsSyncStateSchema.MAX_UINT32 = 4294967295
EcsSyncStateSchema.STATE_MASK = 15
EcsSyncStateSchema.ELEMENT_MASK = 63
EcsSyncStateSchema.MAX_EXPLOSION_TYPE = 5
EcsSyncStateSchema.MAX_LEGACY_KEY = 17179869183
EcsSyncStateSchema.MAX_SAFE_INTEGER = 9007199254740991
EcsSyncStateSchema.MAX_BATCH_STATES = 128
EcsSyncStateSchema.MAX_AUTHORITY_READY_PER_BATCH = 128
EcsSyncStateSchema.MAX_TEMPERATURE_CHANGES_PER_BATCH = 128
EcsSyncStateSchema.MAX_FULL_STATE_SYNC_IDS = 128
EcsSyncStateSchema.MAX_REMOVE_INFOS_PER_PUSH = 128
EcsSyncStateSchema.REMOVE_RETENTION_SECONDS = 60

local SCALAR_FIELDS = {
	{
		min = 0,
		name = "state",
		max = EcsSyncStateSchema.MAX_UINT32
	},
	{
		min = 0,
		appendElements = true,
		name = "elementMask",
		max = EcsSyncStateSchema.MAX_UINT8
	},
	{
		boolean = true,
		name = "hasBattery"
	},
	{
		min = 0,
		name = "battery",
		max = EcsSyncStateSchema.MAX_UINT16
	},
	{
		boolean = true,
		name = "hasExplosive"
	},
	{
		min = 0,
		name = "explosionType",
		max = EcsSyncStateSchema.MAX_UINT8
	},
	{
		min = 0,
		unsigned = true,
		name = "explosionSequence",
		max = EcsSyncStateSchema.MAX_UINT32
	},
	{
		min = 0,
		unsigned = true,
		name = "explosionRemainingMs",
		max = EcsSyncStateSchema.MAX_UINT32
	},
	{
		min = 0,
		unsigned = true,
		name = "explosionCooldownRemainingMs",
		max = EcsSyncStateSchema.MAX_UINT32
	}
}

function EcsSyncStateSchema.staticLegacyKey(id)
	return 4294967296 + id % 4294967296
end

local function isIntegerInRange(value, minValue, maxValue)
	return type(value) == "number" and minValue <= value and value <= maxValue and value == math.floor(value)
end

local function getDenseArrayLength(value, maxLength)
	if type(value) ~= "table" then
		return
	end

	local count = 0
	local highestIndex = 0

	for key in pairs(value) do
		if not isIntegerInRange(key, 1, maxLength) then
			return
		end

		count = count + 1
		highestIndex = math.max(highestIndex, key)
	end

	if count ~= highestIndex then
		return
	end

	return count
end

local function validateStateFields(state)
	for _, field in ipairs(SCALAR_FIELDS) do
		local value = state[field.name]

		if field.boolean then
			if type(value) ~= "boolean" then
				return false
			end
		elseif not isIntegerInRange(value, field.min, field.max) then
			return false
		end
	end

	if type(state.elements) ~= "table" then
		return false
	end

	local elementCount = 0

	for key, value in pairs(state.elements) do
		if not isIntegerInRange(key, 1, EcsSyncStateSchema.ELEMENT_COUNT) or type(value) ~= "number" or value ~= value or math.abs(value) > 3.4028234663852886e+38 then
			return false
		end

		elementCount = elementCount + 1
	end

	return elementCount == EcsSyncStateSchema.ELEMENT_COUNT
end

function EcsSyncStateSchema.validateServerState(serverState, requireSyncId)
	if type(serverState) ~= "table" or requireSyncId and not isIntegerInRange(serverState.syncId, 1, EcsSyncStateSchema.MAX_UINT32) or not isIntegerInRange(serverState.partId, 0, EcsSyncStateSchema.MAX_UINT8) or not isIntegerInRange(serverState.serverVersion, 1, EcsSyncStateSchema.MAX_UINT32) then
		return false
	end

	return validateStateFields(serverState)
end

function EcsSyncStateSchema.validateSyncObject(objectData)
	return type(objectData) == "table" and isIntegerInRange(objectData.syncId, 1, EcsSyncStateSchema.MAX_UINT32) and isIntegerInRange(objectData.authorityVersion, 1, EcsSyncStateSchema.MAX_UINT32) and isIntegerInRange(objectData.legacyKey, 0, EcsSyncStateSchema.MAX_LEGACY_KEY) and (objectData.syncVersion == nil or isIntegerInRange(objectData.syncVersion, 0, EcsSyncStateSchema.MAX_SAFE_INTEGER)) and (objectData.parts == nil or getDenseArrayLength(objectData.parts, EcsSyncStateSchema.MAX_UINT8 + 1) ~= nil)
end

EcsSyncStateSchema.isIntegerInRange = isIntegerInRange
EcsSyncStateSchema.getDenseArrayLength = getDenseArrayLength

return EcsSyncStateSchema
