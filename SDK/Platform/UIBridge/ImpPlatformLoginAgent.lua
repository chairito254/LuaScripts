-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\UIBridge\\ImpPlatformLoginAgent.lua

local M = {
	AUTH_TIMEOUT_MS = 10000
}
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local PlatformLoginService = require("SDK.Platform.PlatformLoginService")
local PlatformEntryPrivilegeService = require("SDK.Platform.PlatformEntryPrivilegeService")
local CallbackHandler = require("Core.Common.CallbackHandler")
local logger = require("SDK.Platform.PlatformLogger")

logger:info("[platform_login] ImpPlatformLoginAgent loaded/registering hooks")

function M.getSdkVendorUid()
	local sdkManager = pg and pg.global and pg.global.sdkManager

	if sdkManager and sdkManager.getVendorUid then
		local vendorUid = sdkManager:getVendorUid()

		if not string.isNilOrEmpty(vendorUid) then
			return tostring(vendorUid)
		end
	end

	local platform = pg and pg.global and pg.global.platform

	if platform and platform.getSdkVendorUid then
		local vendorUid = platform:getSdkVendorUid()

		if not string.isNilOrEmpty(vendorUid) then
			return tostring(vendorUid)
		end
	end

	return nil
end

function M:_enrichLoginExtraInfo(extraInfo)
	if type(extraInfo) ~= "table" then
		logger:warn("[platform_identity_login] enrich_skip invalid extraInfo type=%s", tostring(type(extraInfo)))

		return
	end

	local platformUserId, platformDisplayName

	if PlatformLoginService then
		local _platformUser = PlatformLoginService:getCurrentUser()

		if _platformUser and not string.isNilOrEmpty(_platformUser.userId) then
			platformUserId = tostring(_platformUser.userId)
		end

		if _platformUser and not string.isNilOrEmpty(_platformUser.displayName) then
			platformDisplayName = tostring(_platformUser.displayName)
		end
	end

	platformUserId = platformUserId or M.getSdkVendorUid()

	if not string.isNilOrEmpty(platformUserId) then
		extraInfo.platformUserId = platformUserId
	else
		logger:error("[platform_identity_login] missing platformUserId")
	end

	if not string.isNilOrEmpty(platformDisplayName) then
		extraInfo.platformDisplayName = platformDisplayName
	end

	if PlatformBridgeLuaFacade and PlatformBridgeLuaFacade.GetCachedPlatformAuthCode then
		local authCode = PlatformBridgeLuaFacade.GetCachedPlatformAuthCode()

		if authCode and authCode ~= "" then
			extraInfo.psnAuthCode = authCode
		end
	end
end

function M.checkPlatformEntryPrivilege(loginAgent, onAllowed)
	if loginAgent._platformEntryPrivilegePending then
		logger:warn("[entry_privilege] entry privilege resolve already pending, ignored")

		return
	end

	loginAgent:startLoginAttempt()

	loginAgent._platformEntryPrivilegePending = true

	PlatformEntryPrivilegeService:init(pg.global.platform.runtimeReady == true)
	PlatformEntryPrivilegeService:checkLoginMultiplayerPrivilege(CallbackHandler(M, "onEntryPrivilegeResolved", loginAgent, onAllowed))
end

function M:onEntryPrivilegeResolved(loginAgent, onAllowed, allowed, reason)
	loginAgent._platformEntryPrivilegePending = nil

	if allowed == true then
		if type(onAllowed) == "function" then
			onAllowed()
		end

		return
	end

	logger:warn("[entry_privilege] multiplayer privilege denied before start game, reason=%s", tostring(reason))
	loginAgent:_showLoginFailedTip("LOGIN_PLATFORM_PRIVILEGE_FAILED", "platform_entry_privilege_denied", nil, {
		error_detail = tostring(reason)
	})
end

function M.loginClick(loginAgent)
	if loginAgent._platformPremiumEligibilityPending then
		return
	end

	loginAgent:updateLoginDiagnostics("platform_eligibility")

	local ui = pg.global.ui
	local UIConst = require("Const.UIConst")

	if not ui or not ui:checkUIVisible(UIConst.UI_ID_LOGIN) then
		loginAgent:doLoginClick()

		return
	end

	local premium = require("SDK.Platform.PlatformPremiumFeatureService")

	loginAgent._platformPremiumEligibilityPending = true

	local loginCtrl = ui.login

	if loginCtrl and loginCtrl.isInLogin then
		loginCtrl:stopLoginStateWatchdog()
	end

	pg.global.sdkManager:reportLoadingStep("login_connect", "waiting", {
		step = "platform_eligibility"
	})
	premium:checkEligibility(CallbackHandler(M, "onPremiumEligibilityResolved", loginAgent, loginCtrl))
end

function M:onPremiumEligibilityResolved(loginAgent, loginCtrl, success, code, msg)
	loginAgent._platformPremiumEligibilityPending = nil

	if success ~= true then
		pg.global.sdkManager:reportLoadingStep("login_connect", "blocked", {
			reason = "premium_denied",
			step = "platform_eligibility",
			error_code = code
		})
		logger:warn("premium eligibility check failed: code=%s msg=%s", tostring(code), tostring(msg))

		local activity = require("SDK.Platform.PlatformShellActivityService")

		activity:clearCurrentActivity("login_premium_denied")
		loginAgent:_showLoginFailedTip("LOGIN_PLATFORM_PREMIUM_FAILED")

		return
	end

	if loginCtrl and loginCtrl.isInLogin then
		loginCtrl:startLoginStateWatchdog()
	end

	loginAgent:updateLoginDiagnostics("platform_auth")

	if not PlatformBridgeLuaFacade or not PlatformBridgeLuaFacade.FetchPlatformAuthorizationCode then
		loginAgent:doLoginClick()

		return
	end

	pg.global.sdkManager:reportLoadingStep("login_connect", "waiting", {
		step = "platform_auth"
	})
	PlatformBridgeLuaFacade.FetchPlatformAuthorizationCode(M.AUTH_TIMEOUT_MS, CallbackHandler(M, "onPlatformAuthResolved", loginAgent))
end

function M:onPlatformAuthResolved(loginAgent, ok, code, msg)
	if ok ~= true then
		pg.global.sdkManager:reportLoadingStep("login_connect", "failed", {
			reason = "auth_code_failed",
			step = "platform_auth",
			error_code = code
		})
		logger:warn("平台 AuthToken 获取失败: errCode=%s msg=%s", tostring(code), tostring(msg))
		loginAgent:_showLoginFailedTip("LOGIN_PLATFORM_AUTH_FAILED")

		return
	end

	logger:info("平台 AuthToken 获取成功")
	loginAgent:doLoginClick()
end

function M.tryRefreshLoginTicket(loginAgent)
	local platform = pg.global.platform

	if not platform:isXbox() and not platform:isXboxPC() then
		return false
	end

	loginAgent:updateLoginDiagnostics("sdk_ticket_refresh")
	pg.global.sdkManager:reportLoadingStep("login_precheck", "waiting", {
		reason = "ticket_refresh"
	})
	pg.global.sdkManager:tryRefreshTicket(CallbackHandler(loginAgent, "verifySdk"))

	return true
end

logger:info("[platform_login] hook_registered target=LoginAgent methods=_enrichLoginExtraInfo,checkPlatformEntryPrivilege,loginClick,tryRefreshLoginTicket")

return M
