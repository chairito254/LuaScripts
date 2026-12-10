-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\MusicianPerformanceInfo.lua

local Class = require("Core.Framework.Class")
local CustomDict = require("Core.PropertySync.CustomDict")
local MusicianConst = require("Common.Const.MusicianConst")
local MusicianPerformanceInfo = Class.LiteClass("MusicianPerformanceInfo", CustomDict)

function MusicianPerformanceInfo:reset()
	self:stopPlayback(true)

	self.seatIndex = 0
	self.instrumentId = 0
	self.instrumentEntityId = ""
	self.performanceState = MusicianConst.PLAY_STATE.IDLE
end

function MusicianPerformanceInfo:clearInstrument()
	self:reset()
end

function MusicianPerformanceInfo:stopPlayback(clearMusic)
	self.musicStartTime = 0
	self.musicPosition = 0
	self.performanceState = self.instrumentId > 0 and MusicianConst.PLAY_STATE.READY or MusicianConst.PLAY_STATE.IDLE

	if clearMusic then
		self.musicType = MusicianConst.MUSIC_TYPE.NONE
		self.musicId = ""
		self.musicPath = ""
	end
end

function MusicianPerformanceInfo:isReady()
	if self.instrumentId <= 0 or self.performanceState == MusicianConst.PLAY_STATE.IDLE then
		return false
	end

	return self.instrumentEntityId == "" or self.seatIndex > 0
end

function MusicianPerformanceInfo:isPlaying()
	return self.performanceState == MusicianConst.PLAY_STATE.PLAYING
end

function MusicianPerformanceInfo:setInstrument(instrumentId, instrumentEntityId)
	self:stopPlayback(true)

	self.instrumentId = instrumentId
	self.instrumentEntityId = instrumentEntityId or ""
	self.seatIndex = 0
	self.performanceState = MusicianConst.PLAY_STATE.READY
end

function MusicianPerformanceInfo:setSeatIndex(seatIndex)
	self.seatIndex = seatIndex or 0

	if self.performanceState == MusicianConst.PLAY_STATE.IDLE then
		self.performanceState = MusicianConst.PLAY_STATE.READY
	end
end

function MusicianPerformanceInfo:clearSeat()
	self.seatIndex = 0

	if self:isPlaying() then
		self:stopPlayback(true)
	else
		self:setReady()
	end
end

function MusicianPerformanceInfo:setReady()
	if self.instrumentId > 0 then
		self.performanceState = MusicianConst.PLAY_STATE.READY
	end
end

function MusicianPerformanceInfo:prepareRealtime()
	if not self:isReady() then
		return false
	end

	if self.musicType ~= MusicianConst.MUSIC_TYPE.REALTIME then
		self:stopPlayback(true)

		self.musicType = MusicianConst.MUSIC_TYPE.REALTIME
	end

	self.performanceState = MusicianConst.PLAY_STATE.PLAYING

	return true
end

function MusicianPerformanceInfo:selectMusic(musicType, musicId, musicPath)
	if not self:isReady() then
		return false
	end

	self:stopPlayback(true)

	self.musicType = musicType
	self.musicId = tostring(musicId)
	self.musicPath = musicPath or ""
	self.performanceState = MusicianConst.PLAY_STATE.READY

	return true
end

function MusicianPerformanceInfo:startPlayback(playTime, serverTime)
	if not self:isReady() or self.musicType == MusicianConst.MUSIC_TYPE.NONE then
		return false
	end

	self.musicPosition = playTime
	self.musicStartTime = serverTime - playTime
	self.performanceState = MusicianConst.PLAY_STATE.PLAYING

	return true
end

function MusicianPerformanceInfo:pausePlayback(serverTime)
	if not self:isPlaying() then
		return false
	end

	self.musicPosition = math.max(0, serverTime - self.musicStartTime)
	self.performanceState = MusicianConst.PLAY_STATE.PAUSED

	return true
end

function MusicianPerformanceInfo:stopMusic()
	if self.instrumentId <= 0 then
		return false
	end

	self:stopPlayback(false)

	return true
end

return MusicianPerformanceInfo
