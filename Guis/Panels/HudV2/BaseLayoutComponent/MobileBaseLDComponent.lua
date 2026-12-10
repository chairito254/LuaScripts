-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseLayoutComponent\\MobileBaseLDComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("MobileBaseLDComponent")
local Class = require("Core.Framework.Class")
local ConflictTypes = require("Common.ConflictTypes")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local NoticeDef = require("Common.NoticeDef")
local RedDotConst = require("Const.RedDotConst")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local HudRecommendGesture = require("Guis.Panels.HudV2.HudRecommendGesture")
local SysNoticeData = require("Data.sys_notice_data")
local AttributeConst = require("Common.Const.AttributeConst")
local CommonSwitch = require("Common.CommonSwitch")
local MobileBaseLDComponent = Class.LightClass("MobileBaseLDComponent", HudBaseComponent)
local MessageName = require("Const.MessageName")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local ClientConst = require("Const.ClientConst")
local Utils = require("Common.Utils.Utils")
local MobileAimUIComponent = require("Guis.Panels.HudV2.BaseComponent.MobileAimUIComponent")
local CharacterStateConst = require("Common.Const.CharacterStateConst")

MobileBaseLDComponent.messages = {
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
	[MessageName.INTERACT_GESTURE_UNLOCK_CHANGED] = {
		"onInteractGestureUnlockChanged",
		true
	},
	[MessageName.APPEARANCE_CUR_SUIT_ID_CHANGED] = {
		"refreshInteractGestureBtnState",
		true
	},
	[MessageName.CONTROL_STATE_CHANGE] = {
		"refreshPetActionModeVisible",
		true
	},
	[MessageName.DUNGEON_TEAMMATEVIEW_CHANGE] = {
		"onTeammateViewChange",
		true
	}
}

function MobileBaseLDComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnVoiceUButton = objectReference:GetRefValue("btnVoiceUButton")
	self.btnEnterPhotoUButton = objectReference:GetRefValue("btnEnterPhotoUButton")
	self.btnChat = objectReference:GetRefValue("btnChatUButton")
	self.btnEmoticonUButton = objectReference:GetRefValue("btnEmoticonUButton")

	local emoticonReference = self.btnEmoticonUButton:GetComponent("ObjectReference")

	self.recommendGesture = HudRecommendGesture.new(emoticonReference:GetRefValue("emoRecommendUContainer"))
	self.btnPetModeUContainer = objectReference:GetRefValue("btnPetModeUContainer")
	self.btnMusicUContainer = objectReference:GetRefValue("btnMusicUContainer")
end

function MobileBaseLDComponent:onTeammateViewChange()
	if pg.me.inTeammateView then
		self.btnEnterPhotoUButton.gameObject:SetActiveEx(false)
		self.btnEmoticonUButton.gameObject:SetActiveEx(false)
	else
		self.btnEmoticonUButton.gameObject:SetActiveEx(true)
		self:refreshPhotoBtnState()
	end

	self.focusFrame:onTeammateViewChange()
end

function MobileBaseLDComponent:initView()
	self:bindBtnChatEvents()

	self.btnEmoticonUButton.enabledTooltip = false

	function self.btnEmoticonUButton.luaClick()
		self:openEmoticonPanel()
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.HUD_INTERACT_GESTURE, self.btnEmoticonUButton, function()
		return pg.game.social.interactGestureComponent:hasNewInteractGesture()
	end)

	function self.btnEnterPhotoUButton.luaClick()
		if LuaUIUtils.checkFuncForbidden(Const.FUNCTION_IDS.TAKEPHOTO) then
			pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_CANT_STATE"))

			return
		end

		self:openPhotoPanel()
	end

	self:refreshPetActionModeVisible()
	self:refreshInteractGestureBtnState()
	self:refreshBtnChatVisible()
	self:refreshPhotoBtnState()
	self.focus:onLockedTargetChange()
	self.focusFrame:onTeammateViewChange()
	self.mobileAddonBtn:refreshState()
	self.aim:refreshAimBtnState()
	self.ctrl:refreshMusicButtonVisible()
end

function MobileBaseLDComponent:bindBtnChatEvents()
	function self.btnChat.luaClick()
		self:openChat()
	end

	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.HUD_CHAT, self.btnChat, function()
		return pg.game.chat:redDot_GetHudChatButtonState()
	end, function()
		return pg.game.chat:redDot_HudChatGetAllUnreadMessage()
	end)
	self:bindHotKeyOverride(Const.FUNCTION_IDS.CHAT, "CHAT", nil, true, function()
		local quickChatGameObject = self.quickChat.gameObject
		local isQuickChatVisible = not IsNil(quickChatGameObject) and quickChatGameObject.activeInHierarchy
		local canOpenChat = self.btnChat.gameObject.activeInHierarchy or isQuickChatVisible

		if not canOpenChat then
			return true
		end

		self:openChat()
	end)
end

function MobileBaseLDComponent:isQuickChatVisible()
	if not self.quickChat then
		return false
	end

	local quickChatGameObject = self.quickChat.gameObject
	local isQuickChatVisible = not IsNil(quickChatGameObject) and quickChatGameObject.activeInHierarchy

	return isQuickChatVisible
end

function MobileBaseLDComponent:openChat(shouldFocusInput)
	if self:isInDuel() then
		return
	end

	if self.quickChat then
		self.quickChat:openChat(shouldFocusInput)
	end
end

function MobileBaseLDComponent:onNewChatMessage(info)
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

function MobileBaseLDComponent:onChatRedDotMsg()
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_CHAT)
end

function MobileBaseLDComponent:refreshInteractGestureBtnState()
	local show = QuestUtils.isQuestFinished(Const.INTERACT_GESTURE_QUEST_ID)

	if self:isInDuel() then
		show = false
	end

	if pg.space and pg.space:isRogueEnv() then
		show = false
	end

	if pg.me and pg.me.inTeammateView then
		show = false
	end

	if pg.space and pg.space.isRacingDungeon and pg.space:isRacingDungeon() then
		show = false
	end

	self:showEmotionBtn(show)
end

function MobileBaseLDComponent:showEmotionBtn(show)
	if self.btnEmoticonUButton then
		self.btnEmoticonUButton:SetActive(show)
	end

	local quality = pg.game.social.interactGestureComponent:getAppearanceSuitActionQuality()

	self.btnEmoticonUButton:TryChangePage("BtnEmoticon", quality > 0 and quality - 3 or 0)
end

function MobileBaseLDComponent:loadPetActionMode()
	if self.btnPetModeUButton or self.petModeLoading then
		return
	end

	local container = self.btnPetModeUContainer

	if container:CheckURLLoaded() then
		self:onPetActionModeLoaded(container.content)

		return
	end

	self.petModeLoading = true

	container:LoadDefaultUrlManually(function(content)
		self.petModeLoading = false

		if not self.view or self.btnPetModeUContainer ~= container then
			return
		end

		self:onPetActionModeLoaded(content)
	end)
end

function MobileBaseLDComponent:onPetActionModeLoaded(content)
	if IsNil(content) then
		logger:error("Failed to load HUD pet-mode button, component, url: ", self.compName, self.btnPetModeUContainer.defaultUrl)

		return
	end

	self.btnPetModeUButton = content

	self:initPetActionMode()
end

function MobileBaseLDComponent:initPetActionMode()
	if not self.btnPetModeUButton then
		return
	end

	local petModeObjectReference = self.btnPetModeUButton:GetComponent("ObjectReference")

	self.petModeIcon0 = petModeObjectReference:GetRefValue("petModeIcon0")
	self.petModeIcon1 = petModeObjectReference:GetRefValue("petModeIcon1")
	self.petModeIcon2 = petModeObjectReference:GetRefValue("petModeIcon2")

	function self.btnPetModeUButton.luaClick()
		self:setPetBattleState((pg.me.petActionMode + 1) % 3)
	end

	self.btnPetModeUButton:TryChangePage("PetMode", pg.me.petActionMode)
	self:refreshPetActionModeVisible()

	local player = pg.me

	if player.petActionMode == Const.PetActionMode.Catch then
		self.petModeIcon0.gameObject:SetActiveEx(true)
	elseif player.petActionMode == Const.PetActionMode.Peace then
		self.petModeIcon1.gameObject:SetActiveEx(true)
	elseif player.petActionMode == Const.PetActionMode.Invade then
		self.petModeIcon2.gameObject:SetActiveEx(true)
	end
end

function MobileBaseLDComponent:bindPetActionModeAttributeNotify()
	local actorCombatAttribute = pg.me.actorCombatAttribute

	if self.petModeAttrOwner == actorCombatAttribute then
		return
	end

	self.petModeAttrOwner = actorCombatAttribute

	actorCombatAttribute:registerAttributeNotify(AttributeConst.open_go_multi_mode, function()
		if self.view and self.petModeAttrOwner == actorCombatAttribute then
			self:refreshPetActionModeVisible()
		end
	end)
end

function MobileBaseLDComponent:setPetBattleState(state)
	self.btnPetModeUButton:TryChangePage("PetMode", state)
	pg.me:serverMsg("RPC_CS_SetPetActionMode", state)
	pg.global.ui.tips:showTextTip(pg.getLocalizationText(SysNoticeData[NoticeDef.SWITCH_PET_MODE_CATCH + state].text))
end

function MobileBaseLDComponent:bindComponent()
	self.voice = self:getBaseComponentCls("voice").new(self, self.btnVoiceUButton.transform, {
		needLoadRes = false,
		compName = "voice"
	})
	self.quickChat = self:getBaseComponentCls(HudSplicingCfg.componentName.quickChat).new(self, nil, {
		isAutoLoad = false,
		parentTrans = self.view.uiNode.transform,
		compName = HudSplicingCfg.componentName.quickChat
	})
	self.mobileAddonBtn = self:getBaseComponentCls(HudSplicingCfg.componentName.mobileAddonBtn).new(self, nil, {
		isAutoLoad = false,
		parentTrans = self.view.uiNode.transform,
		compName = HudSplicingCfg.componentName.mobileAddonBtn
	})
	self.aim = MobileAimUIComponent.new(self, nil, {
		isAutoLoad = false,
		parentTrans = self.view.uiNode.transform,
		compName = HudSplicingCfg.componentName.aimMobile
	})
	self.focus = self:getBaseComponentCls(HudSplicingCfg.componentName.focus).new(self, nil, {
		isAutoLoad = false,
		compName = HudSplicingCfg.componentName.focus
	})
	self.focusFrame = self:getBaseComponentCls(HudSplicingCfg.componentName.focusFrame).new(self, nil, {
		isAutoLoad = false,
		parentTrans = self.view.uiWorldNode.transform,
		compName = HudSplicingCfg.componentName.focusFrame
	})
end

function MobileBaseLDComponent:isInDuel()
	local space = pg.me and pg.me.space or pg.space

	return space and (type(space.isNpcDuel) == "function" and space:isNpcDuel() or type(space.isPlayerDuel) == "function" and space:isPlayerDuel()) or false
end

function MobileBaseLDComponent:refreshButtonVisibleState()
	if not self.view or not self.btnChat or not self.btnEnterPhotoUButton then
		return
	end

	self:refreshPetActionModeVisible()
	self:refreshBtnChatVisible()
	self:refreshInteractGestureBtnState()
	self:refreshPhotoBtnState()
end

function MobileBaseLDComponent:openEmoticonPanel(info)
	if self:isInDuel() then
		return
	end

	if self.ctrl and self.ctrl.isInVehicle then
		return
	end

	if pg.me:isMusicModeActive() then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	if not QuestUtils.isQuestFinished(Const.INTERACT_GESTURE_QUEST_ID) then
		return
	end

	local ent = pg.me:isControllingPet() and pg.me:getCurPetEntity() or pg.me

	if not CharacterStateConst.isChildOfState(ent.characterState, CharacterStateConst.LOCOMOTION) and ent.characterState ~= CharacterStateConst.SOCIALANIM then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_CANT_STATE"))

		return
	end

	if self.ctrl and self.ctrl.RD and self.ctrl.RD.interactGesture then
		local interactGesture = self.ctrl.RD.interactGesture

		interactGesture:prepareOpenEmoticonPanel(info)

		if interactGesture:tryShowComponent() then
			interactGesture:openEmoticonPanel(info)
		end
	end
end

function MobileBaseLDComponent:onInteractGestureUnlockChanged()
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_INTERACT_GESTURE)
end

function MobileBaseLDComponent:openPhotoPanel(preset, snapshot, photoType)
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

function MobileBaseLDComponent:refreshPetActionModeVisible()
	if not self.btnPetModeUContainer then
		return
	end

	local player = pg.me

	if not player then
		LuaUIUtils.setUIVisible(self.btnPetModeUContainer, false)

		return
	end

	self:bindPetActionModeAttributeNotify()

	local showPetModel = player:isControlFollow() and player.actorCombatAttribute:getAttribValue(AttributeConst.open_go_multi_mode) == 1

	if pg.space and Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType) then
		showPetModel = false
	end

	if self:isInDuel() then
		showPetModel = false
	end

	if showPetModel and (Utils.isInSocialScene() or Utils.isSpaceTown(pg.space and pg.space.spaceType)) then
		showPetModel = false
	end

	LuaUIUtils.setUIVisible(self.btnPetModeUContainer, showPetModel)

	if showPetModel then
		self:loadPetActionMode()
	end
end

function MobileBaseLDComponent:refreshBtnChatVisible()
	local visible = true

	if self:isInDuel() then
		visible = false
	end

	if not pg.game:checkModuleEnable(ClientConst.ModuleKey.Chat) then
		visible = false
	end

	if not LuaUIUtils.checkFuncCanOpen(Const.FUNCTION_IDS.CHAT) then
		visible = false
	end

	self.btnChat.renderOpacity = visible and 1 or 0

	if self.quickChat then
		self.quickChat:refreshBtnChatAnim()
	end
end

function MobileBaseLDComponent:onModuleEnableChanged(changeInfo)
	if not self.view then
		return
	end

	local moduleKey = changeInfo.moduleKey or ""

	if moduleKey == ClientConst.ModuleKey.Chat then
		self:refreshBtnChatVisible()
	end
end

function MobileBaseLDComponent:refreshCommonSwitchState()
	self:refreshBtnChatVisible()
end

function MobileBaseLDComponent:onSystemFunctionUnlocked()
	self:refreshBtnChatVisible()
	self:refreshPhotoBtnState()
end

function MobileBaseLDComponent:onSystemFunctionShielded()
	self:refreshBtnChatVisible()
	self:refreshPhotoBtnState()
end

function MobileBaseLDComponent:onSystemFunctionLocked()
	self:refreshBtnChatVisible()
	self:refreshPhotoBtnState()
end

function MobileBaseLDComponent:refreshPhotoBtnState()
	local canOpen = pg.me:checkFunctionUnlock(Const.FUNCTION_NAME.TAKEPHOTO) and CommonSwitch[Const.FUNCTION_NAME.TAKEPHOTO] ~= false and not self:isInDuel() and (not pg.space or not Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType))

	if pg.me.inTeammateView then
		canOpen = false
	end

	if pg.space and Utils.isRobEggSceneId(pg.space.sceneId) then
		canOpen = false
	end

	self.btnEnterPhotoUButton:SetActive(canOpen)
end

function MobileBaseLDComponent:setVisible(visible)
	LuaUIUtils.setUIVisible(self.uWidget, visible)
end

function MobileBaseLDComponent:showRecommendGesture(show, data)
	if show then
		self.recommendGesture:show(data)
	else
		self.recommendGesture:hide()
	end
end

function MobileBaseLDComponent:onDestroy()
	if self.recommendGesture then
		self.recommendGesture:destroy()
	end

	HudBaseComponent.onDestroy(self)
end

function MobileBaseLDComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function MobileBaseLDComponent:playHideAnim()
	if self.recommendGesture then
		self.recommendGesture:hide(true)
	end

	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

return MobileBaseLDComponent
