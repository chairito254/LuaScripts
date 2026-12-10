-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\RainbowPhotoComponent.lua

local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local ActivityConst = require("Common.Const.ActivityConst")
local MessageName = require("Const.MessageName")
local RedDotConst = require("Const.RedDotConst")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientConst = require("Const.ClientConst")
local RainbowPhotoComponent = Class.LightClass("RainbowPhotoComponent", EventContainerComponent)

RainbowPhotoComponent.messages = {
	[MessageName.RAINBOW_PHOTO_CHANGED] = {
		"onRainbowPhotoChanged",
		true
	}
}

function RainbowPhotoComponent:onCtor()
	self.pageData = nil
end

function RainbowPhotoComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.petTipUWidget = objectReference:GetRefValue("petTipUWidget")
	self.textTitle = objectReference:GetRefValue("textTitle")
	self.listUList = objectReference:GetRefValue("listUList")
	self.backgroundUImage = objectReference:GetRefValue("backgroundUImage")
	self.centerMaskPicUWidget = objectReference:GetRefValue("centerMaskPicUWidget")
	self.imgPicUImage = objectReference:GetRefValue("imgPicUImage")
	self.petBgUImage = objectReference:GetRefValue("petBgUImage")
	self.btnPhotographUButton = objectReference:GetRefValue("btnPhotographUButton")
	self.btnPhotographUText = self.btnPhotographUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.photoCard1UButton = objectReference:GetRefValue("photoCard1UButton")
	self.photoCard2UButton = objectReference:GetRefValue("photoCard2UButton")
	self.photoCard3UButton = objectReference:GetRefValue("photoCard3UButton")
	self.photoCard4UButton = objectReference:GetRefValue("photoCard4UButton")
	self.photoCard5UButton = objectReference:GetRefValue("photoCard5UButton")
	self.photoCard6UButton = objectReference:GetRefValue("photoCard6UButton")
	self.photoCards = {}

	for index, cardIndex in ipairs({
		1,
		2,
		3,
		4,
		6,
		5
	}) do
		local button = self["photoCard" .. cardIndex .. "UButton"]
		local cardReference = button:GetComponent("ObjectReference")

		self.photoCards[index] = {
			button = button,
			image = cardReference:GetRefValue("imgPic"),
			rewardNum = cardReference:GetRefValue("textNumUSDFText"),
			rewardIcon = cardReference:GetRefValue("rewardIconUButton")
		}
	end
end

function RainbowPhotoComponent:addListener()
	function self.listUList.luaRenderItem(button, index, data)
		self:renderTaskItem(button, index, data)
	end

	function self.btnPhotographUButton.luaClick()
		self:onPhotographClick()
	end

	for _, card in ipairs(self.photoCards) do
		card.button.luaClick = nil
	end
end

function RainbowPhotoComponent:onPhotographClick()
	local photo = pg.global.ui.photo
	local eventId = self.eventId
	local tabType = self.ctrl.curTabType

	pg.global.ui:open(UIConst.UI_ID_PHOTO, {
		photoMode = photo.ModeType.NORMAL_MODE,
		onBack = function()
			if pg.me and ClientActivityUtils.isEventOpen(eventId) then
				pg.global.ui:open(UIConst.UI_ID_EVENT, {
					id = eventId,
					tabType = tabType
				})
			end
		end
	})
end

function RainbowPhotoComponent:onEnterPlayEvent()
	pg.game.audio:playEvent("SFX_RainbowPhoto_MoveIn")
	self:playPhotoAnimations()
end

function RainbowPhotoComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	self:renderPage(self.model:getRainbowPhotoPageData(self.eventId))
end

function RainbowPhotoComponent:onRainbowPhotoChanged()
	if not self.isDestroyed and self.enterStage == EventContainerComponent.EnterStage.Visible then
		self:refreshPage()
	end
end

function RainbowPhotoComponent:renderPage(pageData)
	self.pageData = pageData

	if pageData.configReady then
		local timeConfig = Utils.getEventTimeConfig(self.eventId)

		self:setEventTitle(nil, timeConfig and timeConfig.tabEndDayTime)
	else
		self.ctrl:setCommonTitle(false)
	end

	ClientTextUtils.setText(self.textTitle, pageData.eventTitle and pg.getLocalizationText(pageData.eventTitle) or "")
	ClientTextUtils.setText(self.btnPhotographUText, pg.getGameString("PHOTO"))
	self.centerMaskPicUWidget:SetActive(true)

	self.imgPicUImage.url = pageData.petId and string.format("$UI_Img_Rainbow_%d.png", pageData.petId) or ""
	self.petBgUImage.url = pageData.petId and string.format("$UI_Img_Rainbow_TaskBg_%d.png", pageData.petId) or ""

	self.petTipUWidget:SetActive(pageData.configReady)
	self.listUList:SetList(pageData.taskList)

	local photoRewards = pageData.singleRewardId and LuaUIUtils.getRewardItemByDropId(pageData.singleRewardId) or {}
	local photoReward = photoRewards[1]

	for index, card in ipairs(self.photoCards) do
		local slot = pageData.normalSlots[index] or pageData.hiddenSlot
		local recorded = pageData.configReady and pageData.progressReady and slot.recorded
		local changed = card.button:TryChangePage("Lock", recorded and 1 or 0, true, true, false)

		card.playPhotoAnimation = recorded and (changed or self.enterStage == EventContainerComponent.EnterStage.Preparing or card.playPhotoAnimation)
		card.image.url = recorded and slot.imageUrl or ""

		ClientTextUtils.setText(card.rewardNum, photoReward and photoReward.num or "")

		card.rewardIcon.luaClick = nil

		if photoReward and not recorded then
			function card.rewardIcon.luaClick()
				LuaUIUtils.onRewardItemClick(card.rewardIcon, photoReward, nil, nil, nil, true)
			end
		end
	end

	if self.enterStage == EventContainerComponent.EnterStage.Visible then
		self:playPhotoAnimations()
	end

	if self.ctrl.curComponent == self then
		self.ctrl:refreshConsoleBarState()
	end
end

function RainbowPhotoComponent:playPhotoAnimations()
	if self.enterStage ~= EventContainerComponent.EnterStage.Visible or not self.pageData then
		return
	end

	local pageData = self.pageData
	local prefs = pg.global.prefsCacheUtils
	local hasNewPhoto = false

	for index, card in ipairs(self.photoCards) do
		if card.playPhotoAnimation then
			local slot = pageData.normalSlots[index] or pageData.hiddenSlot
			local key = string.format("%s_%s_%s_%s_%s", ClientConst.PrefKey.EventRainbowPhotoRevealed, pageData.eventId, pageData.phase, pageData.petId, slot.shinyStyle)
			local revealed = prefs:getBool(key, false, ClientConst.CACHE_TYPE_FLAG.USER)

			card.button:InvokeCallback(revealed and CS.XGUI.EInvokeTime.Custom1 or CS.XGUI.EInvokeTime.Custom2)

			card.playPhotoAnimation = false

			if not revealed then
				prefs:setBool(key, true, ClientConst.CACHE_TYPE_FLAG.USER)

				hasNewPhoto = true
			end
		end
	end

	if hasNewPhoto then
		pg.game.audio:playEvent("SFX_RainbowPhoto_Uncover")
	end
end

function RainbowPhotoComponent:renderTaskItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local title = objectReference:GetRefValue("taskTitleUText")
	local progress = objectReference:GetRefValue("progressUText")
	local petTagSeparator = objectReference:GetRefValue("petTagSeparatorUText")
	local rewardButton = objectReference:GetRefValue("rewardUButton")

	button.luaClick = nil

	button:TryChangePage("Type", data.isSpecial and 1 or 0)
	ClientTextUtils.setText(title, data.taskDes and pg.getLocalizationText(data.taskDes) or "")
	ClientTextUtils.setText(progress, string.format("%s/%s", data.progress or "--", data.target or "--"))
	ClientTextUtils.setText(petTagSeparator, "/")

	local canReceive = data.taskState == ActivityConst.TaskState.Finihed_CanRecv
	local received = data.taskState == ActivityConst.TaskState.Received or data.taskState == ActivityConst.TaskState.Received_SendMail
	local rewards = LuaUIUtils.getRewardItemByDropId(data.taskAward, received, canReceive)
	local reward = rewards[1]

	rewardButton.luaClick = nil
	rewardButton.luaBeginLongPress = nil
	rewardButton.luaLongPress = nil
	rewardButton.luaEndLongPress = nil
	rewardButton.enabledLongPress = false

	rewardButton:SetActive(reward ~= nil)

	if reward then
		LuaUIUtils.renderRewards(rewardButton, 1, reward, true)

		function button.luaClick()
			LuaUIUtils.onRewardItemClick(rewardButton, reward, nil, nil, nil, true)
		end

		if canReceive then
			function rewardButton.luaClick()
				self:onTaskRewardClick(data.taskId)
			end

			rewardButton.enabledLongPress = true

			function rewardButton.luaBeginLongPress()
				LuaUIUtils.onRewardItemClick(rewardButton, reward, nil, nil, nil, true)
			end
		end
	end

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_RAINBOW_PHOTO_REWARD_ITEM, self.eventId, data.taskId)

	pg.global.setRedDot(treePath, rewardButton, canReceive and reward ~= nil, RedDotConst.RedDotStyle.REWARD)

	if canReceive then
		function button.luaClick()
			self:onTaskRewardClick(data.taskId)
		end
	end
end

function RainbowPhotoComponent:getConsoleBarState()
	local focused = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent

	if not self.pageData or not focused or IsNil(focused) then
		return false, false
	end

	local focusedTransform = focused.transform

	while not IsNil(focusedTransform) and focusedTransform ~= self.listUList.transform do
		for index, card in ipairs(self.photoCards) do
			if focusedTransform == card.rewardIcon.transform then
				local slot = self.pageData.normalSlots[index] or self.pageData.hiddenSlot
				local rewards = self.pageData.singleRewardId and LuaUIUtils.getRewardItemByDropId(self.pageData.singleRewardId) or {}

				return false, not slot.recorded and rewards[1] ~= nil
			end
		end

		local button = focusedTransform:GetComponent("UButton")
		local task = button and self.listUList:GetData(button)

		if task then
			local canReceive = task.taskState == ActivityConst.TaskState.Finihed_CanRecv
			local rewards = LuaUIUtils.getRewardItemByDropId(task.taskAward)

			return canReceive, not canReceive and rewards[1] ~= nil
		end

		focusedTransform = focusedTransform.parent
	end

	return false, false
end

function RainbowPhotoComponent:onTaskRewardClick(taskId)
	if self.isDestroyed or self.enterStage ~= EventContainerComponent.EnterStage.Visible then
		return
	end

	local taskInfo = self.model:getRainbowPhotoTaskInfo(self.eventId, taskId)

	if taskInfo and taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
		pg.me:reqActReceiveTaskReward(taskId, self.eventId)
	end
end

function RainbowPhotoComponent:onBeforeExitPage()
	self.pageData = nil

	self.ctrl:setCommonTitle(false)
end

function RainbowPhotoComponent:onDestroy()
	self.pageData = nil
	self.photoCards = nil

	EventContainerComponent.onDestroy(self)
end

return RainbowPhotoComponent
