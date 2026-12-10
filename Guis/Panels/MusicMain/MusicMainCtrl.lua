-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\MusicMainCtrl.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local TimerManager = require("Core.Timer.TimerManager")
local HotkeyConst = require("Const.HotkeyConst")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local UICtrl = require("Guis.UICtrl")
local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local instrumentSignatureData = require("Data.instrument_signature_data")
local instrumentTypeData = require("Data.instrument_type_data")
local musicianMusicInstrumentData = require("Data.musician_music_instrument_data")
local MusicHudDownComponent = require("Guis.Panels.MusicMain.Component.MusicHudDownComponent")
local MusicMainCtrl = Class.LightClass("MusicMainCtrl", UICtrl)
local MUSIC_VIEW_CONTROL_REASON = "MusicMain"
local MusicMainMouseLookComponent = require("Guis.Panels.MusicMain.Component.MusicMainMouseLookComponent")
local MusicianPerformanceComponent = require("Guis.Panels.MusicMain.Component.MusicianPerformanceComponent")
local MusicalInstrumentsComponent = require("Guis.Panels.MusicMain.Component.MusicalInstrumentsComponent")
local MusicAutoPlayComponent = require("Guis.Panels.MusicMain.Component.MusicAutoPlayComponent")
local MUSIC_CHAT_BUBBLE_RES = "$UI_Node_Hud_ChatBubble.prefab"
local logger = LoggerManager.getLogger("MusicMainCtrl")
local PAGE_COMPONENT_STATE = {
	SUCCEEDED = "succeeded",
	LOADING = "loading",
	FAILED = "failed",
	IDLE = "idle"
}

MusicMainCtrl.messages = {
	[MessageName.ENT_COMBAT_STATUS_CHANGED] = {
		"onEntityCombatStatusChanged",
		true
	}
}

function MusicMainCtrl:checkCanOpen(showNotice, info)
	if pg.me and pg.me:isInCombat() then
		return false
	end

	return UICtrl.checkCanOpen(self, showNotice, info)
end

function MusicMainCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.openInfo = info or {}
	self.instrumentComponentLoadState = PAGE_COMPONENT_STATE.IDLE
	self.performanceComponentLoadState = PAGE_COMPONENT_STATE.IDLE
	self.pageComponentsLoadVersion = 0
	self.pendingPage = nil
	self.pendingPageInfo = nil
	self.instrumentComponent = nil
	self.performanceComponent = nil
	self.performanceStarted = false
	self.currentPage = nil
	self.musicModeActive = false
	self.musicHudDownIsMobile = false
	self.hudTopLeftQuitButton = nil
	self.musicAuthorRefs = nil
	self.autoPlayInfo = nil
	self.musicKeyListStateFrameId = nil

	self:bindCameraTopHotkey()
	self:refreshCameraTopState()
	self:addNavFocusListener(CallbackHandler(self, "scheduleMusicKeyListStateSync"), "MusicMainKeyListState")

	self.autoPlayComponent = MusicAutoPlayComponent.new(self, self.view)
	self.mouseLookComponent = MusicMainMouseLookComponent.new(self, self.view)
	self.musicHudDownComponent = MusicHudDownComponent.new(self)
end

function MusicMainCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if pg.me and pg.me:isInCombat() then
		self:closeImmediately()

		return
	end

	self.musicModeActive = true
	self.openInfo = info or self.openInfo

	self.mouseLookComponent:onOpen()
	pg.game.input:forceEnableViewControl(MUSIC_VIEW_CONTROL_REASON, true)
	self:setMusicianShortcutBlocked(true)
	self:notifyMusicHudState(false)
	self:loadPageContainers()
	self:loadHudContainers()

	local page = self.openInfo.openPage

	if page == "musicalInstruments" then
		self:openMusicalInstruments(self.openInfo)
	else
		self:openPerformance(self.openInfo)
	end
end

function MusicMainCtrl:inputDeviceChanged(device)
	UICtrl.inputDeviceChanged(self, device)

	if self.currentPage == "performance" and self.performanceComponent then
		self.performanceComponent:onInputDeviceChanged(device)
	end

	self:setHudDownVisible(self.currentPage == "autoPlay")
	self:refreshCameraTopState()
end

function MusicMainCtrl:bindCameraTopHotkey()
	local button = self.view.btnCameraUButton

	if not button then
		return
	end

	local actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth
	local hotKeyObject = self.view.cameraTopHotKeyContent and self.view.cameraTopHotKeyContent.gameObject

	button:SetGamepadLongPress(actionPath, hotKeyObject, 0, function()
		local isAutoPlayGamepad = self.currentPage == "autoPlay" and pg.game.input:isUsingGamepad()

		if not isAutoPlayGamepad then
			return true
		end

		self:openCameraFromAutoPlay()

		return false
	end)
end

function MusicMainCtrl:refreshCameraTopState()
	local isVisible = self.currentPage == "autoPlay" and pg.game.input:isUsingGamepad()

	if self.view.cameraTopUWidget then
		self.view.cameraTopUWidget:SetActive(isVisible)
	end

	if self.view.cameraTopHotKeyContent then
		local actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth

		self.view.cameraTopHotKeyContent:SetHotKeyPaths(isVisible and actionPath or "")
	end
end

function MusicMainCtrl:openCameraFromAutoPlay()
	local isAutoPlayGamepad = self.currentPage == "autoPlay" and pg.game.input:isUsingGamepad()

	if not isAutoPlayGamepad then
		return
	end

	if self.musicHudDownComponent then
		self.musicHudDownComponent:onClickPhoto()
	end
end

function MusicMainCtrl:tryOpenMapByHotKey()
	local hudV2 = pg.global.ui.hudV2

	if hudV2 then
		hudV2:tryOpenMapByHotKey()
	end
end

function MusicMainCtrl:performFunctionHotKey(funcId, funcName, func)
	local hudV2 = pg.global.ui.hudV2

	if hudV2 then
		hudV2:performFunctionHotKey(funcId, funcName, func)
	end
end

function MusicMainCtrl:setMusicianShortcutBlocked(blocked)
	local input = pg.game.input
	local blockFlag = HotkeyConst.INPUT_BLOCK_FLAG.Musician

	if blocked then
		input:enableHudInput(false)

		return
	end

	input:enableHudInput(true)
end

function MusicMainCtrl:onEntityCombatStatusChanged(info)
	local musician = pg.me
	local isLocalCombat = info ~= nil and info.switch == true and musician ~= nil and info.actorId == musician.actorId

	if isLocalCombat ~= true then
		return
	end

	self:closeImmediately()
end

function MusicMainCtrl:setAutoPlayActivityActive(active)
	if pg.me and pg.me.setMusicianAutoPlayUiActive then
		pg.me:setMusicianAutoPlayUiActive(active)
	end
end

function MusicMainCtrl:checkUILockCursor()
	if self.mouseLookComponent:isMouseLookActive() then
		return true
	end

	return MusicMainCtrl.super.checkUILockCursor(self)
end

function MusicMainCtrl:getWhiteList()
	return {
		[UIConst.UI_ID_HUD_V2] = true
	}
end

function MusicMainCtrl:isMusicModeActive()
	return self.musicModeActive == true
end

function MusicMainCtrl:notifyMusicHudState(isAutoPlay)
	facade:sendMsgToUI(MessageName.MUSICIAN_PERFORMANCE_STATE_CHANGED, {
		isMusicianPerformanceActive = true,
		isAutoPlay = isAutoPlay == true
	})
end

function MusicMainCtrl:isMusicAutoPlayModeActive()
	return self:isMusicModeActive() and self.currentPage == "autoPlay"
end

function MusicMainCtrl:getGamepadHudLayout()
	if not self:isMusicAutoPlayModeActive() then
		return nil
	end

	return self.musicHudDownComponent
end

function MusicMainCtrl:loadHudContainers()
	local mobile = pg.global.ui:runPlatformByMobile()
	local mobileContainer = self.view.hudDownMobileUContainer
	local pcContainer = self.view.hudDownPcUContainer

	self.musicHudDownIsMobile = mobile == true

	self:setHudDownVisible(false)

	local bottomContainer = mobile and mobileContainer or pcContainer

	local function bindHudTopLeftQuit(content)
		self:bindHudTopLeftQuit(content)
	end

	self:loadPageContainer(self.view.hudTopLeftUContainer, bindHudTopLeftQuit)

	if bottomContainer then
		self:loadPageContainer(bottomContainer, function(content)
			self.musicHudDownComponent:attach(content, mobile)
		end)
	end

	local chatBubbleContainer = self.view.hudChatBubbleUContainer

	if chatBubbleContainer then
		chatBubbleContainer.defaultUrl = MUSIC_CHAT_BUBBLE_RES

		self:loadPageContainer(chatBubbleContainer, function(content)
			self.musicHudDownComponent:attachChatBubble(content)
		end)
	end

	self:setMusicAuthorVisible(false)
	self:loadPageContainer(self.view.musicAuthorTopUContainer, function(content)
		self:bindMusicAuthor(content)
	end)
end

function MusicMainCtrl:setHudDownVisible(visible)
	local isVisible = visible == true

	if self.view.hudDownMobileUContainer then
		self.view.hudDownMobileUContainer:SetActive(isVisible and self.musicHudDownIsMobile)
	end

	if self.view.hudDownPcUContainer then
		self.view.hudDownPcUContainer:SetActive(isVisible and not self.musicHudDownIsMobile)
	end

	if self.musicHudDownComponent then
		self.musicHudDownComponent:setChatBubbleVisible(isVisible)
	end
end

function MusicMainCtrl:bindHudTopLeftQuit(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.hudTopLeftQuitButton = objectReference:GetRefValue("btnQuitUButton")

	local btnQuitHotKeyContent = objectReference:GetRefValue("btnQuitHotKeyContent")
	local pcActionPath = "Raw/KeyBoardEsc"
	local gamepadActionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadCancel

	btnQuitHotKeyContent:SetHotKeyPaths(pcActionPath)
	self.hudTopLeftQuitButton:SetPCAction(pcActionPath, btnQuitHotKeyContent.gameObject)
	self.hudTopLeftQuitButton:SetGamepadLongPress(gamepadActionPath, btnQuitHotKeyContent.gameObject)

	function self.hudTopLeftQuitButton.luaClick()
		if self.currentPage == "autoPlay" then
			self.autoPlayComponent:onClickExit()

			return
		end

		if self.currentPage == "performance" then
			self:openMusicalInstruments(self.openInfo)

			return
		end

		self:closeMusicMain()
	end
end

function MusicMainCtrl:setMusicAuthorVisible(visible)
	local container = self.view.musicAuthorTopUContainer

	if container then
		container:SetActive(visible == true)
	end

	if visible == true then
		self:refreshMusicAuthor()
	end
end

function MusicMainCtrl:bindMusicAuthor(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.musicAuthorRefs = {
		playerHeadUWidget = objectReference:GetRefValue("playerHeadUWidget"),
		txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText"),
		txtMusicUSDFText = objectReference:GetRefValue("txtMusicUSDFText"),
		iconSmallUImage = objectReference:GetRefValue("iconSmallUImage"),
		btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	}

	function self.musicAuthorRefs.btnCloseUButton.luaClick()
		self:setMusicAuthorVisible(false)
	end

	self:refreshMusicAuthor()
end

function MusicMainCtrl:refreshMusicAuthor()
	local refs = self.musicAuthorRefs
	local info = self.autoPlayInfo

	if not refs or not info then
		return
	end

	local authorInfo = self:getMusicAuthorInfo(info)

	if not authorInfo then
		self:setMusicAuthorVisible(false)

		return
	end

	ClientTextUtils.setText(refs.txtNameUSDFText, self:getMusicAuthorName(info, authorInfo))
	ClientTextUtils.setText(refs.txtMusicUSDFText, info.name or info.textName or "")

	local instrumentConfig = instrumentTypeData[info.instrumentId]

	refs.iconSmallUImage.url = instrumentConfig and instrumentConfig.icon or ""

	LuaUIUtils.renderPlayerAvatarImages(refs.playerHeadUWidget, {
		avatarIconId = authorInfo.headIcon,
		avatarFrameIconId = authorInfo.headFrame
	})
end

function MusicMainCtrl:shouldShowMusicAuthor(info)
	local isSelfCreated = info and info.isSelfCreated == true

	if info and info.authorId and pg.me then
		isSelfCreated = isSelfCreated or tostring(info.authorId) == tostring(pg.me.uid)
	end

	return info and info.autoStart == true and info.isSystem ~= true and not isSelfCreated and self:getMusicAuthorInfo(info) ~= nil
end

function MusicMainCtrl:getMusicAuthorInfo(info)
	if info.authorInfo then
		return info.authorInfo
	end

	if info.authorId and pg.game and pg.game.chat then
		return pg.game.chat:getPlayerInfo(info.authorId)
	end

	if info.authorName or info.authorHeadIcon or info.authorHeadFrame then
		return {
			name = info.authorName,
			headIcon = info.authorHeadIcon,
			headFrame = info.authorHeadFrame
		}
	end

	return nil
end

function MusicMainCtrl:getMusicAuthorName(info, authorInfo)
	return info.authorName or authorInfo.name or authorInfo.playerName or ""
end

function MusicMainCtrl:loadPageContainers()
	local isInstrumentLoadStarted = self.instrumentComponentLoadState ~= PAGE_COMPONENT_STATE.IDLE
	local isPerformanceLoadStarted = self.performanceComponentLoadState ~= PAGE_COMPONENT_STATE.IDLE

	if isInstrumentLoadStarted or isPerformanceLoadStarted then
		return
	end

	self.pageComponentsLoadVersion = self.pageComponentsLoadVersion + 1

	local loadVersion = self.pageComponentsLoadVersion

	self.instrumentComponentLoadState = PAGE_COMPONENT_STATE.LOADING
	self.performanceComponentLoadState = PAGE_COMPONENT_STATE.LOADING

	self:loadPageContainer(self.view.musicalInstrumentsUContainer, function(content)
		local isCurrentLoad = loadVersion == self.pageComponentsLoadVersion and self.instrumentComponentLoadState == PAGE_COMPONENT_STATE.LOADING

		if isCurrentLoad ~= true then
			return
		end

		self.instrumentComponent = MusicalInstrumentsComponent.new(self, content)
		self.instrumentComponentLoadState = PAGE_COMPONENT_STATE.SUCCEEDED

		self:applyPendingPage()
	end, function()
		local isCurrentLoad = loadVersion == self.pageComponentsLoadVersion and self.instrumentComponentLoadState == PAGE_COMPONENT_STATE.LOADING

		if isCurrentLoad ~= true then
			return
		end

		self.instrumentComponentLoadState = PAGE_COMPONENT_STATE.FAILED

		self:applyPendingPage()
	end)
	self:loadPageContainer(self.view.musicShowUContainer, function(content)
		local isCurrentLoad = loadVersion == self.pageComponentsLoadVersion and self.performanceComponentLoadState == PAGE_COMPONENT_STATE.LOADING

		if isCurrentLoad ~= true then
			return
		end

		self.performanceComponent = MusicianPerformanceComponent.new(self, content)
		self.performanceComponentLoadState = PAGE_COMPONENT_STATE.SUCCEEDED

		self:applyPendingPage()
	end, function()
		local isCurrentLoad = loadVersion == self.pageComponentsLoadVersion and self.performanceComponentLoadState == PAGE_COMPONENT_STATE.LOADING

		if isCurrentLoad ~= true then
			return
		end

		self.performanceComponentLoadState = PAGE_COMPONENT_STATE.FAILED

		self:applyPendingPage()
	end)
end

function MusicMainCtrl:loadPageContainer(container, callback, onFailed)
	if not container then
		error("MusicMain container reference is missing")
	end

	local ownerView = self.view

	if container.content then
		local isOwnerViewActive = self.view == ownerView and not ownerView._destroyed and self:checkUIOpen() and not self:checkUIClosing()

		if isOwnerViewActive == true and callback then
			callback(container.content)
		end

		return
	end

	local function onLoaded(content)
		local isOwnerViewActive = self.view == ownerView and not ownerView._destroyed and self:checkUIOpen() and not self:checkUIClosing()

		if isOwnerViewActive ~= true then
			return
		end

		if content == nil then
			if onFailed then
				onFailed()
			end

			return
		end

		if callback then
			callback(content)
		end
	end

	container:LoadDefaultUrlManually(onLoaded)
end

function MusicMainCtrl:applyPendingPage()
	if not self.pendingPage then
		return
	end

	local page = self.pendingPage
	local info = self.pendingPageInfo
	local loadState, component

	if page == "musicalInstruments" then
		loadState = self.instrumentComponentLoadState
		component = self.instrumentComponent
	elseif page == "performance" then
		loadState = self.performanceComponentLoadState
		component = self.performanceComponent
	else
		self.pendingPage = nil
		self.pendingPageInfo = nil

		return
	end

	local isLoading = loadState == PAGE_COMPONENT_STATE.IDLE or loadState == PAGE_COMPONENT_STATE.LOADING

	if isLoading then
		return
	end

	if loadState == PAGE_COMPONENT_STATE.FAILED then
		self.pendingPage = nil
		self.pendingPageInfo = nil

		self:closeMusicMain()

		return
	end

	if not component then
		return
	end

	self.pendingPage = nil
	self.pendingPageInfo = nil

	if page == "musicalInstruments" then
		self:openMusicalInstruments(info)
	else
		self:openPerformance(info)
	end
end

function MusicMainCtrl:openMusicalInstruments(info)
	self:exitMusicianPerformance()
	self:setMusicAuthorVisible(false)

	if self.instrumentComponentLoadState == PAGE_COMPONENT_STATE.FAILED then
		self.pendingPage = nil
		self.pendingPageInfo = nil

		self:closeMusicMain()

		return
	end

	local isInstrumentReady = self.instrumentComponentLoadState == PAGE_COMPONENT_STATE.SUCCEEDED and self.instrumentComponent ~= nil

	if isInstrumentReady ~= true then
		self.pendingPage = "musicalInstruments"
		self.pendingPageInfo = info or {}

		return
	end

	self.pendingPage = nil
	self.pendingPageInfo = nil

	self:setPageVisible("musicalInstruments")
	self.instrumentComponent:onOpen(info or {})
end

function MusicMainCtrl:openPerformance(info)
	if pg.me and pg.me:isInCombat() then
		self:closeImmediately()

		return
	end

	local performanceInfo = info or {}

	if not self:checkMusicianSignatureConfig(performanceInfo.instrumentId) then
		return
	end

	self:setMusicAuthorVisible(false)

	if self.performanceComponentLoadState == PAGE_COMPONENT_STATE.FAILED then
		self.pendingPage = nil
		self.pendingPageInfo = nil

		self:closeMusicMain()

		return
	end

	local isPerformanceReady = self.performanceComponentLoadState == PAGE_COMPONENT_STATE.SUCCEEDED and self.performanceComponent ~= nil

	if isPerformanceReady ~= true then
		self.pendingPage = "performance"
		self.pendingPageInfo = performanceInfo

		return
	end

	self.pendingPage = nil
	self.pendingPageInfo = nil
	self.performanceStarted = true

	self:setPageVisible("performance")
	self.performanceComponent:onOpen(performanceInfo)
end

function MusicMainCtrl:checkMusicianSignatureConfig(instrumentId)
	local instrumentConfig = musicianMusicInstrumentData[instrumentId]
	local instrumentType = instrumentConfig and instrumentConfig.instrument and math.floor(instrumentConfig.instrument / 1000)
	local signatureConfig = instrumentType and instrumentSignatureData[instrumentType]

	if signatureConfig then
		return true
	end

	if LoggerManager.checkLogger(LoggerConst.WARN) then
		logger:warn("[MusicianSignature] missing key signature config, instrumentId=%s, instrumentType=%s", tostring(instrumentId), tostring(instrumentType))
	end

	return false
end

function MusicMainCtrl:setMusicKeyListState(page)
	local keyListConsoleBar = self.view.keyListConsoleBar

	keyListConsoleBar:SetState("canMove", page == "musicalInstruments", true)
	keyListConsoleBar:SetState("canSelect", page == "autoPlay", true)
end

function MusicMainCtrl:scheduleMusicKeyListStateSync()
	if self.musicKeyListStateFrameId then
		TimerManager.delFrameCb(self.musicKeyListStateFrameId)

		self.musicKeyListStateFrameId = nil
	end

	self.musicKeyListStateFrameId = TimerManager.addNextFrameCb(CallbackHandler(self, "syncMusicKeyListState"))

	if self.currentPage == "performance" and self.performanceComponent then
		self.performanceComponent:onNavFocusChange()
	end
end

function MusicMainCtrl:syncMusicKeyListState()
	self.musicKeyListStateFrameId = nil

	if not self:checkUIOpen() or not self.currentPage then
		return
	end

	self:setMusicKeyListState(self.currentPage)

	if self.currentPage == "musicalInstruments" and self.instrumentComponent then
		self.instrumentComponent:syncKeyListState()
	end
end

function MusicMainCtrl:refreshConsoleBarState()
	self:scheduleMusicKeyListStateSync()
end

function MusicMainCtrl:setPageVisible(page)
	if page ~= "performance" and self.performanceComponent then
		self.performanceComponent:onHide()
	end

	self.currentPage = page

	local instrumentContainer = self.view.musicalInstrumentsUContainer
	local performanceContainer = self.view.musicShowUContainer
	local autoPlayContainer = self.view.musicPlayerUContainer

	if instrumentContainer then
		instrumentContainer:SetActive(page == "musicalInstruments")
	end

	if performanceContainer then
		performanceContainer:SetActive(page == "performance")
	end

	if autoPlayContainer then
		autoPlayContainer:SetActive(page == "autoPlay")
	end

	self:setHudDownVisible(page == "autoPlay")
	self:setAutoPlayActivityActive(page == "autoPlay")
	self:notifyMusicHudState(page == "autoPlay")
	self:refreshCameraTopState()
	self:scheduleMusicKeyListStateSync()
end

function MusicMainCtrl:openAutoPlaySelect(player)
	local function onAutoPlay(info)
		self:openAutoPlay(info)
	end

	pg.global.ui:open(UIConst.UI_ID_MUSIC_AUTO_PLAY_SELECT, {
		player = player,
		onAutoPlay = onAutoPlay
	})
end

function MusicMainCtrl:openAutoPlay(info)
	if self.performanceComponent then
		self.performanceComponent:onHide()
	end

	self.autoPlayInfo = info or {}

	self:setPageVisible("autoPlay")
	self:setMusicAuthorVisible(self:shouldShowMusicAuthor(self.autoPlayInfo))
	self.autoPlayComponent:onOpen(info or {})
end

function MusicMainCtrl:exitAutoPlay()
	local performanceInfo = self.performanceComponent and self.performanceComponent.openInfo or self.openInfo

	self:openPerformance(performanceInfo or {})
end

function MusicMainCtrl:updateMusicAuthor(info)
	self.autoPlayInfo = info or {}

	self:setMusicAuthorVisible(self:shouldShowMusicAuthor(self.autoPlayInfo))
end

function MusicMainCtrl:closeMusicMain()
	self:close()
end

function MusicMainCtrl:close()
	self:exitMusicianPerformance()
	UICtrl.close(self)
end

function MusicMainCtrl:exitMusicianPerformance(skipComponentHide)
	local shouldHideComponent = self.performanceStarted or self.currentPage == "performance" or self.currentPage == "autoPlay"
	local performanceComponent = self.performanceComponent
	local canHideComponent = skipComponentHide ~= true and shouldHideComponent and performanceComponent ~= nil and performanceComponent.parent == self

	if canHideComponent == true then
		performanceComponent:onHide()
	end

	if self.performanceStarted and pg.me then
		pg.me:recycleMusicianInstrument()

		if pg.me.setMusicianMovementLocked then
			pg.me:setMusicianMovementLocked(false)
		end
	end

	self.performanceStarted = false
end

function MusicMainCtrl:onDestroy()
	self.musicModeActive = false
	self.pageComponentsLoadVersion = self.pageComponentsLoadVersion + 1

	self:exitMusicianPerformance(true)

	if self.musicKeyListStateFrameId then
		TimerManager.delFrameCb(self.musicKeyListStateFrameId)

		self.musicKeyListStateFrameId = nil
	end

	pg.game.input:forceEnableViewControl(MUSIC_VIEW_CONTROL_REASON, false)
	self:setMusicianShortcutBlocked(false)
	pg.global.ui:closeImmediately(UIConst.UI_ID_MUSIC_AUTO_PLAY_SELECT)
	self:setAutoPlayActivityActive(false)

	if self.hudTopLeftQuitButton then
		self.hudTopLeftQuitButton.luaClick = nil
		self.hudTopLeftQuitButton = nil
	end

	if self.view and self.view.cameraTopUWidget then
		self.view.cameraTopUWidget:SetActive(false)
	end

	if self.view and self.view.cameraTopHotKeyContent then
		self.view.cameraTopHotKeyContent:SetHotKeyPaths("")
	end

	if self.musicAuthorRefs and self.musicAuthorRefs.btnCloseUButton then
		self.musicAuthorRefs.btnCloseUButton.luaClick = nil
	end

	self.musicAuthorRefs = nil
	self.autoPlayInfo = nil

	if self.instrumentComponent then
		self.instrumentComponent = nil
	end

	if self.autoPlayComponent then
		self.autoPlayComponent = nil
	end

	if self.performanceComponent then
		self.performanceComponent = nil
	end

	facade:sendMsgToUI(MessageName.MUSICIAN_PERFORMANCE_STATE_CHANGED, {
		isMusicianPerformanceActive = false
	})
	UICtrl.onDestroy(self)
end

return MusicMainCtrl
