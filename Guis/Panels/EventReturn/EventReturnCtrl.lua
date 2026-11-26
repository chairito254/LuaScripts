-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventReturn\\EventReturnCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local EventModel = require("Guis.Panels.Event.EventModel")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local SignSevenDayComponent = require("Guis.Panels.Event.Component.SignSevenDayComponent")
local ReturnTaskComponent = require("Guis.Panels.Event.Component.ReturnTaskComponent")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RedDotConst = require("Const.RedDotConst")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local EventReturnCtrl = Class.LightClass("EventReturnCtrl", UICtrl)

EventReturnCtrl.modelClz = EventModel
EventReturnCtrl.messages = {
	[MessageName.EVENT_TASK_STATE_CHANGE] = {
		"onActivityChanged",
		true
	},
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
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
EventReturnCtrl.PAGE = {
	Task = 2,
	Sign = 1
}

function EventReturnCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.eventId = info.eventId
	self.page = info.page

	local isSign = info.page == EventReturnCtrl.PAGE.Sign

	ClientTextUtils.setText(self.view.titleText, pg.getGameString(isSign and "RETURN_SIGN" or "RETURN_TASK"))
	self.view.signContainer:SetActive(isSign)
	self.view.taskContainer:SetActive(not isSign)

	if isSign then
		self:openSignPage()
	else
		self:openTaskPage()
	end

	self:refreshConsoleBarState()
end

function EventReturnCtrl:addListener()
	function self.view.backButton.luaClick()
		self:onCloseClick()
	end

	if pg.global.navMgr then
		self:addNavFocusListener(function()
			self:refreshConsoleBarState()
		end, "EventReturnConsoleBar")
	end
end

function EventReturnCtrl:onActivityChanged(info)
	if self:checkUIClosing() then
		return
	end

	self:refreshSignPage()
	self:refreshTaskPage(info)
	self.model:refreshCommonNodeRedDot(self.eventId)
	self:refreshConsoleBarState()
end

function EventReturnCtrl:onCloseClick()
	self:dismiss()
end

function EventReturnCtrl:onHide()
	self:cancelSignConsoleBarRefresh()
	UICtrl.onHide(self)
end

function EventReturnCtrl:onDestroy()
	self:cancelSignConsoleBarRefresh()
	UICtrl.onDestroy(self)
end

function EventReturnCtrl:cancelSignConsoleBarRefresh()
	if self.signConsoleBarFrameId then
		TimerManager.delFrameCb(self.signConsoleBarFrameId)

		self.signConsoleBarFrameId = nil
	end
end

function EventReturnCtrl:openSignPage()
	local container = self.view.signContainer

	UIUtils.ScaleVisible(container.gameObject, false)
	container:LoadDefaultUrlManually(function()
		if self:checkUIClosing() then
			return
		end

		local ref = container.content:GetComponent("ObjectReference")

		self.signComponent = SignSevenDayComponent.new(self, ref:GetRefValue("sevenDayObjectReference"), {
			eventId = self.eventId,
			signData = {
				totalSignNum = self.model:getReturnCompletedTaskCount(self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign))
			},
			signListProvider = function()
				return self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)
			end,
			receiveRewardsHandler = function()
				self:receiveSignRewards()
			end
		})

		UIUtils.ScaleVisible(container.gameObject, true)
		ref:GetRefValue("rootUComponent"):InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
		self.signComponent:scheduleDefaultClaimableFocus()
		self:cancelSignConsoleBarRefresh()

		self.signConsoleBarFrameId = self:startFrameTimer(function()
			self.signConsoleBarFrameId = nil

			if self:checkUIClosing() or not self.view then
				return
			end

			self:refreshConsoleBarState()
		end, 2)
	end)
end

function EventReturnCtrl:receiveSignRewards()
	for _, groupId in ipairs(ClientActivityUtils.getReturnTaskGroups(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)) do
		if next(ActivityUtils.getActTaskCanReceiveByGroupId(pg.me, groupId)) then
			pg.me:reqActReceiveGroupTaskReward(groupId, self.eventId)
		end
	end
end

function EventReturnCtrl:refreshSignPage()
	if self.signComponent then
		local signTasks = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)

		self.signComponent.curDay = self.model:getReturnCompletedTaskCount(signTasks)

		self.signComponent:refreshPage(true)
	end
end

function EventReturnCtrl:showSignItemInfo(reward, button)
	if reward.petId then
		pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
			templateId = reward.petId
		})
	else
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = reward.id,
			targetRect = button,
			originData = {
				hideCount = true
			}
		})
	end
end

function EventReturnCtrl:setSignRodDot(index, button, isShow)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_SIGN_ITEM, self.eventId, index), button, isShow, RedDotConst.RedDotStyle.REWARD)
end

function EventReturnCtrl:openTaskPage()
	local container = self.view.taskContainer

	UIUtils.ScaleVisible(container.gameObject, false)
	container:LoadDefaultUrlManually(function()
		if self:checkUIClosing() then
			return
		end

		self.taskComponent = ReturnTaskComponent.new(self, container.transform:GetChild(0), {
			eventId = self.eventId
		})

		UIUtils.ScaleVisible(container.gameObject, true)
		self:refreshConsoleBarState()
	end)
end

function EventReturnCtrl:filterTaskRewardPopups(notifyList, showRewards)
	if self.taskComponent then
		return self.taskComponent:filterTaskRewardPopups(notifyList, showRewards)
	end

	return notifyList
end

function EventReturnCtrl:refreshTaskPage(info)
	if self.taskComponent then
		self.taskComponent:onActivityChanged(info)
	end
end

function EventReturnCtrl:refreshConsoleBarState()
	local canGet, canCheck, canSelect = false, false, false
	local focused = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent

	if focused and not IsNil(focused) then
		if self.page == EventReturnCtrl.PAGE.Sign then
			local focusReward = self:isFocusedSignReward()

			canGet = focusReward
			canCheck = not focusReward
		elseif self.page == EventReturnCtrl.PAGE.Task then
			canSelect = self:isFocusedProgressClaimable(focused)
		end
	end

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("EventReturn_Get", canGet)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("EventReturn_Check", canCheck)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("EventReturn_Select", canSelect)
end

function EventReturnCtrl:isFocusedSignReward()
	local navMgr = pg.global.navMgr
	local focused = navMgr and navMgr.CurrentFocusedUContent

	if not focused or IsNil(focused) then
		return false
	end

	if self.page == EventReturnCtrl.PAGE.Sign then
		local component = self.signComponent

		if not component then
			return false
		end

		local focusedTransform = focused.transform

		while not IsNil(focusedTransform) and focusedTransform ~= self.view.signContainer.transform do
			local task

			if focusedTransform == component.itemUButton.transform then
				local tasks = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)

				task = tasks[#tasks]
			else
				local button = focusedTransform:GetComponent("UButton")

				task = button and component.listUList:GetData(button)
			end

			if task then
				return task.taskState == ActivityConst.TaskState.Finihed_CanRecv
			end

			focusedTransform = focusedTransform.parent
		end

		return false
	end

	local components = focused.gameObject:GetComponentsInChildren(typeof(CS.XGUI.UComponent), false)

	for i = 0, components.Length - 1 do
		if components[i].name == "UI_Com_RedTag_Reward" then
			return true
		end
	end

	return false
end

function EventReturnCtrl:isFocusedProgressClaimable(focused)
	if not self.taskComponent then
		return false
	end

	local list = self.taskComponent.scoreRewardUList
	local focusedTransform = focused.transform

	while not IsNil(focusedTransform) and focusedTransform ~= self.view.taskContainer.transform do
		local button = focusedTransform:GetComponent("UButton")
		local task = button and list:GetData(button)

		if task then
			return task.taskState == ActivityConst.TaskState.Finihed_CanRecv
		end

		focusedTransform = focusedTransform.parent
	end

	return false
end

return EventReturnCtrl
