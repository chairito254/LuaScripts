-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\SnowSledPoseCodec.lua

local Bit = require("Common.Bitset")
local ComponentLimit = 0.7071067811865475
local ComponentScale = 2 * ComponentLimit / 32767
local SnowSledPoseCodec = {}

function SnowSledPoseCodec.isValid(low, high)
	if Bit.band(high, 3221225472) ~= 0 or Bit.band(Bit.rshift(high, 27), 7) ~= 1 then
		return false
	end

	local first = Bit.band(Bit.rshift(low, 12), 32767)
	local second = Bit.rshift(low, 27) + Bit.band(high, 1023) * 32
	local third = Bit.band(Bit.rshift(high, 10), 32767)
	local x = first * ComponentScale - ComponentLimit
	local y = second * ComponentScale - ComponentLimit
	local z = third * ComponentScale - ComponentLimit
	local x2, y2, z2 = x * x, y * y, z * z
	local remainder = 1 - x2 - y2 - z2

	return remainder >= 0 and remainder + 0.0001 >= math.max(x2, y2, z2)
end

return SnowSledPoseCodec
