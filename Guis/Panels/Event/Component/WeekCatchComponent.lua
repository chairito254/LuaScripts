-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\WeekCatchComponent.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local ActivityConst = require("Common.Const.ActivityConst")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local WeekCatchComponent = Class.LightClass("WeekCatchComponent", EventContainerComponent)

function WeekCatchComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local content = self.transform:GetChild(0)

	self.rootUWidget = content:GetComponent("UWidget")

	local objectReference = content:GetComponent("ObjectReference")

	self.titleUSDFText = objectReference:GetRefValue("titleUSDFText")
	self.listAreaUList = objectReference:GetRefValue("listAreaUList")
	self.listAreaUList.groupType = CS.XGUI.EGroupType.Radio
	self.listAreaUList.cancelSupport = false
	self.rewardTitleUSDFText = objectReference:GetRefValue("rewardTitleUSDFText")
	self.rewardUList = objectReference:GetRefValue("rewardUList")
	self.btnTask1UButton = objectReference:GetRefValue("btnTask1UButton")
	self.btnTask2UButton = objectReference:GetRefValue("btnTask2UButton")
	self.btnTask3UButton = objectReference:GetRefValue("btnTask3UButton")
	self.btnTask4UButton = objectReference:GetRefValue("btnTask4UButton")
	self.weekTimeUCountDown = objectReference:GetRefValue("weekTimeUCountDown")
	self.countDownTimeUCountDown = objectReference:GetRefValue("countDownTimeUCountDown")
	self.imgFrontUImage = objectReference:GetRefValue("imgFrontUImage")
	self.vXIconSignal01UImage = objectReference:GetRefValue("vXIconSignal01UImage")
	self.vXIconSignalUImage = objectReference:GetRefValue("vXIconSignalUImage")
	self.txtAreaUSDFText = objectReference:GetRefValue("txtAreaUSDFText")
	self.taskButtons = {
		self.btnTask1UButton,
		self.btnTask2UButton,
		self.btnTask3UButton,
		self.btnTask4UButton
	}
	self.weekCountdowns = {
		self.weekTimeUCountDown,
		self.countDownTimeUCountDown
	}
end

function WeekCatchComponent:addListener()
	function self.listAreaUList.luaRenderItem(button, index, data)
		self:renderArea(button, data)
	end

	function self.listAreaUList.luaClick(button, data)
		self:onSelectArea(data)
	end

	function self.listAreaUList.luaCheckCanSelected(data)
		return data.unlocked
	end

	function self.listAreaUList.luaSelectedChanged(uList, selected)
		if selected then
			self.rootUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
		end
	end

	for _, countdown in ipairs(self.weekCountdowns) do
		function countdown.onGetBaseText(days, hours, minutes, seconds, milliseconds)
			local remaining = days * 86400 + hours * 3600 + minutes * 60 + seconds + milliseconds / 1000

			return self.model:getWeekCatchCountdownText(remaining, self._countdownFormat)
		end

		function countdown.luaFinished()
			pg.game.event:refreshWeekCatch()
			self:refreshPage()
		end
	end
end

function WeekCatchComponent:onBeforeRefreshPage()
	EventContainerComponent.onBeforeRefreshPage(self)

	if self.enterStage == EventContainerComponent.EnterStage.Preparing and self.model:getWeekCatchSelectedScene(self.eventId) == 0 then
		self.model:setWeekCatchPreviewScene(self.eventId, 3000)
	end
end

function WeekCatchComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	self:setEventTitle(nil, self.model:getEventTabEndTime(self.eventId))

	local data = self.model:getWeekCatchPageData(self.eventId)

	self.rootUWidget:TryChangePage("Task", data.selectedSceneId == 0 and 0 or 1)
	ClientTextUtils.setText(self.titleUSDFText, pg.getGameString("FC_WEEK_AREATITLE"))
	ClientTextUtils.setText(self.txtAreaUSDFText, data.investigationText)
	ClientTextUtils.setText(self.rewardTitleUSDFText, pg.getGameString("FC_WEEK_REWARDTITLE"))

	self.imgFrontUImage.url = data.background
	self.vXIconSignal01UImage.url = data.background
	self.vXIconSignalUImage.url = data.background

	self.listAreaUList:SetList(data.areas)
	self.listAreaUList:SelectItem(data.selectedIndex, false)
	self:refreshRewardPreview(data.rewardDropId)

	for index, button in ipairs(self.taskButtons) do
		self:renderTask(button, data.tasks[index])
	end

	local entering = self.enterStage == EventContainerComponent.EnterStage.Preparing

	if entering or self._taskSceneId ~= data.selectedSceneId then
		self._playedTaskButtons = {}
		self._taskSceneId = data.selectedSceneId
	end

	self._countdownFormat = pg.getGameString("FC_WEEK_CNTDOWN")

	local activeCountdown = data.selectedSceneId == 0 and self.weekTimeUCountDown or self.countDownTimeUCountDown

	for _, countdown in ipairs(self.weekCountdowns) do
		countdown:Stop()
	end

	activeCountdown:Play(math.max(1, data.nextResetTime - Time.secondCache))

	if self.enterStage == EventContainerComponent.EnterStage.Visible then
		self:playTaskButtonEnterEvents()
		ClientActivityUtils.clearWeekCatchNew(self.eventId)
	end

	self.ctrl:refreshConsoleBarState()
end

function WeekCatchComponent:getConsoleBarState()
	if self.model:getWeekCatchSelectedScene(self.eventId) == 0 then
		return false, false, true, false
	end

	local focused = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent

	if focused and not IsNil(focused) then
		for index, button in ipairs(self.taskButtons or EMPTY_TABLE) do
			if focused == button then
				local task = self.model:getWeekCatchTaskList(self.eventId)[index]

				if task and task.taskId then
					return task.canReceive, task.state == ActivityConst.TaskState.UnFinished, false, true
				end

				break
			end
		end
	end

	return false, false, false, true
end

function WeekCatchComponent:playTaskButtonEnterEvents()
	if not self._taskSceneId or self._taskSceneId == 0 then
		return
	end

	for index, button in ipairs(self.taskButtons) do
		if not self._playedTaskButtons[index] and button.gameObject.activeInHierarchy then
			self._playedTaskButtons[index] = true

			button:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
		end
	end
end

function WeekCatchComponent:refreshRewardPreview(rewardDropId)
	if rewardDropId then
		LuaUIUtils.setRewardListByDropId(self.rewardUList, rewardDropId)
	else
		self.rewardUList:SetList({})
	end
end

function WeekCatchComponent:renderArea(button, data)
	local reference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = reference:GetRefValue("txtNameUSDFText")
	local iconAreaUImage = reference:GetRefValue("iconAreaUImage")
	local btnLookUButton = reference:GetRefValue("btnLookUButton")
	local btnLookNameUSDFText = reference:GetRefValue("btnLookNameUSDFText")

	button:TryChangePage("Lock", data.unlocked and 0 or 1)
	ClientTextUtils.setText(txtNameUSDFText, data.name)
	ClientTextUtils.setText(btnLookNameUSDFText, pg.getGameString("DISPATCH_MAP_CONDITION_1"))

	iconAreaUImage.url = data.icon

	function btnLookUButton.luaClick()
		self:onConfirmArea(data.sceneId)
	end
end

function WeekCatchComponent:onSelectArea(data)
	if not data or self.model:getWeekCatchSelectedScene(self.eventId) ~= 0 then
		return
	end

	if not self.model:setWeekCatchPreviewScene(self.eventId, data.sceneId) then
		if data.lockTips ~= "" then
			pg.global.showBubbleMessageRaw(data.lockTips)
		end

		return
	end

	self.imgFrontUImage.url = data.background
	self.vXIconSignal01UImage.url = data.background
	self.vXIconSignalUImage.url = data.background

	self:refreshRewardPreview(data.rewardDropId)
end

function WeekCatchComponent:onConfirmArea(sceneId)
	local eventId = self.eventId

	if not self.model:canAcceptWeekCatchArea(eventId, sceneId) then
		return
	end

	local page = self.model:getWeekCatchPageData(eventId)

	pg.global.showConfirmMsgRaw(pg.getGameString("FC_WEEK_CONFIRMTITLE"), pg.getGameString("FC_WEEK_CONFIRMDES"), function()
		if self.isDestroyed or self.eventId ~= eventId or self.enterStage ~= EventContainerComponent.EnterStage.Visible then
			return
		end

		local currentPage = self.model:getWeekCatchPageData(eventId)

		if currentPage.nextResetTime ~= page.nextResetTime then
			self:refreshPage()

			return
		end

		if self.model:canAcceptWeekCatchArea(eventId, sceneId) then
			pg.me:reqWeekCatchAcceptTasks(eventId, sceneId)
		end
	end, false)
end

function WeekCatchComponent:renderTask(button, data)
	local reference = button:GetComponent("ObjectReference")
	local itemUButton = reference:GetRefValue("itemUButton")

	button.luaClick = nil
	itemUButton.luaClick = nil

	itemUButton:ClearRedDot()
	button:SetActive(data ~= nil and data.taskId ~= nil)

	if not data or not data.taskId then
		return
	end

	local txtNameUSDFText = reference:GetRefValue("txtNameUSDFText")
	local txtInfoUSDFText = reference:GetRefValue("txtInfoUSDFText")
	local iconTaskUImage = reference:GetRefValue("iconTaskUImage")

	button:TryChangePage("Task", data.statePage)
	ClientTextUtils.setText(txtNameUSDFText, data.title)
	ClientTextUtils.setText(txtInfoUSDFText, data.description)

	iconTaskUImage.url = data.icon

	function button.luaClick()
		self:onTaskClick(data.taskId, button)
	end

	itemUButton:SetActive(data.reward ~= nil)

	if data.reward then
		LuaUIUtils.renderRewardItem(itemUButton, data.reward)

		function itemUButton.luaClick(navConfirm)
			self:onTaskRewardClick(data.taskId, itemUButton, navConfirm)
		end

		local eventId = self.eventId

		pg.global.setPreViewRedDot(data.redDotPath, itemUButton, function()
			return self.model:getWeekCatchTaskRedDotStyle(eventId, data.taskId)
		end)
	end
end

function WeekCatchComponent:onTaskClick(taskId, button)
	local task = self.model:getWeekCatchTask(self.eventId, taskId)

	if not task or task.received then
		return
	end

	if task.canReceive then
		self:claimTaskReward(taskId)

		return
	end

	if not ClientActivityUtils.canShowEventTaskMarksInSpace(pg.me) then
		pg.global.showBubbleMessageRaw(pg.getGameString("FC_WEEK_BAN_TOAST"))

		return
	end

	local source, sourceId = self.model:getWeekCatchTaskSource(self.eventId, taskId)

	if source then
		LuaUIUtils.clueSeek(source, nil, button, sourceId)
	end
end

function WeekCatchComponent:onTaskRewardClick(taskId, button, navConfirm)
	local task = self.model:getWeekCatchTask(self.eventId, taskId)

	if not task then
		return
	end

	if task.canReceive then
		self:claimTaskReward(taskId)
	elseif task.reward then
		LuaUIUtils.onRewardItemClick(button, task.reward, nil, navConfirm)
	end
end

function WeekCatchComponent:claimTaskReward(taskId)
	self._rewardRequests = self._rewardRequests or {}

	local pendingUntil = self._rewardRequests[taskId]

	if pendingUntil and pendingUntil > Time.secondCache then
		return
	end

	self._rewardRequests[taskId] = Time.secondCache + 15

	if not pg.me:reqActReceiveTaskReward(taskId, self.eventId) then
		self._rewardRequests[taskId] = nil
	end
end

function WeekCatchComponent:onTaskStageChanged(info)
	if info and info.isTaskRewardResult and info.taskId and self._rewardRequests then
		self._rewardRequests[info.taskId] = nil
	end

	self:refreshPage()
end

function WeekCatchComponent:onEnterPlayEvent()
	EventContainerComponent.onEnterPlayEvent(self)
	self:playTaskButtonEnterEvents()
	ClientActivityUtils.clearWeekCatchNew(self.eventId)
end

function WeekCatchComponent:onBeforeExitPage()
	EventContainerComponent.onBeforeExitPage(self)

	for _, countdown in ipairs(self.weekCountdowns or EMPTY_TABLE) do
		countdown:Stop()
	end

	self._rewardRequests = nil

	self.ctrl:setCommonTitle(false)
end

function WeekCatchComponent:onDestroy()
	for _, countdown in ipairs(self.weekCountdowns or EMPTY_TABLE) do
		countdown:Stop()

		countdown.onGetBaseText = nil
		countdown.luaFinished = nil
	end

	EventContainerComponent.onDestroy(self)
end

return WeekCatchComponent
