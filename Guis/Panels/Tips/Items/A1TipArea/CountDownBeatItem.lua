-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\CountDownBeatItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local Time = require("Core.Common.Time")
local GmToolUtils = require("Utils.GmToolUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PlayerHeadIconData = require("Data.player_head_icon_data")
local HotkeyConst = require("Const.HotkeyConst")
local CountDownBeatItem = Class.LightClass("CountDownBeatItem", BaseQueueItem)
local Const = require("Common.Const.Const")

function CountDownBeatItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function CountDownBeatItem:pushData(data)
	if not self:isWaitingOrRunning() then
		self:enqueue(data)
	end
end

function CountDownBeatItem:onUpdate()
	self:tryPopupItem()
	self:refreshRemainTime()
end

function CountDownBeatItem:tryPopupItem()
	if self:isQueueEmpty() or self:isReachTheLimit() then
		return
	end

	local data = self:dequeue()

	data.endTime = data.endTime or Time.secondCache

	self:addRunItem(data)
	self:initUContainer(data)
end

function CountDownBeatItem:onClearRunningList(force)
	if force then
		self:clearCurrentRunningItem(force)
	end
end

function CountDownBeatItem:clearCurrentRunningItem(force)
	local runNum = #self.runList

	for i = runNum, 1, -1 do
		local data = self.runList[i]

		self:recycleToast(data, force)
	end
end

function CountDownBeatItem:hide()
	self:clearCurrentRunningItem()
end

function CountDownBeatItem:refreshRemainTime()
	if not self:isRunning() then
		return
	end

	local data = self.runList[1]

	if data.removing or Time.secondCache < data.endTime then
		return
	end

	local space = pg.me and pg.me.space

	if space and space.isRacingDungeon and space:isRacingDungeon() then
		if NotNil(data.goText) then
			data.goText:SetActive(true)
		end

		if NotNil(data.goBgText) then
			data.goBgText:SetActive(true)
		end

		self:requestRecycle(data, false, CS.XGUI.EInvokeTime.User2)
	else
		self:recycleToast(data)
	end
end

function CountDownBeatItem:initUContainer(data)
	if not self.uContainer:CheckURLLoaded() then
		self.uContainer:LoadDefaultUrlManually(self:guardRunCallback(data, function(loadedItem)
			if IsNil(loadedItem) or self.uContainer.content ~= loadedItem then
				return
			end

			self:renderItem(loadedItem, data)
		end))
	else
		self:renderItem(self.uContainer.content, data)
	end
end

function CountDownBeatItem:renderItem(button, data)
	local space = pg.me and pg.me.space
	local isWorldRace = space and space.isRacingDungeon and space:isRacingDungeon()

	button:TryChangePage("Color", isWorldRace and 1 or 0)

	local objectReference = button:GetComponent("ObjectReference")
	local number = objectReference:GetRefValue("number")
	local bgNumber = objectReference:GetRefValue("bgNumber")
	local countDownAnimation = objectReference:GetRefValue("countDownAnimation")
	local goText = objectReference:GetRefValue("goText")
	local goBgText = objectReference:GetRefValue("goBgText")

	goText:SetActive(false)
	goBgText:SetActive(false)

	data.goText = goText
	data.goBgText = goBgText

	local remandTime = math.ceil(math.max(0, data.endTime - Time.secondCache))

	self:playAnim(number, bgNumber, countDownAnimation, math.floor(remandTime), data.endTime)

	data.timer = self:startTimer(self:guardRunCallback(data, function()
		remandTime = math.ceil(math.max(0, data.endTime - Time.secondCache))

		if remandTime <= 0 then
			self:refreshRemainTime()

			return
		end

		self:playAnim(number, bgNumber, countDownAnimation, remandTime, data.endTime)
	end, button), 1, true)
end

function CountDownBeatItem:playAnim(uText, bgNumber, anim, number, endTime)
	ClientTextUtils.setText(bgNumber, tostring(number))
	ClientTextUtils.setText(uText, tostring(number))
	anim:Stop()
	anim:Play("VX_Node_CountDown_Single_In")

	if number > 0 then
		self:_playCountdownAudio(endTime, number)
	end
end

function CountDownBeatItem:playRecycleAnimation(data, target, exitEvent, complete)
	if NotNil(target) and exitEvent == CS.XGUI.EInvokeTime.User2 and target:CheckHasEvent(exitEvent) then
		self:_playCountdownAudio(data.endTime, 0)
	end

	return BaseQueueItem.playRecycleAnimation(self, data, target, exitEvent, complete)
end

function CountDownBeatItem:_playCountdownAudio(endTime, number)
	local space = pg.me and pg.me.space

	if not space or not space:isRacingDungeon() then
		return
	end

	if self._countdownAudioEndTime == endTime and number >= self._countdownAudioNumber then
		return
	end

	self._countdownAudioEndTime = endTime
	self._countdownAudioNumber = number

	pg.game.audio:playEvent(number == 0 and "SFX_UI_RacingGame_Countdown_GO" or "SFX_UI_RacingGame_Countdown")
end

function CountDownBeatItem:GMPushData(data)
	data.endTime = Time.secondCache + (data.duration or 3)
end

function CountDownBeatItem:onRecycleStarted(data, target)
	if data.timer then
		self:killTimer(data.timer)

		data.timer = nil
	end
end

return CountDownBeatItem
