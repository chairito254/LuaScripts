-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\HudActionRegistry.lua

local HotkeyConst = require("Const.HotkeyConst")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local LuaUIUtils = require("Utils.LuaUIUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local HudActionRegistry = {
	ACTION_ID = {
		MUSIC = "music",
		EMOTION = "emotion",
		VOICE = "voice",
		CHAT = "chat"
	}
}
local ACTION_CONFIGS = {
	[HudActionRegistry.ACTION_ID.CHAT] = {
		actionPath = "Hud/OpenChat",
		iconUrl = "$UI_HUD_Chat_IconMobile.png"
	},
	[HudActionRegistry.ACTION_ID.EMOTION] = {
		actionPath = "Hud/OpenEmotion",
		iconUrl = "$UI_Img_Hud_RunAcross_Pose.png"
	},
	[HudActionRegistry.ACTION_ID.MUSIC] = {
		iconUrl = "$UI_HUD_BtnMusic.png",
		actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth
	},
	[HudActionRegistry.ACTION_ID.VOICE] = {
		iconUrl = "$UI_Img_Hud_Team_Voice_Setting.png",
		actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest
	}
}
local ACTION_ORDER = {
	HudActionRegistry.ACTION_ID.CHAT,
	HudActionRegistry.ACTION_ID.EMOTION,
	HudActionRegistry.ACTION_ID.MUSIC,
	HudActionRegistry.ACTION_ID.VOICE
}

function HudActionRegistry.hasMusicActivity()
	if not pg.me or not pg.me.getMusicianActivityUidList then
		return false
	end

	for _ in ipairs(pg.me:getMusicianActivityUidList()) do
		return true
	end

	return false
end

function HudActionRegistry.isInDuel(context)
	local owner = context and context.owner

	if owner and owner.isInDuel then
		return owner:isInDuel()
	end

	local space = pg.me and pg.me.space or pg.space

	if not space then
		return false
	end

	return space.isNpcDuel and space:isNpcDuel() or space.isPlayerDuel and space:isPlayerDuel() or false
end

function HudActionRegistry.canOpenChat(context)
	return pg.me ~= nil and not HudActionRegistry.isInDuel(context) and pg.game:checkModuleEnable(ClientConst.ModuleKey.Chat) and LuaUIUtils.checkFuncCanOpen(Const.FUNCTION_IDS.CHAT)
end

function HudActionRegistry.canOpenMusic(context)
	local musicButton = context and context.musicButton
	local musicContainer = context and context.musicContainer

	return HudActionRegistry.hasMusicActivity() and musicButton ~= nil and musicButton.gameObject ~= nil and musicButton.gameObject.activeInHierarchy and musicContainer ~= nil and musicContainer.gameObject ~= nil and musicContainer.gameObject.activeInHierarchy
end

local function createExecutor(action)
	return function()
		if not action._canOpen() or not action._execute then
			return false
		end

		return action._execute() ~= false
	end
end

function HudActionRegistry:getAction(context, actionId, action)
	local config = ACTION_CONFIGS[actionId]

	if not config then
		return nil
	end

	context = context or EMPTY_TABLE

	local canOpen, execute, button

	if actionId == self.ACTION_ID.CHAT then
		canOpen = context.canOpenChat or function()
			return self.canOpenChat(context)
		end
		execute = context.openChat
		button = context.chatButton
	elseif actionId == self.ACTION_ID.EMOTION then
		canOpen = context.canOpenEmotion or function()
			return context.emotionButton ~= nil
		end
		execute = context.openEmotion
		button = context.emotionButton
	elseif actionId == self.ACTION_ID.MUSIC then
		canOpen = context.canOpenMusic or function()
			return self.canOpenMusic(context)
		end
		execute = context.openMusic or function()
			pg.global.ui:open(UIConst.UI_ID_MUSIC_LISTEN, {})
		end
		button = context.musicButton
	elseif actionId == self.ACTION_ID.VOICE then
		canOpen = context.canOpenVoice or function()
			return context.voiceButton ~= nil
		end
		execute = context.openVoice
		button = context.voiceButton
	end

	action = action or {}
	action.id = actionId
	action.actionPath = config.actionPath
	action.iconUrl = config.iconUrl
	action.button = button
	action._canOpen = canOpen
	action._execute = execute
	action.available = canOpen()
	action.execute = action.execute or createExecutor(action)

	return action
end

function HudActionRegistry:getActions(context, actions)
	actions = actions or {}

	for index, actionId in ipairs(ACTION_ORDER) do
		actions[index] = self:getAction(context, actionId, actions[index])
	end

	return actions
end

return HudActionRegistry
