-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\SyncUtils.lua

local Bitset = require("Common.Bitset")
local PlayableConstSyncMap = require("Common.Data.PlayableConstSyncMap")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("SyncUtils")
local SyncUtils = {}

local function isIntegerInRange(value, minimum, maximum)
	return type(value) == "number" and minimum <= value and value <= maximum and value % 1 == 0
end

function SyncUtils.packAnimationHeader(animationId, characterState)
	if not isIntegerInRange(animationId, 0, 65535) then
		logger:error("Invalid animationId: %s (%s), expected integer in [0, 65535]", tostring(animationId), type(animationId))

		return nil
	end

	if not isIntegerInRange(characterState, 0, 2047) then
		logger:error("Invalid characterState: %s (%s), expected integer in [0, 2047]", tostring(characterState), type(characterState))

		return nil
	end

	return Bitset.bor(Bitset.lshift(animationId, 16), characterState)
end

function SyncUtils.unpackAnimationHeader(mode1)
	if not isIntegerInRange(mode1, -2147483648, 2147483647) then
		logger:error("Invalid mode1: %s (%s), expected signed 32-bit integer", tostring(mode1), type(mode1))

		return nil
	end

	if Bitset.band(mode1, 63488) ~= 0 then
		logger:error("Invalid mode1 reserved bits: %s", tostring(mode1))

		return nil
	end

	return Bitset.band(mode1, 2047), Bitset.band(Bitset.rshift(mode1, 16), 65535)
end

function SyncUtils.packAnimationSync(animationKey, characterState, mode2)
	local animationId = PlayableConstSyncMap[animationKey] or 0
	local mode1 = SyncUtils.packAnimationHeader(animationId, characterState)

	if mode1 == nil then
		return nil, nil
	end

	return mode1, animationId ~= 0 and mode2 or 0
end

return SyncUtils
