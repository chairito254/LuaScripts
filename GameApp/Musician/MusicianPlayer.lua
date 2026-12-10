-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Musician\\MusicianPlayer.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local MusicianMusicData = require("Data.musician_music_data")
local MusicianTimbreData = require("Data.musician_timbre_data")
local Time = require("Core.Common.Time")
local MusicianPlayer = Class.LightClass("MusicianPlayer")

function MusicianPlayer:ctor(player, ownerId)
	self.player = player
	self.ownerId = ownerId
	self.noteIds = {}
	self.volume = 1
	self.lengthTicks = 0
	self.channel = 0
	self.midiOffset = 12
	self.maxTracks = 0
	self.accompanimentEnabled = true
	self.startTimeTicks = 0
	self.text = nil
	self.textLength = 0
	self.playbackTime = 0
	self.playbackStartTime = nil
	self.isPlaybackActive = false
	self.stopCallback = nil
	self.activityCallback = nil
	self.audioActive = false
end

function MusicianPlayer:getEntity()
	if self.player and self.player.eModel then
		return self.player
	end

	return self.ownerId and pg.getEntity(self.ownerId)
end

function MusicianPlayer:getEModel()
	local entity = self:getEntity()

	if not entity then
		return nil
	end

	entity:addEModelComponent(Const.COMPONENT_MUSICIAN)

	return entity.eModel
end

function MusicianPlayer:applyOutputBusVolume(volume)
	local entity = self:getEntity()

	if not entity then
		return false
	end

	if self.text == nil then
		local eModel = self:getEModel()

		if not eModel or not eModel.SetVolume then
			return false
		end

		return eModel:SetVolume(Const.COMPONENT_MUSICIAN, volume)
	end

	if not entity.setSoundOutputBusVolume then
		return false
	end

	return entity:setSoundOutputBusVolume(volume)
end

function MusicianPlayer:setTextName(name)
	return
end

function MusicianPlayer:getInstrumentType()
	return 1
end

function MusicianPlayer:loadText(text, length)
	self.text = text
	self.textLength = tonumber(length) or 0
	self.playbackTime = 0
	self.playbackStartTime = nil
	self.startTimeTicks = 0

	if self.text ~= nil then
		local eModel = self:getEModel()

		if eModel and eModel.SetVolume then
			eModel:SetVolume(Const.COMPONENT_MUSICIAN, 1)
		end
	end
end

function MusicianPlayer:play()
	local eModel = self:getEModel()

	if not eModel or not self.eventName or not self.text then
		return false
	end

	self:clearRealtimeNotesForScore(eModel)

	local result = eModel:PlayMml(Const.COMPONENT_MUSICIAN, self.eventName, self.text, self:getPlayMaxTracks(), self.midiOffset, self.startTimeTicks)

	if result then
		self.playbackStartTime = Time.secondCache - (self.startTimeTicks or 0) / 10000000
		self.isPlaybackActive = true

		self:refreshAudioActivity(true, true)
	else
		self:refreshAudioActivity()
	end

	return result
end

function MusicianPlayer:playById(id)
	local eModel = self:getEModel()

	if not eModel or not self.eventName or not id then
		return false
	end

	local musicData = MusicianMusicData[id]

	if musicData then
		self:clearRealtimeNotesForScore(eModel)

		self.textLength = tonumber(musicData.time) or 0

		local result = eModel:PlayMml(Const.COMPONENT_MUSICIAN, self.eventName, musicData.txt or "", self:getPlayMaxTracks(), self.midiOffset, self.startTimeTicks)

		if result then
			self.playbackStartTime = Time.secondCache - (self.startTimeTicks or 0) / 10000000
			self.isPlaybackActive = true

			self:refreshAudioActivity(true, true)
		else
			self:refreshAudioActivity()
		end

		return result
	end

	return false
end

function MusicianPlayer:clearRealtimeNotesForScore(eModel)
	for _, noteIds in pairs(self.noteIds) do
		for _, noteId in pairs(noteIds) do
			eModel:StopNote(Const.COMPONENT_MUSICIAN, noteId)
		end
	end

	self.noteIds = {}
end

function MusicianPlayer:setPlayParams(maxTracks, startTimeTicks)
	self.maxTracks = maxTracks
	self.startTimeTicks = startTimeTicks
end

function MusicianPlayer:getPlayMaxTracks()
	return self.accompanimentEnabled and self.maxTracks or 1
end

function MusicianPlayer:isAccompanimentEnabled()
	return self.accompanimentEnabled == true
end

function MusicianPlayer:setAccompanimentEnabled(enabled)
	local nextEnabled = enabled == true

	if self.accompanimentEnabled == nextEnabled then
		return nextEnabled
	end

	self.accompanimentEnabled = nextEnabled

	if not self.isPlaybackActive or not self.text then
		return nextEnabled
	end

	local position = self:getPlayedTime()

	self:stop()

	self.startTimeTicks = math.floor(position * 10000000)

	self:play()
	self:applyOutputBusVolume(self.muted and 0 or self.volume)

	return nextEnabled
end

function MusicianPlayer:setStopCallback(callback)
	self.stopCallback = callback
end

function MusicianPlayer:setActivityCallback(callback)
	self.activityCallback = callback

	self:refreshAudioActivity()
end

function MusicianPlayer:isAudioActive()
	if self.isPlaybackActive then
		local length = self:getLength()

		if length <= 0 or length > self:getPlayedTime() then
			return true
		end
	end

	for _, noteIds in pairs(self.noteIds) do
		if next(noteIds) then
			return true
		end
	end

	return false
end

function MusicianPlayer:refreshAudioActivity(shouldNotify, forceNotify)
	local active = self:isAudioActive()
	local stateChanged = self.audioActive ~= active

	if not stateChanged and not forceNotify then
		return
	end

	self.audioActive = active

	if shouldNotify ~= false and self.activityCallback then
		self.activityCallback(active, stateChanged)
	end
end

function MusicianPlayer:setAudioRes(audioResId)
	self.audioResId = audioResId
end

function MusicianPlayer:setInstrumentProp(areaCnt, areaParams)
	self.instrumentAreaCount = areaCnt or 0
	self.instrumentAreaParams = areaParams or {}
end

function MusicianPlayer:seek(seekTime)
	local position = math.max(tonumber(seekTime) or 0, 0)

	self.playbackTime = position
	self.startTimeTicks = math.floor(position * 10000000)

	if self.isPlaybackActive and self.text then
		self:play()
	end
end

function MusicianPlayer:stop()
	local eModel = self:getEModel()

	if eModel then
		eModel:StopMml(Const.COMPONENT_MUSICIAN)
	end

	self.playbackTime = self:getPlayedTime()
	self.playbackStartTime = nil
	self.isPlaybackActive = false

	self:applyOutputBusVolume(self.muted and 0 or 1)
	self:refreshAudioActivity()

	if self.stopCallback then
		self.stopCallback()
	end
end

function MusicianPlayer:mute()
	if not self.muted then
		self.muted = true
		self.mutedVolume = self.volume
	end

	local eModel = self:getEModel()

	if eModel then
		eModel:Mute(Const.COMPONENT_MUSICIAN)
	end

	self:applyOutputBusVolume(0)
end

function MusicianPlayer:unmute()
	if not self.muted then
		return
	end

	self.muted = false
	self.volume = self.mutedVolume or self.volume or 1

	local eModel = self:getEModel()

	if eModel then
		eModel:Unmute(Const.COMPONENT_MUSICIAN)
	end

	self:applyOutputBusVolume(self.volume)
end

function MusicianPlayer:destroy()
	local entity = self:getEntity()

	self:applyOutputBusVolume(1)

	if entity and entity.eModel then
		entity:delEModelComponent(Const.COMPONENT_MUSICIAN)
	end

	self.player = nil
	self.ownerId = nil
	self.noteIds = {}
	self.text = nil
	self.textLength = 0
	self.stopCallback = nil
	self.isPlaybackActive = false

	self:refreshAudioActivity()

	self.activityCallback = nil
end

function MusicianPlayer:playNote(range, code, keyChannel)
	local isLocalManual = self:getEntity() == pg.me
	local eventName, octave, noteType, volume, lengthTicks, channel, midiOffset = self:buildNoteParams(range, code, keyChannel)

	if not eventName then
		return -1
	end

	local eModel = self:getEModel()

	if not eModel then
		return -1
	end

	if isLocalManual then
		volume = 1

		self:applyOutputBusVolume(self.muted and 0 or 1)
	end

	local noteId = eModel:PlayNote(Const.COMPONENT_MUSICIAN, eventName, octave, noteType, volume, lengthTicks, channel, midiOffset)

	if noteId > 0 then
		local noteIds = self.noteIds[range]

		if not noteIds then
			noteIds = {}
			self.noteIds[range] = noteIds
		end

		noteIds[code] = noteId

		self:refreshAudioActivity(true, true)
	end

	return noteId
end

function MusicianPlayer:buildNoteParams(range, code, channel)
	if not self.eventName or not range or not code then
		return nil
	end

	return self.eventName, range, code, channel ~= nil and 1 or self.volume, self.lengthTicks, channel or self.channel, self.midiOffset
end

function MusicianPlayer:setNoteParams(lengthTicks, channel, midiOffset)
	self.lengthTicks = lengthTicks
	self.channel = channel
	self.midiOffset = midiOffset
end

function MusicianPlayer:releaseNote(range, code)
	if not range or not code then
		return false
	end

	local noteIds = self.noteIds[range]
	local noteId = noteIds and noteIds[code]

	if not noteId then
		return false
	end

	local eModel = self:getEModel()

	if not eModel then
		return false
	end

	local released = eModel:StopNote(Const.COMPONENT_MUSICIAN, noteId)

	if released then
		noteIds[code] = nil

		self:refreshAudioActivity()
	end

	return released
end

function MusicianPlayer:releaseAllNote()
	local eModel = self:getEModel()

	if eModel then
		eModel:StopAll(Const.COMPONENT_MUSICIAN)
	end

	self.noteIds = {}

	self:refreshAudioActivity()
end

function MusicianPlayer:preloadEventBank()
	local eModel = self:getEModel()

	if not eModel then
		return false
	end

	return eModel:PreloadEventBank(Const.COMPONENT_MUSICIAN, self.eventName) == true
end

function MusicianPlayer:setNoErr(state)
	self.noErr = state == true
end

function MusicianPlayer:setSkillInfo(range, speed, channelCnt, errRate)
	self.skillInfo = {
		range = range,
		speed = speed,
		channelCnt = channelCnt,
		errRate = errRate
	}
end

function MusicianPlayer:createSubPlayer(timbreId)
	local subPlayer = MusicianPlayer.new(nil, self.ownerId)

	subPlayer:setTimbre(timbreId)
	subPlayer:preloadEventBank()

	self.subPlayers = self.subPlayers or {}
	self.subPlayers[#self.subPlayers + 1] = subPlayer

	return subPlayer
end

function MusicianPlayer:clearSubPlayers()
	for _, subPlayer in ipairs(self.subPlayers or {}) do
		subPlayer:destroy()
	end

	self.subPlayers = {}
end

function MusicianPlayer:setInstrument(instId)
	self.instrumentId = instId
end

function MusicianPlayer:setTimbre(timbreId)
	local timbreConfig = MusicianTimbreData[timbreId]

	self.timbreId = timbreId
	self.eventName = timbreConfig and timbreConfig.event or "Play_Instrument_Piano"
end

function MusicianPlayer:getPlayedTime()
	if not self.isPlaybackActive then
		return math.max(self.playbackTime or 0, 0)
	end

	local startTime = self.playbackStartTime or Time.secondCache
	local elapsed = math.max(Time.secondCache - startTime, 0)

	self.playbackTime = math.min(elapsed, self.textLength > 0 and self.textLength or elapsed)

	return self.playbackTime
end

function MusicianPlayer:getLength()
	return math.max(self.textLength or 0, 0)
end

function MusicianPlayer:isPlaying()
	return self.isPlaybackActive == true
end

function MusicianPlayer:setVolume(volume)
	local value = math.max(0, math.min(tonumber(volume) or 1, 1))

	if value == 0 then
		self.volume = value
		self.mutedVolume = value

		self:mute()

		return
	end

	if self.muted then
		self:unmute()
	end

	self.volume = value

	self:applyOutputBusVolume(value)
end

function MusicianPlayer:getVolume()
	return self.volume or 1
end

return MusicianPlayer
