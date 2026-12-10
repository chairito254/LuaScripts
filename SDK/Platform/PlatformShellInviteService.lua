-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\PlatformShellInviteService.lua

local IDManager = require("Core.Common.IDManager")
local logger = require("SDK.Platform.PlatformLogger")
local Const = require("Common.Const.Const")
local PlatformIdentityUtils = require("SDK.Platform.PlatformIdentityUtils")
local PlatformShellTokenUtils = require("SDK.Platform.PlatformShellTokenUtils")
local PlatformInviteTokenService = require("SDK.Platform.PlatformInviteTokenService")
local PlayStationPlayerSessionService = require("SDK.Platform.PlayStationPlayerSessionService")
local PlatformShellConst = require("Common.Const.PlatformShellConst")
local ClientConst = require("Const.ClientConst")
local PlatformNoticeUtils = require("SDK.Platform.PlatformNoticeUtils")
local NoticeDef = require("Common.NoticeDef")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local PlayStationSessionLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlayStationSessionLuaFacade
local XboxActivityLuaFacade = CS.FunPlus.WorldX.SDK.Platform.XboxActivityLuaFacade
local PlatformShellInviteService = {}

PlatformShellInviteService.MAX_PLATFORM_USER_ID = "18446744073709551615"
PlatformShellInviteService.state = {
	ownerUserId = "",
	initialized = false,
	inFlightShellInvitesByTokenType = {}
}

function PlatformShellInviteService.isPlatformSupported()
	return PlatformBridgeLuaFacade and PlatformBridgeLuaFacade.IsSupported and PlatformBridgeLuaFacade.IsSupported()
end

function PlatformShellInviteService.supportsShellInvites()
	local family = PlatformBridgeLuaFacade.GetPlatformFamily()

	if family == PlatformIdentityUtils.Family.PlayStation then
		return PlayStationSessionLuaFacade.IsSupported() == true
	end

	if family == PlatformIdentityUtils.Family.Xbox then
		return XboxActivityLuaFacade.IsSupported() == true
	end

	return false
end

function PlatformShellInviteService.isRuntimeReady()
	return PlatformBridgeLuaFacade and PlatformBridgeLuaFacade.IsRuntimeInitialized and PlatformBridgeLuaFacade.IsRuntimeInitialized() == true
end

function PlatformShellInviteService.getSignedInUserId()
	if not PlatformBridgeLuaFacade or not PlatformBridgeLuaFacade.GetSignedInUserId then
		return ""
	end

	local userId = PlatformBridgeLuaFacade.GetSignedInUserId()

	if string.isNilOrEmpty(userId) then
		return ""
	end

	return tostring(userId)
end

function PlatformShellInviteService.resetPendingStateInternal(clearOwner)
	if clearOwner ~= false then
		PlatformShellInviteService.state.ownerUserId = ""
	end
end

function PlatformShellInviteService.bindSignedInUser()
	local ownerUserId = PlatformShellInviteService.getSignedInUserId()

	if string.isNilOrEmpty(ownerUserId) then
		PlatformShellInviteService.resetPendingStateInternal()

		return false
	end

	if PlatformShellInviteService.state.ownerUserId ~= ownerUserId then
		PlatformShellInviteService.resetPendingStateInternal(false)

		PlatformShellInviteService.state.ownerUserId = ownerUserId
	end

	return true
end

function PlatformShellInviteService.showNoticeTip(noticeId)
	PlatformNoticeUtils.showTextTipById(noticeId)
end

function PlatformShellInviteService._logShellInviteIdentity(level, message, tokenType, playerInfo, targetKey)
	local logFunc = logger[level] or logger.info

	logFunc(logger, message .. " tokenType=%s targetKey=%s uid=%s playerId=%s hasMappedGameUid=%s platformFamily=%s platformUserId=%s isPlatformFriend=%s source=%s", tostring(tokenType or ""), tostring(targetKey or ""), tostring(type(playerInfo) == "table" and playerInfo.uid or ""), tostring(type(playerInfo) == "table" and playerInfo.playerId or ""), tostring(type(playerInfo) == "table" and playerInfo.hasMappedGameUid == true), tostring(PlatformIdentityUtils.resolvePlayerInfoFamily(playerInfo) or ""), tostring(PlatformIdentityUtils.resolvePlatformUserId(playerInfo) or ""), tostring(type(playerInfo) == "table" and playerInfo.isPlatformFriend == true), tostring(type(playerInfo) == "table" and playerInfo.source or ""))
end

function PlatformShellInviteService.isShellActivityInviteDisabledByGm()
	local prefsCacheUtils = pg and pg.global and pg.global.prefsCacheUtils

	if not prefsCacheUtils or type(prefsCacheUtils.getBool) ~= "function" then
		return false
	end

	return prefsCacheUtils:getBool(ClientConst.PrefKey.GmDisableShellActivityInvite, false) == true
end

function PlatformShellInviteService.resolveIdentity(playerInfo)
	if type(playerInfo) ~= "table" then
		return nil
	end

	local platformFamily = PlatformIdentityUtils.resolvePlayerInfoFamily(playerInfo)
	local platformUserId = PlatformIdentityUtils.resolvePlatformUserId(playerInfo)

	if string.isNilOrEmpty(platformFamily) and string.isNilOrEmpty(platformUserId) then
		return nil
	end

	return {
		platformFamily = platformFamily,
		platformUserId = platformUserId
	}
end

function PlatformShellInviteService.buildNormalizedPlayerInfo(playerInfo)
	if type(playerInfo) ~= "table" then
		return playerInfo
	end

	local identity = PlatformShellInviteService.resolveIdentity(playerInfo)

	if not identity then
		return playerInfo
	end

	return {
		platformFamily = identity.platformFamily or "",
		platform = playerInfo.platform or "",
		os = playerInfo.os or "",
		isAllowedCrossPlatform = playerInfo.isAllowedCrossPlatform,
		platformUserId = identity.platformUserId or "",
		uid = playerInfo.uid or playerInfo.playerId or "",
		playerId = playerInfo.playerId or playerInfo.uid or "",
		hasMappedGameUid = playerInfo.hasMappedGameUid,
		isPlatformFriend = playerInfo.isPlatformFriend
	}
end

function PlatformShellInviteService.resolveGameUid(playerInfo)
	if type(playerInfo) ~= "table" then
		return ""
	end

	return tostring(playerInfo.uid or playerInfo.playerId or "")
end

function PlatformShellInviteService.resolveTargetKey(playerInfo)
	local platformUserId = PlatformIdentityUtils.resolvePlatformUserId(playerInfo)

	if not string.isNilOrEmpty(platformUserId) then
		local platformFamily = PlatformIdentityUtils.resolvePlayerInfoFamily(playerInfo) or PlatformIdentityUtils.UnknownFamily
		local gameUid = PlatformShellInviteService.resolveGameUid(playerInfo)

		if not string.isNilOrEmpty(gameUid) then
			return string.format("p:%s:%s:g:%s", tostring(platformFamily or ""), tostring(platformUserId or ""), gameUid)
		end

		return string.format("p:%s:%s", tostring(platformFamily or ""), tostring(platformUserId or ""))
	end

	return ""
end

function PlatformShellInviteService:isSupported()
	return PlatformShellInviteService.isPlatformSupported() and PlatformShellInviteService.supportsShellInvites()
end

function PlatformShellInviteService:init(runtimeReady)
	if PlatformShellInviteService.state.initialized then
		return true
	end

	if not self:isSupported() then
		return false
	end

	if runtimeReady ~= true and not PlatformShellInviteService.isRuntimeReady() then
		return false
	end

	if not PlatformShellInviteService.bindSignedInUser() then
		return false
	end

	PlatformShellInviteService.state.initialized = true

	logger:info("PlatformShellInviteService 已启动。")

	return true
end

function PlatformShellInviteService:shutdown()
	PlatformShellInviteService.state.initialized = false

	self:resetPendingState()
end

function PlatformShellInviteService:resetPendingState()
	PlatformShellInviteService.resetPendingStateInternal()
end

function PlatformShellInviteService.isValidPlatformUserId(platformUserId)
	if not platformUserId or not platformUserId:match("^[0-9]+$") then
		return false
	end

	local digits = platformUserId:gsub("^0+", "")
	local maxId = PlatformShellInviteService.MAX_PLATFORM_USER_ID

	return #digits > 0 and (#digits < #maxId or #digits == #maxId and digits <= maxId)
end

function PlatformShellInviteService.canHandleShellInvite(playerInfo)
	if not PlatformShellInviteService:isSupported() or PlatformShellInviteService.isShellActivityInviteDisabledByGm() then
		return false
	end

	local currentFamily = PlatformIdentityUtils.getCurrentPlatformFamily()
	local targetFamily = PlatformIdentityUtils.resolvePlayerInfoFamily(playerInfo) or PlatformIdentityUtils.UnknownFamily
	local targetPlatformUserId = PlatformIdentityUtils.resolvePlatformUserId(playerInfo)
	local hasValidPlatformUserId = PlatformShellInviteService.isValidPlatformUserId(targetPlatformUserId)
	local eligible = PlatformIdentityUtils.isConsoleFamily(currentFamily) and targetFamily == currentFamily and hasValidPlatformUserId

	return eligible, {
		currentFamily = currentFamily,
		targetFamily = targetFamily,
		targetPlatformUserId = targetPlatformUserId,
		hasValidPlatformUserId = hasValidPlatformUserId
	}
end

function PlatformShellInviteService.sendShellActivityInviteWithToken(tokenType, targetPlatformUserId, inviteToken, targetKey, options)
	local inflight = tokenType ~= nil and PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType] or nil

	if not PlatformShellTokenUtils.canBuildConnectionString(tokenType) then
		logger:warn("sendShellActivityInviteWithToken 未知 tokenType=%s", tostring(tokenType))

		if inflight then
			inflight[targetPlatformUserId] = nil
		end

		return
	end

	local inviterPlatformUserId = PlatformShellInviteService.getSignedInUserId()

	if string.isNilOrEmpty(inviterPlatformUserId) then
		logger:warn("dispatchShellActivityPublish 缺少 inviter platformUserId tokenType=%s", tostring(tokenType))

		if inflight then
			inflight[targetPlatformUserId] = nil
		end

		return
	end

	options = type(options) == "table" and options or nil

	local inviteId = IDManager.genStrID()
	local connectionString = PlatformShellTokenUtils.buildConnectionString(tokenType, {
		inviteId = inviteId,
		inviterPlatformUserId = inviterPlatformUserId,
		inviterGameUid = tostring(pg and pg.me and pg.me.uid or ""),
		inviteToken = inviteToken,
		invitedPlatformUserId = targetPlatformUserId,
		targetKey = targetKey,
		inviteWorldType = options and options.inviteWorldType or "",
		homeCampInviteId = options and options.homeCampInviteId or ""
	})

	if string.isNilOrEmpty(connectionString) then
		logger:warn("Shell invite connectionString 为空 tokenType=%s", tostring(tokenType))

		if inflight then
			inflight[targetPlatformUserId] = nil
		end

		return
	end

	local isPlayStation = PlatformBridgeLuaFacade.GetPlatformFamily() == PlatformIdentityUtils.Family.PlayStation

	local function callback(success, result, message)
		if inflight then
			inflight[targetPlatformUserId] = nil
		end

		if tokenType == PlatformShellConst.TokenType.InviteEnterPhotoWorld then
			logger:info("[PHOTO_SHELL] MPA send result success=%s result=%s message=%s target=%s", tostring(success), tostring(result), tostring(message), tostring(targetPlatformUserId))
		end

		if not success then
			logger:error("Shell invite 发送失败 tokenType=%s result=%s message=%s", tostring(tokenType), tostring(result), tostring(message))

			return
		end

		if pg and pg.global and pg.global.ui and pg.global.ui.tips then
			pg.global.ui.tips:showTextTip(pg.getGameString("SEND_INVITE_SUCCESS"))
		end
	end

	if isPlayStation then
		PlayStationSessionLuaFacade.SendInvitation(targetPlatformUserId, connectionString, 0, callback)
	else
		XboxActivityLuaFacade.SendMultiplayerActivityInvite(targetPlatformUserId, connectionString, true, tokenType, 0, callback)
	end
end

function PlatformShellInviteService.dispatchShellActivityPublish(tokenType, targetPlatformUserId, targetKey, options)
	if PlatformBridgeLuaFacade.GetPlatformFamily() ~= PlatformIdentityUtils.Family.PlayStation then
		return PlatformShellInviteService.dispatchShellActivityToken(tokenType, targetPlatformUserId, targetKey, options)
	end

	local owner = PlatformBridgeLuaFacade.GetSignedInUserId()

	PlayStationPlayerSessionService:prepareForInvite(function(success)
		local isSameOwner = owner == PlatformBridgeLuaFacade.GetSignedInUserId()

		if not success or not isSameOwner then
			if not success and isSameOwner then
				logger:error("Shell invite prepare PlayerSession failed tokenType=%s", tokenType)
			end

			local inflight = PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType]

			if inflight ~= nil then
				inflight[targetPlatformUserId] = nil
			end

			return
		end

		PlatformShellInviteService.dispatchShellActivityToken(tokenType, targetPlatformUserId, targetKey, options)
	end)
end

function PlatformShellInviteService.dispatchShellActivityToken(tokenType, targetPlatformUserId, targetKey, options)
	PlatformInviteTokenService:ensureToken(tokenType, targetKey, function(inviteToken, errCode)
		if errCode ~= PlatformInviteTokenService.ErrorCode.SUCCESS or string.isNilOrEmpty(inviteToken) then
			local inflight = PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType]

			if inflight then
				inflight[targetPlatformUserId] = nil
			end

			logger:warn("Shell invite token 为空 tokenType=%s targetKey=%s errCode=%s", tostring(tokenType), tostring(targetKey), tostring(errCode or "empty_token"))

			return
		end

		PlatformShellInviteService.sendShellActivityInviteWithToken(tokenType, targetPlatformUserId, inviteToken, targetKey, options)
	end, options and options.forceTokenRenew == true)
end

function PlatformShellInviteService:sendShellActivityInvite(tokenType, playerInfo, options)
	local eligible, identity = PlatformShellInviteService.canHandleShellInvite(playerInfo)

	if not identity then
		return false
	end

	if not eligible then
		logger:info("Shell invite fallback: tokenType=%s currentFamily=%s targetFamily=%s hasValidPlatformUserId=%s", tostring(tokenType), tostring(identity.currentFamily), tostring(identity.targetFamily), tostring(identity.hasValidPlatformUserId))

		return false
	end

	if not PlatformShellTokenUtils.canBuildConnectionString(tokenType) then
		logger:warn("sendShellActivityInvite 未知 tokenType=%s", tostring(tokenType))

		return false
	end

	if PlatformShellConst.isOpenTargetTokenType(tokenType) then
		logger:warn("sendShellActivityInvite 不支持 open target tokenType=%s", tostring(tokenType))

		return false
	end

	local normalizedPlayerInfo = PlatformShellInviteService.buildNormalizedPlayerInfo(playerInfo)
	local targetKey = PlatformShellInviteService.resolveTargetKey(normalizedPlayerInfo)

	if tokenType == PlatformShellConst.TokenType.InviteEnterPhotoWorld then
		logger:info("[PHOTO_SHELL] sendShellActivityInvite currentFamily=%s targetFamily=%s targetKey=%s", tostring(identity.currentFamily), tostring(identity.targetFamily), tostring(targetKey))
	end

	local targetPlatformUserId = identity.targetPlatformUserId

	PlatformShellInviteService._logShellInviteIdentity("info", "Shell invite resolved target", tokenType, normalizedPlayerInfo, targetKey)

	PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType] = PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType] or {}

	if PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType][targetPlatformUserId] then
		logger:debug("Shell invite 已在飞行中,跳过重复触发 tokenType=%s target=%s", tostring(tokenType), tostring(targetPlatformUserId))

		return true
	end

	PlatformShellInviteService.state.inFlightShellInvitesByTokenType[tokenType][targetPlatformUserId] = true

	PlatformShellInviteService.dispatchShellActivityPublish(tokenType, targetPlatformUserId, targetKey, options)

	return true
end

function PlatformShellInviteService:sendHomeCampInvite(playerInfo, homeCampInviteId)
	if string.isNilOrEmpty(homeCampInviteId) then
		return false
	end

	if PlatformIdentityUtils.getCurrentPlatformFamily() == PlatformIdentityUtils.Family.PlayStation then
		return false
	end

	return self:sendShellActivityInvite(PlatformShellConst.TokenType.InviteHomeCamp, playerInfo, {
		homeCampInviteId = homeCampInviteId
	})
end

function PlatformShellInviteService:sendPetExchangeInvite(playerInfo)
	return self:sendShellActivityInvite(PlatformShellConst.TokenType.InviteExchangePet, playerInfo, {
		forceTokenRenew = true,
		inviteWorldType = Const.InviteWorldType.EXCHANGE_PET
	})
end

return PlatformShellInviteService
