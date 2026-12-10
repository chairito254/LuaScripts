-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ChatAIFeedback\\ChatAIFeedbackView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ChatAIFeedbackView = Class.LightClass("ChatAIFeedbackView", UIView)

function ChatAIFeedbackView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.scrollRectUScrollRect = objectReference:GetRefValue("scrollRectUScrollRect")
	self.btnCancelUButton = objectReference:GetRefValue("btnCancelUButton")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")

	local scrollRectObjectReference = self.scrollRectUScrollRect.content.transform:GetComponent("ObjectReference")

	self.listUList = scrollRectObjectReference:GetRefValue("listUList")
	self.inputFieldUTMPInputField = scrollRectObjectReference:GetRefValue("inputFieldUTMPInputField")
	self.btnVoiceUButton = scrollRectObjectReference:GetRefValue("btnVoiceUButton")
	self.textLimitUSDFText = scrollRectObjectReference:GetRefValue("textLimitUSDFText")
end

function ChatAIFeedbackView:registerObjects()
	return
end

function ChatAIFeedbackView:initView()
	local objectReference = self.btnConfirmUButton:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("CHAT_AI_FEEDBACK_SUBMIT"))
	ClientTextUtils.setText(self.inputFieldUTMPInputField.placeHolder, pg.getGameString("CHAT_AI_FEEDBACK_PLACEHOLDER"))
	ClientTextUtils.setText(self.txtTitleUSDFText, pg.getGameString("CHAT_AI_FEEDBACK_TITLE"))
end

function ChatAIFeedbackView:refreshInputLimit(currentLen, maxLen)
	ClientTextUtils.setText(self.textLimitUSDFText, string.format("%d/%d", currentLen, maxLen))
end

return ChatAIFeedbackView
