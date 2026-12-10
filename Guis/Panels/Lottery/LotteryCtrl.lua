-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Lottery\\LotteryCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("LotteryCtrl")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local LotteryModel = require("Guis.Panels.Lottery.LotteryModel")
local LotteryMainComponent = require("Guis.Panels.Lottery.Component.LotteryMainComponent")
local LotteryRewardShowComponent = require("Guis.Panels.Lottery.Component.LotteryRewardShowComponent")
local AvatarPreviewComponent = require("Guis.Panels.CashShop.Component.AvatarPreviewComponent")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local CashShopRedDotUtils = require("Utils.CashShopRedDotUtils")
local LotteryUtils = require("Utils.LotteryUtils")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local ActivityPopConst = require("Const.ActivityPopConst")
local RechargeUtils = require("GameApp.Recharge.RechargeUtils")
local Utils = require("Common.Utils.Utils")
local PlayableConst = require("Common.Const.PlayableConst")
local NoticeDef = require("Common.NoticeDef")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local ClientConst = require("Const.ClientConst")
local CashShopConst = require("Const.CashShopConst")
local ClientUtils = require("Utils.ClientUtils")
local LotteryCtrl = Class.LightClass("LotteryCtrl", UICtrl)

LotteryCtrl.modelClz = LotteryModel
LotteryCtrl.SCENE_SWITCH_TIMEOUT = 10
LotteryCtrl.ENTRANCE_VIDEO_LOAD_TIMEOUT = 10
LotteryCtrl.messages = {
	[MessageName.CURRENCY_CHANGE] = {
		"onLotteryDataChanged",
		true
	},
	[MessageName.MONEY_COUNT_CHANGE] = {
		"onLotteryDataChanged",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onLotteryDataChanged",
		true
	},
	[MessageName.GACHA_SCHEDULE_CHANGED] = {
		"onGachaScheduleChanged",
		true
	}
}
LotteryCtrl.DRAW_REWARD_AUDIO = {
	TEN = "SFX_UI_Fashion_Get_award_ten",
	AVATAR = "SFX_UI_Fashion_Get_avatar",
	SINGLE = "SFX_UI_Fashion_Get_award"
}

function LotteryCtrl:checkOpenExtra(info)
	return LotteryUtils.isOpen(Utils.isTable(info) and info.drawId or nil)
end

function LotteryCtrl:open(info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
	local drawId = Utils.isTable(info) and info.drawId or nil
	local entryConfig = self.model:getEntryConfig(drawId)

	self._uiSceneRes = entryConfig and entryConfig.scene or nil
	self.uiConfig.bgm = entryConfig and entryConfig.bgm or nil

	UICtrl.open(self, info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
end

function LotteryCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.mainComponent = nil
	self._mainLoadSerial = 0
	self.rewardShowComponent = nil
	self._rewardShowLoadSerial = 0
	self._rewardShowLoading = false
	self._rewardShowPlayerSerial = 0
	self._rewardShowPreviewActive = false
	self._rewardShowPreviewReady = false
	self._rewardShowPreviewData = {}
	self._rewardShowShowingFurniture = false
	self._suitModelSerial = 0
	self._drawRequestToken = 0
	self._claimTimesRewardRequestToken = 0
	self._drawResultSerial = 0
	self._skinRewardQueue = nil
	self._skinRewardIndex = 0
	self._drawRequestPending = false
	self._drawFlowActive = false
	self._drawStartedDuringEntranceTimeline = false
	self._drawReplacedSuitPreview = false
	self._drawItemPurchasePending = false
	self._drawItemPurchaseToken = 0
	self._claimTimesRewardRequestPending = false
	self._usePlayerMirror = false
	self._usePlayerMakeup = false
	self._suitMakeupCustomData = nil
	self._interactionShowingPet = false
	self._restoreSuitPreviewAfterInteractionHide = false
	self._entranceTimelineWaitingForPlayer = false
	self._restoreUIAfterEntranceTimeline = false
	self._allUIHidden = false
	self._skipEntranceTimeline = false
	self._sceneBlackScreenVisible = false
	self.avatarComponent = AvatarPreviewComponent.new(self, self.view.transform, {
		presetKey = pg.game.avatar:getPresetKey(pg.me),
		sceneType = UISceneConst.LOTTERY_SCENE
	})
end

function LotteryCtrl:addListener()
	if self.view.btnShowALLUI then
		function self.view.btnShowALLUI.luaClick()
			self:showAllUI()
		end
	end

	if self.view.btnBackUButton then
		function self.view.btnBackUButton.luaClick()
			self:onBackButtonClick()
		end
	end

	if self.view.btnInfoUButton then
		function self.view.btnInfoUButton.luaClick()
			self:openRuleDesc()
		end
	end
end

function LotteryCtrl:onBackButtonClick()
	if self._allUIHidden then
		self:showAllUI()

		return
	end

	if self.mainComponent and self.mainComponent:closeRewardContainer() then
		return
	end

	if self._rewardShowVisible or self._uiPreviewVisible then
		self:gotoGacha()

		return
	end

	self:dismiss()
end

function LotteryCtrl:closePanel()
	self:onBackButtonClick()
end

function LotteryCtrl:gotoGacha()
	self:setAllUIHidden(false)
	self:leaveRewardShowAppearancePreview()
	self:openMainUI()

	if self.mainComponent then
		self.mainComponent:setUIHidden(false)
	end
end

function LotteryCtrl:setAllUIHidden(hidden)
	self._allUIHidden = hidden == true

	self.view:setAllUIHidden(self._allUIHidden)
end

function LotteryCtrl:showAllUI()
	self:stopEntranceVideo()
	self:setAllUIHidden(false)

	if self.mainComponent then
		self.mainComponent:setUIHidden(false)
	end
end

function LotteryCtrl:setRewardShowVisible(rewardShowVisible)
	self._rewardShowVisible = rewardShowVisible == true

	self:refreshBackButtonText()
end

function LotteryCtrl:setUIPreviewVisible(visible)
	self._uiPreviewVisible = visible == true

	self:refreshBackButtonText()
end

function LotteryCtrl:refreshBackButtonText()
	local text

	if self._rewardShowVisible then
		text = pg.getGameString("LOTTERY_BACK_GACHA")
	else
		local poolName = self._entryConfig and self._entryConfig.name

		text = poolName and poolName ~= 0 and pg.getLocalizationText(poolName) or pg.getGameString("LOTTERY_BACK")
	end

	ClientTextUtils.setText(self.view.txtBack, text)
end

function LotteryCtrl:onDestroy()
	self._commercialPopSource = nil
	self._entranceTimelineWaitingForPlayer = false

	self:finishSceneSwitch()
	self:stopEntranceVideo()
	self:setSceneBlackScreenVisible(false)
	self:leaveRewardShowAppearancePreview(false)

	if self.uiScene and self.uiScene.setEntranceTimelineReadyCallback then
		self.uiScene:setEntranceTimelineReadyCallback(nil)
	end

	if self.uiScene and self.uiScene.setEntranceTimelineEndCallback then
		self.uiScene:setEntranceTimelineEndCallback(nil)
	end

	if self.uiScene and self.uiScene.isEntranceTimelinePending and self.uiScene:isEntranceTimelinePending() then
		self.uiScene:stopEntranceTimeline()
	end

	self._mainLoadSerial = (self._mainLoadSerial or 0) + 1
	self._rewardShowLoadSerial = (self._rewardShowLoadSerial or 0) + 1
	self._rewardShowLoading = false
	self._rewardShowPlayerSerial = (self._rewardShowPlayerSerial or 0) + 1
	self._rewardShowPreviewActive = false
	self._rewardShowPreviewReady = false
	self._rewardShowPreviewData = nil
	self._rewardShowShowingFurniture = false
	self._suitModelSerial = (self._suitModelSerial or 0) + 1
	self._drawRequestToken = (self._drawRequestToken or 0) + 1
	self._claimTimesRewardRequestToken = (self._claimTimesRewardRequestToken or 0) + 1
	self._drawResultSerial = (self._drawResultSerial or 0) + 1
	self._drawRequestPending = false
	self._drawFlowActive = false
	self._drawStartedDuringEntranceTimeline = false
	self._drawReplacedSuitPreview = false
	self._drawItemPurchasePending = false
	self._drawItemPurchaseToken = (self._drawItemPurchaseToken or 0) + 1
	self._claimTimesRewardRequestPending = false

	self:stopInteractionPreview(false)
	UICtrl.onDestroy(self)

	self.mainComponent = nil
	self.rewardShowComponent = nil
	self.avatarComponent = nil
	self._suitDisplayInfo = nil
	self._suitMakeupCustomData = nil
	self._entryConfig = nil
	self._openInfo = nil
	self._skinRewardQueue = nil
	self._pendingDrawItems = nil
	self._pendingDrawCount = nil
end

function LotteryCtrl:onOpen(info)
	self._commercialPopSource = nil

	UICtrl.onOpen(self, info)
	self:stopEntranceVideo()
	self:setAllUIHidden(false)

	local drawId = Utils.isTable(info) and info.drawId or nil
	local entryConfig = self.model:getEntryConfig(drawId)

	if not entryConfig then
		self:dismiss()

		return
	end

	self._drawId = tonumber(drawId)

	self:bindCommercialPopSource(info)

	self._entryConfig = entryConfig

	self.view:setMaskColor(entryConfig.bannerMask)

	self._openInfo = Utils.isTable(info) and info or {
		drawId = self._drawId
	}
	self._skipEntranceTimeline = pg.global.prefsCacheUtils:getBool(ClientConst.PrefKey.LotterySkipEntranceTimeline, false, ClientConst.CACHE_TYPE_FLAG.USER)
	self._openInfo.skipEntranceTimeline = self._skipEntranceTimeline
	self._usePlayerMirror = false
	self._entranceTimelineWaitingForPlayer = false
	self._usePlayerMakeup = false
	self._suitMakeupCustomData = nil
	self._suitDisplayInfo = nil
	self._suitPreviewKey = nil
	self._suitPreviewLoaded = false
	self._mainContainerName = self.model:getMainContainerName(entryConfig)
	self._rewardContainerName = self.model:getRewardContainerName(entryConfig)
	self.uiConfig.bgm = entryConfig.bgm

	self.adapter:refreshUIBgm()

	if self.uiScene and self.uiScene.setEntranceTimeline then
		if self.model:getEntranceVideoUrl(entryConfig) then
			self.uiScene:setEntranceTimeline(nil)
		else
			self.uiScene:setEntranceTimeline(entryConfig.sceneTimeLine, entryConfig.sceneTimeLineVideo)
		end

		if self.uiScene.setEntranceTimelineReadyCallback then
			local scene, poolId = self.uiScene, self._drawId

			self.uiScene:setEntranceTimelineReadyCallback(function(start)
				self:setSceneBlackScreenVisible(false, nil, nil, nil, function()
					if self.uiScene == scene and self._drawId == poolId then
						start()
					end
				end)
			end)
		end

		if self.uiScene.setEntranceTimelineEndCallback then
			self.uiScene:setEntranceTimelineEndCallback(function()
				self:onEntranceTimelineEnd()
			end)
		end
	end

	self:playEntranceTimeline()
	self:setRewardShowVisible(false)

	local hasDesc = entryConfig.desc ~= nil and entryConfig.desc ~= 0

	self.view.btnInfoUButton:SetActive(hasDesc)
	self:refreshCurrency()

	if not self:openMainUI() then
		logger:error("抽奖入口主界面容器打开失败, drawId=%s, mainUI=%s", tostring(drawId), tostring(self._mainContainerName))
		self:dismiss()

		return
	end

	self:loadMainComponent()
end

function LotteryCtrl:loadMainComponent()
	if self.mainComponent then
		self:refreshMainComponent(true)

		return
	end

	local mainContainer = self.view[self._mainContainerName]

	if not mainContainer then
		logger:error("抽奖主界面容器不存在, drawId=%s, mainUI=%s", tostring(self._drawId), tostring(self._mainContainerName))
		self:dismiss()

		return
	end

	self._mainLoadSerial = (self._mainLoadSerial or 0) + 1

	local loadSerial = self._mainLoadSerial

	mainContainer:LoadDefaultUrlManually(function(content)
		if loadSerial ~= self._mainLoadSerial or not self._entryConfig then
			return
		end

		local contentWidget = content or mainContainer.content
		local contentTransform = contentWidget and contentWidget.transform or nil
		local objectReference = contentTransform and contentTransform:GetComponent("ObjectReference") or nil

		if not contentTransform or not objectReference then
			logger:error("抽奖主界面资源缺少 ObjectReference, drawId=%s, mainUI=%s", tostring(self._drawId), tostring(self._mainContainerName))
			self:dismiss()

			return
		end

		self.mainComponent = LotteryMainComponent.new(self, contentTransform)

		self:refreshMainComponent(true)
	end)
end

function LotteryCtrl:openMainUI()
	if not self._entryConfig then
		return false
	end

	local opened = self.view:openMainContainer(self._mainContainerName, self._rewardContainerName)

	if opened then
		self:setRewardShowVisible(false)
	end

	return opened
end

function LotteryCtrl:openRewardUI()
	if not self._entryConfig then
		return false
	end

	if self._rewardShowVisible then
		return true
	end

	if self._sceneSwitchRequest then
		self._sceneSwitchRequest.openRewardPreview = true

		return true
	end

	local opened = self.view:openRewardContainer(self._mainContainerName, self._rewardContainerName)

	if opened then
		self:setRewardShowVisible(true)
		self:prepareRewardShowPlayer()
		self:loadRewardShowComponent()
	end

	return opened
end

function LotteryCtrl:prepareRewardShowPlayer()
	if not self.avatarComponent or not self.uiScene then
		return
	end

	self:stopInteractionPreview(false)

	if self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end

	self._rewardShowPreviewActive = true
	self._rewardShowPreviewReady = false

	self.uiScene:setPreviewAnimationKey(PlayableConst.Idle)

	self._rewardShowPlayerSerial = (self._rewardShowPlayerSerial or 0) + 1

	local playerSerial = self._rewardShowPlayerSerial

	self._suitModelSerial = (self._suitModelSerial or 0) + 1
	self._interactionShowingPet = false
	self._suitPreviewLoaded = false

	self.uiScene:setAvatarReady(false)
	self.avatarComponent:showPlayer(nil, function()
		if playerSerial ~= self._rewardShowPlayerSerial or not self._rewardShowPreviewActive or not self.avatarComponent or not self.uiScene then
			return
		end

		self._rewardShowPreviewReady = true

		self:applyRewardShowPreview()
		self.uiScene:setAvatarReady(true)
	end)
end

function LotteryCtrl:updateRewardShowPreview(previewData)
	self._rewardShowPreviewData = Utils.isTable(previewData) and previewData or {}

	self:applyRewardShowPreview()
end

function LotteryCtrl:applyRewardShowPreview()
	if not self._rewardShowPreviewActive or not self._rewardShowPreviewReady or not self.avatarComponent then
		return
	end

	local previewData = self._rewardShowPreviewData or {}
	local furnitureItemId = tonumber(previewData.furnitureItemId)

	if furnitureItemId then
		if self.uiScene and self.uiScene.setRewardShowFootprintPreview then
			self.uiScene:setRewardShowFootprintPreview(false)
		end

		self._rewardShowShowingFurniture = true

		if self.uiScene and self.uiScene.blendCameraToFurniture then
			self.uiScene:blendCameraToFurniture(self.model:getFurnitureCameraPose(self._entryConfig), self._entryConfig and self._entryConfig.blend_duration or nil)
		end

		return
	end

	if self._rewardShowShowingFurniture then
		self._rewardShowShowingFurniture = false

		if self.uiScene and self.uiScene.blendFurnitureCameraToDefault then
			self.uiScene:blendFurnitureCameraToDefault()
		end
	end

	if self.avatarComponent.applyRewardShowPreview then
		self.avatarComponent:applyRewardShowPreview(previewData.appearanceIds, previewData.makeupIds)
	end

	if self.uiScene and self.uiScene.setRewardShowFootprintPreview then
		self.uiScene:setRewardShowFootprintPreview(previewData.showFootprint == true)
	end
end

function LotteryCtrl:restoreSuitPreviewAfterRewardShow()
	if self._rewardShowPreviewActive or not self.avatarComponent then
		return
	end

	self._usePlayerMirror = true

	self:showSuitPreview()
end

function LotteryCtrl:leaveRewardShowAppearancePreview(restoreSuitPreview)
	if not self._rewardShowPreviewActive and not self._rewardShowShowingFurniture then
		return
	end

	self._rewardShowPreviewActive = false
	self._rewardShowPreviewReady = false
	self._rewardShowShowingFurniture = false
	self._rewardShowPlayerSerial = (self._rewardShowPlayerSerial or 0) + 1

	if self.uiScene then
		self.uiScene:setPreviewAnimationKey(self._suitDisplayInfo and self._suitDisplayInfo.shopAction or nil)
	end

	if self.uiScene and self.uiScene.setRewardShowFootprintPreview then
		self.uiScene:setRewardShowFootprintPreview(false)
	end

	local restoreSuitAfterCameraBlend = restoreSuitPreview ~= false
	local cameraBlending = false

	if self.uiScene and self.uiScene.blendFurnitureCameraToDefault then
		cameraBlending = self.uiScene:blendFurnitureCameraToDefault(function()
			if self._rewardShowPreviewActive or not restoreSuitAfterCameraBlend or not self.uiScene then
				return
			end

			self:restoreSuitPreviewAfterRewardShow()
		end)
	end

	if self.avatarComponent then
		self.avatarComponent:finishRewardShowPreview()
	end

	if restoreSuitAfterCameraBlend and not cameraBlending then
		self:restoreSuitPreviewAfterRewardShow()
	end
end

function LotteryCtrl:openLotteryShop(commodityId)
	if not self._drawId or not self._entryConfig then
		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY_SHOP, {
		drawId = self._drawId,
		commodityId = commodityId
	})
end

function LotteryCtrl:openRewardShare()
	if not self._drawId or not self._entryConfig then
		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY_REWARD_SHARE, {
		drawId = self._drawId,
		shareCallback = function(shareInfo)
			self:onShareSuccess(shareInfo)
		end
	})
end

function LotteryCtrl:onShareSuccess(shareInfo)
	if not self._drawId or not self._openInfo then
		return
	end

	local curCanShareCount = self.model:getCurCanShareCount(self._drawId)

	if Utils.isTable(shareInfo) then
		shareInfo.curCanShareCount = curCanShareCount
	end

	self:refreshMainComponent()

	local shareCallback = self._openInfo.shareReward

	if type(shareCallback) == "function" then
		shareCallback(shareInfo)
	end
end

function LotteryCtrl:openHistory()
	if not self._drawId then
		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY_HISTORY, {
		drawId = self._drawId
	})
end

function LotteryCtrl:openLotteryReward(drawItems, skipAnimation, drawCount)
	if not drawItems then
		logger:error("抽奖成功但未返回奖励数据, drawId=%s", tostring(self._drawId))
		self:finishDrawPreview()

		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY_REWARD, {
		drawId = self._drawId,
		drawItems = drawItems,
		drawCount = tonumber(drawCount) or 1,
		costInfo = self.model:getDrawCostInfo(self._entryConfig, drawCount, self._drawId),
		skipAnimation = skipAnimation == true,
		giftShareCount = self.model:getGiftShareCount(self._openInfo),
		shareCallback = self._openInfo and self._openInfo.shareReward or nil,
		drawAgainCallback = function(nextDrawCount, nextSkipAnimation)
			self:requestDraw(nextDrawCount, nextSkipAnimation)
		end
	}, nil, function()
		self:finishDrawPreview()
	end)
end

function LotteryCtrl:finishDrawPreview()
	local shouldReloadSuitPreview = self._drawReplacedSuitPreview == true
	local shouldRestoreAnimation = self._drawStartedDuringEntranceTimeline == true

	self._drawReplacedSuitPreview = false
	self._drawStartedDuringEntranceTimeline = false
	self._drawFlowActive = false

	if shouldReloadSuitPreview then
		self._suitPreviewKey = nil
		self._usePlayerMirror = false

		self:showSuitPreview()

		return
	end

	if shouldRestoreAnimation then
		self:restoreSuitPreviewAnimation()
	end
end

function LotteryCtrl:openSkinResult(drawResultSerial, skinReward)
	if drawResultSerial ~= self._drawResultSerial or not skinReward then
		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui:open(UIConst.UI_ID_LOTTERY_RESULT, {
		drawId = self._drawId,
		itemId = skinReward.itemId,
		drawItem = skinReward.drawItem,
		poolConfig = skinReward.poolConfig
	}, nil, function()
		self:onSkinResultClosed(drawResultSerial)
	end)
end

function LotteryCtrl:showSkinResult(drawResultSerial, skinReward)
	if drawResultSerial ~= self._drawResultSerial or not skinReward then
		return
	end

	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline(true)
	end

	self._suitPreviewLoaded = false
	self._suitModelSerial = (self._suitModelSerial or 0) + 1

	local modelSerial = self._suitModelSerial

	if not self.avatarComponent then
		self:openSkinResult(drawResultSerial, skinReward)

		return
	end

	self._drawReplacedSuitPreview = true

	self.avatarComponent:showPlayerWithPreview(skinReward.itemId, nil, function()
		if drawResultSerial ~= self._drawResultSerial or modelSerial ~= self._suitModelSerial then
			return
		end

		if self.uiScene and self.uiScene.setResultPreviewTransform then
			self.uiScene:setResultPreviewTransform(skinReward.transform)
		end

		self:openSkinResult(drawResultSerial, skinReward)
	end)
end

function LotteryCtrl:showNextSkinResult(drawResultSerial)
	if drawResultSerial ~= self._drawResultSerial then
		return
	end

	self._skinRewardIndex = (self._skinRewardIndex or 0) + 1

	local skinReward = self._skinRewardQueue and self._skinRewardQueue[self._skinRewardIndex] or nil

	if skinReward then
		self:showSkinResult(drawResultSerial, skinReward)

		return
	end

	local drawItems = self._pendingDrawItems
	local skipAnimation = self._pendingDrawSkipAnimation == true
	local drawCount = self._pendingDrawCount

	self._skinRewardQueue = nil
	self._skinRewardIndex = 0
	self._pendingDrawItems = nil
	self._pendingDrawSkipAnimation = nil
	self._pendingDrawCount = nil

	self:openLotteryReward(drawItems, skipAnimation, drawCount)
end

function LotteryCtrl:onSkinResultClosed(drawResultSerial)
	if drawResultSerial ~= self._drawResultSerial then
		return
	end

	self:showNextSkinResult(drawResultSerial)
end

function LotteryCtrl:loadRewardShowComponent()
	if self.rewardShowComponent then
		self:refreshRewardShowComponent()

		return
	end

	if self._rewardShowLoading then
		return
	end

	local rewardContainer = self.view[self._rewardContainerName]

	if not rewardContainer then
		logger:error("抽奖奖励预览容器不存在, drawId=%s, rewardUI=%s", tostring(self._drawId), tostring(self._rewardContainerName))

		return
	end

	self._rewardShowLoadSerial = (self._rewardShowLoadSerial or 0) + 1

	local loadSerial = self._rewardShowLoadSerial

	self._rewardShowLoading = true

	rewardContainer:LoadDefaultUrlManually(function(content)
		if loadSerial ~= self._rewardShowLoadSerial or not self._entryConfig then
			return
		end

		self._rewardShowLoading = false

		local contentWidget = content or rewardContainer.content
		local contentTransform = contentWidget and contentWidget.transform or nil

		if not contentTransform then
			logger:error("抽奖奖励预览资源加载失败, drawId=%s, rewardUI=%s", tostring(self._drawId), tostring(self._rewardContainerName))

			return
		end

		self.rewardShowComponent = LotteryRewardShowComponent.new(self, contentTransform)

		self:refreshRewardShowComponent()
	end)
end

function LotteryCtrl:refreshRewardShowComponent()
	if not self.rewardShowComponent or not self._entryConfig or not self._drawId then
		return
	end

	self.rewardShowComponent:setInfo(self.model:buildRewardShowViewData(self._drawId, self._entryConfig))
end

function LotteryCtrl:refreshMainComponent(refreshPreview, sceneSwitched)
	if not self.mainComponent or not self._entryConfig or not self._drawId then
		return
	end

	local viewData = self.model:buildMainViewData(self._drawId, self._entryConfig, self._openInfo, self.uiScene and self.uiScene.resId)

	self.mainComponent:setInfo(viewData)

	if refreshPreview == true then
		self:refreshSuitPreview(viewData.suitDisplayInfo, sceneSwitched)
	end
end

function LotteryCtrl:refreshSuitPreview(suitDisplayInfo, sceneSwitched)
	if not self.avatarComponent or not self.uiScene then
		return
	end

	self._suitDisplayInfo = suitDisplayInfo

	if self.uiScene.setPreviewAnimationKey then
		self.uiScene:setPreviewAnimationKey(self._rewardShowPreviewActive and PlayableConst.Idle or Utils.isTable(suitDisplayInfo) and suitDisplayInfo.shopAction or nil)
	end

	local suitItemId = Utils.isTable(suitDisplayInfo) and suitDisplayInfo.suitItemId or nil
	local templatePresetKey = Utils.isTable(suitDisplayInfo) and suitDisplayInfo.templatePresetKey or nil
	local previewKey = tostring(suitItemId) .. ":" .. tostring(templatePresetKey)

	if self._suitPreviewKey == previewKey then
		return
	end

	self._suitPreviewKey = previewKey

	if sceneSwitched and self._suitPreviewLoaded and not self._rewardShowPreviewActive and not self._usePlayerMirror and not self._usePlayerMakeup and not self._interactionShowingPet and suitItemId and self.avatarComponent:tryEquipCurrentTemplateSuit(templatePresetKey, suitItemId, suitDisplayInfo.shopAction) then
		return
	end

	self._usePlayerMirror = false
	self._usePlayerMakeup = false
	self._suitMakeupCustomData = nil

	if self.mainComponent and self.mainComponent.setMakeupSelected then
		self.mainComponent:setMakeupSelected(false)
	end

	self:showSuitPreview()
end

function LotteryCtrl:showSuitPreview(onLoaded, restoreIdle)
	local suitDisplayInfo = self._suitDisplayInfo
	local avatarComponent = self.avatarComponent

	if not Utils.isTable(suitDisplayInfo) or not avatarComponent or not self.uiScene then
		return false
	end

	self._suitModelSerial = (self._suitModelSerial or 0) + 1

	local modelSerial = self._suitModelSerial

	self._interactionShowingPet = false

	local suitItemId = suitDisplayInfo.suitItemId
	local previewAnimation

	if restoreIdle ~= true then
		previewAnimation = suitDisplayInfo.shopAction
	end

	if not suitItemId then
		avatarComponent:hideAllEntities()

		self._suitPreviewLoaded = true

		self.uiScene:setAvatarReady(true)

		if onLoaded then
			onLoaded()
		end

		return true
	end

	if self._suitPreviewLoaded then
		self.uiScene:stopEntranceTimeline()
	end

	self._suitPreviewLoaded = false

	self.uiScene:setAvatarReady(false)

	if self._usePlayerMirror or not suitDisplayInfo.templatePresetKey then
		avatarComponent:showPlayerWithPreview(suitItemId, previewAnimation, function()
			self:onSuitPreviewLoaded(modelSerial, onLoaded, restoreIdle)
		end)

		return true
	end

	avatarComponent:showTemplateAvatar(suitDisplayInfo.templatePresetKey, previewAnimation, function()
		if modelSerial ~= self._suitModelSerial or not self.avatarComponent then
			return
		end

		self.avatarComponent:templateEquip(suitItemId)
		self:onSuitPreviewLoaded(modelSerial, onLoaded, restoreIdle)
	end)

	return true
end

function LotteryCtrl:onSuitPreviewLoaded(modelSerial, onLoaded, restoreIdle)
	if modelSerial ~= self._suitModelSerial or not self.uiScene then
		return
	end

	self._suitPreviewLoaded = true

	self.uiScene:setAvatarReady(true)

	if restoreIdle == true and self.uiScene.playIdleAnimation then
		self.uiScene:playIdleAnimation(self.uiScene:getCurEntity(), 0)
	end

	if self._usePlayerMirror then
		self:restorePlayerMirrorMakeup()
	elseif self.avatarComponent then
		self._suitMakeupCustomData = self.avatarComponent:getCurrentMakeupCustomData()
		self._usePlayerMakeup = false

		if self.mainComponent and self.mainComponent.setMakeupSelected then
			self.mainComponent:setMakeupSelected(false)
		end
	end

	if onLoaded then
		onLoaded()
	end
end

function LotteryCtrl:restorePlayerMirrorMakeup()
	if not self.avatarComponent or self._rewardShowPreviewActive then
		return
	end

	if self._usePlayerMakeup then
		self.avatarComponent:applyPlayerMakeup()

		return
	end

	if self._suitMakeupCustomData then
		self.avatarComponent:applyMakeupCustomData(self._suitMakeupCustomData)
	end
end

function LotteryCtrl:restoreSuitPreviewAnimation()
	if not self._suitPreviewLoaded or self._interactionShowingPet or not self.uiScene or not self.uiScene.restorePreviewAnimation then
		return
	end

	self.uiScene:restorePreviewAnimation()
end

function LotteryCtrl:switchMakeup()
	if not Utils.isTable(self._suitDisplayInfo) or self._suitDisplayInfo.canSwitchMakeup ~= true or not self.avatarComponent or not self._suitMakeupCustomData or not self._suitPreviewLoaded then
		return
	end

	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end

	local usePlayerMakeup = not self._usePlayerMakeup
	local applied

	if usePlayerMakeup then
		applied = self.avatarComponent:applyPlayerMakeup()
	else
		applied = self.avatarComponent:applyMakeupCustomData(self._suitMakeupCustomData)
	end

	if not applied then
		return
	end

	self._usePlayerMakeup = usePlayerMakeup

	if self.mainComponent and self.mainComponent.setMakeupSelected then
		self.mainComponent:setMakeupSelected(usePlayerMakeup)
	end
end

function LotteryCtrl:onLotteryDataChanged()
	self:refreshCurrency()
	self:refreshMainComponent()
end

function LotteryCtrl:onGachaScheduleChanged()
	if not self:checkUIOpen() or self:checkUIClosing() then
		return
	end

	if self.mainComponent then
		self.mainComponent:refreshSchedule(self._drawId)
	end

	if self.rewardShowComponent then
		self.rewardShowComponent:refreshSchedule(self._drawId)
	end
end

function LotteryCtrl:checkDrawScheduleOpen()
	if LotteryUtils.isOpen(self._drawId) then
		return true
	end

	ClientUtils.showBubbleMessage(NoticeDef.GACHA_NOT_OPEN)

	return false
end

function LotteryCtrl:refreshCurrency()
	if not self.view or not self.view.listCurrencyUList or not self._entryConfig then
		return
	end

	LuaUIUtils.setTopCurrencyItemList(self.view.listCurrencyUList, nil, self.model:getCurrencyList(self._entryConfig), {
		hideAddButton = true
	})
end

function LotteryCtrl:setSkipEntranceTimeline(skipEntranceTimeline)
	if not self._openInfo then
		return
	end

	self._skipEntranceTimeline = skipEntranceTimeline == true
	self._openInfo.skipEntranceTimeline = self._skipEntranceTimeline

	pg.global.prefsCacheUtils:setBoolImmediately(ClientConst.PrefKey.LotterySkipEntranceTimeline, self._skipEntranceTimeline, ClientConst.CACHE_TYPE_FLAG.USER)

	if self.mainComponent then
		self.mainComponent:setSkipEntranceTimeline(self._skipEntranceTimeline)
	end

	if self._skipEntranceTimeline then
		self:skipEntranceTimeline()
	end
end

function LotteryCtrl:isSkipEntranceTimelineEnabled()
	return self._skipEntranceTimeline == true
end

function LotteryCtrl:requestFreeDraw()
	if not pg.me or not self._drawId or self._drawRequestPending or self._drawItemPurchasePending then
		return
	end

	if not LotteryUtils.hasFreeDraw(self._drawId) then
		self:refreshMainComponent()

		return
	end

	self:sendDrawRequest(1)
end

function LotteryCtrl:requestDraw(drawCount, skipAnimation)
	drawCount = tonumber(drawCount)

	if not pg.me or not self._drawId or not drawCount or self._drawRequestPending or self._drawItemPurchasePending then
		return
	end

	if not self:checkDrawScheduleOpen() then
		return
	end

	drawCount = math.max(1, math.floor(drawCount))

	local costInfo = self.model:getDrawCostInfo(self._entryConfig, drawCount, self._drawId)
	local costItemId = tonumber(costInfo.itemId)
	local consumeNum = math.max(1, math.floor(tonumber(costInfo.consumeNum) or 1))

	if costItemId and costItemId > 0 then
		local ownNum = ClientUtils.getItemCountById(costItemId) or 0

		if ownNum < consumeNum then
			self:openMissingDrawItemBuyConfirm(drawCount, skipAnimation, costItemId, consumeNum - ownNum)

			return
		end
	end

	self:sendDrawRequest(drawCount, skipAnimation)
end

function LotteryCtrl:openMissingDrawItemBuyConfirm(drawCount, skipAnimation, costItemId, missingCount)
	if not self:checkDrawScheduleOpen() then
		return
	end

	local commodityId = self.model:getDrawItemCommodityId(self._entryConfig)
	local commodityConfig = commodityId and ClientCashShopUtils.getCommodityData(commodityId) or nil

	missingCount = math.max(1, math.floor(tonumber(missingCount) or 1))

	if not commodityConfig then
		logger:error("抽奖道具快捷购买商品配置不存在, drawId=%s, commodityId=%s", tostring(self._drawId), tostring(commodityId))
		ClientUtils.showBubbleMessage(NoticeDef.SHOP_CONFIG_PARAM_ERROR)

		return
	end

	local costs, errorCode = ClientCashShopUtils.getCommodityCostList(commodityId, missingCount)

	if not costs then
		ClientCashShopUtils.showCommodityPriceCalcError(errorCode)

		return
	end

	local primaryCost = costs[1]
	local summaryCost = primaryCost and {
		primaryCost.itemId,
		primaryCost.totalPrice
	} or nil
	local costIcon = summaryCost and LuaUIUtils.getItemShowText(summaryCost[1]) or ""
	local desc = pg.getFormatText(pg.getGameString("SHOP_BUY_SELF"), costIcon, summaryCost and (summaryCost[2] or 0) or 0)

	self:stopInteractionPreview(true)
	ClientCashShopUtils.openBuyCommonUseConfirm(commodityId, missingCount, desc, function()
		self:confirmMissingDrawItemPurchase(commodityId, missingCount, drawCount, skipAnimation, costItemId)
	end, summaryCost, nil, nil, nil, {
		hideCurrencyAddButton = true
	})
end

function LotteryCtrl:confirmMissingDrawItemPurchase(commodityId, buyCount, drawCount, skipAnimation, costItemId)
	if not pg.me or not self._drawId or self._drawItemPurchasePending or not self:checkUIOpen() or self:checkUIClosing() then
		return
	end

	if not self:checkDrawScheduleOpen() then
		return
	end

	local commodityConfig = ClientCashShopUtils.getCommodityData(commodityId)
	local costs, errorCode = ClientCashShopUtils.getCommodityCostList(commodityId, buyCount)

	if not commodityConfig or not costs then
		ClientCashShopUtils.showCommodityPriceCalcError(errorCode)

		return
	end

	local notEnoughCost

	for _, cost in ipairs(costs) do
		local currencyId = tonumber(cost.itemId)
		local needCount = tonumber(cost.totalPrice) or 0
		local ownNum = currencyId and (ClientUtils.getItemCountById(currencyId) or 0) or 0

		if ownNum < needCount then
			notEnoughCost = cost

			break
		end
	end

	if not notEnoughCost then
		self:purchaseMissingDrawItems(commodityId, buyCount, drawCount, skipAnimation)

		return
	end

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_QUICK_PAYMENT) then
		return
	end

	RechargeUtils.openQuickPay({
		itemId = tonumber(commodityConfig.itemId) or costItemId,
		itemNum = (tonumber(commodityConfig.num) or 1) * buyCount,
		needCount = tonumber(notEnoughCost.totalPrice) or 0,
		currencyID = tonumber(notEnoughCost.itemId),
		categoryType = CashShopConst.CategoryType.ITEM,
		gotoRechargeCallBack = function()
			if self:checkUIOpen() and not self:checkUIClosing() then
				self:dismiss()
			end
		end,
		buyCallBack = function()
			self:openMissingDrawItemBuyConfirm(drawCount, skipAnimation, costItemId, buyCount)
		end
	})
end

function LotteryCtrl:purchaseMissingDrawItems(commodityId, buyCount, drawCount, skipAnimation)
	if not pg.me or not self._drawId or self._drawItemPurchasePending or not self:checkUIOpen() or self:checkUIClosing() then
		return
	end

	if not self:checkDrawScheduleOpen() then
		return
	end

	self._drawItemPurchaseToken = (self._drawItemPurchaseToken or 0) + 1

	local purchaseToken = self._drawItemPurchaseToken
	local requestDrawId = self._drawId

	self._drawItemPurchasePending = true

	ClientCashShopUtils.requestBuyItem(commodityId, buyCount, nil, function(noticeId)
		if purchaseToken == self._drawItemPurchaseToken then
			self._drawItemPurchasePending = false
		end

		if purchaseToken ~= self._drawItemPurchaseToken or requestDrawId ~= self._drawId or not self:checkUIOpen() or self:checkUIClosing() then
			return
		end

		if noticeId ~= NoticeDef.SUCCESS then
			if noticeId then
				ClientUtils.showBubbleMessage(noticeId)
			end

			return
		end

		self:refreshCurrency()
		self:refreshMainComponent()
		self:sendDrawRequest(drawCount, skipAnimation)
	end)
end

function LotteryCtrl:bindCommercialPopSource(info)
	self._commercialPopSource = nil

	local source = Utils.isTable(info) and info.commercialPopSource or nil

	if Utils.isTable(info) then
		info.commercialPopSource = nil
	end

	if not Utils.isTable(source) or source.claimed or source.Type ~= 2 or not pg.me or source.playerUid ~= pg.me.uid or not self._drawId or tonumber(source.moduleId) ~= self._drawId then
		return
	end

	source.claimed = true
	self._commercialPopSource = source
end

function LotteryCtrl:reportCommercialPopDraw(source, drawId, drawCount)
	if not source or source ~= self._commercialPopSource or not pg.me or source.playerUid ~= pg.me.uid or tonumber(source.moduleId) ~= drawId then
		return
	end

	self._commercialPopSource = nil

	ActivityPopUtils.reportCommercialPop(ActivityPopConst.CommercialLogEvent.JumpSuccess, source, drawId, drawCount)
end

function LotteryCtrl:sendDrawRequest(drawCount, skipAnimation)
	if not self:checkDrawScheduleOpen() then
		return
	end

	self._drawRequestToken = self._drawRequestToken + 1

	local requestToken = self._drawRequestToken
	local requestDrawId = self._drawId
	local commercialPopSource = self._commercialPopSource

	self._drawStartedDuringEntranceTimeline = self.uiScene and self.uiScene.isEntranceTimelinePlaying and self.uiScene:isEntranceTimelinePlaying() == true or false
	self._drawReplacedSuitPreview = false
	self._drawRequestPending = true

	pg.me:serverMsg("RPC_CS_GachaDraw", requestDrawId, drawCount, function(noticeId, drawItems)
		if requestToken == self._drawRequestToken then
			self._drawRequestPending = false
		end

		if noticeId == NoticeDef.SUCCESS then
			CashShopRedDotUtils.refreshLotteryRedDots(requestDrawId)
		end

		if requestToken ~= self._drawRequestToken or requestDrawId ~= self._drawId or not self:checkUIOpen() or self:checkUIClosing() then
			return
		end

		if noticeId ~= NoticeDef.SUCCESS then
			self._drawStartedDuringEntranceTimeline = false

			if noticeId then
				pg.global.showBubbleMessageById(noticeId)
			end

			return
		end

		self:reportCommercialPopDraw(commercialPopSource, requestDrawId, drawCount)
		self:onDrawResult(drawItems, skipAnimation, drawCount)
	end)
end

function LotteryCtrl:onDrawResult(drawItems, skipAnimation, drawCount)
	self._drawFlowActive = true
	self._lastDrawItems = drawItems
	self._lastDrawSkipAnimation = skipAnimation == true

	self:playDrawResultAudio(drawItems, drawCount)
	self:refreshCurrency()
	self:refreshMainComponent()

	self._drawResultSerial = (self._drawResultSerial or 0) + 1
	self._skinRewardQueue = nil
	self._skinRewardIndex = 0
	self._pendingDrawItems = nil
	self._pendingDrawSkipAnimation = nil
	self._pendingDrawCount = nil

	self:openLotteryReward(drawItems, self._lastDrawSkipAnimation, drawCount)
end

function LotteryCtrl:playDrawResultAudio(drawItems, drawCount)
	local audioEvent = tonumber(drawCount) == 10 and LotteryCtrl.DRAW_REWARD_AUDIO.TEN or LotteryCtrl.DRAW_REWARD_AUDIO.SINGLE

	pg.game.audio:playEvent(audioEvent)

	local skinRewards = self.model:getSkinDrawItems(drawItems)

	if #skinRewards > 0 then
		pg.game.audio:playEvent(LotteryCtrl.DRAW_REWARD_AUDIO.AVATAR)
	end
end

function LotteryCtrl:claimTimesReward(rewardIndex)
	rewardIndex = tonumber(rewardIndex)

	if not pg.me or not self._drawId or not rewardIndex or self._claimTimesRewardRequestPending then
		return
	end

	self:stopInteractionPreview(true)

	self._claimTimesRewardRequestToken = self._claimTimesRewardRequestToken + 1

	local requestToken = self._claimTimesRewardRequestToken
	local requestDrawId = self._drawId

	self._claimTimesRewardRequestPending = true

	pg.me:serverMsg("RPC_CS_GachaClaimTimesReward", requestDrawId, rewardIndex, function(noticeId)
		if requestToken == self._claimTimesRewardRequestToken then
			self._claimTimesRewardRequestPending = false
		end

		if noticeId == NoticeDef.SUCCESS then
			CashShopRedDotUtils.refreshLotteryRedDots(requestDrawId)
		end

		if requestToken ~= self._claimTimesRewardRequestToken or requestDrawId ~= self._drawId or not self:checkUIOpen() or self:checkUIClosing() then
			return
		end

		if noticeId ~= NoticeDef.SUCCESS then
			if noticeId then
				pg.global.showBubbleMessageById(noticeId)
			end

			return
		end

		self:refreshMainComponent()
	end)
end

function LotteryCtrl:toggleDisplayScene()
	local entry = self._entryConfig
	local scene = self.uiScene

	if not LotteryUtils.canSwitchDisplay(entry) or not scene or not scene.enable or self._sceneSwitchRequest or self._rewardShowVisible or self._allUIHidden or self._drawFlowActive or self._entranceTimelineWaitingForPlayer or scene:isEntranceTimelinePlaying() then
		return
	end

	local target = scene.resId == entry.changeScene and entry.scene or entry.changeScene

	if string.isNilOrEmpty(target) or target == scene.resId then
		return
	end

	local request = {}

	self._sceneSwitchRequest = request

	self:setSceneBlackScreenVisible(true, target)

	request.timer = self:startTimer(function()
		if self._sceneSwitchRequest == request then
			request.timer = nil

			logger:error("抽奖切换场景加载超时, res=%s", tostring(target))
			self:completeDisplaySceneSwitch(request, false)
		end
	end, self.SCENE_SWITCH_TIMEOUT)

	scene:switchSceneResource(target, request, function(success)
		self:completeDisplaySceneSwitch(request, success)
	end)
end

function LotteryCtrl:completeDisplaySceneSwitch(request, success)
	if self._sceneSwitchRequest ~= request then
		return
	end

	self:finishSceneSwitch()

	if success and Utils.isPositiveInteger(self._entryConfig.changeSuit) then
		self:refreshMainComponent(true, true)
	end

	if request.openRewardPreview then
		self:openRewardUI()
	end
end

function LotteryCtrl:finishSceneSwitch()
	local request = self._sceneSwitchRequest

	if not request then
		return
	end

	self._sceneSwitchRequest = nil
	request.cancelled = true

	if request.timer then
		self:killTimer(request.timer)
	end

	if request.loadId then
		pg.global.resMgr:TryCancelGOLoadAsyncTask(request.loadId)
	end

	self:setSceneBlackScreenVisible(false)

	if self.mainComponent then
		self.mainComponent:refreshSceneSwitchButton()
	end
end

function LotteryCtrl:playAvatarVideo()
	local videoUrl = self.model:getAvatarVideoUrl(self._entryConfig)

	if videoUrl then
		self:playEntranceTimeline(true, videoUrl)
	end
end

function LotteryCtrl:playEntranceTimeline(ignoreSkipSetting, overrideVideoUrl)
	if self._entranceTimelineWaitingForPlayer or self._sceneSwitchRequest then
		return
	end

	local wasShowingPet = self:stopInteractionPreview(false)

	if wasShowingPet then
		local request = {}

		self._entranceTimelineWaitingForPlayer = request

		local restoreStarted = self:showSuitPreview(function()
			if self._entranceTimelineWaitingForPlayer ~= request then
				return
			end

			self._entranceTimelineWaitingForPlayer = false

			self:playEntranceTimeline(ignoreSkipSetting, overrideVideoUrl)
		end, true)

		if restoreStarted then
			return
		end

		self._entranceTimelineWaitingForPlayer = false

		return
	end

	if self._skipEntranceTimeline and ignoreSkipSetting ~= true then
		self:skipEntranceTimeline()

		return
	end

	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end

	local videoUrl = overrideVideoUrl or self.model:getEntranceVideoUrl(self._entryConfig)

	if videoUrl then
		self:playEntranceVideo(videoUrl)

		return
	end

	local played = false

	if self.uiScene and self.uiScene:hasEntranceTimeline() then
		self:setSceneBlackScreenVisible(true, nil, nil, ignoreSkipSetting ~= true)

		played = self.uiScene:playEntranceTimeline() == true
	end

	self._restoreUIAfterEntranceTimeline = played == true

	self:setAllUIHidden(played)

	if not played then
		self:setSceneBlackScreenVisible(false)
		self:onEntranceTimelineEnd()

		return
	end
end

function LotteryCtrl:isCurrentEntranceVideoRequest(requestSerial)
	return self.view ~= nil and self._activeEntranceVideoSerial == requestSerial
end

function LotteryCtrl:clearEntranceVideoLoadTimer()
	if self._entranceVideoLoadTimer then
		self:killTimer(self._entranceVideoLoadTimer)

		self._entranceVideoLoadTimer = nil
	end
end

function LotteryCtrl:stopEntranceVideo()
	local wasPlaying = self._activeEntranceVideoSerial ~= nil

	self._activeEntranceVideoSerial = nil

	self:clearEntranceVideoLoadTimer()

	if not self.view then
		return
	end

	if NotNil(self.view.videoBtnClose) then
		self.view.videoBtnClose.luaClick = nil
	end

	local videoPlayer = self.view.videoPlayerUVideoPlayerX

	if NotNil(videoPlayer) then
		videoPlayer.luaVideoPrepared = nil
		videoPlayer.luaVideoFirstFrameReady = nil
		videoPlayer.luaLoopEnd = nil

		self.view:setEntranceVideoVisible(false)
		videoPlayer:StopVideo()
		videoPlayer:CloseVideo()
	end

	self.view:setEntranceVideoActive(false)

	if wasPlaying then
		self:setSceneBlackScreenVisible(false)
		self:setAllUIHidden(false)
	end
end

function LotteryCtrl:onEntranceVideoLoadFailed(requestSerial)
	if not self:isCurrentEntranceVideoRequest(requestSerial) then
		return
	end

	logger:error("抽奖入场视频加载失败, drawId=%s", tostring(self._drawId))
	self:stopEntranceVideo()
end

function LotteryCtrl:startEntranceVideoLoadTimer(requestSerial)
	self:clearEntranceVideoLoadTimer()

	self._entranceVideoLoadTimer = self:startTimer(function()
		if not self:isCurrentEntranceVideoRequest(requestSerial) then
			return
		end

		self._entranceVideoLoadTimer = nil

		self:onEntranceVideoLoadFailed(requestSerial)
	end, self.ENTRANCE_VIDEO_LOAD_TIMEOUT)
end

function LotteryCtrl:playEntranceVideo(videoUrl)
	self:stopEntranceVideo()

	self._restoreUIAfterEntranceTimeline = false

	local container = self.view.videoUContainer

	if IsNil(container) then
		logger:error("抽奖入场视频容器缺失, drawId=%s", tostring(self._drawId))
		self:setSceneBlackScreenVisible(false)
		self:setAllUIHidden(false)

		return
	end

	self._entranceVideoSerial = (self._entranceVideoSerial or 0) + 1

	local requestSerial = self._entranceVideoSerial

	self._activeEntranceVideoSerial = requestSerial

	self:setAllUIHidden(true)
	self:setSceneBlackScreenVisible(true)
	self.view:setEntranceVideoActive(true)
	self:startEntranceVideoLoadTimer(requestSerial)
	container:LoadDefaultUrlManually(function(content)
		if not self:isCurrentEntranceVideoRequest(requestSerial) then
			return
		end

		if not self.view:bindEntranceVideoPlayer(content) then
			self:onEntranceVideoLoadFailed(requestSerial)

			return
		end

		if NotNil(self.view.videoBtnClose) then
			function self.view.videoBtnClose.luaClick()
				if self:isCurrentEntranceVideoRequest(requestSerial) then
					self:stopEntranceVideo()
				end
			end
		end

		local videoPlayer = self.view.videoPlayerUVideoPlayerX
		local playRequested, firstFrameReady = false, false

		self.view:setEntranceVideoVisible(false)
		videoPlayer.gameObject:SetActiveEx(true)

		videoPlayer.autoPlay = false
		videoPlayer.videoLoop = false

		function videoPlayer.luaVideoPrepared()
			if not self:isCurrentEntranceVideoRequest(requestSerial) then
				return
			end

			videoPlayer.luaVideoPrepared = nil

			self:clearEntranceVideoLoadTimer()
			self:setSceneBlackScreenVisible(false, nil, function()
				if not self:isCurrentEntranceVideoRequest(requestSerial) then
					return
				end

				playRequested = true

				if firstFrameReady then
					self.view:setEntranceVideoVisible(true)
				else
					self:startEntranceVideoLoadTimer(requestSerial)
				end

				videoPlayer:PlayVideo()
			end)
		end

		function videoPlayer.luaVideoFirstFrameReady()
			if not self:isCurrentEntranceVideoRequest(requestSerial) then
				return
			end

			firstFrameReady = true

			if not playRequested then
				return
			end

			self:clearEntranceVideoLoadTimer()
			self.view:setEntranceVideoVisible(true)
		end

		function videoPlayer.luaLoopEnd()
			if self:isCurrentEntranceVideoRequest(requestSerial) then
				self:stopEntranceVideo()
			end
		end

		if videoPlayer.url == videoUrl then
			videoPlayer.url = ""
		end

		videoPlayer:SetVideoUrlWithCallback(videoUrl, nil, function()
			self:onEntranceVideoLoadFailed(requestSerial)
		end)
	end)
end

function LotteryCtrl:skipEntranceTimeline()
	self:stopEntranceVideo()

	self._entranceTimelineWaitingForPlayer = false
	self._restoreUIAfterEntranceTimeline = false

	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end

	self:setSceneBlackScreenVisible(false)
	self:setAllUIHidden(false)
end

function LotteryCtrl:onEntranceTimelineEnd()
	self:setSceneBlackScreenVisible(false)

	if not self._restoreUIAfterEntranceTimeline then
		return
	end

	self._restoreUIAfterEntranceTimeline = false

	self:setAllUIHidden(false)
end

function LotteryCtrl:setSceneBlackScreenVisible(visible, sceneRes, onHidden, showImmediately, onHideStarted)
	visible = visible == true

	if self._sceneBlackScreenVisible == visible and not onHidden and not onHideStarted then
		return
	end

	self._sceneBlackScreenVisible = visible

	if self.view and self.view.setSceneBlackScreenVisible then
		local displaySceneRes = sceneRes or self.uiScene and self.uiScene.resId or self._entryConfig and self._entryConfig.scene

		self.view:setSceneBlackScreenVisible(visible, self._entryConfig and self._entryConfig.loadingUI, displaySceneRes, onHidden, showImmediately, onHideStarted)
	end
end

function LotteryCtrl:clearInteractionPreview(resetSelection)
	if self.mainComponent and self.mainComponent.clearInteractionPreview then
		self.mainComponent:clearInteractionPreview(resetSelection)
	elseif self.avatarComponent and self.avatarComponent.clearSuitPowerPreviewState then
		self.avatarComponent:clearSuitPowerPreviewState()
	end
end

function LotteryCtrl:stopInteractionPreview(restoreSuitPreview)
	local wasShowingPet = self._interactionShowingPet == true

	self:clearInteractionPreview(true)

	self._interactionShowingPet = false

	if wasShowingPet and restoreSuitPreview ~= false then
		self:showSuitPreview()
	end

	return wasShowingPet
end

function LotteryCtrl:isInteractionShowingPet()
	return self._interactionShowingPet == true
end

function LotteryCtrl:stopInteractionEntranceTimeline()
	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end
end

function LotteryCtrl:showInteractionPlayer(onLoaded)
	return self:showSuitPreview(onLoaded)
end

function LotteryCtrl:showInteractionPet(petTemplateId, onLoaded)
	if not self.avatarComponent or not self.uiScene or not petTemplateId then
		return false
	end

	if self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end

	self._suitModelSerial = (self._suitModelSerial or 0) + 1

	local modelSerial = self._suitModelSerial

	self._suitPreviewLoaded = false

	self.uiScene:setAvatarReady(false)

	local entity = self.avatarComponent:showPetByModelingId(petTemplateId, nil, nil, nil, nil, function()
		if modelSerial ~= self._suitModelSerial or not self.avatarComponent or not self.uiScene then
			return
		end

		self._suitPreviewLoaded = true

		self.uiScene:setAvatarReady(true)

		if onLoaded then
			onLoaded()
		end
	end)

	self._interactionShowingPet = entity ~= nil

	return self._interactionShowingPet
end

function LotteryCtrl:openRuleDesc()
	if not self._entryConfig or not self._entryConfig.desc then
		return
	end

	self:stopInteractionPreview(true)
	pg.global.ui.tips:openEventRuleDesc(pg.getLocalizationText(self._entryConfig.desc))
end

function LotteryCtrl:onShow()
	self:refreshMainComponent(false)

	if self._restoreSuitPreviewAfterInteractionHide then
		self._restoreSuitPreviewAfterInteractionHide = false

		self:showSuitPreview()
	end
end

function LotteryCtrl:onHide()
	self._commercialPopSource = nil

	self:finishSceneSwitch()
	self:stopEntranceVideo()

	self._entranceTimelineWaitingForPlayer = false
	self._drawRequestToken = self._drawRequestToken + 1
	self._claimTimesRewardRequestToken = self._claimTimesRewardRequestToken + 1
	self._drawRequestPending = false
	self._claimTimesRewardRequestPending = false
	self._restoreSuitPreviewAfterInteractionHide = self:stopInteractionPreview(false)
	self._suitPreviewKey = nil

	if self.uiScene and self.uiScene.stopEntranceTimeline then
		self.uiScene:stopEntranceTimeline()
	end
end

function LotteryCtrl:onVisibleChange(visible)
	UICtrl.onVisibleChange(self, visible)

	if not visible then
		self:finishSceneSwitch()
		self:stopEntranceVideo()

		self._entranceTimelineWaitingForPlayer = false

		if self.uiScene and self.uiScene.isEntranceTimelinePending and self.uiScene:isEntranceTimelinePending() then
			self.uiScene:stopEntranceTimeline()
		end
	end

	if visible and self.mainComponent and self._entryConfig then
		self.mainComponent:refreshSceneSwitchButton()
		self.mainComponent:refreshBannerList(self.model:getBannerList(self._entryConfig, self._drawId))
	end

	if not self.uiScene or not self.avatarComponent then
		return
	end

	if visible then
		self.avatarComponent:registerGesture()

		if not self._drawFlowActive then
			self:restoreSuitPreviewAnimation()
		end
	elseif self.avatarComponent then
		self.avatarComponent:unRegisterGesture()
	end
end

return LotteryCtrl
