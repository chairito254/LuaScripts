-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\HudBottomGamepadComponent.lua

local Class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local HotkeyConst = require("Const.HotkeyConst")
local UIComponent = require("Guis.Helper.UIComponent")
local HudActionRegistry = require("Guis.Panels.HudV2.HudActionRegistry")
local HudBottomGamepadComponent = Class.LightClass("HudBottomGamepadComponent", UIComponent)

HudBottomGamepadComponent.messages = {
	[MessageName.SYNC_TEAM_INFO] = {
		"onStateChanged",
		true
	},
	[MessageName.TEAM_ENTER_DUNGEON] = {
		"onStateChanged",
		true
	},
	[MessageName.SPEECH_ROOM_STATE_CHANGE] = {
		"onStateChanged",
		true
	},
	[MessageName.SPEECH_ROOM_MEMBER_STATE_CHANGE] = {
		"onStateChanged",
		true
	},
	[MessageName.SPEECH_ROOM_MEMBER_ENTER] = {
		"onStateChanged",
		true
	}
}

function HudBottomGamepadComponent:onCtor()
	self.visibleEntries = {}
	self.visibleEntryPool = {
		{},
		{},
		{},
		{}
	}
	self.visibleEntryCount = 0
	self.wheelMode = false
end

function HudBottomGamepadComponent:initView()
	self:refresh()
end

function HudBottomGamepadComponent:onStateChanged()
	self:refresh()
end

function HudBottomGamepadComponent:getLayout()
	return self.ctrl
end

function HudBottomGamepadComponent:getMusicButton()
	local layout = self:getLayout()
	local ctrl = layout and layout.ctrl
	local musicianComponent = ctrl and ctrl.musicianComponent

	return musicianComponent and musicianComponent:getMusicButton()
end

function HudBottomGamepadComponent:isButtonVisible(button)
	return button ~= nil and button.gameObject ~= nil and button.gameObject.activeInHierarchy
end

function HudBottomGamepadComponent:setConsoleState(expanded, hasEntry)
	local isMobile = pg.global.ui:runPlatformByMobile()

	if isMobile then
		return
	end

	local layout = self:getLayout()
	local state = expanded and 1 or 0
	local xyState = hasEntry and 1 or 0
	local uWidget = layout and layout.uWidget

	if not uWidget then
		return
	end

	uWidget:TryChangePage("MusicConsoleBg", state)
	uWidget:TryChangePage("MusicXY", xyState)
end

function HudBottomGamepadComponent:setFunctionHotKeyVisible(visible)
	local layout = self:getLayout()
	local hotKeyContent = layout and layout.keyFunctionHotKeyContent

	if not hotKeyContent then
		return
	end

	if visible then
		hotKeyContent:SetHotKeyCompositePaths({
			HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightShoulder,
			HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth
		})
	else
		hotKeyContent:SetHotKeyPaths("")
	end
end

function HudBottomGamepadComponent:appendVisibleEntry(button, actionId)
	if not self:isButtonVisible(button) then
		return
	end

	local entryCount = self.visibleEntryCount + 1
	local entry = self.visibleEntryPool[entryCount]

	entry.button = button
	entry.actionId = actionId
	self.visibleEntries[entryCount] = entry
	self.visibleEntryCount = entryCount
end

function HudBottomGamepadComponent:collectVisibleEntries()
	local layout = self:getLayout()
	local entries = self.visibleEntries

	for index = 1, self.visibleEntryCount do
		entries[index] = nil
	end

	self.visibleEntryCount = 0

	local actionEntries = layout and layout.getHudActionEntries and layout:getHudActionEntries()

	if actionEntries then
		for _, action in ipairs(actionEntries) do
			if action.available == true then
				self:appendVisibleEntry(action.button, action.id)
			end
		end

		return entries
	end

	local chatButton = layout and layout.btnChat
	local emotionButton = layout and layout.btnEmoticonUButton
	local musicButton = self:getMusicButton()
	local voiceButton = layout and layout.btnVoiceUButton

	self:appendVisibleEntry(chatButton, HudActionRegistry.ACTION_ID.CHAT)
	self:appendVisibleEntry(emotionButton, HudActionRegistry.ACTION_ID.EMOTION)
	self:appendVisibleEntry(musicButton, HudActionRegistry.ACTION_ID.MUSIC)
	self:appendVisibleEntry(voiceButton, HudActionRegistry.ACTION_ID.VOICE)

	return entries
end

function HudBottomGamepadComponent:getSingleEntryActionId()
	local onlyOneEntry = self.visibleEntries ~= nil and self.wheelMode == false and self.visibleEntryCount == 1

	if not onlyOneEntry then
		return nil
	end

	local entry = self.visibleEntries[1]

	if not entry or not self:isButtonVisible(entry.button) then
		return nil
	end

	return entry.actionId
end

function HudBottomGamepadComponent:refresh()
	if not pg.game.input:isUsingGamepad() then
		for index = 1, self.visibleEntryCount do
			self.visibleEntries[index] = nil
		end

		self.visibleEntryCount = 0
		self.wheelMode = false

		self:setConsoleState(false)
		self:setFunctionHotKeyVisible(false)

		return
	end

	local entries = self:collectVisibleEntries()

	self.visibleEntries = entries

	local entryCount = self.visibleEntryCount
	local expanded = entryCount > 1

	self.wheelMode = expanded

	self:setConsoleState(expanded, entryCount > 0)
	self:setFunctionHotKeyVisible(entryCount > 0)
end

function HudBottomGamepadComponent:isWheelMode()
	return self.wheelMode == true
end

function HudBottomGamepadComponent:onDestroy()
	self:setConsoleState(false)
	self:setFunctionHotKeyVisible(false)

	self.visibleEntries = nil
	self.visibleEntryPool = nil
	self.visibleEntryCount = nil
	self.wheelMode = nil

	UIComponent.onDestroy(self)
end

return HudBottomGamepadComponent
