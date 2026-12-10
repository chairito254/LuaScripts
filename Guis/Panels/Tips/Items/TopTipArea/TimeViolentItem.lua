-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\TopTipArea\\TimeViolentItem.lua

local Class = require("Core.Framework.Class")
local ok, CountDownItem = pcall(require, "Guis.Panels.Tips.Items.TOPTipArea.CountDownItem")

if not ok then
	CountDownItem = require("Guis.Panels.Tips.Items.TopTipArea.CountDownItem")
end

local ClientTextUtils = require("Utils.ClientTextUtils")
local Time = require("Core.Common.Time")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local TimeViolentItem = Class.LightClass("TimeViolentItem", CountDownItem)

function TimeViolentItem:onInit()
	CountDownItem.onInit(self)

	self.timePauseTimer = self:startTimer(function()
		self:updateTimePause()
	end, TipAreaConst.TICK_INTERVAL, true)
end

function TimeViolentItem:onDestroy()
	self:killTimer(self.timePauseTimer)
	CountDownItem.onDestroy(self)
end

function TimeViolentItem:runCountDown(data, countDown, startTime, duration, onFinish)
	local endTime = startTime + duration
	local remainTime = endTime - Time.realSecondCache
	local currentSecond = data.positiveTiming and 0 or remainTime
	local pauseCache = data._countDownPauseCache

	if pauseCache then
		currentSecond, duration = pauseCache[1], pauseCache[2]
		remainTime = data.positiveTiming and duration - currentSecond or currentSecond
		endTime = Time.realSecondCache + remainTime
	end

	if remainTime <= 0 then
		onFinish()

		return false
	end

	data.endTime = endTime
	data.countDown = countDown

	if countDown then
		countDown.useGameTime = data.useGameTime or false
		countDown.positiveTiming = data.positiveTiming and true or false

		countDown:Play(currentSecond, duration)

		function countDown.luaFinished()
			onFinish()
		end

		if pauseCache then
			countDown:Stop()
		end

		self:refreshTimePause()
	end

	return true
end

function TimeViolentItem:onUpdate()
	CountDownItem.onUpdate(self)
	self:refreshTimePause()
end

function TimeViolentItem:hideArea(flags)
	self:refreshTimePause()
end

function TimeViolentItem:showArea(flags)
	self:refreshTimePause()
end

function TimeViolentItem:checkTimePause()
	local data = self:firstRunItem()

	if data and data.pauseOnTimeStop then
		return pg.space and pg.space:isRogueEnv() and pg.space.isPausing
	end

	return CountDownItem.checkTimePause(self)
end

function TimeViolentItem:updateTimePause()
	local data = self:firstRunItem()

	if not data or data.removing or not data.pauseOnTimeStop or not data.countDown or not data.countDown.luaFinished then
		return
	end

	if self:checkTimePause() then
		if not data._countDownPauseCache then
			self:pauseCountDown(data)
		end
	elseif data._countDownPauseCache then
		self:resumeCountDown(data)
	end
end

function TimeViolentItem:refreshTimePause()
	local data = self:firstRunItem()

	if not data or data.removing or not data.useGameTime or data._violentState == 1 or IsNil(data.countDown) then
		return
	end

	CountDownItem.showArea(self)
end

function TimeViolentItem:resumeCountDown(data)
	local currentSecond, totalSecond = data._countDownPauseCache[1], data._countDownPauseCache[2]
	local remainTime = data.positiveTiming and totalSecond - currentSecond or currentSecond

	data.endTime = Time.realSecondCache + remainTime

	if data._violentLooping then
		data._violentLoopStartTime = data.endTime - totalSecond
	else
		data.startTime = data.endTime - totalSecond
	end

	CountDownItem.resumeCountDown(self, data)
end

function TimeViolentItem:refreshInfoText(data, infoText)
	if infoText then
		if data._violentState == 0 or string.isNilOrEmpty(data.textKey) then
			infoText:SetActive(false)
		else
			infoText:SetActive(true)
			ClientTextUtils.setText(infoText, pg.getGameString(data.textKey))
		end
	end
end

function TimeViolentItem:renderItem(item, data, playVx)
	local objectReference = item:GetComponent("ObjectReference")

	if objectReference == nil then
		local remainTime = data.endTime - Time.realSecondCache

		if remainTime <= 0 then
			self:recycleToast(data)
		end

		return
	end

	local countDown = objectReference:GetRefValue("countDownUCountDown")
	local infoText = objectReference:GetRefValue("txtViolentUBaseText")
	local rootComponent = objectReference:GetRefValue("rootComponent")
	local duration = data.duration or 0
	local loopDuration = data.loopTime or 1

	if duration <= 0 then
		self:recycleToast(data)

		return
	end

	local tipType = tonumber(data.type) or 0

	if tipType < 0 or tipType > 2 then
		tipType = 0
	end

	if tipType == 0 then
		data._violentState = 0

		rootComponent:TryChangePage("Violent", 0)
		self:runCountDown(data, countDown, data.startTime, duration, self:guardRunCallback(data, function()
			self:recycleToast(data)

			if data.finishCb then
				data.finishCb()
			end
		end, item))
	elseif tipType == 1 then
		if data._violentState == 1 then
			rootComponent:TryChangePage("Violent", 1)

			if countDown then
				countDown:Stop()

				countDown.luaFinished = nil
			end
		else
			data._violentState = 0

			rootComponent:TryChangePage("Violent", 0)
			self:runCountDown(data, countDown, data.startTime, duration, self:guardRunCallback(data, function()
				data._violentState = 1

				self:refreshInfoText(data, infoText)
				rootComponent:TryChangePage("Violent", 1)

				if countDown then
					countDown:Stop()

					countDown.luaFinished = nil
				end
			end, item))
		end
	else
		local loopRound

		loopRound = self:guardRunCallback(data, function()
			if data.removing then
				return
			end

			rootComponent:TryChangePage("Violent", 2)
			self:refreshInfoText(data, infoText)
			item:InvokeCallback(CS.XGUI.EInvokeTime.User1)
			self:runCountDown(data, countDown, Time.realSecondCache, loopDuration, loopRound)
		end, item)

		if data.isRecover then
			rootComponent:TryChangePage("Violent", 2)
			self:refreshInfoText(data, infoText)
			item:InvokeCallback(CS.XGUI.EInvokeTime.User1)

			local startTime = data._violentLoopStartTime or Time.realSecondCache

			data.isRecover = nil

			self:runCountDown(data, countDown, startTime, loopDuration, loopRound)
		elseif data._violentLooping then
			rootComponent:TryChangePage("Violent", 2)
		else
			data._violentState = 0

			rootComponent:TryChangePage("Violent", 0)
			self:runCountDown(data, countDown, data.startTime, duration, self:guardRunCallback(data, function()
				data._violentState = 2
				data._violentLooping = true

				loopRound()
			end, item))
		end
	end
end

return TimeViolentItem
