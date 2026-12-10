-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\RacingTeleportUtils.lua

local Utils = require("Common.Utils.Utils")
local RacingTeleportUtils = {}

RacingTeleportUtils.SOURCE = {
	RACE_ESCAPE = "RACE_ESCAPE",
	RACE_RETRY = "RACE_RETRY",
	RACE_QUIT = "RACE_QUIT",
	RACE_REVIVE = "RACE_REVIVE",
	RACE_ENTER = "RACE_ENTER",
	LEVEL_ITEM = "LEVEL_ITEM",
	ULTIMATE = "ULTIMATE",
	SKILL = "SKILL",
	ESCAPE = "ESCAPE",
	MAP = "MAP"
}

local allowedSources = {
	RACE_QUIT = true,
	RACE_REVIVE = true,
	RACE_ENTER = true,
	RACE_ESCAPE = true,
	RACE_RETRY = true
}

function RacingTeleportUtils.isAllowed(sceneId, source)
	if not Utils.isWorldRacingDungeonScene(sceneId) then
		return true
	end

	return allowedSources[source] == true
end

return RacingTeleportUtils
