-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\PlatformShellActivityService.lua

local PlatformIdentityUtils = require("SDK.Platform.PlatformIdentityUtils")
local PlatformShellActivityContext = require("SDK.Platform.PlatformShellActivityContext")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local PlatformShellActivityService = {}

function PlatformShellActivityService.getService()
	local family = PlatformBridgeLuaFacade.GetPlatformFamily()

	if family == PlatformIdentityUtils.Family.PlayStation then
		return require("SDK.Platform.PlayStationPlayerSessionService")
	elseif family == PlatformIdentityUtils.Family.Xbox then
		return require("SDK.Platform.XboxMultiplayerActivityService")
	end

	return nil
end

function PlatformShellActivityService.isConsoleMatchStatusInit(player)
	return PlatformShellActivityContext.isConsoleMatchStatusInit(player)
end

function PlatformShellActivityService:init(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:init(...)
end

function PlatformShellActivityService:shutdown(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:shutdown(...)
end

function PlatformShellActivityService:clearCurrentActivity(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:clearCurrentActivity(...)
end

function PlatformShellActivityService:publishLoginActivity(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:publishLoginActivity(...)
end

function PlatformShellActivityService:ensureRepublishTimer(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:ensureRepublishTimer(...)
end

function PlatformShellActivityService:refreshCurrentTeamActivity(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:refreshCurrentTeamActivity(...)
end

function PlatformShellActivityService:recreateCurrentTeamActivity(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:recreateCurrentTeamActivity(...)
end

function PlatformShellActivityService:onSuspend(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:onSuspend(...)
end

function PlatformShellActivityService:onResume(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:onResume(...)
end

function PlatformShellActivityService:isSupported(...)
	local service = PlatformShellActivityService.getService()

	if service == nil then
		return false
	end

	return service:isSupported(...)
end

return PlatformShellActivityService
