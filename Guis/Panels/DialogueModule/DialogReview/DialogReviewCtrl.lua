-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\DialogueModule\\DialogReview\\DialogReviewCtrl.lua

local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientUtils = require("Utils.ClientUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local LuaMsgUtils = require("Utils.LuaMsgUtils")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local PuppetData = require("Data.puppet_data")
local NpcDialogueData = require("Data.npc_dialogue_data")
local TimerManager = require("Core.Timer.TimerManager")
local CallbackHandler = require("Core.Common.CallbackHandler")
local DialogReviewCtrl = Class.LightClass("DialogReviewCtrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local HotkeyConst = require("Const.HotkeyConst")
local DialogueConst = require("Const.DialogueConst")
local AudioConst = require("Const.AudioConst")
local MIN_AUDIO_DURATION = 0.01
local ToBool = ToBool

function DialogReviewCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	local logs = self:getHandledDialogReviewLogs(info)

	self.logs = logs

	self.view.contentList:SetList(logs)
	self.view.contentList:GoToIndex(-1, true)
	self:refreshConsoleBarState()
	LuaUIUtils.setCommonConsoleBarList(self.view.consoleBarUWidget.transform, {
		right = {
			{
				path = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickMove,
				label = pg.getGameString("CONSOLE_BAR_SCROLL_VIEW")
			},
			{
				path = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast,
				label = pg.getGameString("CONSOLE_BAR_EXIT")
			}
		}
	})

	self.timerDic = {}
end

function DialogReviewCtrl:addListener()
	local function closeFunc()
		self:close()
	end

	self.view.returnBtn.luaClick = closeFunc

	function self.view.contentList.luaRenderItem(button, index, data)
		self:setItemData(button, index, data)
	end

	self:bindHotKeyPerform("Common/ClosePanelCommon", closeFunc, self.view.returnBtn.gameObject, "Common/ClosePanelCommon")

	local function playFunc()
		return self:playSound()
	end

	local southKey = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth

	self:bindHotKeyPerform(southKey, playFunc, self.view.gameObject, southKey)
	self:bindGamepadScrollUList(self.view.contentList, nil, true)
end

function DialogReviewCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
end

function DialogReviewCtrl:onDestroy()
	if self.timerDic then
		for _, id in pairs(self.timerDic) do
			self:killTimer(id)
		end

		self.timerDic = {}
	end

	self:stopVoice()
	UICtrl.onDestroy(self)
end

function DialogReviewCtrl:onShow()
	UICtrl.onShow(self)
end

function DialogReviewCtrl:close()
	if self.view.blurUWidget then
		self.view.blurUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end

	UICtrl.close(self)
end

function DialogReviewCtrl:getHandledDialogReviewLogs(info)
	if not info then
		return
	end

	local ret = {}
	local lastSpeaker = "invalidDefault"
	local curSpeaker

	for _, data in ipairs(info) do
		local isChoice = data.isChoice
		local dialogId = data.dialogId
		local dialogIndex = data.dialogIndex or 1
		local dialogText, npcId
		local isNpc = false
		local isNarration = false

		if isChoice then
			dialogText = LuaUIUtils.getReplacedDialogueText(data.branchText)
		else
			dialogText = LuaUIUtils.getReplacedDialogueText(NpcDialogueData[dialogId][dialogIndex].chat)
			npcId = NpcDialogueData[dialogId][dialogIndex].npcId
			isNpc = npcId == nil or npcId ~= 0
		end

		if isNpc then
			if NpcDialogueData[dialogId][dialogIndex].npcName then
				curSpeaker = LuaUIUtils.getReplacedDialogueText(NpcDialogueData[dialogId][dialogIndex].npcName) or pg.getGameString("DIALOGUE_NARRATION")
			elseif data.chatType == DialogueConst.ChatType.BLACK_SCREEN then
				isNarration = true
			else
				local npcData = PuppetData[npcId]

				if npcData then
					curSpeaker = LuaUIUtils.getReplacedDialogueText(npcData.name)
				else
					curSpeaker = pg.getGameString("DIALOGUE_NARRATION")
				end
			end
		elseif dialogId and NpcDialogueData[dialogId][dialogIndex].npcName then
			curSpeaker = LuaUIUtils.getReplacedDialogueText(NpcDialogueData[dialogId][dialogIndex].npcName) or pg.getGameString("DIALOGUE_NARRATION")
		elseif data.chatType == DialogueConst.ChatType.BLACK_SCREEN then
			isNarration = true
		else
			curSpeaker = pg.getGameString("ME")
		end

		local curSplitPos = curSpeaker and string.find(curSpeaker, "<localizationIdTag")
		local lastSplitPos = lastSpeaker and string.find(lastSpeaker, "<localizationIdTag")
		local checkSameSpeaker = curSpeaker == lastSpeaker

		if curSplitPos and lastSplitPos and curSplitPos > 0 and lastSplitPos > 0 then
			checkSameSpeaker = string.sub(curSpeaker, 1, curSplitPos - 1) == string.sub(lastSpeaker, 1, lastSplitPos - 1)
		end

		local itemData

		if isNarration then
			lastSpeaker = nil
			itemData = {
				needTitle = true,
				speakerName = pg.getGameString("DIALOGUE_NARRATION"),
				text = dialogText,
				isNpc = isNpc
			}
		elseif not checkSameSpeaker then
			lastSpeaker = curSpeaker
			itemData = {
				needTitle = true,
				speakerName = lastSpeaker,
				text = dialogText,
				isNpc = isNpc
			}
		else
			itemData = {
				speakerName = lastSpeaker,
				text = dialogText,
				isNpc = isNpc
			}
		end

		itemData.audioName = data.audioName

		table.insert(ret, itemData)
	end

	return ret
end

function DialogReviewCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function DialogReviewCtrl:refreshConsoleBarState()
	if not pg.game.input:isUsingGamepad() then
		return
	end

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("UI_DialogReview_Scroll", true)
end

function DialogReviewCtrl:setItemData(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local nameText = objectReference:GetRefValue("nameText")
	local sentenceText = objectReference:GetRefValue("sentenceText")
	local btnUWidget = objectReference:GetRefValue("btnUWidget")

	ClientTextUtils.setText(nameText, data.speakerName or "")
	ClientTextUtils.setText(sentenceText, data.text)

	local isNpc = data.isNpc and 1 or 0
	local hideName = data.needTitle and 0 or 1
	local audioName = data.audioName

	button:TryChangePage("Role", isNpc)
	button:TryChangePage("HideName", hideName)
	btnUWidget:TryChangePage("State", self.playingIndex == index and 1 or 0)

	if audioName then
		button:TryChangePage("Type", 1)

		function btnUWidget.luaClick()
			return self:onPlayVoice(button, index)
		end
	else
		button:TryChangePage("Type", 0)

		btnUWidget.luaClick = nil
	end
end

function DialogReviewCtrl:playSound()
	local navMgr = pg.global.navMgr
	local focused = navMgr and navMgr.CurrentFocusedUContent

	if not focused then
		return false
	end

	local contentList = self.view.contentList
	local item = focused:GetComponent("UButton")
	local transform = focused.transform

	while not item and transform.parent do
		transform = transform.parent
		item = transform:GetComponent("UButton")
	end

	if not item then
		return false
	end

	local index = contentList:GetChildIndex(item)

	if index < 0 then
		return false
	end

	local log = self.logs[index + 1]

	if not log or string.isNilOrEmpty(log.audioName) then
		return false
	end

	return self:onPlayVoice(item, index)
end

function DialogReviewCtrl:onPlayVoice(item, index)
	local log = self.logs[index + 1]
	local audioName = log and log.audioName

	if string.isNilOrEmpty(audioName) then
		return false
	end

	local audioDuration = pg.game.audio.mgrInst.soundFactory:GetDuration(audioName) or 0

	if audioDuration < MIN_AUDIO_DURATION then
		return false
	end

	if self.playingIndex == index then
		self:stopVoice()

		return true
	end

	local objectReference = item:GetComponent("ObjectReference")
	local btnUWidget = objectReference:GetRefValue("btnUWidget")

	self:stopVoice()

	self.playingIndex = index
	self.playingAudioName = audioName
	self.playingUWidget = btnUWidget
	self.playingToken = (self.playingToken or 0) + 1

	local token = self.playingToken

	btnUWidget:TryChangePage("State", 1)

	self.timerDic[token] = self:startTimer(function()
		self.timerDic[token] = nil

		if self.playingToken == token then
			self:stopVoice()
		end
	end, audioDuration, false)

	pg.game.audio:playEvent(audioName, nil, AudioConst.AkCallbackType.AK_EndOfEvent)

	return true
end

function DialogReviewCtrl:stopVoice()
	local timerId = self.timerDic[self.playingToken]

	if timerId then
		self.timerDic[self.playingToken] = nil

		self:killTimer(timerId)
	end

	if pg.game.communication:getPlayingVoice() then
		pg.game.communication:stopDialogVoice(0)
	end

	self.playingToken = (self.playingToken or 0) + 1

	if self.playingAudioName then
		pg.game.audio:stopEvent(self.playingAudioName)

		self.playingAudioName = nil
	end

	self.playingIndex = nil

	if self.playingUWidget then
		self.playingUWidget:TryChangePage("State", 0)

		self.playingUWidget = nil
	end
end

return DialogReviewCtrl
