-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Avatar\\AvatarCtrl.lua

local AppearanceOwnershipUIUtils = require("Utils.AppearanceOwnershipUIUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local json = require("json")
local Class = require("Core.Framework.Class")
local TimerManager = require("Core.Timer.TimerManager")
local GlobalData = require("Core.Client.GlobalData")
local Time = require("Core.Common.Time")
local logger = require("Core.Log.LoggerManager").getLogger("Avatar")
local Utils = require("Common.Utils.Utils")
local ItemUtils = require("Common.Utils.ItemUtils")
local ClientConst = require("Const.ClientConst")
local UICtrl = require("Guis.UICtrl")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local AvatarShareService = require("Guis.Utils.AvatarShareService")
local AppearanceFacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local AppearanceFacePresetPhotoService = require("Guis.Utils.AppearanceFacePresetPhotoService")
local AppearanceFacePresetUtils = require("Common.Utils.AppearanceFacePresetUtils")
local FaceComponent = require("Guis.Panels.Avatar.Component.FaceComponent")
local HairComponent = require("Guis.Panels.Avatar.Component.HairComponent")
local MakeupComponent = require("Guis.Panels.Avatar.Component.MakeupComponent")
local BodyComponent = require("Guis.Panels.Avatar.Component.BodyComponent")
local SliderBubbleComponent = require("Guis.Panels.AppearanceV2.Component.Common.SliderBubbleComponent")
local DownloadProgressComponent = require("Guis.Panels.ResourceDownload.Component.DownloadProgressComponent")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local UIConst = require("Const.UIConst")
local ClientUtils = require("Utils.ClientUtils")
local MaintenanceHelper = require("Utils.Maintenance.MaintenanceHelper")
local LuaCSConst = require("Common.Const.LuaCSConst")
local AvatarPresetData = require("Data.avatar_preset_data")
local Const = require("Common.Const.Const")
local ItemData = require("Data.item_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local HotkeyConst = require("Const.HotkeyConst")
local csSDKManager = CS.FunPlus.WorldX.SDK.SDKManager
local FeedLogin = require("GameApp.Feed.FeedLogin")
local AvatarCtrl = Class.LightClass("AvatarCtrl", UICtrl)

AvatarCtrl.messages = {
	[AppearanceOwnershipUIUtils.CHANGED] = {
		"onAppearanceOwnershipChanged",
		true
	}
}

function AvatarCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.isFeedTrial = info.isFeedTrial == true
	self.openData = info
	self.presetKey = info.presetKey
	self.avatarType = info.avatarType
	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)
	self.isDesignMode = info.isDesignMode
	self._hairDesignBaselineRecorded = false

	if self.avatarScene then
		self.avatarScene.pauseAutoSave = false
	end

	if self.isDesignMode and self.avatarType == AvatarUtils.AVATAR_TYPE.HAIR and not self.openData.hairId and self.avatarScene then
		local entity = self.avatarScene:getCurEntity()

		if entity then
			self.openData.hairId = LuaUIUtils.tryGetEntityHairSuitId(entity)
		end
	end

	self.components = {}

	self:initComponents()
end

function AvatarCtrl:initComponents()
	self.components = {
		[AvatarUtils.AVATAR_TYPE.BODY] = BodyComponent.new(self),
		[AvatarUtils.AVATAR_TYPE.FACE] = FaceComponent.new(self),
		[AvatarUtils.AVATAR_TYPE.HAIR] = HairComponent.new(self),
		[AvatarUtils.AVATAR_TYPE.MAKEUP] = MakeupComponent.new(self)
	}
	self.bubbleComponent = SliderBubbleComponent.new(self, self.view.bubbleUComponent.transform, {
		type = 0
	})

	if self.view.downloadBtnUButton and pg.game.resourceDownload:isXPartEnabled() then
		self.downloadProgressComponent = DownloadProgressComponent.new(self, self.view.downloadBtnUButton.transform, {
			downloadArg = {
				KeyFrom = LuaCSConst.XPartConst.KeyRole2Novice,
				ToScene = LuaCSConst.XPartConst.SceneNovice
			},
			onDownloadComplete = function()
				pg.global.showBubbleMessageRaw(pg.getGameString("RESOURCE_ALREADY_DOWNLOADED"))
			end
		})
	end
end

function AvatarCtrl:addListener()
	local function onBackClicked()
		local _, page = self.view.rootUComponent:TryGetCurrentPage("Info")

		if page == 6 then
			self.view.rootUComponent:TryChangePage("Info", "Applique")

			local makeupComponent = self.components[AvatarUtils.AVATAR_TYPE.MAKEUP]

			if makeupComponent then
				makeupComponent:refreshDecalEditState(false)
			end

			return
		end

		self:closePanel()
	end

	self.view.backUButton.luaClick = onBackClicked

	self:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel, function()
		onBackClicked()

		return false
	end, self.view.widget.gameObject, "avatarEscBackBind")

	function self.view.tabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local nameUText = objectReference:GetRefValue("nameUText")

		ClientTextUtils.setText(nameUText, pg.getLocalizationText(data.text))
	end

	function self.view.tabUList.luaClick(button, data)
		self:refreshPreviewDecal()
		self:switchComponent(data.type)

		local showClothHide = data.type == AvatarUtils.AVATAR_TYPE.BODY

		if not showClothHide then
			self:resetClothesHide()
		end

		self.view.clothHideUButton:SetActive(showClothHide)
	end

	function self.view.firstSortUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local nameUText = objectReference:GetRefValue("nameUText")

		iconUImage.url = data.icon

		ClientTextUtils.setText(nameUText, pg.getLocalizationText(data.displayName))
	end

	function self.view.firstSortUList.luaClick(button, data)
		self:refreshPreviewDecal()

		self.firstSortData = data

		local component = self:getCurrentComponent()

		if component and component.onFirstSortSelected then
			component:onFirstSortSelected(data.key)
		end
	end

	function self.view.secondSortUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local nameUText = objectReference:GetRefValue("nameUText")

		button:TryChangePage("State", data.state or 0)
		ClientTextUtils.setText(nameUText, pg.getLocalizationText(data.displayName))
	end

	function self.view.secondSortUList.luaClick(button, data)
		if not self.firstSortData or not data then
			return
		end

		local component = self:getCurrentComponent()

		if component and component.onSecondSortSelected then
			component:onSecondSortSelected(self.firstSortData.key, data.key)
		end
	end

	function self.view.firstDesignUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local icon = objectReference:GetRefValue("icon")
		local txtName = objectReference:GetRefValue("txtName")

		icon.url = data.icon

		ClientTextUtils.setText(txtName, pg.getLocalizationText(data.displayName))
	end

	function self.view.firstDesignUList.luaClick(button, data)
		self:refreshPreviewDecal()

		self.firstDesignData = data

		local component = self:getCurrentComponent()

		if component and component.onFirstDesignSelected then
			component:onFirstDesignSelected(data)
		end
	end

	function self.view.secondDesignUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local nameUText = objectReference:GetRefValue("nameUText")

		ClientTextUtils.setText(nameUText, pg.getLocalizationText(data.displayName))
		button:TryChangePage("State", data.state or 0)
	end

	function self.view.secondDesignUList.luaClick(button, data)
		if not self.firstDesignData or not data then
			return
		end

		local component = self:getCurrentComponent()

		if component and component.onSecondDesignSelected then
			component:onSecondDesignSelected(self.firstDesignData.key, data.key)
		end
	end

	function self.view.listItemsUList.luaRenderItem(button, index, data)
		LuaUIUtils.renderItemWithCountCheck(button, data, function(numText)
			local ownCount = ItemUtils.getItemCountById(pg.me, data.id)

			LuaUIUtils.renderConsumeText(numText, ownCount, data.num, 1, nil, nil, true)
		end, true)
	end

	function self.view.nextUButton.luaClick()
		self:onNextClicked()
	end

	function self.view.nextStepUButton.luaClick()
		self:onNextClicked()
	end

	function self.view.previewUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()
		pg.global.ui:open(UIConst.UI_ID_AVATAR_PREVIEW, {
			presetKey = self.presetKey
		})
	end

	function self.view.undoUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()
		AvatarUtils.keepHairVariantCustomData(self.avatarScene, function()
			pg.global.avatarMgr:Undo()
		end)

		local component = self:getCurrentComponent()

		if component and component.refreshComponent then
			component:refreshComponent()
		end

		self:refreshButtonState()
	end

	function self.view.redoUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()
		AvatarUtils.keepHairVariantCustomData(self.avatarScene, function()
			pg.global.avatarMgr:Redo()
		end)

		local component = self:getCurrentComponent()

		if component and component.refreshComponent then
			component:refreshComponent()
		end

		self:refreshButtonState()
	end

	function self.view.resetUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()

		local prefsKey = "resetWarn" .. GlobalData.UserName
		local lastTime = pg.global.prefsCacheUtils:getString(prefsKey)
		local curTime = os.date("%Y/%m/%d", Time.secondCache)
		local showAlert = AvatarUtils.checkIsShowAlert(lastTime, curTime)

		if showAlert then
			local title = pg.getGameString("APPEARANCE_RESET")
			local desc = pg.getGameString("APPEARANCE_RESET_DESC")

			pg.global.showConfirmMsgRaw(title, desc, function()
				self:reset()
			end, nil, nil, nil, nil, {
				hint = true,
				hintDesc = string.format(pg.getGameString("DISABLE_HINT"), 1),
				hintCb = function(isSelected)
					if isSelected then
						pg.global.prefsCacheUtils:setString(prefsKey, os.date("%Y/%m/%d", Time.secondCache))
					end
				end
			})
		else
			self:reset()
		end
	end

	function self.view.lookAtUButton.luaClick()
		local enable = not self.avatarScene:isCameraLookAtEnabled()

		self.avatarScene:switchCameraLookAt(enable)
		self.bubbleComponent:showToggleState(enable, "AVATAR_TOGGLE_LOOK_AT")
	end

	if pg.me then
		self.view.uploadUButton.gameObject:SetActiveEx(true)
	else
		self.view.uploadUButton.gameObject:SetActiveEx(false)
	end

	self:hidePlatformLockFunc()

	function self.view.uploadUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()

		if self.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
			AvatarShareService.exportHair()
		else
			AvatarShareService.exportFace()
		end
	end

	local uploadText = self.view.objectReference:GetRefValue("uploadTextUSDFText")

	ClientTextUtils.setText(uploadText, pg.getGameString("AVATAR_SAVE_CODE"))

	function self.view.downloadUButton.luaClick()
		self:refreshPreviewDecal()
		self:resetClothesHide()

		if self.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
			AvatarShareService.openImportPanel(AvatarShareService.SHARE_TYPE.HAIR)
		else
			AvatarShareService.openImportPanel(AvatarShareService.SHARE_TYPE.FACE)
		end
	end

	local downloadText = self.view.objectReference:GetRefValue("downloadTextUSDFText")

	ClientTextUtils.setText(downloadText, pg.getGameString("AVATAR_SHARE_CODE"))

	function self.view.clothHideUButton.luaClick()
		if self.clothHide then
			self.clothHide = false
			self.view.clothHideUButton.isSelected = self.clothHide

			self.avatarScene:showClothes(pg.game.avatar:getAvatarPresetData(self.presetKey).defaultSuit)
		else
			self.clothHide = true
			self.view.clothHideUButton.isSelected = self.clothHide

			self.avatarScene:hideClothes()
		end

		self.bubbleComponent:showToggleState(not self.clothHide, "AVATAR_TOGGLE_CLOTHES")
	end

	function self.view.btnHairTieUButton.luaClick()
		AvatarUtils.toggleHairTie(self.avatarScene, self.view.btnHairTieUButton)
		self.bubbleComponent:showToggleState(AvatarUtils.hairTie ~= nil, "AVATAR_TOGGLE_HAIR_TIE")
	end

	function self.view.uiUButton.luaClick()
		self.bubbleComponent:initHide()

		self._showUIEnabledBubble = true

		pg.global.ui:open(UIConst.UI_ID_APPEARANCE_PREVIEW, {
			button = self.view.uiUButton
		})
	end

	if not pg.me then
		self.view.backgroundSelectorUSelector.gameObject:SetActiveEx(false)
	else
		self.view.backgroundSelectorUSelector.gameObject:SetActiveEx(true)
		AvatarUtils.renderPhotographyStudioBackgroundSelector(self.view.backgroundSelectorUSelector, self.isDesignMode == nil)
	end
end

function AvatarCtrl:onDestroy()
	self:clearCreationFinish()

	local creationPresetReturn = self._creationPresetReturn

	self._creationExitRequest = nil
	self._creationPresetReturn = nil

	if self._appearancePresetSession and self._appearancePresetSession.selectionDialog then
		self._appearancePresetSession.selectionDialog = nil

		pg.global.ui:close(UIConst.UI_ID_FACE_PRESET_SAVING)
	end

	if self._appearancePresetSession and self._appearancePresetSession.photoHandle then
		AppearanceFacePresetPhotoService.cancel(self._appearancePresetSession.photoHandle)
	end

	self._appearancePresetSession = nil

	AvatarUtils.cancelHairTie()

	self.components = {}
	self.openData = nil

	self:refreshPreviewDecal()
	self:resetClothesHide()
	UICtrl.onDestroy(self)

	if creationPresetReturn and not pg.me then
		local mainCtrl = creationPresetReturn.mainCtrl
		local scene = creationPresetReturn.scene

		if mainCtrl.view == creationPresetReturn.mainView and mainCtrl._isOpen ~= false and mainCtrl._openInfo == creationPresetReturn.mainOpenInfo and mainCtrl.avatarScene == scene and not scene.expire and scene:getCurEntity() == creationPresetReturn.entity then
			mainCtrl:resetToFirstPreset()
		end
	end
end

function AvatarCtrl:onOpen(info)
	self._faceTabReturn = nil

	self:clearCreationFinish()

	self._creationExitRequest = nil
	self._creationPresetReturn = nil

	if self._appearancePresetSession and self._appearancePresetSession.selectionDialog then
		self._appearancePresetSession.selectionDialog = nil

		pg.global.ui:close(UIConst.UI_ID_FACE_PRESET_SAVING)
	end

	if self._appearancePresetSession and self._appearancePresetSession.photoHandle then
		AppearanceFacePresetPhotoService.cancel(self._appearancePresetSession.photoHandle)
	end

	UICtrl.onOpen(self, info)

	self.openData = info or self.openData
	self.isFeedTrial = self.openData.isFeedTrial == true

	self:initializeAppearancePresetContext()

	self._appearancePresetSession = self:isAppearancePresetSource() and {
		openData = self.openData,
		view = self.view
	} or nil

	if self._appearancePresetSession then
		local context = self.openData.appearancePresetContext

		self._appearancePresetSession.initialAvatarConfig = context.initialAvatarConfig or AppearanceFacePresetService.capture(self, 1)
	end

	local objectReference = self.view.nextUButton:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("APPLY"))
	ClientTextUtils.setText(self.view.txtTitleUSDFText, pg.getGameString("APPEARANCE_CONSUME_TEXT"))
	self.avatarScene:addCameraZoomKeyBinding(self.view.gameObject)

	if self.openData.isDesignMode then
		self.view.rootUComponent:TryChangePage("buttonType", "Next")
	else
		self.view.rootUComponent:TryChangePage("buttonType", "Fitting")
	end

	if not pg.me then
		self.view.backgroundSelectorUSelector.gameObject:SetActiveEx(false)
	else
		self.view.backgroundSelectorUSelector.gameObject:SetActiveEx(true)
		self.view.leftLayoutBoxUWidget:SetNavGroupDefaultItem(self.view.backgroundSelectorUSelector)
	end

	if not pg.me and not self.openData.isDesignMode and not self.isFeedTrial then
		pg.global.sdkManager:reportLoadingStep("open_avatar_editor", "success")
	end
end

function AvatarCtrl:close()
	local info = self.openData
	local context = info and info.appearancePresetContext
	local appearance = pg.global.ui.appearanceV2

	if pg.me and info and info.isDesignMode == true and not info.isFeedTrial and info.avatarType == AvatarUtils.AVATAR_TYPE.FACE and context and context.source == AppearanceFacePresetService.STANDARD_SOURCE and self:checkUIOpen() and appearance and appearance:checkUIOpen() and appearance.avatarScene == self.avatarScene then
		self._faceTabReturn = self._faceTabReturn or {
			openInfo = self._openInfo,
			player = pg.me,
			scene = self.avatarScene,
			appearance = appearance,
			view = appearance.view,
			appearanceOpenInfo = appearance._openInfo
		}

		local session = self._appearancePresetSession
		local savedInfo = session and session.completed and session.lastSavedInfo

		if savedInfo then
			self._faceTabReturn.category = savedInfo.category
			self._faceTabReturn.slotId = savedInfo.slotId
		end
	end

	UICtrl.close(self)
end

function AvatarCtrl:dealCloseCallback()
	local request = self._faceTabReturn

	if self._isOpen == false then
		self._faceTabReturn = nil
	end

	UICtrl.dealCloseCallback(self)

	if not request or self._isOpen ~= false or self._openInfo ~= request.openInfo or pg.me ~= request.player or pg.global.ui.avatar ~= self then
		return
	end

	local appearance = request.appearance

	if pg.global.ui.appearanceV2 == appearance and appearance.view == request.view and appearance._openInfo == request.appearanceOpenInfo and appearance.avatarScene == request.scene and request.scene and not request.scene.expire and appearance:checkUIOpen() and not appearance:checkUIClosing() then
		appearance:openFaceTab(request.category, request.slotId)
	end
end

function AvatarCtrl:closePanel()
	if pg.me or self.isFeedTrial or not self.openData or self.openData.isDesignMode then
		return UICtrl.closePanel(self)
	end

	local mainCtrl = pg.global.ui.avatarMain

	if not mainCtrl or not mainCtrl.view or mainCtrl._isOpen == false then
		return UICtrl.closePanel(self)
	end

	if self._creationExitRequest or self._creationPresetReturn or self._isOpen == false or not self.view or self.view.widget.isClosing then
		return
	end

	local scene = self.avatarScene

	if not scene or scene.expire or mainCtrl.avatarScene ~= scene then
		return
	end

	local request = {
		openData = self.openData,
		view = self.view,
		scene = scene,
		entity = scene:getCurEntity(),
		mainCtrl = mainCtrl,
		mainView = mainCtrl.view,
		mainOpenInfo = mainCtrl._openInfo
	}

	self._creationExitRequest = request

	local function isCurrent()
		return self._creationExitRequest == request and not pg.me and self.openData == request.openData and self.view == request.view and self._isOpen ~= false and not self.view.widget.isClosing and self.avatarScene == scene and not scene.expire and scene:getCurEntity() == request.entity and mainCtrl.avatarScene == scene and mainCtrl.view == request.mainView and mainCtrl._openInfo == request.mainOpenInfo and mainCtrl._isOpen ~= false
	end

	local function cancel()
		if self._creationExitRequest == request then
			self._creationExitRequest = nil
		end
	end

	local function returnToPresets()
		if not isCurrent() then
			cancel()

			return
		end

		self._creationExitRequest = nil
		self._creationPresetReturn = request
		scene.pauseAutoSave = true

		UICtrl.closePanel(self)
	end

	if scene:hasAvatarConfigChanged() or scene:hasAvatarMakeUpConfigChanged() or scene:hasAvatarHairConfigChanged() then
		pg.global.showConfirmMsgRaw(pg.getGameString("FC_QUIT_TITLE"), pg.getGameString("AVATAR_EXIT_CONFIRM_DESC"), returnToPresets, false, cancel, nil, nil, {
			onSupersededCb = cancel
		})
	else
		returnToPresets()
	end
end

function AvatarCtrl:refreshConsoleBarState()
	self:refreshConsoleBarSubState()
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_PinchFace_CameraMove", true)

	local makeupComponent = self.components[AvatarUtils.AVATAR_TYPE.MAKEUP]

	if makeupComponent and self.avatarType == AvatarUtils.AVATAR_TYPE.MAKEUP then
		makeupComponent:refreshMakeupPageConsoleBarState()
	else
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_PinchFace_Choose", true)
	end
end

function AvatarCtrl:refreshConsoleBarSubState()
	if not pg.game.input:isUsingGamepad() then
		return
	end

	local showCameraControl = true

	if CS.XGUI.Navigation.NavManager.Instance and CS.XGUI.Navigation.NavManager.Instance:GetCurrentFocusedItemActionPath() == "Raw/GamepadLeftTrigger" then
		showCameraControl = false
	end

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_PinchFace_CameraZoom", showCameraControl)
end

function AvatarCtrl:onAppearanceOwnershipChanged()
	if self:checkUIClosing() or not pg.me or self.isFeedTrial or not self.openData or self.openData.isFeedTrial or not self.components or not self.view or not self.avatarScene or self.avatarScene.expire then
		return
	end

	local component = self:getCurrentComponent()

	if component and component.onAppearanceOwnershipChanged then
		component:onAppearanceOwnershipChanged()
	end
end

function AvatarCtrl:onShow()
	self:refreshPage()

	if self.openData.isDesignMode and self.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
		if pg.global.avatarMgr and pg.global.avatarMgr.globalStack then
			pg.global.avatarMgr.globalStack:Clear()
		end

		self._hairDesignBaselineRecorded = false

		TimerManager.addNextFrameCb(function()
			self:finalizeHairDesignBaseline()
		end)
	end

	self:syncLookAtButton()

	if self.downloadProgressComponent then
		self.downloadProgressComponent:startRefresh()
	end

	if CS.XGUI.Navigation.NavManager.Instance then
		function self.focusChangedCb()
			self:refreshConsoleBarSubState()
		end

		CS.XGUI.Navigation.NavManager.Instance:AddLuaFocusCursorMovedListener("UI_PinchFaceFocusChanged", self.focusChangedCb)
	end
end

function AvatarCtrl:syncLookAtButton()
	if not self.view or not self.view.lookAtUButton or not self.avatarScene then
		return
	end

	local enable = self.avatarScene:isCameraLookAtEnabled()

	self.view.lookAtUButton.isSelected = enable

	if enable then
		self.avatarScene:switchCameraLookAt(true)
	end
end

function AvatarCtrl:onHide()
	if self.openData and self.openData.isDesignMode and self.openData.avatarType == AvatarUtils.AVATAR_TYPE.HAIR and self.avatarScene then
		self.avatarScene.hasPendingHairDesignChange = self.avatarScene.useAvatarHairCustomDataCache and self.avatarScene:hasAvatarHairConfigChanged()
		self.avatarScene.pendingHairDesignHairId = self.openData.hairId
	end

	if self.downloadProgressComponent then
		self.downloadProgressComponent:stopRefresh()
	end

	for _, component in pairs(self.components) do
		component:onExitPage()
	end

	if CS.XGUI.Navigation.NavManager.Instance and self.focusChangedCb then
		CS.XGUI.Navigation.NavManager.Instance:RemoveLuaFocusCursorMovedListener("UI_PinchFaceFocusChanged")

		self.focusChangedCb = nil
	end
end

local function reportCreationGate(self, result, reason)
	if not pg.me and self.openData and not self.openData.isDesignMode and not self.isFeedTrial then
		pg.global.sdkManager:reportLoadingStep("avatar_finish_gate", result, {
			reason = reason
		})
	end
end

function AvatarCtrl:onNextClicked()
	if self.isFeedTrial then
		self:finishFeedTrial()

		return
	end

	if not self.openData.isDesignMode and pg.game.resourceDownload and pg.game.resourceDownload:isXPartEnabled() then
		local downloadArg = {
			KeyFrom = LuaCSConst.XPartConst.KeyRole2Novice,
			ToScene = LuaCSConst.XPartConst.SceneNovice
		}
		local downloadDetails = pg.game.resourceDownload:getPartDownloadDetailsByArg(downloadArg)

		for _, detail in ipairs(downloadDetails or EMPTY_TABLE) do
			if detail and detail.needDownload then
				pg.global.showBubbleMessageRaw(pg.getGameString("RESOURCE_NOT_DOWNLOADED"))

				return
			end
		end
	end

	self:refreshPreviewDecal()
	self:resetClothesHide()

	if self.openData.isDesignMode then
		return self:finishDesign()
	else
		self:checkServerStart()
	end
end

function AvatarCtrl:finalizeHairDesignBaseline()
	if self._hairDesignBaselineRecorded or not self.openData or not self.openData.isDesignMode or self.openData.avatarType ~= AvatarUtils.AVATAR_TYPE.HAIR or not self.avatarScene then
		return
	end

	if self.openData.preserveHairDesignBaseline and self.avatarScene.useAvatarHairCustomDataCache then
		self._hairDesignBaselineRecorded = true

		self:refreshButtonState()

		return
	end

	local hasPendingChange = self.avatarScene.hasPendingHairDesignChange == true and self.avatarScene.pendingHairDesignHairId == self.openData.hairId and self.avatarScene.useAvatarHairCustomDataCache and self.avatarScene:hasAvatarHairConfigChanged()

	if hasPendingChange then
		self._hairDesignBaselineRecorded = true

		self:refreshButtonState()

		return
	end

	self.avatarScene:recordInitialAvatarConfig()

	self.avatarScene.hasPendingHairDesignChange = false
	self.avatarScene.pendingHairDesignHairId = self.openData.hairId
	self._hairDesignBaselineRecorded = true

	self:refreshButtonState()
end

function AvatarCtrl:initializeAppearancePresetContext()
	local info = self.openData

	if not info or not pg.me or info.isDesignMode ~= true or info.isFeedTrial == true or info.avatarType ~= AvatarUtils.AVATAR_TYPE.FACE then
		return
	end

	local context = info.appearancePresetContext

	if context == nil then
		context = {
			category = "face",
			source = AppearanceFacePresetService.STANDARD_SOURCE
		}
		info.appearancePresetContext = context
	end

	if context.source == AppearanceFacePresetService.STANDARD_SOURCE then
		context.initialAvatarConfig = info.appearancePresetInitialAvatarConfig
	end
end

function AvatarCtrl:isAppearancePresetSource()
	local context = self.openData and self.openData.appearancePresetContext

	return context ~= nil and (context.source == AppearanceFacePresetService.SOURCE or context.source == AppearanceFacePresetService.STANDARD_SOURCE)
end

function AvatarCtrl:isAppearancePresetSessionCurrent(session)
	return session ~= nil and self._appearancePresetSession == session and not session.completed and self.openData == session.openData and self.view ~= nil and self.view == session.view and self._isOpen ~= false and (not self.view.widget or not self.view.widget.isClosing)
end

function AvatarCtrl:reportAppearancePresetError(errorCode, photoOnly)
	local session = self._appearancePresetSession

	if session then
		session.lastError = errorCode
	end

	if errorCode ~= "save_cancelled" then
		logger:warn("Appearance preset failed: %s", tostring(errorCode))

		local textKey = "FAILED"

		if errorCode == "CONTENT_CONTAINS_RICH_TEXT" then
			textKey = errorCode
		elseif photoOnly then
			textKey = "VERIFY_PIC_UPLOAD_FAIL"
		elseif errorCode == "insufficient_items" then
			textKey = "APPEARANCE_PAY_FAIL"
		end

		pg.global.showBubbleMessageRaw(pg.getGameString(textKey), 3)
	end

	return false, errorCode
end

function AvatarCtrl:setAppearancePresetSaveTypeForTest(saveType, slotId, name)
	if not self:isAppearancePresetSource() or not self:isAppearancePresetSessionCurrent(self._appearancePresetSession) then
		return self:reportAppearancePresetError("invalid_preset_context")
	end

	if saveType ~= 1 and saveType ~= 2 then
		return self:reportAppearancePresetError("invalid_save_type")
	end

	local session = self._appearancePresetSession

	if session.saving or session.confirming or session.finishing or session.pendingPhoto or session.selectionDialog then
		return self:reportAppearancePresetError("save_in_progress")
	end

	session.saveType = saveType
	session.slotId = slotId
	session.name = name

	self:refreshButtonState()

	return true
end

function AvatarCtrl:finishAppearancePresetPhoto(session, savedInfo, callback)
	if not self:isAppearancePresetSessionCurrent(session) or session.finishing then
		return false, "invalid_preset_context"
	end

	session.pendingPhoto = savedInfo
	session.finishing = true

	local function isCurrent()
		return self:isAppearancePresetSessionCurrent(session)
	end

	local photoFinished = false

	local function finish(photoSuccess, photoError)
		if photoFinished or not isCurrent() then
			return
		end

		photoFinished = true
		session.finishing = false
		session.photoHandle = nil

		if not session.savedReported then
			session.savedReported = true

			local onSaved = session.openData.onAppearancePresetSaved

			if onSaved then
				onSaved(savedInfo)
			end
		end

		if photoSuccess then
			session.pendingPhoto = nil
			session.completed = true
			session.lastSavedInfo = savedInfo

			pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_SAVE_SUCCESS"), 3)
			self:close()
		else
			self:reportAppearancePresetError(photoError or "photo_failed", true)
		end

		if callback then
			local var_61_0 = callback
			local var_61_1 = true

			if photoSuccess then
				-- block empty
			end

			var_61_0(var_61_1, photoError, savedInfo)
		end
	end

	local synced, syncError = AppearanceFacePresetService.syncAppliedPreview(self.avatarScene, session.appliedEntity)

	if not synced then
		finish(false, syncError)

		return false, syncError
	end

	session.photoHandle = AppearanceFacePresetPhotoService.capture(self, isCurrent, function(handle, captureError)
		if not isCurrent() then
			if handle then
				AppearanceFacePresetPhotoService.cancel(handle)
			end

			return
		end

		if not handle then
			finish(false, captureError)

			return
		end

		session.photoHandle = handle

		local accepted, err = AppearanceFacePresetPhotoService.publish(handle, pg.me, savedInfo, finish)

		if not accepted then
			finish(false, err or "photo_failed")
		end
	end)

	return true
end

function AvatarCtrl:submitAppearancePresetSave(prepared, callback)
	local session = self._appearancePresetSession

	if not prepared or prepared.ctrl ~= self or prepared.session ~= session or pg.me ~= prepared.player or not self:isAppearancePresetSessionCurrent(session) then
		return self:reportAppearancePresetError("invalid_preset_context")
	end

	if session.saving or session.confirming or session.finishing or session.selectionDialog or session.pendingPhoto then
		return self:reportAppearancePresetError("save_in_progress")
	end

	local finished = false

	local function onResult(success, saveError, savedInfo)
		if finished then
			return
		end

		finished = true

		if not self:isAppearancePresetSessionCurrent(session) then
			return
		end

		if success then
			session.appliedEntity = prepared.entity

			self:finishAppearancePresetPhoto(session, savedInfo, callback)
		else
			self:reportAppearancePresetError(saveError)

			local onSaveFailed = session.openData.onAppearancePresetSaveFailed

			if onSaveFailed then
				onSaveFailed(saveError)
			end

			if callback then
				callback(false, saveError)
			end
		end
	end

	for itemId, itemNum in pairs(prepared.costs) do
		if itemNum > ItemUtils.getItemCountById(pg.me, itemId) then
			onResult(false, "insufficient_items")

			return false, "insufficient_items"
		end
	end

	local accepted, saveError = AppearanceFacePresetService.submitPreparedSave(prepared, onResult)

	if not accepted then
		onResult(false, saveError)
	end

	return accepted, saveError
end

function AvatarCtrl:saveAppearancePresetForTest(saveType, slotId, name, callback)
	local session = self._appearancePresetSession
	local errorCode

	if not self:isAppearancePresetSource() or not self:isAppearancePresetSessionCurrent(session) then
		errorCode = "invalid_preset_context"
	elseif saveType ~= 1 and saveType ~= 2 then
		errorCode = "invalid_save_type"
	end

	if errorCode then
		self:reportAppearancePresetError(errorCode)

		if callback then
			callback(false, errorCode)
		end

		return false, errorCode
	end

	if session.pendingPhoto then
		return self:finishAppearancePresetPhoto(session, session.pendingPhoto, callback)
	end

	local prepared, prepareError = AppearanceFacePresetService.prepareSave(self, saveType, slotId, name)

	if not prepared then
		self:reportAppearancePresetError(prepareError)

		if callback then
			callback(false, prepareError)
		end

		return false, prepareError
	end

	local consumeList = {}

	for itemId, itemNum in pairs(prepared.costs) do
		if itemNum > ItemUtils.getItemCountById(pg.me, itemId) then
			self:reportAppearancePresetError("insufficient_items")

			if callback then
				callback(false, "insufficient_items")
			end

			return false, "insufficient_items"
		end

		consumeList[#consumeList + 1] = {
			itemId,
			itemNum
		}
	end

	if #consumeList == 0 then
		return self:submitAppearancePresetSave(prepared, callback)
	end

	session.confirming = prepared

	pg.global.ui.commonUseConfirm:open({
		title = pg.getGameString("SAVE_PRESET"),
		tipTop = pg.getGameString("UNLOCK_DESC"),
		data = consumeList,
		confirmCb = function()
			if not self:isAppearancePresetSessionCurrent(session) or session.confirming ~= prepared then
				return
			end

			session.confirming = nil

			self:submitAppearancePresetSave(prepared, callback)
		end,
		cancelCb = function()
			if session.confirming ~= prepared then
				return
			end

			session.confirming = nil

			if callback then
				callback(false, "save_cancelled")
			end
		end
	})

	return true
end

function AvatarCtrl:openAppearancePresetSaving(defaultSaveType, showSlots)
	local session = self._appearancePresetSession

	if not self:isAppearancePresetSessionCurrent(session) then
		return self:reportAppearancePresetError("invalid_preset_context")
	end

	if session.saving or session.confirming or session.finishing or session.pendingPhoto or session.selectionDialog then
		return self:reportAppearancePresetError("save_in_progress")
	end

	local request = {
		defaultSaveType = defaultSaveType,
		showSlots = showSlots == true,
		allowTypeSelection = not showSlots,
		drafts = {},
		plans = {},
		errors = {},
		avatarScene = self.avatarScene
	}

	for saveType = 1, 2 do
		request.drafts[saveType], request.errors[saveType] = AppearanceFacePresetService.createSaveDraft(self, saveType)
	end

	if not request.drafts[defaultSaveType] then
		return self:reportAppearancePresetError(request.errors[defaultSaveType])
	end

	request.entity = request.drafts[defaultSaveType].entity
	session.selectionDialog = request

	function request.isCurrent()
		return self:isAppearancePresetSessionCurrent(session) and session.selectionDialog == request and self.avatarScene == request.avatarScene and not request.avatarScene.expire and request.avatarScene:getCurEntity() == request.entity
	end

	function request.reportError(err)
		if request.isCurrent() then
			self:reportAppearancePresetError(err)
		end
	end

	function request.getSlots(saveType)
		if not request.isCurrent() then
			return nil, "invalid_preset_context"
		end

		return AppearanceFacePresetService.getSaveSlots(pg.me, saveType)
	end

	function request.prepareSlot(saveType, slotId)
		if not request.isCurrent() then
			return nil, "invalid_preset_context"
		end

		local draft = request.drafts[saveType]

		if not draft then
			return nil, request.errors[saveType] or "invalid_save_type"
		end

		local prepared, err = AppearanceFacePresetService.prepareSaveForSlot(draft, slotId)

		request.plans[saveType], request.errors[saveType] = prepared, err

		return prepared, err
	end

	function request.getPrepared(saveType)
		if not request.isCurrent() then
			return nil, "invalid_preset_context"
		end

		local slots, err = request.getSlots(saveType)

		if not slots then
			return nil, err
		end

		if slots.full then
			return nil, "no_empty_slot"
		end

		local slotId, slotError = AppearanceFacePresetService.resolveSaveSlot(pg.me, session.openData.appearancePresetContext, saveType)

		if not slotId then
			return nil, slotError
		end

		local prepared, prepareError = request.prepareSlot(saveType, slotId)

		if prepared then
			prepared.explicitSlot = false
		end

		return prepared, prepareError
	end

	for saveType = 1, 2 do
		if request.drafts[saveType] then
			request.plans[saveType], request.errors[saveType] = request.getPrepared(saveType)
		end
	end

	function request.confirm(prepared)
		if not request.isCurrent() or request.confirmedPrepared or not prepared or request.plans[prepared.saveType] ~= prepared then
			return false
		end

		request.confirmedPrepared = prepared
		session.saveType = prepared.saveType

		return true
	end

	pg.global.ui:open(UIConst.UI_ID_FACE_PRESET_SAVING, request, nil, function()
		if session.selectionDialog ~= request then
			return
		end

		local current = request.isCurrent()

		session.selectionDialog = nil

		if current and request.confirmedPrepared then
			self:submitAppearancePresetSave(request.confirmedPrepared)
		end
	end)

	return true
end

function AvatarCtrl:finishDesign()
	if pg.me and self.openData.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
		local hairId = self.avatarScene and self.avatarScene:getCurHairSuitId(self.presetKey)

		if not AppearanceOwnershipUIUtils.checkCanCustomize(pg.me, hairId) then
			return
		end
	end

	if self:isAppearancePresetSource() then
		local session = self._appearancePresetSession

		if not self:isAppearancePresetSessionCurrent(session) then
			return self:reportAppearancePresetError("invalid_preset_context")
		end

		if session.saving or session.confirming or session.finishing or session.selectionDialog then
			return self:reportAppearancePresetError("save_in_progress")
		end

		if session.pendingPhoto then
			return self:finishAppearancePresetPhoto(session, session.pendingPhoto)
		end

		local context = session.openData.appearancePresetContext
		local defaultSaveType = context.category == "face" and 1 or context.category == "makeupCustom" and 2

		if not defaultSaveType then
			return self:reportAppearancePresetError("invalid_preset_context")
		end

		local currentConfig, captureError = AppearanceFacePresetService.capture(self, 1)

		if not currentConfig then
			return self:reportAppearancePresetError(captureError)
		end

		local changed, changeError = AppearanceFacePresetUtils.getChangedParts(session.initialAvatarConfig or context.initialAvatarConfig, currentConfig)

		if not changed then
			return self:reportAppearancePresetError(changeError)
		end

		session.saveType = defaultSaveType

		if defaultSaveType == 1 and changed.makeup or defaultSaveType == 2 and changed.bones then
			return self:openAppearancePresetSaving(defaultSaveType)
		end

		local slots, slotError = AppearanceFacePresetService.getSaveSlots(pg.me, defaultSaveType)

		if not slots then
			return self:reportAppearancePresetError(slotError)
		end

		if slots.full or slots.total == 0 and #slots.items > 0 then
			return self:openAppearancePresetSaving(defaultSaveType, true)
		end

		return self:saveAppearancePresetForTest(defaultSaveType)
	end

	if self.openData.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
		local hairComponent = self.components[AvatarUtils.AVATAR_TYPE.HAIR]

		if hairComponent:tryApplyMatchingPreset() then
			return
		end

		local hasChanged = false

		if self.avatarScene and self.avatarScene.useAvatarHairCustomDataCache then
			hasChanged = self.avatarScene:hasAvatarHairConfigChanged()
		end

		if not hasChanged then
			pg.global.ui:close(UIConst.UI_ID_AVATAR)

			return
		end

		local consumes = self.components[AvatarUtils.AVATAR_TYPE.HAIR]:getOperationConsume()

		for itemId, itemNum in pairs(consumes) do
			local ownNum = ItemUtils.getItemCountById(pg.me, itemId)

			if ownNum < itemNum then
				pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_PAY_FAIL"), 3)

				return
			end
		end

		self.components[AvatarUtils.AVATAR_TYPE.HAIR]:saveHairPreset()
	elseif self.openData.avatarType == AvatarUtils.AVATAR_TYPE.FACE then
		return self:reportAppearancePresetError("invalid_preset_context")
	end
end

function AvatarCtrl:checkServerStart()
	if ClientUtils.isServerStartTimeReached() then
		self:finishPinchFace()
	else
		reportCreationGate(self, "blocked", "server_not_open")
		ClientUtils.tryWithLogErrorEx(MaintenanceHelper.requestMaintenanceStatus, UIConst.UI_ID_AVATAR)
	end
end

function AvatarCtrl:finishPinchFace()
	if self._finishingCreation or self:checkUIClosing() then
		return
	end

	local scene = self.avatarScene

	if not scene or scene.expire or not scene:getCurEntity() then
		reportCreationGate(self, "blocked", "preview_not_ready")

		return
	end

	reportCreationGate(self, "waiting", "confirm_requested")
	pg.global.showConfirmMsgRaw(pg.getGameString("FINISH_CREATE_ROLE"), pg.getGameString("FINISH_CREATE_ROLE_TIP"), function()
		self:confirmFinishPinchFace()
	end, false, function()
		reportCreationGate(self, "cancel", "player_declined")
	end)
end

function AvatarCtrl:confirmFinishPinchFace()
	if self._finishingCreation or self:checkUIClosing() then
		return
	end

	local scene = self.avatarScene

	if not scene or scene.expire then
		reportCreationGate(self, "blocked", "preview_scene_missing_after_confirm")

		return
	end

	local entity = scene:getCurEntity()

	if not entity then
		reportCreationGate(self, "blocked", "preview_entity_missing_after_confirm")

		return
	end

	local request = {
		scene = scene,
		entity = entity,
		openData = self.openData
	}

	self._finishingCreation = request

	if not pg.me and not self.openData.isDesignMode and not self.isFeedTrial then
		pg.global.sdkManager:reportLoadingStep("finish_avatar_editor", "success")
	end

	self:releaseCreateRoleTimeline()
	self:prepareCreationLoading(request, function(covered)
		if not self:isCreationFinishCurrent(request) then
			return
		end

		if covered then
			self:startCreationLogin(request)
		else
			self:clearCreationFinish()
		end
	end)
end

function AvatarCtrl:releaseCreateRoleTimeline()
	if not pg.global.ui:checkUIOpen(UIConst.UI_ID_CREATE_ROLE_TIMELINE) then
		return
	end

	local createRoleScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_CREATE_ROLE_SCENE)

	if createRoleScene then
		createRoleScene:releaseForSnapshot()
	end

	pg.game.camera:resetUICameraBlendStack()
	pg.global.ui:close(UIConst.UI_ID_CREATE_ROLE_TIMELINE)
end

function AvatarCtrl:isCreationFinishCurrent(request)
	if self._finishingCreation ~= request then
		return false
	end

	local current = not self:checkUIClosing() and self.openData == request.openData and self.avatarScene == request.scene and not request.scene.expire and request.scene:getCurEntity() == request.entity

	if not current then
		self:clearCreationFinish()
	end

	return current
end

function AvatarCtrl:clearCreationFinish()
	local request = self._finishingCreation

	self._finishingCreation = nil

	self:clearCreationLoadingTransition(request)

	if self._creationLoginTimer then
		self:killTimer(self._creationLoginTimer)
	end

	self._creationLoginTimer = nil

	if request and request.showtimeOpen then
		pg.global.ui:closeImmediately(UIConst.UI_ID_SHOW_TIME)
	end

	if request and request.loadingOpened and not request.loginStarted then
		request.loadingOpened = nil

		if pg.global.ui.avatarLoading._openInfo == request.loadingInfo then
			pg.global.ui:closeImmediately(UIConst.UI_ID_AVATAR_LOADING)
		end
	end
end

function AvatarCtrl:clearCreationLoadingTransition(request)
	local transition = request and request.loadingTransition

	if not transition then
		return
	end

	request.loadingTransition = nil

	if transition.timer then
		self:killTimer(transition.timer)
	end

	if transition.frame then
		TimerManager.delFrameCb(transition.frame)
	end
end

function AvatarCtrl:prepareCreationLoading(request, onCovered)
	if not self:isCreationFinishCurrent(request) then
		onCovered(false)

		return
	end

	if request.loadingTransition or request.enterGame then
		return
	end

	local loading = pg.global.ui.avatarLoading
	local transition = {
		info = {}
	}

	request.loadingTransition = transition
	request.loadingOpened = true
	request.loadingInfo = transition.info

	local function isCurrent()
		return request.loadingTransition == transition and self:isCreationFinishCurrent(request)
	end

	local function isLoadingReady()
		return loading._openInfo == transition.info and loading.view ~= nil and loading:checkUIAssetReady() and not loading:checkUIClosing() and (not request.loadingView or loading.view == request.loadingView)
	end

	local function fail()
		reportCreationGate(self, "failed", "loading_view_not_ready")
		self:clearCreationLoadingTransition(request)

		request.loadingOpened = nil
		request.loadingView = nil

		if loading._openInfo == transition.info then
			pg.global.ui:closeImmediately(UIConst.UI_ID_AVATAR_LOADING)
		end

		onCovered(false)
	end

	reportCreationGate(self, "waiting", "loading_view_requested")
	loading:open(transition.info, function()
		if not isCurrent() then
			return
		end

		if not isLoadingReady() then
			fail()

			return
		end

		if transition.timer or transition.frame then
			return
		end

		request.loadingView = loading.view
		transition.timer = self:startTimer(function()
			transition.timer = nil

			if not isCurrent() then
				return
			end

			if not isLoadingReady() then
				fail()

				return
			end

			transition.frame = TimerManager.addSpecificFrameCb(2, false, function()
				transition.frame = nil

				if not isCurrent() then
					return
				end

				if not isLoadingReady() then
					fail()

					return
				end

				request.enterGame = true

				self:releaseCreateRoleTimeline()
				self:clearCreationLoadingTransition(request)
				onCovered(true)
			end)
		end, 0.5)
	end)
end

function AvatarCtrl:startCreationLogin(request)
	if not self:isCreationFinishCurrent(request) or request.loadingStarted then
		return
	end

	local loading = pg.global.ui.avatarLoading

	if not request.enterGame or loading._openInfo ~= request.loadingInfo or loading.view ~= request.loadingView or not loading:checkUIAssetReady() or loading:checkUIClosing() then
		reportCreationGate(self, "blocked", "loading_view_invalid_before_login")
		self:clearCreationFinish()

		return
	end

	request.loadingStarted = true

	reportCreationGate(self, "success", "loading_view_ready")
	pg.game.avatar:recordHairSnapshotKey(nil)

	self._creationLoginTimer = self:startTimer(function()
		if not self:isCreationFinishCurrent(request) or request.loginStarted then
			return
		end

		self._creationLoginTimer = nil
		request.loginStarted = true

		self:onAdditiveSceneLoaded(function()
			if request.loginIssued then
				return
			end

			request.loginIssued = true

			local arg = {
				KeyFrom = LuaCSConst.XPartConst.KeyRole2Novice,
				ToScene = LuaCSConst.XPartConst.SceneNovice
			}

			require("Core.Client.ClientRepo").loginAgent:loginImp(arg)
		end)
	end, 1.3)
end

function AvatarCtrl:onAdditiveSceneLoaded(callback)
	reportCreationGate(self, "", "save_appearance_started")

	local entity = self.avatarScene:getCurEntity()
	local avatarConfig = AvatarUtils.getCustomDataStringForSave()

	GlobalData.AvatarConfig = compressToStr(avatarConfig)
	GlobalData.AvatarPresetKey = self.presetKey
	GlobalData.TemplateId = pg.game.avatar:getTemplateId(entity)

	pg.game.avatar:recordHairCustomData()
	logger:info("@sxy onAdditiveSceneLoaded avatarConfig", GlobalData.AvatarConfig)
	logger:info("@sxy onAdditiveSceneLoaded avatarPresetKey && templateId", GlobalData.AvatarPresetKey, GlobalData.TemplateId)
	logger:info("@sxy onAdditiveSceneLoaded hair selection", inspect(pg.game.avatar.hairSelection))
	logger:info("@sxy onAdditiveSceneLoaded hair customData is empty", Utils.isEmptyTable(pg.game.avatar.hairCustomData))
	entity.eModel.modelShaderView:HideAllHighLight()

	local presetData = pg.game.avatar:getAvatarPresetData(self.presetKey) or {}
	local body = presetData.body or 0
	local fusionData = pg.game.avatar:getFusionData()
	local faceType = fusionData and 2 or 1
	local rolePreset

	if fusionData then
		local p1 = fusionData.slotUp or 0
		local p2 = fusionData.slotBotLeft or 0
		local p3 = fusionData.slotBotRight or 0

		rolePreset = {
			p1,
			p2,
			p3
		}
	else
		rolePreset = {
			self.presetKey
		}
	end

	local useFusionCount = pg.game.avatar.fusionUseCount or 0
	local startTime = pg.game.avatar.createRoleStartTime or Time.realSecondCache
	local createTime = math.max(0, Time.realSecondCache - startTime)
	local createRoleSuccessParams = {
		role_gender = body,
		role_face_type = faceType,
		use_fusion_face = useFusionCount,
		create_time = createTime,
		role_preset = table.concat(rolePreset, ",")
	}

	LuaUIUtils.sendCustomLog(Const.BILogName.CREATE_ROLE_SUCCESS, createRoleSuccessParams)
	pg.global.sdkManager:trackWeGame(Const.BILogName.CREATE_ROLE_SUCCESS, "success", json.encode(createRoleSuccessParams))

	pg.game.avatar.fusionUseCount = nil
	pg.game.avatar.createRoleStartTime = nil

	pg.global.ui:closeAllUIPanel({
		[UIConst.UI_ID_TIPS] = true,
		[UIConst.UI_ID_AVATAR_LOADING] = true,
		[UIConst.UI_ID_TOPLOGO] = true
	})
	csSDKManager.PatchFlowSDKLog(20011, "LoginCreateRole", "", "")

	if callback then
		callback()
	end
end

function AvatarCtrl:switchComponent(avatarType)
	for type, component in pairs(self.components) do
		if type ~= avatarType then
			component:onExitPage()
		else
			self.avatarType = avatarType

			self.view.uploadUButton.gameObject:SetActiveEx(true)
			self.view.downloadUButton.gameObject:SetActiveEx(true)

			if pg.me then
				self.view.uploadUButton.gameObject:SetActiveEx(true)
			else
				self.view.uploadUButton.gameObject:SetActiveEx(false)
			end

			component:onEnterPage()
		end
	end

	self:hidePlatformLockFunc()
	self:refreshButtonState()
	self.view.consumeUWidget.gameObject:SetActiveEx(self.openData.isDesignMode)
end

function AvatarCtrl:hidePlatformLockFunc()
	local _h = AvatarCtrl._platformHooks

	if _h and _h.shouldShowAvatarShareButtons and _h.shouldShowAvatarShareButtons(self) == false then
		self.view.uploadUButton.gameObject:SetActiveEx(false)
		self.view.downloadUButton.gameObject:SetActiveEx(false)
	end
end

function AvatarCtrl:getCurrentComponent()
	return self.components[self.avatarType]
end

function AvatarCtrl:refreshPage()
	self.view.consumeUWidget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not self.openData.isDesignMode)

	if self.openData.isDesignMode then
		self.view.consumeUWidget.gameObject:SetActiveEx(true)

		local consumes = {}

		if self.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
			self.view.rootUComponent:TryChangePage("tabType", "design")
			self.view.tabUList:SetActiveFastest(false)
			self:switchComponent(self.avatarType)

			local firstDesignList = self.model:getHairFirstDesignList()

			self.view.firstDesignUList:SetList(firstDesignList)

			for index, designInfo in ipairs(firstDesignList) do
				if designInfo.key == self.openData.designType then
					local res, btn = self.view.firstDesignUList:TryGetChildAt(index - 1)

					if res then
						btn:OnClickSimulate()
					end
				end
			end

			consumes = self.components[AvatarUtils.AVATAR_TYPE.HAIR]:getOperationConsume()

			self.view.clothHideUButton:SetActive(false)
		elseif self.avatarType == AvatarUtils.AVATAR_TYPE.FACE then
			self.view.rootUComponent:TryChangePage("tabType", "parts")
			self:refreshTabList()

			consumes = Utils.calculateWsAvatarConfigConsume()
		end

		self:refreshConsumeList(consumes)
	else
		self.view.consumeUWidget.gameObject:SetActiveEx(false)
		self.view.rootUComponent:TryChangePage("tabType", "parts")
		self:refreshTabList()
	end

	if not self.openData.isDesignMode or self.avatarType ~= AvatarUtils.AVATAR_TYPE.HAIR then
		self:refreshButtonState()
	end
end

function AvatarCtrl:refreshNextButton()
	if self:isAppearancePresetSource() then
		self.view.nextUButton:SetActiveFastest(true)
	elseif self.openData.isDesignMode then
		-- block empty
	else
		self.view.nextUButton:SetActiveFastest(true)
	end
end

function AvatarCtrl:refreshConsumeList(consumes)
	local consumeList = {}
	local t = {}

	for k, v in pairs(consumes) do
		table.insert(consumeList, {
			id = k,
			num = v,
			owned = ItemUtils.getItemCountById(pg.me, k)
		})
		table.insert(t, k)
	end

	self.view.listItemsUList:SetList(consumeList)
end

function AvatarCtrl:refreshTabList()
	local tabList = {}

	table.insert(tabList, {
		type = AvatarUtils.AVATAR_TYPE.FACE,
		text = pg.getGameString("CREATE_PLAYER_FACE")
	})
	table.insert(tabList, {
		type = AvatarUtils.AVATAR_TYPE.MAKEUP,
		text = pg.getGameString("CREATE_PLAYER_MAKEUP")
	})

	if not self.openData.isDesignMode then
		table.insert(tabList, {
			type = AvatarUtils.AVATAR_TYPE.HAIR,
			text = pg.getGameString("CREATE_PLAYER_HAIR")
		})
	end

	table.insert(tabList, {
		type = AvatarUtils.AVATAR_TYPE.BODY,
		text = pg.getGameString("CREATE_PLAYER_BODY")
	})
	self.view.tabUList:SetList(tabList)

	local preferType = AvatarUtils.AVATAR_TYPE.FACE
	local context = self.openData and self.openData.appearancePresetContext

	if context and context.category == "makeupCustom" then
		preferType = AvatarUtils.AVATAR_TYPE.MAKEUP
	end

	local tabIndex = 0

	for index, tab in ipairs(tabList) do
		if tab.type == preferType then
			tabIndex = index - 1

			break
		end
	end

	local tabRes, tabBtn = self.view.tabUList:TryGetChildAt(tabIndex)

	if tabRes then
		tabBtn:OnClickSimulate()
	end
end

function AvatarCtrl:refreshButtonState()
	if not self.view then
		return
	end

	local globalStack = pg.global.avatarMgr.globalStack

	self.view.undoUButton.interactable = globalStack:CanBackward()
	self.view.redoUButton.interactable = globalStack:CanForward()
	self.view.resetUButton.interactable = globalStack:CanBackward()

	self:refreshNextButton()

	if self.openData.isDesignMode then
		local hasChanged = false

		if self.openData.avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
			hasChanged = self.avatarScene:hasAvatarHairConfigChanged()

			local consumes = self.components[AvatarUtils.AVATAR_TYPE.HAIR]:getOperationConsume()

			self:refreshConsumeList(consumes)

			hasChanged = hasChanged and next(consumes) ~= nil
		elseif self.openData.avatarType == AvatarUtils.AVATAR_TYPE.FACE then
			hasChanged = self.avatarScene:hasAvatarConfigChanged()
		end

		self.view.consumeUWidget:SetActiveFastest(hasChanged)
	end
end

function AvatarCtrl:finishFeedTrial()
	pg.global.ui.commonConfirm:open({
		desc = "试玩捏脸结束，是否正式进入游戏游玩？",
		title = pg.getGameString("WARNING"),
		okCb = function()
			self:confirmFinishFeedTrial()
		end
	})
end

function AvatarCtrl:confirmFinishFeedTrial()
	AvatarUtils.saveCustomDataToDisk(self.presetKey)
	pg.global.ui.avatarLoading:open()

	if not FeedLogin.login(true) then
		pg.global.ui.avatarLoading:close()
	end
end

function AvatarCtrl:checkSkipBgmAttenuation()
	return true
end

function AvatarCtrl:resetClothesHide()
	if self.clothHide then
		self.clothHide = false
		self.view.clothHideUButton.isSelected = self.clothHide

		self.avatarScene:showClothes(pg.game.avatar:getAvatarPresetData(self.presetKey).defaultSuit)
	end
end

function AvatarCtrl:onVisibleChange(visible)
	if self.avatarScene and self.avatarScene.expire then
		return
	end

	if visible then
		self.avatarScene:registerGesture(self.uid, {
			maskRayBoxTrans = self.view.maskRayBoxTrans
		})

		local component = self:getCurrentComponent()
		local skipRefresh = component and component.skipRefreshOnVisible and component:skipRefreshOnVisible()

		if component and component.refreshComponent and not skipRefresh then
			component:refreshComponent()
		end

		self:finalizeHairDesignBaseline()

		if self.bubbleComponent then
			self.bubbleComponent:initHide()
		end

		self:syncLookAtButton()
		self:refreshButtonState()

		if self._showUIEnabledBubble then
			self._showUIEnabledBubble = nil

			self.bubbleComponent:showToggleState(true, "AVATAR_TOGGLE_UI")
		end
	else
		self.avatarScene:unRegisterGesture(self.uid)
	end
end

function AvatarCtrl:reset()
	pg.global.avatarMgr:Reset()

	local component = self:getCurrentComponent()

	if component and component.refreshComponent then
		component:refreshComponent()
	end

	self:refreshButtonState()
end

function AvatarCtrl:refreshPreviewDecal()
	pg.global.avatarMgr.avatarMakeup:ClearPreviewDecal()
end

return AvatarCtrl
