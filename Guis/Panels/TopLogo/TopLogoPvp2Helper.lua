-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\TopLogo\\TopLogoPvp2Helper.lua

local Utils = require("Common.Utils.Utils")
local LuaTopLogoUtils = require("Utils.LuaTopLogoUtils")
local TopLogoPvp2Helper = {}

function TopLogoPvp2Helper.isPvp2EnemyPlayer(entity)
	return Utils.isPlayer(entity) and entity.isPvp2EnemyRevealTarget ~= nil and entity:isPvp2EnemyRevealTarget()
end

function TopLogoPvp2Helper.canShowPvp2EnemyPlayer(entity)
	return Utils.isPlayer(entity) and entity.canShowPvp2RevealTarget ~= nil and entity:canShowPvp2RevealTarget()
end

function TopLogoPvp2Helper.isPvp2FriendlyTarget(entity)
	if not entity or not entity._isPvp2Scene then
		return false
	end

	if entity._isMainPlayer or entity._isMainPlayerMaster then
		return false
	end

	return entity._isPvp2FriendlyOwnedEntity == true
end

return TopLogoPvp2Helper
