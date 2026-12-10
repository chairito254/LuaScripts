-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\PlatformPaymentReconcileService.lua

local logger = require("SDK.Platform.PlatformLogger")
local TimerManager = require("Core.Timer.TimerManager")
local RechargeConst = require("GameApp.Recharge.RechargeConst")
local Const = require("Common.Const.Const")
local Time = require("Core.Common.Time")
local Bridge = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local PlatformPaymentReconcileService = {}

PlatformPaymentReconcileService.CALL_INTERVAL = 30
PlatformPaymentReconcileService.POLL_INTERVAL = 300
PlatformPaymentReconcileService.READY_RETRY_INTERVAL = 5
PlatformPaymentReconcileService.state = {
	ownerUserId = "",
	initialized = false,
	signedOut = false,
	runtimeReady = false,
	stopped = false,
	callbackRegistered = false,
	callbackEpoch = 0,
	generation = 0
}

function PlatformPaymentReconcileService.nowSeconds()
	return Time.getSecond()
end

function PlatformPaymentReconcileService.canRun()
	return pg.global.platform:isConsoleFamily()
end

function PlatformPaymentReconcileService.isPlayStation()
	return pg.global.platform:isPS()
end

function PlatformPaymentReconcileService.registrationApi()
	local ok, api = pcall(function()
		return Bridge.RegisterPaymentReconcileCallback
	end)

	return ok and api or nil
end

function PlatformPaymentReconcileService.usesEntitlementEvents()
	return PlatformPaymentReconcileService.isPlayStation() and PlatformPaymentReconcileService.registrationApi() ~= nil and PlatformPaymentReconcileService.state.eventSupported ~= false
end

function PlatformPaymentReconcileService.currentUserId()
	return Bridge and Bridge.GetSignedInUserId and tostring(Bridge.GetSignedInUserId() or "") or ""
end

function PlatformPaymentReconcileService.runtimeReady()
	if Bridge and Bridge.IsRuntimeInitialized then
		return Bridge.IsRuntimeInitialized() == true
	end

	return PlatformPaymentReconcileService.state.runtimeReady
end

function PlatformPaymentReconcileService.sdkManager()
	return pg.global.sdkManager
end

function PlatformPaymentReconcileService.cancelScheduledWork()
	local s = PlatformPaymentReconcileService.state

	if s.workFrameId ~= nil then
		TimerManager.delFrameCb(s.workFrameId)
	end

	if s.foregroundFrameId ~= nil then
		TimerManager.delFrameCb(s.foregroundFrameId)
	end

	if s.retryTimerId ~= nil then
		TimerManager.removeTimer(s.retryTimerId)
	end

	s.workFrameId, s.foregroundFrameId, s.retryTimerId, s.pendingForegroundReason = nil
end

function PlatformPaymentReconcileService.bindOwner(userId)
	local s = PlatformPaymentReconcileService.state

	userId = tostring(userId or "")

	if s.ownerUserId == userId then
		return
	end

	if s.ownerUserId ~= "" or userId == "" then
		s.generation = s.generation + 1

		PlatformPaymentReconcileService.cancelScheduledWork()

		s.pendingReason, s.lastCallTime = nil
	end

	s.ownerUserId = userId
end

function PlatformPaymentReconcileService:onUserChanged(userId)
	self.state.signedOut = userId == nil or tostring(userId) == ""

	PlatformPaymentReconcileService.bindOwner(userId)
end

function PlatformPaymentReconcileService.hasPendingPayment()
	local recharge = pg.game.recharge

	return recharge.getState and recharge:getState() == RechargeConst.STATE.PAYING or recharge.getPendingOrder and recharge:getPendingOrder() ~= nil or false
end

function PlatformPaymentReconcileService.shouldPoll()
	if PlatformPaymentReconcileService.hasPendingPayment() then
		return true
	end

	if PlatformPaymentReconcileService.usesEntitlementEvents() then
		return PlatformPaymentReconcileService.state.pendingReason ~= nil
	end

	return pg.me.actionState == Const.PlayerActionState.AFK
end

function PlatformPaymentReconcileService.readyToSubmitEventRequest()
	if PlatformPaymentReconcileService.state.signedOut or not PlatformPaymentReconcileService.runtimeReady() or not Bridge.HasSignedInUser or Bridge.HasSignedInUser() ~= true then
		return false
	end

	local userId = PlatformPaymentReconcileService.currentUserId()

	if userId == "" then
		return false
	end

	local sdk = PlatformPaymentReconcileService.sdkManager()

	if not sdk.reconcilePayments or sdk.isInit ~= true then
		return false
	end

	local fpId = sdk.getFpId and sdk:getFpId() or sdk.fpId

	if fpId == nil or tostring(fpId) == "" then
		return false
	end

	if sdk.isLoginInProgress and sdk:isLoginInProgress() then
		return false
	end

	local platform = pg.global.platform
	local vendorUid = platform.sdkVendorUid

	if vendorUid ~= nil and tostring(vendorUid) ~= "" and tostring(vendorUid) ~= userId then
		return false
	end

	return true
end

function PlatformPaymentReconcileService.submit(reason)
	local sdk = PlatformPaymentReconcileService.sdkManager()

	if not sdk.reconcilePayments then
		return false
	end

	logger:info("PlatformPaymentReconcileService: call reconcilePayments reason=%s", tostring(reason))
	sdk:reconcilePayments(reason)

	return true
end

function PlatformPaymentReconcileService.runScheduledWork(s, generation)
	if s.stopped or s.generation ~= generation then
		return
	end

	s.workFrameId, s.retryTimerId = nil

	PlatformPaymentReconcileService.flushPendingReconcile()
end

function PlatformPaymentReconcileService.scheduleWork(delay)
	local s = PlatformPaymentReconcileService.state

	if s.stopped or s.workFrameId ~= nil or s.retryTimerId ~= nil then
		return
	end

	local generation = s.generation

	if delay and delay > 0 then
		s.retryTimerId = TimerManager.addTimer(delay, function()
			PlatformPaymentReconcileService.runScheduledWork(s, generation)
		end)
	else
		s.workFrameId = TimerManager.addNextFrameCb(function()
			PlatformPaymentReconcileService.runScheduledWork(s, generation)
		end)
	end
end

function PlatformPaymentReconcileService.ensureEventSubscription()
	local s = PlatformPaymentReconcileService.state

	if s.callbackRegistered or not PlatformPaymentReconcileService.isPlayStation() then
		return true
	end

	local register = PlatformPaymentReconcileService.registrationApi()

	if not register then
		s.eventSupported = false

		return true
	end

	if not PlatformPaymentReconcileService.runtimeReady() then
		return false
	end

	local epoch = s.callbackEpoch
	local ok, supported = pcall(register, function(reason)
		if s.stopped or s.callbackEpoch ~= epoch then
			return
		end

		PlatformPaymentReconcileService.request(reason or "unified_entitlement_update")
	end)

	if not ok then
		logger:warn("PlatformPaymentReconcileService: event registration failed; waiting to retry")

		return false
	end

	s.eventSupported, s.callbackRegistered = supported == true, supported == true

	logger:info("PlatformPaymentReconcileService: entitlement event support=%s", tostring(s.eventSupported))

	return true
end

function PlatformPaymentReconcileService.request(reason)
	local s = PlatformPaymentReconcileService.state

	if s.stopped or not PlatformPaymentReconcileService.canRun() then
		return false
	end

	PlatformPaymentReconcileService.bindOwner(PlatformPaymentReconcileService.currentUserId())

	if s.pendingReason == nil or reason == "unified_entitlement_update" then
		s.pendingReason = reason or "pending"
	end

	if s.retryTimerId ~= nil and s.lastCallTime == nil and s.callbackRegistered and PlatformPaymentReconcileService.readyToSubmitEventRequest() then
		TimerManager.removeTimer(s.retryTimerId)

		s.retryTimerId = nil
	end

	PlatformPaymentReconcileService.scheduleWork()

	return true
end

function PlatformPaymentReconcileService.flushPendingReconcile()
	local s = PlatformPaymentReconcileService.state

	if s.stopped or not PlatformPaymentReconcileService.canRun() then
		return
	end

	PlatformPaymentReconcileService.bindOwner(PlatformPaymentReconcileService.currentUserId())

	if not PlatformPaymentReconcileService.ensureEventSubscription() then
		PlatformPaymentReconcileService.scheduleWork(PlatformPaymentReconcileService.READY_RETRY_INTERVAL)

		return
	end

	if s.pendingReason == nil then
		return
	end

	if PlatformPaymentReconcileService.usesEntitlementEvents() and not PlatformPaymentReconcileService.readyToSubmitEventRequest() then
		PlatformPaymentReconcileService.scheduleWork(PlatformPaymentReconcileService.READY_RETRY_INTERVAL)

		return
	end

	local now = PlatformPaymentReconcileService.nowSeconds()
	local elapsed = s.lastCallTime ~= nil and now - s.lastCallTime or nil

	if elapsed ~= nil and elapsed >= 0 and elapsed < PlatformPaymentReconcileService.CALL_INTERVAL then
		PlatformPaymentReconcileService.scheduleWork(PlatformPaymentReconcileService.CALL_INTERVAL - elapsed)

		return
	end

	local reason, previousTime, generation = s.pendingReason, s.lastCallTime, s.generation

	s.pendingReason, s.lastCallTime = nil, now

	local ok, submitted = pcall(PlatformPaymentReconcileService.submit, reason)

	if s.generation ~= generation or s.stopped then
		return
	end

	if not ok or not submitted then
		s.lastCallTime, s.pendingReason = previousTime, s.pendingReason or reason

		logger:warn("PlatformPaymentReconcileService: submission deferred reason=%s", tostring(reason))
		PlatformPaymentReconcileService.scheduleWork(PlatformPaymentReconcileService.READY_RETRY_INTERVAL)
	elseif s.pendingReason ~= nil then
		PlatformPaymentReconcileService.scheduleWork(PlatformPaymentReconcileService.CALL_INTERVAL)
	end
end

function PlatformPaymentReconcileService.reconcile(reason, ignoreInterval)
	if PlatformPaymentReconcileService.state.stopped or not PlatformPaymentReconcileService.canRun() then
		return false
	end

	if PlatformPaymentReconcileService.usesEntitlementEvents() then
		return PlatformPaymentReconcileService.request(reason)
	end

	local s = PlatformPaymentReconcileService.state
	local now = PlatformPaymentReconcileService.nowSeconds()
	local elapsed = s.lastCallTime ~= nil and now - s.lastCallTime or nil

	if not ignoreInterval and elapsed ~= nil and elapsed >= 0 and elapsed < PlatformPaymentReconcileService.CALL_INTERVAL then
		return false
	end

	local sdk = PlatformPaymentReconcileService.sdkManager()

	if not sdk.reconcilePayments then
		return false
	end

	s.lastCallTime = now

	return PlatformPaymentReconcileService.submit(reason)
end

function PlatformPaymentReconcileService.flushForegroundReconcile()
	local s = PlatformPaymentReconcileService.state
	local reason = s.pendingForegroundReason or "foreground"

	s.foregroundFrameId, s.pendingForegroundReason = nil

	PlatformPaymentReconcileService.reconcile(reason, true)
end

function PlatformPaymentReconcileService.onForeground(reason)
	local s = PlatformPaymentReconcileService.state

	if s.stopped or not PlatformPaymentReconcileService.canRun() then
		return
	end

	PlatformPaymentReconcileService.bindOwner(PlatformPaymentReconcileService.currentUserId())

	if PlatformPaymentReconcileService.usesEntitlementEvents() then
		if PlatformPaymentReconcileService.hasPendingPayment() or s.pendingReason ~= nil then
			PlatformPaymentReconcileService.request(reason or "foreground")
		end

		return
	end

	if s.foregroundFrameId ~= nil then
		return
	end

	local generation = s.generation

	s.pendingForegroundReason = reason or "foreground"
	s.foregroundFrameId = TimerManager.addNextFrameCb(function()
		if not s.stopped and s.generation == generation then
			PlatformPaymentReconcileService.flushForegroundReconcile()
		end
	end)
end

function PlatformPaymentReconcileService.stopPolling()
	local s = PlatformPaymentReconcileService.state

	if s.pollTimerId ~= nil then
		TimerManager.removeTimer(s.pollTimerId)
	end

	s.pollTimerId = nil
end

function PlatformPaymentReconcileService.startPolling()
	local s = PlatformPaymentReconcileService.state

	if s.pollTimerId ~= nil or not PlatformPaymentReconcileService.canRun() then
		return
	end

	local epoch = s.callbackEpoch

	s.pollTimerId = TimerManager.addRepeatTimer(PlatformPaymentReconcileService.POLL_INTERVAL, function()
		if s.stopped or s.callbackEpoch ~= epoch then
			return
		end

		PlatformPaymentReconcileService.bindOwner(PlatformPaymentReconcileService.currentUserId())

		if PlatformPaymentReconcileService.shouldPoll() then
			PlatformPaymentReconcileService.reconcile("poll")
		end
	end)
end

function PlatformPaymentReconcileService:init(ready)
	if not self.canRun() then
		return false
	end

	local s = self.state

	s.stopped, s.initialized, s.runtimeReady = false, true, ready == true

	PlatformPaymentReconcileService.bindOwner(PlatformPaymentReconcileService.currentUserId())
	self.startPolling()

	if not PlatformPaymentReconcileService.ensureEventSubscription() then
		PlatformPaymentReconcileService.scheduleWork(self.READY_RETRY_INTERVAL)
	elseif s.pendingReason ~= nil then
		self.request(s.pendingReason)
	end

	return true
end

function PlatformPaymentReconcileService:shutdown()
	local s = self.state

	s.stopped, s.initialized, s.signedOut = true, false, true
	s.generation, s.callbackEpoch = s.generation + 1, s.callbackEpoch + 1

	PlatformPaymentReconcileService.cancelScheduledWork()
	self.stopPolling()

	if s.callbackRegistered then
		local register = PlatformPaymentReconcileService.registrationApi()

		if register then
			pcall(register, nil)
		end
	end

	s.callbackRegistered, s.eventSupported = false
	s.pendingReason, s.ownerUserId, s.lastCallTime, s.runtimeReady = nil, "", nil, false
end

return PlatformPaymentReconcileService
