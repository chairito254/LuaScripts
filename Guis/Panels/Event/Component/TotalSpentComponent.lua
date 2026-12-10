-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\TotalSpentComponent.lua

local Class = require("Core.Framework.Class")
local ActivityConst = require("Common.Const.ActivityConst")
local ItemConst = require("Common.Const.ItemConst")
local TriggerConst = require("Common.Const.TriggerConst")
local CustomTriggerData = require("Data.custom_trigger_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local RedDotConst = require("Const.RedDotConst")
local UIConst = require("Const.UIConst")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local TotalSpentComponent = Class.LightClass("TotalSpentComponent", EventContainerComponent)

TotalSpentComponent.TOTAL_SPENT_REWARD_TIER_COUNT = 7
TotalSpentComponent.ENTER_FOCUS_DELAY = 0.1
TotalSpentComponent.ENTER_ANIMATION_NAME = "VX_Ani_Pb_Event_Recharge_In"

function TotalSpentComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	self.freeRewardContainer = objectReference:GetRefValue("freeRewardUContainer")
	self.rewardContainers = {}

	for index = 1, TotalSpentComponent.TOTAL_SPENT_REWARD_TIER_COUNT do
		self.rewardContainers[index] = objectReference:GetRefValue("reward" .. index .. "UContainer")
	end

	self.progress = objectReference:GetRefValue("progressUProgress")
	self.totalText = objectReference:GetRefValue("totalUBaseText")
	self.goButton = objectReference:GetRefValue("goUButton")
	self.goText = objectReference:GetRefValue("goUSDFText")
	self.titleText = objectReference:GetRefValue("titleUSDFText")
	self.tipsText = objectReference:GetRefValue("tipsUSDFText")

	self:setStaticText()

	self.rewardNodes = nil
	self.pendingTasks = {}
	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
end

function TotalSpentComponent:setStaticText()
	ClientTextUtils.setText(self.titleText, pg.getGameString("TOTAL_SPENT_TITLE"))
	ClientTextUtils.setText(self.goText, pg.getGameString("TOTAL_SPENT_GO_SHOP"))
end

function TotalSpentComponent:addListener()
	function self.goButton.luaClick()
		pg.global.ui:open(UIConst.UI_ID_CASH_SHOP)
	end
end

function TotalSpentComponent:onTaskStageChanged(info)
	if info and info.isTaskRewardResult and info.taskId and self.pendingTasks then
		self.pendingTasks[info.taskId] = nil
	end

	self:refreshPage()
end

function TotalSpentComponent:getCurrencyItems()
	return {
		{
			id = ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND
		}
	}
end

function TotalSpentComponent:onMoneyChanged()
	self:refreshPage()
end

function TotalSpentComponent:onEnterPlayEvent()
	if self.playedEnterSerial == self.prepareEnterSerial then
		return
	end

	self.playedEnterSerial = self.prepareEnterSerial

	EventContainerComponent.onEnterPlayEvent(self)

	if self.rootUComponent then
		self.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

		local animation = self.rootUComponent.anim
		local enterState = animation and animation:get_Item(TotalSpentComponent.ENTER_ANIMATION_NAME)

		if enterState then
			self:cancelProgressAlignTimer()

			local enterSerial = self.prepareEnterSerial

			self.progressAlignTimerId = self:startTimer(function()
				self:cancelProgressAlignTimer()

				if self.isDestroyed or self.prepareEnterSerial ~= enterSerial or self.enterStage ~= EventContainerComponent.EnterStage.Visible then
					return
				end

				self:refreshProgress()
			end, enterState.clip.length)
		end
	end

	self:scheduleEnterDefaultFocus(self.prepareEnterSerial)
end

function TotalSpentComponent:scheduleEnterDefaultFocus(enterSerial)
	self:cancelEnterDefaultFocus()

	if not pg.game.input:isUsingGamepad() then
		return
	end

	self.enterFocusTimerId = self:startTimer(function()
		self:cancelEnterDefaultFocus()
		self:focusEnterDefaultReward(enterSerial)
	end, TotalSpentComponent.ENTER_FOCUS_DELAY)
end

function TotalSpentComponent:focusEnterDefaultReward(enterSerial)
	if self.isDestroyed or self.prepareEnterSerial ~= enterSerial or self.enterStage ~= EventContainerComponent.EnterStage.Visible or self.ctrl.curComponent ~= self or not pg.game.input:isUsingGamepad() then
		return
	end

	local navManager = pg.global.navMgr

	if navManager then
		navManager:FocusItemInThis(self:getDefaultRewardNode().button)
		self.ctrl:refreshConsoleBarState()
	end
end

function TotalSpentComponent:cancelEnterDefaultFocus()
	if self.enterFocusTimerId then
		self:killTimer(self.enterFocusTimerId)

		self.enterFocusTimerId = nil
	end
end

function TotalSpentComponent:onDestroy()
	self:cancelProgressAlignTimer()
	self:cancelEnterDefaultFocus()
	EventContainerComponent.onDestroy(self)
end

function TotalSpentComponent:onBeforeExitPage()
	self:cancelProgressAlignTimer()
	self:cancelEnterDefaultFocus()

	self.pendingTasks = {}

	self.ctrl:setCommonTitle(false)
end

function TotalSpentComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	for _, container in ipairs(self:collectShowReadyContainers()) do
		if not container:CheckURLLoaded() then
			return
		end
	end

	if not self.rewardNodes then
		self.freeRewardNode = self:createRewardNode(self.freeRewardContainer, true)
		self.rewardNodes = {}

		for index, container in ipairs(self.rewardContainers) do
			self.rewardNodes[index] = self:createRewardNode(container, false)
		end
	end

	self:setEventTitle(nil, self.model:getEventTabEndTime(self.eventId))

	local freeTask, tasks = self:getRewardTasks()

	self:refreshRewardNode(self.freeRewardNode, freeTask)

	self.lastCompletedRewardIndex = 0

	local totalSpent = 0

	for index, task in ipairs(tasks) do
		self:refreshRewardNode(self.rewardNodes[index], task)

		local progress = pg.me.triggerMap:getConditionFinishCount(task.taskCondition, 1)

		if task.taskState ~= ActivityConst.TaskState.UnFinished then
			self.lastCompletedRewardIndex = index
			progress = math.max(progress, task.target)
		end

		totalSpent = math.max(totalSpent, progress)
	end

	self:refreshProgress()

	local showProgressText = totalSpent < tasks[#tasks].target

	self.titleText.gameObject:SetActiveEx(showProgressText)
	self.totalText.gameObject:SetActiveEx(showProgressText)
	ClientTextUtils.setText(self.totalText, self:getCostText(tasks[1], totalSpent))
	self:refreshNextCondition(tasks, totalSpent)
	self:refreshDefaultFocus()
	self.ctrl:refreshConsoleBarState()
end

function TotalSpentComponent:refreshProgress()
	local container = self.rewardContainers[self.lastCompletedRewardIndex]

	if not container then
		self.progress.value = 0

		return
	end

	local progressRect = self.progress.rectTransform.rect
	local targetX = container.localPosition.x - self.progress.localPosition.x

	self.progress.value = (targetX - progressRect.xMin) / progressRect.width
end

function TotalSpentComponent:cancelProgressAlignTimer()
	if self.progressAlignTimerId then
		self:killTimer(self.progressAlignTimerId)

		self.progressAlignTimerId = nil
	end
end

function TotalSpentComponent:getDefaultRewardNode()
	if self.freeRewardNode.task.taskState == ActivityConst.TaskState.Finihed_CanRecv then
		return self.freeRewardNode
	end

	local firstUnfinishedNode

	for _, node in ipairs(self.rewardNodes) do
		if node.task.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			return node
		end

		if not firstUnfinishedNode and node.task.taskState == ActivityConst.TaskState.UnFinished then
			firstUnfinishedNode = node
		end
	end

	return firstUnfinishedNode or self.rewardNodes[1]
end

function TotalSpentComponent:refreshDefaultFocus()
	local defaultNode = self:getDefaultRewardNode()

	self.freeRewardNode.button:SetNavItemPriorityOverride(self.freeRewardNode == defaultNode and 1 or 0)

	for _, node in ipairs(self.rewardNodes) do
		node.button:SetNavItemPriorityOverride(node == defaultNode and 1 or 0)
	end
end

function TotalSpentComponent:getConsoleBarState()
	local focused = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent

	if not focused or IsNil(focused) or not self.rewardNodes then
		return false, false
	end

	local focusedNode

	if focused == self.freeRewardNode.button then
		focusedNode = self.freeRewardNode
	else
		for _, node in ipairs(self.rewardNodes) do
			if focused == node.button then
				focusedNode = node

				break
			end
		end
	end

	if not focusedNode or not focusedNode.task then
		return false, false
	end

	local canReceive = focusedNode.task.taskState == ActivityConst.TaskState.Finihed_CanRecv

	return canReceive, not canReceive
end

function TotalSpentComponent:getCostText(task, amount)
	return LuaUIUtils.getItemShowText(task.costItemId) .. tostring(amount)
end

function TotalSpentComponent:refreshNextCondition(tasks, totalSpent)
	for _, task in ipairs(tasks) do
		if totalSpent < task.target then
			self.tipsText.gameObject:SetActiveEx(true)

			local remainingText = tostring(task.target - totalSpent)

			ClientTextUtils.setText(self.tipsText, pg.getFormatText(pg.getGameString("TOTAL_SPENT_NEXT_CONDITION"), remainingText))

			return
		end
	end

	self.tipsText.gameObject:SetActiveEx(false)
end

function TotalSpentComponent:refreshRewardNode(node, task)
	local activity = ActivityUtils.getActivityData(pg.me, self.eventType)

	if not activity or activity.activityBase.activityId ~= self.eventId then
		task.taskState = ActivityConst.TaskState.UnFinished
	end

	node.task = task

	local canReceive = task.taskState == ActivityConst.TaskState.Finihed_CanRecv
	local received = task.taskState == ActivityConst.TaskState.Received or task.taskState == ActivityConst.TaskState.Received_SendMail
	local rewards = LuaUIUtils.getRewardItemByDropId(task.taskAward)

	node.reward = rewards[1]
	node.icon.url = LuaUIUtils.getIconByItemId(node.reward.id)

	node.button:TryChangePage("State", received and 2 or canReceive and 1 or 0)

	if not node.isFree then
		ClientTextUtils.setText(node.countText, tostring(node.reward.num))
		ClientTextUtils.setText(node.targetText, pg.getFormatText(pg.getGameString("TOTAL_SPENT_NODE"), self:getCostText(task, task.target)))
	end

	local path = string.format(RedDotConst.RedDotPath.EVENT_TOTAL_SPENT_REWARD_ITEM, self.eventId, task.taskId)

	pg.global.setRedDot(path, node.button, canReceive, RedDotConst.RedDotStyle.REWARD)
end

function TotalSpentComponent:onRewardClick(node)
	if self.enterStage ~= EventContainerComponent.EnterStage.Visible or not node.task then
		return
	end

	local activity = ActivityUtils.getActivityData(pg.me, self.eventType)

	if not activity or activity.activityBase.activityId ~= self.eventId then
		return
	end

	local taskId = node.task.taskId
	local task = ActivityUtils.getActTaskData(pg.me, taskId)

	if task and task.state == ActivityConst.TaskState.Finihed_CanRecv then
		if node.isFree then
			self:receiveReward(taskId)
		else
			for _, rewardNode in ipairs(self.rewardNodes) do
				self:receiveReward(rewardNode.task.taskId)
			end
		end
	else
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = node.reward.id,
			targetRect = node.button,
			originData = {
				hideCount = true
			}
		})
	end
end

function TotalSpentComponent:receiveReward(taskId)
	local task = ActivityUtils.getActTaskData(pg.me, taskId)

	if not task or task.state ~= ActivityConst.TaskState.Finihed_CanRecv or self.pendingTasks[taskId] then
		return
	end

	self.pendingTasks[taskId] = true

	if not pg.me:reqActReceiveTaskReward(taskId, self.eventId) then
		self.pendingTasks[taskId] = nil
	end
end

function TotalSpentComponent:collectShowReadyContainers()
	local containers = {
		self.freeRewardContainer
	}

	for _, container in ipairs(self.rewardContainers) do
		containers[#containers + 1] = container
	end

	return containers
end

function TotalSpentComponent:createRewardNode(container, isFree)
	local objectReference = container.content:GetComponent("ObjectReference")
	local button = objectReference:GetRefValue("rewardUButton")
	local node = {
		button = button,
		icon = objectReference:GetRefValue("iconUImage"),
		isFree = isFree
	}

	if not isFree then
		node.countText = objectReference:GetRefValue("countUBaseText")
		node.targetText = objectReference:GetRefValue("targetUBaseText")
	else
		node.nameText = objectReference:GetRefValue("freeRewardUBaseText")

		ClientTextUtils.setText(node.nameText, pg.getGameString("TOTAL_SPENT_FREE_REWARD"))
	end

	function button.luaClick()
		self:onRewardClick(node)
	end

	return node
end

function TotalSpentComponent:getRewardTasks()
	local freeTask
	local tasks = {}
	local groups = ActivityUtils.getForeverTaskGroupIds(self.eventId)

	for _, groupId in ipairs(groups) do
		for _, task in ipairs(ClientActivityUtils.getTaskInfoList(groupId, true)) do
			if task.taskType == ActivityConst.ActivityTaskSubType.LoginSign then
				freeTask = task
			else
				task.target = pg.me.triggerMap:getConditionTargetCount(task.taskCondition, 1)
				task.costItemId = CustomTriggerData[task.taskCondition].condition[1][TriggerConst.CUSTOM_TRIGGER_TARGET_POS]
				tasks[#tasks + 1] = task
			end
		end
	end

	table.sort(tasks, function(a, b)
		if a.target ~= b.target then
			return a.target < b.target
		end

		return a.taskId < b.taskId
	end)

	return freeTask, tasks
end

return TotalSpentComponent
