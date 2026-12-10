-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Musician\\ClientMusicianController.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Time = require("Core.Common.Time")
local MusicianUtils = require("Common.Utils.MusicianUtils")
local AnimationUtils = require("Common.Utils.AnimationUtils")
local MusicianInstrumentData = require("Data.musician_music_instrument_data")
local MusicianConst = require("Common.Const.MusicianConst")
local ClientConst = require("Const.ClientConst")
local MessageName = require("Const.MessageName")
local EntityManager = require("Core.Common.EntityManager")
local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local cmsgpack = require("cmsgpack")
local TimerManager = require("Core.Timer.TimerManager")
local ClientModelUtils = require("Utils.ClientModelUtils")
local HotkeyConst = require("Const.HotkeyConst")
local Vector3 = Vector3
local logger = LoggerManager.getLogger("ClientMusicianController")
local MUSICIAN_ATTACH_PREFIX = "MusicianInstrument_"
local DEFAULT_MUSICIAN_LISTEN_VOLUME = 100
local DEFAULT_MUSICIAN_PERFORMANCE_VOLUME = 100
local MIN_MUSICIAN_LISTEN_VOLUME = 0
local MAX_MUSICIAN_LISTEN_VOLUME = 100
local MIN_MUSICIAN_PERFORMANCE_VOLUME = 0
local MAX_MUSICIAN_PERFORMANCE_VOLUME = 100
local DEFAULT_MUSICIAN_ACCOMPANIMENT_ENABLED = true
local MUSICIAN_ACTIVITY_TIMEOUT = 10
local MUSICIAN_ACTIVITY_CHECK_INTERVAL = 1
local MUSICIAN_ACTIVITY_STATE = {
	EXPIRED = 2,
	ACTIVE = 1,
	ENDED = 0
}
local MUSICIAN_ACTION_PHASE = {
	PLAY = "play",
	IDLE = "idle",
	EXIT = "exit",
	ENTER = "enter"
}

local function getInstrumentAttachmentPosition(config)
	return Vector3.New(config.xOffset or 0, 0, MusicianUtils.getPlacementDistance(config))
end

local function normalizeMusicianUid(uid)
	local key = tostring(uid or "")

	return key ~= "" and key or nil
end

local function getMusicianActivityOwner()
	local listener = pg.me

	return listener and listener._musicianController
end

local ClientMusicianController = Class.LightClass("ClientMusicianController")

function ClientMusicianController:ctor(entity)
	self.entity = entity
	self._playerId = nil
	self._playerTimbreId = nil
	self._actionPhase = nil
	self._actionTimer = nil
	self._actionToken = 0
	self._actionInstrumentId = nil
	self._actionConfig = nil
	self._syncTimer = nil
	self._attachmentIds = {}
	self._attachmentInstrumentId = nil
	self._movementLocked = false
	self._realtimeHandlers = {}
	self._lastRealtimeSequence = 0
	self._realtimeNoteQueue = {}
	self._realtimePlaybackTimer = nil
	self._musicianListenVolume = nil
	self._musicianPerformanceVolume = nil
	self._musicianListenMuteAll = nil
	self._musicianAccompanimentEnabled = nil
	self._musicianMutedUidSet = {}
	self._musicianActivityStateByUid = {}
	self._musicianActivityLastSeenByUid = {}
	self._musicianActivityUidList = {}
	self._musicianActivityUidListDirty = false
	self._musicianAutoPlayUiActive = false
	self._musicianActivityTimer = nil
end

function ClientMusicianController:getMusicianPlayer()
	local playerSystem = pg.game and pg.game.musicianPlayerSystem

	return playerSystem and self._playerId and playerSystem:getPlayerById(self._playerId)
end

function ClientMusicianController:syncScorePlayback(info, catchUp)
	local state = MusicianConst.PLAY_STATE
	local player = self:getMusicianPlayer()

	if info.performanceState ~= state.PLAYING or info.musicStartTime <= 0 or info.musicType == MusicianConst.MUSIC_TYPE.REALTIME then
		self._scoreStartTime = nil

		if player and player:isPlaying() then
			player:stop()
		end

		if player and (info.performanceState == state.PAUSED or info.performanceState == state.READY) then
			player:seek(info.performanceState == state.PAUSED and info.musicPosition or 0)
		end

		return
	end

	local text, length
	local musicId = tonumber(info.musicId)

	if info.musicType == MusicianConst.MUSIC_TYPE.SYSTEM or not info.ensemble and musicId then
		local music = MusicianMusicData[musicId]

		text, length = music and music.txt, music and music.time
	elseif info.musicType == MusicianConst.MUSIC_TYPE.MML and (not info.ensemble or info.musicPath:match("^%s*[Mm][Mm][Ll]@")) then
		text = info.musicPath
	end

	if not text or text == "" then
		if player and player:isPlaying() then
			player:stop()
		end

		self._scoreStartTime = nil

		return
	end

	if not player or not self.entity.eModel then
		return
	end

	local startTime = info.musicStartTime + info.playbackDelay

	if self._scoreStartTime == startTime and player.text == text and player:isPlaying() then
		return
	end

	if player:isPlaying() then
		player:stop()
	end

	self._scoreStartTime = nil

	if not player:preloadEventBank() then
		self:scheduleMusicianPlayerSync()

		return
	end

	local position = info.musicPosition

	if catchUp then
		position = math.max(position, Time.secondCache - startTime)
	end

	player:loadText(text, length)
	player:seek(position)
	self:applyMusicianListenSettings(info)

	if player:play() then
		self._scoreStartTime = startTime
	end
end

function ClientMusicianController:getMusicianPlayerId(info)
	local entity = self.entity

	if not entity then
		return nil
	end

	local musicType = info and info.musicType
	local isAutomaticMusic = musicType == MusicianConst.MUSIC_TYPE.MML or musicType == MusicianConst.MUSIC_TYPE.SYSTEM

	if isAutomaticMusic or not info or info.instrumentEntityId == "" then
		return tostring(entity.id)
	end

	return tostring(info.instrumentEntityId)
end

function ClientMusicianController:ensureMusicianListenSettingsLoaded()
	local settingsLoaded = self._musicianListenVolume ~= nil and self._musicianPerformanceVolume ~= nil and self._musicianListenMuteAll ~= nil and self._musicianAccompanimentEnabled ~= nil

	if settingsLoaded then
		return
	end

	local setting = pg.game and pg.game.setting

	self._musicianListenVolume = setting and setting:getInt(ClientConst.PrefKey.MusicianListenVolume, DEFAULT_MUSICIAN_LISTEN_VOLUME) or DEFAULT_MUSICIAN_LISTEN_VOLUME
	self._musicianPerformanceVolume = setting and setting:getInt(ClientConst.PrefKey.MusicianPerformanceVolume, DEFAULT_MUSICIAN_PERFORMANCE_VOLUME) or DEFAULT_MUSICIAN_PERFORMANCE_VOLUME
	self._musicianListenMuteAll = setting and setting:getBool(ClientConst.PrefKey.MusicianListenMuteAll, false) or false

	if setting then
		self._musicianAccompanimentEnabled = setting:getBool(ClientConst.PrefKey.MusicianListenAccompaniment, DEFAULT_MUSICIAN_ACCOMPANIMENT_ENABLED)
	else
		self._musicianAccompanimentEnabled = DEFAULT_MUSICIAN_ACCOMPANIMENT_ENABLED
	end

	self._musicianListenVolume = math.max(MIN_MUSICIAN_LISTEN_VOLUME, math.min(MAX_MUSICIAN_LISTEN_VOLUME, tonumber(self._musicianListenVolume) or DEFAULT_MUSICIAN_LISTEN_VOLUME))
	self._musicianPerformanceVolume = math.max(MIN_MUSICIAN_PERFORMANCE_VOLUME, math.min(MAX_MUSICIAN_PERFORMANCE_VOLUME, tonumber(self._musicianPerformanceVolume) or DEFAULT_MUSICIAN_PERFORMANCE_VOLUME))
end

function ClientMusicianController:getMusicianListenVolume()
	self:ensureMusicianListenSettingsLoaded()

	return self._musicianListenVolume
end

function ClientMusicianController:setMusicianListenVolume(value)
	self:ensureMusicianListenSettingsLoaded()

	self._musicianListenVolume = math.floor(math.max(MIN_MUSICIAN_LISTEN_VOLUME, math.min(MAX_MUSICIAN_LISTEN_VOLUME, tonumber(value) or DEFAULT_MUSICIAN_LISTEN_VOLUME)) + 0.5)

	if pg.game and pg.game.setting then
		pg.game.setting:setInt(ClientConst.PrefKey.MusicianListenVolume, self._musicianListenVolume)
	end

	self:refreshAllMusicianListenSettings()

	return self._musicianListenVolume
end

function ClientMusicianController:getMusicianPerformanceVolume()
	self:ensureMusicianListenSettingsLoaded()

	return self._musicianPerformanceVolume
end

function ClientMusicianController:setMusicianPerformanceVolume(value)
	self:ensureMusicianListenSettingsLoaded()

	self._musicianPerformanceVolume = math.floor(math.max(MIN_MUSICIAN_PERFORMANCE_VOLUME, math.min(MAX_MUSICIAN_PERFORMANCE_VOLUME, tonumber(value) or DEFAULT_MUSICIAN_PERFORMANCE_VOLUME)) + 0.5)

	if pg.game and pg.game.setting then
		pg.game.setting:setInt(ClientConst.PrefKey.MusicianPerformanceVolume, self._musicianPerformanceVolume)
	end

	self:refreshMusicianListenSettings()

	return self._musicianPerformanceVolume
end

function ClientMusicianController:isMusicianListenMuteAll()
	self:ensureMusicianListenSettingsLoaded()

	return self._musicianListenMuteAll == true
end

function ClientMusicianController:setMusicianListenMuteAll(enabled)
	self:ensureMusicianListenSettingsLoaded()

	self._musicianListenMuteAll = enabled == true

	if pg.game and pg.game.setting then
		pg.game.setting:setBool(ClientConst.PrefKey.MusicianListenMuteAll, self._musicianListenMuteAll)
	end

	self:refreshAllMusicianListenSettings()

	return self._musicianListenMuteAll
end

function ClientMusicianController:getMusicianListenEffectiveVolume()
	if self:isMusicianListenMuteAll() then
		return 0
	end

	return self:getMusicianListenVolume()
end

function ClientMusicianController:isAccompanimentEnabled()
	self:ensureMusicianListenSettingsLoaded()

	return self._musicianAccompanimentEnabled == true
end

function ClientMusicianController:setAccompanimentEnabled(enabled)
	self:ensureMusicianListenSettingsLoaded()

	self._musicianAccompanimentEnabled = enabled == true

	if pg.game and pg.game.setting then
		pg.game.setting:setBool(ClientConst.PrefKey.MusicianListenAccompaniment, self._musicianAccompanimentEnabled)
	end

	self:refreshAllMusicianListenSettings()

	return self._musicianAccompanimentEnabled
end

function ClientMusicianController:isMusicianUidMuted(uid)
	local key = normalizeMusicianUid(uid)

	return key ~= nil and self._musicianMutedUidSet[key] == true
end

function ClientMusicianController:setMusicianUidMuted(uid, muted)
	local key = normalizeMusicianUid(uid)

	if key == nil then
		return false
	end

	if muted == true then
		self._musicianMutedUidSet[key] = true
	else
		self._musicianMutedUidSet[key] = nil
	end

	self:refreshAllMusicianListenSettings()

	return self._musicianMutedUidSet[key] == true
end

function ClientMusicianController:getMusicianMutedUidList()
	local uidList = {}

	for uid in pairs(self._musicianMutedUidSet) do
		uidList[#uidList + 1] = uid
	end

	table.sort(uidList)

	return uidList
end

function ClientMusicianController:setMusicianMutedUidList(uidList)
	self._musicianMutedUidSet = {}

	for _, uid in ipairs(uidList or {}) do
		local key = normalizeMusicianUid(uid)

		if key ~= nil then
			self._musicianMutedUidSet[key] = true
		end
	end

	self:refreshAllMusicianListenSettings()

	return self:getMusicianMutedUidList()
end

function ClientMusicianController:setMusicianActivityState(uid, state, shouldNotify)
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:setMusicianActivityState(uid, state, shouldNotify)

		return
	end

	local key = normalizeMusicianUid(uid)

	if key == nil then
		return
	end

	local previousState = self._musicianActivityStateByUid[key]

	self._musicianActivityStateByUid[key] = state

	local wasActive = previousState == MUSICIAN_ACTIVITY_STATE.ACTIVE
	local isActive = state == MUSICIAN_ACTIVITY_STATE.ACTIVE

	if wasActive ~= isActive then
		self._musicianActivityUidListDirty = true
	end

	if state ~= MUSICIAN_ACTIVITY_STATE.ACTIVE then
		self._musicianActivityLastSeenByUid[key] = nil
	end

	self:ensureMusicianActivityTimer()

	local shouldStopActivityTimer = state ~= MUSICIAN_ACTIVITY_STATE.ACTIVE and next(self._musicianActivityLastSeenByUid) == nil

	if shouldStopActivityTimer then
		self:stopMusicianActivityTimer()
	end

	if shouldNotify == true and previousState ~= state then
		self:notifyMusicianActivityChanged()
	end
end

function ClientMusicianController:setMusicianAutoPlayUiActive(active)
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:setMusicianAutoPlayUiActive(active)

		return
	end

	local isActive = active == true

	if self._musicianAutoPlayUiActive == isActive then
		return
	end

	self._musicianAutoPlayUiActive = isActive

	local uid = self.entity and self.entity.uid
	local key = normalizeMusicianUid(uid)

	if key ~= nil then
		if isActive then
			self._musicianActivityLastSeenByUid[key] = nil
		end

		self:setMusicianActivityState(uid, isActive and MUSICIAN_ACTIVITY_STATE.ACTIVE or MUSICIAN_ACTIVITY_STATE.ENDED, false)
	end

	self:notifyMusicianActivityChanged()
end

function ClientMusicianController:recordMusicianActivity(uid)
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:recordMusicianActivity(uid)

		return
	end

	local key = normalizeMusicianUid(uid)

	if key == nil then
		return
	end

	local previousState = self._musicianActivityStateByUid[key]

	self._musicianActivityStateByUid[key] = MUSICIAN_ACTIVITY_STATE.ACTIVE
	self._musicianActivityLastSeenByUid[key] = Time.secondCache

	if previousState ~= MUSICIAN_ACTIVITY_STATE.ACTIVE then
		self._musicianActivityUidListDirty = true
	end

	self:ensureMusicianActivityTimer()

	if previousState ~= MUSICIAN_ACTIVITY_STATE.ACTIVE then
		self:notifyMusicianActivityChanged()
	end
end

function ClientMusicianController:notifyMusicianActivityChanged()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:notifyMusicianActivityChanged()

		return
	end

	facade:SendMessageCommand(MessageName.MUSICIAN_PERFORMANCE_ACTIVITY_CHANGED)
end

function ClientMusicianController:ensureMusicianActivityTimer()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:ensureMusicianActivityTimer()

		return
	end

	local hasActivityTimer = self._musicianActivityTimer ~= nil
	local hasRealtimeActivity = next(self._musicianActivityLastSeenByUid) ~= nil

	if hasActivityTimer or not hasRealtimeActivity then
		return
	end

	self._musicianActivityTimer = TimerManager.addRepeatTimer(MUSICIAN_ACTIVITY_CHECK_INTERVAL, CallbackHandler(self, "checkMusicianActivityTimer"))
end

function ClientMusicianController:stopMusicianActivityTimer()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:stopMusicianActivityTimer()

		return
	end

	if next(self._musicianActivityLastSeenByUid) ~= nil then
		return
	end

	if self._musicianActivityTimer then
		TimerManager.removeTimer(self._musicianActivityTimer)

		self._musicianActivityTimer = nil
	end
end

function ClientMusicianController:checkMusicianActivityTimer()
	self:expireMusicianActivities()
end

function ClientMusicianController:expireMusicianActivities()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		owner:expireMusicianActivities()

		return
	end

	local now = Time.secondCache
	local hasExpired = false

	for uid, state in pairs(self._musicianActivityStateByUid) do
		local lastSeen = self._musicianActivityLastSeenByUid[uid]
		local isExpired = state == MUSICIAN_ACTIVITY_STATE.ACTIVE and lastSeen ~= nil and now - lastSeen >= MUSICIAN_ACTIVITY_TIMEOUT

		if isExpired then
			self._musicianActivityStateByUid[uid] = MUSICIAN_ACTIVITY_STATE.EXPIRED
			self._musicianActivityLastSeenByUid[uid] = nil
			self._musicianActivityUidListDirty = true
			hasExpired = true
		end
	end

	if hasExpired then
		self:notifyMusicianActivityChanged()
	end

	if next(self._musicianActivityLastSeenByUid) == nil then
		self:stopMusicianActivityTimer()
	end
end

function ClientMusicianController:updateMusicianActivityFromInfo(info, shouldNotify)
	local entity = self.entity
	local uid = entity and entity.uid

	if uid == nil then
		return
	end

	local state = info and info.performanceState
	local keepAutoPlayActivity = self._musicianAutoPlayUiActive == true

	if state ~= MusicianConst.PLAY_STATE.PLAYING and not keepAutoPlayActivity then
		self:setMusicianActivityState(uid, MUSICIAN_ACTIVITY_STATE.ENDED, false)
	else
		self:setMusicianActivityState(uid, MUSICIAN_ACTIVITY_STATE.ACTIVE, false)
	end

	if shouldNotify ~= false then
		self:notifyMusicianActivityChanged()
	end
end

function ClientMusicianController:clearMusicianActivityState(shouldNotify)
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		return owner:clearMusicianActivityState(shouldNotify)
	end

	local hasActivity = false

	for _, state in pairs(self._musicianActivityStateByUid) do
		if state == MUSICIAN_ACTIVITY_STATE.ACTIVE then
			hasActivity = true

			break
		end
	end

	for uid in pairs(self._musicianActivityStateByUid) do
		self._musicianActivityStateByUid[uid] = nil
	end

	for uid in pairs(self._musicianActivityLastSeenByUid) do
		self._musicianActivityLastSeenByUid[uid] = nil
	end

	for index = #self._musicianActivityUidList, 1, -1 do
		self._musicianActivityUidList[index] = nil
	end

	self._musicianActivityUidListDirty = false
	self._musicianAutoPlayUiActive = false

	self:stopMusicianActivityTimer()

	if shouldNotify ~= false then
		self:notifyMusicianActivityChanged()
	end

	return hasActivity
end

function ClientMusicianController:rebuildMusicianActivityState()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		return owner:rebuildMusicianActivityState()
	end

	self:clearMusicianActivityState(false)

	for _, entity in pairs(EntityManager.getAllPlayers()) do
		local controller = entity and entity._musicianController

		if controller and not entity.destroyed and entity.isInScene then
			controller:updateMusicianActivityFromInfo(entity.musicianPerformanceInfo, false)
		end
	end

	self:notifyMusicianActivityChanged()
end

function ClientMusicianController:markMusicianActivityEnded()
	self._musicianAutoPlayUiActive = false

	local owner = getMusicianActivityOwner() or self
	local uid = self.entity and self.entity.uid
	local wasActive = owner:getMusicianActivityState(uid) == MUSICIAN_ACTIVITY_STATE.ACTIVE

	self:updateMusicianActivityFromInfo(nil, false)

	if wasActive then
		self:notifyMusicianActivityChanged()
	end
end

function ClientMusicianController:getMusicianActivityState(uid)
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		return owner:getMusicianActivityState(uid)
	end

	local key = normalizeMusicianUid(uid)

	if key == nil then
		return MUSICIAN_ACTIVITY_STATE.ENDED
	end

	local state = self._musicianActivityStateByUid[key]
	local lastSeen = self._musicianActivityLastSeenByUid[key]
	local isActivityExpired = state == MUSICIAN_ACTIVITY_STATE.ACTIVE and lastSeen ~= nil and Time.secondCache - lastSeen >= MUSICIAN_ACTIVITY_TIMEOUT

	if isActivityExpired then
		state = MUSICIAN_ACTIVITY_STATE.EXPIRED
		self._musicianActivityStateByUid[key] = state
		self._musicianActivityLastSeenByUid[key] = nil
		self._musicianActivityUidListDirty = true
	end

	return state or MUSICIAN_ACTIVITY_STATE.ENDED
end

function ClientMusicianController:getMusicianActivityUidList()
	local owner = getMusicianActivityOwner() or self

	if owner ~= self then
		return owner:getMusicianActivityUidList()
	end

	local uidList = self:refreshMusicianActivityUidList()
	local now = Time.secondCache
	local hasExpired = false

	for _, uid in ipairs(uidList) do
		local lastSeen = self._musicianActivityLastSeenByUid[uid]
		local isExpired = lastSeen ~= nil and now - lastSeen >= MUSICIAN_ACTIVITY_TIMEOUT

		if isExpired then
			self._musicianActivityStateByUid[uid] = MUSICIAN_ACTIVITY_STATE.EXPIRED
			self._musicianActivityLastSeenByUid[uid] = nil
			self._musicianActivityUidListDirty = true
			hasExpired = true
		end
	end

	if hasExpired then
		uidList = self:refreshMusicianActivityUidList()
	end

	return uidList
end

function ClientMusicianController:refreshMusicianActivityUidList()
	if not self._musicianActivityUidListDirty then
		return self._musicianActivityUidList
	end

	local uidList = self._musicianActivityUidList

	for index = #uidList, 1, -1 do
		uidList[index] = nil
	end

	for uid, state in pairs(self._musicianActivityStateByUid) do
		if state == MUSICIAN_ACTIVITY_STATE.ACTIVE then
			uidList[#uidList + 1] = uid
		end
	end

	table.sort(uidList)

	self._musicianActivityUidListDirty = false

	return uidList
end

function ClientMusicianController:refreshAllMusicianListenSettings()
	local localMusician = pg.me
	local localController = localMusician and localMusician._musicianController

	if localController then
		localController:refreshMusicianListenSettings()
	end

	for _, entity in pairs(EntityManager.getAllPlayers()) do
		local controller = entity ~= localMusician and entity and entity._musicianController

		if controller and not entity.destroyed then
			controller:refreshMusicianListenSettings()
		end
	end
end

function ClientMusicianController:isMusicianListenMuted()
	local entity = self.entity
	local listener = pg.me
	local listenerController = listener and listener._musicianController

	if not entity or not listenerController then
		return false
	end

	local uid = entity and tostring(entity.uid)

	return listenerController:isMusicianListenMuteAll() or uid ~= nil and listenerController:isMusicianUidMuted(uid)
end

function ClientMusicianController:applyMusicianListenSettings(info)
	local player = self:getMusicianPlayer()
	local listener = pg.me
	local listenerController = listener and listener._musicianController

	if not player or not listenerController then
		return false
	end

	local performanceInfo = info or self.entity.musicianPerformanceInfo
	local musicType = performanceInfo and performanceInfo.musicType
	local hasAutomaticMusic = musicType == MusicianConst.MUSIC_TYPE.MML or musicType == MusicianConst.MUSIC_TYPE.SYSTEM
	local hasActiveAutomaticMusic = hasAutomaticMusic and performanceInfo.performanceState ~= MusicianConst.PLAY_STATE.IDLE
	local isAutomaticPerformance = hasActiveAutomaticMusic or self._musicianAutoPlayUiActive == true and player.text ~= nil

	player:setAccompanimentEnabled(listenerController:isAccompanimentEnabled())

	if self:isMusicianListenMuted() then
		player:mute()

		return true
	end

	if self.entity == listener then
		local volume = 1

		if isAutomaticPerformance then
			volume = listenerController:getMusicianPerformanceVolume() / 100
		end

		player:setVolume(volume)

		return true
	end

	player:unmute()
	player:setVolume(listenerController:getMusicianListenEffectiveVolume() / 100)

	return true
end

function ClientMusicianController:refreshMusicianListenSettings()
	local player = self:getMusicianPlayer()

	if not player then
		return false
	end

	self:applyMusicianListenSettings()

	return true
end

function ClientMusicianController:getMusicianModelView()
	local entity = self.entity

	return entity and entity.eModel and entity.eModel.modelModelView
end

function ClientMusicianController:getAttachmentId(instrumentId, suffix)
	return string.format("%s%s_%s_%s", MUSICIAN_ATTACH_PREFIX, tostring(self.entity.id), tostring(instrumentId), suffix)
end

function ClientMusicianController:addAttachment(modelInfo, instrumentId, suffix, resId, localPosition, localRotation)
	local resType = type(resId)

	if resType ~= "string" or string.isNilOrEmpty(resId) then
		local invalidReason = resType == "nil" and "nil" or resType ~= "string" and "non-string" or "empty-string"

		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("[MusicianAttachment] invalid %s: %s, instrumentId=%s", suffix, invalidReason, tostring(instrumentId))
		end

		return
	end

	local instanceId = self:getAttachmentId(instrumentId, suffix)

	modelInfo:AddAttachInfo(resId, instanceId, nil, localPosition or Vector3.zero, localRotation or Vector3.zero, Vector3.one, false)

	self._attachmentIds[#self._attachmentIds + 1] = instanceId
end

function ClientMusicianController:clearMusicianInstrument()
	local entity = self.entity
	local modelView = self:getMusicianModelView()

	if modelView and modelView.modelInfo then
		for _, instanceId in ipairs(self._attachmentIds) do
			modelView.modelInfo:RemoveAttachInfo(instanceId)
		end

		if #self._attachmentIds > 0 then
			ClientModelUtils.refreshModels(entity, modelView)
		end
	end

	self._attachmentIds = {}
	self._attachmentInstrumentId = nil
end

function ClientMusicianController:attachMusicianInstrument(info)
	if not info or info.instrumentEntityId ~= "" then
		self:clearMusicianInstrument()

		return true
	end

	local hasCurrentAttachment = self._attachmentInstrumentId == info.instrumentId and #self._attachmentIds > 0

	if hasCurrentAttachment then
		return true
	end

	local instrumentConfig = MusicianInstrumentData[info.instrumentId]
	local modelView = self:getMusicianModelView()

	if not instrumentConfig then
		self:clearMusicianInstrument()

		return true
	end

	if not modelView or not modelView.modelInfo then
		self:scheduleMusicianPlayerSync()

		return false
	end

	self:clearMusicianInstrument()

	local modelInfo = modelView.modelInfo
	local localPosition = getInstrumentAttachmentPosition(instrumentConfig)
	local localRotation = Vector3.New(0, 180, 0)

	self:addAttachment(modelInfo, info.instrumentId, "instrument", instrumentConfig.instrumentModel, localPosition, localRotation)
	self:addAttachment(modelInfo, info.instrumentId, "support", instrumentConfig.supportModel, localPosition, localRotation)
	self:addAttachment(modelInfo, info.instrumentId, "chair", instrumentConfig.chairModel, localPosition, localRotation)

	for index, addonModelId in ipairs(instrumentConfig.addonModelId or {}) do
		self:addAttachment(modelInfo, info.instrumentId, string.format("addon_%d", index), addonModelId, localPosition, localRotation)
	end

	if #self._attachmentIds > 0 then
		ClientModelUtils.refreshModels(self.entity, modelView)
	end

	self._attachmentInstrumentId = info.instrumentId

	return true
end

function ClientMusicianController:syncMusicianPlayer(info)
	local playerSystem = pg.game and pg.game.musicianPlayerSystem
	local entity = self.entity

	if not playerSystem or not info or info.instrumentId <= 0 then
		self:destroyMusicianPlayer()

		return
	end

	local instrumentConfig = MusicianInstrumentData[info.instrumentId]
	local timbreId = instrumentConfig and instrumentConfig.instrument

	if not timbreId then
		error(string.format("musician timbre missing, instrumentId=%s", tostring(info.instrumentId)))
	end

	local playerId = self:getMusicianPlayerId(info)
	local hasCurrentPlayer = self._playerId == playerId and self._playerTimbreId == timbreId and self:getMusicianPlayer() ~= nil

	if hasCurrentPlayer then
		self:applyMusicianListenSettings(info)

		return
	end

	self:destroyMusicianPlayer()

	local instrumentEntity = pg.getEntity(playerId)
	local shouldWaitForEntity = playerId ~= tostring(entity.id) and (not instrumentEntity or not instrumentEntity.isModelLoaded)

	if shouldWaitForEntity then
		self:scheduleMusicianPlayerSync()

		return
	end

	local player = playerSystem:createPlayer(playerId, timbreId)

	if not player then
		self:scheduleMusicianPlayerSync()

		return
	end

	self._playerId = playerId
	self._playerTimbreId = timbreId

	self:applyMusicianListenSettings(info)
	self:refreshMusicianAction(info)
end

function ClientMusicianController:scheduleMusicianPlayerSync()
	if self._syncTimer then
		return
	end

	local function syncCallback()
		self._syncTimer = nil

		self:syncMusicianPerformance()
	end

	self._syncTimer = TimerManager.addTimer(0.2, syncCallback)
end

function ClientMusicianController:cancelMusicianActionTimer()
	if self._actionTimer then
		TimerManager.removeTimer(self._actionTimer)

		self._actionTimer = nil
	end

	self._actionToken = self._actionToken + 1
end

function ClientMusicianController:playMusicianAction(actionName, phase, isLoop, onFinished)
	local entity = self.entity

	if not entity or not entity.playAnimation or not actionName then
		return false
	end

	self:cancelMusicianActionTimer()

	local state = entity:playAnimation(actionName, true, nil, isLoop)

	if not state then
		return false
	end

	self._actionPhase = phase

	if not isLoop and onFinished then
		local actionToken = self._actionToken
		local duration = AnimationUtils.getPlayableClipLength(entity, actionName, 0)

		if duration <= 0 then
			onFinished()
		else
			local function actionTimerCallback()
				if self._actionToken ~= actionToken then
					return
				end

				self._actionTimer = nil

				onFinished()
			end

			self._actionTimer = TimerManager.addTimer(duration, actionTimerCallback)
		end
	end

	return true
end

function ClientMusicianController:startMusicianExitAction()
	if self._actionPhase == MUSICIAN_ACTION_PHASE.EXIT then
		return
	end

	local instrumentConfig = self._actionConfig

	if not instrumentConfig then
		self:finishMusicianExit()

		return
	end

	local instrumentId = self._actionInstrumentId

	self:destroyMusicianPlayer()

	local started = self:playMusicianAction(instrumentConfig.getOutAction, MUSICIAN_ACTION_PHASE.EXIT, false, function()
		local isCurrentExit = self._actionInstrumentId == instrumentId and self._actionPhase == MUSICIAN_ACTION_PHASE.EXIT

		if isCurrentExit then
			self:finishMusicianExit()
		end
	end)

	if not started then
		self:finishMusicianExit()
	end
end

function ClientMusicianController:finishMusicianExit()
	self:clearMusicianActionState()
	self:destroyMusicianPlayer()
	self:clearMusicianInstrument()
end

function ClientMusicianController:clearMusicianActionState()
	self:cancelMusicianActionTimer()

	self._actionPhase = nil
	self._actionInstrumentId = nil
	self._actionConfig = nil
end

function ClientMusicianController:refreshMusicianAction(info)
	local instrumentConfig = info and MusicianInstrumentData[info.instrumentId]
	local entity = self.entity

	if not instrumentConfig or not entity.playAnimation then
		return
	end

	local instrumentId = info.instrumentId

	if self._actionInstrumentId ~= instrumentId then
		self:cancelMusicianActionTimer()

		self._actionPhase = nil
		self._actionInstrumentId = instrumentId
		self._actionConfig = instrumentConfig
	elseif self._actionPhase == MUSICIAN_ACTION_PHASE.EXIT then
		self:cancelMusicianActionTimer()

		self._actionPhase = nil
	end

	local state = info.performanceState

	if state == MusicianConst.PLAY_STATE.READY then
		if self._actionPhase == nil then
			self:playMusicianAction(instrumentConfig.getIntoAction, MUSICIAN_ACTION_PHASE.ENTER, false, function()
				local isStaleAction = self._actionInstrumentId ~= instrumentId or self._actionPhase ~= MUSICIAN_ACTION_PHASE.ENTER

				if isStaleAction then
					return
				end

				self:playMusicianAction(instrumentConfig.idelAction, MUSICIAN_ACTION_PHASE.IDLE, true)
			end)
		elseif self._actionPhase ~= MUSICIAN_ACTION_PHASE.IDLE and self._actionPhase ~= MUSICIAN_ACTION_PHASE.ENTER then
			self:playMusicianAction(instrumentConfig.idelAction, MUSICIAN_ACTION_PHASE.IDLE, true)
		end
	elseif state == MusicianConst.PLAY_STATE.PLAYING then
		if self._actionPhase ~= MUSICIAN_ACTION_PHASE.PLAY then
			self:playMusicianAction(instrumentConfig.playAction, MUSICIAN_ACTION_PHASE.PLAY, true)
		end
	elseif state == MusicianConst.PLAY_STATE.PAUSED and self._actionPhase ~= MUSICIAN_ACTION_PHASE.IDLE then
		self:playMusicianAction(instrumentConfig.idelAction, MUSICIAN_ACTION_PHASE.IDLE, true)
	end
end

function ClientMusicianController:destroyMusicianPlayer()
	self:stopRealtimePlayback()

	local playerSystem = pg.game and pg.game.musicianPlayerSystem

	if playerSystem and self._playerId then
		playerSystem:destroyPlayerById(self._playerId)
	end

	self._playerId = nil
	self._playerTimbreId = nil
end

function ClientMusicianController:syncMusicianPerformance(info)
	info = info or self.entity.musicianPerformanceInfo

	if not info then
		self:setMusicianMovementLocked(false)
		self:clearMusicianActionState()
		self:destroyMusicianPlayer()
		self:clearMusicianInstrument()

		return
	end

	if info.instrumentId <= 0 or info.performanceState == MusicianConst.PLAY_STATE.IDLE then
		self:setMusicianMovementLocked(false)
		self:startMusicianExitAction()

		return
	end

	self:setMusicianMovementLocked(info.performanceState ~= MusicianConst.PLAY_STATE.IDLE)
	self:attachMusicianInstrument(info)

	local isMainPlayer = self.entity == pg.me
	local isRealtimePerformance = info.musicType == MusicianConst.MUSIC_TYPE.REALTIME
	local isAutomaticPerformance = info.musicType == MusicianConst.MUSIC_TYPE.MML or info.musicType == MusicianConst.MUSIC_TYPE.SYSTEM

	if isMainPlayer or isRealtimePerformance or isAutomaticPerformance then
		self:syncMusicianPlayer(info)
	elseif self._playerId then
		self:destroyMusicianPlayer()
	end

	self:refreshMusicianAction(info)
end

function ClientMusicianController:setMusicianMovementLocked(locked)
	local entity = self.entity

	if entity ~= pg.me or not pg.game or not pg.game.input then
		return
	end

	locked = locked == true

	if self._movementLocked == locked then
		return
	end

	self._movementLocked = locked

	pg.game.input:enablePlayerInput(not locked, HotkeyConst.INPUT_BLOCK_FLAG.Move)
end

function ClientMusicianController:addMusicianRealtimeHandler(handler)
	self._realtimeHandlers[handler] = true
end

function ClientMusicianController:removeMusicianRealtimeHandler(handler)
	self._realtimeHandlers[handler] = nil
end

function ClientMusicianController:onRealtimePayload(payload)
	local sequence = payload and payload.sequence or 0

	if sequence > 0 and sequence <= self._lastRealtimeSequence then
		return
	end

	self._lastRealtimeSequence = sequence

	local realtimePayload = payload and payload.payload or payload
	local hasRealtimePayload = realtimePayload ~= nil and realtimePayload ~= ""

	if hasRealtimePayload then
		self:recordMusicianActivity(self.entity and self.entity.uid)
	else
		self:setMusicianActivityState(self.entity and self.entity.uid, MUSICIAN_ACTIVITY_STATE.ENDED, true)
	end

	self.entity.musicianRealtimeMusic = payload

	self:playRemoteMusicianPayload(realtimePayload)

	for handler in pairs(self._realtimeHandlers) do
		handler(payload)
	end
end

function ClientMusicianController:playRemoteMusicianPayload(payload)
	if self.entity == pg.me or not payload then
		return
	end

	if type(payload) == "string" then
		if #payload == 0 then
			return
		end

		local success, noteList = pcall(cmsgpack.unpack, payload)

		if success and noteList then
			self:playRemoteMusicianPayload(noteList)
		end

		return
	end

	if not payload[1] then
		return
	end

	for _, noteInfo in ipairs(payload) do
		self:queueRemoteMusicianNote(noteInfo)
	end
end

function ClientMusicianController:queueRemoteMusicianNote(noteInfo)
	if not noteInfo or noteInfo[1] == nil or noteInfo[2] == nil then
		return
	end

	local timestamp = tonumber(noteInfo[4])

	if timestamp == nil then
		return
	end

	noteInfo[4] = timestamp
	self._realtimeNoteQueue[#self._realtimeNoteQueue + 1] = noteInfo

	self:startRealtimePlayback()
end

function ClientMusicianController:startRealtimePlayback()
	if self._realtimePlaybackTimer then
		return
	end

	self._realtimePlaybackTimer = TimerManager.addRepeatTimer(MusicianConst.REALTIME_PLAYBACK_INTERVAL, function()
		self:tickRealtimePlayback()
	end)
end

function ClientMusicianController:tickRealtimePlayback()
	local player = self:getMusicianPlayer()

	if not player then
		self:scheduleMusicianPlayerSync()

		return
	end

	local playTime = Time.secondCache - MusicianConst.REMOTE_PLAY_DELAY_SECONDS
	local queue = self._realtimeNoteQueue
	local writeIndex = 1
	local queueCount = #queue

	for readIndex = 1, queueCount do
		local noteInfo = queue[readIndex]
		local timestamp = noteInfo[4]

		if timestamp == nil or timestamp <= playTime then
			self:playRemoteMusicianNote(player, noteInfo)
		else
			queue[writeIndex] = noteInfo
			writeIndex = writeIndex + 1
		end
	end

	for index = writeIndex, queueCount do
		queue[index] = nil
	end

	if writeIndex == 1 then
		self:stopRealtimePlayback()
	end
end

function ClientMusicianController:stopRealtimePlayback()
	if self._realtimePlaybackTimer then
		TimerManager.removeTimer(self._realtimePlaybackTimer)

		self._realtimePlaybackTimer = nil
	end

	local queue = self._realtimeNoteQueue

	for index = #queue, 1, -1 do
		queue[index] = nil
	end
end

function ClientMusicianController:playRemoteMusicianNote(player, noteInfo)
	local range = noteInfo[1]
	local code = noteInfo[2]

	if not range or not code then
		return
	end

	if noteInfo[3] ~= true then
		player:releaseNote(range, code)
	else
		player:playNote(range, code, noteInfo[5])
	end
end

function ClientMusicianController:destroy()
	self:stopRealtimePlayback()
	self:setMusicianMovementLocked(false)
	self:clearMusicianActionState()
	self:destroyMusicianPlayer()
	self:clearMusicianInstrument()

	self._realtimeHandlers = {}

	if self._syncTimer then
		TimerManager.removeTimer(self._syncTimer)

		self._syncTimer = nil
	end

	self:stopMusicianActivityTimer()

	self._musicianListenVolume = nil
	self._musicianPerformanceVolume = nil
	self._musicianListenMuteAll = nil
	self._musicianAccompanimentEnabled = nil
	self._musicianMutedUidSet = nil
	self._musicianActivityStateByUid = nil
	self._musicianActivityLastSeenByUid = nil
	self._musicianActivityUidList = nil
	self._musicianActivityUidListDirty = nil
	self._musicianAutoPlayUiActive = nil
	self.entity = nil
end

return ClientMusicianController
