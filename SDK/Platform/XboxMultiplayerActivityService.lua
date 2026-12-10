-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\XboxMultiplayerActivityService.lua

local PlatformIdentityUtils = require("SDK.Platform.PlatformIdentityUtils")
local PlatformShellActivityContext = require("SDK.Platform.PlatformShellActivityContext")
local logger = require("SDK.Platform.PlatformLogger")
local IDManager = require("Core.Common.IDManager")
local SysConfigData = require("Data.sys_config_data")
local TimerManager = require("Core.Timer.TimerManager")
local PlatformInviteTokenService = require("SDK.Platform.PlatformInviteTokenService")
local PlatformShellConst = require("Common.Const.PlatformShellConst")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local XboxActivityLuaFacade = CS.FunPlus.WorldX.SDK.Platform.XboxActivityLuaFacade
local XboxMultiplayerActivityService = {}

function XboxMultiplayerActivityService.isGameUserServerReady(...)
	return PlatformShellActivityContext.isGameUserServerReady(...)
end

function XboxMultiplayerActivityService.isSelfInTeam(...)
	return PlatformShellActivityContext.isSelfInTeam(...)
end

function XboxMultiplayerActivityService.isSelfTeamLeader(...)
	return PlatformShellActivityContext.isSelfTeamLeader(...)
end

XboxMultiplayerActivityService.DEFAULT_JOIN_RESTRICTION = "public"
XboxMultiplayerActivityService.NOT_JOINABLE_RESTRICTION = "invite_only"
XboxMultiplayerActivityService.DEFAULT_CURRENT_PLAYERS = 1
XboxMultiplayerActivityService.DEFAULT_MAX_PLAYERS = 4
XboxMultiplayerActivityService.TOKEN_TYPE_ACTIVITY = PlatformShellConst.TokenType.JoinGameByShell
XboxMultiplayerActivityService.ACTIVITY_TARGET_KEY = "open"
XboxMultiplayerActivityService.ACTIVITY_TOKEN_FRESH_MARGIN = 30
XboxMultiplayerActivityService.state = {
	pendingPublish = false,
	published = false,
	publishSeq = 0,
	ownerUserId = "",
	initialized = false,
	lastActivitySourceReason = "",
	lastActivityToken = "",
	suspendedWithActivity = false,
	platformJoinTokenRefreshing = false,
	activityInviteId = ""
}

function XboxMultiplayerActivityService.isPlatformSupported()
	return PlatformBridgeLuaFacade.GetPlatformFamily() == PlatformIdentityUtils.Family.Xbox and PlatformBridgeLuaFacade and PlatformBridgeLuaFacade.IsSupported and PlatformBridgeLuaFacade.IsSupported() == true
end

function XboxMultiplayerActivityService.supportsMultiplayerActivity()
	return XboxActivityLuaFacade.IsSupported() == true
end

function XboxMultiplayerActivityService.isRuntimeReady()
	return PlatformBridgeLuaFacade and PlatformBridgeLuaFacade.IsRuntimeInitialized and PlatformBridgeLuaFacade.IsRuntimeInitialized() == true
end

function XboxMultiplayerActivityService.getSignedInUserId()
	if not PlatformBridgeLuaFacade or not PlatformBridgeLuaFacade.GetSignedInUserId then
		return ""
	end

	local userId = PlatformBridgeLuaFacade.GetSignedInUserId()

	if string.isNilOrEmpty(userId) then
		return ""
	end

	return tostring(userId)
end

function XboxMultiplayerActivityService.cancelRepublishTimer()
	if XboxMultiplayerActivityService.state.republishTimerId then
		TimerManager.removeTimer(XboxMultiplayerActivityService.state.republishTimerId)

		XboxMultiplayerActivityService.state.republishTimerId = nil
	end
end

function XboxMultiplayerActivityService.clearCachedActivityToken()
	XboxMultiplayerActivityService.state.lastActivityToken = ""
	XboxMultiplayerActivityService.state.lastActivitySourceReason = ""
end

function XboxMultiplayerActivityService.clearActivityInviteId()
	XboxMultiplayerActivityService.state.activityInviteId = ""
end

function XboxMultiplayerActivityService.getActivityTokenTtl()
	return tonumber(SysConfigData and SysConfigData.TEAM_TOKEN_EXPIREDTIME or 0) or 0
end

function XboxMultiplayerActivityService.getActivityRepublishInterval()
	local ttl = XboxMultiplayerActivityService.getActivityTokenTtl()

	if ttl > XboxMultiplayerActivityService.ACTIVITY_TOKEN_FRESH_MARGIN then
		return ttl - XboxMultiplayerActivityService.ACTIVITY_TOKEN_FRESH_MARGIN
	end

	return math.max(1, math.floor(ttl / 2))
end

function XboxMultiplayerActivityService.ensureRepublishTimerInternal()
	if XboxMultiplayerActivityService.state.republishTimerId then
		return
	end

	XboxMultiplayerActivityService.state.republishTimerId = TimerManager.addRepeatTimer(XboxMultiplayerActivityService.getActivityRepublishInterval(), function()
		XboxMultiplayerActivityService.publishCurrentActivity("mpa_activity_token_renew", true, {
			forceRenewToken = true
		})
	end)
end

function XboxMultiplayerActivityService.resetState(clearOwner)
	XboxMultiplayerActivityService.state.publishSeq = XboxMultiplayerActivityService.state.publishSeq + 1
	XboxMultiplayerActivityService.state.published = false
	XboxMultiplayerActivityService.state.pendingPublish = false

	XboxMultiplayerActivityService.clearActivityInviteId()

	XboxMultiplayerActivityService.state.platformJoinTokenRefreshing = false
	XboxMultiplayerActivityService.state.suspendedWithActivity = false

	XboxMultiplayerActivityService.cancelRepublishTimer()
	XboxMultiplayerActivityService.clearCachedActivityToken()

	if clearOwner ~= false then
		XboxMultiplayerActivityService.state.ownerUserId = ""
	end
end

function XboxMultiplayerActivityService.resetLocalStateAfterShutdown()
	XboxMultiplayerActivityService.state.published = false
	XboxMultiplayerActivityService.state.pendingPublish = false

	XboxMultiplayerActivityService.clearActivityInviteId()

	XboxMultiplayerActivityService.state.platformJoinTokenRefreshing = false
	XboxMultiplayerActivityService.state.suspendedWithActivity = false

	XboxMultiplayerActivityService.cancelRepublishTimer()
	XboxMultiplayerActivityService.clearCachedActivityToken()

	XboxMultiplayerActivityService.state.ownerUserId = ""
end

function XboxMultiplayerActivityService.bindSignedInUser()
	local ownerUserId = XboxMultiplayerActivityService.getSignedInUserId()

	if string.isNilOrEmpty(ownerUserId) then
		XboxMultiplayerActivityService.resetState()

		return false
	end

	if XboxMultiplayerActivityService.state.ownerUserId ~= ownerUserId then
		local hasPreviousOwner = not string.isNilOrEmpty(XboxMultiplayerActivityService.state.ownerUserId)

		if hasPreviousOwner then
			PlatformInviteTokenService:clear(XboxMultiplayerActivityService.TOKEN_TYPE_ACTIVITY, XboxMultiplayerActivityService.ACTIVITY_TARGET_KEY)
		end

		XboxMultiplayerActivityService.resetState(false)

		XboxMultiplayerActivityService.state.ownerUserId = ownerUserId
	end

	return true
end

function XboxMultiplayerActivityService.getActivityInviteId()
	if string.isNilOrEmpty(XboxMultiplayerActivityService.state.activityInviteId) then
		XboxMultiplayerActivityService.state.activityInviteId = IDManager.genStrID()
	end

	return XboxMultiplayerActivityService.state.activityInviteId
end

function XboxMultiplayerActivityService.buildCurrentActivity(platformJoinToken)
	return PlatformShellActivityContext.buildCurrentActivity(platformJoinToken, XboxMultiplayerActivityService.state.ownerUserId, XboxMultiplayerActivityService.getActivityInviteId())
end

function XboxMultiplayerActivityService.publishActivityDirect(activity, sourceReason, publishSeq, platformJoinToken)
	XboxActivityLuaFacade.SetMultiplayerActivity(activity.connectionString, activity.currentPlayers, activity.maxPlayers, activity.groupId, activity.allowCrossPlatformJoin, activity.joinRestriction, 0, function(success, result, message)
		if publishSeq ~= XboxMultiplayerActivityService.state.publishSeq then
			return
		end

		XboxMultiplayerActivityService.state.pendingPublish = false

		if success then
			XboxMultiplayerActivityService.state.published = true
			XboxMultiplayerActivityService.state.lastActivityToken = tostring(platformJoinToken or "")
			XboxMultiplayerActivityService.state.lastActivitySourceReason = tostring(sourceReason or "")

			logger:info("SetMultiplayerActivity succeeded sourceReason=%s currentPlayers=%s maxPlayers=%s groupId=%s allowCrossPlatformJoin=%s joinRestriction=%s joinable=%s joinReason=%s connectionStringLen=%s", tostring(sourceReason), tostring(activity.currentPlayers), tostring(activity.maxPlayers), tostring(activity.groupId), tostring(activity.allowCrossPlatformJoin == true), tostring(activity.joinRestriction), tostring(activity.joinable == true), tostring(activity.joinUnavailableReason), tostring(string.len(tostring(activity.connectionString or ""))))

			return
		end

		XboxMultiplayerActivityService.state.published = false

		XboxMultiplayerActivityService.clearCachedActivityToken()
		logger:warn("SetMultiplayerActivity failed sourceReason=%s result=%s message=%s", tostring(sourceReason), tostring(result), tostring(message))
	end)
end

function XboxMultiplayerActivityService.clearActivity(sourceReason)
	local state = XboxMultiplayerActivityService.state
	local hasActivity = state.published or state.pendingPublish

	state.publishSeq = state.publishSeq + 1
	state.pendingPublish = false
	state.platformJoinTokenRefreshing = false

	XboxMultiplayerActivityService.clearCachedActivityToken()
	XboxMultiplayerActivityService.clearActivityInviteId()

	if not hasActivity then
		return true
	end

	local seq, owner = state.publishSeq, state.ownerUserId

	XboxActivityLuaFacade.ClearMultiplayerActivity(sourceReason or "", 0, function(success, result, message)
		if seq ~= state.publishSeq or owner ~= XboxMultiplayerActivityService.getSignedInUserId() then
			return
		end

		if success then
			state.published = false
		else
			logger:warn("Clear Xbox activity failed result=%s message=%s", tostring(result), tostring(message))
		end
	end)

	return true
end

function XboxMultiplayerActivityService.isTokenRequestFailed(errCode)
	return errCode ~= nil and errCode ~= PlatformInviteTokenService.ErrorCode.SUCCESS
end

function XboxMultiplayerActivityService.publishCurrentActivity(sourceReason, logInitFailure, options)
	options = options or {}
	sourceReason = sourceReason or "team_activity_refresh"

	if not XboxMultiplayerActivityService:init() then
		if logInitFailure then
			logger:warn("MultiplayerActivity refresh skipped reason=init_failed sourceReason=%s supported=%s runtimeReady=%s", tostring(sourceReason), tostring(XboxMultiplayerActivityService:isSupported()), tostring(XboxMultiplayerActivityService.isRuntimeReady()))
		end

		return false
	end

	if not XboxMultiplayerActivityService.isRuntimeReady() or not XboxMultiplayerActivityService.bindSignedInUser() or not XboxMultiplayerActivityService.isGameUserServerReady() then
		XboxMultiplayerActivityService.clearActivity("game_user_not_ready")

		return false
	end

	if XboxMultiplayerActivityService.state.platformJoinTokenRefreshing then
		return XboxMultiplayerActivityService.state.published or XboxMultiplayerActivityService.state.pendingPublish
	end

	if options.reuseCachedActivityToken == true and options.forceRenewToken ~= true then
		local token = XboxMultiplayerActivityService.state.lastActivityToken

		if string.isNilOrEmpty(token) and PlatformInviteTokenService.getToken then
			token = PlatformInviteTokenService:getToken(XboxMultiplayerActivityService.TOKEN_TYPE_ACTIVITY, XboxMultiplayerActivityService.ACTIVITY_TARGET_KEY)
		end

		if not string.isNilOrEmpty(token) and XboxMultiplayerActivityService.isRuntimeReady() and XboxMultiplayerActivityService.bindSignedInUser() then
			XboxMultiplayerActivityService.state.pendingPublish = true
			XboxMultiplayerActivityService.state.publishSeq = XboxMultiplayerActivityService.state.publishSeq + 1

			local publishSeq = XboxMultiplayerActivityService.state.publishSeq
			local activity = XboxMultiplayerActivityService.buildCurrentActivity(token)

			if activity then
				XboxMultiplayerActivityService.publishActivityDirect(activity, sourceReason, publishSeq, token)

				return true
			end

			XboxMultiplayerActivityService.state.pendingPublish = false
		end
	end

	XboxMultiplayerActivityService.state.platformJoinTokenRefreshing = true
	XboxMultiplayerActivityService.state.pendingPublish = true
	XboxMultiplayerActivityService.state.publishSeq = XboxMultiplayerActivityService.state.publishSeq + 1

	local publishSeq = XboxMultiplayerActivityService.state.publishSeq

	PlatformInviteTokenService:ensureToken(XboxMultiplayerActivityService.TOKEN_TYPE_ACTIVITY, XboxMultiplayerActivityService.ACTIVITY_TARGET_KEY, function(token, errCode)
		if publishSeq ~= XboxMultiplayerActivityService.state.publishSeq then
			return
		end

		XboxMultiplayerActivityService.state.platformJoinTokenRefreshing = false

		if XboxMultiplayerActivityService.isTokenRequestFailed(errCode) or string.isNilOrEmpty(token) then
			XboxMultiplayerActivityService.state.pendingPublish = false

			logger:warn("MultiplayerActivity token request failed tokenType=%s targetKey=%s sourceReason=%s errCode=%s hasLastToken=%s", tostring(XboxMultiplayerActivityService.TOKEN_TYPE_ACTIVITY), tostring(XboxMultiplayerActivityService.ACTIVITY_TARGET_KEY), tostring(sourceReason), tostring(errCode or "empty_token"), tostring(not string.isNilOrEmpty(XboxMultiplayerActivityService.state.lastActivityToken)))

			return
		end

		if not XboxMultiplayerActivityService.isRuntimeReady() or not XboxMultiplayerActivityService.bindSignedInUser() or not XboxMultiplayerActivityService.isGameUserServerReady() then
			if publishSeq == XboxMultiplayerActivityService.state.publishSeq then
				XboxMultiplayerActivityService.state.pendingPublish = false
			end

			XboxMultiplayerActivityService.clearCachedActivityToken()
			logger:warn("MultiplayerActivity publish skipped reason=runtime_not_ready sourceReason=%s", tostring(sourceReason))

			return
		end

		if publishSeq ~= XboxMultiplayerActivityService.state.publishSeq then
			return
		end

		local activity = XboxMultiplayerActivityService.buildCurrentActivity(token)

		if not activity then
			XboxMultiplayerActivityService.state.pendingPublish = false

			XboxMultiplayerActivityService.clearCachedActivityToken()
			logger:warn("MultiplayerActivity publish skipped reason=missing_platform_join_token sourceReason=%s", tostring(sourceReason))

			return
		end

		XboxMultiplayerActivityService.publishActivityDirect(activity, sourceReason, publishSeq, token)
	end, options.forceRenewToken == true)

	return true
end

function XboxMultiplayerActivityService:isSupported()
	return XboxMultiplayerActivityService.isPlatformSupported() and XboxMultiplayerActivityService.supportsMultiplayerActivity()
end

function XboxMultiplayerActivityService:init(runtimeReady)
	if XboxMultiplayerActivityService.state.initialized then
		return true
	end

	if not self:isSupported() then
		return false
	end

	if runtimeReady ~= true and not XboxMultiplayerActivityService.isRuntimeReady() then
		return false
	end

	XboxMultiplayerActivityService.state.initialized = true

	XboxMultiplayerActivityService.bindSignedInUser()

	return true
end

function XboxMultiplayerActivityService:shutdown()
	local hasActivityToClear = XboxMultiplayerActivityService.state.published or XboxMultiplayerActivityService.state.pendingPublish

	if hasActivityToClear and self:isSupported() and XboxMultiplayerActivityService.isRuntimeReady() and not string.isNilOrEmpty(XboxMultiplayerActivityService.state.ownerUserId) then
		XboxMultiplayerActivityService.clearActivity("shutdown")
	end

	XboxMultiplayerActivityService.state.initialized = false
	XboxMultiplayerActivityService.state.publishSeq = XboxMultiplayerActivityService.state.publishSeq + 1

	XboxMultiplayerActivityService.resetLocalStateAfterShutdown()
end

function XboxMultiplayerActivityService:clearCurrentActivity(sourceReason)
	return XboxMultiplayerActivityService.publishCurrentActivity(sourceReason or "team_state_changed", false)
end

function XboxMultiplayerActivityService:publishLoginActivity()
	return XboxMultiplayerActivityService.publishCurrentActivity("login_activity", false, {
		forceRenewToken = true
	})
end

function XboxMultiplayerActivityService:ensureRepublishTimer()
	if not self:init() then
		return false
	end

	XboxMultiplayerActivityService.ensureRepublishTimerInternal()

	return true
end

function XboxMultiplayerActivityService:refreshCurrentTeamActivity(sourceReason)
	return XboxMultiplayerActivityService.publishCurrentActivity(sourceReason or "team_activity_refresh", true)
end

function XboxMultiplayerActivityService:recreateCurrentTeamActivity(sourceReason)
	return XboxMultiplayerActivityService.publishCurrentActivity(sourceReason or "team_leader_changed", true)
end

function XboxMultiplayerActivityService:onSuspend()
	XboxMultiplayerActivityService.state.suspendedWithActivity = XboxMultiplayerActivityService.state.published or XboxMultiplayerActivityService.state.pendingPublish
end

function XboxMultiplayerActivityService:onResume()
	XboxMultiplayerActivityService.state.suspendedWithActivity = false
end

return XboxMultiplayerActivityService
