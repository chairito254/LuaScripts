-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\VoiceUIComponent.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local MessageName = require("Const.MessageName")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local HotkeyConst = require("Const.HotkeyConst")
local SettingFuncListData = require("Data.setting_func_list_data")
local ClientSettingUtils = require("Utils.ClientSettingUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local Utils = require("Common.Utils.Utils")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local VoiceUIComponent = Class.LightClass("VoiceUIComponent", HudBaseComponent)

VoiceUIComponent.TOOLTIP_PRESS_DURATION = 0.3
VoiceUIComponent.GAMEPAD_SPEECH_PRESS_DURATION = 0.2
VoiceUIComponent.GAMEPAD_SPEECH_JOIN_DURATION = 0.5
VoiceUIComponent.messages = {
	[MessageName.ON_PLAYER_ENTER_SPACE] = {
		"refreshVisible",
		true
	},
	[MessageName.ON_PLAYER_LEAVE_SPACE] = {
		"onPlayerLeaveSpace",
		true
	},
	[MessageName.SPEECH_ROOM_MEMBER_STATE_CHANGE] = {
		"refreshSpeechState",
		true
	},
	[MessageName.SPEECH_ROOM_STATE_CHANGE] = {
		"onSpeechRoomStateChange",
		true
	},
	[MessageName.SYNC_TEAM_INFO] = {
		"refreshVisible",
		true
	},
	[MessageName.TEAM_ENTER_DUNGEON] = {
		"refreshVisible",
		true
	},
	[MessageName.TEAM_SPEECH_SPEAK_TYPE_CHANGE] = {
		"refreshSpeakType",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.SPEECH_ROOM_MEMBER_ENTER] = {
		"onSpeechRoomMemberEnter",
		true
	}
}

function VoiceUIComponent:onCtor(info)
	self.buttonPressStartTime = nil
	self.hotkeyPressStartTime = nil
	self.pushToTalkMicOpened = false
	self.voiceTooltipMoveBlocked = false
	self.isTeamRoom = info.isTeamRoom or false
	self.voiceTooltipButton = info.voiceTooltipButton
end

function VoiceUIComponent:findObjects()
	self.btnVoiceUButton = self.transform:GetComponent("UButton")

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.someoneUWidget = objectReference:GetRefValue("someoneUWidget")

	if not self.isTeamRoom then
		self.btnTipsUSDFText = objectReference:GetRefValue("btnTipsUSDFText")

		if self.btnTipsUSDFText then
			ClientTextUtils.setText(self.btnTipsUSDFText, pg.getGameString("TEAM_VOICE_PAD"))
		end

		local someoneObjectReference = self.someoneUWidget.transform:GetComponent("ObjectReference")

		self.txtSomeoneUSDFText = someoneObjectReference:GetRefValue("txtSomeoneUSDFText")
	end
end

function VoiceUIComponent:getSpeakTypeSettingInfo()
	for _, settingInfo in ipairs(SettingFuncListData) do
		if settingInfo.funcType == ClientConst.SettingFuncType.TeamSpeechSpeakType and ClientUtils.checkIsOpenToCurPlatform(settingInfo) then
			return settingInfo
		end
	end

	error("VoiceUIComponent: teamSpeechSpeakType setting config is missing for current platform")
end

function VoiceUIComponent:renderTooltip(tooltipButton, popup)
	local objectReference = popup:GetComponent("ObjectReference")
	local listUList = objectReference:GetRefValue("listUList")
	local btnQuit = objectReference:GetRefValue("btnQuit")
	local settingInfo = self:getSpeakTypeSettingInfo()
	local optionData = ClientSettingUtils.getOptionsData({
		info = settingInfo
	})

	function listUList.luaRenderItem(button, index, data)
		self:renderVoiceTooltipItem(button, index, data, optionData)
	end

	function listUList.luaClick(_, data)
		ClientSettingUtils.applyPlayerSettingValue(settingInfo.funcType, data.value, settingInfo.funcParam)
		ClientSettingUtils.setLog(settingInfo.funcType, data.value)
		tooltipButton:CloseTooltip()
	end

	listUList:SetList(optionData)

	local txtNameUText = btnQuit:GetComponent("ObjectReference"):GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("QUIT_SPEECH_ROOM"))

	function btnQuit.luaClick()
		pg.me:operateRtcRoomMember(false)
		tooltipButton:CloseTooltip()
	end

	local closeTooltipBind = KeyBindingPro.GetOrAddKeyBindingByName(popup.transform.gameObject, "closeTooltipBind")

	closeTooltipBind.isVirtual = true
	closeTooltipBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.TeamPushTalk

	function closeTooltipBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Checked" then
			return false
		end

		if inputInfo.phase == "Performed" then
			tooltipButton:CloseTooltip()
		end
	end
end

function VoiceUIComponent:renderVoiceTooltipItem(button, index, data, optionData)
	local itemRefs = button.customData

	if not itemRefs then
		local objectReference = button:GetComponent("ObjectReference")

		itemRefs = {
			txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
		}
		button.customData = itemRefs
		button.luaClick = nil
	end

	ClientTextUtils.setText(itemRefs.txtNameUSDFText, data.label)
	button:TryChangePage("Type", data.value)

	button.isSelected = ClientSettingUtils.get_teamSpeechSpeakType(optionData) == index
end

function VoiceUIComponent:setVoiceTooltipMoveBlocked(blocked)
	if self.voiceTooltipMoveBlocked == blocked then
		return
	end

	self.voiceTooltipMoveBlocked = blocked

	pg.game.input:setInputActionEnabled(HotkeyConst.INPUT_MAP_ACTION_KEY.Move, not blocked, HotkeyConst.INPUT_BLOCK_FLAG.VOICE_TOOLTIP)

	if blocked then
		pg.global.inputMgr:SetMoveAxis(0, 0, 0)
	end
end

function VoiceUIComponent:refreshVoiceTooltipMoveBlocked()
	local open = self.btnVoiceUButton and self.btnVoiceUButton.isTooltipOpen or self.voiceTooltipButton and self.voiceTooltipButton.isTooltipOpen

	self:setVoiceTooltipMoveBlocked(open == true and pg.game.input:isUsingGamepad())
end

function VoiceUIComponent:setVoiceTooltipCallbacks(onRender, onPopup)
	for _, button in ipairs({
		self.btnVoiceUButton,
		self.voiceTooltipButton
	}) do
		button.luaRenderTooltip = onRender
		button.luaTooltipPopup = onPopup
	end
end

function VoiceUIComponent:onInputDeviceChanged()
	if not self.isTeamRoom and self.speechInputBind then
		self:bindVoiceHotKey()
		self:refreshGamepadSpeechHint()
	end

	if self.voiceTooltipButton then
		self.voiceTooltipButton:SetActive(self:isInTeamSpeechRoom() and pg.game.input:isUsingGamepad())
	end

	self:refreshVoiceTooltipMoveBlocked()
end

function VoiceUIComponent:initView()
	if not self.isTeamRoom then
		self.racingJoinSpeechBind = KeyBindingPro.GetKeyBindingByName(self.transform.gameObject, "teamSpeechBind")
	end

	self.speechInputBind = KeyBindingPro.GetOrAddKeyBindingByName(self.transform.gameObject, "teamSpeechTalkBind")
	self.speechInputBind.isVirtual = true

	local refs = self.btnVoiceUButton.transform:GetComponent("ObjectReference")

	self.keyHotKeyContent = refs:GetRefValue("keyHotKeyContent")

	self:bindVoiceHotKey()

	self.speechInputBind.enabled = true

	if not self.isTeamRoom then
		self:initGamepadSpeechProgress()
	end

	function self.btnVoiceUButton.luaPress()
		if self:isGamepadSpeechInput() or pg.game.setting:getTeamSpeechFreeTalk() then
			return
		end

		self:onVoiceInputPress(false)
	end

	function self.btnVoiceUButton.luaRelease()
		if self:isGamepadSpeechInput() then
			return
		end

		if not self:isInTeamSpeechRoom() then
			pg.me:operateRtcRoomMember(true)

			return
		end

		if pg.game.setting:getTeamSpeechFreeTalk() then
			self.btnVoiceUButton:OpenTooltip()

			return
		end

		self:onVoiceInputRelease(false)
	end

	self:setVoiceTooltipCallbacks(function(button, popup)
		self:renderTooltip(button, popup)
	end, function()
		self:refreshVoiceTooltipMoveBlocked()
	end)
	self:refreshVisible()
	self:refreshSpeechState()
end

function VoiceUIComponent:isGamepadSpeechInput()
	return not self.isTeamRoom and pg.game.input:isUsingGamepad()
end

function VoiceUIComponent:bindVoiceHotKey()
	local bind = self.speechInputBind
	local gamepad = self:isGamepadSpeechInput()
	local path = gamepad and HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadSelect or HotkeyConst.INPUT_MAP_ACTION_KEY.TeamPushTalk

	if bind.actionPath == path and bind.luaTrigger then
		return
	end

	if bind.luaTrigger then
		bind.luaTrigger = nil

		self:clearVoiceInputState()
	end

	bind.actionPath = path

	if not self.isTeamRoom then
		bind.priority = gamepad and 2 or 0
	end

	local trigger = gamepad and self.onGamepadSpeechTrigger or self.onTeamSpeechTalkTrigger

	function bind.luaTrigger(info)
		return trigger(self, info)
	end

	self.keyHotKeyContent:SetHotKeyPaths(path)
end

function VoiceUIComponent:onTeamSpeechTalkTrigger(info)
	if info.phase == "Checked" then
		return false
	elseif info.phase == "Performed" then
		if not pg.game.setting:getTeamSpeechFreeTalk() then
			self:onVoiceInputPress(true)
		end
	elseif info.phase == "Canceled" then
		if pg.game.setting:getTeamSpeechFreeTalk() then
			if self:isInTeamSpeechRoom() or pg.game.input:isUsingGamepad() then
				self.btnVoiceUButton:OpenTooltip()
			elseif info.inputControl and not info.isPressed then
				self:onVoiceInputPress(true)
			end
		else
			self:onVoiceInputRelease(true)
		end
	end
end

function VoiceUIComponent:initGamepadSpeechProgress()
	LuaUIUtils.waitHotKeyContentObjectReference(self, self.keyHotKeyContent, function(objectReference)
		local container = objectReference:GetRefValue("progressPressContainerUContainer")

		LuaUIUtils.loadGamepadProgress(self, container, function(progress)
			self.gamepadSpeechProgress = progress

			self:refreshGamepadSpeechProgress()
		end, self.canShowGamepadSpeechProgress)
	end)
end

function VoiceUIComponent:canShowGamepadSpeechProgress()
	return self:isGamepadSpeechInput() and not self:isInTeamSpeechRoom() and self:checkUIShow()
end

function VoiceUIComponent:refreshGamepadSpeechProgress()
	LuaUIUtils.refreshGamepadProgress(self)

	local progress = self.gamepadSpeechProgress

	if not progress then
		return
	end

	local show = self:canShowGamepadSpeechProgress()

	progress:SetActive(show)

	if not show or not self.gamepadPressTime then
		progress:ProgressToValue(0, nil, 0)

		return
	end

	local duration = self.GAMEPAD_SPEECH_JOIN_DURATION - self.GAMEPAD_SPEECH_PRESS_DURATION
	local elapsed = Time.getTickSecond() - self.gamepadPressTime - self.GAMEPAD_SPEECH_PRESS_DURATION
	local filled = math.clamp(elapsed, 0, duration)

	progress:ProgressToValue(filled / duration, nil, 0)

	if filled < duration then
		progress:ProgressToValue(1, nil, duration - filled, math.max(-elapsed, 0), CS.DG.Tweening.Ease.Linear)
	end
end

function VoiceUIComponent:refreshGamepadSpeechHint()
	if self.isTeamRoom or not self.keyHotKeyContent then
		return
	end

	local inGamepadRoom = self:isGamepadSpeechInput() and self:isInTeamSpeechRoom()
	local freeTalk = inGamepadRoom and pg.game.setting:getTeamSpeechFreeTalk()

	if self.btnTipsUSDFText then
		self.btnTipsUSDFText:SetActive(inGamepadRoom and not freeTalk and self:checkUIShow())
	end

	if freeTalk then
		self.keyHotKeyContent:SetHotKeyRawText("")
	else
		self.keyHotKeyContent:SetHotKeyPaths(self.speechInputBind.actionPath)
	end

	self:refreshGamepadSpeechProgress()
end

function VoiceUIComponent:onGamepadSpeechTrigger(info)
	if not self:checkUIShow() or not self.gamepadHoldDuration then
		return true
	end

	if info.phase == "Performed" then
		if not self.gamepadPressTime then
			self.gamepadPressTime = Time.getTickSecond()
			self.gamepadHoldTimer = self:startTimer(function()
				self:onGamepadSpeechHold()
			end, self.gamepadHoldDuration)

			self:refreshGamepadSpeechProgress()
		end

		return true
	end

	if info.phase ~= "Canceled" or not self.gamepadPressTime then
		return info.phase == "Canceled"
	end

	local released = info.inputControl ~= nil and not info.isPressed
	local elapsedMs = math.round((Time.getTickSecond() - self.gamepadPressTime) * 1000)
	local short = released and self.gamepadHoldTimer ~= nil and elapsedMs < self.GAMEPAD_SPEECH_PRESS_DURATION * 1000

	if released and self.gamepadHoldTimer and elapsedMs >= self.gamepadHoldDuration * 1000 then
		self:onGamepadSpeechHold()
	end

	self:cancelGamepadSpeechPress()

	return short
end

function VoiceUIComponent:onGamepadSpeechHold()
	self:killTimer(self.gamepadHoldTimer)

	self.gamepadHoldTimer = nil

	if self:isInTeamSpeechRoom() then
		self:onVoiceInputPress(true)
	else
		pg.me:operateRtcRoomMember(true, {
			notifyDenied = true
		})
	end
end

function VoiceUIComponent:cancelGamepadSpeechPress()
	if not self.gamepadPressTime then
		return
	end

	self:killTimer(self.gamepadHoldTimer)

	self.gamepadHoldTimer = nil

	if self.hotkeyPressStartTime then
		self:onVoiceInputRelease(true)
	end

	self.gamepadPressTime = nil

	self:refreshGamepadSpeechProgress()
end

function VoiceUIComponent:isInTeamSpeechRoom()
	return pg.me and pg.me:isInSpeechChannel(pg.me.uid) or false
end

function VoiceUIComponent:isInMultiPlayerTeam()
	return pg.me and pg.me:isInTeam(true) or false
end

function VoiceUIComponent:onVoiceInputPress(isHotkey)
	if not self:isInTeamSpeechRoom() then
		pg.me:operateRtcRoomMember(true)

		return
	end

	if isHotkey then
		if self.hotkeyPressStartTime then
			return
		end

		self.hotkeyPressStartTime = Time.realtimeSinceStartup

		self.btnVoiceUButton:TryChangePage("button", 1)
	else
		if self.buttonPressStartTime then
			return
		end

		self.buttonPressStartTime = Time.realtimeSinceStartup
	end

	if pg.game.setting:getTeamSpeechFreeTalk() then
		return
	end

	self.btnVoiceUButton:TryChangePage("Speak", 1)

	if self.pushToTalkMicOpened then
		return
	end

	self.pushToTalkMicOpened = true

	pg.global.gmeManager:EnableMic(true, true)
end

function VoiceUIComponent:onVoiceInputRelease(isHotkey)
	local pressStartTime

	if isHotkey then
		pressStartTime = self.hotkeyPressStartTime
		self.hotkeyPressStartTime = nil
	else
		pressStartTime = self.buttonPressStartTime
		self.buttonPressStartTime = nil
	end

	if not self.buttonPressStartTime and not self.hotkeyPressStartTime then
		if isHotkey then
			self.btnVoiceUButton:TryChangePage("button", 0)
		end

		self.btnVoiceUButton:TryChangePage("Speak", 0)
		self:stopPushToTalk()
	end

	if pressStartTime and self:isInTeamSpeechRoom() and not self.gamepadPressTime and Time.realtimeSinceStartup - pressStartTime <= self.TOOLTIP_PRESS_DURATION then
		self.btnVoiceUButton:OpenTooltip()
	end
end

function VoiceUIComponent:clearVoiceInputState()
	self:cancelGamepadSpeechPress()

	if self.hotkeyPressStartTime then
		self.btnVoiceUButton:TryChangePage("button", 0)
	end

	self.buttonPressStartTime = nil
	self.hotkeyPressStartTime = nil

	self.btnVoiceUButton:TryChangePage("Speak", 0)
	self:stopPushToTalk()
end

function VoiceUIComponent:stopPushToTalk()
	if not self.pushToTalkMicOpened then
		return
	end

	self.pushToTalkMicOpened = false

	if not pg.game.setting:getTeamSpeechFreeTalk() then
		pg.global.gmeManager:EnableMic(false, true)
	end
end

function VoiceUIComponent:openVoiceTooltip(tooltipButton)
	tooltipButton = tooltipButton or self:getVoiceTooltipButton()

	if not self:canOpenVoiceTooltip(tooltipButton) or not tooltipButton.gameObject.activeInHierarchy then
		return false
	end

	if tooltipButton == self.voiceTooltipButton then
		tooltipButton.PopupTool.popupTemplate = self.btnVoiceUButton.PopupTool.popupTemplate
	end

	tooltipButton:OpenTooltip()

	return true
end

function VoiceUIComponent:getVoiceTooltipButton()
	return self.voiceTooltipButton or self.btnVoiceUButton
end

function VoiceUIComponent:canOpenVoiceTooltip(tooltipButton)
	tooltipButton = tooltipButton or self:getVoiceTooltipButton()

	if not tooltipButton or not self._visible then
		return false
	end

	if tooltipButton == self.voiceTooltipButton then
		return self:isInTeamSpeechRoom()
	end

	return tooltipButton.gameObject.activeInHierarchy and (not pg.game.input:isUsingGamepad() or self.isTeamRoom and tooltipButton ~= self.btnVoiceUButton)
end

function VoiceUIComponent:refreshSpeechState(changedUids)
	if changedUids and pg.me and not table.contains(changedUids, pg.me.uid) then
		return
	end

	local speaking = pg.me and pg.game.speech:checkMemberSpeaking(pg.me.uid)

	self.btnVoiceUButton:TryChangePage("State", speaking and 1 or 0)
end

function VoiceUIComponent:refreshSpeakType()
	local page = 2
	local holdDuration = self.GAMEPAD_SPEECH_JOIN_DURATION

	if self:isInMultiPlayerTeam() and self:isInTeamSpeechRoom() then
		if pg.game.setting:getTeamSpeechFreeTalk() then
			page = 1
			holdDuration = nil
		else
			page = 0
			holdDuration = self.GAMEPAD_SPEECH_PRESS_DURATION
		end
	end

	self.btnVoiceUButton:TryChangePage("Type", page)

	if self.isTeamRoom then
		return
	end

	if self.gamepadHoldDuration ~= holdDuration then
		self:cancelGamepadSpeechPress()

		self.gamepadHoldDuration = holdDuration
	end

	self:refreshGamepadSpeechHint()
end

function VoiceUIComponent:onPlayerLeaveSpace()
	self:cancelGamepadSpeechPress()

	if self.racingJoinSpeechBind then
		self.racingJoinSpeechBind.enabled = false
	end
end

function VoiceUIComponent:refreshRoomVisibility(inSpeechRoom)
	if self.voiceTooltipButton then
		self.voiceTooltipButton:SetActive(inSpeechRoom and pg.game.input:isUsingGamepad())
	end

	local visible = self:isInMultiPlayerTeam() and (not self.isTeamRoom or inSpeechRoom)

	self:refreshSpeakType()

	if self.racingJoinSpeechBind then
		self.racingJoinSpeechBind.enabled = visible and not pg.me.isLeavingSpace and pg.space ~= nil and pg.space:isMultiRacingDungeon()
	end

	if pg.space and Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType) and pg.space.spaceType ~= Const.SPACE_TYPE_WORLD_RACE_MULTI then
		visible = false
	end

	if visible then
		self:show()

		return
	end

	self:clearVoiceInputState()
	self:hide()
end

function VoiceUIComponent:refreshVisible()
	self:refreshRoomVisibility(self:isInTeamSpeechRoom())
end

function VoiceUIComponent:onSpeechRoomStateChange(info)
	self:refreshRoomVisibility(info.inSpeechRoom)
	self:refreshSpeechState()

	if info.inSpeechRoom then
		self:hideSomeoneUWidget()
	end
end

function VoiceUIComponent:hideSomeoneUWidget()
	if self.someoneWidgetTimer then
		self:killTimer(self.someoneWidgetTimer)

		self.someoneWidgetTimer = nil
	end

	self.someoneUWidget:SetActive(false)
end

function VoiceUIComponent:onSpeechRoomMemberEnter()
	if self.isTeamRoom then
		return
	end

	if self.someoneWidgetTimer then
		self:killTimer(self.someoneWidgetTimer)

		self.someoneWidgetTimer = nil
	end

	if self.someoneUWidget.gameObject.activeSelf then
		self.someoneUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	else
		self.someoneUWidget:SetActive(true)
	end

	ClientTextUtils.setText(self.txtSomeoneUSDFText, pg.getGameString("SOMEONE_ENTER_SPEECH_ROOM"))

	self.someoneWidgetTimer = self:startTimer(function()
		self:hideSomeoneUWidget()
	end, 5)
end

function VoiceUIComponent:onShow()
	self:refreshGamepadSpeechHint()
end

function VoiceUIComponent:onHide()
	self:cancelGamepadSpeechPress()

	if self.btnTipsUSDFText then
		self.btnTipsUSDFText:SetActive(false)
	end

	self.btnVoiceUButton:CloseTooltip()

	if self.voiceTooltipButton and self.voiceTooltipButton ~= self.btnVoiceUButton then
		self.voiceTooltipButton:CloseTooltip()
	end

	self:setVoiceTooltipMoveBlocked(false)
end

function VoiceUIComponent:onDestroy()
	if self.racingJoinSpeechBind then
		self.racingJoinSpeechBind.enabled = false
		self.racingJoinSpeechBind = nil
	end

	self:clearVoiceInputState()

	self.speechInputBind.luaTrigger = nil
	self.speechInputBind.enabled = false
	self.gamepadProgressRequests = nil

	self:onHide()

	self.btnVoiceUButton.luaPress = nil
	self.btnVoiceUButton.luaRelease = nil

	self:setVoiceTooltipCallbacks(nil, nil)
	HudBaseComponent.onDestroy(self)
end

return VoiceUIComponent
