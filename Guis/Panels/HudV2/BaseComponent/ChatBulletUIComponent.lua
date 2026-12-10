-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\ChatBulletUIComponent.lua

local Class = require("Core.Framework.Class")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local AddressDataConst = require("Const.AddressDataConst")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local UIObjectPool = require("Utils.UIObjectPool")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ChatBulletUIComponent = Class.LightClass("ChatBulletUIComponent", HudBaseComponent)

ChatBulletUIComponent.messages = {
	[MessageName.UI_ON_SHOW] = {
		"onPanelShowOrHide",
		true
	},
	[MessageName.UI_ON_HIDE] = {
		"onPanelShowOrHide",
		true
	},
	[MessageName.UI_ON_VISIBLE_CHANGE] = {
		"onPanelVisibleChange",
		true
	}
}
ChatBulletUIComponent.parentNodePriority = {
	[UIConst.UI_ID_HUD_V2] = 1,
	[UIConst.UI_ID_CAPTURE_BALL] = 2,
	[UIConst.UI_ID_BIG_WHITE_BALL] = 3
}

function ChatBulletUIComponent:onPanelVisibleChange(info)
	self:onPanelShowOrHide(info.uid)
end

function ChatBulletUIComponent:onPanelShowOrHide(uid)
	if self.parentNodePriority[uid] == nil then
		return
	end

	self:refreshDisplayParent()
end

function ChatBulletUIComponent:refreshDisplayParent()
	if IsNil(self.transform) then
		return
	end

	local ui = pg.global.ui
	local hudParent = self.view.uiNode.transform
	local parent = hudParent
	local bestPriority = math.huge

	for uid, priority in pairs(self.parentNodePriority) do
		if priority < bestPriority then
			local ctrl = ui:tryGetCtrlByUid(uid)

			if ctrl and ctrl:checkUIVisible() then
				parent = uid == UIConst.UI_ID_HUD_V2 and hudParent or ctrl.view.transform
				bestPriority = priority
			end
		end
	end

	if self.transform.parent ~= parent then
		self.transform:SetParent(parent, false)

		if parent == hudParent then
			self:adjustSiblingOrder()
		end
	end
end

function ChatBulletUIComponent:onCtor()
	self._chatMsgQueue = {}
	self._isPlayingChatMsg = false
	self._activeChatMessageCount = 0
	self.chatMessageId = 1
	self.curBulletRow = 0
end

function ChatBulletUIComponent:initView()
	self:refreshDisplayParent()

	self.chatMessagePool = UIObjectPool.new(AddressDataConst.UI_CHAT_HUD_TEXT, self.transform, nil, 1, 1, 1)

	self:_tryPlayNextChatMessage()
end

function ChatBulletUIComponent:onRootNodeLoaded(trans)
	HudBaseComponent.onRootNodeLoaded(self, trans)
	self:tryCloseWhenQueueEmpty()
end

function ChatBulletUIComponent:addNewChatMessage(info)
	local messageData = info.messageData

	if info.isHistory or not messageData then
		return
	end

	if not pg.game.chat:shouldShowChatMessagePresentation(messageData) then
		return
	end

	local channelMuted = pg.game.chat:checkChannelSettingStateById(messageData.channelId, pg.game.chat.settingType.Mute)
	local channelBulletEnabled = pg.game.chat:checkChannelSettingStateById(messageData.channelId, pg.game.chat.settingType.Bullet)
	local typeBulletEnabled = pg.game.chat:checkChatSettingState(messageData.channelType, pg.game.chat.settingType.Bullet, messageData.channelId)

	if info.isCommonBullet or not channelMuted and channelBulletEnabled or typeBulletEnabled then
		self:enqueueChatMessage(info)
		self:tryShowComponent()
	end
end

function ChatBulletUIComponent:enqueueChatMessage(info)
	table.insert(self._chatMsgQueue, {
		chatMessageId = self.chatMessageId,
		messageData = info.messageData,
		icon = info.icon,
		speed = info.speed,
		isCommonBullet = info.isCommonBullet
	})

	self.chatMessageId = self.chatMessageId + 1

	self:_tryPlayNextChatMessage()
end

function ChatBulletUIComponent:_tryPlayNextChatMessage()
	if not self.chatMessagePool or self._isPlayingChatMsg or #self._chatMsgQueue == 0 then
		return
	end

	while #self._chatMsgQueue > 0 do
		local msg = table.remove(self._chatMsgQueue, 1)

		if pg.game.chat:shouldShowChatMessagePresentation(msg.messageData) then
			self._isPlayingChatMsg = true

			self:_playChatMessage(msg)

			return
		end
	end

	self:tryCloseWhenQueueEmpty()
end

function ChatBulletUIComponent:tryCloseWhenQueueEmpty()
	if #self._chatMsgQueue == 0 and not self._isPlayingChatMsg and self._activeChatMessageCount == 0 then
		self:tryCloseComponent()
	end
end

function ChatBulletUIComponent:_playChatMessage(msg)
	local chatMessageId = msg.chatMessageId
	local playerId = msg.messageData.playerId
	local message = msg.messageData.textContent

	if msg.messageData.subType == pg.game.chat.subMessageType.Audio then
		message = pg.game.chat:getAudioMessageText(msg.messageData)
	else
		message = pg.game.chat:getTextContentFromExtraInfo(msg.messageData.extraInfo) or message
	end

	message = pg.game.chat:filterLockedHelpLinks(message)

	local isCommonBullet = msg.isCommonBullet

	self.chatMessagePool:createFromPool(nil, chatMessageId, function(objInfo)
		if not pg.game.chat:shouldShowChatMessagePresentation(msg.messageData) then
			self.chatMessagePool:recycleToPool(chatMessageId)

			self._isPlayingChatMsg = false

			self:_tryPlayNextChatMessage()
			self:tryCloseWhenQueueEmpty()

			return
		end

		self._activeChatMessageCount = self._activeChatMessageCount + 1

		local startPosX = 3200

		self.curBulletRow = self.curBulletRow == 1 and 2 or 1

		local bulletHeight = (self.curBulletRow - 1) * 150
		local parentRect = self.transform:GetComponent("RectTransform")
		local bulletPosY = -parentRect.rect.height * 0.25 - bulletHeight
		local rect = objInfo.gameObject:GetComponent("RectTransform")

		rect.anchorMin = Vector2(0.5, 1)
		rect.anchorMax = Vector2(0.5, 1)
		rect.pivot = Vector2(0.5, 1)
		rect.anchoredPosition = Vector2(startPosX, bulletPosY)

		local button = objInfo.gameObject:GetComponent("UButton")
		local objectReference = button:GetComponent("ObjectReference")
		local chatText = objectReference:GetRefValue("txtDetailsUBaseText")

		if isCommonBullet then
			button:TryChangePage("Avatar", 2)

			local iconCommon = objectReference:GetRefValue("iconUImage")

			iconCommon.url = msg.icon or ""

			ClientTextUtils.setText(chatText, message)
		else
			button:TryChangePage("Avatar", 1)

			local avatarUButton = objectReference:GetRefValue("avatarUButton")
			local playerInfo = pg.game.chat:getPlayerInfo(playerId)

			if playerInfo then
				local displayName = LuaUIUtils.getPlayerDisplayName(playerId, playerInfo.playerName, true)
				local channelName = pg.game.chat:getNormalChannelName(msg.messageData.channelType, msg.messageData.channelId)
				local prefix = not string.isNilOrEmpty(displayName) and pg.getFormatText(pg.getGameString("CHAT_BULLET_NAME"), channelName, displayName) or ""

				LuaUIUtils.renderPlayerAvatarButton(avatarUButton, {
					showTeamInfo = true,
					playerId = playerId,
					playerInfo = playerInfo
				})
				ClientTextUtils.setText(chatText, prefix, message)
			end
		end

		local bulletSpeed = msg.speed or pg.game.chat:getChatSettingState(pg.game.chat.settingType.BulletSetSpeed)
		local bulletSize = pg.game.chat:getChatSettingState(pg.game.chat.settingType.BulletSetSize)
		local initTextFontSize = 56

		chatText.fontSize = initTextFontSize * bulletSize / 5

		local triggered = false

		DoTweenAnimMgr.AnchorPositionMove(rect, LuaUIUtils.TweenId("anchorPositionMove"), Vector3(-startPosX, bulletPosY, 0), 50 / bulletSpeed, 0, CS.DG.Tweening.Ease.__CastFrom(1), function()
			self.chatMessagePool:recycleToPool(chatMessageId)

			self._activeChatMessageCount = self._activeChatMessageCount - 1

			self:tryCloseWhenQueueEmpty()
		end, false, function()
			if not triggered and rect.anchoredPosition.x < startPosX - button.transform.sizeDelta.x then
				triggered = true
				self._isPlayingChatMsg = false

				self:_tryPlayNextChatMessage()
			end
		end)
	end)
end

function ChatBulletUIComponent:onClose()
	if self.chatMessagePool then
		self.chatMessagePool:destroy()

		self.chatMessagePool = nil
	end

	self._isPlayingChatMsg = false
	self._activeChatMessageCount = 0
	self.chatMessageId = 1
	self.curBulletRow = 0

	HudBaseComponent.onClose(self)
end

function ChatBulletUIComponent:onDestroy()
	if self.chatMessagePool then
		self.chatMessagePool:destroy()

		self.chatMessagePool = nil
	end

	HudBaseComponent.onDestroy(self)
end

return ChatBulletUIComponent
