-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Communication\\DialogueVoice.lua

local ClientConst = require("Const.ClientConst")
local DialogueConst = require("Const.DialogueConst")
local DialogueUtils = require("Utils.DialogueUtils")
local NpcDialogueData = require("Data.npc_dialogue_data")
local AudioConst = require("Const.AudioConst")
local EventConst = require("Common.Const.EventConst")
local MessageName = require("Const.MessageName")
local M = {}
local bubbleEntityVoiceInfo = {}
local bubbleEntityVoiceTokens = {}

function M:getBubbleEntityVoiceInfo()
	return bubbleEntityVoiceInfo
end

function M:getBubbleEntityVoiceTokens()
	return bubbleEntityVoiceTokens
end

function M:onDialoguePlayVoice(isMyAudio)
	local curVoiceName = self.overrideDialogVoice

	self.overrideDialogVoice = nil

	if curVoiceName == nil and self.curDialogueId and self.curDialogueIndex then
		curVoiceName = DialogueUtils.getAudioName(self.curDialogueId, self.curDialogueIndex)
	end

	self:stopAllBubbleVoice()
	self:stopDialogVoice()

	if curVoiceName ~= nil then
		self:playDialogVoice(curVoiceName, isMyAudio)
	end
end

function M:playDialogVoice(voice, isMyAudio, emitter)
	if voice ~= nil then
		self:stopAllBubbleVoice()

		local shouldSkip = false

		if isMyAudio then
			local protagonistVoice = pg.game.setting:getInt(ClientConst.PrefKey.ProtagonistVoice, 0)

			if protagonistVoice == 1 then
				shouldSkip = true
			end
		end

		if not shouldSkip then
			self.curDialogVoice = voice

			pg.game.audio:playEvent(voice, emitter, AudioConst.AkCallbackType.AK_EndOfEvent, function(eventType, extraInfo)
				if self.curDialogVoice == voice then
					self.curDialogVoice = nil
				end

				pg.global.eventEmitter:emit(EventConst.AUDIO_EVENT_FINISH, voice)
				facade:sendMsgToUI(MessageName.AUDIO_EVENT_FINISH, voice)
			end)
		end
	end
end

function M:stopDialogVoice(fadeTime)
	if self.curDialogVoice ~= nil then
		fadeTime = fadeTime or 0.2

		pg.game.audio:stopEvent(self.curDialogVoice, nil, fadeTime)

		self.curDialogVoice = nil
	end
end

function M:playBubbleVoice(voice, entity, extraInfo)
	if entity == nil or voice == nil or self.curDialogVoice ~= nil then
		return
	end

	if (extraInfo == nil or not extraInfo.isDialogueGraph) and self:isInNormalDialogue() == true then
		return
	end

	if bubbleEntityVoiceInfo == nil then
		bubbleEntityVoiceInfo = {}
	end

	local entityId = entity.id
	local playingVoice = bubbleEntityVoiceInfo[entityId]

	if playingVoice == voice then
		return
	end

	self:stopBubbleVoice(entity, 0)

	local playToken = {}

	bubbleEntityVoiceTokens[entityId] = playToken
	bubbleEntityVoiceInfo[entityId] = voice

	local emitter = entity and entity.eModel and entity.eModel.audioEmitter

	pg.game.audio:playEvent(voice, emitter, AudioConst.AkCallbackType.AK_EndOfEvent, function()
		if bubbleEntityVoiceTokens[entityId] == playToken then
			bubbleEntityVoiceTokens[entityId] = nil
			bubbleEntityVoiceInfo[entityId] = nil
		end
	end)
end

function M:stopAllBubbleVoice(fadeTime)
	if bubbleEntityVoiceInfo == nil then
		return
	end

	local _pg = pg
	local getEntity = _pg.getEntity

	fadeTime = fadeTime or 0.2

	for id, voice in pairs(bubbleEntityVoiceInfo) do
		bubbleEntityVoiceTokens[id] = nil
		bubbleEntityVoiceInfo[id] = nil

		local entity = getEntity(id)

		if entity then
			local emitter = entity and entity.eModel and entity.eModel.audioEmitter

			_pg.game.audio:stopEvent(voice, emitter, fadeTime or 0.2)
		end
	end
end

function M:stopBubbleVoice(entity, fadeTime)
	if bubbleEntityVoiceInfo == nil or entity == nil then
		return
	end

	local voice = bubbleEntityVoiceInfo[entity.id]

	if voice then
		bubbleEntityVoiceTokens[entity.id] = nil
		bubbleEntityVoiceInfo[entity.id] = nil
		fadeTime = fadeTime or 0.2

		local emitter = entity and entity.eModel and entity.eModel.audioEmitter

		pg.game.audio:stopEvent(voice, emitter, fadeTime or 0.2)
	end
end

function M:getPlayingVoice()
	return self.curDialogVoice
end

return M
