-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\ActivityPopDispatcher.lua

local Class = require("Core.Framework.Class")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityPopConst = require("Const.ActivityPopConst")
local MessageName = require("Const.MessageName")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local GameEventData = require("Data.game_event_data")
local GameEventTypeData = require("Data.game_event_type_data")
local UIConst = require("Const.UIConst")
local LoggerManager = require("Core.Log.LoggerManager")
local Time = require("Core.Common.Time")
local WATCHDOG_EMPTY_TIMEOUT = 3
local logger = LoggerManager.getLogger("ActivityPopDispatcher")
local ActivityPopDispatcher = Class.LightClass("ActivityPopDispatcher")

function ActivityPopDispatcher:ctor()
	self.popQueue = {}
	self.activityCandidates = nil
	self.currentIndex = 0
	self.serialNumber = 0
	self.currentSerial = nil
	self.currentEventId = nil
	self.currentCdnKey = nil
	self.currentCdnPlayer = nil
	self.currentPopData = nil
	self.currentCdnMarked = false
	self.currentTarget = nil
	self.currentFinished = true
	self.currentMarked = false
	self.waitingEventPanel = false
	self.watchdogTimer = nil
	self.watchdogEmptyDeadline = nil
	self.watchdogSeenActive = false
	self.sessionStarted = false
	self.seasonActivityPopPending = nil
end

function ActivityPopDispatcher:start()
	pg.game.monthCard:tryShowDailyRewardPopup()

	self.sessionStarted = true

	self:syncCdnConfig()
	self:_notifySeasonActivityPopPendingChanged(true)
end

function ActivityPopDispatcher:syncCdnConfig()
	if not self.sessionStarted then
		return
	end

	self:_refreshCurrentDisplayTime()

	local pendingOnly = self.activityCandidates ~= nil

	if not pendingOnly and ActivityPopUtils:isPopSpaceScene(ActivityConst.EventType.Return) then
		self.activityCandidates = {}
	end

	local pending = ActivityPopUtils.collectPopQueue(self.activityCandidates, pendingOnly, self.currentTarget)

	for index = #self.popQueue, self.currentIndex + 1, -1 do
		self.popQueue[index] = nil
	end

	local keys = {}

	for _, data in ipairs(pending) do
		local key = data.cdnKey

		if not key or key ~= self.currentCdnKey and not keys[key] then
			if key then
				keys[key] = true
			end

			self.popQueue[#self.popQueue + 1] = data
		end
	end

	if self.currentFinished then
		self:_dispatchNext()
	end

	self:_notifySeasonActivityPopPendingChanged()
end

function ActivityPopDispatcher:_refreshCurrentDisplayTime()
	local data = self.currentPopData

	if not data then
		return
	end

	if data.eventId then
		local override = ActivityPopUtils.getActivityOverrides()[data.eventId]

		data.startTime = override and override.startTime
		data.endTime = override and override.endTime
	elseif data.cdnKey and self.currentCdnPlayer == pg.me then
		for _, record in ipairs(pg.me._cdnPopConfigs or {}) do
			if record.cdnKey == data.cdnKey then
				data.startTime, data.endTime = record.params.startTime, record.params.endTime
				data.checkItems = record.params.checkItems

				break
			end
		end
	end
end

function ActivityPopDispatcher:_beginCurrent(eventId, target, popData)
	self.serialNumber = self.serialNumber + 1
	self.currentSerial = self.serialNumber
	self.currentEventId = eventId
	self.currentCdnKey = popData and popData.cdnKey
	self.currentCdnPlayer = self.currentCdnKey and pg.me or nil
	self.currentPopData = popData
	self.currentCdnMarked = false
	self.currentTarget = target
	self.currentCooldown = popData and popData.cooldown or target.cooldown
	self.currentFinished = false
	self.currentMarked = false
	self.waitingEventPanel = false

	return self.currentSerial
end

function ActivityPopDispatcher:_isCurrent(serial)
	return not self.currentFinished and self.currentSerial == serial
end

function ActivityPopDispatcher:_markCurrentPopped(serial)
	if not self:_isCurrent(serial) or self.currentMarked or not self.currentEventId then
		return
	end

	self.currentMarked = true

	ActivityPopUtils.markPopped(self.currentEventId, self.currentCooldown)
end

function ActivityPopDispatcher:_finishCurrent(serial, shouldMark)
	if not self:_isCurrent(serial) then
		return
	end

	if shouldMark and self.currentCooldown ~= ActivityPopConst.CooldownType.EveryLogin then
		self:_markCurrentPopped(serial)
	end

	self.currentFinished = true

	self:_stopWatchdog()
	self:_resetCurrent()
	self:_dispatchNext()
end

function ActivityPopDispatcher:_markCurrentCommercialPopped(serial)
	if not self:_isCurrent(serial) or self.currentCdnMarked or not self.currentCdnKey then
		return
	end

	self.currentCdnMarked = true

	ActivityPopUtils.markCommercialPopped(self.currentCdnPlayer, self.currentPopData)
end

function ActivityPopDispatcher:_resetCurrent()
	self.currentSerial = nil
	self.currentEventId = nil
	self.currentCdnKey = nil
	self.currentCdnPlayer = nil
	self.currentPopData = nil
	self.currentCdnMarked = false
	self.currentTarget = nil
	self.currentCooldown = nil
	self.currentMarked = false
	self.waitingEventPanel = false
end

function ActivityPopDispatcher:_dispatchNext()
	if pg.game.monthCard.dailyClaimInFlight then
		return
	end

	while self.currentIndex < #self.popQueue do
		self.currentIndex = self.currentIndex + 1

		local popData = self.popQueue[self.currentIndex]

		if popData.eventId and self.activityCandidates then
			self.activityCandidates[popData.eventId] = nil
		end

		local accepted = self:_dispatchOne(popData)

		if accepted then
			self:_notifySeasonActivityPopPendingChanged()

			return
		end

		self.currentFinished = true

		self:_resetCurrent()
	end

	self.currentFinished = true

	self:_resetCurrent()
	self:_notifySeasonActivityPopPendingChanged()
end

function ActivityPopDispatcher:hasActivityPopPending(eventType)
	if self.currentEventId then
		local currentEventData = GameEventData[self.currentEventId]

		if currentEventData and currentEventData.eventType == eventType then
			return true
		end
	end

	for index = self.currentIndex + 1, #self.popQueue do
		local eventData = GameEventData[self.popQueue[index].eventId]

		if eventData and eventData.eventType == eventType then
			return true
		end
	end

	return false
end

function ActivityPopDispatcher:_notifySeasonActivityPopPendingChanged(force)
	local pending = self:hasActivityPopPending(ActivityConst.EventType.SeasonActivity)

	if not force and self.seasonActivityPopPending == pending then
		return
	end

	self.seasonActivityPopPending = pending

	facade:SendMessageCommand(MessageName.SEASON_ACTIVITY_POP_PENDING_CHANGED, {
		pending = pending
	})
end

function ActivityPopDispatcher:_dispatchOne(popData)
	if not ActivityPopUtils.isInCdnPopTime(popData) then
		return false
	end

	if popData.target then
		if popData.target == ActivityPopConst.PopTarget.MonthCardSelfie and not ActivityPopUtils.canShowMonthCardOrCommercialPopInCurrentScene() then
			return false
		end

		local serial = self:_beginCurrent(nil, popData.target)

		pg.global.ui:open(popData.target.uiId, nil, nil, function()
			self:_finishCurrent(serial, false)
		end)

		return true
	end

	local eventId = popData.eventId

	if not eventId then
		if not ActivityPopUtils.canShowMonthCardOrCommercialPopInCurrentScene() then
			return false
		end

		if ActivityPopUtils.isCommercialInCooldown(pg.me, popData.cdnKey, popData.displayType, popData.Type) then
			return false
		end

		return self:_dispatchItem(nil, nil, ActivityPopConst.CommercialTarget, popData)
	end

	local eventData = GameEventData[eventId]

	if not eventData then
		logger:error("@ActivityPop activity popup event data missing eventId=%s", eventId)

		return false
	end

	local target = ActivityPopUtils.getPopTarget(eventId)

	if not target then
		logger:error("@ActivityPop activity popup target missing eventId=%s eventType=%s", eventId, eventData.eventType)

		return false
	end

	local isLegacy = target.legacy == true
	local cooldown = popData.cooldown or target.cooldown

	if cooldown == ActivityPopConst.CooldownType.EveryLogin and ActivityPopUtils.isInCooldown(eventId, cooldown) then
		return false
	end

	local isItem = not string.isNilOrEmpty(target.areaType) and not string.isNilOrEmpty(target.itemKey)

	if isLegacy == isItem then
		logger:error("@ActivityPop activity popup target shape invalid eventId=%s eventType=%s", eventId, eventData.eventType)

		return false
	end

	if isLegacy then
		return self:_dispatchLegacy(eventId, eventData, target, popData)
	end

	return self:_dispatchItem(eventId, eventData, target, popData)
end

function ActivityPopDispatcher:_dispatchLegacy(eventId, eventData, target, popData)
	local tipsCtrl = pg.global.ui.tips
	local eventTypeData = GameEventTypeData[eventData.eventType]

	if not eventTypeData then
		logger:error("@ActivityPop activity popup event type data missing eventId=%s eventType=%s", eventId, eventData.eventType)

		return false
	end

	if not tipsCtrl.event or not tipsCtrl.event.showEvent then
		logger:error("@ActivityPop activity popup legacy component missing eventId=%s", eventId)

		return false
	end

	local hasOverride = popData.cooldown ~= nil or target.cooldown == ActivityPopConst.CooldownType.EveryLogin
	local serial = self:_beginCurrent(eventId, target, popData)

	tipsCtrl.event:showEvent(eventTypeData.name, eventData.popDesc, function()
		if not self:_isCurrent(serial) or self.waitingEventPanel then
			return
		end

		self.waitingEventPanel = true

		pg.global.ui:open(UIConst.UI_ID_EVENT, {
			tabType = eventTypeData.tabType,
			id = eventId
		}, nil, function()
			if not self:_isCurrent(serial) or not self.waitingEventPanel then
				return
			end

			self:_finishCurrent(serial, false)
		end)
	end, function()
		if self.waitingEventPanel then
			return
		end

		self:_finishCurrent(serial, false)
	end, {
		image = eventData.popID,
		popConfig = popData,
		hint = not hasOverride,
		shownCb = hasOverride and function()
			self:_markCurrentPopped(serial)
		end or nil,
		hintCb = not hasOverride and function(isSelected)
			if isSelected then
				ActivityPopUtils.markPopped(eventId, target.cooldown)
			end
		end or nil
	})

	return true
end

function ActivityPopDispatcher:_dispatchItem(eventId, eventData, target, popData)
	local tipsCtrl = pg.global.ui.tips

	if not tipsCtrl.areaManager or not tipsCtrl.areaManager.getAreaItem then
		logger:error("@ActivityPop activity popup item target invalid eventId=%s", eventId)

		return false
	end

	local item = tipsCtrl.areaManager:getAreaItem(target.areaType, target.itemKey)

	if not item then
		logger:error("@ActivityPop activity popup target item missing eventId=%s area=%s item=%s", eventId, target.areaType, target.itemKey)

		return false
	end

	local serial = self:_beginCurrent(eventId, target, popData)

	self:_startWatchdog(serial, target)

	local popDesc = eventData and pg.getLocalizationText(eventData.popDesc) or nil
	local accepted = tipsCtrl:pushAreaManagerData({
		areaType = target.areaType,
		itemKey = target.itemKey,
		eventId = eventId,
		popImage = eventData and eventData.popID,
		popDesc = popDesc,
		desc = popDesc,
		containerFrame = popData and popData.containerFrame,
		popConfig = popData,
		popShownCb = function()
			if eventId and self.currentCooldown == ActivityPopConst.CooldownType.EveryLogin then
				self:_markCurrentPopped(serial)
			else
				self:_markCurrentCommercialPopped(serial)
			end
		end,
		popFinishCb = function(shown)
			self:_finishCurrent(serial, shown ~= false)
		end
	})

	if accepted == false then
		self:_stopWatchdog()
		logger:error("@ActivityPop 拍脸未能入队 item=%s", target.itemKey)

		return false
	end

	return true
end

function ActivityPopDispatcher:tryNext()
	if self.currentFinished then
		self:_dispatchNext()

		return
	end

	if self.currentTarget and self.currentTarget.legacy == true and self.waitingEventPanel then
		self:_finishCurrent(self.currentSerial, false)
	end
end

function ActivityPopDispatcher:_stopWatchdog()
	if self.watchdogTimer then
		local tipsCtrl = pg.global.ui.tips

		tipsCtrl:killTimer(self.watchdogTimer)

		self.watchdogTimer = nil
	end

	self.watchdogEmptyDeadline = nil
	self.watchdogSeenActive = false
end

function ActivityPopDispatcher:_startWatchdog(serial, target)
	local tipsCtrl = pg.global.ui.tips

	self:_stopWatchdog()

	self.watchdogEmptyDeadline = Time.realSecondCache + WATCHDOG_EMPTY_TIMEOUT
	self.watchdogSeenActive = false
	self.watchdogTimer = tipsCtrl:startTimer(function()
		self:_watchdogTick(serial, target)
	end, 1, true)
end

function ActivityPopDispatcher:_watchdogTick(serial, target)
	if not self:_isCurrent(serial) then
		self:_stopWatchdog()

		return
	end

	local tipsCtrl = pg.global.ui.tips
	local item = tipsCtrl.areaManager:getAreaItem(target.areaType, target.itemKey)

	if item and item:isRunning() then
		self.watchdogSeenActive = true
		self.watchdogEmptyDeadline = Time.realSecondCache + WATCHDOG_EMPTY_TIMEOUT

		return
	end

	if item and item:isWaitingOrRunning() then
		self.watchdogEmptyDeadline = Time.realSecondCache + WATCHDOG_EMPTY_TIMEOUT

		return
	end

	if Time.realSecondCache >= self.watchdogEmptyDeadline then
		logger:error("@ActivityPop activity popup item finished without callback eventId=%s", self.currentEventId)
		self:_finishCurrent(serial, self.watchdogSeenActive)
	end
end

function ActivityPopDispatcher:clear()
	local tipsCtrl = pg.global.ui.tips
	local target = self.currentTarget

	self:_stopWatchdog()

	self.serialNumber = self.serialNumber + 1
	self.popQueue = {}
	self.currentIndex = 0
	self.currentFinished = true

	self:_resetCurrent()
	self:_notifySeasonActivityPopPendingChanged()

	if target and target.uiId then
		pg.global.ui:close(target.uiId)

		return
	end

	if target and target.legacy == true and tipsCtrl.event then
		if tipsCtrl.event.hide then
			tipsCtrl.event:hide()
		end

		if tipsCtrl.event.unloadContainer then
			tipsCtrl.event:unloadContainer()
		end

		return
	end

	if target and tipsCtrl.areaManager then
		local item = tipsCtrl.areaManager:getAreaItem(target.areaType, target.itemKey)

		if item and item.clearAllData then
			item:clearAllData(true)
		end
	end
end

function ActivityPopDispatcher:resetSession()
	self:clear()

	self.activityCandidates = nil
	self.sessionStarted = false
end

return ActivityPopDispatcher
