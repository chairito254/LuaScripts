-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientMusicianComponent.lua

local class = require("Core.Framework.Class")
local MusicianConst = require("Common.Const.MusicianConst")
local MusicianMusicInstrumentData = require("Data.musician_music_instrument_data")
local MusicianTimbreData = require("Data.musician_timbre_data")
local Time = require("Core.Common.Time")
local MusicianMusicData = require("Data.musician_music_data")
local EventConst = require("Common.Const.EventConst")
local UIConst = require("Const.UIConst")
local ClientMusicianController = require("GameApp.Musician.ClientMusicianController")
local ClientMusicianComponent = class.Component("ClientMusicianComponent")

local function sendMusicianRequest(entity, rpcName, callback, ...)
	if callback then
		local args = {
			...
		}

		args[#args + 1] = callback

		return entity:serverMsg(rpcName, unpack(args))
	end

	return entity:serverMsg(rpcName, ...)
end

function ClientMusicianComponent:ctor()
	self._musicianController = ClientMusicianController.new(self)
end

function ClientMusicianComponent:getMusicianListenVolume()
	return self._musicianController:getMusicianListenVolume()
end

function ClientMusicianComponent:setMusicianListenVolume(value)
	return self._musicianController:setMusicianListenVolume(value)
end

function ClientMusicianComponent:getMusicianPerformanceVolume()
	return self._musicianController:getMusicianPerformanceVolume()
end

function ClientMusicianComponent:setMusicianPerformanceVolume(value)
	return self._musicianController:setMusicianPerformanceVolume(value)
end

function ClientMusicianComponent:isMusicianListenMuteAll()
	return self._musicianController:isMusicianListenMuteAll()
end

function ClientMusicianComponent:setMusicianListenMuteAll(enabled)
	return self._musicianController:setMusicianListenMuteAll(enabled)
end

function ClientMusicianComponent:getMusicianListenEffectiveVolume()
	return self._musicianController:getMusicianListenEffectiveVolume()
end

function ClientMusicianComponent:isAccompanimentEnabled()
	return self._musicianController:isAccompanimentEnabled()
end

function ClientMusicianComponent:setAccompanimentEnabled(enabled)
	return self._musicianController:setAccompanimentEnabled(enabled)
end

function ClientMusicianComponent:isMusicianUidMuted(uid)
	return self._musicianController:isMusicianUidMuted(uid)
end

function ClientMusicianComponent:isMusicianListenMuted()
	return self._musicianController:isMusicianListenMuted()
end

function ClientMusicianComponent:setMusicianUidMuted(uid, muted)
	return self._musicianController:setMusicianUidMuted(uid, muted)
end

function ClientMusicianComponent:getMusicianMutedUidList()
	return self._musicianController:getMusicianMutedUidList()
end

function ClientMusicianComponent:setMusicianMutedUidList(uidList)
	return self._musicianController:setMusicianMutedUidList(uidList)
end

function ClientMusicianComponent:getMusicianPlayer()
	return self._musicianController:getMusicianPlayer()
end

function ClientMusicianComponent:scheduleMusicianPlayerSync()
	self._musicianController:scheduleMusicianPlayerSync()
end

function ClientMusicianComponent:syncMusicianPerformance()
	self._musicianController:syncMusicianPerformance()
end

function ClientMusicianComponent:syncMusicianActivity()
	self._musicianController:updateMusicianActivityFromInfo(self.musicianPerformanceInfo)
end

function ClientMusicianComponent:clearMusicianActivityState(shouldNotify)
	return self._musicianController:clearMusicianActivityState(shouldNotify)
end

function ClientMusicianComponent:rebuildMusicianActivityState()
	self._musicianController:rebuildMusicianActivityState()
end

function ClientMusicianComponent:getMusicianActivityUidList()
	return self._musicianController:getMusicianActivityUidList()
end

function ClientMusicianComponent:setMusicianAutoPlayUiActive(active)
	self._musicianController:setMusicianAutoPlayUiActive(active)
end

function ClientMusicianComponent:setMusicianMovementLocked(locked)
	self._musicianController:setMusicianMovementLocked(locked)
end

function ClientMusicianComponent:on_musicianPerformanceInfo_changed()
	self:syncMusicianPerformance()
	self:syncMusicianActivity()
	self.eventEmitter:emit(EventConst.MUSICIAN_PERFORMANCE_INFO_CHANGED, self.musicianPerformanceInfo)
end

function ClientMusicianComponent:beginMusicianPerformance(instrumentId, pos3, rotation, callback)
	return sendMusicianRequest(self, "RPC_CS_BeginMusicianPerformance", callback, instrumentId, pos3, rotation)
end

function ClientMusicianComponent:recycleMusicianInstrument(callback)
	return sendMusicianRequest(self, "RPC_CS_RecycleMusicianInstrument", callback)
end

function ClientMusicianComponent:playMusicianRealtimeNote(noteInfo, callback)
	return sendMusicianRequest(self, "RPC_CS_PlayMusicianRealtimeNote", callback, noteInfo)
end

function ClientMusicianComponent:playMusicianRealtimeMusic(payload, callback)
	return sendMusicianRequest(self, "RPC_CS_PlayMusicianRealtimeMusic", callback, payload)
end

function ClientMusicianComponent:playMusicianRealtimeBatch(noteList, callback)
	return sendMusicianRequest(self, "RPC_CS_PlayMusicianRealtimeBatch", callback, noteList)
end

function ClientMusicianComponent:selectMusicianMusic(musicType, musicId, musicPath, callback)
	return sendMusicianRequest(self, "RPC_CS_SelectMusicianMusic", callback, musicType, musicId, musicPath)
end

function ClientMusicianComponent:startMusicianMusic(playTime, callback)
	return sendMusicianRequest(self, "RPC_CS_StartMusicianMusic", callback, playTime)
end

function ClientMusicianComponent:pauseMusicianMusic(callback)
	return sendMusicianRequest(self, "RPC_CS_PauseMusicianMusic", callback)
end

function ClientMusicianComponent:stopMusicianMusic(callback)
	return sendMusicianRequest(self, "RPC_CS_StopMusicianMusic", callback)
end

function ClientMusicianComponent:onSkeletonLoaded()
	self._musicianPerformanceStartTime = nil

	self:refreshPerformance(true)
	self:syncMusicianActivity()
end

function ClientMusicianComponent:on_musicianPerformanceInfo_performanceState_changed(oldValue, newValue)
	self:refreshPerformance()
	self:syncMusicianActivity()
end

function ClientMusicianComponent:playPerformance(startTime, catchUp)
	local info = self.musicianPerformanceInfo
	local isPlaying = info and info.performanceState == MusicianConst.PLAY_STATE.PLAYING
	local hasMatchingStartTime = info and tonumber(info.musicStartTime) == startTime

	if self.isMainPlayer or not isPlaying or not hasMatchingStartTime then
		return
	end

	local isSupportedMusicType = info.musicType == MusicianConst.MUSIC_TYPE.MML or info.musicType == MusicianConst.MUSIC_TYPE.SYSTEM

	if not isSupportedMusicType then
		return
	end

	local instrument = MusicianMusicInstrumentData[tonumber(info.instrumentId) or info.instrumentId]
	local timbreId = instrument and instrument.instrument

	if not timbreId or not MusicianTimbreData[timbreId] then
		return
	end

	local controller = self._musicianController

	if not controller then
		return
	end

	controller:syncMusicianPlayer(info)

	local player = controller:getMusicianPlayer()

	if not player then
		return
	end

	player:setTimbre(timbreId)

	local musicPosition = math.max(0, tonumber(info.musicPosition) or 0)
	local remoteStartTime = startTime + musicPosition + MusicianConst.REMOTE_PLAY_DELAY_SECONDS
	local elapsed = musicPosition

	if catchUp then
		elapsed = elapsed + math.max(0, Time.secondCache - remoteStartTime)
	end

	local startTimeTicks = math.floor(elapsed * CS.System.TimeSpan.TicksPerSecond)
	local text = info.musicPath or ""
	local musicId = tonumber(info.musicId)

	if musicId then
		local musicData = MusicianMusicData[musicId]

		text = musicData and musicData.txt or ""
	end

	player:loadText(text)

	if not controller:applyMusicianListenSettings() then
		return
	end

	player:setPlayParams(0, startTimeTicks)

	local played = player:play()

	if played then
		self._musicianPerformanceStartTime = startTime
	end
end

function ClientMusicianComponent:stopPerformance()
	local controller = self._musicianController
	local player = controller and controller:getMusicianPlayer()

	if player then
		player:stop()
	end
end

function ClientMusicianComponent:refreshPerformance(catchUp)
	if self._musicianPerformanceTimer then
		self:removeTimer(self._musicianPerformanceTimer)

		self._musicianPerformanceTimer = nil
	end

	local info = self.musicianPerformanceInfo
	local startTime = info and tonumber(info.musicStartTime) or 0
	local musicPosition = info and math.max(0, tonumber(info.musicPosition) or 0) or 0

	if self.isMainPlayer then
		return
	end

	if not info or info.performanceState ~= MusicianConst.PLAY_STATE.PLAYING or startTime <= 0 then
		self:stopPerformance()

		self._musicianPerformanceStartTime = nil

		return
	end

	if self._musicianPerformanceStartTime == startTime then
		return
	end

	if self._musicianPerformanceStartTime then
		self:stopPerformance()

		self._musicianPerformanceStartTime = nil
	end

	if not self.eModel then
		return
	end

	local remotePlayTime = startTime + musicPosition + MusicianConst.REMOTE_PLAY_DELAY_SECONDS
	local delay = remotePlayTime - Time.secondCache

	if delay > 0 then
		self._musicianPerformanceTimer = self:addTimer(delay, function()
			self._musicianPerformanceTimer = nil

			self:playPerformance(startTime, catchUp)
		end)

		return
	end

	self:playPerformance(startTime, catchUp)
end

function ClientMusicianComponent:addMusicianRealtimeHandler(handler)
	self._musicianController:addMusicianRealtimeHandler(handler)
end

function ClientMusicianComponent:removeMusicianRealtimeHandler(handler)
	self._musicianController:removeMusicianRealtimeHandler(handler)
end

function ClientMusicianComponent:RPC_SC_OnMusicianRealtimeMusic(payload)
	self._musicianController:onRealtimePayload(payload)
end

function ClientMusicianComponent:destroy()
	if self._musicianPerformanceTimer then
		self:removeTimer(self._musicianPerformanceTimer)

		self._musicianPerformanceTimer = nil
	end

	if self._musicianController then
		self._musicianController:markMusicianActivityEnded()
	end

	self:stopPerformance()

	self._musicianPerformanceStartTime = nil
	self._musicianRealtimeHandlers = nil

	if self._musicianController then
		self._musicianController:destroy()

		self._musicianController = nil
	end
end

function ClientMusicianComponent:isMusicModeActive()
	local uiAdapter = pg.global.ui

	if not uiAdapter or not uiAdapter.tryGetCtrlByUid then
		return false
	end

	local musicMainCtrl = uiAdapter:tryGetCtrlByUid(UIConst.UI_ID_MUSIC_MAIN)

	return musicMainCtrl ~= nil and musicMainCtrl.isMusicModeActive ~= nil and musicMainCtrl:isMusicModeActive() == true
end

function ClientMusicianComponent:isMusicAutoPlayModeActive()
	local uiAdapter = pg.global.ui

	if not uiAdapter or not uiAdapter.tryGetCtrlByUid then
		return false
	end

	local musicMainCtrl = uiAdapter:tryGetCtrlByUid(UIConst.UI_ID_MUSIC_MAIN)

	return musicMainCtrl ~= nil and musicMainCtrl.isMusicAutoPlayModeActive ~= nil and musicMainCtrl:isMusicAutoPlayModeActive() == true
end

return ClientMusicianComponent
