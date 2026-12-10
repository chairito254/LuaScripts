-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Chat\\Component\\PrivateChatBarrageComponent.lua

local Class = require("Core.Framework.Class")
local ChatBarrageComponent = require("Guis.Panels.Chat.Component.ChatBarrageComponent")
local PrivateChatBarrageComponent = Class.LightClass("PrivateChatBarrageComponent", ChatBarrageComponent)

function PrivateChatBarrageComponent:onCtor(info)
	info = info or {}

	ChatBarrageComponent.onCtor(self, {
		showTeamInfo = false,
		channelType = pg.game.chat.channelType.Player,
		channelId = info.targetPlayerId or info.channelId
	})
end

function PrivateChatBarrageComponent:isTargetMessage(messageData)
	if self.channelId == nil then
		return false
	end

	return ChatBarrageComponent.isTargetMessage(self, messageData)
end

function PrivateChatBarrageComponent:setTargetPlayerId(playerId)
	self:setTargetChannelId(playerId)
end

return PrivateChatBarrageComponent
