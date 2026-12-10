-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\Component\\MusicianPerformanceComponent.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local cmsgpack = require("cmsgpack")
local Time = require("Core.Common.Time")
local ClientTextUtils = require("Utils.ClientTextUtils")
local MusicianConst = require("Common.Const.MusicianConst")
local HotkeyConst = require("Const.HotkeyConst")
local instrumentSignatureData = require("Data.instrument_signature_data")
local keySignatureTransformData = require("Data.key_signature_transform_data")
local musicianKeyboardData = require("Data.musician_keyboard_data")
local musicianKeysData = require("Data.musician_keys_data")
local musicianMusicInstrumentData = require("Data.musician_music_instrument_data")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local UIComponent = require("Guis.Helper.UIComponent")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local MusicianPerformanceComponent = Class.LightClass("MusicianPerformanceComponent", UIComponent)
local MUSIC_KEYBOARD_ID = 888888
local MUSIC_INSTRUMENT_TYPE = 1
local PLAYER_RESOLVE_INTERVAL = 0.1
local MUSIC_SIGNATURE_DEGREES = {
	"do",
	"re",
	"mi",
	"fa",
	"so",
	"la",
	"si"
}
local MUSIC_SIGNATURE_DEGREE_INDEX = {
	["do"] = 1,
	re = 2,
	si = 7,
	la = 6,
	so = 5,
	fa = 4,
	mi = 3
}
local MUSIC_CODE_INDEX = {
	["c+"] = 2,
	d = 3,
	f = 6,
	a = 10,
	["a+"] = 11,
	b = 12,
	g = 8,
	["g+"] = 9,
	["f+"] = 7,
	e = 5,
	["d+"] = 4,
	c = 1
}
local MUSIC_GAMEPAD_KEY_PATHS = {
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadLeft,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadUp,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadRight,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadDown,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest,
	HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth
}
local MUSIC_PC_KEY_ROWS = {
	{
		"Q",
		"W",
		"E",
		"R",
		"T",
		"Y",
		"U"
	},
	{
		"A",
		"S",
		"D",
		"F",
		"G",
		"H",
		"J"
	},
	{
		"Z",
		"X",
		"C",
		"V",
		"B",
		"N",
		"M"
	}
}

local function clearArray(array)
	for index = #array, 1, -1 do
		array[index] = nil
	end
end

local function recycleRealtimeNotes(pool, noteList)
	for index = #noteList, 1, -1 do
		local noteInfo = noteList[index]

		noteInfo[1] = nil
		noteInfo[2] = nil
		noteInfo[3] = nil
		noteInfo[4] = nil
		noteInfo[5] = nil
		pool[#pool + 1] = noteInfo
		noteList[index] = nil
	end
end

function MusicianPerformanceComponent:ctor(parent, content)
	self.parent = parent

	UIComponent.ctor(self, parent, content.transform)

	self.keyboardLists = {}
	self.pressedNotes = {}
	self.realtimeBuffer = {}
	self.realtimeBufferSpare = {}
	self.realtimeNoteInfoPool = {}
	self.realtimeSendTimer = nil
	self.realtimeBatchPending = false
	self.realtimeBatchRequestId = 0
	self.realtimeSessionId = 0
	self.openInfo = {}
	self.musicianPlayerResolveTimer = nil
	self.keyboardKeyBindings = {}
	self.keyboardNoteButtons = {}
	self.gamepadLeftShoulderPressed = false
	self.gamepadRightShoulderPressed = false
	self.gamepadPressedNotes = {}
	self.gamepadActiveRange = nil

	self:addListener()
end

function MusicianPerformanceComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listKeyBoardUList = objectReference:GetRefValue("listKeyBoardUList")
	self.btnRecordUButton = objectReference:GetRefValue("btnRecordUButton")
	self.btnAutoShowUButton = objectReference:GetRefValue("btnAutoShowUButton")
	self.btnShareUButton = objectReference:GetRefValue("btnShareUButton")
	self.selectorUSelector = objectReference:GetRefValue("selectorUSelector")
	self.keyUpUButton = objectReference:GetRefValue("keyUpUButton")
	self.keyDownUButton = objectReference:GetRefValue("keyDownUButton")
end

function MusicianPerformanceComponent:initView()
	self.selectorUSelector:SetActive(true)
	self.btnShareUButton:SetActive(false)

	local keyUpObjectReference = self.keyUpUButton.transform:GetComponent("ObjectReference")
	local keyDownObjectReference = self.keyDownUButton.transform:GetComponent("ObjectReference")
	local keyUpBtnTipsUText = keyUpObjectReference:GetRefValue("btnTipsUText")
	local keyDownBtnTipsUText = keyDownObjectReference:GetRefValue("btnTipsUText")
	local keyUpHotKeyContent = keyUpObjectReference:GetRefValue("keyHotKeyContent")
	local keyDownHotKeyContent = keyDownObjectReference:GetRefValue("keyHotKeyContent")
	local keyUpActionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftShoulder
	local keyDownActionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightShoulder

	ClientTextUtils.setText(keyUpBtnTipsUText, ClientTextUtils.getGameString("MUSIC_ENTER_SOPRANO"))
	ClientTextUtils.setText(keyDownBtnTipsUText, ClientTextUtils.getGameString("MUSIC_ENTER_Bass"))
	keyUpHotKeyContent:SetHotKeyPaths(keyUpActionPath)
	self.keyUpUButton:SetGamepadAction(keyUpActionPath, keyUpHotKeyContent.gameObject)
	keyDownHotKeyContent:SetHotKeyPaths(keyDownActionPath)
	self.keyDownUButton:SetGamepadAction(keyDownActionPath, keyDownHotKeyContent.gameObject)
end

function MusicianPerformanceComponent:onOpen(info)
	self:onHide()

	self.openInfo = info or self.openInfo

	self:stopMusicianPlayerResolve()
	self:setupKeyboard(self.openInfo)
	self:bindKeyboardHotkeys()
	self:destroyMusicianPlayer()

	if not self:createMusicianPlayer() then
		self:startMusicianPlayerResolve()
	end

	self.listKeyBoardUList:SetList(self.keyboardRows)
end

function MusicianPerformanceComponent:addListener()
	function self.btnAutoShowUButton.luaClick()
		self:onClickAutoShow()
	end

	function self.selectorUSelector.luaRenderPopup(_, uList)
		self:renderModePopup(uList)
	end

	function self.selectorUSelector.luaSelectedChanged(uList)
		self:onModeSelected(uList)
	end

	function self.listKeyBoardUList.luaRenderItem(button, index, data)
		self:renderKeyboardRow(button, index, data)
	end
end

function MusicianPerformanceComponent:onNavFocusChange()
	local navMgr = pg.global.navMgr
	local isFocus = navMgr.CurrentFocusedUContent
	local focusName = navMgr.CurrentFocusedGroupName

	if isFocus then
		self:SetKeyboardsHotkeyEnable(false)
	else
		self:SetKeyboardsHotkeyEnable(true)
	end
end

function MusicianPerformanceComponent:setupKeyboard(info)
	local instrumentId = info and info.instrumentId

	self.instrumentConfig = self:findInstrumentConfig(instrumentId)
	self.instrumentType = self:getInstrumentType(self.instrumentConfig)
	self.instrumentTimbreId = self.instrumentConfig and self.instrumentConfig.instrument or instrumentId
	self.modeOptions = self:buildModeOptions()

	local selectedIndex = 0

	self.keySignatureId = self.modeOptions[1].keySignatureId
	self.keySignatureCodeMap = self:buildKeySignatureCodeMap(self.keySignatureId)
	self.keyboardId = self.instrumentConfig and self.instrumentConfig.simpModetKeyBoard or MUSIC_KEYBOARD_ID
	self.keyboardRows = self:buildKeyboardRows()
	self.isRefreshing = true

	self.selectorUSelector:SetOptions(self.modeOptions)
	self.selectorUSelector:ForceSelect(selectedIndex)

	self.isRefreshing = false
end

function MusicianPerformanceComponent:findInstrumentConfig(instrumentId)
	local config = musicianMusicInstrumentData[instrumentId]

	if config then
		return config
	end

	local matchedId

	for candidateId, candidate in pairs(musicianMusicInstrumentData) do
		if candidate.instrument == instrumentId and (not matchedId or candidateId < matchedId) then
			matchedId = candidateId
			config = candidate
		end
	end

	return config
end

function MusicianPerformanceComponent:getInstrumentType(instrumentConfig)
	if not instrumentConfig or not instrumentConfig.instrument then
		return MUSIC_INSTRUMENT_TYPE
	end

	return math.floor(instrumentConfig.instrument / 1000)
end

function MusicianPerformanceComponent:buildModeOptions()
	local options = {}
	local signatureConfig = instrumentSignatureData[self.instrumentType]

	if not signatureConfig then
		error("MusicianPerformance key signature configuration is missing")
	end

	for index = 1, 12 do
		local fieldName = "keySignature" .. index
		local keySignatureId = signatureConfig[fieldName]

		if keySignatureId then
			local transformData = keySignatureTransformData[keySignatureId]

			if not transformData or not transformData.name then
				error("MusicianPerformance key signature transform is missing")
			end

			local textId = transformData.name
			local text = ClientTextUtils.getLocalizationText(textId)

			options[#options + 1] = {
				keySignatureId = keySignatureId,
				textId = textId,
				text = text,
				label = text
			}
		end
	end

	if #options == 0 then
		error("MusicianPerformance key signature options are missing")
	end

	return options
end

function MusicianPerformanceComponent:buildKeySignatureCodeMap(keySignatureId)
	local transformData = keySignatureTransformData[keySignatureId]

	if not transformData then
		error("MusicianPerformance key signature transform is missing")
	end

	self.keySignatureRootCode = transformData["do"]

	if not self.keySignatureRootCode then
		error("MusicianPerformance key signature root code is missing")
	end

	local codeToDegree = {}

	for _, degree in ipairs(MUSIC_SIGNATURE_DEGREES) do
		local code = transformData[degree]

		if not code then
			error("MusicianPerformance key signature code is missing")
		end

		if codeToDegree[code] then
			error("MusicianPerformance key signature code is duplicated")
		end

		codeToDegree[code] = degree
	end

	return codeToDegree
end

function MusicianPerformanceComponent:getPlaybackRange(keyData)
	local codeIndex = MUSIC_CODE_INDEX[keyData.code]
	local rootIndex = MUSIC_CODE_INDEX[self.keySignatureRootCode]

	if not codeIndex or not rootIndex then
		error("MusicianPerformance note code order is missing")
	end

	local rangeOffset = codeIndex < rootIndex and 1 or 0

	return keyData.range + rangeOffset
end

function MusicianPerformanceComponent:renderModePopup(uList)
	function uList.luaRenderItem(button, _, data)
		local objectReference = button:GetComponent("ObjectReference")
		local textUText = objectReference:GetRefValue("txtUText")

		ClientTextUtils.setTextWithId(textUText, data.textId)
	end

	uList:SetList(self.modeOptions)
end

function MusicianPerformanceComponent:onModeSelected(uList)
	if self.isRefreshing or not uList.selectedItem then
		return
	end

	local selectedItem = uList.selectedItem

	if selectedItem.keySignatureId == self.keySignatureId then
		return
	end

	self:releasePressedNotes()

	if self.musicianPlayer then
		self.musicianPlayer:releaseAllNote()
	end

	self:flushRealtimeBuffer()

	self.keySignatureId = selectedItem.keySignatureId
	self.keySignatureCodeMap = self:buildKeySignatureCodeMap(self.keySignatureId)
	self.keyboardRows = self:buildKeyboardRows()

	self:bindKeyboardHotkeys()
	self.listKeyBoardUList:SetList(self.keyboardRows)
end

function MusicianPerformanceComponent:buildKeyboardRows()
	local keyboardId = self.keyboardId or MUSIC_KEYBOARD_ID
	local instrumentType = self.instrumentType or MUSIC_INSTRUMENT_TYPE
	local keyboardConfig = musicianKeyboardData[keyboardId]
	local keyboardInstrumentConfig = keyboardConfig and keyboardConfig[instrumentType]

	if not keyboardInstrumentConfig then
		error("MusicianPerformance keyboard configuration is missing")
	end

	local rows = self:buildSimpleModeRows(self.instrumentConfig, keyboardInstrumentConfig)

	self:assignKeyboardHotkeys(rows)

	return rows
end

function MusicianPerformanceComponent:buildSimpleModeRows(instrumentConfig, keyboardInstrumentConfig)
	local simpleModeRows = {
		{
			voiceState = 2,
			range = instrumentConfig.simpleModeTreble
		},
		{
			voiceState = 1,
			range = instrumentConfig.simpleModeMid
		},
		{
			voiceState = 0,
			range = instrumentConfig.simpleModeBass
		}
	}
	local rows = {}
	local codeToDegree = self.keySignatureCodeMap
	local rangeSet = {}
	local keyArea = keyboardInstrumentConfig.keyArea

	for _, simpleModeRow in ipairs(simpleModeRows) do
		local range = simpleModeRow.range

		if not range then
			error("MusicianPerformance simple mode range is missing")
		end

		if rangeSet[range] then
			error("MusicianPerformance simple mode range is duplicated")
		end

		rangeSet[range] = true

		local keyIds = {}

		for keyId = keyArea[1], keyArea[2] do
			local keyData = musicianKeysData[keyId]
			local degree = keyData and codeToDegree[keyData.code]

			if keyData and keyData.range == range and degree then
				keyIds[#keyIds + 1] = keyId
			end
		end

		table.sort(keyIds, function(leftKeyId, rightKeyId)
			local leftKeyData = musicianKeysData[leftKeyId]
			local rightKeyData = musicianKeysData[rightKeyId]
			local leftDegree = codeToDegree[leftKeyData.code]
			local rightDegree = codeToDegree[rightKeyData.code]
			local leftDegreeIndex = MUSIC_SIGNATURE_DEGREE_INDEX[leftDegree]
			local rightDegreeIndex = MUSIC_SIGNATURE_DEGREE_INDEX[rightDegree]

			if leftDegreeIndex ~= rightDegreeIndex then
				return leftDegreeIndex < rightDegreeIndex
			end

			local leftNote = leftKeyData.note
			local rightNote = rightKeyData.note

			if leftNote ~= rightNote then
				return leftNote < rightNote
			end

			return leftKeyId < rightKeyId
		end)

		local row = {
			range = range,
			voiceState = simpleModeRow.voiceState,
			notes = {}
		}

		for _, keyId in ipairs(keyIds) do
			local keyData = musicianKeysData[keyId]
			local playbackRange = self:getPlaybackRange(keyData)

			row.notes[#row.notes + 1] = {
				keyId = keyId,
				range = playbackRange,
				keyboardRange = keyData.range,
				code = keyData.code,
				channel = keyData.channel,
				textEN = codeToDegree[keyData.code],
				textNum = tostring(playbackRange)
			}
		end

		rows[#rows + 1] = row
	end

	return rows
end

function MusicianPerformanceComponent:assignKeyboardHotkeys(rows)
	for rowIndex, row in ipairs(rows) do
		local keyNames = MUSIC_PC_KEY_ROWS[rowIndex]

		if not keyNames then
			return
		end

		for noteIndex, note in ipairs(row.notes) do
			local keyName = keyNames[noteIndex]

			if not keyName then
				return
			end

			note.hotKeyPath = "Raw/Keyboard" .. keyName
			note.gamepadKeyPath = MUSIC_GAMEPAD_KEY_PATHS[noteIndex]
		end
	end
end

function MusicianPerformanceComponent:bindKeyboardHotkeys()
	local isMobile = pg.global.ui:runPlatformByMobile()

	if isMobile then
		return
	end

	self:clearKeyboardHotkeys()

	local notesByPath = {}
	local notesByGamepadPath = {}

	for _, row in ipairs(self.keyboardRows or EMPTY_TABLE) do
		for _, note in ipairs(row.notes or EMPTY_TABLE) do
			if note.hotKeyPath then
				notesByPath[note.hotKeyPath] = note
			end

			if note.gamepadKeyPath then
				local notesByRange = notesByGamepadPath[note.gamepadKeyPath]

				if not notesByRange then
					notesByRange = {}
					notesByGamepadPath[note.gamepadKeyPath] = notesByRange
				end

				notesByRange[note.keyboardRange] = note
			end
		end
	end

	local keyNum = 1

	for row, keyNames in ipairs(MUSIC_PC_KEY_ROWS) do
		for index, keyName in ipairs(keyNames) do
			local actionPath = "Raw/Keyboard" .. keyName
			local note = notesByPath[actionPath]

			if note then
				local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.gameObject, "MusicianKeyboard" .. (row - 1) * 7 + index)

				binding.isVirtual = true
				binding.priority = 60000
				binding.actionPath = actionPath
				binding.enabled = true

				function binding.luaTrigger(inputInfo)
					if inputInfo.phase == "Performed" then
						self:onKeyboardPress(note)
						self:triggerKeyboardNoteButton(true, note, CS.XGUI.EInvokeTime.Custom2)
					elseif inputInfo.phase == "Canceled" then
						self:onKeyboardRelease(note)
						self:triggerKeyboardNoteButton(false, note, CS.XGUI.EInvokeTime.Custom3)
					end

					return true
				end

				self.keyboardKeyBindings[#self.keyboardKeyBindings + 1] = binding
			end
		end
	end

	if pg.game.input:isUsingGamepad() == true then
		self:bindGamepadHotkeys(notesByGamepadPath)
	end
end

function MusicianPerformanceComponent:bindGamepadHotkeys(notesByGamepadPath)
	for index, actionPath in ipairs(MUSIC_GAMEPAD_KEY_PATHS) do
		local notesByRange = notesByGamepadPath[actionPath]

		if notesByRange then
			local gamepadActionPath = actionPath
			local gamepadNotesByRange = notesByRange
			local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.gameObject, "MusicianGamepadKey" .. index)

			binding.isVirtual = true
			binding.priority = 60000
			binding.actionPath = actionPath
			binding.enabled = true

			function binding.luaTrigger(inputInfo)
				if inputInfo.phase == "Performed" then
					local note = gamepadNotesByRange[self:getGamepadActiveRange()]

					if note then
						self.gamepadPressedNotes[gamepadActionPath] = note

						self:onKeyboardPress(note)
						self:triggerKeyboardNoteButton(true, note, CS.XGUI.EInvokeTime.Custom2)
					end
				elseif inputInfo.phase == "Canceled" then
					local note = self.gamepadPressedNotes[gamepadActionPath]

					self.gamepadPressedNotes[gamepadActionPath] = nil

					if note then
						self:onKeyboardRelease(note)
						self:triggerKeyboardNoteButton(false, note, CS.XGUI.EInvokeTime.Custom3)
					end
				end

				return true
			end

			self.keyboardKeyBindings[#self.keyboardKeyBindings + 1] = binding
		end
	end

	local modifierBindings = {
		{
			bindingName = "MusicianGamepadLeftShoulder",
			stateName = "gamepadLeftShoulderPressed",
			actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftShoulder
		},
		{
			bindingName = "MusicianGamepadRightShoulder",
			stateName = "gamepadRightShoulderPressed",
			actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightShoulder
		}
	}

	for _, modifier in ipairs(modifierBindings) do
		local modifierActionPath = modifier.actionPath
		local modifierStateName = modifier.stateName
		local modifierBindingName = modifier.bindingName
		local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.gameObject, modifierBindingName)

		binding.isVirtual = true
		binding.priority = 60000
		binding.actionPath = modifierActionPath
		binding.enabled = true

		function binding.luaTrigger(inputInfo)
			if inputInfo.phase == "Performed" then
				self[modifierStateName] = true

				self:refreshGamepadKeyboardState()
			elseif inputInfo.phase == "Canceled" then
				self[modifierStateName] = false

				self:refreshGamepadKeyboardState()
			end

			return true
		end

		self.keyboardKeyBindings[#self.keyboardKeyBindings + 1] = binding
	end
end

function MusicianPerformanceComponent:SetKeyboardsHotkeyEnable(isEnable)
	for _, binding in ipairs(self.keyboardKeyBindings) do
		binding.enabled = isEnable
	end
end

function MusicianPerformanceComponent:onInputDeviceChanged()
	if not self.keyboardRows then
		return
	end

	self:releasePressedNotes()

	if self.musicianPlayer then
		self.musicianPlayer:releaseAllNote()
	end

	self:bindKeyboardHotkeys()
	self.listKeyBoardUList:RefreshList(true)
end

function MusicianPerformanceComponent:getGamepadActiveRange()
	local rowIndex = 2

	if self.gamepadLeftShoulderPressed then
		rowIndex = 1
	elseif self.gamepadRightShoulderPressed then
		rowIndex = 3
	end

	local row = self.keyboardRows and self.keyboardRows[rowIndex]

	return row and row.range or nil
end

function MusicianPerformanceComponent:refreshGamepadKeyboardState()
	local activeRange = self:getGamepadActiveRange()

	if self.gamepadActiveRange == activeRange then
		return
	end

	self.gamepadActiveRange = activeRange

	if self.listKeyBoardUList and self.keyboardRows then
		self.listKeyBoardUList:RefreshList(true)
	end
end

function MusicianPerformanceComponent:triggerKeyboardNoteButton(isPressed, data, invokeTime)
	local button = self.keyboardNoteButtons[data.keyId]

	if button then
		button:InvokeCallback(invokeTime)
		button:TryChangePage("button", isPressed and 5 or 0)
	end
end

function MusicianPerformanceComponent:createMusicianPlayer()
	local musician = pg.me

	self.musicianPlayer = musician and musician:getMusicianPlayer()
	self.musicianPlayerId = self.musicianPlayer and self.musicianPlayer.ownerId

	if self.musicianPlayer then
		if musician:isMusicianListenMuted() then
			self.musicianPlayer:mute()
		else
			self.musicianPlayer:setVolume(1)
		end
	end

	return self.musicianPlayer
end

function MusicianPerformanceComponent:startMusicianPlayerResolve()
	if self.musicianPlayerResolveTimer or not self.parent then
		return
	end

	self.musicianPlayerResolveTimer = self.parent:startTimer(CallbackHandler(self, "tryResolveMusicianPlayer"), PLAYER_RESOLVE_INTERVAL, true)
end

function MusicianPerformanceComponent:tryResolveMusicianPlayer()
	if not self.parent:checkUIOpen() then
		self:stopMusicianPlayerResolve()

		return
	end

	if self:createMusicianPlayer() then
		self:stopMusicianPlayerResolve()
	end
end

function MusicianPerformanceComponent:stopMusicianPlayerResolve()
	if not self.musicianPlayerResolveTimer or not self.parent then
		return
	end

	self.parent:killTimer(self.musicianPlayerResolveTimer)

	self.musicianPlayerResolveTimer = nil
end

function MusicianPerformanceComponent:destroyMusicianPlayer()
	local player = self.musicianPlayer

	if player then
		player:releaseAllNote()
	end

	self.musicianPlayer = nil
	self.musicianPlayerId = nil
	self.pressedNotes = {}
end

function MusicianPerformanceComponent:renderKeyboardRow(button, _, data)
	button:TryChangePage("VoiceIcon", data.voiceState)

	local activeRange = self:getGamepadActiveRange()

	button:TryChangePage("SelConsole", data.range == activeRange and 1 or 0)

	local objectReference = button:GetComponent("ObjectReference")
	local listUList = objectReference:GetRefValue("listUList")

	self.keyboardLists[listUList] = true

	function listUList.luaRenderItem(noteButton, index, noteData)
		self:renderKeyboardNote(noteButton, index, noteData)
	end

	function listUList.luaSetToPool(noteButton)
		self:clearKeyboardNoteButton(noteButton)
	end

	listUList:SetList(data.notes)
end

function MusicianPerformanceComponent:renderKeyboardNote(button, _, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textENUSDFText = objectReference:GetRefValue("textENUSDFText")
	local textNumUSDFText = objectReference:GetRefValue("textNumUSDFText")
	local keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")

	self:clearKeyboardNoteButton(button)

	self.keyboardNoteButtons[data.keyId] = button

	ClientTextUtils.setText(textENUSDFText, data.textEN)
	ClientTextUtils.setText(textNumUSDFText, data.textNum)

	local isMobile = pg.global.ui:runPlatformByMobile()

	if not isMobile and keyHotKeyContent then
		local isUsingGamepad = pg.game.input:isUsingGamepad() == true
		local activeRange = self:getGamepadActiveRange()
		local showGamepadHint = not isUsingGamepad or data.keyboardRange == activeRange

		keyHotKeyContent.gameObject:SetActiveEx(showGamepadHint)

		keyHotKeyContent.useRawBindingPath = false

		local hotKeyPath = isUsingGamepad and data.gamepadKeyPath or data.hotKeyPath

		keyHotKeyContent:SetHotKeyPaths(hotKeyPath or "")
	end

	local longPressFired = false

	button.enabledLongPress = true

	function button.luaPress()
		longPressFired = false

		self:onKeyboardPress(data)
		button:TryChangePage("button", 5)
	end

	function button.luaRelease()
		self:onKeyboardRelease(data)
		button:TryChangePage("button", 0)
	end

	function button.luaBeginLongPress()
		longPressFired = true

		button:InvokeCallback(CS.XGUI.EInvokeTime.Custom2)
	end

	function button.luaClick()
		if longPressFired then
			longPressFired = false

			return
		end

		button:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end

	function button.luaEndLongPress()
		button:InvokeCallback(CS.XGUI.EInvokeTime.Custom3)
	end
end

function MusicianPerformanceComponent:clearKeyboardNoteButton(button)
	for keyId, currentButton in pairs(self.keyboardNoteButtons or EMPTY_TABLE) do
		if currentButton == button then
			self.keyboardNoteButtons[keyId] = nil
		end
	end
end

function MusicianPerformanceComponent:onKeyboardPress(data)
	if self.pressedNotes[data.keyId] then
		return
	end

	self.pressedNotes[data.keyId] = data

	local musicianPlayer = self.musicianPlayer or self:createMusicianPlayer()

	if musicianPlayer then
		musicianPlayer:playNote(data.range, data.code, data.channel)
	end

	self:enqueueRealtimeNote(data, true)
end

function MusicianPerformanceComponent:onKeyboardRelease(data)
	if not self.pressedNotes[data.keyId] then
		return
	end

	self.pressedNotes[data.keyId] = nil

	local musicianPlayer = self.musicianPlayer or self:createMusicianPlayer()

	if musicianPlayer then
		musicianPlayer:releaseNote(data.range, data.code)
	end

	self:enqueueRealtimeNote(data, false)
end

function MusicianPerformanceComponent:enqueueRealtimeNote(data, pressed)
	if not data or not data.range or not data.code then
		return
	end

	local pool = self.realtimeNoteInfoPool
	local poolCount = #pool
	local noteInfo = pool[poolCount]

	if noteInfo then
		pool[poolCount] = nil
	else
		noteInfo = {}
	end

	noteInfo[1] = data.range
	noteInfo[2] = data.code
	noteInfo[3] = pressed == true
	noteInfo[4] = Time.secondCache
	noteInfo[5] = data.channel
	self.realtimeBuffer[#self.realtimeBuffer + 1] = noteInfo

	self:startRealtimeSendTimer()

	if #self.realtimeBuffer >= MusicianConst.MAX_REALTIME_NOTE_BATCH then
		self:flushRealtimeBuffer()
	end
end

function MusicianPerformanceComponent:startRealtimeSendTimer()
	if self.realtimeSendTimer or not self.parent then
		return
	end

	self.realtimeSendTimer = self.parent:startTimer(CallbackHandler(self, "flushRealtimeBuffer"), MusicianConst.REALTIME_SEND_INTERVAL, true)
end

function MusicianPerformanceComponent:flushRealtimeBuffer()
	local hasBufferedNotes = self.realtimeBuffer ~= nil and #self.realtimeBuffer > 0

	if self.realtimeBatchPending == true or hasBufferedNotes ~= true then
		return false
	end

	if not pg.me or not pg.me.server or not pg.me.playMusicianRealtimeMusic then
		return false
	end

	local noteList = self.realtimeBuffer

	self.realtimeBuffer = self.realtimeBufferSpare
	self.realtimeBufferSpare = noteList

	local success, payload = pcall(cmsgpack.pack, noteList)

	recycleRealtimeNotes(self.realtimeNoteInfoPool, noteList)

	local payloadSize = payload and #payload or 0
	local validPayload = success == true and payloadSize > 0 and payloadSize <= MusicianConst.MAX_REALTIME_PACKET_BYTES

	if validPayload ~= true then
		return false
	end

	self.realtimeBatchRequestId = self.realtimeBatchRequestId + 1

	local requestId = self.realtimeBatchRequestId
	local sessionId = self.realtimeSessionId

	self.realtimeBatchPending = true

	pg.me:playMusicianRealtimeMusic(payload, CallbackHandler(self, "onRealtimeBatchResult", requestId, sessionId))

	return true
end

function MusicianPerformanceComponent:onRealtimeBatchResult(requestId, sessionId, _success)
	local isCurrentBatch = requestId == self.realtimeBatchRequestId and sessionId == self.realtimeSessionId

	if not isCurrentBatch then
		return
	end

	self.realtimeBatchPending = false

	self:flushRealtimeBuffer()
end

function MusicianPerformanceComponent:invalidateRealtimeBatch()
	self.realtimeSessionId = self.realtimeSessionId + 1
	self.realtimeBatchRequestId = self.realtimeBatchRequestId + 1
	self.realtimeBatchPending = false
end

function MusicianPerformanceComponent:stopRealtimeSendTimer()
	if not self.realtimeSendTimer or not self.parent then
		return
	end

	self.parent:killTimer(self.realtimeSendTimer)

	self.realtimeSendTimer = nil
end

function MusicianPerformanceComponent:releasePressedNotes()
	for _, data in pairs(self.pressedNotes) do
		self:enqueueRealtimeNote(data, false)
	end

	self.pressedNotes = {}
end

function MusicianPerformanceComponent:onHide()
	self:clearKeyboardHotkeys()

	local writeIndex = 1
	local realtimeBuffer = self.realtimeBuffer
	local bufferCount = #realtimeBuffer

	for readIndex = 1, bufferCount do
		local noteInfo = realtimeBuffer[readIndex]

		if noteInfo[3] ~= true then
			realtimeBuffer[writeIndex] = noteInfo
			writeIndex = writeIndex + 1
		end
	end

	for index = writeIndex, bufferCount do
		realtimeBuffer[index] = nil
	end

	recycleRealtimeNotes(self.realtimeNoteInfoPool, self.realtimeBufferSpare)
	self:releasePressedNotes()

	if self.musicianPlayer then
		self.musicianPlayer:releaseAllNote()
	end

	self:stopRealtimeSendTimer()
	self:invalidateRealtimeBatch()
	self:flushRealtimeBuffer()
end

function MusicianPerformanceComponent:onClickAutoShow()
	local musicianPlayer = self.musicianPlayer or self:createMusicianPlayer()

	self.parent:openAutoPlaySelect(musicianPlayer)
end

function MusicianPerformanceComponent:clearKeyboardListeners()
	self.listKeyBoardUList.luaRenderItem = nil

	for listUList in pairs(self.keyboardLists or EMPTY_TABLE) do
		listUList.luaRenderItem = nil
		listUList.luaSetToPool = nil
	end

	self.keyboardLists = {}
end

function MusicianPerformanceComponent:clearKeyboardHotkeys()
	for _, binding in ipairs(self.keyboardKeyBindings or EMPTY_TABLE) do
		binding.luaTrigger = nil
		binding.enabled = false
	end

	self.keyboardKeyBindings = {}
	self.keyboardNoteButtons = {}
	self.gamepadLeftShoulderPressed = false
	self.gamepadRightShoulderPressed = false
	self.gamepadPressedNotes = {}
	self.gamepadActiveRange = nil
end

function MusicianPerformanceComponent:onDestroy()
	self:onHide()
	self:stopMusicianPlayerResolve()
	self:clearKeyboardHotkeys()
	self:clearKeyboardListeners()
	self:destroyMusicianPlayer()

	self.btnAutoShowUButton.luaClick = nil
	self.selectorUSelector.luaRenderPopup = nil
	self.selectorUSelector.luaSelectedChanged = nil
	self.parent = nil
	self.transform = nil
	self.gameObject = nil

	UIComponent.onDestroy(self)
end

return MusicianPerformanceComponent
