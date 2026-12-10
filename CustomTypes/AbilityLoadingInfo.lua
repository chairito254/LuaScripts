-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\AbilityLoadingInfo.lua

local CustomDict = require("Core.PropertySync.CustomDict")
local class = require("Core.Framework.Class")
local AbilityLoadingInfo = class.LiteClass("AbilityLoadingInfo", CustomDict)

function AbilityLoadingInfo:getRemainingTime(cd, scale, now)
	if scale == 0 then
		return self.pausedTimeLeft
	end

	return math.max(0, cd - (now - self.lastTime) * scale)
end

function AbilityLoadingInfo:setRemainingTime(remaining, cd, scale, now)
	remaining = math.max(0, remaining)

	if scale == 0 then
		self.lastTime = now
		self.pausedTimeLeft = remaining
	else
		self.lastTime = now - (cd - remaining) / scale
		self.pausedTimeLeft = 0
	end
end

return AbilityLoadingInfo
