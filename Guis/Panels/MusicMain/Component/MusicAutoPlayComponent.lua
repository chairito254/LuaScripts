-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\Component\\MusicAutoPlayComponent.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Time = require("Core.Common.Time")
local UIComponent = require("Guis.Helper.UIComponent")
local MusicAutoPlayComponent = Class.LightClass("MusicAutoPlayComponent", UIComponent)
local PLAYER_UPDATE_INTERVAL = 0.1
local AUTO_PLAY_KEY_BINDINGS = {
	{
		keyPath = "Raw/KeyNum1",
		buttonName = "btnShareUButton"
	},
	{
		keyPath = "Raw/KeyNum2",
		buttonName = "btnVolumeUButton"
	},
	{
		keyPath = "Raw/KeyNum3",
		buttonName = "btnMoreUButton"
	},
	{
		keyPath = "Raw/KeyNum4",
		buttonName = "btnStartUButton"
	},
	{
		keyPath = "Raw/KeyNum5",
		buttonName = "btnStopUButton"
	},
	{
		keyPath = "Raw/KeyNum6",
		buttonName = "btnExitUButton"
	}
}

function MusicAutoPlayComponent:ctor(parent, mainView)
	self.parent = parent
	self.musicPlayerUContainer = mainView.musicPlayerUContainer
	self.player = nil
	self.playInfo = {}
	self.playerUpdateTimer = nil
	self.pausedTime = 0
	self.playbackTime = 0
	self.playbackStartTime = nil
	self.isPlaybackActive = false
	self.playbackRequestPending = false
	self.pendingStartPlayer = nil
	self.pendingStartTime = nil
	self.playbackRequestId = 0
	self.playerItemVersion = 0
	self.autoPlayKeyBindings = {}

	UIComponent.ctor(self, parent)
end

function MusicAutoPlayComponent:onOpen(info)
	self.playInfo = info or {}
	self.player = self.playInfo.player or pg.me and pg.me.getMusicianPlayer and pg.me:getMusicianPlayer()

	local player = self:getActivePlayer()

	if player then
		player:preloadEventBank()
	end

	self:stopPlayback(self.playInfo.autoStart ~= true)

	if self.player and self.playInfo.text then
		self.player:setTextName(self.playInfo.name or self.playInfo.textName)
		self.player:loadText(self.playInfo.text, self.playInfo.length)
	end

	self:loadPlayerItem()
end

function MusicAutoPlayComponent:loadPlayerItem()
	local container = self.musicPlayerUContainer

	if not container then
		return
	end

	self:stopPlayerUpdateTimer()
	self:clearPlayerItemListeners()

	if container.content then
		container:DestroyContent()
	end

	container:LoadDefaultUrlManually(CallbackHandler(self, "onPlayerItemLoaded"))
end

function MusicAutoPlayComponent:onPlayerItemLoaded(content)
	if not self.parent:checkUIOpen() or not content then
		return
	end

	self:bindPlayerItem(content)
end

function MusicAutoPlayComponent:getActivePlayer()
	if not self.player and pg.me and pg.me.getMusicianPlayer then
		self.player = pg.me:getMusicianPlayer()
	end

	return self.player
end

function MusicAutoPlayComponent:bindPlayerItem(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("root")
	self.sliderUSlider = objectReference:GetRefValue("sliderUSlider")
	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.timeUSDFText = objectReference:GetRefValue("timeUSDFText")
	self.btnExitUButton = objectReference:GetRefValue("btnExitUButton")
	self.btnStopUButton = objectReference:GetRefValue("btnStopUButton")
	self.btnStartUButton = objectReference:GetRefValue("btnStartUButton")
	self.btnMoreUButton = objectReference:GetRefValue("btnMoreUButton")
	self.btnShareUButton = objectReference:GetRefValue("btnShareUButton")
	self.btnVolumeUButton = objectReference:GetRefValue("btnVolumeUButton")

	local volumeObjectReference = self.btnVolumeUButton:GetComponent("ObjectReference")

	self.panelSliderUWidget = volumeObjectReference:GetRefValue("panelSliderUWidget")
	self.sliderVolumeUSlider = volumeObjectReference:GetRefValue("sliderVolumeUSlider")

	self:bindPlayerItemListeners()
	self:refreshPlayerItem()
	self:refreshVolumeSlider()
	self:refreshPlayButtonState(false)
end

function MusicAutoPlayComponent:invokePlayerItemCallback(invokeTime)
	local rootUComponent = self.rootUComponent

	if not rootUComponent or IsNil(rootUComponent) then
		return
	end

	rootUComponent:InvokeCallback(invokeTime)
end

function MusicAutoPlayComponent:bindPlayerItemListeners()
	function self.btnExitUButton.luaClick()
		self:onClickExit()
	end

	function self.btnStopUButton.luaClick()
		self:stopPlayback()
	end

	function self.btnStartUButton.luaClick()
		self:togglePlayback()
	end

	function self.btnMoreUButton.luaClick()
		self:onClickMore()
	end

	function self.btnShareUButton.luaClick()
		self:onClickShare()
	end

	function self.btnVolumeUButton.luaClick()
		self:onClickVolume()
	end

	function self.btnVolumeUButton.luaNavUnfocused()
		self:closeVolumePanel()
	end

	self.sliderVolumeUSlider.enableValueChangedCallback = true

	function self.sliderVolumeUSlider.luaValueChanged(value)
		self:onVolumeChanged(value)
	end

	self.sliderUSlider.enableValueChangedCallback = true

	function self.sliderUSlider.luaValueChanged(value)
		self:onSliderChanged(value)
	end

	self.ctrl:bindHotKeyPerform("Raw/GamepadButtonEast", function()
		return self:closeVolumePanel()
	end, self.panelSliderUWidget.gameObject)
	self:bindAutoPlayHotkeys()
end

function MusicAutoPlayComponent:bindAutoPlayHotkeys()
	self:clearAutoPlayHotkeys()

	for _, config in ipairs(AUTO_PLAY_KEY_BINDINGS) do
		local button = self[config.buttonName]

		if button then
			local objectReference = button:GetComponent("ObjectReference")
			local keyHotKeyContent = objectReference and objectReference:GetRefValue("keyHotKeyContent")

			if keyHotKeyContent then
				keyHotKeyContent.useRawBindingPath = false

				keyHotKeyContent:SetHotKeyPaths(config.keyPath)
			end

			button:SetPCAction(config.keyPath, keyHotKeyContent and keyHotKeyContent.gameObject or nil, function()
				if button.luaClick then
					button.luaClick()
				end

				return false
			end)

			self.autoPlayKeyBindings[#self.autoPlayKeyBindings + 1] = button
		end
	end
end

function MusicAutoPlayComponent:clearAutoPlayHotkeys()
	for _, button in ipairs(self.autoPlayKeyBindings or {}) do
		if button and button.SetPCAction then
			button:SetPCAction("")
		end
	end

	self.autoPlayKeyBindings = {}
end

function MusicAutoPlayComponent:onClickExit()
	local parent = self.parent

	self:exitToPerformance()

	if parent and parent.exitAutoPlay then
		parent:exitAutoPlay()
	end
end

function MusicAutoPlayComponent:exitToPerformance()
	self:stopPlayback()
	self:clearPlayerItemListeners()

	local container = self.musicPlayerUContainer

	if container and container.content then
		container:DestroyContent()
	end

	self.player = nil
end

function MusicAutoPlayComponent:refreshPlayerItem()
	if not self.sliderUSlider then
		return
	end

	local name = self.playInfo.name or self.playInfo.textName or ""

	ClientTextUtils.setText(self.textUSDFText, name)

	local currentTime = self:getPlayedTime()
	local length = self:getPlayerLength()
	local progress = length > 0 and currentTime / length or 0

	self.sliderUSlider:SetValueWithoutCallback(progress)
	ClientTextUtils.setText(self.timeUSDFText, self:formatTime(currentTime, length))
end

function MusicAutoPlayComponent:startPlayback()
	if self.playbackRequestPending == true then
		return
	end

	local player = self:getActivePlayer()

	if not player or not pg.me or not pg.me.server then
		return
	end

	local startTime = self:getPlayedTime()

	self.playbackRequestId = self.playbackRequestId + 1

	local requestId = self.playbackRequestId

	self.playbackRequestPending = true
	self.pendingStartPlayer = player
	self.pendingStartTime = startTime

	self:refreshPlayButtonState(false)
	pg.me:startMusicianMusic(startTime, CallbackHandler(self, "onStartMusicResult", requestId))
end

function MusicAutoPlayComponent:onStartMusicResult(requestId, success)
	if requestId ~= self.playbackRequestId then
		return
	end

	local player = self.pendingStartPlayer
	local startTime = self.pendingStartTime

	self.pendingStartPlayer = nil
	self.pendingStartTime = nil
	self.playbackRequestPending = false

	if success ~= true then
		self:refreshPlayButtonState(false)

		return
	end

	local isUiOpen = self.parent ~= nil and self.parent:checkUIOpen() == true

	if not player or player ~= self.player or not isUiOpen then
		if pg.me then
			self:requestStopMusic()
		end

		return
	end

	player:seek(startTime)

	if player:play() ~= true then
		self:refreshPlayButtonState(false)
		self:requestStopMusic()

		return
	end

	self.playbackTime = startTime
	self.playbackStartTime = Time.secondCache - startTime
	self.isPlaybackActive = true

	self:refreshPlayButtonState(true)
	self:startPlayerUpdateTimer()
	self:applyPerformanceVolume()
	self:invokePlayerItemCallback(CS.XGUI.EInvokeTime.Custom1)
	self:invokePlayerItemCallback(CS.XGUI.EInvokeTime.Custom2)
end

function MusicAutoPlayComponent:togglePlayback()
	if self.playbackRequestPending == true or not self:getActivePlayer() then
		return
	end

	if self.isPlaybackActive then
		self:pausePlayback()
	else
		self:startPlayback()
	end
end

function MusicAutoPlayComponent:pausePlayback()
	if self.playbackRequestPending == true then
		return
	end

	local player = self:getActivePlayer()

	if not player or not pg.me or not pg.me.server then
		return
	end

	self.playbackRequestId = self.playbackRequestId + 1

	local requestId = self.playbackRequestId
	local playerItemVersion = self.playerItemVersion

	self.playbackRequestPending = true

	self:refreshPlayButtonState(true)

	self.pendingPausePlayer = player

	pg.me:pauseMusicianMusic(CallbackHandler(self, "onPauseMusicResult", requestId, playerItemVersion))
end

function MusicAutoPlayComponent:onPauseMusicResult(requestId, playerItemVersion, success)
	if requestId ~= self.playbackRequestId then
		return
	end

	local player = self.pendingPausePlayer

	self.pendingPausePlayer = nil
	self.playbackRequestPending = false

	if playerItemVersion ~= self.playerItemVersion then
		return
	end

	if success ~= true then
		self:refreshPlayButtonState(true)
		self:startPlayerUpdateTimer()

		return
	end

	local isUiOpen = self.parent ~= nil and self.parent:checkUIOpen() == true

	if not player or player ~= self.player or not isUiOpen then
		return
	end

	self.pausedTime = self:getPlayedTime()
	self.playbackTime = self.pausedTime
	self.playbackStartTime = nil
	self.isPlaybackActive = false

	self:stopPlayerUpdateTimer()
	player:stop()
	player:seek(self.pausedTime)
	self:refreshPlayButtonState(false)
	self:invokePlayerItemCallback(CS.XGUI.EInvokeTime.Custom3)
end

function MusicAutoPlayComponent:onStopMusicResult(requestId, success)
	if requestId ~= self.playbackRequestId then
		return
	end

	self.playbackRequestPending = false

	self:invokePlayerItemCallback(CS.XGUI.EInvokeTime.Custom3)

	if success ~= true then
		self:refreshPlayButtonState(false)

		return
	end

	if self.parent and self.parent:checkUIOpen() then
		self:refreshPlayButtonState(false)
	end
end

function MusicAutoPlayComponent:requestStopMusic()
	if not pg.me or not pg.me.server then
		self.playbackRequestPending = false

		return
	end

	self.playbackRequestId = self.playbackRequestId + 1

	local requestId = self.playbackRequestId

	self.playbackRequestPending = true

	self:refreshPlayButtonState(self.isPlaybackActive)
	pg.me:stopMusicianMusic(CallbackHandler(self, "onStopMusicResult", requestId))
end

function MusicAutoPlayComponent:stopPlayback(notifyServer)
	self.playbackRequestId = self.playbackRequestId + 1
	self.pendingStartPlayer = nil
	self.pendingStartTime = nil
	self.pendingPausePlayer = nil

	self:stopPlayerUpdateTimer()

	self.isPlaybackActive = false
	self.playbackStartTime = nil
	self.playbackTime = 0

	local player = self:getActivePlayer()

	if player then
		player:stop()
		player:seek(0)
	end

	if notifyServer ~= false then
		self:requestStopMusic()
	else
		self.playbackRequestPending = false
	end

	self.pausedTime = 0

	self:refreshPlayButtonState(false)

	if self.sliderUSlider then
		self.sliderUSlider:SetValueWithoutCallback(0)

		local length = self:getPlayerLength()

		ClientTextUtils.setText(self.timeUSDFText, self:formatTime(0, length))
	end
end

function MusicAutoPlayComponent:startPlayerUpdateTimer()
	if self.playerUpdateTimer then
		return
	end

	self.playerUpdateTimer = self.parent:startTimer(CallbackHandler(self, "updatePlayerProgress"), PLAYER_UPDATE_INTERVAL, true)
end

function MusicAutoPlayComponent:stopPlayerUpdateTimer()
	if not self.playerUpdateTimer then
		return
	end

	self.parent:killTimer(self.playerUpdateTimer)

	self.playerUpdateTimer = nil
end

function MusicAutoPlayComponent:updatePlayerProgress()
	if not self.parent:checkUIOpen() or not self.sliderUSlider or not self.player then
		self:stopPlayerUpdateTimer()

		return
	end

	local currentTime = self:getPlayedTime()
	local length = self:getPlayerLength()

	if length > 0 and length <= currentTime then
		self:stopPlayback()

		return
	end

	local progress = length > 0 and currentTime / length or 0

	self.sliderUSlider:SetValueWithoutCallback(progress)
	ClientTextUtils.setText(self.timeUSDFText, self:formatTime(currentTime, length))
end

function MusicAutoPlayComponent:onSliderChanged(value)
	local player = self:getActivePlayer()

	if not self.sliderUSlider or not player or self.isPlaybackActive then
		return
	end

	local length = self:getPlayerLength()
	local progress = tonumber(value) or 0
	local minValue = tonumber(self.sliderUSlider.minValue) or 0
	local maxValue = tonumber(self.sliderUSlider.maxValue) or 1

	if minValue < maxValue then
		progress = (progress - minValue) / (maxValue - minValue)
	end

	progress = math.max(0, math.min(progress, 1))

	local seekTime = length * progress

	self.playbackTime = seekTime

	player:seek(seekTime)

	self.pausedTime = seekTime

	ClientTextUtils.setText(self.timeUSDFText, self:formatTime(seekTime, length))
end

function MusicAutoPlayComponent:onClickMore()
	local openInfo = {}

	for key, value in pairs(self.playInfo) do
		openInfo[key] = value
	end

	openInfo.player = self:getActivePlayer()
	openInfo.musicId = self.playInfo.musicId

	function openInfo.callback(musicInfo)
		self:onMusicSelected(musicInfo)
	end

	openInfo.returnToAutoPlay = true

	pg.global.ui:open(UIConst.UI_ID_MUSIC_AUTO_PLAY_SELECT, openInfo)
end

function MusicAutoPlayComponent:onClickShare()
	local onShare = self.playInfo.onShare

	if onShare then
		onShare(self.playInfo)
	end
end

function MusicAutoPlayComponent:sliderToVolume(value)
	local minValue = tonumber(self.sliderVolumeUSlider.minValue) or 0
	local maxValue = tonumber(self.sliderVolumeUSlider.maxValue) or 1

	if maxValue <= minValue then
		return 0
	end

	local sliderValue = tonumber(value) or minValue
	local normalized = (sliderValue - minValue) / (maxValue - minValue)

	return math.max(0, math.min(1, normalized))
end

function MusicAutoPlayComponent:volumeToSlider(volume)
	local minValue = tonumber(self.sliderVolumeUSlider.minValue) or 0
	local maxValue = tonumber(self.sliderVolumeUSlider.maxValue) or 1

	if maxValue <= minValue then
		return minValue
	end

	local normalized = math.max(0, math.min(1, tonumber(volume) or 1))

	return minValue + (maxValue - minValue) * normalized
end

function MusicAutoPlayComponent:applyPerformanceVolume()
	local player = self:getActivePlayer()
	local musician = pg.me

	if not player or not musician then
		return
	end

	if musician:isMusicianListenMuted() then
		player:mute()

		return
	end

	player:setVolume(musician:getMusicianPerformanceVolume() / 100)
end

function MusicAutoPlayComponent:refreshVolumeSlider()
	if not self.sliderVolumeUSlider then
		return
	end

	local musician = pg.me

	if not musician then
		return
	end

	local volume = musician:getMusicianPerformanceVolume() / 100

	self.sliderVolumeUSlider:SetValueWithoutCallback(self:volumeToSlider(volume))
end

function MusicAutoPlayComponent:onVolumeChanged(value)
	local musician = pg.me

	if not musician then
		return
	end

	musician:setMusicianPerformanceVolume(self:sliderToVolume(value) * 100)
	self:refreshVolumeSlider()
end

function MusicAutoPlayComponent:closeVolumePanel()
	local panelSliderUWidget = self.panelSliderUWidget

	if panelSliderUWidget then
		panelSliderUWidget:SetActive(false)
	end
end

function MusicAutoPlayComponent:onClickVolume()
	local panelSliderUWidget = self.panelSliderUWidget

	if not panelSliderUWidget then
		return
	end

	local isActive = not panelSliderUWidget.gameObject.activeSelf

	panelSliderUWidget:SetActive(isActive)

	if isActive then
		self:refreshVolumeSlider()
	end
end

function MusicAutoPlayComponent:onMusicSelected(musicInfo)
	local player = self:getActivePlayer()

	if not musicInfo or not player then
		return
	end

	self:stopPlayback(false)
	player:setTextName(musicInfo.name)
	player:loadText(musicInfo.text or "", musicInfo.length)

	self.playInfo.musicId = musicInfo.musicId
	self.playInfo.name = musicInfo.name
	self.playInfo.textName = musicInfo.name
	self.playInfo.length = musicInfo.length
	self.playInfo.text = musicInfo.text
	self.playInfo.isSystem = musicInfo.isSystem == true
	self.playInfo.isSelfCreated = musicInfo.isSelfCreated == true
	self.playInfo.instrumentId = musicInfo.instrumentId
	self.playInfo.authorId = musicInfo.authorId
	self.playInfo.authorName = musicInfo.authorName
	self.playInfo.authorInfo = musicInfo.authorInfo
	self.playInfo.authorHeadIcon = musicInfo.authorHeadIcon
	self.playInfo.authorHeadFrame = musicInfo.authorHeadFrame

	if self.parent and self.parent.updateMusicAuthor then
		self.parent:updateMusicAuthor(self.playInfo)
	end

	self:refreshPlayerItem()
end

function MusicAutoPlayComponent:refreshPlayButtonState(isPlaying)
	if self.btnStartUButton then
		local button = self.btnStartUButton
		local playing = isPlaying == true

		button:TryChangePage("pause", playing and 1 or 0)

		button.isSelected = playing
	end

	if self.sliderUSlider then
		local interactable = isPlaying ~= true and self.playbackRequestPending ~= true

		self.sliderUSlider.interactable = interactable
		self.sliderUSlider.visualInteractable = interactable
	end
end

function MusicAutoPlayComponent:getPlayedTime()
	local playerTime
	local player = self:getActivePlayer()

	if player then
		playerTime = tonumber(player:getPlayedTime())
	end

	local currentTime = self.playbackTime or 0

	if playerTime and currentTime < playerTime then
		currentTime = playerTime
	end

	if self.isPlaybackActive then
		local startTime = self.playbackStartTime or Time.secondCache
		local elapsedTime = math.max(Time.secondCache - startTime, 0)

		currentTime = math.max(currentTime, elapsedTime)
	end

	self.playbackTime = math.max(currentTime, 0)

	return self.playbackTime
end

function MusicAutoPlayComponent:getPlayerLength()
	local playerLength
	local player = self:getActivePlayer()

	if player then
		playerLength = tonumber(player:getLength())
	end

	if playerLength and playerLength > 0 then
		return playerLength
	end

	return math.max(tonumber(self.playInfo.length) or 0, 0)
end

function MusicAutoPlayComponent:formatTime(currentTime, length)
	local currentSeconds = math.floor(math.max(currentTime or 0, 0))

	return string.format("%02d:%02d", math.floor(currentSeconds / 60), currentSeconds % 60)
end

function MusicAutoPlayComponent:onDestroy()
	local container = self.musicPlayerUContainer

	if self.player or container and container.content then
		self:stopPlayback()
	else
		self:stopPlayerUpdateTimer()
	end

	self:clearPlayerItemListeners()

	if container and container.content then
		container:DestroyContent()
	end

	self.player = nil
	self.musicPlayerUContainer = nil
	self.parent = nil

	UIComponent.onDestroy(self)
end

function MusicAutoPlayComponent:clearPlayerItemListeners()
	self.playerItemVersion = self.playerItemVersion + 1

	self:clearAutoPlayHotkeys()

	if not self.btnExitUButton then
		return
	end

	self.btnExitUButton.luaClick = nil
	self.btnStopUButton.luaClick = nil
	self.btnStartUButton.luaClick = nil
	self.btnMoreUButton.luaClick = nil
	self.btnShareUButton.luaClick = nil
	self.btnVolumeUButton.luaClick = nil
	self.btnVolumeUButton.luaNavUnfocused = nil
	self.sliderUSlider.luaValueChanged = nil
	self.sliderVolumeUSlider.luaValueChanged = nil
	self.rootUComponent = nil
	self.sliderUSlider = nil
	self.textUSDFText = nil
	self.timeUSDFText = nil
	self.btnExitUButton = nil
	self.btnStopUButton = nil
	self.btnStartUButton = nil
	self.btnMoreUButton = nil
	self.btnShareUButton = nil
	self.btnVolumeUButton = nil
	self.panelSliderUWidget = nil
	self.sliderVolumeUSlider = nil
end

return MusicAutoPlayComponent
