-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Chat\\AIChatSession.lua

local Class = require("Core.Framework.Class")
local IDManager = require("Core.Common.IDManager")
local Time = require("Core.Common.Time")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AIChatContent = require("GameApp.Chat.AIChatContent")
local HelpCenterParamsUtils = require("Utils.HelpCenterParamsUtils")
local ClientConst = require("Const.ClientConst")
local CommonSwitch = require("Common.CommonSwitch")
local SysConfigData = require("Data.sys_config_data")
local json = require("json")
local AIChatSession = Class.LightClass("AIChatSession")
local SESSION_INTERVAL = 1800
local REQUEST_TIMEOUT = 65
local CHECK_RESPONSE_IDS = true

AIChatSession.QUERY_LIMIT = 200
AIChatSession.HISTORY_LIMIT = 5

function AIChatSession:ctor()
	self.messages = {}
	self.sendCooldownEnd = nil
	self.trackKey = IDManager.genStrID()
	self.lastOpenTime = nil
	self.pending = nil
	self.pendingAppraise = nil
	self.pendingDislike = nil
	self.dislikeOptions = nil
	self.dislikeOptionsPending = false
end

function AIChatSession:notifyChanged()
	facade:SendMessageCommand(MessageName.AI_CHAT_UPDATE)
end

function AIChatSession:open()
	local now = Time.getTickSecond()

	if self.lastOpenTime and now - self.lastOpenTime > SESSION_INTERVAL then
		self:ctor()
	end

	self.lastOpenTime = now

	if #self.messages == 0 then
		local greeting = pg.getGameString("CHAT_AI_GREETING")

		self.messages[1] = {
			aiAnswer = true,
			aiChat = true,
			tIndex = pg.game.chat.messageType.OtherPlayer,
			msgId = IDManager.genStrID(),
			textContent = greeting,
			content = {
				{
					tIndex = 1,
					text = greeting
				}
			},
			extraInfo = {}
		}
	end
end

function AIChatSession:isCurrent(trackKey)
	return pg.game.chat.aiChat == self and self.trackKey == trackKey
end

function AIChatSession:getSendCooldown()
	return math.max(0, math.ceil((self.sendCooldownEnd or 0) - Time.getTickSecond()))
end

function AIChatSession:send(text, trackKey)
	if trackKey and not self:isCurrent(trackKey) then
		return false
	end

	if not pg.me or self:getSendCooldown() > 0 then
		return false
	end

	if self.pending then
		pg.global.showBubbleMessageRaw(pg.getGameString("CHAT_AI_WAITING"))

		return false
	end

	local query = ClientTextUtils.getValidName(text, self.QUERY_LIMIT)

	if string.isNilOrEmpty(query) or not string.find(query, "%S") then
		return false
	end

	local messageId = IDManager.genStrID()
	local chat = pg.game.chat
	local question = {
		aiChat = true,
		tIndex = chat.messageType.SelfPlayer,
		subType = chat.subMessageType.Text,
		playerId = pg.me.uid,
		textContent = query,
		extraInfo = {},
		msgId = messageId .. ":question",
		timeStamp = Time.getSecond()
	}
	local waitingText = pg.getGameString("CHAT_AI_WAITING")
	local answer = {
		aiAnswer = true,
		aiChat = true,
		waiting = true,
		tIndex = chat.messageType.OtherPlayer,
		msgId = messageId,
		messageId = messageId,
		trackKey = self.trackKey,
		query = query,
		textContent = waitingText,
		content = {
			{
				tIndex = 1,
				text = waitingText
			}
		},
		extraInfo = {}
	}

	self.messages[#self.messages + 1] = question
	self.messages[#self.messages + 1] = answer

	local now = Time.getTickSecond()

	self.sendCooldownEnd = now + (SysConfigData.SEND_MESSAGE_CD or 5)
	self.pending = {
		answer = answer,
		deadline = now + REQUEST_TIMEOUT
	}

	pg.me:serverMsg("RPC_CS_ElfinChat", {
		query = query,
		track_key = self.trackKey,
		message_id = messageId,
		lang = HelpCenterParamsUtils.getLanguageTag(),
		properties = {
			keywordLinkEnabled = CommonSwitch.CHAT_KEYWORD_LINK ~= false
		}
	})
	self:rememberQuery(query)
	self:notifyChanged()

	return true
end

function AIChatSession:getQueryHistoryKey()
	if not pg.me then
		return nil
	end

	return pg.me.uid .. ClientConst.PrefKey.ChatAIQueryHistory
end

function AIChatSession:getQueryHistory()
	local key = self:getQueryHistoryKey()

	if not key then
		return {}
	end

	local raw = pg.global.prefsCacheUtils:getString(key, "")

	if string.isNilOrEmpty(raw) then
		return {}
	end

	local ok, data = pcall(json.decode, raw)

	if not ok or type(data) ~= "table" then
		return {}
	end

	local history = {}

	for _, text in ipairs(data) do
		if type(text) == "string" and not string.isNilOrEmpty(text) then
			history[#history + 1] = text

			if #history >= self.HISTORY_LIMIT then
				break
			end
		end
	end

	return history
end

function AIChatSession:rememberQuery(query)
	local key = self:getQueryHistoryKey()

	if not key or string.isNilOrEmpty(query) then
		return
	end

	local history = self:getQueryHistory()

	for i = #history, 1, -1 do
		if history[i] == query then
			table.remove(history, i)
		end
	end

	table.insert(history, 1, query)

	while #history > self.HISTORY_LIMIT do
		table.remove(history)
	end

	local parts = {}

	for i = 1, #history do
		local ok, encoded = pcall(json.encode, history[i])

		if not ok then
			return
		end

		parts[i] = encoded
	end

	pg.global.prefsCacheUtils:setString(key, "[" .. table.concat(parts, ",") .. "]")
end

function AIChatSession:clearQueryHistory()
	local key = self:getQueryHistoryKey()

	if key then
		pg.global.prefsCacheUtils:setString(key, "")
	end
end

function AIChatSession:finishAnswer(answer, success, response)
	answer.waiting = false
	answer.size = nil

	local answerType = response and response.AnswerType
	local text = response and response.Answer

	answer.failed = not success or answerType == "ai_request_failed" or answerType == "rate_limited" or string.isNilOrEmpty(text)

	local failureKey = "CHAT_AI_FAILED"

	if response == nil then
		failureKey = "CHAT_AI_TIMEOUT"
	elseif answerType == "rate_limited" then
		failureKey = "CHAT_AI_RATE_LIMITED"
	end

	answer.textContent = answer.failed and pg.getGameString(failureKey) or text
	answer.content = {
		{
			tIndex = 1,
			text = answer.textContent
		}
	}

	if not answer.failed then
		answer.content = {}

		AIChatContent.appendHtml(answer.content, text)

		answer.messageId = response.MessageID or answer.messageId
		answer.from = response.From
		answer.needAppraise = response.NeedAppraise == 1

		if not string.isNilOrEmpty(response.AIDisclaimer) then
			AIChatContent.appendHtml(answer.content, response.AIDisclaimer)
		end

		local questions = response.RecQuestions

		if questions and #questions > 0 then
			local items = {}

			for i = 1, math.min(3, #questions) do
				items[#items + 1] = {
					text = questions[i],
					trackKey = answer.trackKey
				}
			end

			answer.content[#answer.content + 1] = {
				tIndex = 3,
				questions = items
			}
		end
	end

	self:notifyChanged()
end

function AIChatSession:onChatResult(success, response)
	local pending = self.pending

	if not pending then
		return
	end

	response = response or {}

	if CHECK_RESPONSE_IDS and success then
		local responseTrackKey = response.TrackKey

		if not string.isNilOrEmpty(responseTrackKey) and tostring(responseTrackKey) ~= tostring(self.trackKey) then
			return
		end
	end

	self.pending = nil

	self:finishAnswer(pending.answer, success, response)
end

function AIChatSession:appraise(answer, value)
	if not self:isCurrent(answer.trackKey) or not answer.needAppraise or answer.appraise or self.pendingAppraise then
		return
	end

	self.pendingAppraise = {
		answer = answer,
		value = value,
		deadline = Time.getTickSecond() + REQUEST_TIMEOUT
	}

	pg.me:serverMsg("RPC_CS_ElfinAppraise", {
		track_key = answer.trackKey,
		message_id = answer.messageId,
		appraise = value,
		query = answer.query,
		answer = answer.textContent,
		from = answer.from
	})
	self:notifyChanged()
end

function AIChatSession:onAppraiseResult(success, response)
	local pending = self.pendingAppraise

	if not pending then
		return
	end

	self.pendingAppraise = nil

	if success and response.Code == 0 then
		pending.answer.appraise = pending.value
	else
		pg.global.ui.tips:showTextTip(pg.getGameString("FAILED"))
	end

	self:notifyChanged()
end

function AIChatSession:requestDislikeOptions()
	if self.dislikeOptions ~= nil or self.dislikeOptionsPending or not pg.me then
		return
	end

	self.dislikeOptionsPending = true

	pg.me:serverMsg("RPC_CS_ElfinDislikeOptions", HelpCenterParamsUtils.getLanguageTag())
end

function AIChatSession:onDislikeOptionsResult(success, response)
	self.dislikeOptionsPending = false

	if success and response and response.Code == 0 then
		local options = response.Data or response.data

		if type(options) ~= "table" then
			options = {}
		end

		self.dislikeOptions = {}

		for _, item in ipairs(options) do
			local key = item.Key or item.key
			local desc = item.Desc or item.desc

			if not string.isNilOrEmpty(key) and not string.isNilOrEmpty(desc) then
				self.dislikeOptions[#self.dislikeOptions + 1] = {
					key = key,
					desc = desc
				}
			end
		end
	end

	self:notifyChanged()
end

function AIChatSession:dislike(answer, reasonKey, reasonRemark)
	if not self:isCurrent(answer.trackKey) or not answer.needAppraise or answer.feedbackSubmitted or self.pendingDislike or string.isNilOrEmpty(reasonKey) then
		return false
	end

	self.pendingDislike = {
		answer = answer,
		reasonKey = reasonKey,
		deadline = Time.getTickSecond() + REQUEST_TIMEOUT
	}

	pg.me:serverMsg("RPC_CS_ElfinDislike", {
		track_key = answer.trackKey,
		message_id = answer.messageId,
		reason_key = reasonKey,
		reason_remark = reasonRemark or ""
	})
	self:notifyChanged()

	return true
end

function AIChatSession:onDislikeResult(success, response)
	local pending = self.pendingDislike

	if not pending then
		return
	end

	self.pendingDislike = nil

	if success and response and response.Code == 0 then
		pending.answer.feedbackSubmitted = true
	else
		pg.global.ui.tips:showTextTip(pg.getGameString("FAILED"))
	end

	self:notifyChanged()
end

function AIChatSession:tick()
	local now = Time.getTickSecond()

	if self.pending and now >= self.pending.deadline then
		local answer = self.pending.answer

		self.pending = nil

		self:finishAnswer(answer, false)
	end

	if self.pendingAppraise and now >= self.pendingAppraise.deadline then
		self.pendingAppraise = nil

		self:notifyChanged()
	end

	if self.pendingDislike and now >= self.pendingDislike.deadline then
		self.pendingDislike = nil

		self:notifyChanged()
	end
end

return AIChatSession
