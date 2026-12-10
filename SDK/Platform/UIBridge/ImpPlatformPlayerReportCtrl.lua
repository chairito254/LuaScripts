-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\UIBridge\\ImpPlatformPlayerReportCtrl.lua

local M = {}
local PlatformNameMaskService = require("SDK.Platform.PlatformNameMaskService")

function M:renderPlayerName(data, rawName)
	local uid = data and data.uid

	if string.isNilOrEmpty(uid) then
		return nil
	end

	return PlatformNameMaskService.getMaskedDisplayName({
		action = PlatformNameMaskService.Action.AccusationName,
		uid = uid,
		playerInfo = data.playerInfo,
		rawText = rawName or ""
	})
end

return M
