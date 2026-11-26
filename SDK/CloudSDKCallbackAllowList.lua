-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\SDK\\CloudSDKCallbackAllowList.lua

local ALLOWED_CALLBACKS = {
	platform = {
		pay = true,
		getProductsInfo = true,
		requestFeedSubscribe = true,
		checkFeedSubscribeStatus = true,
		onFeedStatusChange = true,
		feedStatusChange = true,
		getLaunchOptionsSync = true,
		focusInCallback = true,
		funtapCheckUser = true,
		refreshSocial = true,
		qrcodeLogin = true,
		getSocialInfo = true,
		unbind = true,
		bind = true,
		logout = true,
		createRole = true,
		enterGame = true,
		reconcilePayments = true
	},
	common = {
		showAchievements = true,
		reportAchievement = true,
		login = true,
		webViewClosed = true,
		openFunStore = true,
		initFunStore = true
	},
	tools = {
		loginGameCenter = true,
		getClientIPInfo = true
	},
	privacy = {
		open = true
	}
}

return function(module, func)
	local moduleCallbacks = ALLOWED_CALLBACKS[module]

	return moduleCallbacks ~= nil and moduleCallbacks[func] == true
end
