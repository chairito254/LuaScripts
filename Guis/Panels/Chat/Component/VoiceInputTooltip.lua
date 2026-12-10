-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Chat\\Component\\VoiceInputTooltip.lua

local Class = require("Core.Framework.Class")
local VoiceInputTooltip = Class.LightClass("VoiceInputTooltip")
local MAX_RECORD_TIME = 30
local activeTooltip

function VoiceInputTooltip:ctor(owner, button, prepareInput)
	self.owner = owner
	self.button = button
	self.prepareInput = prepareInput
	self.requestSeq = 0

	function button.luaClick()
		self:open()
	end

	function button.luaRenderTooltip(_, popup)
		local objectReference = popup:GetComponent("ObjectReference")
		local btnCancelUButton = objectReference:GetRefValue("btnCancelUButton")
		local btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")

		self.btnConfirmUButton = btnConfirmUButton
		btnConfirmUButton.interactable = false

		function btnConfirmUButton.luaClick()
			self:confirm()
		end

		function btnCancelUButton.luaClick()
			self:cancel()
		end
	end

	function button.luaTooltipPopup(_, isOpen)
		if not isOpen then
			self:cancel(false)
		end
	end
end

function VoiceInputTooltip:open()
	if self.button.isTooltipOpen then
		return
	end

	local onText = self.prepareInput()

	if not onText then
		return
	end

	if activeTooltip then
		activeTooltip:cancel()
	end

	self.requestSeq = self.requestSeq + 1

	local requestSeq = self.requestSeq

	self.onText = onText
	self.confirmed = false

	self.button:OpenTooltip()

	if not self.button.isTooltipOpen then
		self:cancel()

		return
	end

	activeTooltip = self
	self.state = "starting"

	pg.game.speech:clearCurLocalAudioFile()
	pg.game.speech:stopPlayAudioFile()

	local languageCode = pg.game.chat:getCurrentGmeLanguageCode()
	local accepted = pg.global.gmeManager:StartStreamingRecording(languageCode, languageCode, function(success)
		if requestSeq ~= self.requestSeq then
			return
		end

		if not success then
			self.state = nil

			self:cancel()

			return
		end

		self.state = "recording"
		self.btnConfirmUButton.interactable = true
		self.recordTimer = self.owner:startTimer(function()
			self.recordTimer = nil

			self:stopRecording()
		end, MAX_RECORD_TIME)
	end)

	if accepted ~= true and requestSeq == self.requestSeq then
		self.state = nil

		self:cancel()
	end
end

function VoiceInputTooltip:clearRecordTimer()
	if self.recordTimer then
		self.owner:killTimer(self.recordTimer)

		self.recordTimer = nil
	end
end

function VoiceInputTooltip:confirm()
	if self.confirmed or not self.state or self.state == "starting" then
		return
	end

	self.confirmed = true
	self.btnConfirmUButton.interactable = false

	if self.state == "ready" then
		self:finishInput()
	elseif self.state == "recording" then
		self:stopRecording()
	end
end

function VoiceInputTooltip:stopRecording()
	if self.state ~= "recording" then
		return
	end

	self:clearRecordTimer()

	self.state = "stopping"

	local requestSeq = self.requestSeq
	local accepted = pg.global.gmeManager:StopStreamingRecording(function(fileID, filePath, fileSize, duration, text, auditResult, code, tooShort)
		if requestSeq ~= self.requestSeq then
			return
		end

		self.state = "ready"

		if tooShort then
			pg.global.showBubbleMessageRaw(pg.getGameString("VOICE_RECORD_AUDIO_TOO_SHORT"))
		end

		if tooShort or not fileID or string.isNilOrEmpty(text) then
			self:cancel()

			return
		end

		self.text = text

		if self.confirmed then
			self:finishInput()
		end
	end)

	if accepted ~= true and requestSeq == self.requestSeq and self.state == "stopping" then
		self:cancel()
	end
end

function VoiceInputTooltip:finishInput()
	local onText, text = self.onText, self.text

	self:cancel()
	onText(text)
end

function VoiceInputTooltip:cancel(closeTooltip)
	self.requestSeq = self.requestSeq + 1

	local state = self.state

	self.state = nil
	self.onText = nil
	self.text = nil
	self.confirmed = false

	self:clearRecordTimer()

	if activeTooltip == self then
		activeTooltip = nil

		if state == "starting" or state == "recording" or state == "stopping" then
			pg.global.gmeManager:CancelRecording()
		end
	end

	self.btnConfirmUButton = nil

	if closeTooltip ~= false then
		self.button:CloseTooltip(true)
	end
end

return VoiceInputTooltip
