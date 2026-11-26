-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\ReturnTaskComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local EventTaskData = require("Data.event_task_data")
local ItemConstSourceData = require("Data.item_const_source_data")
local ItemSourceData = require("Data.item_source_data")
local HotkeyConst = require("Const.HotkeyConst")
local GrowthGiftSelectModel = require("Guis.Panels.GrowthGiftSelect.GrowthGiftSelectModel")
local PetPrototypeData = require("Data.pet_prototype_data")
local PetResearchUtils = require("Guis.Utils.PetResearchUtils")
local UIConst = require("Const.UIConst")
local NoticeDef = require("Common.NoticeDef")
local RedDotConst = require("Const.RedDotConst")
local ClientUtils = require("Utils.ClientUtils")
local ReturnTaskComponent = Class.LightClass("ReturnTaskComponent", UIComponent)

ReturnTaskComponent.TASK_TAB = {
	Daily = 1,
	All = 2
}
ReturnTaskComponent.REWARD_FLY_TIMEOUT = 3
ReturnTaskComponent.REWARD_FLY_FINISH_DELAY = 0.5
ReturnTaskComponent.TASK_STATE = {
	InProgress = 1,
	Go = 0,
	Received = 3,
	CanReceive = 2
}
ReturnTaskComponent.CARD_STATE = {
	NotSelected = 0,
	Received = 2,
	Selected = 1
}
ReturnTaskComponent.RECEIVE_BUTTON_STATE = {
	NotSelected = 2,
	NotMeetCond = 0,
	Received = 3,
	CanReceive = 1
}

function ReturnTaskComponent:onCtor(info)
	self.eventId = info.eventId
	self.selectedTab = ReturnTaskComponent.TASK_TAB.Daily
	self.taskRewardFlights = {}
	self.pendingTaskRewardPopups = {}
end

function ReturnTaskComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.cardUComponent = objectReference:GetRefValue("cardUComponent")
	self.switchPetUButton = self.cardUComponent.transform:Find("Selected/BtnSwitch"):GetComponent("UButton")
	self.btnUComponent = objectReference:GetRefValue("btnUComponent")
	self.selectedPetUImage = objectReference:GetRefValue("petIcon")
	self.selectedPetNameUSDFText = objectReference:GetRefValue("petNameText")
	self.selectedPetFormUSDFText = objectReference:GetRefValue("petFormText")
	self.selectedPetFormUImage = objectReference:GetRefValue("petFormIcon")
	self.conditionUSDFText = objectReference:GetRefValue("conditionText")
	self.selectUButton = objectReference:GetRefValue("btnAddUButton")
	self.claimUButton = objectReference:GetRefValue("claimUButton")
	self.selectPetTitle = objectReference:GetRefValue("selectPetTitle")
	self.textCurrentUSDFText = objectReference:GetRefValue("textCurrentUSDFText")
	self.claim1ButtonText = objectReference:GetRefValue("claim1ButtonText")
	self.claim2ButtonText = objectReference:GetRefValue("claim2ButtonText")
	self.claimedButtonText = objectReference:GetRefValue("claimedButtonText")
	self.taskUList = objectReference:GetRefValue("taskList")
	self.dailyTaskTabUSDFText = objectReference:GetRefValue("dailyTabText")
	self.achievementTaskTabUSDFText = objectReference:GetRefValue("achievementTabText")
	self.dailyTaskTabUButton = objectReference:GetRefValue("dailyTab")
	self.achievementTaskTabUButton = objectReference:GetRefValue("achievementTab")
	self.scoreRewardUList = objectReference:GetRefValue("progressList")
	self.scoreProgress = objectReference:GetRefValue("progressUProgress")
	self.scoreProgressUSDFText = objectReference:GetRefValue("progressText")
	self.scoreProgressTitleUSDFText = objectReference:GetRefValue("progressTitle")
	self.scoreProgressUImage = objectReference:GetRefValue("progressIconUImage")
	self.progressFlyTargetUWidget = objectReference:GetRefValue("progressFlyTargetUWidget")
end

function ReturnTaskComponent:initView()
	self:initText()
	self:addListener()
	self:refreshPage()
end

function ReturnTaskComponent:initText()
	ClientTextUtils.setText(self.dailyTaskTabUSDFText, pg.getGameString("RETURN_DAILY_TASK"))
	ClientTextUtils.setText(self.achievementTaskTabUSDFText, pg.getGameString("RETURN_ACHIEVEMENT_TASK"))
	ClientTextUtils.setText(self.scoreProgressTitleUSDFText, pg.getGameString("RETURN_TASK_PROGRESS_TITLE"))
	ClientTextUtils.setText(self.selectPetTitle, pg.getGameString("RETURN_CHOOSEEGG"))
	ClientTextUtils.setText(self.claim1ButtonText, pg.getGameString("RETURN_TASK_CLAIM"))
	ClientTextUtils.setText(self.claim2ButtonText, pg.getGameString("RETURN_TASK_CLAIM"))
	ClientTextUtils.setText(self.claimedButtonText, pg.getGameString("RETURN_TASK_CLAIMED"))
	ClientTextUtils.setText(self.textCurrentUSDFText, pg.getGameString("RETURN_CURRENT_CHOOSE"))
end

function ReturnTaskComponent:addListener()
	function self.cardUComponent.luaClick()
		self:openPetSelect()
	end

	function self.selectUButton.luaClick()
		self:openPetSelect()
	end

	function self.switchPetUButton.luaClick()
		self:openPetSelect()
	end

	function self.claimUButton.luaClick()
		self:onClickReceive()
	end

	function self.taskUList.luaRenderItem(button, index, data)
		self:renderTask(button, data)
	end

	function self.dailyTaskTabUButton.luaClick()
		self:selectTab(ReturnTaskComponent.TASK_TAB.Daily)
	end

	function self.achievementTaskTabUButton.luaClick()
		self:selectTab(ReturnTaskComponent.TASK_TAB.All)
	end

	function self.scoreRewardUList.luaRenderItem(button, index, data)
		self:renderProgress(button, index, data)
	end

	function self.scoreRewardUList.luaFinishLayout()
		self:refreshProgressDefaultFocus()
	end
end

function ReturnTaskComponent:onActivityChanged(info)
	if info and info.isTaskRewardResult then
		for taskId, flight in pairs(self.taskRewardFlights) do
			if info.taskGroupId == flight.taskGroupId and not flight.playing then
				if info.success then
					self:playTaskRewardFly(taskId, flight)
				else
					self:finishTaskRewardFly(taskId, flight, false)
				end
			end
		end
	end

	self:refreshPage()
end

function ReturnTaskComponent:onShow()
	self:refreshPage()
end

function ReturnTaskComponent:onHide()
	self:clearTaskRewardFlights()
end

function ReturnTaskComponent:onDestroy()
	self.scoreRewardUList.luaFinishLayout = nil

	self:clearTaskRewardFlights()
end

function ReturnTaskComponent:refreshPage()
	if next(self.taskRewardFlights) then
		return
	end

	self:refreshTaskData()
	self:refreshProgressData()
	self:refreshSelectedPet()
	self:refreshRedDotState()
end

function ReturnTaskComponent:refreshRedDotState()
	local state = ClientActivityUtils.getReturnRedDotState(self.eventId)

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_PET_SELECT, self.eventId), self.cardUComponent, state.petSelect ~= RedDotConst.RedDotStyle.NONE, RedDotConst.RedDotStyle.POINT)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_PET_REWARD, self.eventId), self.claimUButton, state.petReward ~= RedDotConst.RedDotStyle.NONE, RedDotConst.RedDotStyle.REWARD)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_TASK_TAB, self.eventId, ReturnTaskComponent.TASK_TAB.Daily), self.dailyTaskTabUButton, state.daily ~= RedDotConst.RedDotStyle.NONE, RedDotConst.RedDotStyle.POINT)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_TASK_TAB, self.eventId, ReturnTaskComponent.TASK_TAB.All), self.achievementTaskTabUButton, state.achievement ~= RedDotConst.RedDotStyle.NONE, RedDotConst.RedDotStyle.POINT)
end

function ReturnTaskComponent:refreshTaskData()
	self.dailyTaskTabUButton.isSelected = self.selectedTab == ReturnTaskComponent.TASK_TAB.Daily
	self.achievementTaskTabUButton.isSelected = self.selectedTab == ReturnTaskComponent.TASK_TAB.All

	local groupType = self.selectedTab == ReturnTaskComponent.TASK_TAB.All and ClientActivityUtils.ReturnTaskGroup.Achievement or ClientActivityUtils.ReturnTaskGroup.Daily

	self.tasks = self.model:getReturnTasks(self.eventId, groupType)

	self.taskUList:SetList(self.tasks)
end

function ReturnTaskComponent:selectTab(tab)
	self:clearTaskRewardFlights()

	self.selectedTab = tab

	self:refreshPage()
end

function ReturnTaskComponent:renderTask(button, task)
	local ref = button:GetComponent("ObjectReference")
	local rootButton = ref:GetRefValue("rootButton")
	local descTxt = ref:GetRefValue("descTxt")
	local rewardList = ref:GetRefValue("rewardList")
	local gotoBtn = ref:GetRefValue("gotoBtn")
	local claimBtn = ref:GetRefValue("claimBtn")
	local gotoTitle = ref:GetRefValue("gotoTitle")
	local inprogressTitle = ref:GetRefValue("inprogressTitle")
	local claimTitle = ref:GetRefValue("claimTitle")
	local vxRewardGeneral = ref:GetRefValue("vxRewardGeneral")
	local progressRewardUWidget = ref:GetRefValue("progressRewardUWidget")

	for taskId, flight in pairs(self.taskRewardFlights) do
		if flight.effect == vxRewardGeneral and taskId ~= task.taskId then
			self:finishTaskRewardFly(taskId, flight, true)
		end
	end

	local progress, target = self.model:getReturnTaskProgress(task)

	ClientTextUtils.setText(gotoTitle, pg.getGameString("RETURN_TASK_GO"))
	ClientTextUtils.setText(inprogressTitle, pg.getGameString("RETURN_TASK_PROGRESS"))
	ClientTextUtils.setText(claimTitle, pg.getGameString("RETURN_TASK_CLAIM"))
	rootButton:TryChangePage("state", self:getTaskState(task))
	ClientTextUtils.setText(descTxt, pg.getFormatText(task.taskDes and pg.getLocalizationText(task.taskDes) or "", progress, target))

	function rewardList.luaRenderItem(item, index, reward)
		LuaUIUtils.renderRewardItem(item, reward)
	end

	rewardList:SetList(task.taskAward and LuaUIUtils.getRewardItemByDropId(task.taskAward) or {})

	function button.luaClick()
		self:onClickTask(task.taskId, vxRewardGeneral, progressRewardUWidget)
	end

	gotoBtn.luaClick = button.luaClick
	claimBtn.luaClick = button.luaClick

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_TASK_ITEM, self.eventId, task.taskId), claimBtn, task.taskState == ActivityConst.TaskState.Finihed_CanRecv, RedDotConst.RedDotStyle.POINT)
end

function ReturnTaskComponent:getTaskState(task)
	local claimable = task.taskState == ActivityConst.TaskState.Finihed_CanRecv
	local received = task.taskState >= ActivityConst.TaskState.Received
	local canGo = task.taskEvent and task.taskEvent ~= 0 or task.sourceId and ItemSourceData[task.sourceId] ~= nil

	if received then
		return ReturnTaskComponent.TASK_STATE.Received
	end

	if claimable then
		return ReturnTaskComponent.TASK_STATE.CanReceive
	end

	if canGo then
		return ReturnTaskComponent.TASK_STATE.Go
	end

	return ReturnTaskComponent.TASK_STATE.InProgress
end

function ReturnTaskComponent:onClickTask(taskId, vxRewardGeneral, progressRewardUWidget)
	local cfg = EventTaskData[taskId]

	if not cfg or cfg.activityId ~= self.eventId then
		return
	end

	local state = ActivityUtils.getActTaskState(pg.me, taskId)

	if state == ActivityConst.TaskState.Finihed_CanRecv then
		if next(self.taskRewardFlights) then
			return
		end

		local flight = {
			effect = vxRewardGeneral,
			sourcePosition = progressRewardUWidget.position,
			taskGroupId = cfg.groupId,
			taskIds = ActivityUtils.getActTaskCanReceiveByGroupId(pg.me, cfg.groupId)
		}

		self.taskRewardFlights[taskId] = flight
		flight.timer = self:startTimer(function()
			self:finishTaskRewardFly(taskId, flight, true)
		end, ReturnTaskComponent.REWARD_FLY_TIMEOUT)

		if pg.me:reqActReceiveGroupTaskReward(cfg.groupId, self.eventId) == false then
			self:finishTaskRewardFly(taskId, flight, true)
		end
	elseif state == nil or state == ActivityConst.TaskState.UnFinished then
		if cfg.event and cfg.event ~= 0 then
			pg.me:doEvent(cfg.event)
		elseif cfg.sourceId and ItemSourceData[cfg.sourceId] then
			LuaUIUtils.clueSeek(ItemSourceData[cfg.sourceId], nil, nil, cfg.sourceId)
		end
	end
end

function ReturnTaskComponent:playTaskRewardFly(taskId, flight)
	if not self:checkUIShow() or IsNil(flight.effect) then
		self:finishTaskRewardFly(taskId, flight, true)

		return
	end

	self:killTimer(flight.timer)

	flight.playing = true
	flight.timer = self:startTimer(function()
		self:finishTaskRewardFly(taskId, flight, true)
	end, ReturnTaskComponent.REWARD_FLY_TIMEOUT)

	local effect = flight.effect

	effect.subParent = self.progressFlyTargetUWidget.transform
	effect.sourcePosition = flight.sourcePosition
	effect.targetPosition = self.progressFlyTargetUWidget.position

	function effect.luaEndFly()
		self:killTimer(flight.timer)
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

		flight.timer = self:startTimer(function()
			self:finishTaskRewardFly(taskId, flight, true)
		end, ReturnTaskComponent.REWARD_FLY_FINISH_DELAY)
	end

	effect:PlayCoin(1)
end

function ReturnTaskComponent:filterTaskRewardPopups(notifyList, showRewards)
	if not next(self.taskRewardFlights) then
		return notifyList
	end

	local rewards, normal = {}, {}

	for _, notifyInfo in ipairs(notifyList) do
		local context = notifyInfo[3]
		local dropIdList = context and context.dropIdList
		local isTaskReward = false

		if notifyInfo[2] == ItemConstSourceData.ITEM_SOURCE_COMMUNITY_GUIDE and dropIdList then
			for _, flight in pairs(self.taskRewardFlights) do
				for _, taskId in ipairs(flight.taskIds) do
					if dropIdList[EventTaskData[taskId].award] then
						isTaskReward = true

						break
					end
				end

				if isTaskReward then
					break
				end
			end
		end

		local target = isTaskReward and rewards or normal

		target[#target + 1] = notifyInfo
	end

	if #rewards > 0 then
		self.pendingTaskRewardPopups[#self.pendingTaskRewardPopups + 1] = function()
			showRewards(rewards)
		end
	end

	return normal
end

function ReturnTaskComponent:flushTaskRewardPopups()
	if next(self.taskRewardFlights) then
		return
	end

	local pending = self.pendingTaskRewardPopups

	self.pendingTaskRewardPopups = {}

	for _, showRewards in ipairs(pending) do
		showRewards()
	end
end

function ReturnTaskComponent:finishTaskRewardFly(taskId, flight, refresh)
	if self.taskRewardFlights[taskId] ~= flight then
		return
	end

	self.taskRewardFlights[taskId] = nil

	self:killTimer(flight.timer)

	if NotNil(flight.effect) then
		flight.effect.luaEndFly = nil

		flight.effect:StopCoin()
	end

	if refresh and not next(self.taskRewardFlights) then
		self:killTimer(self.rewardFlyRefreshTimer)

		self.rewardFlyRefreshTimer = self:startTimer(function()
			self.rewardFlyRefreshTimer = nil

			if self:checkUIShow() then
				self:refreshPage()
			end

			self:flushTaskRewardPopups()
		end, 0)
	elseif not refresh then
		self:flushTaskRewardPopups()
	end
end

function ReturnTaskComponent:clearTaskRewardFlights()
	self:killTimer(self.rewardFlyRefreshTimer)

	self.rewardFlyRefreshTimer = nil

	for taskId, flight in pairs(self.taskRewardFlights) do
		self:finishTaskRewardFly(taskId, flight, false)
	end

	self:flushTaskRewardPopups()
end

function ReturnTaskComponent:refreshProgressDefaultFocus()
	self.scoreRewardUList:SetNavGroupDefaultItemInThis(nil)

	for index, task in ipairs(self.progressTasks or {}) do
		if task.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			local success, button = self.scoreRewardUList:TryGetChildAt(index - 1)

			if success and button then
				self.scoreRewardUList:SetNavGroupDefaultItemInThis(button)
			end

			return
		end
	end
end

function ReturnTaskComponent:refreshProgressData()
	self.progressTasks = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Progress)

	local current, target = self.model:getReturnProgressInfo(self.progressTasks)

	self.currentPoints = current
	self.targetPoints = target

	ClientTextUtils.setText(self.scoreProgressUSDFText, tostring(current))

	local firstTarget = 0

	if self.progressTasks[1] then
		local _, maximum = self.model:getReturnTaskProgress(self.progressTasks[1])

		firstTarget = maximum
	end

	local template = self.scoreRewardUList:GetTemplateCount() > 0 and self.scoreRewardUList:GetTemplateItem(0) or nil
	local templateRef = not IsNil(template) and template:GetComponent("ObjectReference") or nil
	local itemProgress = not IsNil(templateRef) and templateRef:GetRefValue("progressUProgress") or nil
	local leadingWidth = not IsNil(self.scoreProgress) and math.max(0, self.scoreProgress.rectTransform.rect.width) or 0
	local itemWidth = not IsNil(itemProgress) and math.max(0, itemProgress.rectTransform.rect.width) or 0
	local totalWidth = leadingWidth + itemWidth

	self.firstProgressTarget = totalWidth > 0 and firstTarget * leadingWidth / totalWidth or 0

	if not IsNil(self.scoreProgress) then
		self.scoreProgress.minValue = 0
		self.scoreProgress.maxValue = 1
		self.scoreProgress.value = self.firstProgressTarget > 0 and math.max(0, math.min(current / self.firstProgressTarget, 1)) or 0
	end

	self.scoreRewardUList:SetList(self.progressTasks)
	self:refreshProgressDefaultFocus()
end

function ReturnTaskComponent:renderProgress(button, index, task)
	local ref = button:GetComponent("ObjectReference")
	local rewardUButton = ref:GetRefValue("rewardUButton")
	local progressUProgress = ref:GetRefValue("progressUProgress")
	local targetUSDFText = ref:GetRefValue("targetUSDFText")
	local _, target = self.model:getReturnTaskProgress(task)
	local current = self.currentPoints

	ClientTextUtils.setText(targetUSDFText, tostring(target))

	local previousTarget = index == 0 and (self.firstProgressTarget or 0) or 0
	local previous = self.progressTasks[index]

	if previous then
		local _, value = self.model:getReturnTaskProgress(previous)

		previousTarget = value
	end

	local segment = target - previousTarget

	if not IsNil(progressUProgress) then
		progressUProgress.minValue = 0
		progressUProgress.maxValue = 1
		progressUProgress.value = segment > 0 and math.max(0, math.min((current - previousTarget) / segment, 1)) or 0
	end

	local reward = task.taskAward and LuaUIUtils.getRewardItemByDropId(task.taskAward, task.taskState >= ActivityConst.TaskState.Received, task.taskState == ActivityConst.TaskState.Finihed_CanRecv)[1]

	rewardUButton:SetActive(reward ~= nil)

	if reward then
		LuaUIUtils.renderRewardItem(rewardUButton, reward)
	end

	local function click()
		if ActivityUtils.getActTaskState(pg.me, task.taskId) == ActivityConst.TaskState.Finihed_CanRecv then
			self:receiveProgress()
		elseif reward then
			LuaUIUtils.onRewardItemClick(rewardUButton, reward, nil, nil, nil, true)
		end
	end

	button.luaClick = click
	rewardUButton.luaClick = click

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_PROGRESS_ITEM, self.eventId, task.taskId), rewardUButton, task.taskState == ActivityConst.TaskState.Finihed_CanRecv, RedDotConst.RedDotStyle.REWARD)
end

function ReturnTaskComponent:receiveProgress()
	for _, groupId in ipairs(ClientActivityUtils.getReturnTaskGroups(self.eventId, ClientActivityUtils.ReturnTaskGroup.Progress)) do
		if next(ActivityUtils.getActTaskCanReceiveByGroupId(pg.me, groupId)) then
			pg.me:reqActReceiveGroupTaskReward(groupId, self.eventId)
		end
	end
end

function ReturnTaskComponent:refreshSelectedPet()
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)
	local selectedDropId = actData and actData.selectedPetId or 0
	local canSelect = self:isReceiveCondMeet()
	local selected = selectedDropId ~= 0
	local received = actData and actData.receivedPetFlag == 1
	local selectedPetId = selected and GrowthGiftSelectModel.getRewardPetIdByEgg(selectedDropId) or nil
	local selectedCfg = selectedPetId and PetPrototypeData[selectedPetId]
	local cardState = self:getCardState(selected, received)

	self.cardUComponent:TryChangePage("Status", cardState)

	local btnState = self:getReceiveButtonState(canSelect, selected, received)

	self.btnUComponent:TryChangePage("Btn", btnState)
	ClientTextUtils.setText(self.conditionUSDFText, pg.getGameString("RETURN_GETPET_CONDITION"))

	self.selectedPetUImage.url = selectedCfg and selectedCfg.iconName and LuaUIUtils.getPetIcon(selectedCfg.iconName, LuaUIUtils.PET_ICON) or ""

	ClientTextUtils.setText(self.selectedPetNameUSDFText, selectedCfg and pg.getLocalizationText(selectedCfg.name) or "")

	self.selectedPetFormUImage.url = selectedCfg and PetResearchUtils.getPetFormIconSmall(selectedPetId) or ""

	ClientTextUtils.setText(self.selectedPetFormUSDFText, selectedCfg and LuaUIUtils.getPetFormNameByPrototypeId(selectedPetId) or "")
end

function ReturnTaskComponent:getActData()
	return ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)
end

function ReturnTaskComponent:isReceiveCondMeet()
	return ClientActivityUtils.isReturnReceiveCondMeet(self.eventId)
end

function ReturnTaskComponent:getSelectedRewardPetId()
	local actData = self:getActData()
	local selectedDropId = actData and actData.selectedPetId or 0

	return GrowthGiftSelectModel.getRewardPetIdByEgg(selectedDropId) or 0
end

function ReturnTaskComponent:openPetSelect()
	local actData = self:getActData()

	if actData and actData.receivedPetFlag == 1 then
		return
	end

	local actCfg = ClientActivityUtils.getReturnActivityConfig(self.eventId)

	pg.global.ui:open(UIConst.UI_ID_GROW_GIFT_SELECT, {
		replaceChooseTextKey = "ACTIVITY_CONFIRM",
		replaceListTitleKey = "RETURN_GETPET",
		eventId = self.eventId,
		replaceActCfg = actCfg,
		replacePetPos = actCfg and actCfg.petPos,
		replaceActData = actData,
		replaceRequest = function(eventId, dropId, callback)
			return pg.me:reqReturnChooseEgg(eventId, dropId, callback)
		end
	})
end

function ReturnTaskComponent:onClickReceive()
	local actData = self:getActData()
	local selected = actData and (actData.selectedPetId or 0) ~= 0
	local received = actData and actData.receivedPetFlag == 1
	local state = self:getReceiveButtonState(self:isReceiveCondMeet(), selected, received)

	if state == ReturnTaskComponent.RECEIVE_BUTTON_STATE.Received then
		return
	end

	if state == ReturnTaskComponent.RECEIVE_BUTTON_STATE.NotMeetCond then
		pg.global.showBubbleMessageById(NoticeDef.ACT_GROWTH_GIFT_RECV_NOT_CONDITION)

		return
	end

	if state == ReturnTaskComponent.RECEIVE_BUTTON_STATE.NotSelected then
		pg.global.showBubbleMessageById(NoticeDef.ACT_GROWTH_GIFT_NOT_SELECT_EGG)

		return
	end

	local rewardPetId = self:getSelectedRewardPetId()
	local protoData = PetPrototypeData[rewardPetId]
	local petName = protoData and pg.getLocalizationText(protoData.name) or ""
	local desc = pg.getFormatText(pg.getGameString("RETURN_CHOOSEEGG_CONFIRM"), petName)

	ClientUtils.showConfirmRaw(nil, desc, function()
		pg.me:reqReturnReceiveEgg(self.eventId)
	end, nil, nil, nil, nil, {
		hideTitle = true
	})
end

function ReturnTaskComponent:getCardState(selected, received)
	if not selected then
		return ReturnTaskComponent.CARD_STATE.NotSelected
	end

	if received then
		return ReturnTaskComponent.CARD_STATE.Received
	end

	return ReturnTaskComponent.CARD_STATE.Selected
end

function ReturnTaskComponent:getReceiveButtonState(canSelect, selected, received)
	if received then
		return ReturnTaskComponent.RECEIVE_BUTTON_STATE.Received
	end

	if not canSelect then
		return ReturnTaskComponent.RECEIVE_BUTTON_STATE.NotMeetCond
	end

	if not selected then
		return ReturnTaskComponent.RECEIVE_BUTTON_STATE.NotSelected
	end

	return ReturnTaskComponent.RECEIVE_BUTTON_STATE.CanReceive
end

return ReturnTaskComponent
