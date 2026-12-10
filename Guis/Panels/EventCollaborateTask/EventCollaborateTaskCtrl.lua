-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventCollaborateTask\\EventCollaborateTaskCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local EventModel = require("Guis.Panels.Event.EventModel")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local MessageName = require("Const.MessageName")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RedDotConst = require("Const.RedDotConst")
local EventTaskData = require("Data.event_task_data")
local EventCollaborateTaskCtrl = Class.LightClass("EventCollaborateTaskCtrl", UICtrl)

EventCollaborateTaskCtrl.modelClz = EventModel
EventCollaborateTaskCtrl.messages = {
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
		"onActivityChanged",
		true
	},
	[MessageName.EVENT_TASK_STATE_CHANGE] = {
		"onActivityChanged",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"onActivityChanged",
		true
	},
	[MessageName.EVENT_REFRESH_TAB_LIST] = {
		"onActivityChanged",
		true
	}
}

function EventCollaborateTaskCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.eventId = info and info.eventId
	self.renderedPage = nil

	self:_clearPendingReward()
	self:onActivityChanged()
end

function EventCollaborateTaskCtrl:addListener()
	function self.view.btnClose.luaClick()
		self:onCloseClick()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		self:renderTask(button, data, self.eventId, function(taskId)
			self:onReceiveTask(taskId)
		end, function(taskId)
			self:onGoTask(taskId)
		end)
	end

	function self.view.listUList.luaFinishLayout()
		self:onTaskListFinishLayout()
	end
end

function EventCollaborateTaskCtrl:onActivityChanged(info)
	if self:checkUIClosing() then
		return
	end

	if not self.model:getCollaborateEventConfig(self.eventId) or not ClientActivityUtils.isEventOpen(self.eventId) then
		self:close()

		return
	end

	local rewardFinished = false

	if self.pendingTaskGroupId and info and info.isTaskRewardResult and info.taskGroupId == self.pendingTaskGroupId then
		rewardFinished = true

		self:_clearPendingReward()
	end

	self:refreshPage(rewardFinished)
end

function EventCollaborateTaskCtrl:refreshPage(rewardFinished)
	local focusedTaskId = not rewardFinished and self:_getFocusedTaskId()
	local page = self.model:getCollaborateTaskPageData(self.eventId)

	self.focusTaskIndex = nil

	if pg.game.input:isUsingGamepad() and page.ready then
		if focusedTaskId and page.totalReward.taskId ~= focusedTaskId then
			for index, task in ipairs(page.taskList) do
				if task.taskId == focusedTaskId then
					self.focusTaskIndex = index

					break
				end
			end
		elseif focusedTaskId then
			self.focusTaskIndex = 0
		end

		if not self.focusTaskIndex and (not self.renderedPage or rewardFinished) then
			self.focusTaskIndex = 0

			if not page.totalReward.canReceive then
				for index, task in ipairs(page.taskList) do
					if not task.received then
						self.focusTaskIndex = index

						break
					end
				end
			end
		end
	end

	self.renderedPage = page

	self:renderTasks(page, self.eventId, function(taskId)
		self:onReceiveTask(taskId)
	end)

	if self.focusTaskIndex and self.focusTaskIndex > 0 then
		self.view.listUList:GoToIndex(self.focusTaskIndex - 1, false)
	end

	self:onTaskListFinishLayout()
end

function EventCollaborateTaskCtrl:renderTasks(page, eventId, onReceive)
	ClientTextUtils.setText(self.view.titleText, pg.getGameString("CO_CREATE_TASK"))
	self.view.listUList:SetList(page.taskList)

	local total = page.ready and page.totalReward

	self.view.buttonUButton:SetActive(total ~= nil and total ~= false)

	self.view.buttonUButton.luaClick = nil
	self.view.totalItemUButton.luaClick = nil

	self.view.buttonUButton:ClearRedDot()

	if not total then
		return
	end

	ClientTextUtils.setText(self.view.totalNameText, total.descriptionText)
	ClientTextUtils.setText(self.view.totalNumText, string.format("%s/%s", page.completedCount, page.totalCount))

	local reward = total.rewardList[1]

	self.view.totalItemUButton:SetActive(reward ~= nil)

	if reward then
		LuaUIUtils.renderRewardItem(self.view.totalItemUButton, reward)
	end

	local function onClick()
		if total.canReceive then
			onReceive(total.taskId)
		elseif reward then
			LuaUIUtils.onRewardItemClick(self.view.totalItemUButton, reward, nil, nil, nil, true)
		end
	end

	self.view.buttonUButton.luaClick = onClick
	self.view.totalItemUButton.luaClick = onClick

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_COLLABORATE_TASK_REWARD, eventId, total.taskId), self.view.buttonUButton, total.canReceive, RedDotConst.RedDotStyle.REWARD)
end

function EventCollaborateTaskCtrl:renderTask(button, data, eventId, onReceive, onGo)
	local refs = button:GetComponent("ObjectReference")
	local title = refs:GetRefValue("txtNameUBaseText")
	local rewards = refs:GetRefValue("listUList")
	local goButton = refs:GetRefValue("btnNmlUButton")
	local getButton = refs:GetRefValue("btnGetUButton")

	ClientTextUtils.setText(goButton.title, pg.getGameString("BUTTON_NAME_1"))
	ClientTextUtils.setText(getButton.title, pg.getGameString("BUTTON_NAME_2"))
	ClientTextUtils.setText(refs:GetRefValue("ingTxt"), pg.getGameString("BUTTON_NAME_3"))
	ClientTextUtils.setText(title, data.descriptionText)
	button:TryChangePage("State", data.statePage)

	button.luaClick = nil
	goButton.luaClick = nil
	getButton.luaClick = nil

	getButton:ClearRedDot()

	function rewards.luaRenderItem(rewardButton, index, reward)
		LuaUIUtils.renderRewardItem(rewardButton, reward)
	end

	rewards:SetList(data.rewardList)

	if data.canReceive then
		function getButton.luaClick()
			onReceive(data.taskId)
		end

		button.luaClick = getButton.luaClick
	elseif data.canGo then
		function goButton.luaClick()
			onGo(data.taskId)
		end

		button.luaClick = goButton.luaClick
	end

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_COLLABORATE_TASK_REWARD, eventId, data.taskId), getButton, data.canReceive, RedDotConst.RedDotStyle.REWARD)
end

function EventCollaborateTaskCtrl:_getFocusedTaskId()
	local focused = pg.global.navMgr.CurrentFocusedUContent

	if not focused or not self.renderedPage then
		return
	end

	if self.renderedPage.totalReward and focused.transform:IsChildOf(self.view.buttonUButton.transform) then
		return self.renderedPage.totalReward.taskId
	end

	for index, task in ipairs(self.renderedPage.taskList) do
		local exists, button = self.view.listUList:TryGetChildAt(index - 1)

		if exists and focused.transform:IsChildOf(button.transform) then
			return task.taskId
		end
	end
end

function EventCollaborateTaskCtrl:onTaskListFinishLayout()
	if self.focusTaskIndex == nil or self:checkUIClosing() or not pg.game.input:isUsingGamepad() then
		return
	end

	local button = self.view.buttonUButton

	if self.focusTaskIndex > 0 then
		local exists, item = self.view.listUList:TryGetChildAt(self.focusTaskIndex - 1)

		if not exists then
			return
		end

		button = item

		self.view.listUList:SetNavGroupDefaultItem(button)
	end

	if pg.global.navMgr:FocusItem(button) then
		self.focusTaskIndex = nil
	end
end

function EventCollaborateTaskCtrl:onReceiveTask(taskId)
	if self.pendingTaskGroupId or self:checkUIClosing() or not ClientActivityUtils.isEventOpen(self.eventId) then
		return
	end

	local page = self.model:getCollaborateTaskPageData(self.eventId)

	if not page.ready then
		return
	end

	local task = page.totalReward.taskId == taskId and page.totalReward or nil

	for _, item in ipairs(page.taskList) do
		if item.taskId == taskId then
			task = item

			break
		end
	end

	if not task or not task.canReceive then
		return
	end

	local taskGroupId = EventTaskData[taskId].groupId

	self.pendingTaskGroupId = taskGroupId
	self.rewardTimeout = self:startTimer(function()
		self:_clearPendingReward()
	end, 10)

	if pg.me:reqActReceiveGroupTaskReward(taskGroupId, self.eventId) == false then
		self:_clearPendingReward()
	end
end

function EventCollaborateTaskCtrl:_clearPendingReward()
	self:killTimer(self.rewardTimeout)

	self.rewardTimeout = nil
	self.pendingTaskGroupId = nil
end

function EventCollaborateTaskCtrl:onGoTask(taskId)
	if self:checkUIClosing() or not ClientActivityUtils.isEventOpen(self.eventId) then
		return
	end

	local task = self.model:getCollaborateTaskViewData(self.eventId, taskId)

	if task and task.canGo then
		LuaUIUtils.clueSeek(task.sourceData, nil, nil, task.sourceId)
	end
end

function EventCollaborateTaskCtrl:onCloseClick()
	self:dismiss()
end

return EventCollaborateTaskCtrl
