-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsCollection\\GrabEggsCollectionCtrl.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local GrabEggsCollectionCtrl = Class.LightClass("GrabEggsCollectionCtrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local ItemConst = require("Common.Const.ItemConst")
local ItemUtils = require("Common.Utils.ItemUtils")
local RedDotConst = require("Const.RedDotConst")
local TimerManager = require("Core.Timer.TimerManager")
local GrabEggCollectionConst = require("Const.GrabEggCollectionConst")
local GrabEggsCollectionRedDotUtils = require("Utils.GrabEggsCollectionRedDotUtils")
local logger = require("Core.Log.LoggerManager").getLogger("GrabEggsCollectionCtrl")
local BaseCollectionRewardComponent = require("Guis.Panels.GrabEggsCollection.Component.BaseCollectionRewardComponent")
local CollectionDetailComponent = require("Guis.Panels.GrabEggsCollection.Component.CollectionDetailComponent")
local CollectionGamepadComponent = require("Guis.Panels.GrabEggsCollection.Component.CollectionGamepadComponent")
local CollectionModelComponent = require("Guis.Panels.GrabEggsCollection.Component.CollectionModelComponent")
local PopUpComponent = require("Guis.Panels.GrabEggsCollection.Component.PopUpComponent")
local POP_UP_MODE_REPLACE = "replace"
local SEASON_BEGIN_SHOWN_SEASON_KEY = "grabEgg.collection.shownSeason"
local PageEnum = {
	BaseMode = 0,
	SeasonMode = 1
}
local PAGE_MAX = PageEnum.SeasonMode
local PageTxtMap = {
	[PageEnum.BaseMode] = "",
	[PageEnum.SeasonMode] = ""
}
local StageEnum = {
	CollectionDetail = 1,
	Normal = 0
}

GrabEggsCollectionCtrl.messages = {}

function GrabEggsCollectionCtrl:initUIScene(sceneParams)
	self.currentSeasonId = GrabEggCollectionConst.DEFAULT_SEASON_ID

	local config = GrabEggCollectionConst.SEASONS[self.currentSeasonId]

	self._uiSceneName = config.sceneName
	self._uiSceneRes = config.sceneResId
	self.uiScene = pg.game.uiScene:getScene(config.sceneName) or pg.game.uiScene:getUISceneInst(config.sceneName, config.sceneResId, sceneParams and sceneParams.additionRes, sceneParams and sceneParams.paramsTable, GrabEggCollectionConst.SCENE_CLASS)

	if self.uiConfig.hairLayerCount then
		self.uiScene:setHairLayerCount(self.uiConfig.hairLayerCount)
	end

	if self.uiConfig.mobileHighQuality then
		self.uiScene:setMobileHighQuality(true)
	end

	self.uiScene:bindUICtrlKey(self.module)
end

function GrabEggsCollectionCtrl:getSeasonConfig()
	return self.model:getSeasonConfig(self.currentSeasonId)
end

function GrabEggsCollectionCtrl:getCaseId()
	return self:getSeasonConfig().caseId
end

function GrabEggsCollectionCtrl:createCollectionSceneComponents()
	if not self.uiScene then
		return
	end

	self.modelComponent = CollectionModelComponent.new(self.uiScene, self)

	self.modelComponent:init()

	self.collectionGamepadComponent = CollectionGamepadComponent.new(self.view.transform, self, self.modelComponent)

	self.collectionGamepadComponent:init()
end

function GrabEggsCollectionCtrl:destroyCollectionSceneComponents()
	if self.collectionGamepadComponent then
		self.collectionGamepadComponent:destroy()

		self.collectionGamepadComponent = nil
	end

	if self.modelComponent then
		self.modelComponent:destroy()

		self.modelComponent = nil
	end
end

function GrabEggsCollectionCtrl:clearPendingSeasonScene()
	local scene = self.pendingSeasonScene

	self.pendingSeasonScene = nil

	if scene and not scene.expire then
		scene:removeUICtrlKey(self.module)
		pg.game.uiScene:switchOutScene(scene.name, false, nil, self.module)
	end
end

function GrabEggsCollectionCtrl:tryDestroyUIScene()
	self:clearSeasonTransition()
	self:clearPendingSeasonScene()
	self:destroyCollectionSceneComponents()
	UICtrl.tryDestroyUIScene(self)
end

function GrabEggsCollectionCtrl:refreshCollectionInteraction()
	if self.modelComponent then
		self.modelComponent:setInteractionEnabled(self:checkUIVisible() and not self:checkUIClosing() and not self.pendingSeasonScene and not self.seasonTransitionRequest and not self.seasonBeginPopupOpen and not self.collectionTipsRequest and self.currentStage == StageEnum.Normal and (not self.popUpComponent or not self.popUpComponent:isVisible()))
	end
end

function GrabEggsCollectionCtrl:switchSeason(seasonId)
	local config = self.model:getSeasonConfig(seasonId)

	if not config or seasonId == self.currentSeasonId or self.pendingSeasonScene or self.seasonTransitionRequest or self.seasonBeginPopupOpen or self.collectionTipsRequest or self.currentStage ~= StageEnum.Normal or self.popUpComponent:isVisible() then
		return
	end

	local request = {
		widget = self.view.widget,
		inputEnabled = self.view.widget.enableInputActon
	}

	self.seasonTransitionRequest = request
	request.widget.enableInputActon = false

	self:refreshCollectionInteraction()
	pg.global.ui:open(UIConst.UI_ID_GRAB_EGGS_COLLECTION_TRANSITION, {
		onCovered = function(transitionCtrl)
			if self.seasonTransitionRequest == request and not self:checkUIClosing() then
				self:loadSeasonScene(seasonId, config, request, transitionCtrl)
			end
		end
	}, nil, function()
		if self.seasonTransitionRequest ~= request then
			return
		end

		self:clearSeasonTransition()
		self:clearPendingSeasonScene()

		if self.uiScene and not self.uiScene.expire then
			self.uiScene:applyCameraParam()
		end

		self:refreshCollectionInteraction()
	end)
end

function GrabEggsCollectionCtrl:clearSeasonTransition()
	local request = self.seasonTransitionRequest

	self.seasonTransitionRequest = nil

	if self.seasonPresentationTimer then
		self:killTimer(self.seasonPresentationTimer)

		self.seasonPresentationTimer = nil
	end

	if not request then
		return
	end

	if self.view and self.view.widget == request.widget and NotNil(request.widget) then
		request.widget.enableInputActon = request.inputEnabled
	end

	pg.global.ui:closeImmediately(UIConst.UI_ID_GRAB_EGGS_COLLECTION_TRANSITION)
end

function GrabEggsCollectionCtrl:waitForSeasonPresentation(request, transitionCtrl, attempts)
	if self.seasonTransitionRequest ~= request or self:checkUIClosing() then
		return
	end

	if self.modelComponent and self.modelComponent:isPresentationReady() then
		transitionCtrl:finish()

		return
	end

	if attempts >= 200 then
		logger:error("Collection season models load timed out:", self.currentSeasonId)
		transitionCtrl:finish()

		return
	end

	self.seasonPresentationTimer = self:startTimer(function()
		self.seasonPresentationTimer = nil

		self:waitForSeasonPresentation(request, transitionCtrl, attempts + 1)
	end, 0.05)
end

function GrabEggsCollectionCtrl:loadSeasonScene(seasonId, config, request, transitionCtrl)
	local scene = pg.game.uiScene:getUISceneInst(config.sceneName, config.sceneResId, nil, nil, GrabEggCollectionConst.SCENE_CLASS)

	self.pendingSeasonScene = scene

	scene:bindUICtrlKey(self.module)
	self:refreshCollectionInteraction()
	scene:startLoad(function(succeed)
		if self.pendingSeasonScene ~= scene or self.seasonTransitionRequest ~= request then
			return
		end

		if self:checkUIClosing() or not self:checkUIOpen() then
			self:clearPendingSeasonScene()

			return
		end

		if not succeed then
			self:clearPendingSeasonScene()

			if self.uiScene then
				self.uiScene:applyCameraParam()
			end

			self:refreshCollectionInteraction()
			logger:error("Collection season scene load failed:", config.sceneResId)
			transitionCtrl:finish()

			return
		end

		self.pendingSeasonScene = nil

		self:destroyCollectionSceneComponents()
		UICtrl.tryDestroyUIScene(self)

		self.uiScene = scene
		self._uiSceneName = config.sceneName
		self._uiSceneRes = config.sceneResId
		self._uiSceneHiddenWithUICtrl = true

		scene:applyCameraParam()
		self:onVisibleChangeUIScene(self:getUISceneVisibleWithUI())

		self.currentSeasonId = seasonId

		self.collectionDetailComponent:clear()
		self.popUpComponent:clear()

		self.isReplacingCollection = false
		self.replaceSlotTransform = nil
		self.replaceSlotData = nil

		self:createCollectionSceneComponents()
		self.model:refreshSlotItemData(self:getCaseId())
		self.view.seasonList:RefreshList(true)
		self:refreshSeasonRewardBar()
		self:applyState()
		self:refreshCollectionInteraction()
		self:waitForSeasonPresentation(request, transitionCtrl, 0)
	end)
end

function GrabEggsCollectionCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.currentPage = PageEnum.SeasonMode
	self.currentSeasonId = GrabEggCollectionConst.DEFAULT_SEASON_ID
	self.currentStage = StageEnum.Normal
	self.isReplacingCollection = false
	self.replaceSlotTransform = nil
	self.replaceSlotData = nil
	self.pageList = {}

	for i = 0, PAGE_MAX do
		local a = {
			i
		}

		table.insert(self.pageList, a)
	end

	self.baseRewardComponent = BaseCollectionRewardComponent.new(self.view.transform, self, self.model)

	self.baseRewardComponent:init()

	self.collectionDetailComponent = CollectionDetailComponent.new(self.view.transform, self, self.model)

	self.collectionDetailComponent:init()
	self:refreshDetailPanelVisibility()

	self.popUpComponent = PopUpComponent.new(self.view.transform, self, self.model)

	self.popUpComponent:init()
	self:createCollectionSceneComponents()
	self:initView()
end

function GrabEggsCollectionCtrl:initView()
	self:refreshBackButtonTitle()
	self.view.tipButton.gameObject:SetActiveEx(true)
end

function GrabEggsCollectionCtrl:isCollectionDetailStage()
	return self.currentStage == StageEnum.CollectionDetail
end

function GrabEggsCollectionCtrl:refreshBackButtonTitle()
	ClientTextUtils.setText(self.view.btnBackUButtonTxt, pg.getGameString(self.currentStage == StageEnum.CollectionDetail and "GRAB_EGG_Collection_Title_Detail" or "GRAB_EGG_Collection_Title_Main"))
end

function GrabEggsCollectionCtrl:refreshSeasonList()
	local seasonData = self.model:getSeason()

	self.view.seasonList:SetActive(true)
	self.view.seasonList:SetList(seasonData)
end

function GrabEggsCollectionCtrl:renderSeasonItem(item, index, data)
	local seasonId = tonumber(data.seasonId)
	local seasonImg = item:GetComponent("ObjectReference"):GetRefValue("SeasonImg")

	seasonImg.url = string.format("$UI_Icon_Tab_Season_S%d.png", seasonId)

	local isSelected = seasonId == self.currentSeasonId

	item.luaTryChangePage = nil
	item.buttonType = CS.XGUI.EButtonType.Default
	item.enableTransitionOnStart = true
	item.enableAutoTransition = true

	item:SetSelected(isSelected)
	item:TryChangePage("button", item.targetState, true)

	function item.luaClick()
		self:switchSeason(seasonId)
	end

	local caseId = data.caseId
	local redDotPath = string.format(RedDotConst.RedDotPath.GRAB_EGG_COLLECTION_CASE, caseId)

	pg.global.setPreViewRedDot(redDotPath, item, function()
		return GrabEggsCollectionRedDotUtils.getCaseState(caseId)
	end)
end

function GrabEggsCollectionCtrl:refreshSeasonRewardBar()
	self.view.rewardBar:TryChangePage("Season", self:getSeasonConfig().rewardBarPage, true)
end

function GrabEggsCollectionCtrl:renderSwitchLine(item, index)
	local isActive = index == self.currentPage

	item:TryChangePage("Switch", isActive and 0 or 1)
end

function GrabEggsCollectionCtrl:applyState()
	self.view.panel:TryChangePage("Page", self.currentPage)
	self.view.panel:TryChangePage("Stage", self.currentStage)
	self:refreshDetailPanelVisibility()
	self:refreshBackButtonTitle()
	self:refreshSwitchBar()
	self:refreshCurrentPageComponent()
end

function GrabEggsCollectionCtrl:setStage(stage)
	self.currentStage = stage

	self.view.panel:TryChangePage("Stage", self.currentStage)
	self:refreshDetailPanelVisibility()
	self:refreshBackButtonTitle()

	if self.collectionGamepadComponent and self.collectionGamepadComponent.refreshArrowVisibility then
		self.collectionGamepadComponent:refreshArrowVisibility()
	end

	if self.currentStage == StageEnum.CollectionDetail and self.popUpComponent then
		self.popUpComponent:clear()
	end
end

function GrabEggsCollectionCtrl:refreshDetailPanelVisibility()
	if not self.collectionDetailComponent then
		return
	end

	local visible = self.currentStage == StageEnum.CollectionDetail and not self.isReplacingCollection

	self.collectionDetailComponent:setDetailPanelVisible(visible)
end

function GrabEggsCollectionCtrl:refreshCurrentPageComponent()
	if self.currentStage == StageEnum.CollectionDetail then
		if self.collectionDetailComponent then
			self.collectionDetailComponent:refresh()
		end
	elseif self.baseRewardComponent then
		self.baseRewardComponent:refresh()
	end

	self:refreshScene()
end

function GrabEggsCollectionCtrl:refreshScene()
	if self.modelComponent then
		self.modelComponent:refreshAllSlots()
	end
end

function GrabEggsCollectionCtrl:refreshSwitchBar()
	ClientTextUtils.setText(self.view.switchTitle, PageTxtMap[self.currentPage])
	self.view.switchLineList:SetList(self.pageList)
end

function GrabEggsCollectionCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:onBackBtnClick()
	end

	self:bindCloseButton(self.view.btnBackUButton)

	self.view.tipButton.enabledTooltip = false

	function self.view.tipButton.luaClick()
		self:openCollectionTips()
	end

	function self.view.switchLineList.luaRenderItem(item, index, _data)
		self:renderSwitchLine(item, index)
	end

	function self.view.seasonList.luaRenderItem(item, index, data)
		self:renderSeasonItem(item, index, data)
	end

	function self.view.preBtn.luaClick()
		self:onPreBtnClick()
	end

	function self.view.nextBtn.luaClick()
		self:onNextBtnClick()
	end
end

function GrabEggsCollectionCtrl:openCollectionTips()
	if self.collectionTipsRequest or not self:checkUIVisible() or self:checkUIClosing() then
		return
	end

	local data = LuaUIUtils.getDescriptionData(Const.COMMON_POPUP_TIP_ID.GRAB_EGG_COLLECTION_INFO)
	local request = {}

	self.collectionTipsRequest = request

	self:refreshCollectionInteraction()
	pg.global.ui.tips:openCommonPopUpTip(data, function()
		if self.collectionTipsRequest ~= request then
			return
		end

		self.collectionTipsRequest = nil

		self:refreshCollectionInteraction()
	end)
end

function GrabEggsCollectionCtrl:onBackBtnClick()
	if self.popUpComponent and self.popUpComponent:isVisible() then
		self:closePlacePopUp()

		return
	end

	if self.currentStage == StageEnum.CollectionDetail then
		self:returnToNormalFromDetail()

		return
	end

	self:close()
end

function GrabEggsCollectionCtrl:returnToNormalFromDetail(callback)
	self.previewReturnState = nil

	self:setStage(StageEnum.Normal)

	if self.collectionDetailComponent then
		self.collectionDetailComponent:clear()
	end

	if self.modelComponent then
		local modelComponent = self.modelComponent

		modelComponent:resetAllSlotPresentationStates()
		modelComponent:resetCamera(function()
			if self.modelComponent ~= modelComponent or self:checkUIClosing() then
				return
			end

			modelComponent:refreshPlaceTips()
			self:refreshCollectionInteraction()

			if callback then
				callback()
			end
		end)

		return
	end

	if callback then
		callback()
	end
end

function GrabEggsCollectionCtrl:openCollectionPreview(info)
	local state = {
		seasonId = self.currentSeasonId,
		slotId = info.slotId,
		modelComponent = self.modelComponent
	}

	self.previewReturnState = state

	pg.global.ui:open(UIConst.UI_ID_GRAB_EGGS_COLLECTION_DETAIL, info, function()
		if self.previewReturnState == state and not pg.global.ui:checkUIOpen(UIConst.UI_ID_GRAB_EGGS_COLLECTION_DETAIL) then
			self:restoreCollectionPreviewState()
		end
	end)
end

function GrabEggsCollectionCtrl:restoreCollectionPreviewState()
	local state = self.previewReturnState

	if not state or not self:checkUIVisible() or self:checkUIClosing() then
		return false
	end

	if self.currentSeasonId ~= state.seasonId or self.modelComponent ~= state.modelComponent or not self.modelComponent then
		self.previewReturnState = nil

		return false
	end

	self.model:refreshSlotItemData(self:getCaseId())
	self:refreshScene()

	local selectedSlot

	for _, slot in ipairs(self.modelComponent:getCollectionSlotList()) do
		if slot.slotId == state.slotId then
			selectedSlot = slot

			break
		end
	end

	if not selectedSlot or not selectedSlot.slotData then
		self.previewReturnState = nil

		self:returnToNormalFromDetail()

		return true
	end

	self:setStage(StageEnum.CollectionDetail)
	self.collectionDetailComponent:refresh(selectedSlot.slotTransform, selectedSlot.slotData, true)

	if self.collectionGamepadComponent then
		self.collectionGamepadComponent:setSelectedSlot(selectedSlot.slotTransform)
	end

	self.modelComponent:focusSlot(selectedSlot.slotTransform, selectedSlot.slotData, nil, true)
	self:refreshCollectionInteraction()
	self:startFrameTimer(function()
		if self.previewReturnState == state and self:checkUIVisible() and self.modelComponent == state.modelComponent then
			self.previewReturnState = nil
		end
	end, 3)

	return true
end

function GrabEggsCollectionCtrl:onCollectionSlotClick(slotTransform, slotData)
	if self.currentStage == StageEnum.CollectionDetail then
		return false
	end

	if self:shouldShowPlacePopUp(slotData) then
		self:showPlacePopUp(slotTransform, slotData)

		return false
	end

	if self.popUpComponent then
		self.popUpComponent:clear()
	end

	self:setStage(StageEnum.CollectionDetail)

	if self.collectionDetailComponent then
		self.collectionDetailComponent:refresh(slotTransform, slotData, true)
	end

	if self.modelComponent then
		self.modelComponent:setPlaceTipsVisible(false)
		self.modelComponent:setInteractionEnabled(false)
	end

	return true
end

function GrabEggsCollectionCtrl:onCollectionDetailItemClick(slotTransform, slotData)
	if not self:shouldShowPlacePopUp(slotData) then
		return true
	end

	self:returnToNormalFromDetail(function()
		self:showPlacePopUp(slotTransform, slotData)
	end)

	return false
end

function GrabEggsCollectionCtrl:onCollectionDetailSelectionChanged(slotTransform, slotData)
	if self.collectionGamepadComponent and slotTransform then
		self.collectionGamepadComponent:setSelectedSlot(slotTransform)
	end
end

function GrabEggsCollectionCtrl:showPlacePopUp(slotTransform, slotData)
	if self.modelComponent then
		self.modelComponent:setInteractionEnabled(false)
	end

	if self.popUpComponent then
		self.popUpComponent:show(slotTransform, slotData)
	end
end

function GrabEggsCollectionCtrl:closePlacePopUp()
	if self.isReplacingCollection then
		self:finishCollectionReplace()

		return
	end

	if self.popUpComponent then
		self.popUpComponent:clear()
	end

	if self.currentStage == StageEnum.Normal and self.modelComponent then
		self:refreshCollectionInteraction()
	end
end

function GrabEggsCollectionCtrl:startCollectionReplace(slotTransform, slotData)
	local slotId = slotData and slotData.slotId

	if self.currentStage ~= StageEnum.CollectionDetail or not slotTransform or not slotId then
		return
	end

	if not self.modelComponent or not self.modelComponent:hasAvailableBagItem(slotId) then
		return
	end

	self.isReplacingCollection = true
	self.replaceSlotTransform = slotTransform
	self.replaceSlotData = slotData

	if self.collectionDetailComponent then
		self.collectionDetailComponent:setDetailPanelVisible(false)
	end

	self.modelComponent:setInteractionEnabled(false)
	self.modelComponent:focusSlotForReplace(slotTransform, slotData)

	if self.popUpComponent then
		self.popUpComponent:show(slotTransform, slotData, POP_UP_MODE_REPLACE)
	end
end

function GrabEggsCollectionCtrl:finishCollectionReplace()
	local slotTransform = self.replaceSlotTransform
	local slotData = self.replaceSlotData

	self.isReplacingCollection = false
	self.replaceSlotTransform = nil
	self.replaceSlotData = nil

	if self.popUpComponent then
		self.popUpComponent:clear()
	end

	if self.collectionDetailComponent then
		self.collectionDetailComponent:setDetailPanelVisible(true)
		self.collectionDetailComponent:refresh(slotTransform, slotData, true)
	end

	if self.modelComponent and slotTransform then
		self.modelComponent:setInteractionEnabled(false)
		self.modelComponent:focusSlot(slotTransform, slotData)
	end
end

function GrabEggsCollectionCtrl:checkCollectionItemUnlocked(genId)
	local bag = ItemUtils.getTypedBag(pg.me, ItemConst.INV_TYPE_ROB_EGG_WAREHOUSE)
	local item = bag and bag[genId]

	if not item then
		return false
	end

	if item:isStatusLocked() then
		pg.global.showBubbleMessageRaw(pg.getGameString("GRAB_EGG_Collection_Lock_Prompt"))

		return false
	end

	return true
end

function GrabEggsCollectionCtrl:onPlacePopUpConfirm(slotTransform, slotData, bagItemData)
	local item = bagItemData and bagItemData.item
	local genId = bagItemData and bagItemData.genId or item and (item.genID or item.genId)
	local slotId = slotData and slotData.slotId

	if not genId or not slotId then
		return
	end

	if not self:checkCollectionItemUnlocked(genId) then
		return
	end

	local modelComponent = self.modelComponent
	local caseId = self:getCaseId()

	pg.me:serverMsg("RPC_CS_PutIntoShowCase", genId, caseId, slotId, function(noticeId)
		if self.modelComponent ~= modelComponent or self:checkUIClosing() or noticeId ~= nil and noticeId ~= 0 then
			return
		end

		self:closePlacePopUp()
		TimerManager.addTimer(0.2, function()
			if self.modelComponent ~= modelComponent or self:checkUIClosing() then
				return
			end

			self:refreshAfterPlacePopUpConfirm()

			if self.modelComponent then
				self.modelComponent:playSlotAppearEffect(slotId)
			end
		end)
	end)
end

function GrabEggsCollectionCtrl:onReplacePopUpConfirm(slotTransform, slotData, bagItemData)
	local item = bagItemData and bagItemData.item
	local genId = bagItemData and bagItemData.genId or item and (item.genID or item.genId)
	local slotId = slotData and slotData.slotId
	local expectedItemCount = self.popUpComponent and #self.popUpComponent.bagCollectionItems or nil

	if not genId or not slotId then
		return
	end

	if not self:checkCollectionItemUnlocked(genId) then
		return
	end

	local modelComponent = self.modelComponent
	local caseId = self:getCaseId()

	pg.me:serverMsg("RPC_CS_PutIntoShowCase", genId, caseId, slotId, function(noticeId)
		if self.modelComponent ~= modelComponent or self:checkUIClosing() or noticeId ~= nil and noticeId ~= 0 then
			return
		end

		TimerManager.addTimer(0.2, function()
			if self.modelComponent ~= modelComponent or self:checkUIClosing() then
				return
			end

			self:refreshAfterCollectionReplace(slotTransform, slotData, genId, expectedItemCount)

			if self.modelComponent then
				self.modelComponent:playSlotAppearEffect(slotId)
			end
		end)
	end)
end

function GrabEggsCollectionCtrl:refreshAfterPlacePopUpConfirm()
	if not self.model then
		return
	end

	self.model:refreshSlotItemData(self:getCaseId())

	if self.modelComponent then
		self.modelComponent:refreshAllSlots()
	end

	if self.baseRewardComponent then
		self.baseRewardComponent:refresh()
	end

	self:refreshCollectionEntryRedDots()
end

function GrabEggsCollectionCtrl:refreshCollectionEntryRedDots()
	for _, season in ipairs(self.model:getSeason()) do
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.GRAB_EGG_COLLECTION_CASE, season.caseId))
	end

	pg.global.refreshRedDotState(RedDotConst.RedDotPath.GRAB_EGG_COLLECTION)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.GRAB_EGG_MODE)
end

function GrabEggsCollectionCtrl:refreshAfterCollectionReplace(slotTransform, slotData, replacedGenId, expectedItemCount)
	self:refreshAfterPlacePopUpConfirm()

	if not self.isReplacingCollection or self.replaceSlotTransform ~= slotTransform then
		return
	end

	if self.collectionDetailComponent then
		self.collectionDetailComponent:refresh(slotTransform, slotData)
		self.collectionDetailComponent:setDetailPanelVisible(false)
	end

	self:refreshCollectionReplacePopUp(slotData, replacedGenId, expectedItemCount, 0)
end

function GrabEggsCollectionCtrl:refreshCollectionReplacePopUp(slotData, replacedGenId, expectedItemCount, retryCount)
	if not self.isReplacingCollection or not self.model then
		return
	end

	self.model:refreshSlotItemData(self:getCaseId())

	if self.popUpComponent then
		self.popUpComponent:refresh()
	end

	local slotId = slotData and slotData.slotId
	local slotItems = slotId and self.model:getSlotItemData(slotId) or nil
	local isWaitingForBagSync = false

	for _, slotItem in ipairs(slotItems or EMPTY_TABLE) do
		if slotItem.genId == replacedGenId then
			isWaitingForBagSync = true

			break
		end
	end

	if expectedItemCount and expectedItemCount > #(slotItems or {}) then
		isWaitingForBagSync = true
	end

	if isWaitingForBagSync and retryCount < 20 then
		local modelComponent = self.modelComponent

		TimerManager.addTimer(0.1, function()
			if self.modelComponent ~= modelComponent or self:checkUIClosing() then
				return
			end

			self:refreshCollectionReplacePopUp(slotData, replacedGenId, expectedItemCount, retryCount + 1)
		end)

		return
	end

	if not isWaitingForBagSync then
		self:refreshAfterPlacePopUpConfirm()

		if self.collectionDetailComponent then
			self.collectionDetailComponent:refresh(self.replaceSlotTransform, self.replaceSlotData)
			self.collectionDetailComponent:setDetailPanelVisible(false)
		end
	end
end

function GrabEggsCollectionCtrl:onCollectionRetrieveConfirm(slotTransform, slotData)
	local slotId = slotData and slotData.slotId

	if not slotId then
		return
	end

	local modelComponent = self.modelComponent
	local caseId = self:getCaseId()

	pg.me:serverMsg("RPC_CS_PutOutSideShowCase", caseId, slotId, function(noticeId)
		if self.modelComponent ~= modelComponent or self:checkUIClosing() or noticeId ~= nil and noticeId ~= 0 then
			return
		end

		TimerManager.addTimer(0.2, function()
			if self.modelComponent ~= modelComponent or self:checkUIClosing() then
				return
			end

			self:refreshAfterCollectionRetrieve()
		end)
	end)
end

function GrabEggsCollectionCtrl:refreshAfterCollectionRetrieve()
	if not self.model then
		return
	end

	self.model:refreshSlotItemData(self:getCaseId())

	if self.modelComponent then
		self.modelComponent:refreshAllSlots()
	end

	if self.baseRewardComponent then
		self.baseRewardComponent:refresh()
	end

	self:refreshCollectionEntryRedDots()
	self:returnToNormalFromDetail()
end

function GrabEggsCollectionCtrl:shouldShowPlacePopUp(slotData)
	local slotId = slotData and slotData.slotId

	if not slotId or not self.modelComponent then
		return false
	end

	return not self.modelComponent:hasPlacedItem(slotId) and self.modelComponent:hasAvailableBagItem(slotId)
end

function GrabEggsCollectionCtrl:onPreBtnClick()
	self.currentPage = (self.currentPage - 1 + PAGE_MAX + 1) % (PAGE_MAX + 1)

	self:applyState()
end

function GrabEggsCollectionCtrl:onNextBtnClick()
	self.currentPage = (self.currentPage + 1) % (PAGE_MAX + 1)

	self:applyState()
end

function GrabEggsCollectionCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.previewReturnState = nil

	self:refreshSeasonList()
	self:refreshSeasonRewardBar()

	if info then
		if info.page then
			self.currentPage = info.page
		end

		if info.stage then
			self.currentStage = info.stage
		end
	end

	self.model:refreshSlotItemData(self:getCaseId())

	self.isReplacingCollection = false
	self.replaceSlotTransform = nil
	self.replaceSlotData = nil

	if self.popUpComponent then
		self.popUpComponent:clear()
	end

	self:applyState()
	self:switchSeason(GrabEggCollectionConst.DEFAULT_SEASON_ID)
end

function GrabEggsCollectionCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	if self.seasonBeginPopupOpen then
		return
	end

	local player = pg.me
	local seasonId = player and tonumber(player.curRobEggSeasonId) or 0

	if seasonId <= 0 or seasonId >= 3 then
		return
	end

	local shownSeasonId = tonumber(player:getClientInfo(Const.CLIENT_KEY.GRAB_EGG_MODE, SEASON_BEGIN_SHOWN_SEASON_KEY)) or 0

	if shownSeasonId > 0 then
		return
	end

	self.seasonBeginPopupOpen = true

	local panelWidget = self.view.widget
	local wasInputActionEnabled = panelWidget.enableInputActon

	panelWidget.enableInputActon = false

	local modelComponent = self.modelComponent

	if modelComponent then
		modelComponent:setInteractionEnabled(false)
	end

	pg.global.ui:open(UIConst.UI_ID_GRAB_EGGS_COLLECTION_SEASON_BEGIN, nil, function()
		if pg.me == player and pg.global.ui:checkUIShow(UIConst.UI_ID_GRAB_EGGS_COLLECTION_SEASON_BEGIN) then
			player:setClientInfo(Const.CLIENT_KEY.GRAB_EGG_MODE, SEASON_BEGIN_SHOWN_SEASON_KEY, seasonId)
		end
	end, function()
		self.seasonBeginPopupOpen = false

		if self.view and self.view.widget == panelWidget and NotNil(panelWidget) then
			panelWidget.enableInputActon = wasInputActionEnabled
		end

		self:refreshCollectionInteraction()
	end)
end

function GrabEggsCollectionCtrl:onDestroy()
	self.previewReturnState = nil
	self.collectionTipsRequest = nil

	self:clearSeasonTransition()
	self:clearPendingSeasonScene()

	if self.baseRewardComponent then
		self.baseRewardComponent:destroy()

		self.baseRewardComponent = nil
	end

	if self.collectionDetailComponent then
		self.collectionDetailComponent:destroy()

		self.collectionDetailComponent = nil
	end

	if self.popUpComponent then
		self.popUpComponent:destroy()

		self.popUpComponent = nil
	end

	self:destroyCollectionSceneComponents()

	if self.seasonBeginPopupOpen then
		pg.global.ui:closeImmediately(UIConst.UI_ID_GRAB_EGGS_COLLECTION_SEASON_BEGIN)

		self.seasonBeginPopupOpen = false
	end

	UICtrl.onDestroy(self)
end

function GrabEggsCollectionCtrl:onVisibleChange(visible)
	UICtrl.onVisibleChange(self, visible)

	if visible then
		self:restoreCollectionPreviewState()
	end

	self:refreshCollectionInteraction()
end

function GrabEggsCollectionCtrl:onShow()
	if not self:restoreCollectionPreviewState() then
		self:refreshCurrentPageComponent()
	end

	self:refreshCollectionInteraction()
	self:refreshCollectionEntryRedDots()
end

function GrabEggsCollectionCtrl:onHide()
	if self.modelComponent then
		self.modelComponent:setInteractionEnabled(false)
	end
end

return GrabEggsCollectionCtrl
