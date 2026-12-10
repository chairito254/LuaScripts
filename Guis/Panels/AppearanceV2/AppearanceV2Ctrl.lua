-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\AppearanceV2Ctrl.lua

local AppearanceExpiryUIService = require("Utils.AppearanceExpiryUIService")
local AppearanceOwnershipUIUtils = require("Utils.AppearanceOwnershipUIUtils")
local AppearanceWardrobeScrollComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceWardrobeScrollComponent")
local NoticeDef = require("Common.NoticeDef")
local MessageName = require("Const.MessageName")
local RedDotConst = require("Const.RedDotConst")
local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local UICtrl = require("Guis.UICtrl")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local AvatarShareService = require("Guis.Utils.AvatarShareService")
local PetComponent = require("Guis.Panels.AppearanceV2.Component.PetComponent")
local PlayerComponent = require("Guis.Panels.AppearanceV2.Component.PlayerComponent")
local WorkShopHomeComponent = require("Guis.Panels.AppearanceV2.Component.WorkShopHomeComponent")
local PhotoStudioEditComponent = require("Guis.Panels.AppearanceV2.Component.PhotoStudioEditComponent")
local AppearanceV2Ctrl = Class.LightClass("AppearanceV2Ctrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local HotkeyConst = require("Const.HotkeyConst")
local Const = require("Common.Const.Const")
local CommonSwitch = require("Common.CommonSwitch")
local RightInfoComponent = require("Guis.Panels.AppearanceV2.Component.Common.RightInfoComponent")
local FuncMenuListData = require("Data.func_menu_list_data")
local PetJewelryOssCache = require("Utils.PetJewelryOssCache")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local TimerManager = require("Core.Timer.TimerManager")
local ClientUtils = require("Utils.ClientUtils")
local TriggerConst = require("Common.Const.TriggerConst")
local Object = CS.UnityEngine.Object
local APPEARANCE_CLOSE_TWEEN_ID = LuaUIUtils.TweenId("appearanceClose")
local WARDROBE_URL = "$XGUI_Panel/Avatar/Node/UI_Node_Avatar_Accessories_WardrobeNew.prefab"
local OPEN_TYPE_TO_PAGE = {
	Design = "workShopHome",
	Player = "player",
	Photo = "photoStudioEdit",
	Pet = "pet"
}
local APPEARANCE_TAP_TYPE = {
	player = 1,
	workShopHome = 3,
	pet = 2,
	photoStudioEdit = 4
}

AppearanceV2Ctrl.messages = {
	[AppearanceOwnershipUIUtils.CHANGED] = {
		"onAppearanceOwnershipChanged",
		true
	},
	[MessageName.ON_PRESET_SAVE] = {
		"onPresetSave",
		true
	},
	[MessageName.ON_SKELETON_LOADED] = {
		"onModelSkeletonLoaded",
		true
	},
	[MessageName.ON_PART_MODEL_ALL_LOADED] = {
		"onPartModelLoaded",
		true
	},
	[MessageName.SHOP_ON_BUY_ITEMS] = {
		"onBuyItems",
		true
	},
	[MessageName.MONEY_UNBOUND_CHANGE] = {
		"onMoneyChanged",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onMoneyChanged",
		true
	},
	[MessageName.CURRENCY_CHANGE] = {
		"onMoneyChanged",
		true
	},
	[MessageName.EVENT_GET_VITALITY_SCORE] = {
		"onGetVitalityScore",
		true
	},
	[MessageName.ON_AVATAR_FASHION_SCORE_CHANGED] = {
		"onAvatarFashionScoreChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	}
}

function AppearanceV2Ctrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.isClosingPanel = false
	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)
	self.curPresetKey = pg.game.avatar:getPresetKey(pg.me)
	self.entityId = self.curPresetKey
	self.components = {}
	self.curComponent = nil
	self.curComponentName = nil
	self.curPetId = info.curPetId

	self:initComponents()

	self.selectSuitOnOpen = info.selectSuitOnOpen
	self.closeCallback = info.closeCallback
	self.vitalityPhase = info.phase
	self.vitalityThemeId = info.themeId
	self.petScore = info.petScore
	self.petScoreData = info.petScoreData
	self.vitalityEventId = info.vitalityEventId
	self.inVitality = self.vitalityPhase and self.vitalityThemeId
end

function AppearanceV2Ctrl:getPreviewBody()
	local preview = self.avatarScene and self.avatarScene:getPresetData()

	if preview and preview.body then
		return preview.body
	end

	local preset = self.curPresetKey and pg.game.avatar:getAvatarPresetData(self.curPresetKey)

	return preset and preset.body
end

function AppearanceV2Ctrl:addListener()
	local nav = pg.global.navMgr

	if nav then
		nav:AddLuaFocusCursorMovedListener("AppearanceV2_ContentDetails", function()
			self:refreshConsoleBarState()
		end)
	end

	function self.view.btnFashionValueIcon2UButton.luaClick()
		if not pg.global.ui.AvatarAndbook.model.ENTRY_ENABLED then
			return
		end

		pg.global.ui:open(UIConst.UI_ID_AVATAR_ANDBOOK)
	end

	function self.view.backUButton.luaClick()
		self:closePanel()
	end

	self:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel, function()
		self:closePanel()

		return false
	end, self.view.rootUComponent.gameObject, "appearanceEscBind")

	function self.view.titleTabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local name1 = objectReference:GetRefValue("name1")
		local name2 = objectReference:GetRefValue("name2")

		ClientTextUtils.setText(name1, pg.getGameString(data.text))
		ClientTextUtils.setText(name2, pg.getGameString(data.text))

		button.visualInteractable = data.componentName ~= "photoStudioEdit" or PhotographyStudioUtils.checkFunctionEnabled(false)
	end

	function self.view.titleTabUList.luaClick(button, data)
		if data.componentName == "photoStudioEdit" and not PhotographyStudioUtils.checkFunctionEnabled(true) then
			return
		end

		if data.componentName == "pet" then
			PetJewelryOssCache.ensureLoaded(function()
				if not self.components then
					return
				end

				self.view.rootUComponent:TryChangePage("Tab", data.controller)
				self:onTabClicked(data.componentName)
				pg.me:tryClientTrigger(TriggerConst.TRIGGER_TARGET_APPEARANCE_TAP, APPEARANCE_TAP_TYPE[data.componentName], 1)
			end)

			return
		end

		self.view.rootUComponent:TryChangePage("Tab", data.controller)
		self:onTabClicked(data.componentName)
		pg.me:tryClientTrigger(TriggerConst.TRIGGER_TARGET_APPEARANCE_TAP, APPEARANCE_TAP_TYPE[data.componentName], 1)
	end

	LuaUIUtils.setTopCurrencyItemList(self.view.currencyUList, UIConst.UI_ID_APPEARANCE_V2)

	self.petBoneTick = self:startTimer(function()
		if not self.components then
			return
		end

		if self.curComponentName == "pet" then
			local petComponent = self.components.pet

			if petComponent then
				petComponent:updatePetBone()
			end
		elseif self.curComponentName == "player" then
			if not self.components.player.components then
				return
			end

			local playerAccessoryComponent = self.components.player.components.accessory

			if playerAccessoryComponent then
				playerAccessoryComponent:updateBone()
			end
		end
	end, 0, true)

	AvatarUtils.renderPhotographyStudioBackgroundSelector(self.view.backgroundSelectorUSelector)

	function self.view.btnHairTieUButton.luaClick()
		AvatarUtils.toggleHairTie(self.avatarScene, self.view.btnHairTieUButton)
	end
end

function AppearanceV2Ctrl:onDestroy()
	self.wardrobeIntent = nil

	self:cancelWardrobeLoad()

	local nav = pg.global.navMgr

	if nav then
		nav:RemoveLuaFocusCursorMovedListener("AppearanceV2_ContentDetails")
	end

	self._wardrobeDetailsOnlyButtons = nil

	self:clearWardrobeReturnFocus()

	if self.wardrobeScrollComponent then
		self.wardrobeScrollComponent:clear()
	end

	local transition = self._appearanceCloseTransition

	if transition and not transition.completing then
		self:finishAppearanceCloseTransition(0)
	end

	AvatarUtils.cancelHairTie()

	self.avatarScene = nil
	self.model.cacheHairSuitId = nil
	self.isClosingPanel = false
	self.components = nil
	self.curComponent = nil
	self.rightInfoComponent = nil

	UICtrl.onDestroy(self)
end

function AppearanceV2Ctrl:onOpen(info)
	self:finishAppearanceCloseTransition(0)

	self.isClosingPanel = false

	UICtrl.onOpen(self, info)
	self.view.btnFashionValueIcon2UButton:ClearRedDot()
	pg.global.setPreViewRedDot(RedDotConst.RedDotPath.AVATAR_ANDBOOK, self.view.btnFashionValueIcon2UButton, function()
		return pg.global.ui.AvatarAndbook.model:getEntryRedDotStyle()
	end)

	info = info or {}
	self.enterPage = OPEN_TYPE_TO_PAGE[info.openType] or info.enterPage or "player"
	self.enterPhotographyStudioUid = info and info.photographyStudioUid

	if self.enterPage == "photoStudioEdit" and not PhotographyStudioUtils.checkFunctionEnabled(true) then
		self.enterPage = "player"
		self.enterPhotographyStudioUid = nil
	end

	self.avatarScene:addCameraZoomKeyBinding(self.view.gameObject, nil, function()
		return self:isPrivilegePreviewBlockingRotation()
	end)

	local enableCameraMode = info and info.enableCameraMode

	if enableCameraMode then
		self.uiScene:enableCameraMode(self.uiScene.CAMERA.SIMPLE)
	end

	local titleTabList = self.model:getTitleTabList()

	self.view.titleTabUList:SetList(titleTabList)

	local enterTabIndex = 1

	for index, tabInfo in ipairs(titleTabList) do
		if self.enterPage == tabInfo.componentName then
			enterTabIndex = index

			break
		end
	end

	self.enterPage = titleTabList[enterTabIndex].componentName

	local res, tabBtn = self.view.titleTabUList:TryGetChildAt(enterTabIndex - 1)

	if res then
		tabBtn:OnClickSimulate()
	end

	self:trySelectSuitOnOpen()
	AvatarShareService.tryImportFromClipboard()
	ClientTextUtils.setText(self.view.titleShadowUSDFText, pg.getLocalizationText(FuncMenuListData[151].name))

	if self.vitalityPhase then
		self.view.titleTabUList.gameObject:SetActiveEx(false)
	end

	self.view.leftLayoutBoxUWidget:SetNavGroupDefaultItem(self.view.backgroundSelectorUSelector)
end

function AppearanceV2Ctrl:trySelectSuitOnOpen()
	local suitInfo = self.selectSuitOnOpen

	if not suitInfo or not suitInfo.id then
		return
	end

	if self.enterPage ~= "player" then
		return
	end

	local playerComponent = self.components and self.components.player

	if playerComponent and playerComponent.selectSuitOnOpen then
		playerComponent:selectSuitOnOpen(suitInfo)
	end

	self.selectSuitOnOpen = nil
end

function AppearanceV2Ctrl:refreshConsoleBarState()
	local isPhotoStudioTab = self.curComponentName == "photoStudioEdit"
	local enableCameraControl = not isPhotoStudioTab and self.curComponent ~= self.components.workShopHome
	local showInfo = self.curComponentName == "pet" and self.components.pet and self.components.pet.showingAjust and self.model:isPetAccessorySimpleMode() == false
	local nav = pg.global.navMgr
	local focused = nav and nav.CurrentFocusedUContent
	local detailsOnly = focused and self._wardrobeDetailsOnlyButtons and self._wardrobeDetailsOnlyButtons[focused]

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_Accessories_Select", not isPhotoStudioTab and not detailsOnly)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_Accessories_CameraZoom", enableCameraControl)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_Accessories_CameraMove", enableCameraControl)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_Accessories_PetInfo", showInfo)
end

function AppearanceV2Ctrl:clearWardrobeReturnFocus()
	if self._wardrobeReturnFocusFrame then
		self:killTimer(self._wardrobeReturnFocusFrame)

		self._wardrobeReturnFocusFrame = nil
	end

	self._wardrobeReturnFocus = nil
end

function AppearanceV2Ctrl:withWardrobeReturnFocus(callback)
	if not callback then
		return nil
	end

	return function(...)
		self:clearWardrobeReturnFocus()

		local nav = pg.global.navMgr
		local wardrobe = self.view:getWardrobe()
		local focused = nav and nav.CurrentFocusedUContent

		if pg.game.input:isUsingGamepad() and NotNil(focused) and NotNil(wardrobe) then
			local focusedTransform = focused.transform

			while NotNil(focusedTransform) do
				if focusedTransform == wardrobe.transform then
					self._wardrobeReturnFocus = {
						snapshot = nav:SaveFocusStackSnapshot(),
						itemId = self.rightInfoComponent.itemId,
						component = self.curComponent,
						playerComponent = self.components.player.curComponent
					}

					break
				end

				focusedTransform = focusedTransform.parent
			end
		end

		return callback(...)
	end
end

function AppearanceV2Ctrl:suspendWardrobeReturnFocus()
	if self._wardrobeReturnFocus then
		self._wardrobeReturnFocus.suspended = true
	end
end

function AppearanceV2Ctrl:restoreWardrobeReturnFocus()
	local state = self._wardrobeReturnFocus

	if not state or not state.suspended or self._wardrobeReturnFocusFrame then
		return
	end

	self._wardrobeReturnFocusFrame = self:startFrameTimer(function()
		self._wardrobeReturnFocusFrame = nil

		if self._wardrobeReturnFocus ~= state then
			return
		end

		if self:checkUIClosing() or not pg.game.input:isUsingGamepad() or self.curComponent ~= state.component or self.components.player.curComponent ~= state.playerComponent or self.rightInfoComponent.itemId ~= state.itemId then
			self:clearWardrobeReturnFocus()

			return
		end

		local wardrobe = self.view:getWardrobe()

		if not NotNil(wardrobe) or not wardrobe.gameObject.activeInHierarchy then
			return
		end

		self._wardrobeReturnFocus = nil

		local nav = pg.global.navMgr

		if nav then
			nav:RestoreFocusStackSnapshot(state.snapshot)
		end
	end, 1)
end

function AppearanceV2Ctrl:onShow()
	local curEntity = self.avatarScene:getCurEntity()

	if curEntity then
		curEntity.eModel:SetActive(true)
	end

	local player = self.curComponentName == "player" and self.components and self.components.player

	if player and player.suitPoseBound and player.refreshSuitShopPose then
		player:refreshSuitShopPose()
	end

	self:refreshCurrencyList()

	if self.wardrobeIntent and IsNil(self.view:getWardrobe()) then
		self:loadWardrobe()
	end

	local wardrobe = self.view:getWardrobe()

	if NotNil(wardrobe) then
		local list = self.view:getWardrobeRefs().sourceListUList

		self.wardrobeScrollComponent:fit(list, wardrobe)
	end

	self:restoreWardrobeReturnFocus()
end

function AppearanceV2Ctrl:openPhotographyStudioEditor(studioUid)
	if self.curComponentName ~= "photoStudioEdit" or not pg.me:getStudioInfo(studioUid) then
		return
	end

	local component = self.components.photoStudioEdit

	if component.selectedStudioUid ~= studioUid and not component:selectStudioByUid(studioUid) then
		return
	end

	component:onClickEdit()
end

function AppearanceV2Ctrl:isPrivilegePreviewBlockingRotation()
	local component = self.rightInfoComponent and self.rightInfoComponent.privilegeComponent

	return component and component.preview and component.preview._suitPowerInteractionRotationBlocked == true or false
end

function AppearanceV2Ctrl:onVisibleChange(visible)
	if not self.avatarScene then
		return
	end

	if visible then
		self.view.transform.gameObject:SetActiveEx(true)
		self.avatarScene:registerGesture(self.uid, {
			maskRayBoxTrans = self.view.maskRayBoxTransform,
			isModelRotationBlocked = function()
				return self:isPrivilegePreviewBlockingRotation()
			end
		})
		ClientTextUtils.setText(self.view.fashionNumUSDFText, string.format(pg.getGameString("AVATAR_FASHION_TIP_1"), pg.me.fashionScore))
	else
		self:suspendWardrobeReturnFocus()
		self:cancelWardrobeLoad()

		if self._adapterVisibilityState ~= UIConst.UI_ADAPTER_VISIBILITY_STATE.PANEL_COVERED then
			self.avatarScene:cancelAppearanceCameraTransition()
		end

		self.wardrobeScrollComponent:clear()
		self.avatarScene:unRegisterGesture(self.uid)
		self.view.transform.gameObject:SetActiveEx(false)
	end

	if visible then
		self:restoreWardrobeReturnFocus()
	end

	local curEntity = self.avatarScene:getCurEntity()

	if not curEntity or not curEntity.cancelCustomShowPreview then
		return
	end

	if self.components.player then
		self.components.player:onVisibleChange(visible)
	end
end

function AppearanceV2Ctrl:setFootprintEffectVisible(visible)
	local playerComponent = self.components and self.components.player

	if playerComponent then
		playerComponent:setFootprintEffectVisible(visible)
	end
end

function AppearanceV2Ctrl:onTabClicked(componentName)
	local previousComponentName = self.curComponentName
	local instantCamera = previousComponentName ~= nil and previousComponentName ~= componentName and (componentName == "player" or componentName == "pet")

	if self.curComponentName ~= componentName then
		self:clearWardrobeReturnFocus()

		self.wardrobeIntent = nil

		self:cancelWardrobeLoad()

		local wardrobe = self.view:getWardrobe()

		if NotNil(wardrobe) then
			wardrobe.gameObject:SetActiveEx(false)
		end
	end

	self.avatarScene:cancelAppearanceCameraTransition()

	if self.curComponentName ~= componentName and self.rightInfoComponent then
		self.rightInfoComponent:resetPrivilegePreview()
	end

	self.avatarScene:setPhotographyStudioCharactersVisible(componentName == "photoStudioEdit")

	if self.curComponentName == "player" and componentName == "photoStudioEdit" then
		local playerComponent = self.components.player

		if playerComponent and playerComponent.prepareEnterPhotographyStudio then
			playerComponent:prepareEnterPhotographyStudio()
		end
	end

	for name, component in pairs(self.components) do
		if name ~= componentName then
			component:onLeavePage()
		end
	end

	self.curComponent = self.components[componentName]
	self.curComponentName = componentName

	self.curComponent:onEnterPage(instantCamera)

	if instantCamera then
		self.avatarScene:completeAppearanceCameraTransition()
	end

	self:refreshConsoleBarState()
end

function AppearanceV2Ctrl:openFaceTab(category, slotId)
	if not CommonSwitch.APPEARANCE_FACE or not self:checkUIOpen() or self:checkUIClosing() then
		return
	end

	local playerComponent = self.components and self.components.player

	if not playerComponent then
		return
	end

	if self.curComponent ~= playerComponent then
		local titleTabList = self.view.titleTabUList

		for index = 0, titleTabList.itemCount - 1 do
			if titleTabList:GetData(index).componentName == "player" then
				local found, button = titleTabList:TryGetChildAt(index)

				if found then
					button:OnClickSimulate()
				end

				break
			end
		end
	end

	if self.curComponent == playerComponent then
		local faceComponent = playerComponent.components.face

		playerComponent:focusTab(faceComponent.TEXT_KEY.FACE_TAB)

		if category and faceComponent.selectPresetCategory then
			faceComponent:selectPresetCategory(category, slotId)
		end
	end
end

function AppearanceV2Ctrl:close()
	self:closePanel(true)
end

function AppearanceV2Ctrl:closeImmediately()
	self:closePanel(true)
end

function AppearanceV2Ctrl:checkUIClosing()
	return self.isClosingPanel or UICtrl.checkUIClosing(self)
end

function AppearanceV2Ctrl:finishAppearanceCloseTransition(duration)
	local transition = self._appearanceCloseTransition

	if not transition then
		return
	end

	if duration > 0 and NotNil(transition.cover) then
		if transition.releasing then
			return
		end

		transition.releasing = true
		transition.timeoutId = TimerManager.addTimer(duration + 0.2, function()
			if self._appearanceCloseTransition == transition then
				self:finishAppearanceCloseTransition(0)
			end
		end)

		DoTweenAnimMgr.DoAlpha(transition.cover, APPEARANCE_CLOSE_TWEEN_ID, 0, duration, 0, CS.DG.Tweening.Ease.OutQuad, function()
			if self._appearanceCloseTransition == transition then
				self:finishAppearanceCloseTransition(0)
			end
		end)

		return
	end

	self._appearanceCloseTransition = nil

	if transition.frameId then
		TimerManager.delFrameCb(transition.frameId)
	end

	if transition.timeoutId then
		TimerManager.removeTimer(transition.timeoutId)
	end

	if NotNil(transition.coverObject) then
		ClientUtils.tryWithLogError(function()
			DoTweenAnimMgr.Kill(transition.coverObject, APPEARANCE_CLOSE_TWEEN_ID, false)
			transition.coverObject:SetActiveEx(false)
		end)
		ClientUtils.tryWithLogErrorEx(Object.Destroy, transition.coverObject)
	end

	if transition.inputSuppressed and self.view == transition.view and NotNil(transition.view.widget) then
		ClientUtils.tryWithLogError(function()
			transition.view.widget.visibility = CS.XGUI.EVisibility[transition.visibilityName]
		end)
	end
end

function AppearanceV2Ctrl:startAppearanceCloseTransition()
	local blackChange = self.adapter.blackChange
	local template = blackChange and blackChange.view and blackChange.view.blackImage

	if not self:checkUIVisible() or not self:needBlackChangeOnClose() or IsNil(template) or not template.gameObject.activeInHierarchy then
		return false
	end

	local transition = {
		view = self.view
	}

	self._appearanceCloseTransition = transition

	local created = ClientUtils.tryWithLogError(function()
		transition.coverObject = Object.Instantiate(template.gameObject, template.transform.parent, false)
		transition.coverObject.name = "AppearanceCloseCover"
		transition.cover = transition.coverObject:GetComponent(typeof(CS.XGUI.UImage))
		transition.cover.renderOpacity = 0
		transition.cover.visibility = CS.XGUI.EVisibility.HitTestInvisible

		transition.coverObject.transform:SetAsLastSibling()
		transition.coverObject:SetActiveEx(true)

		transition.visibilityName = self.view.widget.visibility:ToString()
		self.view.widget.visibility = CS.XGUI.EVisibility.HitTestInvisible
		transition.inputSuppressed = true
	end)

	if not created then
		self:finishAppearanceCloseTransition(0)

		return false
	end

	self:clearDeferredUISceneActivation()
	self:clearBlackTimer()
	self:_refreshGameTimeStatusOnClose()

	local function onCovered()
		if self._appearanceCloseTransition ~= transition or transition.frameId then
			return
		end

		transition.frameId = TimerManager.addSpecificFrameCb(2, false, function()
			if self._appearanceCloseTransition ~= transition then
				return
			end

			transition.frameId = nil

			if self.view ~= transition.view then
				self:finishAppearanceCloseTransition(0)

				return
			end

			if IsNil(transition.cover) or not transition.coverObject.activeInHierarchy then
				self:closePanel(true)

				return
			end

			if transition.cover.renderOpacity < 1 then
				return
			end

			if transition.timeoutId then
				TimerManager.removeTimer(transition.timeoutId)

				transition.timeoutId = nil
			end

			transition.completing = true

			self:closeAppearancePanelImmediately()

			if self._appearanceCloseTransition ~= transition then
				return
			end

			transition.frameId = TimerManager.addSpecificFrameCb(4, false, function()
				if self._appearanceCloseTransition ~= transition then
					return
				end

				transition.frameId = nil

				self:finishAppearanceCloseTransition(0.3)
			end)
		end)
	end

	transition.timeoutId = TimerManager.addTimer(0.5, function()
		if self._appearanceCloseTransition ~= transition then
			return
		end

		transition.timeoutId = nil

		if IsNil(transition.cover) or not transition.coverObject.activeInHierarchy then
			self:closePanel(true)

			return
		end

		DoTweenAnimMgr.Kill(transition.coverObject, APPEARANCE_CLOSE_TWEEN_ID, false)

		transition.cover.renderOpacity = 1

		onCovered()
	end)

	DoTweenAnimMgr.DoAlpha(transition.cover, APPEARANCE_CLOSE_TWEEN_ID, 1, 0.1, 0, CS.DG.Tweening.Ease.OutQuad, onCovered)

	return true
end

function AppearanceV2Ctrl:closePanel(immediately)
	immediately = immediately == true

	if self._appearanceCloseCleanupRunning then
		return
	end

	if immediately then
		self:finishAppearanceCloseTransition(0)
	elseif self.isClosingPanel and self._appearanceCloseTransition then
		return
	end

	self.isClosingPanel = true

	self:cancelWardrobeLoad()

	if not immediately and self:startAppearanceCloseTransition() then
		return
	end

	self:closeAppearancePanelImmediately()
end

function AppearanceV2Ctrl:closeAppearancePanelImmediately()
	if self._appearanceCloseCleanupRunning then
		return
	end

	self._appearanceCloseCleanupRunning = true
	self.isClosingPanel = true

	local closeCallback = self.closeCallback

	self.closeCallback = nil

	local ok, err = xpcall(function()
		if self.rightInfoComponent then
			self.rightInfoComponent:resetPrivilegePreview()
		end

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_PHOTOGRAPHY_STUDIO_EDIT) then
			pg.global.ui:closeImmediately(UIConst.UI_ID_PHOTOGRAPHY_STUDIO_EDIT)
		end

		if self.components then
			for _, component in pairs(self.components) do
				if component and component.destroy then
					component:destroy()
				end
			end
		end

		if self.inVitality and self.model and self.model.clearTryAccessData then
			self.model:clearTryAccessData()
		end

		local avatarScene = self.avatarScene

		if avatarScene and avatarScene.getAllEntities then
			local entities = avatarScene:getAllEntities()

			if entities then
				for key, entity in pairs(entities) do
					if entity and entity.syncToServer and key ~= "dummy" then
						entity:syncToServer()

						local appearanceCustomizationComponent = entity.appearanceCustomization

						if appearanceCustomizationComponent and not appearanceCustomizationComponent.disposed then
							local saved, saveError = appearanceCustomizationComponent.tailorComponent:submit()

							if not saved then
								print("appearance tailor save failed: " .. tostring(saveError))
								pg.global.showBubbleMessage(NoticeDef.APPEARANCE_FAIL)
							end
						end
					end
				end
			end
		end

		if pg.global.avatarMgr then
			pg.global.avatarMgr:ClearAvatar()
		end

		pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.APPEARANCE)
	end, debug.traceback)

	if not ok then
		print("[AppearanceV2Ctrl] closePanel cleanup failed:", err)
	end

	ClientUtils.tryWithLogErrorEx(self.tryDestroyUIScene, self)
	ClientUtils.tryWithLogErrorEx(UICtrl.closeImmediately, self)

	self._appearanceCloseCleanupRunning = false

	if closeCallback then
		ClientUtils.tryWithLogError(closeCallback)
	end
end

function AppearanceV2Ctrl:onAppearanceOwnershipChanged()
	if self:checkUIClosing() or self.isClosingPanel or not self.view or not self.curComponent or not self.curComponent.refreshPage then
		return
	end

	local entity = self.avatarScene and self.avatarScene:getEntity(self.entityId)

	if AppearanceExpiryUIService.repairEntity(entity) then
		self.avatarScene:previewCustomShow(self.entityId, nil, false)
	end

	if self.curComponent.onAppearanceOwnershipChanged then
		self.curComponent:onAppearanceOwnershipChanged()
	else
		self:refreshPage(true)
	end
end

function AppearanceV2Ctrl:refreshPage(ignoreSelectFirst, itemId)
	if not self.curComponent then
		return
	end

	self.curComponent:refreshPage(ignoreSelectFirst, itemId)
end

function AppearanceV2Ctrl:onModelSkeletonLoaded()
	if self.curComponent and self.curComponent.onModelSkeletonLoaded then
		self.curComponent:onModelSkeletonLoaded()
	end
end

function AppearanceV2Ctrl:onPartModelLoaded()
	if self.curComponent and self.curComponent.onPartModelLoaded then
		self.curComponent:onPartModelLoaded()
	end
end

function AppearanceV2Ctrl:initComponents()
	self.wardrobeScrollComponent = AppearanceWardrobeScrollComponent.new(self)

	local defaultPetId = pg.me:getAvatarFirstOrDefaultPetId()

	self.rightInfoComponent = RightInfoComponent.new(self)
	self.components.pet = PetComponent.new(self, self.view.playerTransform, {
		petId = self.curPetId or defaultPetId
	})
	self.components.player = PlayerComponent.new(self, self.view.playerTransform)
	self.components.workShopHome = WorkShopHomeComponent.new(self, self.view.workShopTransform)
	self.components.photoStudioEdit = PhotoStudioEditComponent.new(self, self.view.photographRoomTransform)
end

function AppearanceV2Ctrl:onBuyItems(data)
	if self.curComponent and self.curComponent.onBuyItems then
		self.curComponent:onBuyItems(data)
	end
end

function AppearanceV2Ctrl:onMoneyChanged(data)
	self:refreshCurrencyList()
	AppearanceExpiryUIService.markDirty(pg.me)
end

function AppearanceV2Ctrl:onGetVitalityScore(data)
	if self.isClosingPanel then
		return
	end

	local pInfo = pg.me:getPetInfo(self.curPetId)
	local argsData = {}

	argsData.petScoreData = self.petScoreData
	argsData.accessoryScoreData = self.components.pet.accessoryScoreData
	argsData.entityId = pInfo.templateId
	argsData.petId = self.curPetId
	argsData.tryAccessData = self.model:getTryAccessData()

	pg.global.ui:close(UIConst.UI_ID_PETEVENT_PETCHOICE)
	self:closePanel(true)
	self.adapter:blackFadeIn(0.05)
	pg.global.ui:open(UIConst.UI_ID_PETEVENT_SETTLEMENT, argsData)
end

function AppearanceV2Ctrl:onInputDeviceChanged(deviceType)
	if not pg.game.input:isUsingGamepad() then
		self:clearWardrobeReturnFocus()
	end
end

function AppearanceV2Ctrl:refreshCurrencyList()
	LuaUIUtils.setTopCurrencyItemList(self.view.currencyUList, UIConst.UI_ID_APPEARANCE_V2)
end

function AppearanceV2Ctrl:onPresetSave(info)
	local res, tabBtn = self.view.titleTabUList:TryGetChildAt(0)

	if res then
		tabBtn:OnClickSimulate()

		if self.playerComponent then
			self.playerComponent:focusTab(info.tabName)
		end

		if self.playerComponent and self.playerComponent:checkUIShow() then
			self.playerComponent:refreshPreset(info.tabName)
		end
	end
end

function AppearanceV2Ctrl:onAvatarFashionScoreChanged(info)
	ClientTextUtils.setText(self.view.fashionNumUSDFText, string.format(pg.getGameString("AVATAR_FASHION_TIP_1"), info.newValue))
end

function AppearanceV2Ctrl:delayRefreshDecal()
	return
end

function AppearanceV2Ctrl:passToRightInfoComponent(originCmp, extra)
	if self.inVitality then
		return
	end

	if not self.rightInfoComponent then
		return
	end

	local _, statePage = originCmp:TryGetCurrentPage("State")
	local objectReference = self.view.playerTransform:GetComponent("ObjectReference")
	local rightTransform = objectReference:GetRefValue("rightTransform")

	if not rightTransform or IsNil(rightTransform.gameObject) then
		return
	end

	local showWardrobe = statePage == self.model.RIGHT_INFO_CMP_STATE_PAGE_INDEX.Detail

	self.view.wardrobeUContainer.transform.parent.gameObject:SetActiveEx(showWardrobe)

	if not showWardrobe then
		self.wardrobeIntent = nil

		self:cancelWardrobeLoad()
		rightTransform.gameObject:SetActiveEx(true)

		local wardrobe = self.view:getWardrobe()

		if NotNil(wardrobe) then
			wardrobe.gameObject:SetActiveEx(false)
		end

		self:suspendWardrobeReturnFocus()

		return
	end

	self.wardrobeIntent = {
		origin = originCmp,
		extra = extra,
		objectReference = objectReference,
		rightTransform = rightTransform
	}

	self:loadWardrobe()
end

function AppearanceV2Ctrl:cancelWardrobeLoad()
	if not self.wardrobeLoading then
		return
	end

	self.wardrobeLoading = false

	UIContainerAsyncUtils.hide(self.view and self.view.wardrobeUContainer)
end

function AppearanceV2Ctrl:loadWardrobe()
	local view = self.view

	if not view or view._destroyed or self:checkUIClosing() or self._visible == false or self.isClosingPanel or not self.wardrobeIntent or self.wardrobeLoading then
		return
	end

	local wardrobe = view:getWardrobe()

	if NotNil(wardrobe) then
		self:applyWardrobeIntent(wardrobe)

		return
	end

	self.wardrobeLoading = true

	local container = view.wardrobeUContainer

	UIContainerAsyncUtils.load(container, WARDROBE_URL, function()
		return self.view == view and not view._destroyed and not self:checkUIClosing() and self._visible ~= false and not self.isClosingPanel and self.wardrobeLoading and self.wardrobeIntent ~= nil
	end, function(content)
		self.wardrobeLoading = false

		view:bindWardrobeContent(content)
		self:applyWardrobeIntent(content)
	end, function()
		self.wardrobeLoading = false
	end)
end

function AppearanceV2Ctrl:applyWardrobeIntent(wardrobe)
	local intent = self.wardrobeIntent

	if not intent or IsNil(intent.origin) or IsNil(intent.rightTransform) then
		return
	end

	local _, statePage = intent.origin:TryGetCurrentPage("State")

	if statePage ~= self.model.RIGHT_INFO_CMP_STATE_PAGE_INDEX.Detail then
		return
	end

	local _, detailPage = intent.origin:TryGetCurrentPage("detail")
	local _, btnTypePage = intent.origin:TryGetCurrentPage("BtnType")

	intent.rightTransform.gameObject:SetActiveEx(false)
	wardrobe.gameObject:SetActiveEx(true)
	self.rightInfoComponent:dealPassedControllers(detailPage, btnTypePage, wardrobe, intent.objectReference, intent.extra)
	self.rightInfoComponent:forceRenderSetList(wardrobe)
	self:restoreWardrobeReturnFocus()
end

return AppearanceV2Ctrl
