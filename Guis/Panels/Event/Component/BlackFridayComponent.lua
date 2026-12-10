-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\BlackFridayComponent.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local ActivityConst = require("Common.Const.ActivityConst")
local Time = require("Core.Common.Time")
local UIConst = require("Const.UIConst")
local Utils = require("Common.Utils.Utils")
local RedDotConst = require("Const.RedDotConst")
local EventTaskData = require("Data.event_task_data")
local ItemSourceData = require("Data.item_source_data")
local SysConfigData = require("Data.sys_config_data")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local GenderTextUtils = require("Utils.GenderTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local BlackFridayComponent = Class.LightClass("BlackFridayComponent", EventContainerComponent)

function BlackFridayComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	if not objectReference then
		return
	end

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.eventTitleUContainer = objectReference:GetRefValue("eventTitleUContainer")
	self.btn1UButton = objectReference:GetRefValue("btn1UButton")
	self.btn2UButton = objectReference:GetRefValue("btn2UButton")
	self.btn3UButton = objectReference:GetRefValue("btn3UButton")
	self.btn4UButton = objectReference:GetRefValue("btn4UButton")
	self.imgIcon = objectReference:GetRefValue("imgIcon")
	self.txtDaily = objectReference:GetRefValue("txtDaily")
	self.txtNum = objectReference:GetRefValue("txtNum")
	self.imgSpen = objectReference:GetRefValue("imgSpen")
	self.txtSpenNum = objectReference:GetRefValue("txtSpenNum")
	self.txtSpenTips = objectReference:GetRefValue("txtSpenTips")
	self.txtSpen = objectReference:GetRefValue("txtSpen")
	self.imgGift = objectReference:GetRefValue("imgGift")
	self.txtGift = objectReference:GetRefValue("txtGift")
	self.txtGift2 = objectReference:GetRefValue("txtGift2")
	self.imgGift2 = objectReference:GetRefValue("imgGift2")
	self.txtGift3 = objectReference:GetRefValue("txtGift3")
	self.txtGift4 = objectReference:GetRefValue("txtGift4")
	self.txtGift5 = objectReference:GetRefValue("txtGift5")
	self.countDown1 = objectReference:GetRefValue("countDown1")
	self.countDown2 = objectReference:GetRefValue("countDown2")
	self.txtTag1 = objectReference:GetRefValue("txtTag1")
	self.txtTag2 = objectReference:GetRefValue("txtTag2")
end

function BlackFridayComponent:addListener()
	for index = 1, 3 do
		local button = self["btn" .. index .. "UButton"]

		if button then
			function button.luaClick()
				if index <= 2 and not self:isPreviewEntryOpen() then
					pg.global.showBubbleMessageRaw(pg.getGameString("ACTIVITY_NOT_OPEN"))

					return
				end

				local jumpIds = SysConfigData.BLACK_FRIDAY_SPEN_JUMP
				local sourceId = jumpIds and jumpIds[index]
				local source = sourceId and ItemSourceData[sourceId]

				if source then
					local visit = self.tagVisit

					LuaUIUtils.clueSeek(source, function()
						if visit and self.tagVisit == visit and pg.global.ui:checkUIVisible(UIConst.UI_ID_CASH_SHOP) then
							self:reportTagLeave(sourceId)
						end
					end, button, sourceId)
				end
			end
		end
	end
end

function BlackFridayComponent:startTagVisit()
	if not self.tagVisit and self.enterStage == EventContainerComponent.EnterStage.Visible and self.ctrl:checkUIVisible() then
		self.tagVisit = {
			startTime = Time.realSecondCache
		}
	end
end

function BlackFridayComponent:onEnterPlayEvent()
	EventContainerComponent.onEnterPlayEvent(self)
	self:startTagVisit()

	local root = self.rootUComponent or self.refUContainer.content

	if root and not self.playedEnterEffect then
		self.playedEnterEffect = true

		root:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

		if pg.game.input:isUsingGamepad() then
			local enterSerial = self.prepareEnterSerial

			self:startFrameTimer(function()
				self:focusDefaultButton(enterSerial)
			end, 1)
		end
	end
end

function BlackFridayComponent:focusDefaultButton(enterSerial)
	if self.prepareEnterSerial ~= enterSerial or self.ctrl.curComponent ~= self or not self.ctrl:checkUIVisible() or not pg.game.input:isUsingGamepad() then
		return
	end

	local button = self.canReceiveTaskReward and self.btn4UButton or self.btn1UButton

	if button and pg.global.navMgr then
		pg.global.navMgr:FocusItemInThis(button)
	end
end

function BlackFridayComponent:isClaimActionFocused()
	local focused = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent

	if not self.canReceiveTaskReward or IsNil(self.btn4UButton) or IsNil(focused) then
		return false
	end

	local rewardTransform = self.btn4UButton.transform
	local focusedTransform = focused.transform

	while not IsNil(focusedTransform) do
		if focusedTransform == rewardTransform then
			return true
		end

		focusedTransform = focusedTransform.parent
	end

	return false
end

function BlackFridayComponent:onVisibleChange(visible)
	if visible then
		self:startTagVisit()
	end
end

function BlackFridayComponent:reportTagLeave(sourceId)
	local visit = self.tagVisit

	if not visit then
		return
	end

	self.tagVisit = nil

	LuaUIUtils.sendCustomLog(Const.BILogName.OPERATION_TAG_LEAVE, {
		leaving_reason_prime = sourceId and "1" or "0",
		stay_time_prime = tostring(math.floor(Time.realSecondCache - visit.startTime)),
		tab = sourceId and tostring(sourceId) or ""
	})
end

function BlackFridayComponent:onExitPage(nextEventId)
	if nextEventId ~= self.eventId then
		self.playedEnterEffect = false

		self:reportTagLeave()
	end

	EventContainerComponent.onExitPage(self)
end

function BlackFridayComponent:onDestroy()
	self:reportTagLeave()
	EventContainerComponent.onDestroy(self)
end

function BlackFridayComponent:refreshPage()
	if self.eventTitleUContainer then
		local eventTimeConfig = Utils.getEventTimeConfig(self.eventId)
		local eventEndDayTime = eventTimeConfig and eventTimeConfig.tabEndDayTime

		self:setEventTitle(self.eventTitleUContainer, eventEndDayTime)
	end

	self:refreshGifts()
	self:refreshPreview()
	self:refreshCommonNodeRedDot()
end

function BlackFridayComponent:refreshGifts()
	if self.imgGift then
		local gender = GenderTextUtils.getPlayerGender()
		local image

		if gender == GenderTextUtils.GENDER_MALE then
			image = SysConfigData.BLACK_FRIDAY_SPEN_MALE
		elseif gender == GenderTextUtils.GENDER_FEMALE then
			image = SysConfigData.BLACK_FRIDAY_SPEN_FEMALE
		end

		self.imgGift.url = image or ""
	end

	ClientTextUtils.setText(self.txtGift, pg.getGameString("BLACK_FRIDAY_TITLE1"))
	ClientTextUtils.setText(self.txtGift2, pg.getGameString("BLACK_FRIDAY_TITLE2"))
	ClientTextUtils.setText(self.txtGift3, pg.getGameString("BLACK_FRIDAY_TITLE3"))
	ClientTextUtils.setText(self.txtGift4, pg.getGameString("BLACK_FRIDAY_TITLE4"))
end

function BlackFridayComponent:isPreviewEntryOpen()
	return ClientActivityUtils.isBlackFridayEntryOpen()
end

function BlackFridayComponent:refreshPreview()
	local isOpen, remaining = self:isPreviewEntryOpen()

	self:refreshTotalSpent(isOpen)
	self:refreshTaskReward(isOpen)

	if self.txtGift5 then
		ClientTextUtils.setText(self.txtGift5, pg.getGameString(isOpen and "BLACK_FRIDAY_SPEN_END" or "BLACK_FRIDAY_PREVIEW2"))
	end

	local tag = pg.getGameString(isOpen and "BLACK_FRIDAY_TAG2" or "BLACK_FRIDAY_TAG1")

	self:refreshPreviewEntry(self.btn1UButton, self.txtTag1, self.countDown1, isOpen, tag, remaining)
	self:refreshPreviewEntry(self.btn2UButton, self.txtTag2, self.countDown2, isOpen, tag, remaining)
end

function BlackFridayComponent:refreshPreviewEntry(button, tagText, countdown, isOpen, tag, remaining)
	if button then
		button:TryChangePage("State", isOpen and 0 or 1)
	end

	ClientTextUtils.setText(tagText, tag)

	if countdown then
		local showCountdown = remaining ~= nil and remaining > 0

		countdown:SetActive(showCountdown)

		if showCountdown then
			function countdown.luaFinished()
				self:refreshPreview()
			end

			LuaUIUtils.setCountDownTime(countdown, remaining, UIConst.TimeType.Short, nil, nil, true, "BLACK_FRIDAY_TIME")
		else
			countdown.luaFinished = nil

			countdown:Stop()
		end
	end
end

function BlackFridayComponent:onBeforeExitPage()
	for _, countdown in pairs({
		self.countDown1,
		self.countDown2
	}) do
		countdown.luaFinished = nil

		countdown:Stop()
	end
end

function BlackFridayComponent:refreshTotalSpent(isOpen)
	local info = ClientActivityUtils.getTotalSpentInfo and ClientActivityUtils.getTotalSpentInfo()
	local reward = info and info.nextRewards and info.nextRewards[1]

	if self.btn3UButton then
		local buttonState = 1

		if isOpen then
			buttonState = reward and 0 or 2
		end

		self.btn3UButton:TryChangePage("State", buttonState)
		self:refreshRedDotState()
	end

	if self.imgSpen then
		self.imgSpen.url = reward and LuaUIUtils.getIconByItemId(reward.id) or ""
	end

	if self.txtSpenNum then
		ClientTextUtils.setText(self.txtSpenNum, reward and tostring(reward.num) or "")
	end

	if self.txtSpenTips then
		local progress = ""

		if reward and info.stageSpent ~= nil and info.stageTarget ~= nil then
			local spent = info.stageSpent

			if info.costItemId then
				spent = LuaUIUtils.getItemShowText(info.costItemId) .. tostring(spent)
			end

			progress = pg.getFormatText(pg.getGameString("BLACK_FRIDAY_SPEN_NUM"), spent, info.stageTarget)
		end

		ClientTextUtils.setText(self.txtSpenTips, progress)
	end

	if self.txtSpen then
		ClientTextUtils.setText(self.txtSpen, pg.getGameString("BLACK_FRIDAY_SPEN_GO"))
	end
end

function BlackFridayComponent:refreshRedDotState()
	if not self.btn3UButton then
		return
	end

	local eventId = self.model:getEventIdByEventType(ActivityConst.EventType.TotalSpent)
	local style = eventId and ClientActivityUtils._getTotalSpentRedDotStyle(eventId) or RedDotConst.RedDotStyle.NONE
	local path = string.format(RedDotConst.RedDotPath.EVENT_BLACK_FRIDAY_TOTAL_SPENT, self.eventId)

	pg.global.setRedDot(path, self.btn3UButton, style ~= RedDotConst.RedDotStyle.NONE, style)
end

function BlackFridayComponent:onMoneyChanged()
	local isOpen = self:isPreviewEntryOpen()

	self:refreshTotalSpent(isOpen)
end

function BlackFridayComponent:refreshTaskReward(isOpen)
	local taskId, hasReceived, canReceive = ClientActivityUtils.getBlackFridayCurrentTask(self.eventId, isOpen)

	self.currentTaskId = taskId
	self.canReceiveTaskReward = canReceive

	local defaultIndex = canReceive and 4 or 1

	for index = 1, 4 do
		local button = self["btn" .. index .. "UButton"]

		if button then
			button:SetNavItemPriorityOverride(index == defaultIndex and 1 or 0)
		end
	end

	local taskConfig = self.currentTaskId and EventTaskData[self.currentTaskId]
	local rewards = taskConfig and LuaUIUtils.getRewardItemByDropId(taskConfig.award)

	self.currentReward = rewards and rewards[1]

	if self.imgIcon then
		self.imgIcon.url = self.currentReward and LuaUIUtils.getIconByItemId(self.currentReward.id) or ""
	end

	if self.txtDaily then
		local taskDescription = ""

		if hasReceived then
			taskDescription = pg.getGameString("BLACK_FRIDAY_GETED")
		elseif taskId and not canReceive then
			taskDescription = pg.getGameString("BLACK_FRIDAY_PREVIEW1")
		elseif taskConfig and taskConfig.taskDes then
			taskDescription = pg.getLocalizationText(taskConfig.taskDes)
		end

		ClientTextUtils.setText(self.txtDaily, taskDescription)
	end

	if self.txtNum then
		ClientTextUtils.setText(self.txtNum, self.currentReward and tostring(self.currentReward.num or 0) or "")
	end

	if not self.btn4UButton then
		return
	end

	self.btn4UButton:SetActive(taskId ~= nil)

	local buttonState = 1

	if canReceive then
		buttonState = 0
	elseif hasReceived then
		buttonState = 2
	end

	self.btn4UButton:TryChangePage("State", buttonState)

	local path = string.format(RedDotConst.RedDotPath.EVENT_BLACK_FRIDAY_TASK_REWARD, self.eventId)

	pg.global.setRedDot(path, self.btn4UButton, canReceive, RedDotConst.RedDotStyle.REWARD)

	function self.btn4UButton.luaClick()
		self:onTaskRewardClick()
	end

	if self.ctrl.curComponent == self then
		self.ctrl:refreshConsoleBarState()
	end
end

function BlackFridayComponent:onTaskRewardClick()
	if not self.currentTaskId then
		return
	end

	local isOpen = self:isPreviewEntryOpen()
	local taskId, _, canReceive = ClientActivityUtils.getBlackFridayCurrentTask(self.eventId, isOpen)

	if taskId ~= self.currentTaskId then
		self:refreshTaskReward(isOpen)

		return
	end

	if canReceive then
		pg.me:reqActReceiveTaskReward(taskId, self.eventId)
	elseif self.currentReward then
		LuaUIUtils.onRewardItemClick(self.btn4UButton, self.currentReward, nil, nil, nil, true)
	end
end

return BlackFridayComponent
