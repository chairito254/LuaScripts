-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrowthGiftVideo\\GrowthGiftVideoCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("GrowthGiftVideoCtrl")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local MessageName = require("Const.MessageName")
local NoticeDef = require("Common.NoticeDef")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local RedDotConst = require("Const.RedDotConst")
local GrowthGiftVideoCtrl = Class.LightClass("GrowthGiftVideoCtrl", UICtrl)

GrowthGiftVideoCtrl.VIDEO_WATCH_CHECK_INTERVAL = 0.1
GrowthGiftVideoCtrl.VIDEO_PROGRESS_TWEEN_DURATION = 0.5
GrowthGiftVideoCtrl.GROWTH_GIFT_VIDEO_LOAD_TIMEOUT = 10
GrowthGiftVideoCtrl.messages = {
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
		"refreshRewards",
		true
	}
}

function GrowthGiftVideoCtrl:onCreate(info)
	self.closed = false

	UICtrl.onCreate(self, info)

	self.watchRequests = {}
	self.rewardRequests = {}
	self.requestSerial = 0
end

function GrowthGiftVideoCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:finishVideoWatch()
	self.model:setContext(info)
	ClientTextUtils.setText(self.view.txtTitle, pg.getGameString("GROW_GITF_VIDIEO_TITLE"))
	ClientTextUtils.setText(self.view.btnGet.title, pg.getGameString("OBTAIN_REWARD"))
	self.view.tabList:SetList(self.model.videos)
end

function GrowthGiftVideoCtrl:addListener()
	function self.view.btnBack.luaClick()
		self:dismiss()
	end

	function self.view.btnGet.luaClick()
		self:claimReward()
	end

	function self.view.tabList.luaRenderItem(button, index, data)
		local ref = button:GetComponent("ObjectReference")
		local path = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ITEM, self.model.eventId, data.videoId)
		local style = ClientActivityUtils.getGrowthGiftVideoRedDotStyle(self.model.eventId, data.videoId)
		local claimed = self.model:getVideoState(data.videoId) == ClientConst.GROWTH_GIFT_VIDEO_STATE.CLAIMED

		ClientTextUtils.setText(ref:GetRefValue("txtNameUBaseText"), pg.getLocalizationText(data.videoName))

		button.isSelected = self.selectedIndex == index

		button:TryChangePage("State", claimed and 1 or 0)
		pg.global.setRedDot(path, button, style ~= RedDotConst.RedDotStyle.NONE, style)

		function button.luaClick()
			self:selectVideo(index)
		end
	end
end

function GrowthGiftVideoCtrl:onUISceneLoaded()
	UICtrl.onUISceneLoaded(self)
	self:hideSceneBackground()
end

function GrowthGiftVideoCtrl:hideSceneBackground()
	local scene = self.uiScene

	if not scene or not scene:isCreated() then
		return
	end

	local transform = scene.objectReference:GetRefValue("txtTransfom")

	if transform then
		if self.sceneBackgroundTransform ~= transform then
			self:restoreSceneBackground()

			self.sceneBackgroundTransform = transform
			self.sceneBackgroundActive = transform.gameObject.activeSelf
		end

		transform.gameObject:SetActiveEx(false)
	end
end

function GrowthGiftVideoCtrl:restoreSceneBackground()
	if not IsNil(self.sceneBackgroundTransform) then
		self.sceneBackgroundTransform.gameObject:SetActiveEx(self.sceneBackgroundActive)
	end

	self.sceneBackgroundTransform = nil
	self.sceneBackgroundActive = nil
end

function GrowthGiftVideoCtrl:tryDestroyUIScene()
	self:restoreSceneBackground()
	UICtrl.tryDestroyUIScene(self)
end

function GrowthGiftVideoCtrl:onShow()
	UICtrl.onShow(self)
	self:hideSceneBackground()

	self.visible = true
	self.selectedIndex = nil

	local index = 0

	for i, data in ipairs(self.model.videos) do
		if data.videoId == self.model.selectedVideoId then
			index = i - 1

			break
		end
	end

	self:selectVideo(index)
end

function GrowthGiftVideoCtrl:selectVideo(index)
	if self.selectedIndex == index then
		return
	end

	local data = self.model.videos[index + 1]

	if not data then
		return
	end

	self:finishVideoWatch()

	self.selectedIndex = index
	self.currentVideo = data
	self.videoFlowId = data.videoId
	self.model.selectedVideoId = data.videoId
	self.watchedTime = 0
	self.lastPosition = 0
	self.displaySeconds = nil
	self.watchConditionReached = false
	self.view.progress.value = 0

	self.view.tabList:SelectItem(index)
	ClientActivityUtils.markGrowthGiftVideoOpened(self.model.eventId, data.videoId)
	self:refreshRewards()
	self:startVideo(data.url)
end

function GrowthGiftVideoCtrl:refreshRewards()
	if self.closed or not self.visible or not self.currentVideo then
		return
	end

	local videoId = self.currentVideo.videoId
	local state = self.model:getVideoState(videoId)

	self.view.root:TryChangePage("State", state)

	if state == ClientConst.GROWTH_GIFT_VIDEO_STATE.CLAIMED then
		ClientTextUtils.setText(self.view.btnGotUSDFText, pg.getGameString("AREA_FINISHED"))
	end

	local claimPath = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_CLAIM, self.model.eventId)

	pg.global.setRedDot(claimPath, self.view.btnGet, state == ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM, RedDotConst.RedDotStyle.REWARD)

	self.view.btnGet.interactable = state == ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM and not self.rewardRequests[videoId]

	local rewardId = self.model:getRewardId(videoId)

	if rewardId and rewardId > 0 then
		LuaUIUtils.setRewardListByDropId(self.view.rewardList, rewardId, nil, state == ClientConst.GROWTH_GIFT_VIDEO_STATE.CLAIMED, false)
	else
		self.view.rewardList:SetList({})
	end

	self.view.tabList:RefreshList()
	self:refreshWatchText()
end

function GrowthGiftVideoCtrl:refreshWatchText()
	local requiredTime = self.model:getWatchTime(self.currentVideo.videoId)
	local seconds = math.ceil(math.max((requiredTime or 0) - self.watchedTime, 0))

	if self.displaySeconds == seconds then
		return
	end

	self.displaySeconds = seconds

	ClientTextUtils.setText(self.view.btnLockUSDFText, pg.getFormatText(pg.getGameString("GROW_GITF_VIDIEO_CONDITION"), seconds))
end

function GrowthGiftVideoCtrl:startVideo(url)
	if string.isNilOrEmpty(url) then
		return
	end

	local player = self.view.videoPlayer

	self.requestSerial = self.requestSerial + 1

	local serial = self.requestSerial

	self.activeRequest = serial

	self.view.root:TryChangePage("VideoPlayer", 0)

	player.videoLoop = true
	player.autoPlay = false

	function player.luaVideoPrepared()
		if self.activeRequest == serial then
			player:PlayVideo()
		end
	end

	function player.luaVideoFirstFrameReady()
		if self.activeRequest ~= serial then
			return
		end

		self:clearTimer("loadTimer")
		self.view.root:TryChangePage("VideoPlayer", 1)

		if not self.playTimer then
			self.playTimer = self:startTimer(function()
				self:updatePlayback()
			end, GrowthGiftVideoCtrl.VIDEO_WATCH_CHECK_INTERVAL, true)
		end
	end

	if player.url == url then
		player.url = ""
	end

	self.loadTimer = self:startTimer(function()
		if self.activeRequest == serial then
			self:stopVideo()
		end
	end, GrowthGiftVideoCtrl.GROWTH_GIFT_VIDEO_LOAD_TIMEOUT)

	player:SetVideoUrlWithCallback(url, nil, function()
		if self.activeRequest == serial then
			self:stopVideo()
		end
	end)
end

function GrowthGiftVideoCtrl:updatePlayback()
	local player = self.view.videoPlayer

	if not self.activeRequest or not player.firstFrameReady or not player.isPlaying or player.isPaused then
		return
	end

	local duration = player:GetVideoLength()

	if duration <= 0 then
		return
	end

	local progress = player.progress
	local position = progress * duration
	local elapsed = position - self.lastPosition

	if elapsed < 0 then
		self.view.progress:KillProcessAnim()

		self.view.progress.value = progress
		elapsed = duration - self.lastPosition + position
	elseif elapsed > 0 then
		self.view.progress:ProgressToValue(progress, nil, GrowthGiftVideoCtrl.VIDEO_PROGRESS_TWEEN_DURATION, 0, CS.DG.Tweening.Ease.Linear)
	end

	self.lastPosition = position
	self.watchedTime = self.watchedTime + elapsed

	self:refreshWatchText()

	local videoId = self.currentVideo.videoId
	local requiredTime = self.model:getWatchTime(videoId)

	if requiredTime and requiredTime <= self.watchedTime and not self.watchConditionReached then
		self.watchConditionReached = true

		self:reportWatched(videoId)
	end
end

function GrowthGiftVideoCtrl:reportWatched(videoId)
	if self.watchRequests[videoId] then
		return
	end

	if self.model:getVideoState(videoId) ~= ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED then
		return
	end

	self.watchRequests[videoId] = true

	local eventId = self.model.eventId
	local sent = pg.me:reqGrowthGiftWatchVideo(eventId, videoId, function(code)
		self.watchRequests[videoId] = nil

		if code ~= NoticeDef.SUCCESS then
			logger:error("GrowthGiftWatchVideo failed eventId=%s videoId=%s code=%s", tostring(eventId), tostring(videoId), tostring(code))
		end

		if self.closed then
			return
		end

		if code ~= NoticeDef.SUCCESS then
			pg.global.showBubbleMessageById(code)
		end

		self:refreshRewards()
	end)

	if not sent then
		self.watchRequests[videoId] = nil

		logger:error("GrowthGiftWatchVideo not sent eventId=%s videoId=%s", tostring(eventId), tostring(videoId))
	end
end

function GrowthGiftVideoCtrl:claimReward()
	if not self.currentVideo then
		return
	end

	local videoId = self.currentVideo.videoId

	if self.rewardRequests[videoId] or self.model:getVideoState(videoId) ~= ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM then
		return
	end

	self.rewardRequests[videoId] = true

	self:refreshRewards()

	local sent = pg.me:reqGrowthGiftReceiveVideoReward(self.model.eventId, videoId, function(code)
		self.rewardRequests[videoId] = nil

		if self.closed then
			return
		end

		if code ~= NoticeDef.SUCCESS then
			pg.global.showBubbleMessageById(code)
		end

		self:refreshRewards()
	end)

	if not sent then
		self.rewardRequests[videoId] = nil

		self:refreshRewards()
	end
end

function GrowthGiftVideoCtrl:clearTimer(key)
	if not self[key] then
		return
	end

	self:killTimer(self[key])

	self[key] = nil
end

function GrowthGiftVideoCtrl:stopVideo()
	if self.activeRequest then
		self:updatePlayback()
	end

	self.activeRequest = nil

	self:clearTimer("loadTimer")
	self:clearTimer("playTimer")
	self.view.progress:KillProcessAnim()

	local player = self.view.videoPlayer

	player.luaVideoPrepared = nil
	player.luaVideoFirstFrameReady = nil

	player:StopVideo()
	player:CloseVideo()
	self.view.root:TryChangePage("VideoPlayer", 2)
end

function GrowthGiftVideoCtrl:finishVideoWatch()
	self:stopVideo()

	if not self.videoFlowId then
		return
	end

	local videoId = self.videoFlowId

	self.videoFlowId = nil

	LuaUIUtils.sendCustomLog(Const.BILogName.VIDEO_FLOW, {
		type = videoId,
		duration = math.floor(self.watchedTime or 0)
	})
end

function GrowthGiftVideoCtrl:onHide()
	self:restoreSceneBackground()
	self:finishVideoWatch()

	self.visible = false

	UICtrl.onHide(self)
end

function GrowthGiftVideoCtrl:onDestroy()
	self:restoreSceneBackground()
	self:finishVideoWatch()

	self.closed = true

	UICtrl.onDestroy(self)
end

return GrowthGiftVideoCtrl
