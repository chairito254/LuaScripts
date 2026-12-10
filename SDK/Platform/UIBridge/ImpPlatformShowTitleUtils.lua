-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\UIBridge\\ImpPlatformShowTitleUtils.lua

local M = {}
local PlatformNameMaskService = require("SDK.Platform.PlatformNameMaskService")

function M.getFriendTitlePlayerInfo(friendUid)
	return pg.game.chat:getPlayerInfo(friendUid)
end

function M.resolveFriendPrefixName(friendUid, rawName)
	if not PlatformNameMaskService.isCurrentXboxFamily() and not PlatformNameMaskService.isCurrentPSNFamily() then
		return rawName
	end

	local playerInfo = M.getFriendTitlePlayerInfo(friendUid)

	return PlatformNameMaskService.getMaskedDisplayName({
		action = PlatformNameMaskService.Action.FriendTitlePrefixName,
		uid = tostring(friendUid or ""),
		playerInfo = playerInfo,
		rawText = rawName or ""
	})
end

return M
