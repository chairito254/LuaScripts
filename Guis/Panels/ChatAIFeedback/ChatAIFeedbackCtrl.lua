-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ChatAIFeedback\\ChatAIFeedbackCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local MessageName = require("Const.MessageName")
local VoiceInputTooltip = require("Guis.Panels.Chat.Component.VoiceInputTooltip")
local ChatAIFeedbackCtrl = Class.LightClass("ChatAIFeedbackCtrl", UICtrl)
local REMARK_MAX_LENGTH = 50

ChatAIFeedbackCtrl.messages = {
	[MessageName.AI_CHAT_UPDATE] = {
		"onAIChatUpdate",
		true
	}
}

function ChatAIFeedbackCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if self.voiceInputTooltip then
		self.voiceInputTooltip:cancel()
	end

	self.answer = info and info.answer
	self.session = pg.game.chat.aiChat
	self.selectedReasonKey = nil
	self.selectedReasonIndex = nil
end

function ChatAIFeedbackCtrl:_getOptions()
	return self.session and self.session.dislikeOptions or {}
end

function ChatAIFeedbackCtrl:_getRemark()
	return self.view.inputFieldUTMPInputField.text or ""
end

function ChatAIFeedbackCtrl:_refreshInputLimit(text)
	local value = text or ""
	local length = value ~= "" and string.utf8len(value) or 0

	if length > REMARK_MAX_LENGTH then
		value = string.utf8sub(value, 1, REMARK_MAX_LENGTH)
		self.view.inputFieldUTMPInputField.text = value
		length = REMARK_MAX_LENGTH
	end

	self.view:refreshInputLimit(length, REMARK_MAX_LENGTH)
end

function ChatAIFeedbackCtrl:_refreshList()
	self.view.listUList:SetList(self:_getOptions())

	if self.selectedReasonIndex then
		self.view.listUList:SelectItem(self.selectedReasonIndex - 1, false)
	end

	self:tryFocusFirstReasonOnce()
end

function ChatAIFeedbackCtrl:tryFocusFirstReasonOnce()
	if self.reasonFocusDone or not pg.game.input:isUsingGamepad() then
		return
	end

	local ok, btn = self.view.listUList:TryGetChildAt(0)

	if not ok or IsNil(btn) then
		return
	end

	self.reasonFocusDone = true

	self.view.listUList:SetNavGroupDefaultItemInThis(btn)
	pg.global.navMgr:FocusItem(btn)
end

function ChatAIFeedbackCtrl:_selectReason(index, data)
	self.selectedReasonIndex = index + 1
	self.selectedReasonKey = data.key

	self.view.listUList:SelectItem(index, false)
	self.view.listUList:RefreshList()
end

function ChatAIFeedbackCtrl:_submit()
	if not self.answer or string.isNilOrEmpty(self.selectedReasonKey) then
		return
	end

	if self.session:dislike(self.answer, self.selectedReasonKey, self:_getRemark()) then
		self:close()
	end
end

function ChatAIFeedbackCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:close()
	end

	function self.view.btnCancelUButton.luaClick()
		self:close()
	end

	function self.view.btnConfirmUButton.luaClick()
		self:_submit()
	end

	self.voiceInputTooltip = VoiceInputTooltip.new(self, self.view.btnVoiceUButton, function()
		local session, answer = self.session, self.answer

		if not answer or not session:isCurrent(answer.trackKey) then
			return
		end

		return function(text)
			if self.answer ~= answer or not session:isCurrent(answer.trackKey) then
				return
			end

			self.view.inputFieldUTMPInputField.text = string.utf8sub(text, 1, REMARK_MAX_LENGTH)

			self:_refreshInputLimit(self.view.inputFieldUTMPInputField.text)
		end
	end)

	self.view.inputFieldUTMPInputField:SetCharacterLimit(REMARK_MAX_LENGTH, false)

	function self.view.inputFieldUTMPInputField.luaValueChanged(text)
		self:_refreshInputLimit(text)
	end

	self.view.listUList.groupType = CS.XGUI.EGroupType.Radio
	self.view.listUList.cancelSupport = false

	function self.view.listUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
		local btnAllSelectedUButton = objectReference:GetRefValue("btnAllSelectedUButton")

		ClientTextUtils.setText(txtNameUSDFText, data.desc)

		local selected = self.selectedReasonKey == data.key

		btnAllSelectedUButton.isSelected = selected

		local function selectReason()
			self:_selectReason(index, data)
		end

		button.luaClick = selectReason
		btnAllSelectedUButton.luaClick = selectReason
	end
end

function ChatAIFeedbackCtrl:onShow()
	self.view.inputFieldUTMPInputField.text = ""

	self:_refreshInputLimit("")
	self:_refreshList()
	self.session:requestDislikeOptions()
end

function ChatAIFeedbackCtrl:onAIChatUpdate()
	if self.view and self.session and self.session.dislikeOptions then
		self:_refreshList()
	end
end

function ChatAIFeedbackCtrl:close()
	if self.voiceInputTooltip then
		self.voiceInputTooltip:cancel()
	end

	UICtrl.close(self)
end

function ChatAIFeedbackCtrl:onHide()
	if self.voiceInputTooltip then
		self.voiceInputTooltip:cancel()
	end

	UICtrl.onHide(self)
end

function ChatAIFeedbackCtrl:onDestroy()
	if self.voiceInputTooltip then
		self.voiceInputTooltip:cancel()

		self.voiceInputTooltip = nil
	end

	self.answer = nil
	self.session = nil
	self.selectedReasonKey = nil
	self.selectedReasonIndex = nil

	UICtrl.onDestroy(self)
end

return ChatAIFeedbackCtrl
