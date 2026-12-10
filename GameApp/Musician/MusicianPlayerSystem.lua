-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Musician\\MusicianPlayerSystem.lua

local SystemBase = require("GameApp.Core.SystemBase")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Class = require("Core.Framework.Class")
local MusicianPlayer = require("GameApp.Musician.MusicianPlayer")
local AudioConst = require("Const.AudioConst")
local Time = require("Core.Common.Time")
local AUDIO_STATE_REFRESH_INTERVAL = 0.2
local AUDIO_STATE_DEAD_TIME = 0.4
local AUDIO_STATE_TIMER_IDLE_TIME = 5
local MusicianPlayerSystem = Class.LightClass("MusicianPlayerSystem", SystemBase)

function MusicianPlayerSystem:onCtor()
	self.players = {}
	self.audioStateActive = false
	self.audioStateDeadTime = 0
	self.audioStateTimerIdleDeadTime = 0
	self.audioStateRefreshTimer = nil
end

function MusicianPlayerSystem:startAudioStateRefreshTimer()
	if self.audioStateRefreshTimer then
		return
	end

	self.audioStateRefreshTimer = self:startTimer(CallbackHandler(self, "refreshAudioState"), AUDIO_STATE_REFRESH_INTERVAL, true)
end

function MusicianPlayerSystem:stopAudioStateRefreshTimer()
	if not self.audioStateRefreshTimer then
		return
	end

	self:killTimer(self.audioStateRefreshTimer)

	self.audioStateRefreshTimer = nil
end

function MusicianPlayerSystem:bindPlayer(player)
	player:setActivityCallback(CallbackHandler(self, "onPlayerAudioActivityChanged"))
end

function MusicianPlayerSystem:onPlayerAudioActivityChanged(isActive, stateChanged)
	if isActive then
		self.audioStateDeadTime = Time.secondCache + AUDIO_STATE_DEAD_TIME
		self.audioStateTimerIdleDeadTime = 0

		self:startAudioStateRefreshTimer()
	end

	if stateChanged == true then
		self:refreshAudioState()
	end
end

function MusicianPlayerSystem:refreshAudioState()
	local isActive = false

	for _, player in pairs(self.players) do
		player:refreshAudioActivity(false)

		if player:isAudioActive() then
			isActive = true

			break
		end
	end

	if not isActive and Time.secondCache < self.audioStateDeadTime then
		isActive = true
	end

	if isActive then
		self.audioStateTimerIdleDeadTime = 0

		self:startAudioStateRefreshTimer()
	else
		self.audioStateDeadTime = 0

		if self.audioStateRefreshTimer and self.audioStateTimerIdleDeadTime <= 0 then
			self.audioStateTimerIdleDeadTime = Time.secondCache + AUDIO_STATE_TIMER_IDLE_TIME
		end

		local isIdleTimerExpired = self.audioStateRefreshTimer and Time.secondCache >= self.audioStateTimerIdleDeadTime

		if isIdleTimerExpired then
			self:stopAudioStateRefreshTimer()

			self.audioStateTimerIdleDeadTime = 0
		end
	end

	if self.audioStateActive == isActive then
		return
	end

	self.audioStateActive = isActive

	if isActive then
		pg.game.audio:trySetState(AudioConst.STATE_GROUP_BGM_VOLUME, AudioConst.ATTENUATION_STATE_ID_PERFORMANCE, self:getClassType())
	else
		pg.game.audio:trySetState(AudioConst.STATE_GROUP_BGM_VOLUME, AudioConst.ATTENUATION_STATE_ID_NORMAL, self:getClassType())
	end
end

function MusicianPlayerSystem:createPlayer(entityId, instId, fixedLocation, uiTypeDefine)
	if not entityId then
		return
	end

	local playerId = tostring(entityId)

	self:destroyPlayerById(playerId)

	local player = MusicianPlayer.new(nil, playerId)

	player:setTimbre(instId or 1001)
	player:preloadEventBank()

	self.players[playerId] = player

	self:bindPlayer(player)

	return player
end

function MusicianPlayerSystem:createActorPlayer(actorId, instId, location)
	if not actorId then
		return
	end

	local playerId = tostring(actorId)

	self:destroyPlayerById(playerId)

	local player = MusicianPlayer.new(nil, playerId)

	player:setTimbre(instId or 1001)
	player:preloadEventBank()

	self.players[playerId] = player

	self:bindPlayer(player)

	return player
end

function MusicianPlayerSystem:getPlayerById(id)
	return self.players and id and self.players[tostring(id)]
end

function MusicianPlayerSystem:destroyPlayerById(id)
	if not id then
		return
	end

	local playerId = tostring(id)
	local player = self.players[playerId]

	self.players[playerId] = nil

	if player then
		player:destroy()
	end
end

function MusicianPlayerSystem:onClear()
	for _, player in pairs(self.players) do
		player:destroy()
	end

	self.players = {}

	self:refreshAudioState()
end

function MusicianPlayerSystem:onSceneLoaded()
	if pg.me and pg.me.rebuildMusicianActivityState then
		pg.me:rebuildMusicianActivityState()
	end
end

function MusicianPlayerSystem:onSceneUnloaded()
	if pg.me and pg.me.clearMusicianActivityState then
		pg.me:clearMusicianActivityState()
	end

	self:onClear()
end

function MusicianPlayerSystem:onDestroy()
	self:onClear()
	self:stopAudioStateRefreshTimer()
	MusicianPlayerSystem.super.onDestroy(self)
end

return MusicianPlayerSystem
