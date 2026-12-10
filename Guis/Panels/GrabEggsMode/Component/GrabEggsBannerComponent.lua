-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsMode\\Component\\GrabEggsBannerComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ActivitySwitchData = require("Data.rob_egg_activity_switch_data")
local SysConfigData = require("Data.sys_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local Utils = require("Common.Utils.Utils")
local GrabEggsBannerComponent = Class.LightClass("GrabEggsBannerComponent", UIComponent)
local TRANSITION_DURATION = 0.4
local TIME_PATTERN = "(%d+)/(%d+)/(%d+)/(%d+):(%d+):(%d+)"
local SLIDE_ID = LuaUIUtils.TweenId("GrabEggsBannerSlide")
local QUEUE_FIELDS = {
	"id",
	"startTime",
	"endTime",
	"icon",
	"activityname",
	"activitydescription",
	"UPtimes"
}

local function getCountDownText(days, hours, minutes, seconds)
	local remainTime = days * 86400 + hours * 3600 + minutes * 60 + seconds

	return LuaUIUtils.getCountDownString(remainTime, UIConst.TimeType.Short, true)
end

local function getTimestamp(config, fieldName)
	local timeConfig = config and config[fieldName]

	if not Utils.isTable(timeConfig) then
		return nil
	end

	local generatedTimestamp = tonumber(Utils.getConfigTimeOfArea(config, fieldName))

	if generatedTimestamp then
		return generatedTimestamp
	end

	local timeType = tonumber(timeConfig[1])
	local timeString = timeConfig[2]

	if not timeType or type(timeString) ~= "string" or timeString == "" then
		return nil
	end

	local timestamp = TimeUtils.configStringToTimestampByType(timeType, timeString, TIME_PATTERN)

	return tonumber(timestamp)
end

local function isSameQueue(oldList, newList)
	if #oldList ~= #newList then
		return false
	end

	for index, data in ipairs(newList) do
		for _, field in ipairs(QUEUE_FIELDS) do
			if oldList[index][field] ~= data[field] then
				return false
			end
		end
	end

	return true
end

function GrabEggsBannerComponent:findObjects()
	self.container = self.view.acBanner
end

function GrabEggsBannerComponent:initView()
	self.isContainerLoading = false
	self._bannerList = {}
	self._countDowns = {}
	self._progressButtons = {}
	self._transitionSerial = 0
	self._visible = true

	if self.container then
		self.container:SetActive(false)
	end
end

function GrabEggsBannerComponent:findContainerObjects()
	local objectReference = self.container.content.transform:GetComponent("ObjectReference")

	self.bannerLoopList = objectReference:GetRefValue("bannerLoopList")
	self.currentLoopList = objectReference:GetRefValue("currentLoopList")
	self.keyButton = objectReference:GetRefValue("keyButton")

	function self.keyButton.luaClick()
		self:openBannerRule(self._bannerList[self._bannerIndex])
	end

	self.bannerLoopList:SetScrollDisabled(true)

	function self.bannerLoopList.luaRenderItem(button, _, data)
		self:renderBannerItem(button, data)
	end

	function self.currentLoopList.luaRenderItem(button, index)
		local page = index + 1 == self._bannerIndex and 2 or 0

		button.luaTryChangePage = nil
		button.enableTransitionOnStart = false
		button.enableAutoTransition = false

		function button.luaTryChangePage(controllerName, pageIndex)
			if self._running and controllerName == "button" and pageIndex ~= page then
				button:TryChangePage("button", page, true)
			end
		end

		self._progressButtons[button] = true

		button:TryChangePage("button", page, true)
	end
end

function GrabEggsBannerComponent:buildQueue()
	local now = Time.getSecond()
	local list = {}

	for id, config in pairs(ActivitySwitchData) do
		local startTime = getTimestamp(config, "starttime")
		local endTime = getTimestamp(config, "endtime")

		if startTime and endTime and startTime <= now and now < endTime then
			list[#list + 1] = {
				id = id,
				startTime = startTime,
				endTime = endTime,
				icon = config.icon,
				activityname = config.activityname,
				activitydescription = config.activitydescription,
				UPtimes = config.UPtimes
			}
		end
	end

	table.sort(list, function(a, b)
		return a.id < b.id
	end)

	return list
end

function GrabEggsBannerComponent:openBannerRule(data)
	if not self._running or self._transitioning or not data then
		return
	end

	local now = Time.getSecond()

	if now >= data.startTime and now < data.endTime then
		pg.global.ui.tips:openEventRuleDesc(pg.getLocalizationText(data.activitydescription))
	end
end

function GrabEggsBannerComponent:renderBannerItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local clickButton = objectReference:GetRefValue("clickButtion")
	local bg = objectReference:GetRefValue("bg")
	local countDown = objectReference:GetRefValue("countDown")
	local title = objectReference:GetRefValue("title")
	local upTimes = objectReference:GetRefValue("upTimes")

	ClientTextUtils.setText(title, pg.getLocalizationText(data.activityname))
	ClientTextUtils.setText(upTimes, pg.getFormatText(pg.getGameString("GRAB_EGG_DOUBLE_REWARD"), data.UPtimes or 1))

	function clickButton.luaClick()
		self:openBannerRule(data)
	end

	countDown:Stop()

	countDown.onGetBaseText = getCountDownText
	countDown.useGameTime = false
	countDown.positiveTiming = false

	local remainTime = data.endTime - Time.getSecond()

	if remainTime > 0 then
		countDown:Play(remainTime)
	else
		countDown:Reset(0, 1)
	end

	self._countDowns[countDown] = true
	bg.url = data.icon
end

function GrabEggsBannerComponent:stopCountDowns()
	for countDown in pairs(self._countDowns) do
		if NotNil(countDown) then
			countDown:Stop()

			countDown.onGetBaseText = nil
		end
	end

	self._countDowns = {}
end

function GrabEggsBannerComponent:stopPlayback()
	self:killTimer(self._switchTimer)

	self._switchTimer = nil
	self._transitionSerial = self._transitionSerial + 1
	self._transitioning = false

	if NotNil(self.bannerLoopList) then
		DoTweenAnimMgr.Kill(self.bannerLoopList.gameObject, SLIDE_ID, false)
		self.bannerLoopList:SetScrollDisabled(true)
	end
end

function GrabEggsBannerComponent:getBannerScrollX(loopIndex)
	local itemRect = self.bannerLoopList:GetCachedTransAtIndex(loopIndex)

	return self.bannerLoopList.rectTransform.rect.width / 2 - itemRect.x - itemRect.z / 2
end

function GrabEggsBannerComponent:setBannerScrollX(x)
	self.bannerLoopList:SetScrollDisabled(false)
	self.bannerLoopList:GoToPos(CS.UnityEngine.Vector2(x, 0), true)
	self.bannerLoopList:SetScrollDisabled(true)
end

function GrabEggsBannerComponent:refreshBannerOpacity()
	local opacity = self.container.renderOpacity

	self.container.renderOpacity = opacity == 0 and 1 or 0
	self.container.renderOpacity = opacity
end

function GrabEggsBannerComponent:applyQueue(list, index)
	self:stopCountDowns()

	self._bannerList = list
	self._bannerIndex = index or 1
	self._loopIndex = self._bannerIndex - 1

	self.container:SetActive(#list > 0)
	self.bannerLoopList:SetList(list)
	self.currentLoopList:SetActive(#list > 1)

	local progressList = {}

	for i = 1, #list do
		progressList[i] = {}
	end

	self.currentLoopList:SetList(progressList)

	if #list > 0 then
		self:setBannerScrollX(self:getBannerScrollX(self._loopIndex))
		self:refreshBannerOpacity()
	end
end

function GrabEggsBannerComponent:scheduleNext()
	self:killTimer(self._switchTimer)

	self._switchTimer = nil

	if not self._running or #self._bannerList == 0 then
		return
	end

	self._switchTimer = self:startTimer(function()
		self:killTimer(self._switchTimer)

		self._switchTimer = nil

		self:playNext()
	end, SysConfigData.Grabegg_Banner_Changetime)
end

function GrabEggsBannerComponent:playNext()
	if not self._running or self._transitioning then
		return
	end

	local list = self._bannerList
	local index = self._bannerIndex + 1

	if index > #list then
		local nextList = self:buildQueue()

		if not isSameQueue(list, nextList) then
			self:applyQueue(nextList)
			self:scheduleNext()

			return
		end

		index = 1
	end

	if #list <= 1 then
		self:scheduleNext()

		return
	end

	self._transitioning = true

	local serial = self._transitionSerial
	local loopIndex = self._loopIndex + 1
	local startX = self:getBannerScrollX(self._loopIndex)
	local targetX = self:getBannerScrollX(loopIndex)

	self:setBannerScrollX(startX)
	DoTweenAnimMgr.DoFloat(self.bannerLoopList.gameObject, startX, targetX, SLIDE_ID, TRANSITION_DURATION, 0, CS.DG.Tweening.Ease.OutQuad, nil, function(x)
		if not self._running or serial ~= self._transitionSerial then
			return
		end

		self:setBannerScrollX(x)
	end, function()
		if not self._running or serial ~= self._transitionSerial then
			return
		end

		self:setBannerScrollX(targetX)

		self._loopIndex = loopIndex
		self._bannerIndex = index
		self._transitioning = false

		self.currentLoopList:RefreshList()
		self:scheduleNext()
	end)
end

function GrabEggsBannerComponent:checkQueueExpiry()
	if not self._running then
		return
	end

	local now = Time.getSecond()
	local needsRefresh = #self._bannerList == 0

	for _, data in ipairs(self._bannerList) do
		if now < data.startTime or now >= data.endTime then
			needsRefresh = true

			break
		end
	end

	if not needsRefresh then
		return
	end

	local list = self:buildQueue()

	if isSameQueue(self._bannerList, list) then
		return
	end

	local newIndices = {}

	for i, data in ipairs(list) do
		newIndices[data.id] = i
	end

	local index = 1
	local oldCount = #self._bannerList

	for offset = 0, oldCount - 1 do
		local oldIndex = (self._bannerIndex - 1 + offset) % oldCount + 1
		local nextIndex = newIndices[self._bannerList[oldIndex].id]

		if nextIndex then
			index = nextIndex

			break
		end
	end

	self:stopPlayback()
	self:applyQueue(list, index)
	self:scheduleNext()
end

function GrabEggsBannerComponent:startPlayback()
	self:findContainerObjects()
	self:stopPlayback()
	self:applyQueue(self:buildQueue())
	self:scheduleNext()
	self:killTimer(self._watchTimer)

	self._watchTimer = self:startTimer(function()
		self:checkQueueExpiry()
	end, 1, true)
end

function GrabEggsBannerComponent:refresh()
	if not self.container then
		return
	end

	self._running = true

	if self.isContainerLoading then
		return
	end

	if self.container:CheckURLLoaded() then
		self:startPlayback()

		return
	end

	self.isContainerLoading = true

	self.container:LoadDefaultUrlManually(function()
		self.isContainerLoading = false

		if not self._running or not self.container or not self.container:CheckURLLoaded() then
			return
		end

		self:startPlayback()
	end)
end

function GrabEggsBannerComponent:onHide()
	self._running = false

	self:killTimer(self._watchTimer)

	self._watchTimer = nil

	self:stopPlayback()
	self:stopCountDowns()
end

function GrabEggsBannerComponent:onDestroy()
	self:onHide()

	for button in pairs(self._progressButtons) do
		if NotNil(button) then
			button.luaTryChangePage = nil
		end
	end

	self._progressButtons = {}

	if NotNil(self.bannerLoopList) then
		self.bannerLoopList.luaRenderItem = nil
	end

	if NotNil(self.currentLoopList) then
		self.currentLoopList.luaRenderItem = nil
	end

	if NotNil(self.keyButton) then
		self.keyButton.luaClick = nil
	end

	self.container = nil
	self.bannerLoopList = nil
	self.currentLoopList = nil
	self.keyButton = nil

	UIComponent.onDestroy(self)
end

return GrabEggsBannerComponent
