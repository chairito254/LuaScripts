-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\LDWheel\\LDWheelCtrl.lua

local CallbackHandler = require("Core.Common.CallbackHandler")
local Class = require("Core.Framework.Class")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local EventConst = require("Common.Const.EventConst")
local MessageName = require("Const.MessageName")
local HotkeyConst = require("Const.HotkeyConst")
local UICtrl = require("Guis.UICtrl")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local AudioConst = require("Const.AudioConst")
local HudActionRegistry = require("Guis.Panels.HudV2.HudActionRegistry")
local LDWheelCtrl = Class.LightClass("LDWheelCtrl", UICtrl)

LDWheelCtrl.messages = {
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.SPEECH_ROOM_STATE_CHANGE] = {
		"refreshAll",
		true
	}
}

local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local HUD_HIDE_REASON = "LDWheel"

local function clearArray(array)
	for index = #array, 1, -1 do
		array[index] = nil
	end
end

local INNER_ACTION_PATHS = {
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftShoulder,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightShoulder,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftTrigger,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightTrigger
}
local OUTER_ACTION_PATHS = {
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest
}
local BLOCKED_ACTION_PATHS = {
	"Hud/OpenChat",
	"Hud/OpenEmotion",
	"Hud/GamepadOpenEmoticon",
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLB,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRB,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadB,
	"Hud/OpenBag",
	"Hud/OpenHandBook",
	"Hud/OpenInformation",
	"Hud/OpenMap",
	"Hud/OpenMission",
	"Hud/OpenPet",
	"Hud/QuickPhoto",
	"Hud/OpenMusic",
	"Hud/GamepadZoomIn",
	"Hud/GamepadZoomOut"
}

function LDWheelCtrl:ctor()
	UICtrl.ctor(self)

	self.isOpen = false
	self.pendingOpen = false
	self.outerSlots = {}
	self.innerSlots = {}
	self.slots = {}
	self.bigRoundVisible = false
	self.slotBindings = {}
	self.performanceChangedHandler = nil
	self.hudHidden = false
end

function LDWheelCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function LDWheelCtrl:addListener()
	self:bindPerformanceEvent()
	self:bindCloseButton()
end

function LDWheelCtrl:onShow()
	self:refreshAll()
end

function LDWheelCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if not self:setWheelOpen(true) then
		self:close()
	end
end

function LDWheelCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function LDWheelCtrl:bindPerformanceEvent()
	if not pg.me or not pg.me.eventEmitter then
		return
	end

	self.performanceChangedHandler = CallbackHandler(self, "onMusicianPerformanceChanged")

	pg.me.eventEmitter:addEventListener(EventConst.MUSICIAN_PERFORMANCE_INFO_CHANGED, self.performanceChangedHandler)
end

function LDWheelCtrl:bindCloseButton()
	if not self.view.btnCloseUButton then
		return
	end

	function self.view.btnCloseUButton.luaClick()
		self:closeWheel()
	end

	local objectReference = self.view.btnCloseUButton:GetComponent("ObjectReference")
	local closeHotKeyContent = objectReference and objectReference:GetRefValue("keyHotKeyContent")

	if closeHotKeyContent then
		closeHotKeyContent:SetHotKeyPaths(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast)
	end
end

function LDWheelCtrl:isPlayerEligible()
	if not pg.game.input:isUsingGamepad() then
		return false
	end

	local hudV2 = pg.global.ui.hudV2
	local layout = hudV2 and hudV2:getCurrentGamepadLayout()
	local bottomGamepad = layout and layout.bottomGamepad

	return bottomGamepad ~= nil and bottomGamepad:isWheelMode()
end

function LDWheelCtrl:refreshAll()
	local previousBigRoundVisible = self.bigRoundVisible
	local entries = self:getHudActionEntries()

	self.innerSlots = self:buildInnerSlots(entries)

	self:refreshSlots(self.innerSlots, self.view.innerButtons)

	self.outerSlots = self:buildOuterSlots(entries)

	self:refreshSlots(self.outerSlots, self.view.outerButtons)

	self.bigRoundVisible = self:countAvailableSlots(self.outerSlots) > 0

	self:setRoundVisible(self.view.roundSmallUWidget, true)
	self:setRoundVisible(self.view.roundBigUWidget, self.bigRoundVisible)

	local shouldRebind = self.isOpen == true and #self.slotBindings > 0 and previousBigRoundVisible ~= self.bigRoundVisible

	if shouldRebind then
		self:releasePressedSlots()
		self:bindSlotInput()
	end
end

function LDWheelCtrl:getHudActionEntries()
	local hudV2 = pg.global.ui.hudV2
	local layout = hudV2 and hudV2:getCurrentGamepadLayout()

	if layout and layout.getHudActionEntries then
		return layout:getHudActionEntries()
	end

	return EMPTY_TABLE
end

function LDWheelCtrl:findHudActionEntry(entries, actionId)
	for _, action in ipairs(entries) do
		if action.id == actionId then
			return action
		end
	end
end

function LDWheelCtrl:createActionSlot(actionPath, action, slot)
	slot = slot or {}
	slot.actionPath = actionPath
	slot.available = action and action.available == true or false
	slot.iconUrl = action and action.iconUrl
	slot.execute = action and action.execute

	return slot
end

function LDWheelCtrl:buildInnerSlots(entries)
	local slots = self.innerSlots

	slots[1] = self:createActionSlot(INNER_ACTION_PATHS[2], self:findHudActionEntry(entries, HudActionRegistry.ACTION_ID.EMOTION), slots[1])
	slots[2] = self:createActionSlot(INNER_ACTION_PATHS[4], self:findHudActionEntry(entries, HudActionRegistry.ACTION_ID.VOICE), slots[2])
	slots[3] = self:createActionSlot(INNER_ACTION_PATHS[3], nil, slots[3])
	slots[4] = self:createActionSlot(INNER_ACTION_PATHS[1], self:findHudActionEntry(entries, HudActionRegistry.ACTION_ID.CHAT), slots[4])

	return slots
end

function LDWheelCtrl:buildOuterSlots(entries)
	local slots = self.outerSlots
	local hudV2 = pg.global.ui.hudV2
	local configuredOuterSlots = hudV2 and hudV2.musicWheelOuterSlots

	slots[1] = self:createActionSlot(OUTER_ACTION_PATHS[1], self:findHudActionEntry(entries, HudActionRegistry.ACTION_ID.MUSIC), slots[1])

	for index = 2, 4 do
		local configured = configuredOuterSlots and configuredOuterSlots[index]

		slots[index] = self:createActionSlot(OUTER_ACTION_PATHS[index], configured, slots[index])
	end

	return slots
end

function LDWheelCtrl:refreshSlots(slots, buttons)
	buttons = buttons or EMPTY_TABLE

	for index = 1, 4 do
		local slot = slots[index]
		local button = buttons[index]

		if button then
			slot.button = button

			self:refreshSlot(button, slot)
		end
	end
end

function LDWheelCtrl:refreshSlot(button, slot)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference and objectReference:GetRefValue("iconUImage")
	local keyHotKeyContent = objectReference and objectReference:GetRefValue("keyHotKeyContent")

	if iconUImage and slot.iconUrl then
		iconUImage.url = slot.iconUrl
	end

	if keyHotKeyContent then
		keyHotKeyContent:SetHotKeyPaths(slot.actionPath or "")
	end

	if slot.execute then
		slot.clickHandler = slot.clickHandler or function()
			slot.execute(self)
		end
		button.luaClick = slot.clickHandler
	else
		button.luaClick = nil
	end

	button.interactable = slot.available == true
	button.visualInteractable = slot.available == true

	button:TryChangePage("Empty", slot.available and 1 or 0)
end

function LDWheelCtrl:setSlotButtonPage(slot, page)
	if not slot.button or page == nil then
		return
	end

	slot.button:TryChangePage("button", page)
end

function LDWheelCtrl:setRoundVisible(roundWidget, visible)
	if not roundWidget then
		return
	end

	roundWidget.gameObject:SetActiveEx(visible == true)
end

function LDWheelCtrl:countAvailableSlots(slots)
	local count = 0

	for _, slot in ipairs(slots) do
		if slot.available == true then
			count = count + 1
		end
	end

	return count
end

function LDWheelCtrl:openWheel()
	if not self:isPlayerEligible() then
		return false
	end

	if self:checkUIOpen() and self.view and not self.view.widget.isClosing then
		return self:setWheelOpen(true)
	end

	self.pendingOpen = true

	self:open()

	return true
end

function LDWheelCtrl:closeWheel()
	local wasOpen = self:isOpenState()

	self:setWheelOpen(false)

	if self:checkUIOpen() then
		self:close()
	end

	return wasOpen
end

function LDWheelCtrl:setWheelOpen(isOpen)
	if isOpen == true then
		if self.isOpen then
			return self.isOpen
		end

		if not self:isPlayerEligible() then
			self.pendingOpen = false

			return false
		end

		if not self.view then
			return false
		end

		self.pendingOpen = false
		self.isOpen = true

		self:refreshAll()
		self:bindSlotInput()
		self:disableBlockedActions()
		self:show()
		self:hideHud()
		pg.game.audio:triggerEvent(AudioConst.EVENT_GAMEPAD_MENU_OPEN)

		return true
	end

	local wasOpen = self.isOpen == true or self.pendingOpen == true

	if not wasOpen then
		return false
	end

	self.pendingOpen = false
	self.isOpen = false

	self:releasePressedSlots()
	self:unbindSlotInput()
	self:enableBlockedActions()
	self:restoreHud()
	self:hide()

	return wasOpen
end

function LDWheelCtrl:hideHud()
	self.hudHidden = true

	local hudV2 = pg.global.ui.hudV2

	if hudV2 then
		hudV2:setUIHide(HUD_HIDE_REASON, true)

		if hudV2.view and hudV2.view.rootComponent then
			hudV2.view.rootComponent:TryChangePage("ExplorePop", 1)
		end
	end

	pg.global.ui.interact:hide()
	pg.global.ui.tips:hideAllAreasWithFlag(TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen)
end

function LDWheelCtrl:restoreHud()
	if not self.hudHidden then
		return
	end

	self.hudHidden = false

	local hudV2 = pg.global.ui.hudV2

	if hudV2 then
		hudV2:setUIHide(HUD_HIDE_REASON, false)

		if hudV2.view and hudV2.view.rootComponent then
			hudV2.view.rootComponent:TryChangePage("ExplorePop", 0)
		end
	end

	pg.global.ui.interact:show()
	pg.global.ui.tips:showAllAreasWithFlag(TipAreaConst.UITipAreaFlag.AreaFlag_FullScreen)
end

function LDWheelCtrl:disableBlockedActions()
	local blockFlag = HotkeyConst.INPUT_BLOCK_FLAG.Musician

	for _, actionPath in ipairs(BLOCKED_ACTION_PATHS) do
		pg.game.input:disableInputAction(actionPath, blockFlag)
	end
end

function LDWheelCtrl:enableBlockedActions()
	local blockFlag = HotkeyConst.INPUT_BLOCK_FLAG.Musician

	for _, actionPath in ipairs(BLOCKED_ACTION_PATHS) do
		pg.game.input:enableInputAction(actionPath, blockFlag)
	end
end

function LDWheelCtrl:isOpenState()
	return self.isOpen == true or self.pendingOpen == true
end

function LDWheelCtrl:bindSlotInput()
	self:unbindSlotInput()
	self:bindCloseInput()

	local slots = self.slots

	clearArray(slots)

	for _, slot in ipairs(self.innerSlots) do
		slots[#slots + 1] = slot
	end

	for _, slot in ipairs(self.outerSlots) do
		slots[#slots + 1] = slot
	end

	for index, slot in ipairs(slots) do
		local shouldBind = index <= 4 or self.bigRoundVisible

		if slot.actionPath and slot.button and shouldBind then
			local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "MusicWheelSlot" .. index)

			binding.actionPath = slot.actionPath
			binding.enabled = true
			binding.isVirtual = true
			binding.priority = 60000
			slot.inputTrigger = slot.inputTrigger or function(inputInfo)
				if inputInfo.phase == "Performed" then
					self:onSlotPress(slot)
				elseif inputInfo.phase == "Canceled" then
					self:onSlotRelease(slot)
				end

				return true
			end
			binding.luaTrigger = slot.inputTrigger
			self.slotBindings[#self.slotBindings + 1] = binding
		end
	end
end

function LDWheelCtrl:bindCloseInput()
	local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "MusicWheelClose")

	binding.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast
	binding.enabled = true
	binding.isVirtual = true
	binding.priority = 60001
	self.closeInputTrigger = self.closeInputTrigger or function(inputInfo)
		if inputInfo.phase == "Canceled" then
			self:closeWheel()
		end

		return true
	end
	binding.luaTrigger = self.closeInputTrigger
	self.closeBinding = binding
end

function LDWheelCtrl:unbindSlotInput()
	for _, binding in ipairs(self.slotBindings) do
		binding.luaTrigger = nil
		binding.enabled = false
	end

	clearArray(self.slotBindings)

	if self.closeBinding then
		self.closeBinding.luaTrigger = nil
		self.closeBinding.enabled = false
		self.closeBinding = nil
	end
end

function LDWheelCtrl:onSlotPress(slot)
	local canPress = self.isOpen and slot.button ~= nil and slot.available == true and slot.pressed ~= true

	if canPress ~= true then
		return
	end

	slot.pressed = true

	slot.button:TryOnPressSimulate()
	self:setSlotButtonPage(slot, 6)
end

function LDWheelCtrl:onSlotRelease(slot)
	if slot.pressed ~= true then
		return
	end

	slot.pressed = false

	local clicked = self.isOpen and slot.available == true and slot.execute ~= nil and slot.button:TryOnClickSimpleSimulate()

	slot.button:TryOnReleaseSimulate()
	self:setSlotButtonPage(slot, 0)

	if clicked then
		self:closeWheel()
	end
end

function LDWheelCtrl:releasePressedSlots()
	for _, slot in ipairs(self.slots or EMPTY_TABLE) do
		if slot.pressed == true then
			slot.pressed = false

			if slot.button then
				slot.button:TryOnReleaseSimulate()
				self:setSlotButtonPage(slot, 0)
			end
		end
	end
end

function LDWheelCtrl:onInputDeviceChanged()
	if not pg.game.input:isUsingGamepad() then
		self:closeWheel()
	end
end

function LDWheelCtrl:onMusicianPerformanceChanged()
	self:refreshAll()
end

function LDWheelCtrl:onDestroy()
	self:setWheelOpen(false)

	if self.view and self.view.btnCloseUButton then
		self.view.btnCloseUButton.luaClick = nil
	end

	if pg.me and pg.me.eventEmitter and self.performanceChangedHandler then
		pg.me.eventEmitter:removeEventListener(EventConst.MUSICIAN_PERFORMANCE_INFO_CHANGED, self.performanceChangedHandler)
	end

	self.performanceChangedHandler = nil

	UICtrl.onDestroy(self)
end

return LDWheelCtrl
