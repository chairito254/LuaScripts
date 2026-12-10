-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\Platform\\UIBridge\\ImpPlatformLoginCtrl.lua

local M = {
	PSN_READY = 0,
	PSN_DIALOG_OPEN = 1
}
local PlatformDisplayNameInjector = require("SDK.Platform.UIBridge.PlatformDisplayNameInjector")
local PlatformDisplayNameConfig = require("SDK.Platform.UIBridge.PlatformDisplayNameConfig")
local PlatformLoginService = require("SDK.Platform.PlatformLoginService")
local SDKLoginConfig = require("SDK.SDKLoginConfig")
local ClientUtils = require("Utils.ClientUtils")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local csSDKManager = CS.FunPlus.WorldX.SDK.SDKManager

M.CONFIG = PlatformDisplayNameConfig.UI_Pb_Login_Panel

function M.hasBridgeDisplayName()
	return not string.isNilOrEmpty(PlatformLoginService.getBridgeDisplayName())
end

function M:getOnlineIDText()
	if pg.global.platform:isPS() then
		return ""
	end

	local currentUser = PlatformLoginService and PlatformLoginService:getCurrentUser()

	return PlatformDisplayNameInjector.getOnlineIDText({
		playerInfo = {
			platformDisplayName = currentUser and currentUser.displayName or ""
		},
		config = M.CONFIG
	})
end

function M.shouldBlockLoginClick(fromClick)
	if not SDKLoginConfig.isEnabled() or not pg.global.platform:isConsoleFamily() then
		return false
	end

	if not csSDKManager.HasSdkInitResult() then
		return true
	end

	if fromClick ~= true or not pg.global.platform:isPS() or not PlatformBridgeLuaFacade or not PlatformBridgeLuaFacade.GetPsnSignInStatus then
		return false
	end

	local status = PlatformBridgeLuaFacade.GetPsnSignInStatus(true)

	if status == M.PSN_READY then
		return false
	end

	if status == M.PSN_DIALOG_OPEN then
		return true, true
	end

	ClientUtils.showBubbleMessageRaw(pg.getGameString("LOGIN_PLATFORM_AUTH_FAILED"), 3)

	return true
end

function M.getAutoLoginBlockReason()
	if not pg.global.platform:isPS() then
		return nil
	end

	local ok, status = pcall(function()
		return PlatformBridgeLuaFacade.GetPsnSignInStatus(false)
	end)

	if not ok or status ~= M.PSN_READY then
		return "PsnSignInRequired"
	end
end

function M:shouldDeferLoginWatchdog(loginAgent)
	return loginAgent ~= nil and loginAgent._platformPremiumEligibilityPending == true
end

function M:refreshLoginButtonInteractable()
	local button = self and self.view and self.view.button

	if not button then
		return
	end

	local interactable = not self.isInLogin and not M.shouldBlockLoginClick()

	button.interactable = interactable
	button.visualInteractable = interactable
end

return M
