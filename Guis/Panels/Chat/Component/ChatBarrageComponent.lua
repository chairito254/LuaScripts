-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Chat\\Component\\ChatBarrageComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local MessageName = require("Const.MessageName")
local AddressDataConst = require("Const.AddressDataConst")
local UIObjectPool = require("Utils.UIObjectPool")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ChatBarrageComponent = Class.LightClass("ChatBarrageComponent", UIComponent)

ChatBarrageComponent.START_POS_X = 3200
ChatBarrageComponent.ROW_HEIGHT = 150
ChatBarrageComponent.FONT_SIZE = 56
ChatBarrageComponent.DEFAULT_BULLET_SPEED = 5
ChatBarrageComponent.messages = {
	[MessageName.ADD_NEW_CHAT_MESSAGE] = {
		"addNewChatMessage",
		true
	}
}

function ChatBarrageComponent:onCtor(info)
	info = info or {}
	self.channelType = info.channelType
	self.channelId = info.channelId
	self.showTeamInfo = info.showTeamInfo == true
end

function ChatBarrageComponent:initView()
	self._chatMsgQueue = {}
	self._isPlayingChatMsg = false
	self.chatMessageId = 1
	self.curBulletRow = 0
	self.chatMessagePool = UIObjectPool.new(AddressDataConst.UI_CHAT_HUD_TEXT, self.transform, 3, 1, 1, 1)
end

function ChatBarrageComponent:addNewChatMessage(info)
	if self:checkCanPlayChatMessage(info) then
		self:enqueueChatMessage(info)
	end
end

function ChatBarrageComponent:checkCanPlayChatMessage(info)
	local messageData = info and info.messageData

	if not messageData or info.isHistory then
		return false
	end

	if not pg.me then
		return false
	end

	if not pg.game.chat:shouldShowChatMessagePresentation(messageData) then
		return false
	end

	return self:isTargetMessage(messageData)
end

function ChatBarrageComponent:isTargetMessage(messageData)
	if not messageData or messageData.channelType ~= self.channelType then
		return false
	end

	if self.channelId == nil then
		return true
	end

	return tostring(messageData.channelId) == tostring(self.channelId)
end

function ChatBarrageComponent:setTargetChannelId(channelId)
	if self.channelId == channelId then
		return
	end

	self.channelId = channelId
	self._chatMsgQueue = {}
end

function ChatBarrageComponent:enqueueChatMessage(info)
	self._chatMsgQueue[#self._chatMsgQueue + 1] = {
		chatMessageId = self.chatMessageId,
		messageData = info.messageData
	}
	self.chatMessageId = self.chatMessageId + 1

	self:_tryPlayNextChatMessage()
end

function ChatBarrageComponent:_tryPlayNextChatMessage()
	if self._isPlayingChatMsg or #self._chatMsgQueue == 0 then
		return
	end

	while #self._chatMsgQueue > 0 do
		local msg = table.remove(self._chatMsgQueue, 1)
		local isTargetMessage = self:isTargetMessage(msg.messageData)
		local canShowMessage = pg.game.chat:shouldShowChatMessagePresentation(msg.messageData)

		if isTargetMessage and canShowMessage then
			self._isPlayingChatMsg = true

			self:_playChatMessage(msg)

			return
		end
	end
end

function ChatBarrageComponent:getMessageText(messageData)
	if messageData.subType == pg.game.chat.subMessageType.Audio then
		return pg.game.chat:getAudioMessageText(messageData)
	end

	return pg.game.chat:getTextContentFromExtraInfo(messageData.extraInfo) or messageData.textContent or ""
end

function ChatBarrageComponent:getPlayerInfo(playerId)
	if not playerId then
		return nil
	end

	return pg.game.chat:getPlayerInfo(playerId)
end

function ChatBarrageComponent:_playChatMessage(msg)
	local chatMessageId = msg.chatMessageId
	local messageData = msg.messageData
	local playerId = messageData.playerId
	local message = pg.game.chat:filterLockedHelpLinks(self:getMessageText(messageData))

	self.chatMessagePool:createFromPool(nil, chatMessageId, function(objInfo)
		local invalidObject = not self.chatMessagePool or not objInfo or not objInfo.gameObject or IsNil(objInfo.gameObject)

		if invalidObject then
			self._isPlayingChatMsg = false

			if not self.chatMessagePool then
				self._chatMsgQueue = {}

				return
			end

			self:_tryPlayNextChatMessage()

			return
		end

		local isTargetMessage = self:isTargetMessage(messageData)
		local canShowMessage = pg.game.chat:shouldShowChatMessagePresentation(messageData)

		if not isTargetMessage or not canShowMessage then
			self.chatMessagePool:recycleToPool(chatMessageId)

			self._isPlayingChatMsg = false

			self:_tryPlayNextChatMessage()

			return
		end

		self.curBulletRow = self.curBulletRow == 1 and 2 or 1

		local bulletHeight = (self.curBulletRow - 1) * ChatBarrageComponent.ROW_HEIGHT
		local parentRect = self.transform:GetComponent("RectTransform")
		local bulletPosY = -parentRect.rect.height * 0.25 - bulletHeight
		local rect = objInfo.gameObject:GetComponent("RectTransform")

		rect.anchorMin = Vector2(0.5, 1)
		rect.anchorMax = Vector2(0.5, 1)
		rect.pivot = Vector2(0.5, 1)
		rect.anchoredPosition = Vector2(ChatBarrageComponent.START_POS_X, bulletPosY)

		local button = objInfo.gameObject:GetComponent("UButton")
		local objectReference = button:GetComponent("ObjectReference")
		local chatText = objectReference:GetRefValue("txtDetailsUBaseText")
		local avatarUButton = objectReference:GetRefValue("avatarUButton")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local playerInfo = self:getPlayerInfo(playerId)
		local displayName = playerInfo and LuaUIUtils.getPlayerDisplayName(playerId, playerInfo.playerName, true) or ""
		local prefix = not string.isNilOrEmpty(displayName) and displayName .. ": " or ""

		if playerInfo then
			button:TryChangePage("Avatar", 1)
			LuaUIUtils.renderPlayerAvatarButton(avatarUButton, {
				playerId = playerId,
				playerInfo = playerInfo,
				showTeamInfo = self.showTeamInfo
			})
		else
			button:TryChangePage("Avatar", 2)

			if iconUImage then
				iconUImage.url = ""
			end
		end

		if avatarUButton then
			avatarUButton.luaClick = nil
			avatarUButton.tooltipMode = 0
		end

		ClientTextUtils.setText(chatText, prefix, message)

		chatText.fontSize = ChatBarrageComponent.FONT_SIZE

		local triggered = false
		local bulletSpeed = pg.game.chat:getChatSettingState(pg.game.chat.settingType.BulletSetSpeed) or ChatBarrageComponent.DEFAULT_BULLET_SPEED

		if bulletSpeed <= 0 then
			bulletSpeed = ChatBarrageComponent.DEFAULT_BULLET_SPEED
		end

		local startPosX = 0 - ChatBarrageComponent.START_POS_X
		local tweenTarget = Vector3(startPosX, bulletPosY, 0)
		local tweenDuration = 50 / bulletSpeed

		local function recycleBullet()
			if self.chatMessagePool then
				self.chatMessagePool:recycleToPool(chatMessageId)
			end
		end

		local function updateBullet()
			local passedTarget = rect.anchoredPosition.x < ChatBarrageComponent.START_POS_X - button.transform.sizeDelta.x

			if not triggered and passedTarget then
				triggered = true
				self._isPlayingChatMsg = false

				self:_tryPlayNextChatMessage()
			end
		end

		DoTweenAnimMgr.AnchorPositionMove(rect, LuaUIUtils.TweenId("anchorPositionMove"), tweenTarget, tweenDuration, 0, CS.DG.Tweening.Ease.__CastFrom(1), recycleBullet, false, updateBullet)
	end)
end

function ChatBarrageComponent:onDestroy()
	if self.chatMessagePool then
		self.chatMessagePool:destroy()

		self.chatMessagePool = nil
	end

	UIComponent.onDestroy(self)
end

return ChatBarrageComponent
