-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomelandEditor\\HomelandEditorCtrl.lua

local HudDistanceUIComponent = require("Guis.Helper.HudDistanceUIComponent")
local HudDistanceConst = require("Const.HudDistanceConst")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local logger = require("Core.Log.LoggerManager").getLogger("HomelandEditorCtrl")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ItemData = require("Data.item_data")
local ItemSourceData = require("Data.item_source_data")
local PetResearchContentData = require("Data.pet_research_content_data")
local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local HomelandItemListComponent = require("Guis.Panels.HomelandEditor.Component.HomelandItemListComponent")
local HomelandViewCtrlComponent = require("Guis.Panels.HomelandEditor.Component.HomelandViewCtrlComponent")
local HomelandEditorTopListComponent = require("Guis.Panels.HomelandEditor.Component.HomelandEditorTopListComponent")
local HomeObjectData = require("Data.home_object_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local MessageName = require("Const.MessageName")
local ClientUtils = require("Utils.ClientUtils")
local ClientConst = require("Const.ClientConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local HotkeyConst = require("Const.HotkeyConst")
local NoticeDef = require("Common.NoticeDef")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetResearchUtils = require("Guis.Utils.PetResearchUtils")
local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")
local HomelandConfigData = require("Data.homeland_config_data")
local HomeTypeData = require("Data.home_type_data")
local CallbackHandler = require("Core.Common.CallbackHandler")
local AreaData = require("Data.homeland_area_data")
local ClientHomelandUtils = require("Utils.ClientHomelandUtils")
local HomeBlueprintConst = require("Common.Const.HomeBlueprintConst")
local AudioConst = require("Const.AudioConst")
local AddressDataConst = require("Const.AddressDataConst")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local HomeSeasonSkinResourceData = require("Data.home_season_skin_resource_data")
local HomelandEditType = {
	PlaceOrnament = 1,
	None = 0
}
local HomelandEditorCtrl = Class.LightClass("HomelandEditorCtrl", UICtrl)

HomelandEditorCtrl.messages = {
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onItemChanged",
		true
	},
	[MessageName.HOMELAND_ITEM_MAP_CHANGED] = {
		"onItemChanged",
		true
	},
	[MessageName.HOMELAND_ORNAMENT_CHANGED] = {
		"onOrnamentChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.HOMELAND_STATHOMECAR_ORNAMENT_CHANGED] = {
		"onStatHomeCarOrnamentChanged",
		true
	},
	[MessageName.HOMELAND_STAT_HOMELAND_ORNAMENT_CHANGED] = {
		"onStatHomeLandOrnamentChanged",
		true
	},
	[MessageName.HOMELAND_PETS_CHANGE] = {
		"refreshPetList",
		true
	},
	[MessageName.HOMELAND_EDITOR_SETTING_REFRESH] = {
		"refreshTopList",
		true
	},
	[MessageName.HOMELAND_EDITOR_LOAD_REFRESH] = {
		"refreshLoad",
		true
	},
	[MessageName.HOMELAND_BLUEPRINT_BUILD_RESULT] = {
		"onBlueprintBuild",
		true
	},
	[MessageName.HOMELAND_DRAWING_UNLOCK_CHANGED] = {
		"onDrawingUnlockChanged",
		true
	},
	[MessageName.HOMELAND_WISH_STAR_CHANGED] = {
		"onHomelandWishStarChanged",
		true
	}
}
HomelandEditorCtrl.displayMode = 0
HomelandEditorCtrl.cameraHeight = 1
HomelandEditorCtrl.lastSelectionInfoMap = {}

function HomelandEditorCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	info = info or {}
	self.editor = info.editor or pg.game.home.editor
	self.carGroup = info.carGroup
	self.editType = HomelandEditType.None
	self.areaId = info.areaId
	self.restorePreviewTimerId = nil
	self.deferRestorePreview = false
	self.composeDetailRequestVersion = 0

	if pg.global.ui:runPlatformByMobile() then
		self.hudDistanceComponent = HudDistanceUIComponent.new(self, self.view.moveJoyStickObjectRef.transform, {
			group = HudDistanceConst.GROUPS[1]
		})
	end

	self:initEditArea()

	self.viewCtrlComponent = HomelandViewCtrlComponent(self, self.view.simpleViewCtrl, {
		joyStick = self.view.moveJoyStick
	})

	function self.viewCtrlComponent.onWallDisplayModeChanged()
		self.editor:setCameraHeightLimit(self.cameraHeight)
	end

	self.viewCtrlComponent:setKeyHintInfo("HudHomelandEdit", "HudHomelandEdit")

	self.itemListComponent = HomelandItemListComponent(self, self.view.bottomWidget, {
		carGroup = self.carGroup,
		dragView = self.view.simpleViewCtrl:GetComponent("UComponent")
	})

	local globalEditComponentConfig = {
		editor = self.editor,
		getIsMultiSelectFunc = function()
			return false
		end,
		onMultiSelectFunc = function(switch)
			pg.global.ui.homelandMultiSelect:open({
				editor = self.editor,
				carGroup = self.carGroup,
				areaId = self.areaId
			})
		end
	}

	self.globalEditingComponent = HomelandEditorTopListComponent(self, self.view.globalEditingUWidget, globalEditComponentConfig)

	function self.viewCtrlComponent.onSelectEnt(ent)
		self.itemListComponent.uWidget:TryChangePage("FoldList", 0)
		self:selectEntity(ent)
	end

	self.editor:setEditArea(self.areaId)
	self.editor:setEnableEdit(self.uid, true)
	self.viewCtrlComponent:initCameraHeight()

	if not self.carGroup and self.areaId == Const.HOMELAND_AREA_TYPE.BUILD then
		self.editor:setDisplayHideMode(self.displayMode)
		self.editor:refreshHeightHide()
	end

	self.viewCtrlComponent:loadDecorateControls(self.refreshBuildControls)
	self:refreshEnvSimulateInfo()
	self:refreshDetailWindow()
	self:refreshLoadValue()

	function self.view.btnAreaUButton.luaRenderTooltip(btn, tipPanel)
		local objectReference = tipPanel:GetComponent("ObjectReference")
		local txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")
		local limitData = ClientHomelandUtils.getHomelandLoadValueLimit(self.areaId, self.carGroup)

		ClientTextUtils.setText(txtNumUSDFText, self.progressText or "0/" .. limitData)

		local txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")

		if self.carGroup then
			ClientTextUtils.setText(txtTitleUSDFText, pg.getGameString("HOME_CAMP"))
		elseif AreaData[self.areaId] and AreaData[self.areaId].name then
			ClientTextUtils.setText(txtTitleUSDFText, ClientTextUtils.getLocalizationText(AreaData[self.areaId].name))
		end
	end
end

function HomelandEditorCtrl:refreshConsoleBarState(expand)
	local available = not expand and self.viewCtrlComponent and self.viewCtrlComponent:canUseGamepadCamera() or false

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("HomelandEditor_Expand", available)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("HomelandEditor_CameraHeight", available)
end

function HomelandEditorCtrl:getSelectionRecordKey()
	local areaId = self.areaId or 0

	if self.carGroup then
		return "car:" .. tostring(self.carGroup.playerUID) .. ":" .. tostring(self.carGroup.campId) .. ":" .. tostring(self.carGroup.placeId) .. ":" .. tostring(areaId)
	end

	return "homeland:" .. tostring(areaId)
end

function HomelandEditorCtrl:getOrCreateLastSelectionInfo()
	local recordKey = self:getSelectionRecordKey()
	local selectionInfo = HomelandEditorCtrl.lastSelectionInfoMap[recordKey]

	if not selectionInfo then
		selectionInfo = {}
		HomelandEditorCtrl.lastSelectionInfoMap[recordKey] = selectionInfo
	end

	return selectionInfo
end

function HomelandEditorCtrl:getLastSelectionInfo()
	return HomelandEditorCtrl.lastSelectionInfoMap[self:getSelectionRecordKey()]
end

function HomelandEditorCtrl:clearLastItemSelection(itemId)
	local recordKey = self:getSelectionRecordKey()
	local selectionInfo = HomelandEditorCtrl.lastSelectionInfoMap[recordKey]

	if selectionInfo and selectionInfo.itemId == itemId then
		HomelandEditorCtrl.lastSelectionInfoMap[recordKey] = nil
	end
end

function HomelandEditorCtrl:clearLastComposeSelection(sourceType, blueprintId)
	local recordKey = self:getSelectionRecordKey()
	local selectionInfo = HomelandEditorCtrl.lastSelectionInfoMap[recordKey]
	local composeInfo = selectionInfo and selectionInfo.composeInfo
	local isSameCompose = composeInfo and composeInfo.sourceType == sourceType and composeInfo.blueprintId == blueprintId

	if isSameCompose then
		HomelandEditorCtrl.lastSelectionInfoMap[recordKey] = nil
	end
end

function HomelandEditorCtrl:cancelRestorePreviewTimer()
	if not self.restorePreviewTimerId then
		return
	end

	self:killTimer(self.restorePreviewTimerId)

	self.restorePreviewTimerId = nil
end

function HomelandEditorCtrl:invalidateComposeDetailRequest()
	self.composeDetailRequestVersion = self.composeDetailRequestVersion + 1
end

function HomelandEditorCtrl:refreshLoad()
	self:refreshLoadValue()
end

function HomelandEditorCtrl:onBlueprintBuild(response)
	if response and response.flag == true then
		pg.game.audio:triggerEvent(AudioConst.EVENT_HOME_ARCHITECTURE_PLACE)
	end
end

function HomelandEditorCtrl:refreshLoadProgressValue(data)
	self.view.progressUProgress.minValue = 0
	self.view.progressUProgress.maxValue = 1

	local progress = math.clamp(data, 0, 1)

	self.view.progressUProgress.value = progress
end

function HomelandEditorCtrl:refreshLoadProgressColor(data)
	if data <= 0.6 then
		self.view.btnAreaUButton:TryChangePage("Load", 0)
	elseif data <= 0.9 then
		self.view.btnAreaUButton:TryChangePage("Load", 1)
	else
		self.view.btnAreaUButton:TryChangePage("Load", 2)
	end
end

function HomelandEditorCtrl:refreshLoadType()
	if self.carGroup then
		self.view.btnAreaUButton:TryChangePage("Type", 2)

		return
	end

	if self.areaId == 0 then
		self.view.btnAreaUButton:TryChangePage("Type", 0)
	else
		self.view.btnAreaUButton:TryChangePage("Type", 1)
	end
end

function HomelandEditorCtrl:refreshLoadValue()
	local limitData = ClientHomelandUtils.getHomelandLoadValueLimit(self.areaId, self.carGroup)
	local progress = 0

	if self.carGroup then
		local campCarEnt = self.carGroup.campCarEnt

		if campCarEnt then
			local campCarLoadValue = campCarEnt.CampCarLoadValue or 0

			progress = campCarLoadValue / limitData
			self.progressText = campCarLoadValue .. "/" .. limitData
		end
	elseif pg.space.homeAreaStats and pg.space.homeAreaStats[self.areaId] then
		local loadValue = pg.space.homeAreaStats[self.areaId].loadValue

		progress = loadValue / limitData
		self.progressText = loadValue .. "/" .. limitData
	end

	self:refreshLoadProgressColor(progress)
	self:refreshLoadProgressValue(progress)
	self:refreshLoadType()
end

function HomelandEditorCtrl:onOpen(info)
	info = info or {}

	local areaId = info.areaId

	if areaId == nil and not self.carGroup then
		areaId = pg.game.home:getNearestAreaId(pg.me:getPosition(), true)
	end

	if areaId ~= nil and areaId ~= self.areaId then
		self.areaId = areaId

		self.editor:setEditArea(self.areaId)
		self:refreshBuildControls(true)
		self:refreshTopWidgetVisibility()
		self.itemListComponent:updateHomeListData()
		self:refreshLoadValue()
	end

	local openType = info.type
	local openSubType = info.subType

	if openType then
		self.itemListComponent:setSelectTypeSubType(openType, openSubType)
	end
end

function HomelandEditorCtrl:onPostOpen(info, isReOpen)
	HomelandEditorCtrl.super.onPostOpen(self, info, isReOpen)

	if self.carGroup and pg.game.homeCar then
		pg.game.homeCar:startHomeCampSnapshotSchedule(self.carGroup)
	end

	self:cancelRestorePreviewTimer()
	self:invalidateComposeDetailRequest()

	info = info or {}

	if info.type then
		return
	end

	local selectionInfo = self:getLastSelectionInfo()

	if not selectionInfo then
		return
	end

	local composeInfo = selectionInfo.composeInfo

	if composeInfo then
		self.itemListComponent:locateCompose(composeInfo.sourceType, composeInfo.blueprintId)
	elseif selectionInfo.itemId then
		local itemId = selectionInfo.itemId

		self.deferRestorePreview = true

		local located = self.itemListComponent:locateItem(itemId)

		self.deferRestorePreview = false

		if located then
			self:refreshRestoreItemPreviewAfterCameraTransition(itemId)
		else
			self:clearLastItemSelection(itemId)
		end
	end
end

function HomelandEditorCtrl:refreshRestoreItemPreviewAfterCameraTransition(itemId)
	self:cancelRestorePreviewTimer()

	local blendTime = self.editor.rootCameraMode.cameraMode.blendTime

	self.restorePreviewTimerId = self:startTimer(function()
		self.restorePreviewTimerId = nil

		local selectionUnchanged = self._isOpen and self._curVisible and self.curItemId == itemId and self.curComposeData == nil

		if not selectionUnchanged then
			return
		end

		self.curPreviewId = nil

		self:refreshPreviewPrefab()
	end, blendTime)
end

function HomelandEditorCtrl:checkUILockCursor()
	if pg.game.input:isUsingGamepad() then
		return self.itemListComponent and self.itemListComponent.isExpand
	end

	return HomelandEditorCtrl.super.checkUILockCursor(self)
end

function HomelandEditorCtrl:checkUIShowVirtualMouseCursor()
	if pg.game.input:isUsingGamepad() then
		local group = pg.global.navMgr.CurrentFocusedGroupName

		return (not self.itemListComponent or not self.itemListComponent.isExpand) and group ~= "LeftTop" and group ~= "CenterTop" and (not self.viewCtrlComponent or not self.viewCtrlComponent.gamepadCameraModifier)
	end

	return false
end

function HomelandEditorCtrl:onDestroy()
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("HomelandEditor_Expand", false)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("HomelandEditor_CameraHeight", false)

	if self.carGroup and pg.game.homeCar then
		pg.game.homeCar:stopHomeCampSnapshotSchedule(self.carGroup)
	end

	self:cancelRestorePreviewTimer()
	self:invalidateComposeDetailRequest()

	self.deferRestorePreview = false
	self.homeCoinItemTable = {}
	self.btnFavoriteUButton = nil
	self.progressPressContainerUContainer = nil
	self.curItemId = nil
	self.curComposeData = nil
	self.curPreviewComposeData = nil
	self.petId = nil
	self.itemListComponent = nil
	self.viewCtrlComponent = nil
	self.progressText = nil

	if self.editor then
		self.cameraHeight = self.editor.cameraHeightLimit

		if not self.carGroup and self.areaId == Const.HOMELAND_AREA_TYPE.BUILD then
			self.displayMode = self.editor.displayHideMode
		end

		self.editor:destroyPreviewObject()
		self.editor:setDisplayHideMode(0)
		self.editor:refreshHeightHide()
		self.editor:setEnableEdit(self.uid, false)
	end

	UICtrl.onDestroy(self)
end

function HomelandEditorCtrl:addListener()
	function self.view.btnBack.luaClick()
		self:close()
	end

	function self.view.placeBtn.luaClick()
		local valid = self:onPlaceBtnClick()

		if valid then
			-- block empty
		end
	end

	function self.view.getBtn.luaClick()
		self:onGetBtnClick()
	end

	function self.view.btnDownUButton.luaClick()
		if self.itemListComponent.isExpand then
			self.itemListComponent:setExpand(false)
		end
	end

	local closeBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "closeBind")

	closeBind.isVirtual = true
	closeBind.priority = 0
	closeBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.KeyBoardCancel

	function closeBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:close()
		end
	end

	local placeBind = self.view.placeBtn:GetComponent("KeyBindingPro")

	placeBind.actionPath = "Hud/HomelandPlace"

	function self.view.listCurrencyUList.luaRenderItem(button, index, data)
		self.homeCoinItemTable[data.itemId] = button

		LuaUIUtils.setTopCurrencyItem(button, data.itemId)
	end

	local currencyData = {}

	table.insert(currencyData, {
		itemId = Const.HomeCoinItemId
	})
	table.insert(currencyData, {
		itemId = Const.HomeDecCoinItemId
	})

	self.homeCoinItemTable = {}

	self.view.listCurrencyUList:SetList(currencyData)

	local objectReference = self.view.itemInfo:GetComponent("ObjectReference")

	self.btnFavoriteUButton = objectReference:GetRefValue("btnFavoriteUButton")

	function self.btnFavoriteUButton.luaClick()
		self:onFavoriteButtonClick()
	end

	if self.view.btnInfoUButton then
		self.view.btnInfoUButton:SetActive(true)

		function self.view.btnInfoUButton.luaClick()
			self:onInfoButtonClick()
		end
	end

	self:initConsoleKeys()
	self:addNavFocusListener(CallbackHandler(self, "onNavFocusChange"))
end

function HomelandEditorCtrl:initEditArea()
	if not self.areaId then
		if not self.carGroup then
			self.areaId = pg.game.home:getNearestAreaId(pg.me:getPosition(), true)
		else
			self.areaId = 0
		end
	end
end

function HomelandEditorCtrl:onQuitBtnClick()
	self:close()
end

function HomelandEditorCtrl:getWhiteList()
	local whiteList = {}

	whiteList[UIConst.UI_ID_HOMELAND_EDITOR_TOPLOGO] = true

	return whiteList
end

function HomelandEditorCtrl:onSelectItem(itemId, keepComposeRequest)
	self:cancelRestorePreviewTimer()

	if not keepComposeRequest then
		self:invalidateComposeDetailRequest()
	end

	if itemId then
		local selectionInfo = self:getOrCreateLastSelectionInfo()

		selectionInfo.itemId = itemId
		selectionInfo.composeInfo = nil
		self.curComposeData = nil

		if self.view and self.view.furnitureComposeUContainer then
			self.view.furnitureComposeUContainer:SetActive(false)
		end
	end

	local itemChanged = self.curItemId ~= itemId

	self.curItemId = itemId

	self:refreshDetailWindow()

	if itemId and itemChanged then
		self.view.itemDescScroll:GoToPos(Vector2.zero, true)
	end
end

function HomelandEditorCtrl:selectItem(itemId)
	self.itemListComponent:selectItem(itemId, false)
end

function HomelandEditorCtrl:refreshFurnitureTimeState()
	self.itemListComponent:refreshFurnitureTimeState()
end

function HomelandEditorCtrl:selectEntity(selectEnt)
	self:selectItem(nil)

	if self.curComposeData then
		self:closeComposeDetail()
	end

	if selectEnt then
		if Utils.isHomePet(selectEnt) then
			local petInfo = pg.space.pets[selectEnt.id]

			if petInfo then
				if Utils.checkHomePetStateValid(petInfo, pg.space) then
					pg.global.ui.homelandPlacement:open({
						editType = ClientConst.HomeEditType.UpdatePet,
						entity = selectEnt,
						petId = selectEnt.id,
						editor = self.editor,
						areaId = self.areaId,
						carGroup = self.carGroup
					})
				else
					pg.global.showBubbleMessage(NoticeDef.HOMELAND_PET_IN_REST)
				end
			end
		elseif selectEnt.canEntEdit and selectEnt:canEntEdit() then
			logger:info("xzt selectEntity 8888888", selectEnt.areaId, self.areaId)

			if not self.areaId or selectEnt.areaId == self.areaId then
				local homeSpace = pg.me and pg.me.space

				if self.carGroup then
					homeSpace = self.carGroup.campCarEnt
				end

				local blueprintBuildGroupOrnamentId

				if homeSpace and homeSpace.getHomeBlueprintBuildGroupByOrnamentId then
					local groupIndex = homeSpace:getHomeBlueprintBuildGroupByOrnamentId(selectEnt.ornamentId)

					if groupIndex then
						blueprintBuildGroupOrnamentId = selectEnt.ornamentId
					end
				end

				local editEntities = ClientHomelandUtils.collectOrnamentEditGroupEntities({
					selectEnt
				}, {
					editor = self.editor,
					areaId = self.areaId,
					homeSpace = homeSpace,
					getEntity = function(ornamentId)
						return self:getOrnamentEnt(ornamentId)
					end
				})

				pg.game.audio:triggerEvent(AudioConst.EVENT_HOME_ARCHITECTURE_SELECT)

				if #editEntities > 1 then
					pg.global.ui.homelandPlacement:open({
						editType = ClientConst.HomeEditType.UpdateOrnament,
						entities = editEntities,
						selectedEntity = selectEnt,
						editor = self.editor,
						areaId = self.areaId,
						carGroup = self.carGroup,
						blueprintBuildGroupOrnamentId = blueprintBuildGroupOrnamentId
					})
				else
					pg.global.ui.homelandPlacement:open({
						editType = ClientConst.HomeEditType.UpdateOrnament,
						entity = selectEnt,
						editor = self.editor,
						areaId = self.areaId,
						carGroup = self.carGroup,
						blueprintBuildGroupOrnamentId = blueprintBuildGroupOrnamentId
					})
				end
			end
		end
	end
end

function HomelandEditorCtrl:getOrnamentEnt(ornamentId)
	if self.carGroup then
		return self.carGroup:getHomeEntity(ornamentId)
	end

	return pg.game.home:getHomeEntity(ornamentId)
end

function HomelandEditorCtrl:onVisibleChange(visible)
	if visible then
		if not self.carGroup and self.areaId == Const.HOMELAND_AREA_TYPE.BUILD then
			self.displayMode = self.editor.displayHideMode
		end

		self:refreshBuildControls(true)
		self.viewCtrlComponent:refreshCameraHeight()
	end

	self:refreshPreviewPrefab()
	self:updateCurrencyData()
	self:refreshLoadValue()
end

function HomelandEditorCtrl:checkVirtualMouseHoverSnapEnabled()
	local isItemListExpand = self.itemListComponent and self.itemListComponent.isExpand

	return not isItemListExpand
end

function HomelandEditorCtrl:updateCurrencyData()
	self.view.listCurrencyUList:RefreshList()
end

function HomelandEditorCtrl:showItemCost(buyMoneyType, costNum)
	if not buyMoneyType or not costNum then
		return
	end

	if self.homeCoinItemTable and not IsNil(self.homeCoinItemTable[buyMoneyType]) then
		local button = self.homeCoinItemTable[buyMoneyType]
		local objectReference = button:GetComponent("ObjectReference")
		local reduceUContainer = objectReference:GetRefValue("reduceUContainer")

		self:showItemCostAnim(reduceUContainer, buyMoneyType, costNum)
	end
end

function HomelandEditorCtrl:showItemCostAnim(container, buyMoneyType, costNum)
	if not container then
		return
	end

	if not container:CheckURLLoaded() then
		container:LoadDefaultUrlManually(function()
			self:showItemCostAnim(container, buyMoneyType, costNum)
		end)
	else
		local objectReference = container.content:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local textNumberUSDFText = objectReference:GetRefValue("textNumberUSDFText")

		iconUImage.url = LuaUIUtils.getIconByItemId(buyMoneyType)

		ClientTextUtils.setText(textNumberUSDFText, costNum)
		container:SetActive(false)
		container:SetActive(true)
		self:startTimer(function()
			if not IsNil(container) then
				container:SetActive(false)
			end
		end, 2)
	end
end

function HomelandEditorCtrl:refreshPreviewPrefab()
	if self.deferRestorePreview then
		return
	end

	local targetItemId = self.curItemId
	local targetComposeData = self.curComposeData
	local screenPos

	if self.itemListComponent and self.itemListComponent.curDragItemId then
		targetItemId = self.itemListComponent.curDragItemId
		targetComposeData = nil
		screenPos = self.itemListComponent.curDragItemPos
	end

	if not self._curVisible then
		targetItemId = nil
		targetComposeData = nil
	end

	if self.curPreviewId ~= targetItemId or self.curPreviewComposeData ~= targetComposeData then
		self.curPreviewId = targetItemId
		self.curPreviewComposeData = targetComposeData

		if targetItemId then
			self.editor:createPreviewObject(targetItemId, nil, screenPos)
		elseif targetComposeData then
			self.editor:createBlueprintPreviewObject(targetComposeData)
		else
			self.editor:destroyPreviewObject()
		end
	elseif screenPos then
		self.editor:updatePreviewObjectPosition(screenPos)
	end
end

function HomelandEditorCtrl:refreshPetDetailWindow(data)
	local requestPetId = data.id

	self.petId = requestPetId

	if not self.view.petInfoUContainer:CheckURLLoaded() then
		self.view.petInfoUContainer:LoadDefaultUrlManually(function()
			self.view:registerPetDetail(self.view.petInfoUContainer.content)
			self:onPetDetailLoad()

			if self.petId == requestPetId and self:isPetInCurrentEditArea(requestPetId) then
				self:showPetDetail(data)
			end
		end)
	elseif self:isPetInCurrentEditArea(requestPetId) then
		self:showPetDetail(data)
	else
		self:closePetDetail()
	end
end

function HomelandEditorCtrl:refreshComposeDetailWindow(data)
	self.composeDetailRequestVersion = self.composeDetailRequestVersion + 1

	local requestVersion = self.composeDetailRequestVersion

	if not self.view.furnitureComposeUContainer:CheckURLLoaded() then
		self.view.furnitureComposeUContainer:LoadDefaultUrlManually(function()
			self.view:registerComposeDetail(self.view.furnitureComposeUContainer.content)

			if requestVersion == self.composeDetailRequestVersion and self._isOpen then
				self:showComposeDetail(data)
			end
		end)
	else
		self:showComposeDetail(data)
	end
end

function HomelandEditorCtrl:refreshPetList()
	if self.itemListComponent then
		self.itemListComponent:refreshPetList()
	end
end

function HomelandEditorCtrl:onHomelandWishStarChanged()
	if not self.petId or not self.view or not self.view.petInfoUContainer or not self.view.petInfoUContainer:CheckURLLoaded() or not self.view.petInfoContent or not self:isPetInCurrentEditArea(self.petId) then
		return
	end

	local petInfo = pg.space and pg.space.pets and pg.space.pets[self.petId]

	if petInfo then
		LuaUIUtils.refreshHomeWishingStarOutput(self.view.petInfoContent:GetComponent("ObjectReference"), petInfo)
	end
end

function HomelandEditorCtrl:isPetInCurrentEditArea(petId)
	local space = pg.space

	if not space or not space.pets[petId] then
		return false
	end

	local areaId = space.petBoxMap and space.petBoxMap:getPetIndex(petId)

	if areaId == nil then
		areaId = HomeLandUtils.getHomePetAreaId(space, petId)
	end

	return areaId == self:getEditAreaId()
end

function HomelandEditorCtrl:refreshTopList(data)
	if self.globalEditingComponent then
		self.globalEditingComponent:refreshTopList()
	end
end

function HomelandEditorCtrl:onPetDetailLoad()
	function self.view.accessListUList.luaRenderItem(button, _, d)
		LuaUIUtils.renderRenderAccess(button, d)
	end

	function self.view.abilityListUList.luaRenderItem(button, _, itemData)
		LuaUIUtils.renderHomeAbility(button, itemData.id, itemData.level)
	end

	function self.view.btnPositionUButton.luaClick()
		self:posToCurPet()
	end

	function self.view.btnEditUButton.luaClick()
		local ent = pg.getEntity(self.petId)

		if ent then
			self:selectEntity(ent)
		end
	end
end

function HomelandEditorCtrl:posToCurPet()
	if not self.petId then
		return
	end

	local petInfo = pg.space.pets[self.petId]

	if petInfo and not Utils.checkHomePetStateValid(petInfo, pg.space) then
		pg.global.showBubbleMessage(NoticeDef.HOMELAND_PET_IN_REST)

		return
	end

	local selectEnt = pg.getEntity(self.petId)

	if selectEnt then
		self.editor:moveCameraToEditEntity(selectEnt)
	end
end

function HomelandEditorCtrl:closePetDetail()
	self.view.petInfoUContainer:SetActive(false)

	self.petId = nil
end

function HomelandEditorCtrl:closeItemDetail()
	self.view.itemInfo:SetActive(false)
end

function HomelandEditorCtrl:closeComposeDetail()
	self:invalidateComposeDetailRequest()
	self.view.furnitureComposeUContainer:SetActive(false)

	self.curComposeData = nil

	self:refreshPreviewPrefab()
end

function HomelandEditorCtrl:showComposeDetail(data)
	if not data then
		return
	end

	self.curComposeData = data

	if data.sourceType and data._id then
		local selectionInfo = self:getOrCreateLastSelectionInfo()

		selectionInfo.itemId = nil
		selectionInfo.composeInfo = {
			sourceType = data.sourceType,
			blueprintId = tostring(data._id)
		}
	end

	if self.itemListComponent then
		self.itemListComponent:selectItem(nil, true, true)
	else
		self.curItemId = nil

		self:refreshPreviewPrefab()
	end

	self.view.furnitureComposeUContainer:SetActive(true)

	local nameText = data.name or ""
	local descText = data.desc or ""

	if data.sourceType == UIConst.HOME_DESIGN_MODE.SYSTEMDESIGN then
		nameText = pg.getLocalizationText(nameText)
		descText = pg.getLocalizationText(descText)
	end

	ClientTextUtils.setText(self.view.txtNameUSDFText, nameText or "")
	ClientTextUtils.setText(self.view.txtTypeUSDFText, pg.getGameString("HOMELAND_COMPOSE_PLACE_TYPE"))

	local areaId = data.areaId or 0
	local areaData = AreaData[areaId] or {}

	ClientTextUtils.setText(self.view.txtDetailsUSDFText, ClientTextUtils.getLocalizationText(areaData.name))
	self.view.txtDetailsUSDFText:SetActive(false)
	self.view.txtTypeUSDFText:SetActive(false)
	ClientTextUtils.setText(self.view.txtBtnSetUSDFText, pg.getGameString("HOME_PET_PLACE"))
	ClientTextUtils.setText(self.view.txtLivabilityValueUSDFText, data.comfortValue or 0)
	ClientTextUtils.setText(self.view.txtLoadValueUSDFText, data.loadValue or 0)
	ClientTextUtils.setText(self.view.txtTiteSizeUSDFText, pg.getGameString("HOMELAND_COMPOSE_SIZE"))

	local rangeSize = data.size

	if not rangeSize or #rangeSize == 0 then
		rangeSize = {
			0,
			0,
			0
		}
	end

	ClientTextUtils.setText(self.view.txtSizeNumUSDFText, rangeSize[1] .. "×" .. rangeSize[2] .. "×" .. rangeSize[3])
	ClientTextUtils.setText(self.view.txtDescUSDFText, descText)

	self.view.iconComposeUImage.url = AddressDataConst.UI_HOME_COMPOSE_ICON

	function self.view.btnViewUButton.luaClick()
		local homeIdList = {}

		for _, info in ipairs(data.ornaments or EMPTY_TABLE) do
			if info.homeId then
				table.insert(homeIdList, info.homeId)
			end
		end

		pg.global.ui.homelandFurnitureComposeDetail:open({
			designIndex = data.sourceType,
			composeIndex = UIConst.HOME_COMPOSE_MODE.COMBINATION,
			carGroup = self.carGroup,
			detailData = {
				homeIdList = homeIdList,
				rangeSize = rangeSize,
				loadValue = data.loadValue,
				comfortValue = data.comfortValue,
				code = data._id or "",
				name = nameText,
				description = descText,
				ownerName = data.ownerName,
				coverImageKeys = data.coverImageKeys,
				image = data.image
			}
		})
	end

	function self.view.btnPlaceUButton.luaClick()
		self:placeComposeBlueprint(data)
	end
end

function HomelandEditorCtrl:placeComposeBlueprint(data)
	if self.itemListComponent and not self.itemListComponent:isComposeAreaAllowed(data) then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_COMPOSE_AREA_NOT_MATCH"))

		return false
	end

	local ornaments = data and data.ornaments

	if type(ornaments) ~= "table" or #ornaments <= 0 then
		pg.me:showBlueprintNotice(Const.HOME_BLUEPRINT_OP_RETURN_CODE.ERROR_PARAM)

		return false
	end

	for _, ornamentInfo in ipairs(ornaments) do
		local homeId = ornamentInfo and ornamentInfo.homeId

		if not homeId or not HomeObjectData[homeId] then
			pg.me:showBlueprintNotice(Const.HOME_BLUEPRINT_OP_RETURN_CODE.ERROR_PARAM)

			return false
		end
	end

	if not self.itemListComponent then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_COMPOSE_FURNITURE_NOT_ENOUGH"))

		return false
	end

	if self.itemListComponent:getComposePlaceCount(data) <= 0 then
		local furnitureState = ClientHomelandUtils.checkComposeFurnitureEnough(data)

		if furnitureState ~= ClientHomelandUtils.ComposeFurnitureState.Replaceable then
			pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_COMPOSE_FURNITURE_NOT_ENOUGH"))

			return false
		end
	end

	local sourceType = data.sourceType

	if sourceType ~= HomeBlueprintConst.SOURCE_TYPE.UPLOADED and sourceType ~= HomeBlueprintConst.SOURCE_TYPE.SYSTEM and sourceType ~= HomeBlueprintConst.SOURCE_TYPE.SAVED_OTHER then
		pg.me:showBlueprintNotice(Const.HOME_BLUEPRINT_OP_RETURN_CODE.ERROR_PARAM)

		return false
	end

	local blueprintId = data._id

	if blueprintId == nil or tostring(blueprintId) == "" then
		pg.me:showBlueprintNotice(Const.HOME_BLUEPRINT_OP_RETURN_CODE.ERROR_PARAM)

		return false
	end

	local initPosition, initRotation

	if self.editor.previewEntity then
		initPosition = self.editor.previewEntity:getPosition():Clone()
		initRotation = self.editor.previewEntity:getRotation():Clone()
	end

	self:closeComposeDetail()
	pg.global.ui.homelandPlacement:open({
		isBlueprintPlace = true,
		editType = ClientConst.HomeEditType.PlaceOrnament,
		blueprintData = data,
		sourceType = sourceType,
		blueprintId = tostring(blueprintId),
		initPosition = initPosition,
		initRotation = initRotation,
		editor = self.editor,
		areaId = self.areaId,
		carGroup = self.carGroup
	})

	return true
end

function HomelandEditorCtrl:showPetDetail(data)
	self.petId = data.id

	local petId = self.petId
	local petInfo = pg.me.space.pets[petId]
	local templateId = petInfo.templateId

	function self.view.btnLiveUButton.luaRenderTooltip(btn, com)
		local objectReference = com.transform:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(txtNameUSDFText, pg.getGameString("HOMELAND_COMFORT_TIP"))
	end

	ClientTextUtils.setText(self.view.txtTitleLiveUSDFText, pg.getGameString("HOMELAND_COMPOSE_LIVE_VALUE") .. ":")
	ClientTextUtils.setText(self.view.txtNumLiveUSDFText, ClientHomelandUtils.getPetComfortValueById(data.id))
	LuaUIUtils.bindHomeWishingStarOutput(self.view.petInfoContent:GetComponent("ObjectReference"), data)
	ClientTextUtils.setText(self.view.txtDetailUSDFText, PetResearchContentData[data.templateId] ~= nil and pg.getLocalizationText(PetResearchContentData[data.templateId].desc) or "EMPTY")
	ClientTextUtils.setText(self.view.beenText, pg.getFormatText(pg.getGameString("BEEN_WITH"), math.round((Time.secondCache * 1000 - data.time) / 1000 / 3600 / 24)))

	local displayBookNumberText = "No.???"

	if data.bookNum and data.bookNum < 9000 then
		local displayNumber, isCustomNumber = PetResearchUtils.getDisplayNumberByTemplateId(data.templateId)

		displayNumber = displayNumber ~= "" and displayNumber or data.bookNum
		displayBookNumberText = isCustomNumber and displayNumber or string.format("No.%s", displayNumber)
	end

	ClientTextUtils.setText(self.view.textNO, displayBookNumberText)
	LuaUIUtils.setTalentBtn(self.view.btnTalentUButton, data.breedTalent)

	local formName = LuaUIUtils.getPetFormName(templateId)

	ClientTextUtils.setText(self.view.infoPetName, formName)

	local label = data.label
	local isBoss = Utils.isLabelElite(label)
	local isShiny = Utils.isLabelShiny(label)
	local isVariant = Utils.isLabelVariant(label)

	if isShiny then
		self.view.petInfoContent:TryChangePage("isFlash", 1)
	else
		self.view.petInfoContent:TryChangePage("isFlash", 0)
	end

	self.view.petInfoContent:TryChangePage("isBoss", isBoss and 1 or 0)
	self.view.petInfoContent:TryChangePage("isChange", isVariant and 1 or 0)
	self.view.accessListUList:SetList(data.breedTalent)
	self.view.abilityListUList:SetList(LuaUIUtils.getHomeAbilityData(templateId))
	self.view.petInfoUContainer:SetActive(true)

	if data.gender == Const.GENDER_TYPE_MALE then
		self.view.petInfoContent:TryChangePage("Gender", 0)
	elseif data.gender == Const.GENDER_TYPE_FEMALE then
		self.view.petInfoContent:TryChangePage("Gender", 1)
	else
		self.view.petInfoContent:TryChangePage("Gender", 2)
	end

	if data.customName and data.customName ~= "" then
		ClientTextUtils.setText(self.view.infoPetNameExtra, data.customName)

		if isVariant then
			ClientTextUtils.setText(self.view.nameShineUSDFText, data.customName)
			ClientTextUtils.setText(self.view.nameShineUSDFText1, data.customName)
		end
	else
		local nameTxt = pg.getLocalizationText(data.name)

		ClientTextUtils.setText(self.view.infoPetNameExtra, nameTxt)
		ClientTextUtils.setText(self.view.nameShineUSDFText, nameTxt)
		ClientTextUtils.setText(self.view.nameShineUSDFText1, nameTxt)
	end
end

function HomelandEditorCtrl:getFavList()
	if self.carGroup then
		return pg.me.favoriteCarOrnamentList
	end

	return pg.me.favoriteOrnamentList
end

function HomelandEditorCtrl:refreshDetailWindow()
	local templateId = self.curItemId

	self:refreshPreviewPrefab()

	if not templateId then
		self.view.itemInfo:SetActive(false)
		self.view.listCurrencyUList:SetActive(true)

		return
	end

	local itemData = ItemData[templateId] or {}

	self.view.itemInfo:SetActive(true)
	self.view.listCurrencyUList:SetActive(false)
	self.view.itemInfo:TryChangePage("Quality", itemData.quality)

	local objectReference = self.view.itemInfo:GetComponent("ObjectReference")
	local txtName = objectReference:GetRefValue("txtName")
	local icon = objectReference:GetRefValue("icon")
	local placeType = objectReference:GetRefValue("placeType")
	local artTitle = objectReference:GetRefValue("artTitle")
	local artNum = objectReference:GetRefValue("artNum")
	local descScroll = self.view.itemDescScroll
	local txtSpaceTipsUSDFText = objectReference:GetRefValue("txtSpaceTipsUSDFText")
	local textSpaceUSDFText = objectReference:GetRefValue("textSpaceUSDFText")
	local objectInfo = HomeObjectData[templateId] or {}

	self.isFavorite = false

	local favList = self:getFavList()

	if favList then
		for _, favItemId in pairs(favList) do
			if favItemId == self.curItemId then
				self.isFavorite = true

				break
			end
		end
	end

	local homeTypeData = HomeTypeData[objectInfo.type]

	if homeTypeData.disableFav then
		self.btnFavoriteUButton:SetActive(false)
	else
		self.btnFavoriteUButton:SetActive(true)
	end

	self.btnFavoriteUButton:TryChangePage("enable", self.isFavorite and 1 or 0)
	ClientTextUtils.setText(txtSpaceTipsUSDFText, pg.getGameString("HOME_PET_PLACE"))
	artTitle:SetActive(false)
	artNum:SetActive(false)
	ClientTextUtils.setText(txtName, pg.getLocalizationText(objectInfo.name))

	icon.url = LuaUIUtils.getIconByItemId(templateId)

	ClientTextUtils.setText(placeType, self:getPlaceTypeText(objectInfo.landType))

	local descRef = descScroll.content:GetComponent("ObjectReference")
	local numBox = descRef:GetRefValue("numBox")
	local numBox2 = descRef:GetRefValue("numBox2")
	local desc1 = descRef:GetRefValue("desc1")
	local desc2 = descRef:GetRefValue("desc2")
	local detailUComponent = descRef:GetRefValue("detailUComponent")
	local drawingSourceTree = descRef:GetRefValue("drawingSourceTree")
	local titleUSDFText = descRef:GetRefValue("titleUSDFText")
	local btnArrowUButton = descRef:GetRefValue("btnSourceArrowUButton")

	ClientTextUtils.setText(titleUSDFText, pg.getGameString("HOME_BOOK_GET_METHOD"))
	numBox:SetActive(false)
	numBox2:SetActive(false)

	local descText = pg.getLocalizationText(objectInfo.desc or "")
	local seasonCollectionTipText, seasonId = LuaUIUtils.getHomeSeasonCollectionTipText(templateId)

	self.view.itemInfo:TryChangePage("SeasonCrops", seasonCollectionTipText and 1 or 0)

	if seasonCollectionTipText then
		local seasonSkin = HomeSeasonSkinResourceData[seasonId]

		objectReference:GetRefValue("imgBgSeasonUImage").url = seasonSkin and seasonSkin.orderImage

		ClientTextUtils.setText(objectReference:GetRefValue("txtCropsNumUSDFText"), seasonCollectionTipText)
	end

	ClientTextUtils.setText(desc2, descText)

	local unlockState = ClientHomelandUtils.getFurnitureUnlockState(templateId, false)

	desc1:SetActive(unlockState.isLocked)
	ClientTextUtils.setText(desc1, pg.getFormatText("<style=Debuff>{0}</style>", unlockState.lockText))

	local drawingSourceList = {}

	if unlockState.lockType == ClientHomelandUtils.HomelandUnlockType.Drawing then
		drawingSourceList = ClientHomelandUtils.getDrawingSourceList(unlockState.unlockItemId)

		ClientTextUtils.setText(titleUSDFText, ClientHomelandUtils.getDrawingSourceTitle(true))
	end

	detailUComponent:TryChangePage("OpenGetWay", #drawingSourceList > 0 and 1 or 0)
	self:renderSourceTree(drawingSourceTree, btnArrowUButton, drawingSourceList)

	local maxNum = self:getOrnamentMaxPlaceNum(templateId)
	local numValid = true

	if maxNum then
		numBox:SetActive(true)

		local numTitle = descRef:GetRefValue("numTitleUSDFText")
		local numText = descRef:GetRefValue("numValueUSDFText")

		ClientTextUtils.setText(numTitle, pg.getGameString("HOMELAND_MAX_PLACE_NUM"))

		local placeItemCount = self:getOrnamentCurPlaceNum(templateId)
		local numInfo = placeItemCount .. "/" .. maxNum

		if maxNum <= placeItemCount then
			numValid = false
			numInfo = pg.getFormatText("<style=Debuff>{0}</style>", placeItemCount) .. "/" .. maxNum
		end

		ClientTextUtils.setText(numText, numInfo)
	end

	if numValid then
		local itemCount = ClientUtils.getItemCountById(templateId)

		if pg.me:isInSelfHomeland() then
			itemCount = itemCount + ClientUtils.getHomelandItemCountById(templateId)
		end

		numValid = itemCount > 0
	end

	local costItemId = objectInfo.buyMoneyType
	local costItemNum = objectInfo.buyMoneyNum

	if not costItemId or not costItemNum then
		self.view.getBtn.interactable = false
	else
		self.view.getBtn.interactable = ClientHomelandUtils.isFurnitureHiddenInStore(templateId) or ClientHomelandUtils.getFurnitureBuyQuota(templateId) > 0
	end

	local load = ClientHomelandUtils.getLoadValueById(templateId)
	local comfort = ClientHomelandUtils.getComfortValueById(templateId)

	self.txtLoadValueUSDFText = descRef:GetRefValue("txtLoadValueUSDFText")
	self.txtLivabilityValueUSDFText = descRef:GetRefValue("txtLivabilityValueUSDFText")

	ClientTextUtils.setText(self.txtLoadValueUSDFText, load)
	ClientTextUtils.setText(self.txtLivabilityValueUSDFText, comfort)
end

function HomelandEditorCtrl:renderSourceTree(drawingSourceTree, btnArrowUButton, drawingSourceList)
	function drawingSourceTree.luaRenderItem(button, index, data)
		local nameUBaseText = button:GetComponent("ObjectReference"):GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(nameUBaseText, pg.getLocalizationText(data.buttonTxt))
		LuaUIUtils.itemSourceTrigger(button, data, nil, data.clueSeekID)
	end

	local isSourceExpanded = false

	local function setSourceExpanded(expanded)
		isSourceExpanded = expanded

		drawingSourceTree:SetActive(expanded)
	end

	function btnArrowUButton.luaClick()
		if pg.game.input:isUsingGamepad() then
			local navMgr = CS.XGUI.Navigation.NavManager.Instance

			if navMgr then
				local isFocusIn = navMgr:IsFocusInNavGroupOf(drawingSourceTree)

				if isFocusIn then
					setSourceExpanded(false)
				else
					setSourceExpanded(true)
					navMgr:PushFocusNavGroupOf(drawingSourceTree)
				end
			end
		else
			setSourceExpanded(not isSourceExpanded)
		end
	end

	local hasSource = #drawingSourceList > 0

	if not hasSource then
		setSourceExpanded(false)
	end

	drawingSourceTree:SetList(drawingSourceList)
	setSourceExpanded(false)
end

function HomelandEditorCtrl:getPlaceTypeText(landType)
	landType = landType or 1

	return pg.getLocalizationText(pg.getGameString("HOMELAND_LAND_TYPE_" .. landType))
end

function HomelandEditorCtrl:getEditAreaId()
	return self.areaId or 0
end

function HomelandEditorCtrl:getOrnamentMaxPlaceNum(itemId)
	if self.carGroup then
		return self:getCarOrnamentMaxPlaceNum(itemId)
	end

	return self:getHomelandOrnamentMaxPlaceNum(itemId)
end

function HomelandEditorCtrl:getOrnamentCurPlaceNum(itemId)
	if self.carGroup then
		return self:getCarOrnamentCurPlaceNum(itemId)
	end

	return self:getHomelandOrnamentCurPlaceNum(itemId)
end

function HomelandEditorCtrl:getHomelandOrnamentMaxPlaceNum(itemId)
	return pg.me:getOrnamentAreaMaxPlaceNum(itemId, self:getEditAreaId())
end

function HomelandEditorCtrl:getHomelandOrnamentCurPlaceNum(itemId)
	return pg.me:getOrnamentAreaCurPlaceNum(itemId, self:getEditAreaId())
end

function HomelandEditorCtrl:getCarOrnamentMaxPlaceNum(itemId)
	return pg.me:getOrnamentMaxPlaceNum(itemId)
end

function HomelandEditorCtrl:getCarOrnamentCurPlaceNum(itemId)
	return pg.me:getOrnamentCarCurPlaceNum(itemId)
end

function HomelandEditorCtrl:onPlaceBtnClick()
	if not self:placeNewOrnament(self.curItemId) then
		return false
	end

	return true
end

function HomelandEditorCtrl:onGetBtnClick()
	local templateId = self.curItemId

	if not templateId then
		return
	end

	local releaseState = ClientHomelandUtils.getFurnitureReleaseState(templateId)

	if not releaseState.isReleased or releaseState.isReleaseTimeOffShelf then
		self:refreshFurnitureTimeState()

		return
	end

	if ClientHomelandUtils.isFurnitureHiddenInStore(templateId) then
		self:shopButtonClick()

		return
	end

	local objectInfo = HomeObjectData[templateId] or {}
	local unlockState = ClientHomelandUtils.getFurnitureUnlockState(templateId, false)

	if unlockState.conditionLocked then
		pg.global.showBubbleMessage(NoticeDef.HOME_ORNAMENT_UNLOCKED)

		return
	end

	if unlockState.drawingLocked then
		pg.global.ui.tips:showTextTip(unlockState.lockText)

		return
	end

	if ClientHomelandUtils.getFurnitureBuyQuota(templateId) == 0 then
		pg.global.showBubbleMessage(NoticeDef.HOME_ERROR_ORNAMENT_BUY_COUNT_MAX)

		return
	end

	local costItemId = objectInfo.buyMoneyType
	local costItemNum = objectInfo.buyMoneyNum

	if pg.space and pg.space.demoMode == true and Const.HOMELAND_DEMO_SHELL_BUY_ORNAMENT_IDS[templateId] then
		costItemId = Const.HOMELAND_DEMO_SHELL_ITEM_ID
		costItemNum = Const.HOMELAND_DEMO_SHELL_BUY_ORNAMENT_PRICE
	end

	if not costItemId or not costItemNum then
		return
	end

	local costText = LuaUIUtils.getItemCountConsumeShowColorRedOnlyText(costItemId, costItemNum, false)

	pg.global.ui.commonUseConfirm:open({
		type = 4,
		title = pg.getGameString("CONFIRM_BUY"),
		tipTop = string.format(pg.getGameString("HOME_BUY_DESC"), costText),
		data = {
			{
				costItemId,
				costItemNum
			}
		},
		notEnoughCallback = function(itemId, itemNum)
			local itemInfo = LuaUIUtils.getItemClientInfoById(itemId)
			local itemName = pg.getLocalizationText(itemInfo.name)

			pg.global.showBubbleMessage(NoticeDef.SHOP_ITEM_NOT_ENOUGH, itemName)
		end,
		confirmCb = function()
			pg.global.ui.commonUseConfirm:close()

			local currentReleaseState = ClientHomelandUtils.getFurnitureReleaseState(templateId)

			if not currentReleaseState.isReleased or currentReleaseState.isReleaseTimeOffShelf then
				self:refreshFurnitureTimeState()

				return
			end

			if ClientHomelandUtils.getFurnitureBuyQuota(templateId) == 0 then
				pg.global.showBubbleMessage(NoticeDef.HOME_ERROR_ORNAMENT_BUY_COUNT_MAX)

				return
			end

			pg.me:serverMsg("RPC_CS_BuyOrnament", templateId, function(returnCode)
				if returnCode == 0 then
					pg.global.showBubbleMessage(NoticeDef.BUY_SUCCESS)
				else
					self:showBuyRetNotice(returnCode)
				end
			end)
		end,
		cancelCb = function()
			pg.global.ui.commonUseConfirm:close()
		end
	})
end

function HomelandEditorCtrl:refreshEnvSimulateInfo()
	if self.carGroup then
		self.view.widgetPrompt:SetActive(true)

		local maxCount = HomelandConfigData.HomeCampOrnamentMax or 30
		local countText = string.format("%d/%d", HomeLandUtils.getCarGroupOrnamentCount(), maxCount)

		ClientTextUtils.setText(self.view.textUSDFText, ClientTextUtils.concatByLanguage(pg.getGameString("HOMECAR_CURRENTLY_PLACED_ORNAMENT"), countText))
	else
		self.view.widgetPrompt:SetActive(pg.game.home:checkEnableHomeSimulate())
		ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString("HOMELAND_SIMULATE_ENVIROMENT"))
	end
end

function HomelandEditorCtrl:getFavOrnamentRPCName()
	if self.carGroup then
		return "RPC_CS_FavoriteCarOrnament"
	end

	return "RPC_CS_FavoriteOrnament"
end

function HomelandEditorCtrl:onFavoriteButtonClick()
	local maxFavoriteOrnamentCount = HomelandConfigData.maxFavoriteOrnamentCount or 20
	local favList = self:getFavList()
	local favoriteOrnamentCount = #favList

	if not self.isFavorite and maxFavoriteOrnamentCount <= favoriteOrnamentCount then
		pg.global.showBubbleMessage(NoticeDef.ADD_FAVORITE_ORNAMENT_ERROR)

		return
	end

	self.isFavorite = not self.isFavorite

	self.btnFavoriteUButton:TryChangePage("enable", self.isFavorite and 1 or 0)
	pg.me:serverMsg(self:getFavOrnamentRPCName(), self.curItemId, self.isFavorite and 1 or 0, function(returnCode)
		if returnCode == 0 then
			if self.itemListComponent.curType ~= self.itemListComponent.FavoriteTypeIndex then
				local favoritePlaceIds = self.itemListComponent:getFavPlaceIds()

				self.itemListComponent:refreshFavState(self.itemListComponent.itemList, self.itemListComponent.itemList.selectedIndex, HomeObjectData[self.curItemId].placeId == nil and self.isFavorite or favoritePlaceIds[HomeObjectData[self.curItemId].placeId] ~= nil)
				self.itemListComponent:refreshFavState(self.itemListComponent.foldListUList, self.itemListComponent.foldListUList.selectedIndex, self.isFavorite)
			else
				self.itemListComponent:refreshItemList()
			end
		end
	end)
end

function HomelandEditorCtrl:showBuyRetNotice(returnCode)
	if returnCode == Const.HOMELAND_ORNAMENT_OP_RETURN_CODE.ERROR_ORNAMENT_BUY_COUNT_MAX then
		pg.global.showBubbleMessage(NoticeDef.HOME_ERROR_ORNAMENT_BUY_COUNT_MAX)

		return
	end

	pg.global.showBubbleMessage(NoticeDef.BUY_FAILED)
end

function HomelandEditorCtrl:placeNewOrnament(itemId, keepPosition)
	local templateId = itemId
	local maxNum = self:getOrnamentMaxPlaceNum(templateId)

	if maxNum then
		local placeItemCount = self:getOrnamentCurPlaceNum(templateId)

		if maxNum <= placeItemCount then
			pg.global.showBubbleMessage(NoticeDef.HOME_ERROR_ORNAMENT_COUNT_MAX)

			return false
		end
	end

	local itemCount = ClientUtils.getItemCountById(templateId)

	if pg.me:isInSelfHomeland() then
		itemCount = itemCount + ClientUtils.getHomelandItemCountById(templateId)
	end

	local releaseState = ClientHomelandUtils.getFurnitureReleaseState(templateId)
	local ownedCount = itemCount + ClientHomelandUtils.getFurniturePlacedCount(templateId)

	if releaseState.isReleaseTimeOffShelf and ownedCount <= 0 then
		self:refreshFurnitureTimeState()

		return false
	end

	if itemCount <= 0 then
		local getWay = HomeObjectData[templateId].getWay

		if getWay == Const.HOMELAND_ORNAMENT_GET_WAY.ACTIVITY then
			pg.global.showBubbleMessage(NoticeDef.HOME_ACTIVITY_ITEM_LACK)

			return false
		end

		if getWay == Const.HOMELAND_ORNAMENT_GET_WAY.OTHER then
			pg.global.showBubbleMessage(NoticeDef.HOME_ORNAMENT_NOT_ENOUGH)

			return false
		end

		local unlockState = ClientHomelandUtils.getFurnitureUnlockState(templateId, false)

		if unlockState.conditionLocked then
			pg.global.showBubbleMessage(NoticeDef.HOME_ORNAMENT_UNLOCKED)

			return false
		end

		if unlockState.drawingLocked then
			pg.global.ui.tips:showTextTip(unlockState.lockText)

			return false
		end

		if (getWay == Const.HOMELAND_ORNAMENT_GET_WAY.BUY or getWay == Const.HOMELAND_ORNAMENT_GET_WAY.REDEEM) and ClientHomelandUtils.getFurnitureBuyQuota(templateId) == 0 then
			pg.global.showBubbleMessage(NoticeDef.HOME_ERROR_ORNAMENT_BUY_COUNT_MAX)

			return false
		end
	end

	local maxCount = HomelandConfigData.HomeCampOrnamentMax or 30

	if self.carGroup and maxCount <= HomeLandUtils.getCarGroupOrnamentCount() then
		pg.global.showBubbleMessage(NoticeDef.HOME_CAR_CAMP_ORNAMENT_COUNT_MAX)

		return false
	end

	self:selectItem(nil)

	local homeTemplateId = itemId
	local initPosition
	local releaseFinishTime = ClientHomelandUtils.getFurnitureReleaseFinishTime(itemId)

	if keepPosition and self.editor.previewEntity then
		initPosition = self.editor.previewEntity:getPosition()
	end

	pg.global.ui.homelandPlacement:open({
		editType = ClientConst.HomeEditType.PlaceOrnament,
		homeTemplateId = homeTemplateId,
		initPosition = initPosition,
		editor = self.editor,
		areaId = self.areaId,
		carGroup = self.carGroup,
		releaseFinishTime = releaseFinishTime
	})

	return true
end

function HomelandEditorCtrl:onItemChanged(data)
	if not self.view then
		return
	end

	self:updateCurrencyData()

	local itemId = data.itemId or data.genId

	if itemId then
		self:refreshDetailWindow()
		self.itemListComponent:refreshItemList()
	end
end

function HomelandEditorCtrl:onDrawingUnlockChanged(data)
	if not data.itemId then
		return
	end

	self:refreshDetailWindow()
	self.itemListComponent:refreshItemList()
	self.itemListComponent:refreshFoldList()
end

function HomelandEditorCtrl:onOrnamentChanged(data)
	return
end

function HomelandEditorCtrl:onStatHomeCarOrnamentChanged(data)
	self:refreshEnvSimulateInfo()
	self:refreshDetailWindow()
	self.itemListComponent:refreshItemList()
end

function HomelandEditorCtrl:onStatHomeLandOrnamentChanged(data)
	self:refreshDetailWindow()
	self.itemListComponent:refreshItemList()
end

function HomelandEditorCtrl:onInputDeviceChanged(deviceType)
	self.viewCtrlComponent:resetGamepadCameraInput()
	self.itemListComponent:onInputDeviceChanged(deviceType)
	self.viewCtrlComponent:refreshKeyHints()
	pg.global.ui:refreshLockCursor()
	self:refreshBuildControls()
	self:refreshTopWidgetVisibility()
	self:refreshVirtualMouseHoverSnapEnabled()
end

function HomelandEditorCtrl:refreshGamepadCameraCursor()
	local nav = pg.global.navMgr
	local group = nav and nav.CurrentFocusedGroupName
	local inModal = nav and nav:IsInModalGroup() or false
	local expand = self.itemListComponent and self.itemListComponent.isExpand
	local modifier = self.viewCtrlComponent and self.viewCtrlComponent.gamepadCameraModifier

	self.view.uIPbHomeEditorUWidget.navRegionForceCursorOn = not expand and not inModal and group ~= "LeftTop" and group ~= "CenterTop" and not modifier

	pg.global.ui:refreshLockCursor()
end

function HomelandEditorCtrl:onExpandChange(isExpand, expandChanged)
	self.view.itemDescScroll:SetRightStickScrollForceDisabled(not isExpand or not pg.game.input:isUsingGamepad())

	if expandChanged then
		self.viewCtrlComponent:resetGamepadCameraInput()
	end

	if expandChanged and pg.global.ui.uiMgr:CheckIsMobileInteract() then
		self.view.mobileUWidget:InvokeCallback(isExpand and CS.XGUI.EInvokeTime.Custom1 or CS.XGUI.EInvokeTime.Custom2)
	end

	self:refreshGamepadCameraCursor()
	self:refreshTopWidgetVisibility()
	self:refreshVirtualMouseHoverSnapEnabled()
	self:refreshConsoleBarState(isExpand)
end

function HomelandEditorCtrl:refreshBuildControls(syncModes)
	if not self.view.selectorMetreUSelector then
		return
	end

	local heightEnabled = not pg.game.input:isUsingGamepad()

	self.view.selectorMetreUSelector.interactable = heightEnabled

	self.view.txtMetreUSDFText:SetActive(heightEnabled)
	self.viewCtrlComponent:refreshDecorateControls(syncModes)
end

function HomelandEditorCtrl:refreshTopWidgetVisibility()
	self:refreshConsoleBarState(self.itemListComponent and self.itemListComponent.isExpand)

	if NotNil(self.view.globalEditingUWidget) then
		self.view.globalEditingUWidget:SetActive(true)
	end

	if NotNil(self.view.listCurrencyUList) then
		self.view.listCurrencyUList:SetActive(true)
	end

	if NotNil(self.view.btnAreaUButton) then
		self.view.btnAreaUButton:SetActive(true)
	end
end

function HomelandEditorCtrl:onNavFocusChange()
	if self.viewCtrlComponent and not self.viewCtrlComponent:canUseGamepadCamera() then
		self.viewCtrlComponent:resetGamepadCameraInput()
	end

	if self.itemListComponent then
		self:onExpandChange(self.itemListComponent.isExpand, false)
	end
end

function HomelandEditorCtrl:onInfoButtonClick()
	pg.global.ui.help:open({
		helpId = 693
	})
end

function HomelandEditorCtrl:shopButtonClick(useItemSource)
	self.itemListComponent.uWidget:TryChangePage("FoldList", 0)

	local curItemId = self.curItemId
	local itemConfig = useItemSource and ItemData[curItemId]
	local sourceId = itemConfig and itemConfig.source and itemConfig.source[1]

	if sourceId then
		local sourceData = {
			clueSeekID = sourceId
		}

		table.merge(sourceData, ItemSourceData[sourceId])
		LuaUIUtils.clueSeek(sourceData, nil, self.globalEditingComponent.btnShopUButton, sourceId)

		return
	end

	if curItemId and ClientHomelandUtils.isFurnitureHiddenInStore(curItemId) then
		curItemId = nil
	end

	pg.global.ui:open(UIConst.UI_ID_HOMELAND_FURNITURE_STORE, {
		curItemId = curItemId,
		carGroup = self.carGroup,
		areaId = self.areaId
	})
end

function HomelandEditorCtrl:tryReturnFromGamepadGroup()
	local nav = pg.global.navMgr
	local group = nav and nav.CurrentFocusedGroupName

	if not pg.game.input:isUsingGamepad() or not nav or nav:IsInModalGroup() then
		return false
	end

	if group == "ListItemFold" and self.itemListComponent then
		return self.itemListComponent:tryReturnFromGamepadFoldList()
	end

	if group ~= "CenterTop" and group ~= "LeftTop" then
		return false
	end

	self.viewCtrlComponent:resetGamepadCameraInput()

	if not nav:PopFocusGroup() then
		nav:ClearFocus()
	end

	self:refreshGamepadCameraCursor()
	self:refreshConsoleBarState(self.itemListComponent and self.itemListComponent.isExpand)

	return true
end

function HomelandEditorCtrl:initConsoleKeys()
	self.view.itemDescScroll:SetRightStickScrollConsoleBar("CONSOLE_BAR_SCROLL", 0)
	self.view.btnBack:SetGamepadLongPress(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast, self.view.btnQuitHotKey.gameObject, 0)
	self.view.btnBack:SetHotkeyBanRay(true)
	self.view.groupBackUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonEast, nil, function()
		return not self:tryReturnFromGamepadGroup()
	end)
	self.view.groupBackUButton:SetHotkeyBanRay(true)
end

return HomelandEditorCtrl
