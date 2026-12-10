-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\TeamRoom\\Component\\TeamRoomChatBarrageComponent.lua

local Class = require("Core.Framework.Class")
local ChatBarrageComponent = require("Guis.Panels.Chat.Component.ChatBarrageComponent")
local TeamRoomChatBarrageComponent = Class.LightClass("TeamRoomChatBarrageComponent", ChatBarrageComponent)

function TeamRoomChatBarrageComponent:onCtor()
	ChatBarrageComponent.onCtor(self, {
		showTeamInfo = true,
		channelType = pg.game.chat.channelType.Team
	})
end

function TeamRoomChatBarrageComponent:getPlayerInfo(playerId)
	if not playerId then
		return nil
	end

	local teamInfo = pg.me and pg.me:getShowTeamInfo() or nil
	local memberInfo = teamInfo and teamInfo.membersInfo and teamInfo.membersInfo[playerId] or nil

	return memberInfo or pg.game.chat:getPlayerInfo(playerId)
end

return TeamRoomChatBarrageComponent
