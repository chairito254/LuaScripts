-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\PlatformShellActivityContext.lua

local logger = require("SDK.Platform.PlatformLogger")
local Const = require("Common.Const.Const")
local MatchConst = require("Common.Const.MatchConst")
local CommonSwitch = require("Common.CommonSwitch")
local SysConfigData = require("Data.sys_config_data")
local PlatformShellTokenUtils = require("SDK.Platform.PlatformShellTokenUtils")
local PlatformShellActivityContext = {}

PlatformShellActivityContext.ACTIVITY_TARGET_KEY = "open"
PlatformShellActivityContext.DEFAULT_MAX_PLAYERS = 4
PlatformShellActivityContext.DEFAULT_CURRENT_PLAYERS = 1
PlatformShellActivityContext.DEFAULT_JOIN_RESTRICTION = "public"
PlatformShellActivityContext.NOT_JOINABLE_RESTRICTION = "invite_only"

function PlatformShellActivityContext.getMaxPlayers()
	local maxPlayers = tonumber(SysConfigData.MAX_PLAYER_NUM or 0) or 0

	if maxPlayers > 0 then
		return maxPlayers
	end

	local teamBase = Const.TEAM_BASE or {}

	return tonumber(teamBase.MAX_PLAYER_NUM or 0) or 0
end

function PlatformShellActivityContext.getResolvedMaxPlayers()
	local maxPlayers = PlatformShellActivityContext.getMaxPlayers()

	if maxPlayers > 0 then
		return maxPlayers
	end

	return PlatformShellActivityContext.DEFAULT_MAX_PLAYERS
end

function PlatformShellActivityContext.normalizeCurrentPlayers(currentPlayers, maxPlayers)
	local resolvedCurrentPlayers = tonumber(currentPlayers or 0) or 0
	local resolvedMaxPlayers = tonumber(maxPlayers or 0) or PlatformShellActivityContext.DEFAULT_MAX_PLAYERS

	if resolvedMaxPlayers < 1 then
		resolvedMaxPlayers = PlatformShellActivityContext.DEFAULT_MAX_PLAYERS
	end

	if resolvedCurrentPlayers < 1 then
		resolvedCurrentPlayers = PlatformShellActivityContext.DEFAULT_CURRENT_PLAYERS
	end

	if resolvedMaxPlayers < resolvedCurrentPlayers then
		resolvedCurrentPlayers = resolvedMaxPlayers
	end

	return resolvedCurrentPlayers, resolvedMaxPlayers
end

function PlatformShellActivityContext.getSelfUid()
	return tostring(pg.me.uid)
end

function PlatformShellActivityContext.isGameUserServerReady()
	local me = pg.me

	return me ~= nil and not string.isNilOrEmpty(PlatformShellActivityContext.getSelfUid()) and type(me.serverMsg) == "function" and me.server ~= nil and me.server ~= false
end

function PlatformShellActivityContext.getTeamInfo()
	return pg.me.teamInfo
end

function PlatformShellActivityContext.isValidTeamInfo(teamInfo)
	return teamInfo ~= nil and not string.isNilOrEmpty(teamInfo.teamId)
end

function PlatformShellActivityContext.countMembers(teamInfo)
	local count = 0
	local membersInfo = teamInfo and teamInfo.membersInfo

	if membersInfo == nil then
		return 0
	end

	for _, _ in pairs(membersInfo) do
		count = count + 1
	end

	return count
end

function PlatformShellActivityContext.isSelfInTeam()
	local me = pg.me

	if me and type(me.isInTeam) == "function" then
		return me:isInTeam() == true
	end

	return PlatformShellActivityContext.isValidTeamInfo(PlatformShellActivityContext.getTeamInfo())
end

function PlatformShellActivityContext.isSelfTeamLeader()
	local me = pg.me

	if me and type(me.isTeamLeader) == "function" then
		return me:isTeamLeader() == true
	end

	local teamInfo = PlatformShellActivityContext.getTeamInfo()

	if not teamInfo then
		logger:warn("isSelfTeamLeader failed not teamInfo")

		return false
	end

	return PlatformShellActivityContext.isValidTeamInfo(teamInfo) and PlatformShellActivityContext.getSelfUid() == tostring(teamInfo.leaderUid or "")
end

function PlatformShellActivityContext.isConsoleMatchStatusInit(player)
	return player ~= nil and player.isGuidancePlayer ~= true and player.matchStatus == MatchConst.MATCH_STATUS_INIT and type(player.isMatchStatusInit) == "function" and player:isMatchStatusInit()
end

function PlatformShellActivityContext.resolveActivityJoinState()
	local me = pg.me

	if not me or type(me.checkFunctionUnlock) ~= "function" or me:checkFunctionUnlock(Const.FUNCTION_NAME.TEAM) ~= true or CommonSwitch[Const.FUNCTION_NAME.TEAM] == false then
		return false, "team_function_locked"
	end

	if not PlatformShellActivityContext.isConsoleMatchStatusInit(me) then
		return false, "match_status_not_idle"
	end

	if PlatformShellActivityContext.isSelfInTeam() and not PlatformShellActivityContext.isSelfTeamLeader() then
		return false, "not_team_leader"
	end

	return true, "joinable"
end

function PlatformShellActivityContext.canAllowCrossPlatformJoin()
	return true
end

function PlatformShellActivityContext.buildCurrentActivity(platformJoinToken, ownerUserId, activityInviteId)
	platformJoinToken = tostring(platformJoinToken or "")

	if string.isNilOrEmpty(platformJoinToken) then
		return nil
	end

	local teamInfo = PlatformShellActivityContext.getTeamInfo()
	local memberCount = PlatformShellActivityContext.isValidTeamInfo(teamInfo) and PlatformShellActivityContext.countMembers(teamInfo) or PlatformShellActivityContext.DEFAULT_CURRENT_PLAYERS
	local currentPlayers, maxPlayers = PlatformShellActivityContext.normalizeCurrentPlayers(memberCount, PlatformShellActivityContext.getResolvedMaxPlayers())
	local joinable, joinUnavailableReason = PlatformShellActivityContext.resolveActivityJoinState()
	local connectionString = PlatformShellTokenUtils.buildConnectionString(PlatformShellTokenUtils.TokenType.JoinGameByShell, {
		inviteId = activityInviteId,
		inviterPlatformUserId = ownerUserId,
		inviterGameUid = PlatformShellActivityContext.getSelfUid(),
		inviteToken = platformJoinToken,
		targetKey = PlatformShellActivityContext.ACTIVITY_TARGET_KEY
	})

	return {
		groupId = "",
		connectionString = connectionString,
		currentPlayers = currentPlayers,
		maxPlayers = maxPlayers,
		allowCrossPlatformJoin = PlatformShellActivityContext.canAllowCrossPlatformJoin(),
		joinRestriction = joinable and PlatformShellActivityContext.DEFAULT_JOIN_RESTRICTION or PlatformShellActivityContext.NOT_JOINABLE_RESTRICTION,
		joinable = joinable,
		joinUnavailableReason = joinUnavailableReason
	}
end

return PlatformShellActivityContext
