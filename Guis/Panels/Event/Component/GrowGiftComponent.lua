-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\GrowGiftComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("GrowGiftComponent")
local Class = require("Core.Framework.Class")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local NoticeDef = require("Common.NoticeDef")
local RedDotConst = require("Const.RedDotConst")
local ClientConst = require("Const.ClientConst")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local EventGrowthGiftData = require("Data.event_growth_gitf_data")
local ActivateTasksData = require("Data.activate_tasks_data")
local PetPrototypeData = require("Data.pet_prototype_data")
local PetResearchUtils = require("Guis.Utils.PetResearchUtils")
local GrowthGiftSelectModel = require("Guis.Panels.GrowthGiftSelect.GrowthGiftSelectModel")
local GrowGiftComponent = Class.LightClass("GrowGiftComponent", EventContainerComponent)

GrowGiftComponent.VIDEO_PREVIEW_LOAD_TIMEOUT = 10
GrowGiftComponent.BtnGetState = {
	Received = 3,
	NotSelected = 2,
	CanReceive = 1,
	NotMeetCond = 0
}
GrowGiftComponent.CardStatus = {
	Received = 2,
	NotSelected = 0,
	Selected = 1
}

function GrowGiftComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.eventTitleUContainer = objectReference:GetRefValue("eventTitleUContainer")
	self.btnGetUComponent = objectReference:GetRefValue("btnGetUComponent")
	self.cardUComponent = objectReference:GetRefValue("cardUComponent")
	self.btnSwitch = objectReference:GetRefValue("btnSwitch")
	self.txtSelect = objectReference:GetRefValue("txtSelect")
	self.btnSwitch2 = objectReference:GetRefValue("btnSwitch2")
	self.imgPetIcon = objectReference:GetRefValue("imgPetIcon")
	self.txtPetName = objectReference:GetRefValue("txtPetName")
	self.imgFormIcon = objectReference:GetRefValue("imgFormIcon")
	self.txtForm = objectReference:GetRefValue("txtForm")
	self.txtCurSwitch = objectReference:GetRefValue("txtCurSwitch")
	self.txtGetCondition = objectReference:GetRefValue("txtGetCondition")
	self.txtGetEgg = objectReference:GetRefValue("txtGetEgg")
	self.txtGetEgg2 = objectReference:GetRefValue("txtGetEgg2")
	self.txtGot = objectReference:GetRefValue("txtGot")
	self.btnGet1 = objectReference:GetRefValue("btnGet1")
	self.btnGet2 = objectReference:GetRefValue("btnGet2")
	self.btnCollect = objectReference:GetRefValue("btnCollect")
	self.curProgress = objectReference:GetRefValue("curProgress")
	self.collectCount = objectReference:GetRefValue("collectCount")
	self.listRewardUList = objectReference:GetRefValue("listRewardUList")
	self.txtCollected = objectReference:GetRefValue("txtCollected")
	self.txtViewCollection = objectReference:GetRefValue("txtViewCollection")
	self.videoList = objectReference:GetRefValue("videoList")
	self.videoLeftButton = objectReference:GetRefValue("videoLeftButton")
	self.videoRightButton = objectReference:GetRefValue("videoRightButton")
	self.videoPageList = objectReference:GetRefValue("videoPageList")
	self.videoRewardButton = objectReference:GetRefValue("videoRewardButton")
	self.videoRewardDisabledText = objectReference:GetRefValue("videoRewardDisabledText")
end

function GrowGiftComponent:addListener()
	ClientTextUtils.setText(self.txtSelect, pg.getGameString("PRISMANA_GIFTS_SELECT_REWARD"))
	ClientTextUtils.setText(self.txtCurSwitch, pg.getGameString("PRISMANA_GIFTS_CURRENT_SELECTION"))
	ClientTextUtils.setText(self.txtGetCondition, pg.getGameString("PRISMANA_GIFTS_PROMPTTEXT"))
	ClientTextUtils.setText(self.txtGetEgg, pg.getGameString("PRISMANA_GIFTS_UNLOCK_REWARD"))
	ClientTextUtils.setText(self.txtGetEgg2, pg.getGameString("PRISMANA_GIFTS_CLAIM_REWARD"))
	ClientTextUtils.setText(self.txtGot, pg.getGameString("PRISMANA_GIFTS_CLAIMED"))

	function self.btnSwitch.luaClick()
		self:openPetSelect()
	end

	function self.btnSwitch2.luaClick()
		self:openPetSelect()
	end

	function self.btnGet1.luaClick()
		self:onClickReceive()
	end

	function self.btnGet2.luaClick()
		self:onClickReceive()
	end

	function self.btnCollect.luaClick()
		self:openPetCollection()
	end

	function self.listRewardUList.luaRenderItem(button, index, data)
		self:onRenderCollectRewardItem(button, index, data)
	end

	function self.videoRewardButton.luaClick()
		self:openCurrentVideo()
	end

	self:initVideos()
end

function GrowGiftComponent:getBtnGetState()
	local actData = self:getActData()

	if actData and actData.receivedPetFlag == 1 then
		return GrowGiftComponent.BtnGetState.Received
	end

	if not self:isReceiveCondMeet() then
		return GrowGiftComponent.BtnGetState.NotMeetCond
	end

	local selectedDropId = actData and actData.selectedPetId or 0

	if selectedDropId == 0 then
		return GrowGiftComponent.BtnGetState.NotSelected
	end

	return GrowGiftComponent.BtnGetState.CanReceive
end

function GrowGiftComponent:getCardStatus()
	local actData = self:getActData()

	if actData and actData.receivedPetFlag == 1 then
		return GrowGiftComponent.CardStatus.Received
	end

	local selectedDropId = actData and actData.selectedPetId or 0

	return selectedDropId == 0 and GrowGiftComponent.CardStatus.NotSelected or GrowGiftComponent.CardStatus.Selected
end

function GrowGiftComponent:getActData()
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.GrowthGift)

	return actData
end

function GrowGiftComponent:getSelectedRewardPetId()
	local actData = self:getActData()
	local selectedDropId = actData and actData.selectedPetId or 0

	return GrowthGiftSelectModel.getRewardPetIdByDropId(selectedDropId) or 0
end

function GrowGiftComponent:isReceiveCondMeet()
	local actCfg = EventGrowthGiftData[self.eventPhase]
	local condId = actCfg and actCfg.canReceiveCond or 0

	if condId == 0 then
		return true
	end

	if not pg.me or not pg.me.triggerMap then
		return false
	end

	return pg.me.triggerMap:isCompleteOrMeetCondition(condId)
end

function GrowGiftComponent:openPetSelect()
	pg.global.ui:open(UIConst.UI_ID_GROW_GIFT_SELECT, {
		eventId = self.eventId
	})
end

function GrowGiftComponent:openPetCollection()
	pg.global.ui:open(UIConst.UI_ID_GROW_GIFT_SELECT, {
		collectionMode = true,
		eventId = self.eventId
	})
end

function GrowGiftComponent:getCollectTaskInfoList()
	local activateTaskCfg = ActivateTasksData[self.eventId]
	local taskGroupId = activateTaskCfg and activateTaskCfg.foreverTaskGroup and activateTaskCfg.foreverTaskGroup[1]

	return ClientActivityUtils.getTaskInfoList(taskGroupId, true)
end

function GrowGiftComponent:buildCollectRewardList()
	local actData = self:getActData()
	local curProgress = actData and actData.collectSocre or 0
	local triggerMap = pg.me and pg.me.triggerMap
	local rewardList = {}
	local previousTargetNum = 0

	for _, taskInfo in ipairs(self:getCollectTaskInfoList()) do
		local targetNum = triggerMap and triggerMap:getConditionTargetCount(taskInfo.taskCondition, 1) or 0
		local segmentTargetNum = targetNum - previousTargetNum
		local segmentProgress = segmentTargetNum > 0 and math.min(math.max((curProgress - previousTargetNum) / segmentTargetNum, 0), 1) or 0
		local rewardState = ClientConst.RewardState.NotAchieved

		if taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			rewardState = ClientConst.RewardState.ReadyToClaim
		elseif taskInfo.taskState == ActivityConst.TaskState.Received or taskInfo.taskState == ActivityConst.TaskState.Received_SendMail then
			rewardState = ClientConst.RewardState.Claimed
		end

		local taskId = taskInfo.taskId
		local rewardData = {
			taskId = taskId,
			targetNum = targetNum,
			progress = segmentProgress,
			dropId = taskInfo.taskAward,
			state = rewardState
		}

		if rewardState == ClientConst.RewardState.ReadyToClaim then
			function rewardData.extraFunc()
				pg.me:reqActReceiveTaskReward(taskId, self.eventId)
			end
		end

		rewardList[#rewardList + 1] = rewardData
		previousTargetNum = targetNum
	end

	return rewardList
end

function GrowGiftComponent:onRenderCollectRewardItem(button, index, data)
	ClientActivityUtils.onRenderRewardProgressItem(button, index, data)

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_COLLECT_REWARD_ITEM, self.eventId, data.taskId)

	pg.global.setRedDot(treePath, button, data.state == ClientConst.RewardState.ReadyToClaim, RedDotConst.RedDotStyle.REWARD)
end

function GrowGiftComponent:onClickReceive()
	local state = self:getBtnGetState()

	if state == GrowGiftComponent.BtnGetState.NotMeetCond then
		pg.global.showBubbleMessageById(NoticeDef.ACT_GROWTH_GIFT_RECV_NOT_CONDITION)

		return
	end

	if state == GrowGiftComponent.BtnGetState.NotSelected then
		pg.global.showBubbleMessageById(NoticeDef.ACT_GROWTH_GIFT_NOT_SELECT_EGG)

		return
	end

	if state == GrowGiftComponent.BtnGetState.Received then
		return
	end

	local rewardPetId = self:getSelectedRewardPetId()
	local protoData = PetPrototypeData[rewardPetId]
	local petName = protoData and pg.getLocalizationText(protoData.name) or ""

	pg.global.ui:open(UIConst.UI_ID_COMMON_USE_CONFIRM, {
		muteCheckEnough = true,
		hideCurrency = true,
		title = pg.getGameString("PRISMANA_GIFTS_CONFIRM"),
		tipTop = pg.getFormatText(pg.getGameString("PRISMANA_GIFTS_CONFIRMTEXT"), petName),
		confirmCb = function()
			pg.me:reqGrowthGiftReceiveEgg(self.eventId)
		end
	})
end

function GrowGiftComponent:refreshRedDotState()
	local actData = self:getActData()
	local isCollectStage = actData and actData.receivedPetFlag == 1
	local showSelectRedDot = not isCollectStage and actData and (actData.selectedPetId or 0) == 0
	local showReceiveRedDot = not isCollectStage and self:getBtnGetState() == GrowGiftComponent.BtnGetState.CanReceive

	pg.global.setRedDot(RedDotConst.RedDotPath.EVENT_GROW_GIFT_SELECT, self.btnSwitch, showSelectRedDot, RedDotConst.RedDotStyle.POINT)
	pg.global.setRedDot(RedDotConst.RedDotPath.EVENT_GROW_GIFT_REWARD, self.btnGet1, showReceiveRedDot, RedDotConst.RedDotStyle.REWARD)
	self:refreshCommonNodeRedDot()
end

function GrowGiftComponent:refreshPage()
	local actData = self:getActData()
	local isCollectStage = actData and actData.receivedPetFlag == 1
	local eventTimeCfg = Utils.getEventTimeConfig(self.eventId)
	local actCfg = EventGrowthGiftData[self.eventPhase]
	local collectTitle = isCollectStage and actCfg and actCfg.eventTitle and pg.getLocalizationText(actCfg.eventTitle) or nil
	local collectDesc = isCollectStage and actCfg and actCfg.eventDesc and pg.getLocalizationText(actCfg.eventDesc) or nil

	self:setEventTitle(self.eventTitleUContainer, eventTimeCfg and eventTimeCfg.tabEndDayTime, collectTitle, nil, nil, collectDesc)
	self.rootUComponent:TryChangePage("Stage", isCollectStage and 1 or 0)

	if isCollectStage then
		local collectScore = actData.collectSocre or 0

		ClientTextUtils.setText(self.curProgress, collectScore)
		ClientTextUtils.setText(self.collectCount, collectScore)
		ClientTextUtils.setText(self.txtCollected, pg.getGameString("PRISMANA_GIFTS_COLLECTED"))
		ClientTextUtils.setText(self.txtViewCollection, pg.getGameString("PRISMANA_GIFTS_VIEW_COLLECTION"))
		self.listRewardUList:SetList(self:buildCollectRewardList())
	else
		self.btnGetUComponent:TryChangePage("Btn", self:getBtnGetState())
		self.cardUComponent:TryChangePage("Status", self:getCardStatus())
		self:refreshSelectedPet()
	end

	self:refreshRedDotState()
	self:refreshVideoFirstFrame()
	self:refreshVideoReward()
end

function GrowGiftComponent:refreshSelectedPet()
	local rewardPetId = self:getSelectedRewardPetId()

	if rewardPetId == 0 then
		if self.imgPetIcon then
			self.imgPetIcon.url = ""
		end

		ClientTextUtils.setText(self.txtPetName, "")

		if self.imgFormIcon then
			self.imgFormIcon.url = ""
		end

		ClientTextUtils.setText(self.txtForm, "")

		return
	end

	local petCfg = PetPrototypeData[rewardPetId]

	if self.imgPetIcon then
		local petIcon = petCfg and petCfg.iconName and LuaUIUtils.getPetIcon(petCfg.iconName, LuaUIUtils.PET_ICON) or ""

		self.imgPetIcon.url = petIcon
	end

	ClientTextUtils.setText(self.txtPetName, petCfg and pg.getLocalizationText(petCfg.name) or "")

	if self.imgFormIcon then
		self.imgFormIcon.url = PetResearchUtils.getPetFormIconSmall(rewardPetId)
	end

	ClientTextUtils.setText(self.txtForm, LuaUIUtils.getPetFormName(rewardPetId))
end

function GrowGiftComponent:onExitPage()
	self:clearVideoPositionTimer()

	self.videoDefaultPositioned = false

	self:clearVideoPreview()
	EventContainerComponent.onExitPage(self)
end

function GrowGiftComponent:onEnterPlayEvent()
	EventContainerComponent.onEnterPlayEvent(self)
	self:refreshVideoList()
	self:refreshVideoFirstFrame()
end

function GrowGiftComponent:onShow()
	self.videoPreviewHidden = false

	self:refreshVideoFirstFrame()
end

function GrowGiftComponent:onHide()
	self:clearVideoPositionTimer()

	self.videoPreviewHidden = true

	self:clearVideoPreview()
end

function GrowGiftComponent:onDestroy()
	self:clearVideoPositionTimer()
	self:clearVideoPreview()

	self.videoItems = nil

	EventContainerComponent.onDestroy(self)
end

function GrowGiftComponent:initVideos()
	self.videoDefaultPositioned = false
	self.videoItems = {}
	self.videos = self.model:getGrowthGiftVideoList()

	function self.videoList.luaRenderItem(button, index, data)
		local ref = button:GetComponent("ObjectReference")
		local imgIcon = ref:GetRefValue("imgIcon")
		local color = imgIcon.color

		imgIcon.color = Color(color.r, color.g, color.b, 0)

		local videoPlayer = ref:GetRefValue("videoPlayer")
		local pVideoPlayer = ref:GetRefValue("pVideoPlayer")

		self.videoItems[button] = {
			index = index,
			player = videoPlayer,
			pVideoPlayer = pVideoPlayer
		}

		function button.luaClick()
			self:openCurrentVideo()
		end

		self:refreshVideoFirstFrame()
	end

	function self.videoPageList.luaRenderItem(button, index, data)
		button.isSelected = index == self.videoList.selectedIndex
	end

	function self.videoList.luaSelectedChanged()
		self.videoPageList:RefreshList()
		self:refreshVideoFirstFrame()
		self:refreshVideoReward()
	end

	function self.videoLeftButton.luaClick()
		self:switchVideo(self.videoList.selectedIndex - 1)
	end

	function self.videoRightButton.luaClick()
		self:switchVideo(self.videoList.selectedIndex + 1)
	end
end

function GrowGiftComponent:clearVideoPositionTimer()
	if not self.videoPositionTimer then
		return
	end

	self:killFrameTimer(self.videoPositionTimer)

	self.videoPositionTimer = nil
end

function GrowGiftComponent:switchVideo(index)
	self:clearVideoPositionTimer()

	if #self.videos == 0 then
		return
	end

	index = index % #self.videos

	self.videoList:StopScroll()
	self.videoList:GoToIndex(index, true)
	self.videoList:RefreshList()
	self.videoList:SelectItem(index)
end

function GrowGiftComponent:getDefaultVideoIndex()
	local firstNotWatchedIndex

	for i, data in ipairs(self.videos) do
		local state = self:getVideoRewardState(data.videoId)

		if state == ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM then
			return i - 1
		end

		if state == ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED and firstNotWatchedIndex == nil then
			firstNotWatchedIndex = i - 1
		end
	end

	return firstNotWatchedIndex or 0
end

function GrowGiftComponent:refreshVideoList()
	local selectedIndex = math.max(self.videoList.selectedIndex, 0)
	local needDefaultPosition = not self.videoDefaultPositioned

	if needDefaultPosition then
		selectedIndex = self:getDefaultVideoIndex()
	end

	self.videoList:SetList(self.videos)
	self.videoPageList:SetList(self.videos)
	self.videoLeftButton:SetActive(#self.videos > 1)
	self.videoRightButton:SetActive(#self.videos > 1)

	if #self.videos > 0 then
		self.videoDefaultPositioned = true

		self:switchVideo(selectedIndex)

		if needDefaultPosition then
			self.videoPositionTimer = self:startFrameTimer(function()
				self.videoPositionTimer = nil

				if self.isDestroyed or self.videoPreviewHidden or self.enterStage ~= EventContainerComponent.EnterStage.Visible then
					return
				end

				self:switchVideo(selectedIndex)
				self:refreshVideoFirstFrame()
			end, 2)
		end
	end

	self:refreshVideoReward()
end

function GrowGiftComponent:getCurrentVideoData()
	return self.videos and self.videos[self.videoList.selectedIndex + 1]
end

function GrowGiftComponent:getVideoRewardState(videoId)
	local actData = self:getActData()
	local videoStates = actData and actData.growthGiftVideoState

	return videoStates and videoStates[videoId] or ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED
end

function GrowGiftComponent:refreshVideoReward()
	local data = self:getCurrentVideoData()
	local cfg = EventGrowthGiftData[self.eventPhase]
	local rewardId = data and cfg and cfg.viewReward and cfg.viewReward[data.videoId]

	self.videoRewardButton:SetActive(rewardId ~= nil and rewardId > 0)

	if not rewardId or rewardId <= 0 then
		return
	end

	local eventId = self.eventId
	local treePath = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ITEM, eventId, data.videoId)
	local style = ClientActivityUtils.getGrowthGiftVideoRedDotStyle(eventId, data.videoId)

	pg.global.setRedDot(treePath, self.videoRewardButton, style ~= RedDotConst.RedDotStyle.NONE, style)

	local state = self:getVideoRewardState(data.videoId)
	local canClaim = state == ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM
	local claimed = state == ClientConst.GROWTH_GIFT_VIDEO_STATE.CLAIMED

	self.videoRewardButton:TryChangePage("State", claimed and 1 or 0)

	self.videoRewardButton.interactable = true

	if claimed then
		ClientTextUtils.setText(self.videoRewardDisabledText, pg.getGameString("GROW_GITF_VIDIEO_REWARD_CLAIMED"))
	else
		local textKey = canClaim and "GROW_GITF_VIDIEO_REWARD_READY_TO_CLAIM" or "GROW_GITF_VIDIEO_REWARD_NOT_WATCHED"

		ClientTextUtils.setText(self.videoRewardButton.title, pg.getGameString(textKey))
	end
end

function GrowGiftComponent:openCurrentVideo()
	local data = self:getCurrentVideoData()

	if data then
		self:playIntroductionVideo(data)
	end
end

function GrowGiftComponent:setVideoPlayerVisible(videoPlayer, visible)
	if not videoPlayer then
		return
	end

	local color = videoPlayer.color

	videoPlayer.color = Color(color.r, color.g, color.b, visible and 1 or 0)
end

function GrowGiftComponent:clearVideoLoadTimer()
	if self.videoPreviewLoadTimer then
		self:killTimer(self.videoPreviewLoadTimer)

		self.videoPreviewLoadTimer = nil
	end
end

function GrowGiftComponent:loadVideoFirstFrame(videoPlayer, videoUrl, pVideoPlayer)
	self:clearVideoLoadTimer()
	self:setVideoPlayerVisible(videoPlayer, false)

	self.videoRequestSerial = (self.videoRequestSerial or 0) + 1

	local requestSerial = self.videoRequestSerial

	self.videoPreviewRequestSerial = requestSerial
	videoPlayer.autoPlay = false
	videoPlayer.videoLoop = false

	function videoPlayer.luaVideoPrepared()
		if self.isDestroyed or self.videoPreviewRequestSerial ~= requestSerial then
			return
		end

		if pVideoPlayer then
			pVideoPlayer:SetVolume(0)
		end

		videoPlayer:PlayVideo()
	end

	function videoPlayer.luaVideoFirstFrameReady()
		if self.isDestroyed or self.videoPreviewRequestSerial ~= requestSerial then
			return
		end

		self:clearVideoLoadTimer()

		videoPlayer.luaVideoPrepared = nil
		videoPlayer.luaVideoFirstFrameReady = nil
		self.videoFirstFrameTimer = self:startFrameTimer(function()
			if self.isDestroyed or self.videoPreviewRequestSerial ~= requestSerial then
				return
			end

			self.videoFirstFrameTimer = nil

			videoPlayer:PauseVideo()
			self:setVideoPlayerVisible(videoPlayer, true)
		end, 2)
	end

	self.videoPreviewLoadTimer = self:startTimer(function()
		if self.isDestroyed or self.videoPreviewRequestSerial ~= requestSerial then
			return
		end

		self.videoPreviewLoadTimer = nil

		self:clearVideoPreview()
	end, GrowGiftComponent.VIDEO_PREVIEW_LOAD_TIMEOUT)

	videoPlayer:SetVideoUrlWithCallback(videoUrl, nil, function()
		if self.isDestroyed or self.videoPreviewRequestSerial ~= requestSerial then
			return
		end

		self:clearVideoPreview()
	end)
end

function GrowGiftComponent:clearVideoPreview()
	self.videoPreviewRequestSerial = nil

	self:clearVideoLoadTimer()

	if self.videoFirstFrameTimer then
		self:killFrameTimer(self.videoFirstFrameTimer)

		self.videoFirstFrameTimer = nil
	end

	local videoPlayer = self.videoPreviewPlayer

	self.videoPreviewPlayer = nil

	if videoPlayer then
		videoPlayer.luaVideoPrepared = nil
		videoPlayer.luaVideoFirstFrameReady = nil

		self:setVideoPlayerVisible(videoPlayer, false)

		videoPlayer.url = ""
	end
end

function GrowGiftComponent:refreshVideoFirstFrame()
	local actData = self:getActData()

	if self.isDestroyed or self.enterStage ~= EventContainerComponent.EnterStage.Visible or self.videoPreviewHidden or not actData or actData.receivedPetFlag ~= 1 then
		self:clearVideoPreview()

		return
	end

	local selectedIndex = self.videoList.selectedIndex
	local selectedData = self:getCurrentVideoData()
	local player, pVideoPlayer
	local buttons = self.videoList:GetAllChildrenButtons()

	for i = 0, buttons.Length - 1 do
		local button = buttons[i]
		local videoItem = self.videoItems and self.videoItems[button]

		if videoItem and videoItem.index == selectedIndex and button.gameObject.activeInHierarchy then
			player = videoItem.player
			pVideoPlayer = videoItem.pVideoPlayer

			break
		end
	end

	local videoUrl = selectedData and self.model:getGrowthGiftVideoUrl(selectedData.video)

	if player and player == self.videoPreviewPlayer and videoUrl == player.url then
		return
	end

	self:clearVideoPreview()

	if not player or string.isNilOrEmpty(videoUrl) then
		return
	end

	self.videoPreviewPlayer = player

	self:loadVideoFirstFrame(player, videoUrl, pVideoPlayer)
end

function GrowGiftComponent:playIntroductionVideo(data)
	local videoUrl = self.model:getGrowthGiftVideoUrl(data.video)

	if string.isNilOrEmpty(videoUrl) then
		return
	end

	if self.introductionVideoShowing then
		return
	end

	self.introductionVideoShowing = true

	local videos = {}

	for _, video in ipairs(self.videos) do
		videos[#videos + 1] = {
			videoId = video.videoId,
			videoName = video.videoName,
			url = self.model:getGrowthGiftVideoUrl(video.video)
		}
	end

	local info = {
		eventId = self.eventId,
		videoId = data.videoId,
		videos = videos
	}

	pg.global.ui:open(UIConst.UI_ID_GROW_GIFT_VIDEO, info, nil, function()
		self.introductionVideoShowing = false

		if self.isDestroyed then
			return
		end

		self.videoDefaultPositioned = false

		self:refreshVideoList()
		self:refreshVideoFirstFrame()
	end)
end

return GrowGiftComponent
