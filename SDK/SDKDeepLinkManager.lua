-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\SDKDeepLinkManager.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("SDKDeepLinkManager")
local CsSDKDeepLinkManager = CS.FunPlus.WorldX.SDK.SDKDeepLinkManager
local CsSDKManager = CS.FunPlus.WorldX.SDK.SDKManager
local SDKDeepLinkManager = {}
local LUA_CONSUMER_PREFER_OVER_CS = false
local LUA_CONSUMER_FORCE_TAKEOVER = false
local _isRegistered = false
local _isReplayingCache = false
local _cachedAppIdentifierScheme
local _isAppIdentifierCached = false

local function getAppIdentifierScheme()
	if not _isAppIdentifierCached then
		_isAppIdentifierCached = true

		local identifier = CsSDKManager.GetApplicationIdentifier()

		if type(identifier) == "string" and identifier ~= "" then
			_cachedAppIdentifierScheme = string.lower(identifier)
		end
	end

	return _cachedAppIdentifierScheme
end

local function getQueryValue(query, key)
	if not query then
		return nil
	end

	local val = query[key]

	if type(val) == "string" then
		return val
	elseif type(val) == "table" then
		return val
	end

	return nil
end

local function getQuerySingleValue(query, key)
	local val = getQueryValue(query, key)

	if type(val) == "table" then
		return val[1]
	end

	return val
end

local function isHostMatch(host, expectedHost, matchSuffix)
	if expectedHost == nil then
		return true
	end

	if not host then
		return false
	end

	if expectedHost == "" then
		return host == ""
	end

	if string.sub(expectedHost, 1, 2) == "*." then
		local dotSuffix = string.sub(expectedHost, 2)

		return #host > #dotSuffix and string.sub(host, -#dotSuffix) == dotSuffix
	end

	local isLeadingDot = string.sub(expectedHost, 1, 1) == "."

	if not matchSuffix and not isLeadingDot then
		return host == expectedHost
	end

	local suffix = isLeadingDot and string.sub(expectedHost, 2) or expectedHost

	if suffix == "" then
		return false
	end

	if host == suffix then
		return true
	end

	local dotSuffix = "." .. suffix

	return #host > #dotSuffix and string.sub(host, -#dotSuffix) == dotSuffix
end

local function isPathMatch(path, expectedPrefix)
	if not expectedPrefix or expectedPrefix == "" then
		return true
	end

	if not path then
		return false
	end

	if #expectedPrefix > 1 and string.sub(expectedPrefix, -1) == "/" then
		expectedPrefix = string.sub(expectedPrefix, 1, -2)
	end

	if path == expectedPrefix then
		return true
	end

	return string.sub(path, 1, #expectedPrefix + 1) == expectedPrefix .. "/"
end

function SDKDeepLinkManager.init()
	if _isRegistered then
		return
	end

	_isRegistered = true
	_isReplayingCache = true
	pg.global.sdkDeepLinkManager = SDKDeepLinkManager

	local lua_consumer_func_name = "pg.global.sdkDeepLinkManager._onDeepLinkReceived"
	local ok, err = pcall(CsSDKDeepLinkManager.RegisterLuaGlobalConsumer, lua_consumer_func_name, LUA_CONSUMER_PREFER_OVER_CS)

	_isReplayingCache = false

	if not ok then
		_isRegistered = false

		logger:error("[SDKDeepLinkManager] Init failed, call C# method (RegisterLuaGlobalConsumer) error: %s", err)
	end
end

function SDKDeepLinkManager.destroy()
	if not _isRegistered then
		return
	end

	_isRegistered = false
	_isReplayingCache = false

	CsSDKDeepLinkManager.ClearLuaGlobalConsumer()
end

function SDKDeepLinkManager._onDeepLinkReceived(uriInfo)
	if not uriInfo then
		return false
	end

	if SDKDeepLinkManager._tryHandleAFOneLinkAndGoogleAce(uriInfo) then
		return true
	end

	if _isReplayingCache then
		return false
	end

	if LUA_CONSUMER_PREFER_OVER_CS and LUA_CONSUMER_FORCE_TAKEOVER then
		if uriInfo.OriginalString then
			CsSDKDeepLinkManager.TryConsumeDeepLinkByCs(uriInfo.OriginalString)
		end

		return true
	end

	return false
end

function SDKDeepLinkManager._tryHandleAFOneLinkAndGoogleAce(uriInfo)
	local afOneLinkScheme = "https"
	local afOneLinkHost = "*.onelink.me"
	local afOneLinkPathPrefix
	local appIdentifierScheme = getAppIdentifierScheme()
	local ulinkScheme = "https"
	local ulinkHost = "*.ulink.frontline-inc.org"
	local ulinkPathPrefix
	local scheme = uriInfo.Scheme
	local host = uriInfo.Host
	local path = uriInfo.AbsolutePath
	local isAFOneLink = scheme == afOneLinkScheme and isHostMatch(host, afOneLinkHost) and isPathMatch(path, afOneLinkPathPrefix)
	local isAppIdentifierLink = appIdentifierScheme ~= nil and scheme == appIdentifierScheme
	local isUniversalLink = scheme == ulinkScheme and isHostMatch(host, ulinkHost) and isPathMatch(path, ulinkPathPrefix)

	if not isAFOneLink and not isAppIdentifierLink and not isUniversalLink then
		return false
	end

	local deepLinkValue = getQuerySingleValue(uriInfo.Query, "deep_link_value")

	if not deepLinkValue or deepLinkValue == "" then
		return false
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[SDKDeepLinkManager] AF OneLink / Google ACE matched, deep_link_value = %s, url = %s", deepLinkValue, tostring(uriInfo.OriginalString))
	end

	if SwitchConfigIsDebug and ClientConfigEnvType ~= 1 then
		local deepLinkValue = getQuerySingleValue(uriInfo.Query, "deep_link_value")
		local desc = string.format("[该弹窗仅调试模式下会打开]\n实际业务逻辑未实现, 此处弹出一个占位提示\n原始URL: %s\n深度链接值: %s", tostring(uriInfo.OriginalString), deepLinkValue)

		pg.global.showConfirmMsgRaw("AF OneLink / Google Ace 深度链接调试", desc, nil, true)
	end

	return true
end

return SDKDeepLinkManager
