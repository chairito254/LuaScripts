-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LuaUIUtils\\UIPlayerSparkUtils.lua

local ActivityUtils = require("Common.Utils.ActivityUtils")
local UIConst = require("Const.UIConst")
local SparkConst = require("Common.Const.SparkConst")
local SparkLevelData = require("Data.spark_level_data")
local SysConfigData = require("Data.sys_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PlayerSparkPage = {
	STRONG = 1,
	ACTIVE = 0,
	TOP = 4,
	FIERY = 3,
	NOT_RENEWED = 2
}
local PLAYER_SPARK_GRAY_OUT_PAGE_MAP = {
	[PlayerSparkPage.ACTIVE] = 0,
	[PlayerSparkPage.STRONG] = 1,
	[PlayerSparkPage.FIERY] = 2,
	[PlayerSparkPage.TOP] = 3
}
local MAX_DISPLAY_SPARK_DAY = 99

local function getPlayerSparkLevelInfo(streakDays)
	local lowestLevelData, maxLevelData, currentLevelData

	for index, levelData in pairs(SparkLevelData) do
		if currentLevelData then
			if streakDays >= levelData.useDay and levelData.useDay > currentLevelData.useDay then
				currentLevelData = levelData
			end
		elseif streakDays >= levelData.useDay then
			currentLevelData = levelData
		end

		if lowestLevelData == nil or levelData.useDay < lowestLevelData.useDay then
			lowestLevelData = levelData
		end

		if maxLevelData == nil or levelData.useDay > maxLevelData.useDay then
			maxLevelData = levelData
		end
	end

	if streakDays >= maxLevelData.useDay then
		return maxLevelData
	end

	if streakDays < lowestLevelData.useDay then
		return lowestLevelData, lowestLevelData
	end

	local nextLevelData

	for _, levelData in pairs(SparkLevelData) do
		if levelData.useDay > currentLevelData.useDay then
			if nextLevelData == nil then
				nextLevelData = levelData
			elseif levelData.useDay < nextLevelData.useDay then
				nextLevelData = levelData
			end
		end
	end

	return currentLevelData, nextLevelData
end

return function(LuaUIUtils)
	function LuaUIUtils.renderPlayerSparkButton(objectReference, playerId, avatarType, playSparkAnimation, beforeOpenActivity)
		local isChatAvatar = avatarType == LuaUIUtils.PLAYER_AVATAR_TYPE.CHAT
		local btnSparkUButton = objectReference:GetRefValue("btnsparkUButton")
		local btnSparkObjectReference = btnSparkUButton:GetComponent("ObjectReference")
		local sparkUWidget = btnSparkObjectReference:GetRefValue("sparkUWidget")
		local showSpark = isChatAvatar and LuaUIUtils.isPlayerSparkDisplayEnabled() and LuaUIUtils.getPlayerSparkInfo(playerId) > 0

		btnSparkUButton.gameObject:SetActiveEx(showSpark)

		btnSparkUButton.luaClick = nil
		btnSparkUButton.luaRenderTooltip = nil

		if not showSpark then
			return
		end

		LuaUIUtils.renderPlayerSpark(sparkUWidget, playerId, playSparkAnimation)

		function btnSparkUButton.luaRenderTooltip(triggerButton, tooltip)
			LuaUIUtils.renderPlayerSparkTooltip(triggerButton, tooltip, playerId, beforeOpenActivity)
		end
	end

	function LuaUIUtils.isPlayerSparkDisplayEnabled()
		local settingKey = pg.me.uid .. SparkConst.SHOW_ICON_PREF_KEY

		return pg.global.prefsCacheUtils:getString(settingKey, "1") ~= "0"
	end

	function LuaUIUtils.playPlayerSparkAnimation(sparkUWidget)
		sparkUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end

	function LuaUIUtils.getPlayerSparkInfo(playerId)
		local streakDaysMap = pg.me.sparkStreakDaysMap
		local lastLightDayMap = pg.me.sparkLastLightDayMap
		local uid = tostring(playerId)
		local streakDays = streakDaysMap and streakDaysMap[uid] or 0
		local lastLightDay = lastLightDayMap and lastLightDayMap[uid] or 0
		local sparkedToday = lastLightDay == pg.me.lastDayUpdateTs
		local sparkPage = LuaUIUtils.getSparkPage(streakDays)
		local grayOutPage = PLAYER_SPARK_GRAY_OUT_PAGE_MAP[sparkPage]

		if not sparkedToday then
			sparkPage = PlayerSparkPage.NOT_RENEWED
		end

		return streakDays, sparkedToday, sparkPage, grayOutPage
	end

	function LuaUIUtils.getSparkPage(streakDays)
		local sparkPage = PlayerSparkPage.NOT_RENEWED

		if streakDays <= 0 then
			return sparkPage
		end

		local sparkIndex = 0

		for i, sparkValue in ipairs(SparkLevelData) do
			if streakDays >= sparkValue.useDay then
				sparkIndex = i
			end
		end

		if sparkIndex == 1 then
			return PlayerSparkPage.ACTIVE
		elseif sparkIndex == 2 then
			return PlayerSparkPage.STRONG
		elseif sparkIndex == 3 then
			return PlayerSparkPage.FIERY
		elseif sparkIndex == 4 then
			return PlayerSparkPage.TOP
		end
	end

	function LuaUIUtils.getMaxSparkDay()
		local maxDay = 0

		for i, sparkValue in ipairs(SparkLevelData) do
			maxDay = math.max(maxDay, sparkValue.useDay)
		end

		return maxDay
	end

	function LuaUIUtils.getPlayerSparkCurrentLevelData(streakDays)
		local currentLevelData = getPlayerSparkLevelInfo(streakDays)

		return currentLevelData
	end

	function LuaUIUtils.renderPlayerSpark(sparkUWidget, playerId, playSparkAnimation, isHideNum)
		local objectReference = sparkUWidget:GetComponent("ObjectReference")
		local textDayUSDFText = objectReference:GetRefValue("textDayUSDFText")
		local textDayRedUSDFText = objectReference:GetRefValue("textDayRedUSDFText")
		local textDayDisUSDFText = objectReference:GetRefValue("textDayDisUSDFText")
		local textUSDFText = objectReference:GetRefValue("textUSDFText")
		local fxUWidget = objectReference:GetRefValue("fxUWidget")
		local streakDays, sparkedToday, sparkPage, grayOutPage = LuaUIUtils.getPlayerSparkInfo(playerId)
		local showDays = streakDays > MAX_DISPLAY_SPARK_DAY and MAX_DISPLAY_SPARK_DAY or streakDays

		ClientTextUtils.setText(textDayUSDFText, showDays)
		ClientTextUtils.setText(textDayRedUSDFText, showDays)
		ClientTextUtils.setText(textDayDisUSDFText, showDays)
		ClientTextUtils.setText(textUSDFText, "+")
		sparkUWidget:TryChangePage("ShowNum", isHideNum and 1 or 0)

		if not isHideNum then
			sparkUWidget:TryChangePage("State", streakDays > MAX_DISPLAY_SPARK_DAY and 1 or 0)
		end

		sparkUWidget:TryChangePage("Spark", sparkPage)

		if grayOutPage ~= nil then
			sparkUWidget:TryChangePage("GrayOut", grayOutPage)
		end

		fxUWidget:SetActive(playSparkAnimation == true)

		if playSparkAnimation then
			LuaUIUtils.playPlayerSparkAnimation(sparkUWidget)
		end

		return streakDays, sparkedToday
	end

	function LuaUIUtils.renderPlayerSparkTooltip(triggerButton, tooltip, playerId, beforeOpenActivity)
		local objectReference = tooltip.transform:GetComponent("ObjectReference")
		local textTtileUSDFText = objectReference:GetRefValue("textTtileUSDFText")
		local btnSponsorUButton = objectReference:GetRefValue("btnSponsorUButton")
		local sparkUWidget = objectReference:GetRefValue("sparkUWidget")
		local scrollRectUScrollRect = objectReference:GetRefValue("scrollRectUScrollRect")
		local itemObjectReference = scrollRectUScrollRect.content:GetComponent("ObjectReference")
		local textUSDFText = itemObjectReference:GetRefValue("textUSDFText")
		local text1USDFText = itemObjectReference:GetRefValue("text1USDFText")

		tooltip:TryChangePage("Type", 0)
		tooltip:TryChangePage("Ttile", 1)

		local streakDays = LuaUIUtils.renderPlayerSpark(sparkUWidget, playerId, false, true)

		ClientTextUtils.setText(textTtileUSDFText, pg.getGameString("CHAT_SPARK_TITLE"))

		local currentLevelData, nextLevelData = getPlayerSparkLevelInfo(streakDays)

		ClientTextUtils.setText(textTtileUSDFText, pg.getLocalizationText(currentLevelData.name))

		local firstText = pg.getFormatText(pg.getGameString("CHAT_SPARK_STREAK_DAYS"), streakDays)
		local secondText = ""

		if nextLevelData then
			local nextIconText = string.format("<sprite name=\"%s\">", nextLevelData.icon)

			secondText = pg.getFormatText(pg.getLocalizationText(currentLevelData.desc), nextLevelData.useDay - streakDays, nextIconText)
		else
			local currentIconText = string.format("<sprite name=\"%s\">", currentLevelData.icon)

			secondText = pg.getFormatText(pg.getLocalizationText(currentLevelData.desc), currentIconText)
		end

		ClientTextUtils.setText(textUSDFText, string.format("%s\n%s", firstText, secondText))
		ClientTextUtils.setText(text1USDFText, pg.getGameString("CHAT_SPARK_BASE_TIP"))
		text1USDFText.gameObject:SetActiveEx(true)
		LuaUIUtils.renderPlayerSparkSponsorButton(btnSponsorUButton, triggerButton, beforeOpenActivity)
		scrollRectUScrollRect:SetRightStickScrollConsoleBar("CONSOLE_BAR_SCROLL", -3)
	end

	function LuaUIUtils.renderPlayerSparkSponsorButton(btnSponsorUButton, triggerButton, beforeOpenActivity)
		local objectReference = btnSponsorUButton.transform:GetComponent("ObjectReference")
		local uIBtn1stConfirmUButton = objectReference:GetRefValue("uIBtn1stConfirmUButton")
		local txtNameUText = objectReference:GetRefValue("txtNameUText")
		local keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")
		local isOpen, activityId
		local types = SysConfigData.SPARK_BUTTON_ACTIVITY_TYPE or {}

		for _, activityType in ipairs(types) do
			isOpen, activityId = ActivityUtils.isOprActivityOpenByType(activityType, pg.me)

			if isOpen then
				break
			end
		end

		local isActivityOpen = activityId ~= nil

		uIBtn1stConfirmUButton.gameObject:SetActiveEx(isActivityOpen)

		uIBtn1stConfirmUButton.luaClick = nil

		if not isActivityOpen then
			return
		end

		ClientTextUtils.setText(txtNameUText, pg.getGameString("CHAT_SPARK_VIEW_ACTIVITY"))
		keyHotKeyContent:SetHotKeyPaths("Hud/TipEnter")

		function uIBtn1stConfirmUButton.luaClick()
			triggerButton:ClosePopup()

			if beforeOpenActivity then
				beforeOpenActivity()
			end

			pg.global.ui:open(UIConst.UI_ID_EVENT, {
				tabType = UIConst.EVENT_TAB_TYPE.ACTIVITY,
				id = activityId
			})
		end
	end
end
