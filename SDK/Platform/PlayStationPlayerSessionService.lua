-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\PlayStationPlayerSessionService.lua

local PlatformIdentityUtils = require("SDK.Platform.PlatformIdentityUtils")
local Context = require("SDK.Platform.PlatformShellActivityContext")
local Tokens = require("SDK.Platform.PlatformInviteTokenService")
local ShellConst = require("Common.Const.PlatformShellConst")
local TimerManager = require("Core.Timer.TimerManager")
local IDManager = require("Core.Common.IDManager")
local logger = require("SDK.Platform.PlatformLogger")
local Bridge = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local SessionBridge = CS.FunPlus.WorldX.SDK.Platform.PlayStationSessionLuaFacade
local PlayStationPlayerSessionService = {}

PlayStationPlayerSessionService.REFRESH_INTERVAL = 30
PlayStationPlayerSessionService.TOKEN_TYPE = ShellConst.TokenType.JoinGameByShell
PlayStationPlayerSessionService.TARGET_KEY = "open"
PlayStationPlayerSessionService.state = {
	activityInviteId = "",
	published = false,
	pendingPublish = false,
	publishSeq = 0,
	ownerUserId = "",
	initialized = false,
	waiters = {}
}

function PlayStationPlayerSessionService.isRuntimeReady()
	return Bridge.IsRuntimeInitialized() == true
end

function PlayStationPlayerSessionService.isGameUserServerReady()
	return Context.isGameUserServerReady()
end

function PlayStationPlayerSessionService.finishWaiters(success)
	local waiters = PlayStationPlayerSessionService.state.waiters

	PlayStationPlayerSessionService.state.waiters = {}

	for _, callback in ipairs(waiters) do
		callback(success)
	end
end

function PlayStationPlayerSessionService.bindSignedInUser()
	local owner = tostring(Bridge.GetSignedInUserId() or "")
	local state = PlayStationPlayerSessionService.state

	if owner ~= state.ownerUserId then
		state.publishSeq = state.publishSeq + 1
		state.ownerUserId = owner
		state.pendingPublish, state.published = false, false
		state.activityInviteId = ""

		PlayStationPlayerSessionService.finishWaiters(false)
	end

	return owner ~= ""
end

function PlayStationPlayerSessionService.buildCurrentActivity(token)
	local state = PlayStationPlayerSessionService.state

	if state.activityInviteId == "" then
		state.activityInviteId = IDManager.genStrID()
	end

	local activity = Context.buildCurrentActivity(token, state.ownerUserId, state.activityInviteId)

	if activity ~= nil then
		activity.joinRestriction, activity.joinable = "public", true
		activity.joinUnavailableReason = ""
		activity.currentPlayers, activity.maxPlayers = 1, 10
	end

	return activity
end

function PlayStationPlayerSessionService:isSupported()
	return Bridge.GetPlatformFamily() == PlatformIdentityUtils.Family.PlayStation and Bridge.IsSupported() == true and SessionBridge.IsSupported() == true
end

function PlayStationPlayerSessionService.ensureInitialized(runtimeReady)
	if not PlayStationPlayerSessionService:isSupported() or runtimeReady ~= true and not PlayStationPlayerSessionService.isRuntimeReady() then
		return false
	end

	local state = PlayStationPlayerSessionService.state

	state.initialized = true

	if state.timerId == nil then
		state.timerId = TimerManager.addRepeatTimer(PlayStationPlayerSessionService.REFRESH_INTERVAL, function()
			PlayStationPlayerSessionService.publishCurrentActivity("personal_entry_refresh", false)
		end)
	end

	return PlayStationPlayerSessionService.bindSignedInUser()
end

function PlayStationPlayerSessionService.publishCurrentActivity(reason, logFailure, options)
	options = options or {}

	if not PlayStationPlayerSessionService.ensureInitialized() or not PlayStationPlayerSessionService.isGameUserServerReady() then
		if options.onReady ~= nil then
			options.onReady(false)
		end

		return false
	end

	local state = PlayStationPlayerSessionService.state

	if options.onReady ~= nil then
		state.waiters[#state.waiters + 1] = options.onReady
	end

	if state.pendingPublish then
		return true
	end

	state.pendingPublish = true
	state.publishSeq = state.publishSeq + 1

	local seq, owner = state.publishSeq, state.ownerUserId

	Tokens:ensureToken(PlayStationPlayerSessionService.TOKEN_TYPE, PlayStationPlayerSessionService.TARGET_KEY, function(token, code)
		if seq ~= state.publishSeq then
			return
		end

		if owner ~= tostring(Bridge.GetSignedInUserId() or "") then
			PlayStationPlayerSessionService.bindSignedInUser()

			return
		end

		if code ~= Tokens.ErrorCode.SUCCESS or string.isNilOrEmpty(token) then
			state.pendingPublish, state.published = false, false

			PlayStationPlayerSessionService.finishWaiters(false)

			return
		end

		local activity = PlayStationPlayerSessionService.buildCurrentActivity(token)

		if activity == nil then
			state.pendingPublish = false

			PlayStationPlayerSessionService.finishWaiters(false)

			return
		end

		SessionBridge.EnsurePersonalSession(activity.connectionString, 0, function(success, result, message)
			if seq ~= state.publishSeq then
				return
			end

			if owner ~= tostring(Bridge.GetSignedInUserId() or "") then
				PlayStationPlayerSessionService.bindSignedInUser()

				return
			end

			state.pendingPublish, state.published = false, success

			if not success then
				logger:warn("PS personal entry publication failed result=%s message=%s", tostring(result), tostring(message))
			end

			PlayStationPlayerSessionService.finishWaiters(success)
		end)
	end, options.forceRenewToken == true)

	return true
end

function PlayStationPlayerSessionService:init(runtimeReady)
	if not PlayStationPlayerSessionService.ensureInitialized(runtimeReady) then
		return false
	end

	if not PlayStationPlayerSessionService.state.published then
		PlayStationPlayerSessionService.publishCurrentActivity("login_personal_entry", false)
	end

	return true
end

function PlayStationPlayerSessionService:prepareForInvite(callback)
	return PlayStationPlayerSessionService.publishCurrentActivity("prepare_system_invite", false, {
		onReady = callback
	})
end

function PlayStationPlayerSessionService:refreshCurrentTeamActivity(reason)
	return PlayStationPlayerSessionService.publishCurrentActivity(reason or "team_state_changed", false)
end

function PlayStationPlayerSessionService:clearCurrentActivity(reason)
	return self:refreshCurrentTeamActivity(reason)
end

function PlayStationPlayerSessionService:recreateCurrentTeamActivity(reason)
	return self:refreshCurrentTeamActivity(reason)
end

function PlayStationPlayerSessionService:publishLoginActivity()
	return PlayStationPlayerSessionService.publishCurrentActivity("login_personal_entry", false)
end

function PlayStationPlayerSessionService:ensureRepublishTimer()
	return PlayStationPlayerSessionService.ensureInitialized()
end

function PlayStationPlayerSessionService:shutdown()
	local state = PlayStationPlayerSessionService.state
	local owner = state.ownerUserId

	state.publishSeq = state.publishSeq + 1
	state.initialized, state.pendingPublish, state.published = false, false, false

	if state.timerId ~= nil then
		TimerManager.removeTimer(state.timerId)

		state.timerId = nil
	end

	state.ownerUserId, state.activityInviteId = "", ""

	PlayStationPlayerSessionService.finishWaiters(false)

	if owner ~= "" and PlayStationPlayerSessionService.isRuntimeReady() then
		SessionBridge.LeaveSession(0, function(success, result, message)
			if not success then
				logger:warn("PS personal entry shutdown failed result=%s message=%s", tostring(result), tostring(message))
			end
		end)
	end
end

function PlayStationPlayerSessionService:onSuspend()
	return
end

function PlayStationPlayerSessionService:onResume()
	return self:refreshCurrentTeamActivity("resume")
end

return PlayStationPlayerSessionService
