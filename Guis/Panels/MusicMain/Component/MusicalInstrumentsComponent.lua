-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\Component\\MusicalInstrumentsComponent.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local CallbackHandlerNoGC = require("Core.Common.CallbackHandlerNoGC")
local ItemConst = require("Common.Const.ItemConst")
local MusicianConst = require("Common.Const.MusicianConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local EventConst = require("Common.Const.EventConst")
local HotkeyConst = require("Const.HotkeyConst")
local TimerManager = require("Core.Timer.TimerManager")
local ItemData = require("Data.item_data")
local ItemEffectData = require("Data.item_effect_data")
local instrumentTypeData = require("Data.instrument_type_data")
local musicInstrumentData = require("Data.musician_music_instrument_data")
local UIComponent = require("Guis.Helper.UIComponent")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local MusicalInstrumentsComponent = Class.LightClass("MusicalInstrumentsComponent", UIComponent)
local INSTRUMENT_POSE_STAND = 1
local INSTRUMENT_POSE_SIT = 2
local MUSICAL_INSTRUMENT_PAGE_SIZE = 5
local MUSICAL_INSTRUMENT_KEY_PATHS = {
	"Raw/KeyNum1",
	"Raw/KeyNum2",
	"Raw/KeyNum3",
	"Raw/KeyNum4",
	"Raw/KeyNum5"
}
local POSE_TAB_OPTIONS = {
	{
		Icon = 0,
		pose = INSTRUMENT_POSE_STAND
	},
	{
		Icon = 1,
		pose = INSTRUMENT_POSE_SIT
	}
}

function MusicalInstrumentsComponent:ctor(parent, content)
	self.parent = parent
	self.instrumentGroups = self:buildInstrumentGroups()
	self.categoryIds, self.categoryOptions = self:buildCategoryOptions()
	self.instrumentPageOffset = 0
	self.instrumentScrollBind = nil

	UIComponent.ctor(self, parent, content.transform)
	self:addListener()
end

function MusicalInstrumentsComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listUList = objectReference:GetRefValue("listUList")
	self.listTabUList = objectReference:GetRefValue("listTabUList")
	self.keyLeftHotKeyContent = objectReference:GetRefValue("keyLeftHotKeyContent")
	self.keyRightHotKeyContent = objectReference:GetRefValue("keyRightHotKeyContent")
	self.textSuitEmptyUSDFText = objectReference:GetRefValue("textSuitEmptyUSDFText")
	self.selectorUSelector = objectReference:GetRefValue("selectorUSelector")
	self.btnActionUButton = objectReference:GetRefValue("btnActionUButton")
	self.cutObjectReference = objectReference:GetRefValue("cutObjectReference")
	self.btnTopUButton = self.cutObjectReference:GetRefValue("btnTopUButton")
	self.btnDpwnUButton = self.cutObjectReference:GetRefValue("btnDpwnUButton")
	self.textUSDFText = self.cutObjectReference:GetRefValue("textUSDFText")
	self.keyHotKeyContent = self.cutObjectReference:GetRefValue("keyHotKeyContent")

	local actionObjectReference = self.btnActionUButton:GetComponent("ObjectReference")

	self.txtNameUText = actionObjectReference:GetRefValue("txtNameUText")
	self.actionKeyHotKeyContent = actionObjectReference:GetRefValue("keyHotKeyContent")
	self.listPoseUList = objectReference:GetRefValue("listPoseUList")
	self.keyListConsoleBar = objectReference:GetRefValue("keyListConsoleBar")
	self.tabIconUImage = objectReference:GetRefValue("tabIconUImage")
end

function MusicalInstrumentsComponent:onOpen(info)
	self:setupActionButton()
	self:setupPoseSelector()
	self:setupCategorySelector()
	self:refreshInstrumentList()
	self:schedulePreviewCreation()
	self:refreshActionButton()

	if self.actionStateTimerId then
		self.parent:killTimer(self.actionStateTimerId)
	end

	self.actionStateTimerId = self.parent:startTimer(CallbackHandler(self, "refreshActionButton"), 0.1, true)
end

function MusicalInstrumentsComponent:syncKeyListState()
	local isPopup = self.selectorUSelector.isPopup

	self.keyListConsoleBar:SetState("instrumentListFocused", isPopup ~= true)
	self.keyListConsoleBar:SetManualDim(isPopup == true)
	self.keyHotKeyContent:SetHotKeyActive(isPopup ~= true)
end

function MusicalInstrumentsComponent:setupActionButton()
	local startText = ClientTextUtils.getGameString("MUSICAL_START_INSTRUMENTS")

	ClientTextUtils.setText(self.txtNameUText, startText)

	local actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth

	self.actionKeyHotKeyContent:SetHotKeyPaths(actionPath)
	self.btnActionUButton:SetGamepadAction(actionPath, self.actionKeyHotKeyContent.gameObject)
end

function MusicalInstrumentsComponent:refreshActionButton()
	if not self.btnActionUButton then
		return
	end

	local placement = pg.game.instrumentPlacement
	local canAction = placement ~= nil and placement.activeInstrumentId ~= nil

	if canAction and placement.activePlacementConfig then
		local pos3, rotation = placement:getBeginPerformanceTransform()

		canAction = pos3 ~= nil and rotation ~= nil
	end

	self.btnActionUButton.interactable = canAction
	self.btnActionUButton.visualInteractable = canAction
end

function MusicalInstrumentsComponent:setupPoseSelector()
	local poseSelector = self.listTabUList
	local currentPose = self:getCurrentInstrumentPose()

	self.isRefreshing = true

	poseSelector:SetList(POSE_TAB_OPTIONS)
	poseSelector:SelectItem(currentPose - 1, false)

	self.currentPose = currentPose
	self.isRefreshing = false
end

function MusicalInstrumentsComponent:schedulePreviewCreation()
	if self.previewCreateFrameId then
		TimerManager.delFrameCb(self.previewCreateFrameId)

		self.previewCreateFrameId = nil
	end

	local placement = pg.game.instrumentPlacement

	if not placement or not placement:requiresPreviewEntity() then
		return
	end

	self.previewCreateFrameId = TimerManager.addNextFrameCb(CallbackHandlerNoGC.new(self, "createPreviewEntity", placement))
end

function MusicalInstrumentsComponent:createPreviewEntity(placement)
	self.previewCreateFrameId = nil

	if not self.parent:checkUIOpen() then
		return
	end

	placement:ensurePreviewEntity()
	self:refreshActionButton()
end

function MusicalInstrumentsComponent:addListener()
	function self.btnActionUButton.luaClick()
		self:onClickAction()
	end

	function self.selectorUSelector.luaRenderPopup(_, uList)
		self:renderCategoryPopup(uList)
	end

	function self.selectorUSelector.luaOnPopupChanged()
		self:syncKeyListState()
	end

	function self.selectorUSelector.luaSelectedChanged(uList)
		self:onCategorySelected(uList)
	end

	function self.listTabUList.luaRenderItem(button, _, data)
		self:renderPoseTab(button, data)
	end

	function self.listTabUList.luaCheckCanSelected(data)
		return self:canSelectPose(data.pose)
	end

	function self.listTabUList.luaClick(_, data)
		if self:canSelectPose(data.pose) then
			return
		end

		pg.global.showBubbleMessageRaw(pg.getGameString("MUSICAL_NO_POSE"))
	end

	function self.listTabUList.luaSelectedChanged(uList)
		self:onPoseSelected(uList)
	end

	function self.listPoseUList.luaRenderItem(button, index, data)
		self:renderInstrumentItem(button, index, data)
	end

	function self.listPoseUList.luaSelectedChanged(uList)
		self:onInstrumentSelected(uList.selectedItem)
	end

	local function onScroll(inputInfo)
		if inputInfo.phase ~= "Performed" then
			return true
		end

		local delta = inputInfo.valueVec2.y

		if delta == 0 then
			return true
		end

		self:changeInstrumentPage(delta > 0 and -1 or 1)

		return true
	end

	self.instrumentScrollBind = KeyBindingPro.GetOrAddKeyBindingByName(self.gameObject, "MusicInstrumentScroll")
	self.instrumentScrollBind.isVirtual = true
	self.instrumentScrollBind.priority = 60000
	self.instrumentScrollBind.actionPath = "Hud/InteractScroll"
	self.instrumentScrollBind.enabled = true
	self.instrumentScrollBind.luaTrigger = onScroll

	function self.btnTopUButton.luaClick()
		self:changeInstrumentPage(-1)
	end

	function self.btnDpwnUButton.luaClick()
		self:changeInstrumentPage(1)
	end

	self.keyHotKeyContent.useRawBindingPath = true

	self.keyHotKeyContent:SetHotKeyPaths("Hud/InteractScroll")
end

function MusicalInstrumentsComponent:renderPoseTab(button, data)
	button:TryChangePage("Icon", data.Icon)
end

function MusicalInstrumentsComponent:onPoseSelected(uList)
	if self.isRefreshing then
		return
	end

	local selectedItem = uList.selectedItem

	if not selectedItem then
		return
	end

	self.currentPose = selectedItem.pose

	self:refreshInstrumentList()
end

function MusicalInstrumentsComponent:canSelectPose(pose)
	return #self:getInstrumentListByPose(pose) > 0
end

function MusicalInstrumentsComponent:buildInstrumentGroups()
	local groups = {}

	for itemId, effectData in pairs(ItemEffectData) do
		if effectData.sType == ItemConst.USEITEM_TYPE_SPAWN_INSTRUMENT then
			local instrumentId = effectData.params and effectData.params[1]
			local itemData = ItemData[itemId]
			local data = instrumentId and musicInstrumentData[instrumentId]
			local hasInstrumentItem = ClientUtils.getItemCountById(itemId) > 0

			if hasInstrumentItem then
				local instrumentType = data and self:getInstrumentType(data.instrument)

				groups[instrumentType] = groups[instrumentType] or {}

				local instruments = groups[instrumentType]

				instruments[#instruments + 1] = {
					id = instrumentId,
					itemId = itemId,
					name = itemData.itemName and ClientTextUtils.getLocalizationText(itemData.itemName) or "",
					icon = itemData.icon,
					playPose = data.playPose
				}
			end
		end
	end

	for _, instruments in pairs(groups) do
		table.sort(instruments, function(left, right)
			return left.id < right.id
		end)
	end

	return groups
end

function MusicalInstrumentsComponent:getInstrumentType(instrumentId)
	if not instrumentId then
		return nil
	end

	local instrumentType = math.floor(instrumentId / 1000)

	return instrumentType > 0 and instrumentType or nil
end

function MusicalInstrumentsComponent:buildCategoryOptions()
	local categoryIds = {}

	for instrumentType in pairs(self.instrumentGroups) do
		categoryIds[#categoryIds + 1] = instrumentType
	end

	table.sort(categoryIds)

	local options = {}
	local typeData

	for _, instrumentType in ipairs(categoryIds) do
		typeData = instrumentTypeData[instrumentType]

		if typeData then
			local text = ClientTextUtils.getLocalizationText(typeData.name)

			options[#options + 1] = {
				text = text,
				label = text,
				filterBy = instrumentType,
				icon = typeData.icon
			}
		end
	end

	return categoryIds, options
end

function MusicalInstrumentsComponent:setupCategorySelector()
	local selector = self.selectorUSelector

	self.isRefreshing = true

	selector:SetOptions(self.categoryOptions)

	local currentType = self:getCurrentInstrumentType()
	local selectedIndex = self:findCategoryIndex(currentType)

	if selectedIndex < 0 then
		selectedIndex = 0
	end

	selector:ForceSelect(selectedIndex)

	self.isRefreshing = false
	self.currentCategoryId = self.categoryIds[selectedIndex + 1]

	self:refreshCategoryIcon()
end

function MusicalInstrumentsComponent:refreshCategoryIcon()
	if not self.tabIconUImage then
		return
	end

	local typeData = instrumentTypeData[self.currentCategoryId]

	self.tabIconUImage.url = typeData and typeData.icon or ""
end

function MusicalInstrumentsComponent:renderCategoryPopup(uList)
	function uList.luaRenderItem(button, _, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtUText = objectReference:GetRefValue("txtUText")
		local iconUImage = objectReference:GetRefValue("iconUImage")

		ClientTextUtils.setText(txtUText, data.text or "")

		if iconUImage then
			iconUImage.url = data.icon or ""
		end
	end

	uList:SetList(self.categoryOptions)
end

function MusicalInstrumentsComponent:onCategorySelected(uList)
	if self.isRefreshing then
		return
	end

	local selectedItem = uList.selectedItem

	if not selectedItem then
		return
	end

	self.currentCategoryId = selectedItem.filterBy

	self:refreshCategoryIcon()
	self:refreshInstrumentList()
end

function MusicalInstrumentsComponent:renderInstrumentItem(button, index, item)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")

	if iconUImage then
		iconUImage.url = item.icon or ""
	end

	if txtNameUSDFText then
		ClientTextUtils.setText(txtNameUSDFText, item.name or "")
	end

	if keyHotKeyContent then
		keyHotKeyContent.useRawBindingPath = false

		keyHotKeyContent:SetHotKeyPaths(item.hotKeyPath or "")
	end

	if button.SetPCAction then
		button:SetPCAction(item.hotKeyPath or "", keyHotKeyContent and keyHotKeyContent.gameObject or nil, function()
			self.listPoseUList:SelectItem(index, false)
			self:switchInstrument(item)

			return false
		end)
	end

	button.isSelected = item.id == self:getCurrentInstrumentId()
end

function MusicalInstrumentsComponent:refreshInstrumentList()
	self:ensureCurrentPoseAvailable()

	local instruments = self:getCurrentInstrumentList()
	local currentInstrumentId = self:getCurrentInstrumentId()
	local selectedIndex = self:findInstrumentIndex(instruments, currentInstrumentId)

	if selectedIndex < 0 and #instruments > 0 then
		selectedIndex = 1
	end

	local shouldSwitch = selectedIndex > 0 and currentInstrumentId ~= instruments[selectedIndex].id

	if shouldSwitch then
		self:switchInstrument(instruments[selectedIndex])
	end

	local pageOffset = 0

	if selectedIndex > 0 then
		pageOffset = math.floor((selectedIndex - 1) / MUSICAL_INSTRUMENT_PAGE_SIZE)
	end

	self.instrumentPageOffset = pageOffset

	self:refreshInstrumentPage()
end

function MusicalInstrumentsComponent:refreshInstrumentPage()
	local instruments = self:getCurrentInstrumentList()
	local pageCount = math.max(math.ceil(#instruments / MUSICAL_INSTRUMENT_PAGE_SIZE), 1)
	local maxPageOffset = pageCount - 1

	self.instrumentPageOffset = math.max(0, math.min(self.instrumentPageOffset, maxPageOffset))

	local startIndex = self.instrumentPageOffset * MUSICAL_INSTRUMENT_PAGE_SIZE + 1
	local pageInstruments = {}

	for index = 1, MUSICAL_INSTRUMENT_PAGE_SIZE do
		local item = instruments[startIndex + index - 1]

		if not item then
			break
		end

		item.hotKeyPath = MUSICAL_INSTRUMENT_KEY_PATHS[index]
		pageInstruments[#pageInstruments + 1] = item
	end

	local selectedIndex = self:findInstrumentIndex(pageInstruments, self:getCurrentInstrumentId())

	self.isRefreshing = true

	self.listPoseUList:SetList(pageInstruments)

	if selectedIndex > 0 then
		self.listPoseUList:SelectItem(selectedIndex - 1, false)
	end

	ClientTextUtils.setText(self.textUSDFText, self.instrumentPageOffset + 1)

	self.isRefreshing = false
end

function MusicalInstrumentsComponent:changeInstrumentPage(delta)
	local instruments = self:getCurrentInstrumentList()
	local pageCount = math.max(math.ceil(#instruments / MUSICAL_INSTRUMENT_PAGE_SIZE), 1)
	local pageOffset = math.max(0, math.min(self.instrumentPageOffset + delta, pageCount - 1))

	if pageOffset == self.instrumentPageOffset then
		return false
	end

	self.instrumentPageOffset = pageOffset

	self:refreshInstrumentPage()

	return true
end

function MusicalInstrumentsComponent:getInstrumentListByPose(pose)
	local instruments = self.instrumentGroups[self.currentCategoryId] or {}
	local poseInstruments = {}

	for _, instrument in ipairs(instruments) do
		if instrument.playPose == pose then
			poseInstruments[#poseInstruments + 1] = instrument
		end
	end

	return poseInstruments
end

function MusicalInstrumentsComponent:getCurrentInstrumentList()
	return self:getInstrumentListByPose(self.currentPose)
end

function MusicalInstrumentsComponent:ensureCurrentPoseAvailable()
	if #self:getCurrentInstrumentList() > 0 then
		return true
	end

	for _, poseOption in ipairs(POSE_TAB_OPTIONS) do
		if #self:getInstrumentListByPose(poseOption.pose) > 0 then
			self.currentPose = poseOption.pose

			self:selectPoseTab(poseOption.pose)

			return true
		end
	end

	return false
end

function MusicalInstrumentsComponent:selectPoseTab(pose)
	self.isRefreshing = true

	self.listTabUList:SelectItem(pose - 1, false)

	self.isRefreshing = false
end

function MusicalInstrumentsComponent:onInstrumentSelected(item)
	if self.isRefreshing or not item then
		return
	end

	self:switchInstrument(item)
end

function MusicalInstrumentsComponent:switchInstrument(item)
	local placement = pg.game.instrumentPlacement

	if not placement or not item then
		return
	end

	placement:switchInstrument(item.id)

	if placement:requiresPreviewEntity() then
		self:schedulePreviewCreation()
	end

	self:refreshActionButton()
end

function MusicalInstrumentsComponent:getCurrentInstrumentId()
	local placement = pg.game.instrumentPlacement

	return placement and placement.activeInstrumentId or nil
end

function MusicalInstrumentsComponent:getCurrentInstrumentType()
	local instrumentId = self:getCurrentInstrumentId()
	local data = musicInstrumentData[instrumentId]

	return data and self:getInstrumentType(data.instrument) or nil
end

function MusicalInstrumentsComponent:getCurrentInstrumentPose()
	local instrumentId = self:getCurrentInstrumentId()
	local data = musicInstrumentData[instrumentId]

	return data and data.playPose or INSTRUMENT_POSE_STAND
end

function MusicalInstrumentsComponent:findCategoryIndex(instrumentType)
	for index, categoryId in ipairs(self.categoryIds) do
		if categoryId == instrumentType then
			return index - 1
		end
	end

	return -1
end

function MusicalInstrumentsComponent:findInstrumentIndex(instruments, instrumentId)
	for index, item in ipairs(instruments) do
		if item.id == instrumentId then
			return index
		end
	end

	return -1
end

function MusicalInstrumentsComponent:onClickAction()
	if pg.me and pg.me:isInCombat() then
		return
	end

	if self.beginPerformancePending == true then
		return
	end

	local placement = pg.game.instrumentPlacement
	local canBeginPerformance = placement ~= nil and placement.activeInstrumentId ~= nil and pg.me ~= nil and pg.me.server ~= nil and pg.me.eventEmitter ~= nil

	if canBeginPerformance ~= true then
		return
	end

	local instrumentId = placement.activeInstrumentId

	if not self.parent:checkMusicianSignatureConfig(instrumentId) then
		return
	end

	placement:refreshPreview()

	local pos3, rotation = placement:getBeginPerformanceTransform()

	if not pos3 or not rotation then
		return
	end

	self.beginPerformancePending = true
	self.beginPerformanceInstrumentId = instrumentId
	self.beginPerformanceChangedHandler = self.beginPerformanceChangedHandler or CallbackHandler(self, "onMusicianPerformanceChanged")

	pg.me.eventEmitter:addEventListener(EventConst.MUSICIAN_PERFORMANCE_INFO_CHANGED, self.beginPerformanceChangedHandler)

	self.beginPerformanceTimeoutId = self.parent:startTimer(CallbackHandler(self, "onBeginPerformanceTimeout"), 5)

	pg.me:beginMusicianPerformance(instrumentId, pos3, rotation)
end

function MusicalInstrumentsComponent:onMusicianPerformanceChanged(info)
	if not self.beginPerformancePending or not info then
		return
	end

	local performanceReady = info.instrumentId == self.beginPerformanceInstrumentId and info.performanceState == MusicianConst.PLAY_STATE.READY

	if performanceReady ~= true then
		return
	end

	local instrumentId = self.beginPerformanceInstrumentId

	self:clearBeginPerformanceRequest()

	if not self.parent or not self.parent:checkUIOpen() then
		return
	end

	self:onClose()
	self.parent:openPerformance({
		instrumentId = instrumentId
	})
end

function MusicalInstrumentsComponent:onBeginPerformanceTimeout()
	if self.beginPerformancePending == true then
		self:clearBeginPerformanceRequest()
	end
end

function MusicalInstrumentsComponent:clearBeginPerformanceRequest()
	if pg.me and pg.me.eventEmitter and self.beginPerformanceChangedHandler then
		pg.me.eventEmitter:removeEventListener(EventConst.MUSICIAN_PERFORMANCE_INFO_CHANGED, self.beginPerformanceChangedHandler)
	end

	if self.beginPerformanceTimeoutId and self.parent then
		self.parent:killTimer(self.beginPerformanceTimeoutId)
	end

	self.beginPerformanceTimeoutId = nil
	self.beginPerformancePending = false
	self.beginPerformanceInstrumentId = nil
end

function MusicalInstrumentsComponent:onClose()
	self:clearBeginPerformanceRequest()

	if self.actionStateTimerId then
		self.parent:killTimer(self.actionStateTimerId)

		self.actionStateTimerId = nil
	end

	if self.previewCreateFrameId then
		TimerManager.delFrameCb(self.previewCreateFrameId)

		self.previewCreateFrameId = nil
	end

	local placement = pg.game.instrumentPlacement

	if placement then
		placement:cancelPlace()
	end
end

function MusicalInstrumentsComponent:onDestroy()
	self:onClose()

	if self.instrumentScrollBind then
		self.instrumentScrollBind.luaTrigger = nil
		self.instrumentScrollBind.enabled = false
		self.instrumentScrollBind = nil
	end

	self.btnTopUButton.luaClick = nil
	self.btnDpwnUButton.luaClick = nil
	self.btnActionUButton.luaClick = nil
	self.selectorUSelector.luaRenderPopup = nil
	self.selectorUSelector.luaOnPopupChanged = nil
	self.selectorUSelector.luaSelectedChanged = nil
	self.listTabUList.luaRenderItem = nil
	self.listTabUList.luaCheckCanSelected = nil
	self.listTabUList.luaClick = nil
	self.listTabUList.luaSelectedChanged = nil
	self.listPoseUList.luaRenderItem = nil
	self.listPoseUList.luaSelectedChanged = nil
	self.parent = nil
	self.transform = nil
	self.gameObject = nil

	UIComponent.onDestroy(self)
end

return MusicalInstrumentsComponent
