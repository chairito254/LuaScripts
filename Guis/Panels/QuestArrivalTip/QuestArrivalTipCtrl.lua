-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestArrivalTip\\QuestArrivalTipCtrl.lua

local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local ClientTextUtils = require("Utils.ClientTextUtils")
local UIConst = require("Const.UIConst")
local Utils = require("Common.Utils.Utils")
local Const = require("Common.Const.Const")
local QuestArrivalTipCtrl = Class.LightClass("QuestArrivalTipCtrl", UICtrl)
local ArrivalTipData = require("Data.quest_arrival_tip_data")
local NpcDialogueData = require("Data.npc_dialogue_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local DialogueUtils = require("Utils.DialogueUtils")

function QuestArrivalTipCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function QuestArrivalTipCtrl:addListener()
	function self.view.nextUButton.luaClick()
		self.view.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
		self:dismiss()
	end
end

function QuestArrivalTipCtrl:onShow()
	return
end

function QuestArrivalTipCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:showPanel(info)
end

function QuestArrivalTipCtrl:showPanel(info)
	local data, setting

	if info.dialogueId == nil then
		data = ArrivalTipData[tonumber(info[1])]

		self:addCustomListener(false)
	else
		data = {
			duration = info.duration,
			position = info.position or {
				0,
				0
			}
		}
		setting = {
			dialogueId = info.dialogueId,
			matchAudioDuration = info.matchAudioDuration,
			audioName = info.audioName,
			fromCenter = info.fromCenter
		}

		self:addCustomListener(true)
	end

	self:setData(data, setting)
end

function QuestArrivalTipCtrl:setData(data, setting)
	if not data then
		return
	end

	self:clearUpdateTimer()
	self:stopDialogueVoice()

	local xOffset, yOffset = data.position[1] or 0, data.position[2] or 0

	if setting ~= nil and setting.fromCenter == true then
		xOffset = xOffset + 0.5
		yOffset = yOffset + 0.5
	end

	local countDown = data.duration or 60

	if setting and setting.matchAudioDuration == true then
		local audioName = self:__getDialogueAudioName(setting)

		countDown = DialogueUtils.getAudioDuration(setting.dialogueId, 1, audioName, countDown)
	end

	self.updateTimer = self:startTimer(function()
		countDown = countDown - 1

		if countDown < 0 then
			self.view.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
			self:dismiss()
		end
	end, 1, true)

	local rootCanvasRt = pg.global.uiMgr.uiRootCanvasRt
	local canvasRect = rootCanvasRt.rect
	local canvasPos = Vector3(canvasRect.xMin + xOffset * canvasRect.width, canvasRect.yMin + yOffset * canvasRect.height, 0)
	local widgetTransform = self.view.widgetUWidget.transform

	widgetTransform.localPosition = widgetTransform.parent:InverseTransformPoint(rootCanvasRt:TransformPoint(canvasPos))

	if setting ~= nil and setting.dialogueId ~= nil then
		local dialogInfos = NpcDialogueData[setting.dialogueId]
		local dialogInfo = dialogInfos and dialogInfos[1]

		if dialogInfo == nil then
			return
		end

		local dialogText = dialogInfo.chat
		local localizationText = LuaUIUtils.getReplacedDialogueText(dialogText)

		ClientTextUtils.setText(self.view.textUBaseText, LuaUIUtils.convertTimeAutoChangeText(localizationText))
		self:playDialogueVoice(setting)
	else
		ClientTextUtils.setText(self.view.textUBaseText, pg.getLocalizationText(data.desc))
	end
end

function QuestArrivalTipCtrl:onHide()
	return
end

function QuestArrivalTipCtrl:__getDialogueAudioName(setting)
	if setting.audioName ~= nil and setting.audioName ~= "" then
		return setting.audioName
	end

	return DialogueUtils.getAudioName(setting.dialogueId, 1)
end

function QuestArrivalTipCtrl:playDialogueVoice(setting)
	local audioName = self:__getDialogueAudioName(setting)

	if audioName ~= nil and audioName ~= "" then
		self.curDialogVoice = audioName

		pg.game.audio:playEvent(audioName)
	end
end

function QuestArrivalTipCtrl:stopDialogueVoice()
	if self.curDialogVoice ~= nil then
		pg.game.audio:stopEvent(self.curDialogVoice, nil, 0.2)

		self.curDialogVoice = nil
	end
end

function QuestArrivalTipCtrl:clearUpdateTimer()
	if self.updateTimer then
		self:killTimer(self.updateTimer)

		self.updateTimer = nil
	end
end

function QuestArrivalTipCtrl:checkCanOpen()
	return pg.me and pg.me.authority == Const.AUTHORITY_MASTER
end

function QuestArrivalTipCtrl:checkFadeOutHud()
	return false
end

function QuestArrivalTipCtrl:onDestroy()
	self:clearUpdateTimer()
	self:stopDialogueVoice()
	UICtrl.onDestroy(self)
end

function QuestArrivalTipCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function QuestArrivalTipCtrl:addCommonQuitListener()
	return
end

function QuestArrivalTipCtrl:addCustomListener(inDialogueGraph)
	local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
	local interactBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "QuestArrivalTip")

	interactBind.isVirtual = true
	interactBind.priority = -1

	if inDialogueGraph then
		self.view.nextUButton:SetActive(true)
		LuaUIUtils.setUIVisible(self.view.nextUButton, true)

		interactBind.actionPath = "Hud/InteractSouth"
	else
		self.view.nextUButton:SetActive(false)
		LuaUIUtils.setUIVisible(self.view.nextUButton, false)

		interactBind.actionPath = "Common/ClosePanelCommon"
	end

	function interactBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self.view.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
			self:dismiss()

			return false
		end
	end

	if inDialogueGraph then
		local dialogueNextBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "QuestArrivalTipDialogueNext")

		dialogueNextBind.isVirtual = true
		dialogueNextBind.priority = -1
		dialogueNextBind.actionPath = "Hud/DialogueNext"

		function dialogueNextBind.luaTrigger(inputInfo)
			if inputInfo.phase == "Performed" and inDialogueGraph then
				self.view.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
				self:dismiss()

				return false
			end
		end
	end
end

return QuestArrivalTipCtrl
