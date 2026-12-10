-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\SandboxSwitchBlackScreen\\SandboxSwitchBlackScreenCtrl.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local Time = require("Core.Common.Time")
local DialogueConst = require("Const.DialogueConst")
local DialogueGraphConst = require("Const.DialogueGraphConst")
local SysConfigData = require("Data.sys_config_data")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Utils = require("Common.Utils.Utils")
local DialogueUtils = require("Utils.DialogueUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local NpcDialogueData = require("Data.npc_dialogue_data")
local SandboxSwitchBlackScreenCtrl = Class.LightClass("SandboxSwitchBlackScreenCtrl", UICtrl)
local DEFAULT_MIN_DISPLAY_SECONDS = 1.5
local ANIMATION_EVENTS = {
	[Const.TimeTravel.Now] = {
		inAnimation = "UI_Pb_BlackScreen_TimeTravel_Now_In",
		outAnimation = "UI_Pb_BlackScreen_TimeTravel_Now_Out",
		inEvent = CS.XGUI.EInvokeTime.Custom1,
		outEvent = CS.XGUI.EInvokeTime.Custom2
	},
	[Const.TimeTravel.Past] = {
		inAnimation = "UI_Pb_BlackScreen_TimeTravel_Past_In",
		outAnimation = "UI_Pb_BlackScreen_TimeTravel_Past_Out",
		inEvent = CS.XGUI.EInvokeTime.Custom3,
		outEvent = CS.XGUI.EInvokeTime.Custom4
	}
}

function SandboxSwitchBlackScreenCtrl:getDialogueConst()
	return DialogueConst
end

function SandboxSwitchBlackScreenCtrl:getDialogueGraphConst()
	return DialogueGraphConst
end

function SandboxSwitchBlackScreenCtrl:getDialogueUtils()
	return DialogueUtils
end

function SandboxSwitchBlackScreenCtrl:getLuaUIUtils()
	return LuaUIUtils
end

function SandboxSwitchBlackScreenCtrl:getNpcDialogueData()
	return NpcDialogueData
end

function SandboxSwitchBlackScreenCtrl:_containsId(ids, id)
	if not Utils.isTable(ids) then
		return false
	end

	for _, value in ipairs(ids) do
		if value == id then
			return true
		end
	end

	return false
end

SandboxSwitchBlackScreenCtrl.messages = {
	[MessageName.SANDBOX_READY] = {
		"onTargetSandboxReady",
		false
	},
	[MessageName.DIALOGUE_GRAPH_PLAYBACK_STATE_CHANGE] = {
		"onPlaybackStateChange",
		false
	}
}

function SandboxSwitchBlackScreenCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:_notifyClosed()
	self:_clearDialoguePlayback()

	self._assetSwitchRequestId = info and info.assetSwitchRequestId
	self._onCovered = info and info.onCovered
	self._onClosed = info and info.onClosed
	self._isTransactionValid = info and info.isTransactionValid
	self._externalReady = false
	self._coveredNotified = false
	self._closedNotified = false

	if self._assetSwitchRequestId and self._isTransactionValid and not self._isTransactionValid() then
		self:forceFinishAssetSwitch(self._assetSwitchRequestId)

		return
	end

	self._animationGeneration = (self._animationGeneration or 0) + 1

	local animationGeneration = self._animationGeneration

	if self.minDisplayTimer then
		self:killTimer(self.minDisplayTimer)

		self.minDisplayTimer = nil
	end

	self.minDisplayElapsed = false
	self.inAnimationFinished = false
	self.outAnimationStarted = false

	local requestedType = info and info.timeTravelType or Const.TimeTravel.Now

	self.timeTravelType = ANIMATION_EVENTS[requestedType] and requestedType or Const.TimeTravel.Now

	self:hideCommonHud()

	self._isDialogueMode = info ~= nil and info.isDialogueGraph == true and self._assetSwitchRequestId == nil

	if self._isDialogueMode == true then
		self:_openDialogue(info)

		if self._isOpen and self._animationGeneration == animationGeneration then
			self:playInAnimation(animationGeneration)
		end

		return
	end

	local textConfigKey = self.timeTravelType == Const.TimeTravel.Past and "SANDBOX_SWITCH_BLACK_SCREEN_PAST" or "SANDBOX_SWITCH_BLACK_SCREEN_NOW"

	ClientTextUtils.setText(self.view and self.view.text, pg.getGameString(textConfigKey))

	local cachedTargetReady = info ~= nil and self.readySandboxOpenInfo == info and (info.toSandboxIds and self:_containsId(info.toSandboxIds, self.readySandboxId) or info.toSandboxIds == nil and info.toSandboxId ~= nil and self.readySandboxId == info.toSandboxId)

	self.targetReady = info ~= nil and info.targetReady == true or cachedTargetReady
	self.readySandboxId = nil
	self.readySandboxOpenInfo = nil
	self.minDisplayTimer = self:startTimer(function()
		self:onMinDisplayElapsed()
	end, self:getMinDisplaySeconds())

	if self._isOpen and self._animationGeneration == animationGeneration then
		self:playInAnimation(animationGeneration)
	end

	self:tryCloseWhenReady()
end

function SandboxSwitchBlackScreenCtrl:addListener()
	if self.view.btnNextUButton then
		function self.view.btnNextUButton.luaClick()
			self:onClickNextBtn()
		end
	end
end

function SandboxSwitchBlackScreenCtrl:hideCommonHud()
	if self._hiddenHudCtrl then
		return
	end

	local ui = pg.global.ui
	local hud = ui.hudV2

	if hud and ui:checkUIShow(UIConst.UI_ID_HUD_V2) then
		self._hiddenHudCtrl = hud

		ui:hide(UIConst.UI_ID_HUD_V2)
	end
end

function SandboxSwitchBlackScreenCtrl:restoreCommonHud()
	local hud = self._hiddenHudCtrl

	self._hiddenHudCtrl = nil

	local ui = pg.global.ui

	if hud and ui.hudV2 == hud and hud:checkUIOpen() then
		ui:show(UIConst.UI_ID_HUD_V2)
	end
end

function SandboxSwitchBlackScreenCtrl:playInAnimation(animationGeneration)
	if self._isDialogueMode == true then
		self:_playDialogueAnimation(true, function()
			if self._isOpen ~= true or self._animationGeneration ~= animationGeneration then
				return
			end

			self.inAnimationFinished = true

			self:_startDialoguePlayback()
			self:tryCloseWhenReady()
		end)

		return
	end

	local widget = self.view and (self.view.rootWidget or self.view.widget)
	local events = ANIMATION_EVENTS[self.timeTravelType]

	if not widget or not events or not widget:CheckHasEvent(events.inEvent) then
		self.inAnimationFinished = true

		self:_notifyCovered()
		self:tryCloseWhenReady()

		return
	end

	widget:InvokeCallbackWithCallback(events.inEvent, function()
		if not self._isOpen or self._animationGeneration ~= animationGeneration then
			return
		end

		self.inAnimationFinished = true

		self:_notifyCovered()
		self:tryCloseWhenReady()
	end)
end

function SandboxSwitchBlackScreenCtrl:getMinDisplaySeconds()
	local seconds = SysConfigData.sandboxSwitchBlackScreenMinDisplayTime

	if type(seconds) == "number" and seconds > 0 and seconds < math.huge then
		return seconds
	end

	return DEFAULT_MIN_DISPLAY_SECONDS
end

function SandboxSwitchBlackScreenCtrl:onTargetSandboxReady(body)
	if not self._isOpen or not body or not body.sandboxId then
		return
	end

	local openInfo = self._openInfo
	local isTarget = openInfo and (openInfo.toSandboxIds and self:_containsId(openInfo.toSandboxIds, body.sandboxId) or openInfo.toSandboxIds == nil and openInfo.toSandboxId == body.sandboxId)

	if not isTarget then
		return
	end

	self.readySandboxId = body.sandboxId
	self.readySandboxOpenInfo = self._openInfo
	self.targetReady = true

	self:tryCloseWhenReady()
end

function SandboxSwitchBlackScreenCtrl:onMinDisplayElapsed()
	self.minDisplayTimer = nil
	self.minDisplayElapsed = true

	self:tryCloseWhenReady()
end

function SandboxSwitchBlackScreenCtrl:tryCloseWhenReady()
	self:tryStartOutAnimation()
end

function SandboxSwitchBlackScreenCtrl:tryStartOutAnimation()
	if self._isDialogueMode == true then
		if self._isOpen ~= true or self.outAnimationStarted == true or self.inAnimationFinished ~= true or self._dialogueCloseRequested ~= true then
			return
		end

		self.outAnimationStarted = true

		self:_playDialogueAnimation(false, function()
			self:restoreCommonHud()
			self:closeScreen()
		end)

		return
	end

	if not self._isOpen or self.outAnimationStarted or not self.inAnimationFinished or not self.targetReady or not self.minDisplayElapsed or self._assetSwitchRequestId and not self._externalReady then
		return
	end

	self.outAnimationStarted = true

	local animationGeneration = self._animationGeneration
	local widget = self.view and (self.view.rootWidget or self.view.widget)
	local events = ANIMATION_EVENTS[self.timeTravelType]

	if not widget or not events or not widget:CheckHasEvent(events.outEvent) then
		self:restoreCommonHud()

		if self._assetSwitchRequestId then
			self:closeImmediately()
		else
			self:close()
		end

		return
	end

	widget:InvokeCallbackWithCallback(events.outEvent, function()
		if self._isOpen and self._animationGeneration == animationGeneration then
			self:restoreCommonHud()

			if self._assetSwitchRequestId then
				self:closeImmediately()
			else
				self:close()
			end
		end
	end)
end

function SandboxSwitchBlackScreenCtrl:_getPositiveSeconds(value, fallback)
	if type(value) == "number" and value > 0 and value < math.huge then
		return value
	end

	return fallback
end

function SandboxSwitchBlackScreenCtrl:_openDialogue(info)
	self.isInDialogueGraph = true
	self.isDurationScreen = info.id ~= nil
	self.cmd = info.cmd
	self._closeCb = self._closeCb or info.callback
	self._dialogueId = info.id or 0
	self._dialogues = Utils.deepCopyTable(NpcDialogueData[self._dialogueId]) or {}
	self._dialogueTexts = {}
	self._dialogueIndex = 0
	self._dialogueInterval = self:_getPositiveSeconds(info.intervalTime, 2)
	self._dialogueDuration = self:_getPositiveSeconds(info.duration, 0)
	self._dialogueSkipUntil = Time.realtimeSinceStartup + self:_getPositiveSeconds(info.skipTime, 0)
	self._dialoguePlayType = info.playType == 1 and 1 or 0
	self._dialogueNeedClose = info.needClose ~= false
	self._dialogueAutoClose = info.autoCloseByConfig ~= false
	self._dialogueMatchAudioDuration = info.matchAudioDuration ~= false
	self._dialogueAudioName = info.audioName
	self._dialogueStartCloseCb = info.startCloseCb
	self._dialogueInTime = info.blendTime
	self._dialogueOutTime = info.blendTime

	if info.blendTime == nil then
		self._dialogueInTime = (info.inOrNot == 1 or info.inOrNot == true) and self:_getPositiveSeconds(info.inTime or 0.5, 0) or 0
		self._dialogueOutTime = (info.outOrNot == 1 or info.outOrNot == true) and self:_getPositiveSeconds(info.outTime or 0.5, 0) or 0
	end

	self._dialoguePlaybackStarted = false
	self._dialogueReadyToAdvance = false
	self._dialogueFinished = false
	self._dialogueDurationElapsed = false
	self._dialogueCloseRequested = false
	self.targetReady = true
	self.minDisplayElapsed = true

	local firstDialogue = self._dialogues[1]
	local firstText = firstDialogue ~= nil and firstDialogue.plainText or nil

	if type(firstText) ~= "string" then
		firstText = firstDialogue ~= nil and firstDialogue.chat and LuaUIUtils.getReplacedDialogueText(firstDialogue.chat) or ""
	end

	ClientTextUtils.setText(self.view and self.view.text, firstText)
	self:_bindDialogueInput()
end

function SandboxSwitchBlackScreenCtrl:_playDialogueAnimation(isIn, callback)
	local generation = self._animationGeneration
	local completed = false

	local function onFinished()
		if completed == true then
			return
		end

		completed = true

		if self._isOpen == true and self._animationGeneration == generation then
			callback()
		end
	end

	local widget = self.view and (self.view.rootWidget or self.view.widget)
	local events = ANIMATION_EVENTS[self.timeTravelType]

	if widget == nil or events == nil then
		onFinished()

		return
	end

	local event = isIn == true and events.inEvent or events.outEvent
	local clipName = isIn == true and events.inAnimation or events.outAnimation
	local seconds = isIn == true and self._dialogueInTime or self._dialogueOutTime
	local animation = self.view.timeTravelAnimation
	local state = animation and animation:get_Item(clipName)
	local clip = state and state.clip
	local clipLength = clip and clip.length or 0
	local timeScale = pg.game.globalTimeScale

	local function finishInstantly()
		if clipLength > 0 then
			animation:Stop()
			UIUtils.SampleAnimation(animation, clipLength, clipName)
		else
			widget:InvokeCallback(event, true)
		end

		onFinished()
	end

	if self:_getPositiveSeconds(seconds, 0) == 0 or timeScale == 0 or self.cmd ~= nil and self.cmd:isSkipping() == true or clipLength <= 0 then
		finishInstantly()

		return
	end

	state.time = 0

	local speed = clipLength * timeScale / seconds

	if UIUtils.PlayAnimation(animation, clipName, onFinished, speed) ~= true then
		finishInstantly()
	end
end

function SandboxSwitchBlackScreenCtrl:_bindDialogueInput()
	local function onInput(inputInfo)
		if self._isOpen ~= true or self._isDialogueMode ~= true or inputInfo.phase == "Checked" then
			return false
		end

		if inputInfo.phase == "Performed" then
			self:onClickNextBtn()
		end

		return true
	end

	local bindings = {
		{
			"yellowSandDialogueNext",
			"Hud/DialogueNext"
		},
		{
			"yellowSandDialogueInteract",
			"Hud/Interact"
		},
		{
			"yellowSandDialogueConfirm",
			"Common/GamepadConfirm"
		}
	}
	local keyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
	local gameObject = self.view.gameObject
	local nextBindings = {}

	for _, binding in ipairs(bindings) do
		local keyBinding = keyBindingPro.GetOrAddKeyBindingByName(gameObject, binding[1])

		keyBinding.actionPath = binding[2]
		keyBinding.isVirtual = true
		keyBinding.priority = 999
		keyBinding.luaTrigger = onInput
		keyBinding.enabled = true
		nextBindings[#nextBindings + 1] = keyBinding
	end

	self._dialogueNextBindings = nextBindings
end

function SandboxSwitchBlackScreenCtrl:canAutoPlay()
	if self.cmd == nil then
		return true
	end

	local communication = pg.game.communication

	return self.cmd:isAutoPlaying() == true or communication ~= nil and communication:isDialogueUnbreakable() == true
end

function SandboxSwitchBlackScreenCtrl:onPlaybackStateChange(state)
	if self._isDialogueMode ~= true or self._isOpen ~= true or self._dialogueCloseRequested == true then
		return
	end

	if state == DialogueGraphConst.PLAYBACK_STATE.SKIPPING then
		self:startCloseScreen(0)

		return
	end

	if self:canAutoPlay() == true and self._dialogueReadyToAdvance == true and self._dialogueFinished ~= true then
		self:_showNextDialogue()
	end

	self:_tryFinishDialogue()
end

function SandboxSwitchBlackScreenCtrl:_getDialogueAudioName(index)
	if index == 1 and type(self._dialogueAudioName) == "string" and self._dialogueAudioName ~= "" then
		return self._dialogueAudioName
	end

	return DialogueUtils.getAudioName(self._dialogueId, index)
end

function SandboxSwitchBlackScreenCtrl:_getDialogueInterval(index)
	local interval = self._dialogueInterval

	if self._dialogueMatchAudioDuration == true then
		local audioName = self:_getDialogueAudioName(index)

		if type(audioName) == "string" and audioName ~= "" then
			local audioDuration = DialogueUtils.getAudioDuration(self._dialogueId, index, audioName)

			interval = math.max(interval, self:_getPositiveSeconds(audioDuration, 0))
		end
	end

	return interval
end

function SandboxSwitchBlackScreenCtrl:_playDialogueVoice(index)
	local communication = pg.game.communication

	if communication == nil then
		return
	end

	local systemDriven = communication:isInDialogue() == true and communication.curDialogueId == self._dialogueId

	if systemDriven == true and index == 1 then
		self._dialogueVoice = communication.curDialogVoice

		return
	end

	if systemDriven ~= true and communication:isInDialogue() == true then
		return
	end

	self:_stopDialogueVoice()

	local voice = self:_getDialogueAudioName(index)

	if type(voice) ~= "string" or voice == "" then
		return
	end

	local dialogue = self._dialogues[index]

	self._dialogueVoice = voice

	communication:playDialogVoice(voice, dialogue ~= nil and dialogue.npcId == 0)
end

function SandboxSwitchBlackScreenCtrl:_stopDialogueVoice()
	local communication = pg.game.communication

	if communication ~= nil and self._dialogueVoice ~= nil and communication.curDialogVoice == self._dialogueVoice then
		communication:stopDialogVoice()
	end

	self._dialogueVoice = nil
end

function SandboxSwitchBlackScreenCtrl:_startDialoguePlayback()
	if self._dialoguePlaybackStarted == true or self._dialogueCloseRequested == true then
		return
	end

	if self.cmd ~= nil and self.cmd:isSkipping() == true then
		self:startCloseScreen(0)

		return
	end

	self._dialoguePlaybackStarted = true

	local generation = self._animationGeneration
	local duration = self._dialogueDuration

	if next(self._dialogues) == nil then
		self._dialogueFinished = true
		duration = self:_getPositiveSeconds(duration, self:getMinDisplaySeconds())

		local audioName = self:_getDialogueAudioName(1)

		if self._dialogueMatchAudioDuration == true and type(audioName) == "string" and audioName ~= "" then
			duration = math.max(duration, self:_getDialogueInterval(1))
		end

		self:_playDialogueVoice(1)
	else
		self:_showNextDialogue()
	end

	self._dialogueDurationElapsed = duration <= 0

	if duration > 0 then
		self._dialogueDurationTimer = self:startScaleTimer(function()
			if self._animationGeneration ~= generation or self._isOpen ~= true then
				return
			end

			self._dialogueDurationTimer = nil
			self._dialogueDurationElapsed = true

			self:_tryFinishDialogue()
		end, duration, false)
	end

	local lockSeconds = self._dialogueSkipUntil - Time.realtimeSinceStartup

	if lockSeconds > 0 then
		self._dialogueLockTimer = self:startTimer(function()
			if self._animationGeneration ~= generation or self._isOpen ~= true then
				return
			end

			self._dialogueLockTimer = nil
			self._dialogueSkipUntil = nil

			self:_tryFinishDialogue()
		end, lockSeconds, false)
	end

	self:_tryFinishDialogue()
end

function SandboxSwitchBlackScreenCtrl:_showNextDialogue()
	if self._isDialogueMode ~= true or self._isOpen ~= true or self._dialogueCloseRequested == true then
		return
	end

	if self._dialogueTimer ~= nil then
		self:killScaleTimer(self._dialogueTimer)

		self._dialogueTimer = nil
	end

	self._dialogueReadyToAdvance = false
	self._dialogueIndex = self._dialogueIndex + 1

	local dialogue = self._dialogues[self._dialogueIndex]

	if dialogue == nil then
		self._dialogueFinished = true

		self:_tryFinishDialogue()

		return
	end

	local texts = self._dialogueTexts

	if self._dialoguePlayType == DialogueConst.PlayMode.TURN or #texts >= DialogueConst.DEFAULT_SCREEN_TURN_COUNT then
		texts = {}
		self._dialogueTexts = texts
	end

	local text = dialogue.plainText

	if type(text) ~= "string" then
		text = dialogue.chat and LuaUIUtils.getReplacedDialogueText(dialogue.chat) or ""
	end

	texts[#texts + 1] = text

	ClientTextUtils.setText(self.view and self.view.text, table.concat(texts, "\n"))
	self:_playDialogueVoice(self._dialogueIndex)

	local generation = self._animationGeneration
	local dialogueIndex = self._dialogueIndex

	self._dialogueTimer = self:startScaleTimer(function()
		if self._animationGeneration ~= generation or self._isOpen ~= true or self._dialogueIndex ~= dialogueIndex or self._dialogueCloseRequested == true then
			return
		end

		self._dialogueTimer = nil
		self._dialogueReadyToAdvance = true

		if self._dialogueIndex >= #self._dialogues then
			self._dialogueFinished = true

			self:_tryFinishDialogue()
		elseif self:canAutoPlay() == true then
			self:_showNextDialogue()
		end
	end, self:_getDialogueInterval(self._dialogueIndex), false)
end

function SandboxSwitchBlackScreenCtrl:_tryFinishDialogue()
	if self._isDialogueMode ~= true or self._isOpen ~= true or self._dialogueFinished ~= true or self._dialogueDurationElapsed ~= true or self._dialogueAutoClose ~= true or self._dialogueNeedClose ~= true or self:isInLockTime() == true or self:canAutoPlay() ~= true then
		return
	end

	self:startCloseScreen()
end

function SandboxSwitchBlackScreenCtrl:isInLockTime()
	return self._dialogueSkipUntil ~= nil and Time.realtimeSinceStartup < self._dialogueSkipUntil
end

function SandboxSwitchBlackScreenCtrl:isShowFinished()
	return self._dialogueFinished == true
end

function SandboxSwitchBlackScreenCtrl:onClickNextBtn()
	if self._isDialogueMode ~= true or self._isOpen ~= true or self.inAnimationFinished ~= true or self._dialogueCloseRequested == true or self:isInLockTime() == true then
		return
	end

	if self._dialogueIndex >= #self._dialogues then
		if self._dialogueNeedClose == true then
			self:startCloseScreen()
		end

		return
	end

	self:_showNextDialogue()
end

function SandboxSwitchBlackScreenCtrl:startCloseScreen(blendOutTime)
	if self._isDialogueMode ~= true or self._isOpen ~= true or self._dialogueCloseRequested == true then
		return
	end

	self._dialogueCloseRequested = true

	if blendOutTime ~= nil then
		self._dialogueOutTime = blendOutTime
	end

	if blendOutTime == 0 and self.inAnimationFinished ~= true then
		self._animationGeneration = self._animationGeneration + 1

		if self.view.timeTravelAnimation ~= nil then
			self.view.timeTravelAnimation:Stop()
		end

		self.inAnimationFinished = true
	end

	self:_killDialogueTimers()
	self:_stopDialogueVoice()

	local generation = self._animationGeneration
	local callback = self._dialogueStartCloseCb

	self._dialogueStartCloseCb = nil

	if callback ~= nil then
		callback()
	end

	if self._animationGeneration == generation then
		self:tryStartOutAnimation()
	end
end

function SandboxSwitchBlackScreenCtrl:closeScreen()
	self:closeImmediately()
end

function SandboxSwitchBlackScreenCtrl:isInDialogueGraphSystem()
	return self.isInDialogueGraph == true
end

function SandboxSwitchBlackScreenCtrl:isDialogueGraphScreen()
	return self.isDurationScreen == true
end

function SandboxSwitchBlackScreenCtrl:_killDialogueTimers()
	if self._dialogueTimer ~= nil then
		self:killScaleTimer(self._dialogueTimer)

		self._dialogueTimer = nil
	end

	if self._dialogueDurationTimer ~= nil then
		self:killScaleTimer(self._dialogueDurationTimer)

		self._dialogueDurationTimer = nil
	end

	if self._dialogueLockTimer ~= nil then
		self:killTimer(self._dialogueLockTimer)

		self._dialogueLockTimer = nil
	end
end

function SandboxSwitchBlackScreenCtrl:_clearDialoguePlayback()
	self:_killDialogueTimers()
	self:_stopDialogueVoice()

	for _, binding in ipairs(self._dialogueNextBindings or {}) do
		binding.enabled = false
		binding.luaTrigger = nil
	end

	self._dialogueNextBindings = nil

	if self._isDialogueMode == true and self.view and self.view.timeTravelAnimation then
		self.view.timeTravelAnimation:Stop()
	end

	self._isDialogueMode = false
	self.isInDialogueGraph = false
	self.isDurationScreen = false
	self.cmd = nil
	self._dialogues = nil
	self._dialogueTexts = nil
	self._dialogueStartCloseCb = nil
	self._dialogueSkipUntil = nil
end

function SandboxSwitchBlackScreenCtrl:_notifyCovered()
	if not self._assetSwitchRequestId or self._coveredNotified then
		return
	end

	if self._isTransactionValid and not self._isTransactionValid() then
		return
	end

	self._coveredNotified = true

	if self._onCovered then
		self._onCovered(self._assetSwitchRequestId)
	end
end

function SandboxSwitchBlackScreenCtrl:_notifyClosed()
	if not self._assetSwitchRequestId or self._closedNotified then
		return
	end

	self._closedNotified = true

	local callback = self._onClosed

	self._onClosed = nil

	if callback then
		callback(self._assetSwitchRequestId)
	end
end

function SandboxSwitchBlackScreenCtrl:setAssetSwitchReady(requestId)
	if self._assetSwitchRequestId ~= requestId then
		return
	end

	self._externalReady = true
	self.targetReady = true

	self:tryStartOutAnimation()
end

function SandboxSwitchBlackScreenCtrl:forceFinishAssetSwitch(requestId)
	if self._assetSwitchRequestId ~= requestId then
		return
	end

	self._animationGeneration = (self._animationGeneration or 0) + 1

	self:closeImmediately()
end

function SandboxSwitchBlackScreenCtrl:onDestroy()
	self:restoreCommonHud()
	self:_notifyClosed()
	self:_clearDialoguePlayback()

	self._onCovered = nil
	self._onClosed = nil
	self._isTransactionValid = nil
	self._assetSwitchRequestId = nil
	self._animationGeneration = (self._animationGeneration or 0) + 1

	if self.minDisplayTimer then
		self:killTimer(self.minDisplayTimer)

		self.minDisplayTimer = nil
	end

	self.minDisplayElapsed = nil
	self.readySandboxId = nil
	self.readySandboxOpenInfo = nil
	self.targetReady = nil
	self.timeTravelType = nil
	self.inAnimationFinished = nil
	self.outAnimationStarted = nil

	UICtrl.onDestroy(self)
end

return SandboxSwitchBlackScreenCtrl
