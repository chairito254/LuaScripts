-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseLayoutComponent\\BaseLDComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("BaseLDComponent")
local Class = require("Core.Framework.Class")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local HudRecommendGesture = require("Guis.Panels.HudV2.HudRecommendGesture")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local ConflictTypes = require("Common.ConflictTypes")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local UIConst = require("Const.UIConst")
local RedDotConst = require("Const.RedDotConst")
local ClientConst = require("Const.ClientConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Const = require("Common.Const.Const")
local CommonSwitch = require("Common.CommonSwitch")
local MessageName = require("Const.MessageName")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local Utils = require("Common.Utils.Utils")
local MusicianUtils = require("Common.Utils.MusicianUtils")
local HudBottomGamepadComponent = require("Guis.Panels.HudV2.BaseComponent.HudBottomGamepadComponent")
local HudActionRegistry = require("Guis.Panels.HudV2.HudActionRegistry")
local BaseLDComponent = Class.LightClass("BaseLDComponent", HudBaseComponent)

BaseLDComponent.messages = {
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
	[MessageName.CHAT_RED_DOT_UPDATE] = {
		"onChatRedDotMsg",
		true
	},
	[MessageName.ADD_NEW_CHAT_MESSAGE] = {
		"onNewChatMessage",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.INTERACT_GESTURE_UNLOCK_CHANGED] = {
		"onInteractGestureUnlockChanged",
		true
	},
	[MessageName.APPEARANCE_CUR_SUIT_ID_CHANGED] = {
		"refreshInteractGestureBtnState",
		true
	},
	[MessageName.DUNGEON_TEAMMATEVIEW_CHANGE] = {
		"onTeammateViewChange",
		true
	}
}

function BaseLDComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.propBallContainer = objectReference:GetRefValue("propBallContainer")
	self.propUWidget = objectReference:GetRefValue("propUWidget")
	self.ballBarUWidget = objectReference:GetRefValue("ballBarUWidget")
	self.btnChat = objectReference:GetRefValue("btnChat")
	self.btnEmoticonUButton = objectReference:GetRefValue("btnEmoticonUButton")
	self.btnEnterPhotoUButton = objectReference:GetRefValue("btnEnterPhotoUButton")
	self.btnEmoticonObjectReference = objectReference:GetRefValue("btnEmoticonObjectReference")
	self.recommendGesture = HudRecommendGesture.new(self.btnEmoticonObjectReference:GetRefValue("emoRecommendUContainer"))
	self.btnEnterPhotoHotKeyContent = objectReference:GetRefValue("btnEnterPhotoHotKeyContent")
	self.btnVoiceUButton = objectReference:GetRefValue("btnVoiceUButton")
	self.btnMusicUContainer = objectReference:GetRefValue("btnMusicUContainer")
	self.keyFunctionHotKeyContent = objectReference:GetRefValue("keyFunctionHotKeyContent")
	self.btnVoiceMusicUButton = objectReference:GetRefValue("btnVoiceMusicUButton")
	self.tempVoicePlaceRectTransform = objectReference:GetRefValue("tempVoicePlaceRectTransform")
	self.btnBoxULayoutBox = objectReference:GetRefValue("btnBoxULayoutBox")
	self.btnSingleUButton = objectReference:GetRefValue("btnSingleUButton")
end

function BaseLDComponent:initView()
	self:bindBtnPhotoEvents()
	self:bindBtnChatEvents()
	self:bindBtnEmoticonEvents()
	self:refreshInteractGestureBtnState()
	self:refreshBtnChatVisible()
	self:onInputDeviceChanged()
	self:refreshPhotoBtnState()
	self.focus:onLockedTargetChange()
	self.ctrl:refreshMusicButtonVisible()
end

function BaseLDComponent:refreshBottomGamepadState()
	if self.bottomGamepad then
		self.bottomGamepad:refresh()
	end
end

function BaseLDComponent:onTeammateViewChange()
	self:refreshInteractGestureBtnState()
	self:refreshPhotoBtnState()
end

function BaseLDComponent:bindBtnPhotoEvents()
	self:bindHotKeyPerform("Hud/QuickPhoto", function()
		self:onClickPhotoBtn()
	end, self.btnEnterPhotoUButton.gameObject, "Hud/QuickPhoto")

	function self.btnEnterPhotoUButton.luaClick()
		self:onClickPhotoBtn()
	end

	self.btnEnterPhotoHotKeyContent:SetHotKeyPaths("Hud/QuickPhoto")
	self:bindHotKeyPerform("Hud/Snapshot", function()
		self:onClickPhotoBtn(nil, true)
	end)
end

function BaseLDComponent:onClickPhotoBtn(preset, snapshot)
	if self:isInDuel() then
		return
	end

	if LuaUIUtils.checkFuncForbidden(Const.FUNCTION_IDS.TAKEPHOTO) then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	self:openPhotoPanel(preset, snapshot)
end

function BaseLDComponent:openPhotoPanel(preset, snapshot, photoType)
	if pg.space and Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType) then
		return
	end

	if self:isInDuel() then
		return
	end

	if pg.me:PET_SPECIAL_VISION_ST() then
		return
	end

	if self.ctrl.mutePhoto == true then
		return
	end

	if pg.me.inTeammateView then
		return
	end

	if not pg.me:checkStatus(ConflictTypes.CT_PHOTO) then
		pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	local photo = pg.global.ui.photo

	photo:open({
		photoMode = photo.ModeType.NORMAL_MODE,
		preset = preset,
		snapshot = snapshot,
		photoType = photoType
	})
end

function BaseLDComponent:bindComponent()
	local ballComponentName = HudSplicingCfg.componentName.ball

	self.ball = self:getBaseComponentCls(ballComponentName).new(self, self.ballBarUWidget.transform, {
		needLoadRes = false,
		compName = ballComponentName
	})
	self.voice = self:getBaseComponentCls("voice").new(self, self.btnVoiceUButton.transform, {
		needLoadRes = false,
		compName = "voice",
		voiceTooltipButton = self.btnVoiceMusicUButton
	})
	self.bottomGamepad = HudBottomGamepadComponent.new(self)
	self.quickChat = self:getBaseComponentCls(HudSplicingCfg.componentName.quickChat).new(self, nil, {
		isAutoLoad = false,
		parentTrans = self.view.uiNode.transform,
		compName = HudSplicingCfg.componentName.quickChat
	})
	self.focus = self:getBaseComponentCls(HudSplicingCfg.componentName.focus).new(self, nil, {
		isAutoLoad = false,
		compName = HudSplicingCfg.componentName.focus
	})
end

function BaseLDComponent:getHudActionContext()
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
			return self:canOpenEmotion()
		end

		function context.canOpenVoice()
			return self.voice ~= nil and self.voice:canOpenVoiceTooltip()
		end

		function context.openChat()
			return self:openChat()
		end

		function context.openEmotion()
			return self:openEmoticonPanel()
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

	local musicianComponent = self.ctrl and self.ctrl.musicianComponent
	local musicButton = musicianComponent and musicianComponent.getMusicButton and musicianComponent:getMusicButton()

	context.chatButton = self.btnChat
	context.emotionButton = self.btnEmoticonUButton
	context.musicButton = musicButton
	context.musicContainer = self.btnMusicUContainer
	context.voiceButton = self.btnVoiceUButton
	context.quickMarkButton = self.btnSingleUButton

	return context
end

function BaseLDComponent:getHudActionEntries()
	self.hudActionEntries = self.hudActionEntries or {}

	return HudActionRegistry:getActions(self:getHudActionContext(), self.hudActionEntries)
end

function BaseLDComponent:executeHudAction(actionId)
	for _, action in ipairs(self:getHudActionEntries()) do
		if action.id == actionId then
			return action.available == true and action.execute() or false
		end
	end

	return false
end

function BaseLDComponent:canOpenChat()
	return self:getHudActionContext().canOpenChat()
end

function BaseLDComponent:canOpenEmotion()
	if not self.btnEmoticonUButton or not pg.me then
		return false
	end

	if not QuestUtils.isQuestFinished(Const.INTERACT_GESTURE_QUEST_ID) then
		return false
	end

	if self:isInDuel() then
		return false
	end

	if pg.space and pg.space:isRogueEnv() then
		return false
	end

	if pg.me.inTeammateView then
		return false
	end

	if pg.space and pg.space.isRacingDungeon and pg.space:isRacingDungeon() then
		return false
	end

	return true
end

function BaseLDComponent:isInDuel()
	local space = pg.me and pg.me.space or pg.space

	return space and (type(space.isNpcDuel) == "function" and space:isNpcDuel() or type(space.isPlayerDuel) == "function" and space:isPlayerDuel()) or false
end

function BaseLDComponent:refreshButtonVisibleState()
	if not self.view or not self.btnChat or not self.btnEnterPhotoUButton then
		return
	end

	self:refreshBtnChatVisible(true)
	self:refreshInteractGestureBtnState(true)
	self:refreshPhotoBtnState()
	self:refreshBottomGamepadState()
end

function BaseLDComponent:refreshBtnChatVisible(skipBottomGamepad)
	local visible = self:canOpenChat()

	self.btnChat:SetActive(visible)

	if self.quickChat then
		self.quickChat:refreshBtnChatAnim()
	end

	if not skipBottomGamepad then
		self:refreshBottomGamepadState()
	end
end

function BaseLDComponent:bindBtnChatEvents()
	function self.btnChat.luaClick()
		self:executeHudAction(HudActionRegistry.ACTION_ID.CHAT)
	end

	local objectReference = self.btnChat:GetComponent("ObjectReference")
	local btnChatHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")

	btnChatHotKeyContent:SetHotKeyPaths("Raw/KeyBoardEnter")

	local function openChatByHotKey()
		local quickChatGameObject = self.quickChat.gameObject
		local isQuickChatVisible = not IsNil(quickChatGameObject) and quickChatGameObject.activeInHierarchy
		local canOpenChat = self.btnChat.gameObject.activeInHierarchy or isQuickChatVisible

		if not canOpenChat then
			return true
		end

		self:openChat()

		return false
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.HUD_CHAT, self.btnChat, function()
		return pg.game.chat:redDot_GetHudChatButtonState()
	end, function()
		return pg.game.chat:redDot_HudChatGetAllUnreadMessage()
	end)
	self:bindHotKeyPerform("Raw/KeyBoardEnter", function()
		self:tryOpenChatByHotKey(openChatByHotKey)
	end)
	self:bindMapHotKey()
end

function BaseLDComponent:isQuickChatVisible()
	if not self.quickChat then
		return false
	end

	local quickChatGameObject = self.quickChat.gameObject
	local isQuickChatVisible = not IsNil(quickChatGameObject) and quickChatGameObject.activeInHierarchy

	return isQuickChatVisible
end

function BaseLDComponent:tryOpenChatByHotKey(openChatByHotKey)
	if not pg.me:checkFunctionUnlock("CHAT") or not CommonSwitch.CHAT then
		return true
	end

	if pg.me:MAGNESIS_READY_ST() or pg.me:MAGNESIS_ST() then
		return true
	end

	if LuaUIUtils.checkFuncForbidden(Const.FUNCTION_IDS.CHAT) then
		if pg.global.ui:checkUIOpen(UIConst.UI_ID_FUNC_MENU) then
			pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))
		end

		return true
	end

	return openChatByHotKey()
end

function BaseLDComponent:bindMapHotKey()
	local longPressStartTime = 0.2

	local function openMapByHotKey()
		self.ctrl:tryOpenMapByHotKey()
	end

	local function ignoreLongPress()
		return
	end

	local mapHotKeyBind = self.ctrl:bindHotKey("Raw/GamepadSelect", openMapByHotKey, ignoreLongPress, self.btnChat.gameObject, {
		startTriggerPressTime = longPressStartTime
	})

	mapHotKeyBind.priority = 1

	self:bindHotKeyPerform("Hud/OpenChat", function()
		local shouldOpenMap = pg.game.input:isUsingGamepad() and not self.btnChat.gameObject.activeInHierarchy and not self:isQuickChatVisible()

		if shouldOpenMap then
			self.ctrl:tryOpenMapByHotKey()

			return false
		end

		return true
	end)
end

function BaseLDComponent:openChat(shouldFocusInput)
	if self:isInDuel() then
		return false
	end

	if self.quickChat then
		self.quickChat:openChat(shouldFocusInput)

		return true
	end

	return false
end

function BaseLDComponent:onNewChatMessage(info)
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

	if shouldRefreshChatButton and self.quickChat ~= nil then
		self.quickChat:refreshBtnChatAnim(true)
	end
end

function BaseLDComponent:onChatRedDotMsg()
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_CHAT)
end

function BaseLDComponent:bindBtnEmoticonEvents()
	self.btnEmoticonUButton.enabledTooltip = false

	function self.btnEmoticonUButton.luaClick()
		self:executeHudAction(HudActionRegistry.ACTION_ID.EMOTION)
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.HUD_INTERACT_GESTURE, self.btnEmoticonUButton, function()
		return pg.game.social.interactGestureComponent:hasNewInteractGesture()
	end)
	self:bindHotKeyPerform("Hud/OpenEmotion", function()
		self:executeHudAction(HudActionRegistry.ACTION_ID.EMOTION)
	end, self.btnEmoticonUButton.gameObject, "Hud/OpenEmotion")

	self.btnEmoticonHotKeyContent = self.btnEmoticonObjectReference:GetRefValue("btnEmoticonHotKeyContent")

	self.btnEmoticonHotKeyContent:SetHotKeyPaths("Hud/OpenEmotion")
end

function BaseLDComponent:onInputDeviceChanged()
	if self.btnEmoticonHotKeyContent then
		self.btnEmoticonHotKeyContent:SetHotKeyPaths("Hud/OpenEmotion")
	end

	self:refreshPhotoBtnState()
	self:refreshBottomGamepadState()
end

function BaseLDComponent:openEmoticonPanel(info)
	if self:isInDuel() then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return false
	end

	if self.ctrl and self.ctrl.isInVehicle then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return false
	end

	if pg.me:isMusicModeActive() then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return false
	end

	if not QuestUtils.isQuestFinished(Const.INTERACT_GESTURE_QUEST_ID) then
		return false
	end

	local ent = pg.me:isControllingPet() and pg.me:getCurPetEntity() or pg.me

	if not CharacterStateConst.isChildOfState(ent.characterState, CharacterStateConst.LOCOMOTION) and ent.characterState ~= CharacterStateConst.SOCIALANIM then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return false
	end

	if self.ctrl and self.ctrl.RD and self.ctrl.RD.interactGesture then
		local interactGesture = self.ctrl.RD.interactGesture

		interactGesture:prepareOpenEmoticonPanel(info)

		if interactGesture:tryShowComponent() then
			interactGesture:openEmoticonPanel(info)

			return true
		end
	end

	return false
end

function BaseLDComponent:onInteractGestureUnlockChanged()
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_INTERACT_GESTURE)
end

function BaseLDComponent:showEmotionBtn(show)
	if self.btnEmoticonUButton then
		self.btnEmoticonUButton:SetActive(show)
	end

	local quality = pg.game.social.interactGestureComponent:getAppearanceSuitActionQuality()

	self.btnEmoticonUButton:TryChangePage("BtnEmoticon", quality > 0 and quality - 3 or 0)
end

function BaseLDComponent:refreshInteractGestureBtnState(skipBottomGamepad)
	local show = self:canOpenEmotion()
	local isRacingDungeon = pg.space and pg.space.isRacingDungeon and pg.space:isRacingDungeon() or false

	if isRacingDungeon then
		show = false
	end

	self.btnEmoticonUButton.ignoreLayout = isRacingDungeon

	self:showEmotionBtn(show)

	if not skipBottomGamepad then
		self:refreshBottomGamepadState()
	end
end

function BaseLDComponent:onModuleEnableChanged(changeInfo)
	if not self.view then
		return
	end

	local moduleKey = changeInfo.moduleKey or ""

	if moduleKey == ClientConst.ModuleKey.Chat then
		self:refreshBtnChatVisible()
	else
		self:refreshBottomGamepadState()
	end
end

function BaseLDComponent:refreshCommonSwitchState()
	self:refreshBtnChatVisible(true)
	self:refreshBottomGamepadState()
end

function BaseLDComponent:onSystemFunctionUnlocked()
	self:refreshBtnChatVisible(true)
	self:refreshPhotoBtnState()
	self:refreshBottomGamepadState()
end

function BaseLDComponent:onSystemFunctionShielded()
	self:refreshBtnChatVisible(true)
	self:refreshPhotoBtnState()
	self:refreshBottomGamepadState()
end

function BaseLDComponent:onSystemFunctionLocked()
	self:refreshBtnChatVisible(true)
	self:refreshPhotoBtnState()
	self:refreshBottomGamepadState()
end

function BaseLDComponent:refreshPhotoBtnState()
	local canOpen = pg.me:checkFunctionUnlock(Const.FUNCTION_NAME.TAKEPHOTO) and CommonSwitch[Const.FUNCTION_NAME.TAKEPHOTO] ~= false and not self:isInDuel() and (not pg.space or not Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType))

	if pg.me.inTeammateView then
		canOpen = false
	end

	if pg.game.input:isUsingGamepad() then
		canOpen = false
	end

	if pg.space and Utils.isRobEggSceneId(pg.space.sceneId) then
		canOpen = false
	end

	self.btnEnterPhotoUButton:SetActive(canOpen)
end

function BaseLDComponent:setVisible(visible)
	LuaUIUtils.setUIVisible(self.uWidget, visible)
end

function BaseLDComponent:showRecommendGesture(show, data)
	if show then
		self.recommendGesture:show(data)
	else
		self.recommendGesture:hide()
	end
end

function BaseLDComponent:onDestroy()
	if self.recommendGesture then
		self.recommendGesture:destroy()
	end

	HudBaseComponent.onDestroy(self)
end

function BaseLDComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function BaseLDComponent:playHideAnim()
	if self.recommendGesture then
		self.recommendGesture:hide(true)
	end

	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

return BaseLDComponent
