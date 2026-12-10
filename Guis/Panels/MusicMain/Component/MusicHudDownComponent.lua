-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\Component\\MusicHudDownComponent.lua

local Class = require("Core.Framework.Class")
local CommonSwitch = require("Common.CommonSwitch")
local ConflictTypes = require("Common.ConflictTypes")
local Const = require("Common.Const.Const")
local HotkeyConst = require("Const.HotkeyConst")
local MessageName = require("Const.MessageName")
local RedDotConst = require("Const.RedDotConst")
local UIConst = require("Const.UIConst")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientConst = require("Const.ClientConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Utils = require("Common.Utils.Utils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local HudActionRegistry = require("Guis.Panels.HudV2.HudActionRegistry")
local HudBottomGamepadComponent = require("Guis.Panels.HudV2.BaseComponent.HudBottomGamepadComponent")
local QuickChatUIComponent = require("Guis.Panels.HudV2.BaseComponent.QuickChatUIComponent")
local PHOTO_HOTKEY_BIND_NAME = "MusicHudQuickPhoto"
local MusicHudBottomGamepadComponent = Class.LightClass("MusicHudBottomGamepadComponent", HudBottomGamepadComponent)

function MusicHudBottomGamepadComponent:getMusicButton()
	local layout = self:getLayout()

	return layout and layout.musicButton
end

local MusicHudDownComponent = Class.LightClass("MusicHudDownComponent", UIComponent)

MusicHudDownComponent.messages = {
	[MessageName.CHAT_RED_DOT_UPDATE] = {
		"onChatRedDotMsg",
		true
	},
	[MessageName.ADD_NEW_CHAT_MESSAGE] = {
		"onNewChatMessage",
		true
	},
	[MessageName.MODULE_ENABLE_CHANGED] = {
		"onModuleEnableChanged",
		true
	},
	[MessageName.COMMON_SWITCH_STATE_CHANGED] = {
		"refreshCommonSwitchState",
		true
	},
	[MessageName.ON_SYSTEM_FUNCTION_LOCKED] = {
		"onSystemFunctionLocked",
		true
	},
	[MessageName.ON_SYSTEM_FUNCTION_UNLOCKED] = {
		"onSystemFunctionUnlocked",
		true
	},
	[MessageName.ON_SYSTEM_FUNCTION_SHIELDED] = {
		"onSystemFunctionShielded",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.DUNGEON_TEAMMATEVIEW_CHANGE] = {
		"onTeammateViewChange",
		true
	},
	[MessageName.MUSICIAN_PERFORMANCE_ACTIVITY_CHANGED] = {
		"onMusicianActivityChanged",
		true
	}
}

function MusicHudDownComponent:onCtor()
	self.content = nil
	self.isMobile = false
	self.isGamepadMode = nil
	self.bottomGamepad = nil
	self.voice = nil
	self.btnChat = nil
	self.btnEmoticonUButton = nil
	self.btnEnterPhotoUButton = nil
	self.btnEnterPhotoHotKeyContent = nil
	self.btnChatHotKeyContent = nil
	self.btnVoiceUButton = nil
	self.btnVoiceMusicUButton = nil
	self.tempVoicePlaceRectTransform = nil
	self.btnBoxULayoutBox = nil
	self.keyFunctionHotKeyContent = nil
	self.btnMusicUContainer = nil
	self.musicButton = nil
	self.musicButtonLoadingContainer = nil
	self.quickChat = nil
	self.pendingChatOpen = false
	self.pendingChatFocusInput = nil
end

function MusicHudDownComponent:findObjects()
	if not self.transform then
		return
	end

	self:findContentObjects()
end

function MusicHudDownComponent:initView()
	return
end

function MusicHudDownComponent:attach(content, isMobile)
	if not content then
		return
	end

	local isContentChanged = self.content ~= content

	self:clearContentListeners()

	if isContentChanged then
		self.musicButton = nil
		self.musicButtonLoadingContainer = nil
	end

	self:setTransform(content.transform)

	self.content = content
	self.isMobile = isMobile == true

	self:setPerformanceLocationState()
	self:findContentObjects()
	self:bindVoiceButton()
	self:ensureBottomGamepad()

	self.isGamepadMode = nil

	self:updateDeviceMode()
end

function MusicHudDownComponent:attachChatBubble(content)
	if not content or self.quickChat then
		return
	end

	self.quickChat = QuickChatUIComponent.new(self, content.transform, {
		needLoadRes = false,
		compName = "quickChat"
	})

	if self.pendingChatOpen then
		local shouldFocusInput = self.pendingChatFocusInput

		self.pendingChatOpen = false
		self.pendingChatFocusInput = nil

		self.quickChat:openChat(shouldFocusInput)
	end
end

function MusicHudDownComponent:setChatBubbleVisible(visible)
	if not visible then
		self.pendingChatOpen = false
		self.pendingChatFocusInput = nil

		if self.quickChat then
			self.quickChat:leaveSimpleChatMode()
		end
	end

	local view = self.ctrl and self.ctrl.view
	local container = view and view.hudChatBubbleUContainer

	if container then
		container:SetActive(visible == true)
	end
end

function MusicHudDownComponent:updateDeviceMode()
	local isGamepad = pg.game.input:isUsingGamepad()

	if self.isGamepadMode == isGamepad and self.content then
		self:refreshAllState()

		return
	end

	self.isGamepadMode = isGamepad

	if isGamepad then
		self:setLocalHotKeysEnabled(false)
	else
		self:bindContentListeners()
	end

	self:refreshAllState()
end

function MusicHudDownComponent:ensureBottomGamepad()
	if self.bottomGamepad then
		return
	end

	self.bottomGamepad = MusicHudBottomGamepadComponent.new(self)
end

function MusicHudDownComponent:refreshBottomGamepadState()
	if self.bottomGamepad then
		self.bottomGamepad:refresh()
	end
end

function MusicHudDownComponent:setPerformanceLocationState()
	if self.isMobile then
		return
	end

	if not self.uWidget then
		return
	end

	self.uWidget:TryChangePage("LocState", 1)
end

function MusicHudDownComponent:findContentObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnChat = objectReference:GetRefValue(self.isMobile and "btnChatUButton" or "btnChat")
	self.btnEmoticonUButton = objectReference:GetRefValue("btnEmoticonUButton")
	self.btnEnterPhotoUButton = objectReference:GetRefValue("btnEnterPhotoUButton")
	self.btnVoiceUButton = objectReference:GetRefValue("btnVoiceUButton")

	if not self.isMobile then
		self.btnVoiceMusicUButton = objectReference:GetRefValue("btnVoiceMusicUButton")
		self.tempVoicePlaceRectTransform = objectReference:GetRefValue("tempVoicePlaceRectTransform")
		self.btnBoxULayoutBox = objectReference:GetRefValue("btnBoxULayoutBox")
	else
		self.btnVoiceMusicUButton = nil
		self.tempVoicePlaceRectTransform = nil
		self.btnBoxULayoutBox = nil
	end

	self.keyFunctionHotKeyContent = objectReference:GetRefValue("keyFunctionHotKeyContent")
	self.btnMusicUContainer = objectReference:GetRefValue("btnMusicUContainer")
	self.btnChatHotKeyContent = self:getChildRef(self.btnChat, "keyHotKeyContent")
	self.btnEnterPhotoHotKeyContent = objectReference:GetRefValue("btnEnterPhotoHotKeyContent") or self:getChildRef(self.btnEnterPhotoUButton, "keyHotKeyContent")
end

function MusicHudDownComponent:getChildRef(button, refName)
	if not button then
		return nil
	end

	local objectReference = button:GetComponent("ObjectReference")

	if not objectReference then
		return nil
	end

	return objectReference:GetRefValue(refName)
end

function MusicHudDownComponent:getHotKeyContent(button)
	if not button then
		return nil
	end

	return self:getChildRef(button, "keyHotKeyContent")
end

function MusicHudDownComponent:isInDuel()
	local space = pg.me and pg.me.space or pg.space

	return space and (type(space.isNpcDuel) == "function" and space:isNpcDuel() or type(space.isPlayerDuel) == "function" and space:isPlayerDuel()) or false
end

function MusicHudDownComponent:getHudActionContext()
	local context = self.hudActionContext

	if not context then
		context = {
			owner = self
		}

		function context.canOpenChat()
			return HudActionRegistry.canOpenChat(context)
		end

		function context.canOpenMusic()
			return HudActionRegistry.canOpenMusic(context)
		end

		function context.canOpenEmotion()
			return false
		end

		function context.canOpenVoice()
			return self.voice ~= nil and self.voice:canOpenVoiceTooltip()
		end

		function context.openChat()
			return self:openChat()
		end

		function context.openMusic()
			pg.global.ui:open(UIConst.UI_ID_MUSIC_LISTEN, {})

			return true
		end

		function context.openVoice()
			return self.voice ~= nil and self.voice:openVoiceTooltip()
		end

		self.hudActionContext = context
	end

	context.chatButton = self.btnChat
	context.emotionButton = self.btnEmoticonUButton
	context.musicButton = self.musicButton
	context.musicContainer = self.btnMusicUContainer
	context.voiceButton = self.btnVoiceUButton

	return context
end

function MusicHudDownComponent:getHudActionEntries()
	self.hudActionEntries = self.hudActionEntries or {}

	return HudActionRegistry:getActions(self:getHudActionContext(), self.hudActionEntries)
end

function MusicHudDownComponent:executeHudAction(actionId)
	for _, action in ipairs(self:getHudActionEntries()) do
		if action.id == actionId then
			return action.available == true and action.execute() or false
		end
	end

	return false
end

function MusicHudDownComponent:bindContentListeners()
	self:bindChatButton()
	self:bindPhotoButton()
	self:bindMusicButton()
	self:bindVoiceButton()
	self:disableEmoticonButton()
end

function MusicHudDownComponent:bindChatButton()
	if not self.btnChat then
		return
	end

	local pcChatActionPath = "Raw/KeyBoardEnter"

	function self.btnChat.luaClick()
		self:executeHudAction(HudActionRegistry.ACTION_ID.CHAT)
	end

	self.btnChat:SetPCAction(pcChatActionPath, self.btnChatHotKeyContent and self.btnChatHotKeyContent.gameObject or nil, function()
		self:executeHudAction(HudActionRegistry.ACTION_ID.CHAT)

		return false
	end)

	local function getChatRedDotState()
		return pg.game.chat:redDot_GetHudChatButtonState()
	end

	local function getChatUnreadCount()
		return pg.game.chat:redDot_HudChatGetAllUnreadMessage()
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.HUD_CHAT, self.btnChat, getChatRedDotState, getChatUnreadCount)
end

function MusicHudDownComponent:bindPhotoButton()
	if not self.btnEnterPhotoUButton then
		return
	end

	function self.btnEnterPhotoUButton.luaClick()
		self:onClickPhoto()
	end

	if self.btnEnterPhotoHotKeyContent then
		self.btnEnterPhotoHotKeyContent:SetHotKeyPaths("Hud/QuickPhoto")
	end

	local function openPhotoByHotKey()
		self:onClickPhoto()
	end

	self.ctrl:bindHotKeyPerform("Hud/QuickPhoto", openPhotoByHotKey, self.btnEnterPhotoUButton.gameObject, PHOTO_HOTKEY_BIND_NAME, self.btnEnterPhotoHotKeyContent)
	self:setLocalHotKeyEnabled(self.btnEnterPhotoUButton, PHOTO_HOTKEY_BIND_NAME, true)
end

function MusicHudDownComponent:bindMusicButton()
	self:refreshMusicButtonVisible()

	local container = self.btnMusicUContainer

	if self.musicButton and container and container.gameObject.activeSelf then
		self:bindLoadedMusicButton(self.musicButton)
	end
end

function MusicHudDownComponent:bindVoiceButton()
	if not self.btnVoiceUButton then
		return
	end

	if self.voiceComponent then
		self.voice = self.voiceComponent

		return
	end

	local VoiceUIComponent = require("Guis.Panels.HudV2.BaseComponent.VoiceUIComponent")

	self.voiceComponent = VoiceUIComponent.new(self, self.btnVoiceUButton.transform, {
		needLoadRes = false,
		compName = "voice",
		isTeamRoom = false,
		voiceTooltipButton = self.btnVoiceMusicUButton
	})
	self.voice = self.voiceComponent
end

function MusicHudDownComponent:setLocalHotKeyEnabled(button, bindName, enabled)
	if not button then
		return
	end

	local binding = KeyBindingPro.GetKeyBindingByName(button.gameObject, bindName)

	if not binding then
		return
	end

	binding.enabled = enabled == true

	if not enabled then
		binding.luaTrigger = nil
	end
end

function MusicHudDownComponent:setLocalHotKeysEnabled(enabled)
	self:setLocalHotKeyEnabled(self.btnEnterPhotoUButton, PHOTO_HOTKEY_BIND_NAME, enabled)
	self:setMusicPcActionEnabled(enabled)
end

function MusicHudDownComponent:disableEmoticonButton()
	if not self.btnEmoticonUButton then
		return
	end

	self.btnEmoticonUButton.luaClick = nil
	self.btnEmoticonUButton.enabledTooltip = false

	self.btnEmoticonUButton.gameObject:SetActiveEx(false)
end

function MusicHudDownComponent:openChat(shouldFocusInput)
	if not self:canOpenChat() then
		return false
	end

	if self.quickChat then
		self.quickChat:openChat(shouldFocusInput)

		return true
	end

	self.pendingChatOpen = true
	self.pendingChatFocusInput = shouldFocusInput

	return true
end

function MusicHudDownComponent:canOpenChat()
	return self:getHudActionContext().canOpenChat()
end

function MusicHudDownComponent:refreshChatVisible(skipBottomGamepad)
	if not self.btnChat then
		return
	end

	local visible = self:canOpenChat()

	if self.isMobile then
		self.btnChat.renderOpacity = visible and 1 or 0
	else
		self.btnChat:SetActive(visible)
	end

	if self.quickChat then
		self.quickChat:refreshBtnChatAnim()
	end

	if not skipBottomGamepad then
		self:refreshBottomGamepadState()
	end
end

function MusicHudDownComponent:onClickPhoto()
	if self:isInDuel() then
		return
	end

	if LuaUIUtils.checkFuncForbidden(Const.FUNCTION_IDS.TAKEPHOTO) then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	self:openPhotoPanel()
end

function MusicHudDownComponent:openPhotoPanel()
	local space = pg.space

	if space and Utils.isWorldRacingDungeonSpaceType(space.spaceType) then
		return
	end

	if self:isInDuel() then
		return
	end

	if pg.me and pg.me:PET_SPECIAL_VISION_ST() then
		return
	end

	if pg.me and pg.me.inTeammateView then
		return
	end

	if pg.me and not pg.me:checkStatus(ConflictTypes.CT_PHOTO) then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	local photo = pg.global.ui.photo

	photo:open({
		photoMode = photo.ModeType.NORMAL_MODE
	})
end

function MusicHudDownComponent:refreshPhotoButtonVisible()
	if not self.btnEnterPhotoUButton or not pg.me then
		return
	end

	local canOpen = pg.me:checkFunctionUnlock(Const.FUNCTION_NAME.TAKEPHOTO) and CommonSwitch[Const.FUNCTION_NAME.TAKEPHOTO] ~= false and not self:isInDuel() and not pg.me.inTeammateView

	if not self.isMobile and pg.game.input:isUsingGamepad() then
		canOpen = false
	end

	if pg.space and Utils.isRobEggSceneId(pg.space.sceneId) then
		canOpen = false
	end

	self.btnEnterPhotoUButton:SetActive(canOpen)
end

function MusicHudDownComponent:refreshMusicButtonVisible(skipBottomGamepad)
	local container = self.btnMusicUContainer

	if not container then
		return
	end

	local visible = HudActionRegistry.hasMusicActivity()

	container:SetActive(visible)

	if not visible or self.musicButton then
		if not skipBottomGamepad then
			self:refreshBottomGamepadState()
		end

		return
	end

	self:loadMusicButton(container)
end

function MusicHudDownComponent:loadMusicButton(container)
	if self.musicButtonLoadingContainer == container then
		return
	end

	self.musicButtonLoadingContainer = container

	local function onLoaded(content)
		if self.musicButtonLoadingContainer == container then
			self.musicButtonLoadingContainer = nil
		end

		if self.btnMusicUContainer ~= container or not content then
			return
		end

		local button = content:GetComponent("UButton")

		if not button then
			local objectReference = content:GetComponent("ObjectReference")

			button = objectReference and objectReference:GetRefValue("btnMusicUButton")
		end

		if not button then
			return
		end

		self.musicButton = button

		self:bindLoadedMusicButton(button)
		self:refreshBottomGamepadState()
	end

	if container:CheckURLLoaded() then
		onLoaded(container.content)
	else
		container:LoadDefaultUrlManually(onLoaded)
	end
end

function MusicHudDownComponent:bindLoadedMusicButton(button)
	if not button then
		return
	end

	function button.luaClick()
		self:executeHudAction(HudActionRegistry.ACTION_ID.MUSIC)
	end

	if self.isGamepadMode == true then
		button:SetPCAction("")

		return
	end

	local hotKeyContent = self:getHotKeyContent(button)

	if hotKeyContent then
		hotKeyContent:SetHotKeyPaths(HotkeyConst.INPUT_MAP_ACTION_KEY.OpenMusic)
	end

	local function openMusicListenByHotKey()
		self:executeHudAction(HudActionRegistry.ACTION_ID.MUSIC)
	end

	button:SetPCAction(HotkeyConst.INPUT_MAP_ACTION_KEY.OpenMusic, hotKeyContent and hotKeyContent.gameObject or nil, function()
		openMusicListenByHotKey()

		return false
	end)
end

function MusicHudDownComponent:setMusicPcActionEnabled(enabled)
	if not self.musicButton then
		return
	end

	if enabled == true then
		self:bindLoadedMusicButton(self.musicButton)
	else
		self.musicButton:SetPCAction("")
	end
end

function MusicHudDownComponent:refreshAllState()
	self:disableEmoticonButton()
	self:refreshChatVisible(true)
	self:refreshPhotoButtonVisible()
	self:refreshMusicButtonVisible(true)
	self:refreshBottomGamepadState()
end

function MusicHudDownComponent:onInputDeviceChanged()
	self:updateDeviceMode()
end

function MusicHudDownComponent:onModuleEnableChanged(changeInfo)
	if changeInfo and changeInfo.moduleKey == ClientConst.ModuleKey.Chat then
		self:refreshChatVisible()
	end
end

function MusicHudDownComponent:onNewChatMessage(info)
	if pg.me == nil then
		return
	end

	local messageData = info and info.messageData
	local isNewOtherPlayerMessage = info ~= nil and info.isHistory ~= true and messageData ~= nil and messageData.playerId ~= pg.me.uid

	if not isNewOtherPlayerMessage then
		return
	end

	if not pg.game.chat:shouldShowChatMessagePresentation(messageData) then
		return
	end

	local showBubble = pg.game.chat:checkChatSettingState(messageData.channelType, pg.game.chat.settingType.MessageInform, messageData.channelId)

	if showBubble ~= true then
		return
	end

	local channelType = messageData.channelType
	local shouldRefreshChatButton = channelType == pg.game.chat.channelType.World or channelType == pg.game.chat.channelType.Near or channelType == pg.game.chat.channelType.Vehicle

	if shouldRefreshChatButton and self.quickChat then
		self.quickChat:refreshBtnChatAnim(true)
	end
end

function MusicHudDownComponent:onChatRedDotMsg()
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_CHAT)
end

function MusicHudDownComponent:refreshCommonSwitchState()
	self:refreshChatVisible()
end

function MusicHudDownComponent:onSystemFunctionUnlocked()
	self:refreshPhotoButtonVisible()
end

function MusicHudDownComponent:onSystemFunctionShielded()
	self:refreshPhotoButtonVisible()
end

function MusicHudDownComponent:onSystemFunctionLocked()
	self:refreshPhotoButtonVisible()
end

function MusicHudDownComponent:onTeammateViewChange()
	self:refreshPhotoButtonVisible()
end

function MusicHudDownComponent:onMusicianActivityChanged()
	self:refreshMusicButtonVisible()
end

function MusicHudDownComponent:onDestroy()
	self:clearContentListeners()

	self.content = nil
	self.btnChat = nil
	self.btnEmoticonUButton = nil
	self.btnEnterPhotoUButton = nil
	self.btnVoiceUButton = nil
	self.btnVoiceMusicUButton = nil
	self.tempVoicePlaceRectTransform = nil
	self.btnBoxULayoutBox = nil
	self.keyFunctionHotKeyContent = nil
	self.btnMusicUContainer = nil
	self.musicButton = nil
	self.musicButtonLoadingContainer = nil
	self.quickChat = nil
	self.pendingChatOpen = false
	self.pendingChatFocusInput = nil
	self.bottomGamepad = nil
	self.voice = nil
	self.isGamepadMode = nil

	UIComponent.onDestroy(self)
end

function MusicHudDownComponent:clearContentListeners()
	if self.btnChat then
		self.btnChat.luaClick = nil

		self.btnChat:SetPCAction("", nil, nil)
	end

	if self.btnEmoticonUButton then
		self.btnEmoticonUButton.luaClick = nil
	end

	if self.btnEnterPhotoUButton then
		self.btnEnterPhotoUButton.luaClick = nil

		self:setLocalHotKeyEnabled(self.btnEnterPhotoUButton, PHOTO_HOTKEY_BIND_NAME, false)
	end

	if self.musicButton then
		self.musicButton.luaClick = nil

		self.musicButton:SetPCAction("")
	end
end

return MusicHudDownComponent
