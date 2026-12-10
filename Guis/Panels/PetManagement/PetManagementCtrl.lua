-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetManagement\\PetManagementCtrl.lua

local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local AddressDataConst = require("Const.AddressDataConst")
local NoticeDef = require("Common.NoticeDef")
local Class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local HotkeyConst = require("Const.HotkeyConst")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local ConflictTypes = require("Common.ConflictTypes")
local SceneData = require("Data.scene_data")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local PetManagementCtrl = Class.LightClass("PetManagementCtrl", UICtrl)
local BoxPetComponent = require("Guis.Panels.PetManagement.Component.BoxPetComponent")
local DetailComponent = require("Guis.Panels.PetManagement.Component.DetailComponent")
local BoxListComponent = require("Guis.Panels.PetManagement.Component.BoxListComponent")
local ExplorePetComponent = require("Guis.Panels.PetManagement.Component.ExplorePetComponent")
local FightPetComponent = require("Guis.Panels.PetManagement.Component.FightPetComponent")
local PetWarehouseComponent = require("Guis.Panels.PetManagement.Component.PetWarehouseComponent")
local PetWarehouseLeftBatchComponent = require("Guis.Panels.PetManagement.Component.PetWarehouseLeftBatchComponent")
local PetResearchUtils = require("Guis.Utils.PetResearchUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PetManagementUtils = require("Utils.PetManagementUtils")
local PetManagementDataHelper = require("Utils.PetManagementDataHelper")
local SysConfigData = require("Data.sys_config_data")
local PetManagementFilterModel = require("Guis.Panels.PetManagementFilter.PetManagementFilterModel")
local PetRenameValidator = require("Utils.PetRenameValidator")
local SceneUIPreloadConst = require("Const.SceneUIPreloadConst")

PetManagementCtrl.messages = {
	[MessageName.PET_BOX_MAP_UPDATE] = {
		"requestRefreshPetBox",
		true
	},
	[MessageName.PET_MANAGEMENT_ON_PET_MOVE_FINISHED] = {
		"onPetMoveFinished",
		true
	},
	[MessageName.MODIFY_PET_FORMATION] = {
		"onPetFormationUpdate",
		true
	},
	[MessageName.MODIFY_PET_EXPLORE_FORMATION] = {
		"onPetExploreFormationUpdate",
		true
	},
	[MessageName.PET_MANAGEMENT_WORLD_RACING_TEAM_CHANGED] = {
		"onWorldRacingTeamEdited",
		true
	},
	[MessageName.FIGHT_GROUP_CHANGE] = {
		"onFightGroupChanged",
		true
	},
	[MessageName.ON_GROUP_NAME_CHANGE] = {
		"onGroupNameChanged",
		true
	},
	[MessageName.PET_CUSTOM_NAME_CHANGED] = {
		"onPetCustomNameChanged",
		true
	},
	[MessageName.PET_INTIMACY_CHANGED] = {
		"onPetIntimacyChanged",
		true
	},
	[MessageName.PET_LEVEL_CHANGED] = {
		"onPetLevelChanged",
		true
	},
	[MessageName.PET_BOX_MAP_SEQUENCE_UPDATE] = {
		"onBoxMapSequenceChanged",
		true
	},
	[MessageName.PET_IS_PUT_IN_HOME_CHANGED] = {
		"onPetIsPutInHomeChanged",
		true
	},
	[MessageName.ON_BOX_NAME_CHANGE] = {
		"onBoxNameChanged",
		true
	},
	[MessageName.PET_FAVORITE_CHANGE] = {
		"onPetFavoriteChanged",
		true
	},
	[MessageName.PET_FAVORITE_TYPE_CHANGE] = {
		"onPetFavoriteTypeChanged",
		true
	},
	[MessageName.PET_STAGE_UPDATE] = {
		"onPetEvolveChange",
		true
	},
	[MessageName.PET_EVOLVE_RED_DOT_RECORD_UPDATE] = {
		"onPetEvolveRedDotRecordUpdate",
		true
	},
	[MessageName.PLAYER_PET_CUR_ABILITY_CHANGED] = {
		"onPetCurAbilityChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.ON_RECYCLE_PET] = {
		"onRecyclePet",
		true
	},
	[MessageName.PET_RECYCLE_INTERRUPTED] = {
		"onRecyclePetInterrupted",
		true
	},
	[MessageName.ON_PET_BALANCE_RESET] = {
		"onPetBalanceReset",
		true
	},
	[MessageName.ON_GIVE_PET] = {
		"onGivePet",
		true
	},
	[MessageName.HEALTH_POINT_CHANGE_ALTER] = {
		"onPetHpChanged",
		true
	},
	[MessageName.EXPLORE_PET_REVIVE_PERCENT_CHANGED] = {
		"onExplorePetRevivePercentChanged",
		true
	},
	[MessageName.PET_ADD_EXP] = {
		"onPetLevelChanged",
		true
	},
	[MessageName.CARRY_EQUIP] = {
		"event_CarryEquipped",
		true
	},
	[MessageName.CARRY_UNLOAD] = {
		"event_CarryUnload",
		true
	},
	[MessageName.CARRY_ASSIST_CHANGE] = {
		"event_CarryEquipped",
		true
	},
	[MessageName.CARRY_CERTIFY] = {
		"event_CarryCertify",
		true
	},
	[MessageName.ON_PET_BREAKTHROUGH_SUCCESS] = {
		"onPetBreakThroughSuccess",
		true
	},
	[MessageName.PLAYER_START_CARRY] = {
		"onPlayerStartCarry",
		true
	},
	[MessageName.PET_PROP_LEARN_CHANGE] = {
		"onPetPropLearnChange",
		true
	},
	[MessageName.PET_INHERIT_CHANGE] = {
		"onPetInheritChange",
		true
	},
	[MessageName.PET_CARRY_LOCK_CHANGE] = {
		"onPetCarryLockChange",
		true
	},
	[MessageName.PET_TRANSMOG_SCHEME_APPLIED] = {
		"onPetTransmogSchemeApplied",
		true
	},
	[MessageName.ON_SYSTEM_FUNCTION_UNLOCKED] = {
		"onSystemFunctionUnlocked",
		true
	}
}
PetManagementCtrl.MAX_FIGHT_PETS_COUNT = 4
PetManagementCtrl.DEFERRED_UI_SCENE_PRELOAD_DELAY = 2
PetManagementCtrl.DEFERRED_UI_SCENE_WAIT_INTERVAL = 0.05
PetManagementCtrl.PET_MOVE_REQUEST_TIMEOUT = 1
PetManagementCtrl.PET_MOVE_TOMBSTONE_TTL_MS = 30000
PetManagementCtrl.BACK_TO_WORLD_MAX_WAIT_FRAMES = 30
PetManagementCtrl.BACK_TO_WORLD_SETTLE_FRAMES = 2
PetManagementCtrl.timedOutSwitchBoxPetsByUid = PetManagementCtrl.timedOutSwitchBoxPetsByUid or {}
PetManagementCtrl._switchBoxPetRecordSeq = PetManagementCtrl._switchBoxPetRecordSeq or 0
PetManagementCtrl.DRAGGING_REPLICA_WIDGET = {
	WAREHOUSE_CARD = 5,
	BOX_LIST_CARD = 4,
	EXPLORE_GROUP_CARD = 3,
	FIGHT_GROUP_CARD = 2,
	PET_BOX_CARD = 1
}
PetManagementCtrl.CONSOLE_BAR_STATE = {
	WAREHOUSE_IN_BATCH = "PetManagement_inWarehouseBatch",
	WAREHOUSE_FOCUS_WAREHOURSE = "PetManagement_inWarehouseFocusWarehouse",
	NOT_IN_WAREHOUSE = "Not_PetManagement_InWarehouse",
	WAREHOUSE_FOCUS_LEFT_LIST = "PetManagement_inWarehouseFocusLeftList",
	WAREHOUSE_TIPS_OPEN = "PetManagement_warehouseTipsOpen",
	CAN_START_DRAG = "PetManagement_canStartDrag",
	WAREHOUSE_SELECTOR_OPEN = "PetManagement_warehouseSelectorOpen",
	IN_DRAGGING = "PetManagement_inDragging",
	CAN_DROP = "PetManagement_canDrop",
	WAREHOUSE_FOCUS_PET = "PetManagement_inWarehouseFocusPet",
	IN_EMPTY_PET_BOX = "PetManagement_inEmptyPetBox",
	NOT_WAREHOUSE_IN_BATCH = "Not_PetManagement_inWarehouseBatch",
	IN_HOME_PET = "PetManagement_inHomePet",
	IN_BAG_MANAGE = "PetManagement_inBagManage",
	WAREHOUSE_TIPS_MODAL = "PetManagement_warehouseTipsModal",
	IN_WAREHOUSE = "PetManagement_inWarehouse",
	IN_EMPTY_SKILL = "PetManagement_inEmptySkill"
}

function PetManagementCtrl:onShow()
	PetManagementCtrl.super.onShow(self)

	self.onMoveDisplay = false
end

function PetManagementCtrl:getOwnConsoleBar()
	local cached = self._ownConsoleBar

	if NotNil(cached) then
		return cached
	end

	local root = self.view and self.view.consoleBarTransform

	if IsNil(root) then
		return nil
	end

	local barType = typeof(CS.XGUI.Navigation.ConsoleBar)
	local bar = root:GetComponent(barType)

	if IsNil(bar) and root.GetComponentsInChildren then
		local list = root:GetComponentsInChildren(barType, true)

		if list and list.Length and list.Length > 0 then
			bar = list[0]
		end
	end

	if NotNil(bar) then
		self._ownConsoleBar = bar
	end

	return bar
end

function PetManagementCtrl:setConsoleBarState(stateKey, value)
	local consoleBarApi = CS.XGUI.Navigation and CS.XGUI.Navigation.ConsoleBar

	if not consoleBarApi then
		return
	end

	local force = false
	local ownBar
	local warehouse = self.petWarehouse

	if warehouse and warehouse.isPetTipOpen and warehouse:isPetTipOpen() then
		force = true
		ownBar = self:getOwnConsoleBar()
	end

	local function write(key, keyValue)
		if force and NotNil(ownBar) and ownBar.SetState then
			ownBar:SetState(key, keyValue, true)

			return
		end

		if force then
			consoleBarApi.SetStateForAll(key, keyValue, true)

			return
		end

		consoleBarApi.SetStateForAll(key, keyValue)
	end

	write(stateKey, value)

	if string.sub(stateKey, 1, 4) ~= "Not_" then
		write("Not_" .. stateKey, not value)
	end
end

function PetManagementCtrl:refreshConsoleBarState()
	local navMgr = CS.XGUI.Navigation.NavManager.Instance

	if not navMgr then
		return
	end

	if not navMgr then
		return
	end

	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_DRAGGING, self.isDragging == true)

	local focusGroup = pg.global.navMgr and pg.global.navMgr.CurrentFocusedGroupName or ""
	local isWarehousePage = self.currentPage == UIConst.PetMgrTabType.WAREHOUSE
	local isLeftListFocused = focusGroup == "ComPetList"
	local isWarehouseFocused = focusGroup == "WarehouseRightPanel"
	local isWarehouseBatchActive = self.petWarehouse and self.petWarehouse.batch and self.petWarehouse.batch.active == true
	local focusedContent = pg.global.navMgr and pg.global.navMgr.CurrentFocusedUContent
	local focusedPetData = focusedContent and focusedContent.dataFromUList
	local hasFocusedPet = (isLeftListFocused or isWarehouseFocused) and focusedPetData ~= nil and not focusedPetData.isEmpty and focusedPetData.id ~= nil
	local isHomePetMode = false

	if self.model and self.model:isHomePetMode() then
		isHomePetMode = true
	end

	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_WAREHOUSE, isWarehousePage)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.NOT_IN_WAREHOUSE, not isWarehousePage)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_IN_BATCH, isWarehouseBatchActive)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.NOT_WAREHOUSE_IN_BATCH, not isWarehouseBatchActive)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_FOCUS_PET, hasFocusedPet)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_FOCUS_LEFT_LIST, isLeftListFocused)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_FOCUS_WAREHOURSE, isWarehouseFocused)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_HOME_PET, isHomePetMode)

	local selectorOpen = false
	local tipsModal = false

	if isWarehousePage and self.petWarehouse then
		selectorOpen = self.petWarehouse:isWarehouseSelectorPopupOpen()
		tipsModal = self.petWarehouse:isTipsModal()
	end

	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_SELECTOR_OPEN, selectorOpen)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_TIPS_OPEN, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.WAREHOUSE_TIPS_MODAL, tipsModal)

	if tipsModal and self.petWarehouse.scheduleTipConsoleBarBright then
		self.petWarehouse:scheduleTipConsoleBarBright()
	end

	local inBagManage = isWarehousePage and self.inReleaseMode == true

	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_BAG_MANAGE, inBagManage)

	if self.petWarehouse and self.petWarehouse.refreshSideHotkeys then
		self.petWarehouse:refreshSideHotkeys()
	end

	if isWarehousePage and self.petWarehouse and self.petWarehouse.refreshTransferArrow then
		self.petWarehouse:refreshTransferArrow()
	end
end

function PetManagementCtrl:getManagedBlurEffect()
	return self.view and self.view.bgBlurUIBlurEffect
end

function PetManagementCtrl:open(info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
	if self._waitBackToWorldFrameId then
		return
	end

	if self:checkNeedBackToWorldForBlur() then
		self:waitBackToWorldForBlur(function()
			PetManagementCtrl.super.open(self, info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
		end)

		return
	end

	PetManagementCtrl.super.open(self, info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
end

function PetManagementCtrl:checkNeedBackToWorldForBlur()
	if self._isOpen or self.view then
		return false
	end

	local blurConfig = self:getManagedBlurConfig()

	if not blurConfig or blurConfig.timing ~= UIConst.BLUR_TIMING.BEFORE_OPEN then
		return false
	end

	return pg.global.ui:checkUIOpen(UIConst.UI_ID_OPEN_SPECIAL_TRAIN_PANEL) == true
end

function PetManagementCtrl:waitBackToWorldForBlur(continuation)
	pg.global.ui:closeAllNormalPanel()

	local waitedFrames = 0
	local readyFrames = 0
	local frameId

	frameId = TimerManager.addRepeatNextFrameCb(function()
		waitedFrames = waitedFrames + 1

		if self:checkBackToWorldReady() then
			readyFrames = readyFrames + 1
		else
			readyFrames = 0
		end

		if readyFrames < PetManagementCtrl.BACK_TO_WORLD_SETTLE_FRAMES and waitedFrames < PetManagementCtrl.BACK_TO_WORLD_MAX_WAIT_FRAMES then
			return
		end

		TimerManager.delFrameCb(frameId)

		self._waitBackToWorldFrameId = nil

		continuation()
	end)
	self._waitBackToWorldFrameId = frameId
end

function PetManagementCtrl:checkBackToWorldReady()
	local uiScene = pg.game and pg.game.uiScene

	if uiScene and uiScene.uiSceneStack and #uiScene.uiSceneStack > 0 then
		return false
	end

	local cameraSystem = pg.game and pg.game.camera

	if cameraSystem and not cameraSystem.enableWorldCamera then
		return false
	end

	return not pg.global.ui:checkUIOpen(UIConst.UI_ID_OPEN_SPECIAL_TRAIN_PANEL)
end

function PetManagementCtrl:cancelNavDragExplicit(byBKey)
	if self.boxPets and self.boxPets.markExplicitNavDragCancel then
		self.boxPets:markExplicitNavDragCancel()
	end

	local navMgr = pg.global and pg.global.navMgr

	if not navMgr then
		return
	end

	if byBKey and navMgr.CancelNavDragByBKey then
		navMgr:CancelNavDragByBKey()

		return
	end

	if navMgr.CancelNavDrag then
		navMgr:CancelNavDrag()
	end
end

local DRAG_RELEASE_X_LISTENER = "PetManagementDragReleaseX"

function PetManagementCtrl:bindDragReleaseAreaX(area)
	if IsNil(area) or not area.SetGamepadAction then
		return
	end

	local contentGo
	local hotkey = area:GetComponent("ObjectReference"):GetRefValue("keyHotKeyContent")

	if NotNil(hotkey) then
		contentGo = hotkey.gameObject

		if hotkey.SetHotKeyPaths then
			hotkey:SetHotKeyPaths(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest)
		end
	end

	area:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest, contentGo, function()
		if area.luaClick then
			area.luaClick()
		end

		return false
	end)
	self:rememberDragReleaseHotkey(hotkey)
	self:ensureDragReleaseXBright()
	self:scheduleDragReleaseXBright()
end

function PetManagementCtrl:rememberDragReleaseHotkey(hotkey)
	if IsNil(hotkey) then
		return
	end

	local list = self._dragReleaseHotkeys

	if list == nil then
		list = {}
		self._dragReleaseHotkeys = list
	end

	for index = 1, #list do
		if list[index] == hotkey then
			return
		end
	end

	list[#list + 1] = hotkey
end

function PetManagementCtrl:brightenDragReleaseHotkeys()
	local list = self._dragReleaseHotkeys

	if list == nil then
		return
	end

	for index = 1, #list do
		local hotkey = list[index]

		if NotNil(hotkey) and hotkey.SetHotKeyActive then
			hotkey:SetHotKeyActive(true, 0)
		end
	end
end

function PetManagementCtrl:ensureDragReleaseXBright()
	if self._dragReleaseXListenerOn == true then
		return
	end

	local navMgr = pg.global and pg.global.navMgr

	if not navMgr or not navMgr.AddLuaHotkeyActivationChangedListener then
		return
	end

	self._dragReleaseXListenerOn = true

	navMgr:AddLuaHotkeyActivationChangedListener(DRAG_RELEASE_X_LISTENER, function()
		if self.isDragging == true then
			self:brightenDragReleaseHotkeys()
		end
	end)
end

function PetManagementCtrl:scheduleDragReleaseXBright()
	self:brightenDragReleaseHotkeys()

	if self._dragReleaseXBrightTimer then
		return
	end

	self._dragReleaseXBrightTimer = self:startFrameTimer(function()
		self._dragReleaseXBrightTimer = nil

		if self.isDragging == true then
			self:brightenDragReleaseHotkeys()
		end
	end, 1)
end

function PetManagementCtrl:clearDragReleaseXBright()
	if self._dragReleaseXBrightTimer then
		TimerManager.delFrameCb(self._dragReleaseXBrightTimer)

		self._dragReleaseXBrightTimer = nil
	end

	if self._dragReleaseXListenerOn == true and pg.global and pg.global.navMgr then
		pg.global.navMgr:RemoveLuaHotkeyActivationChangedListener(DRAG_RELEASE_X_LISTENER)
	end

	self._dragReleaseXListenerOn = nil
	self._dragReleaseHotkeys = nil
end

function PetManagementCtrl:setIsDragging(isDragging)
	local wasDragging = self.isDragging == true

	self.isDragging = isDragging

	if wasDragging and isDragging ~= true then
		self._ignoreCancelAfterDrag = true

		self:startFrameTimer(function()
			self._ignoreCancelAfterDrag = false
		end, 1)
	end

	self:_refreshTopRightTabsState()
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_DRAGGING, isDragging)

	if isDragging then
		self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_START_DRAG, false)
	else
		self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_DROP, false)
	end

	if self.warehouseLeftBatch then
		self.warehouseLeftBatch:refreshVisibility()
	end

	if self._hoveredComponent and self._hoveredButton and not IsNil(self._hoveredButton) then
		if self._hoveredComponent == self.petWarehouse then
			self.petWarehouse:onWarehousePetHover(self._hoveredButton)
		else
			self._hoveredComponent:onHover(self._hoveredButton, self._hoveredIsEmpty, self._hoveredIsInUse)
		end
	end

	if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE and self.boxPets and self.boxPets.refreshBoxPetsActions then
		self.boxPets:refreshBoxPetsActions()
	end

	if self.petWarehouse and self.petWarehouse.refreshSideHotkeys then
		self.petWarehouse:refreshSideHotkeys()
	end

	self:refreshDraggingPetExpiredBadge()
end

function PetManagementCtrl:refreshDraggingPetExpiredBadge()
	local replica = self.draggingReplicaWidget
	local replicaType = self.draggingReplicaWidgetType
	local petDrag = self.isDragging == true and (replicaType == self.DRAGGING_REPLICA_WIDGET.PET_BOX_CARD or replicaType == self.DRAGGING_REPLICA_WIDGET.WAREHOUSE_CARD)
	local boxId

	if petDrag and NotNil(replica) and NotNil(self._hoveredButton) then
		if self._hoveredComponent == self.boxLists then
			boxId = tonumber(string.match(self._hoveredButton.name, "^Box(%d+)$"))
		elseif self._hoveredComponent == self.boxPets and not self.model:isHomePetMode() then
			if self.inFilterMode then
				local data = self._hoveredButton.dataFromUList

				if Utils.isTable(data) and data.id then
					boxId = self.model:findBoxIdByPetId(data.id)
				end
			else
				boxId = self.model:getSelectBoxId()
			end
		end
	end

	if petDrag and NotNil(replica) and not boxId and not self.inFilterMode and not self.model:isHomePetMode() and not pg.game.input:isUsingGamepad() then
		local grid = self.view.boxPetNewList

		if NotNil(grid) and grid.gameObject.activeInHierarchy and CS.UnityEngine.RectTransformUtility.RectangleContainsScreenPoint(grid.rectTransform, UnityInput.mousePosition, CS.XGUI.UWidget.uiCamera) then
			boxId = self.model:getSelectBoxId()
		end
	end

	local boxInfo = boxId and pg.me.petBoxMap[boxId]
	local warehouse = self.petWarehouse
	local warehouseBox

	if petDrag and NotNil(replica) and warehouse and warehouse._visible and warehouse._loaded then
		if self._hoveredComponent == warehouse and NotNil(self._hoveredButton) then
			warehouseBox = warehouse:getDragPreviewBox(self._hoveredButton)
		elseif not pg.game.input:isUsingGamepad() and warehouse:isPointerInWarehouseArea() then
			warehouseBox = warehouse:getDragPreviewBox()
		end
	end

	local expired = false

	if warehouseBox then
		expired = warehouseBox.tempLocked == true
	elseif boxInfo then
		expired = boxInfo:isTempLocked()
	end

	local previous = self._draggingPetExpiredBadge

	if previous and (not expired or previous.replica ~= replica) then
		if NotNil(previous.icon) then
			previous.icon.url = previous.url

			previous.icon:SetActive(previous.iconVisible)
		end

		if NotNil(previous.favorite) then
			previous.favorite:SetActive(previous.favoriteVisible)
		end

		if NotNil(previous.switchIcon) then
			previous.switchIcon:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, false)
		end

		self._draggingPetExpiredBadge = nil
	end

	if not expired or self._draggingPetExpiredBadge then
		return
	end

	local refs = replica:GetComponent("ObjectReference")
	local icon = refs and refs:GetRefValue("iconHomeUImage")

	if IsNil(icon) then
		return
	end

	local favorite = refs:GetRefValue("iconFavUContainer")
	local switchIcon = refs:GetRefValue("switchIconUImage")

	self._draggingPetExpiredBadge = {
		replica = replica,
		icon = icon,
		url = icon.url,
		iconVisible = icon.gameObject.activeSelf,
		favorite = favorite,
		favoriteVisible = NotNil(favorite) and favorite.gameObject.activeSelf,
		switchIcon = switchIcon
	}
	icon.url = AddressDataConst.PET_BELONG_EXPIRED_ICON

	icon:SetActive(true)

	if NotNil(favorite) then
		favorite:SetActive(false)
	end

	if NotNil(switchIcon) then
		switchIcon:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, true)
	end
end

function PetManagementCtrl:recordHoveredButton(component, button, isEmpty, isInUse)
	self._hoveredComponent = component
	self._hoveredButton = button
	self._hoveredIsEmpty = isEmpty
	self._hoveredIsInUse = isInUse

	self:refreshMultiSelectBtnForbidden()
	self:refreshDraggingPetExpiredBadge()
end

function PetManagementCtrl:clearHoveredButton(component, button)
	if self._hoveredButton == button then
		self._hoveredComponent = nil
		self._hoveredButton = nil
		self._hoveredIsEmpty = nil
		self._hoveredIsInUse = nil

		self:refreshMultiSelectBtnForbidden()
		self:refreshDraggingPetExpiredBadge()
	end
end

function PetManagementCtrl:refreshMultiSelectBtnForbidden()
	local btn = self.view and self.view.gamepadVirtualButtonUButton

	if not btn then
		return
	end

	local hidden = true

	if self.inReleaseMode and self.currentPage ~= UIConst.PetMgrTabType.WAREHOUSE and not self.model:isHomePetMode() and self._hoveredComponent == self.boxPets and self._hoveredButton and not IsNil(self._hoveredButton) and self._hoveredIsEmpty ~= true and self._hoveredIsInUse ~= true then
		hidden = false
	end

	btn:SetHotkeyForceHidden(hidden)
end

function PetManagementCtrl:exitHomePetModeForFormation()
	if not self.model:isHomePetMode() then
		return
	end

	self.boxPets:exitHomePetMode()
	self:refreshPetBox()
end

function PetManagementCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.petBanCheck = info and info.isPetBanned

	local resMgr = pg.global.resMgr

	if resMgr.BeginPrefabPreloadScope and resMgr.EndPrefabPreloadScope then
		local config = SceneUIPreloadConst.PET_MANAGEMENT
		local paths = SceneUIPreloadConst.getPrefabPaths(config)
		local token = resMgr:BeginPrefabPreloadScope(paths, config.module)

		if token ~= 0 then
			self.petManagementPrefabPreloadToken = token
		end
	end

	self:initializeManagedBlur()

	self.model.isPvp = info and info.isPvp or false

	local worldRacingTrackId

	if info and info.isWorldRacing then
		worldRacingTrackId = assert(info.trackId, "PetManagementCtrl: world racing trackId is required")
	end

	self.model:initWorldRacingTeam(worldRacingTrackId)

	self.model.selectSortId = nil
	self.model.isDescending = nil
	self.model.filter = nil
	self.inReleaseMode = nil
	self.inFilterMode = nil
	self.model.inAutoFilterMode = nil
	self.hasIntelligentFilter = nil
	self.intelligentFilterId = nil
	self.isWorldRacingIntelligentFilter = nil
	self.autoFilterOnOpen = info and info.autoFilter == true or false
	self.worldRacingBattleAutoFilterEnabled = nil
	self.player = pg.me
	self.model.enableQuickLinkFormation = info and info.enableQuickLinkFormation == true or false

	self.model:setSelectGroupId(pg.me.curPetFormationIndex)

	local temporaryFormation = self.model:getTemporaryFormation()

	self.quickLinkPetId = temporaryFormation and temporaryFormation[1]
	self._initSelectSlotIndex = nil
	self._initGamepadFocusSlot = nil

	local targetPetId, targetBoxId, targetSlotIndex
	local initialPetId = info and info.petId

	if not initialPetId and (not info or not info.templateId) then
		initialPetId = self.quickLinkPetId
	end

	if initialPetId then
		targetBoxId, targetSlotIndex = self.model:findBoxIdByPetId(initialPetId)

		if targetBoxId then
			targetPetId = initialPetId
		end
	end

	if not targetPetId and info and info.templateId then
		targetPetId, targetBoxId, targetSlotIndex = self.model:findPetIdByTemplateId(info.templateId)
	end

	if targetPetId then
		self.model.selectBoxId = targetBoxId

		self.model:setCurSelectPetId(targetPetId)

		self._initSelectSlotIndex = targetSlotIndex
		self._initGamepadFocusSlot = targetSlotIndex - 1
	else
		local petInfos = self.model:getGroupInfoById(self.model.selectGroupId)

		if petInfos[1] and petInfos[1].id then
			self.model:setCurSelectPetId(petInfos[1].id)
		end
	end

	self.model:initBoxManualLockStatues()

	self.petDetails = DetailComponent.new(self)
	self.boxPets = BoxPetComponent.new(self)

	function self.view.btnDisplayUButton.luaClick()
		self.boxPets:onClickDisplay()
	end

	self.explorePets = ExplorePetComponent.new(self)
	self.fightPets = FightPetComponent.new(self)
	self.boxLists = BoxListComponent.new(self)
	self.petWarehouse = PetWarehouseComponent.new(self)

	self.petWarehouse:onCreate()
	self:addNavFocusListener(function()
		self:refreshConsoleBarState()
	end, "PetManagementConsoleBar")

	self.warehouseLeftBatch = PetWarehouseLeftBatchComponent.new(self)

	if self.petWarehouse.manager then
		self.petWarehouse.manager:subscribe(self.petWarehouse._managerListener)
	end

	self.isDragging = false
	self.draggingReplicaWidget = nil
	self.draggingReplicaWidgetType = nil

	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_DRAGGING, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_START_DRAG, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_DROP, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_EMPTY_PET_BOX, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_EMPTY_SKILL, false)
	self:refreshConsoleBarState()

	self.selectedObjType = nil
	self.boxIdRecord = nil

	self:refreshLeftPanelHotKeyVisible()

	self.tickTimer = self:startTimer(function()
		self:tick()
	end, 0, true)

	self:_refreshPvpAverage()
end

function PetManagementCtrl:refreshLeftPanelNavFocus()
	return
end

function PetManagementCtrl:checkAndApplyIntelligentFilter()
	local fightPets = self.fightPets

	if not fightPets then
		self.boxPets:showAutoFilterBtn(false)

		return
	end

	self.hasIntelligentFilter = false
	self.intelligentFilterId = nil
	self.isWorldRacingIntelligentFilter = false
	self.recommendPetRef = nil
	self.recommendedElements = nil

	if self.model.worldRacingTrackId then
		self.hasIntelligentFilter = self.model:prepareWorldRacingRecommendData(self.model.worldRacingTrackId)
		self.isWorldRacingIntelligentFilter = self.hasIntelligentFilter
	elseif fightPets.isBossRushMode then
		local BossRushLevelData = require("Data.bossrush_guanka_data")
		local levelData = BossRushLevelData[fightPets.bossRushLevelId]

		if levelData and levelData.intelligentFilterId then
			self.hasIntelligentFilter = true
			self.intelligentFilterId = levelData.intelligentFilterId
		end
	elseif fightPets.isRogueMode then
		local RogueDifficultyData = require("Data.rogue_difficulty_data")
		local difficultyCfg = RogueDifficultyData[fightPets.rogueLevelId]

		if difficultyCfg and difficultyCfg.intelligentFilterId then
			self.hasIntelligentFilter = true
			self.intelligentFilterId = difficultyCfg.intelligentFilterId
		end
	elseif fightPets.isNpcDuelMode then
		local NpcDuelData = require("Data.npc_duel_data")
		local npcDuelData = NpcDuelData[fightPets.npcDuelId] and NpcDuelData[fightPets.npcDuelId][fightPets.npcDuelVariantId]

		if npcDuelData and not Utils.tableIsEmptyOrNil(npcDuelData.recommendPetRef) then
			self.hasIntelligentFilter = true
			self.recommendPetRef = npcDuelData.recommendPetRef
			self.recommendedElements = npcDuelData.recommendedElements
		end
	end

	if not self.hasIntelligentFilter then
		self.boxPets:showAutoFilterBtn(false)

		return
	end

	if self.isWorldRacingIntelligentFilter then
		self:refreshWorldRacingPageBtns()

		if self.autoFilterOnOpen and not self:isWorldRacingExplorePage() then
			self.boxPets:applyWorldRacingIntelligentFilter()
			self.boxPets:refreshAutoFilterBtnState()
		end
	elseif self.recommendPetRef then
		self.boxPets:showAutoFilterBtn(true)
		self.boxPets:applyIntelligentFilterByPetRef(self.recommendPetRef, self.recommendedElements)
	else
		self.boxPets:showAutoFilterBtn(true)
		self.boxPets:applyIntelligentFilter(self.intelligentFilterId)
	end
end

function PetManagementCtrl:isWorldRacingExplorePage()
	if self.model.worldRacingTrackId == nil then
		return false
	end

	local pageIdx = self.m_listTypePage

	if pageIdx == nil then
		local _, page = self.view.root:TryGetCurrentPage("ListType")

		pageIdx = page
	end

	return pageIdx == UIConst.PetMgrTabType.EXPLORE
end

function PetManagementCtrl:refreshWorldRacingPageBtns()
	if self.model.worldRacingTrackId == nil then
		return
	end

	if self.boxPets == nil then
		return
	end

	local onExplorePage = self:isWorldRacingExplorePage()

	LuaUIUtils.setUIVisible(self.view.btnReleaseUButton, not onExplorePage)
	self.boxPets:refreshHomeSelectorState()

	local wasInAutoFilterMode = self.model.inAutoFilterMode

	if onExplorePage then
		self.boxPets:showAutoFilterBtn(false)
		self.boxPets:endAutoFilter()
	elseif self.isWorldRacingIntelligentFilter then
		self.boxPets:showAutoFilterBtn(true)
		self.boxPets:refreshAutoFilterBtnState()
	end

	self.boxPets:refreshMidPanelFilterState()

	local recommendIconsShown = not onExplorePage

	if self.m_racingRecommendIconsShown == nil then
		self.m_racingRecommendIconsShown = recommendIconsShown
	elseif self.m_racingRecommendIconsShown ~= recommendIconsShown then
		self.m_racingRecommendIconsShown = recommendIconsShown

		if not onExplorePage or not wasInAutoFilterMode then
			self.boxPets:refreshPetList()
		end
	end
end

function PetManagementCtrl:_clearDeferredUIScenePreloadTimer()
	if self.deferredUIScenePreloadTimer then
		self:killTimer(self.deferredUIScenePreloadTimer)

		self.deferredUIScenePreloadTimer = nil
	end
end

function PetManagementCtrl:_dispatchDeferredUISceneLoadCallbacks(scene)
	local callbacks = self.deferredUISceneLoadCallbacks

	self.deferredUISceneLoadCallbacks = nil

	if not callbacks then
		return
	end

	for _, callback in ipairs(callbacks) do
		callback(scene)
	end
end

function PetManagementCtrl:_finishDeferredUISceneLoad(scene, succeed)
	self.isLoadingDeferredUIScene = false
	self.deferredUISceneWaitTimer = nil

	local loadedScene = succeed and self._isOpen and self.uiScene == scene and scene:checkLoaded() and NotNil(scene.scene) and scene or nil

	if loadedScene then
		self:onUISceneLoaded()
		self:onUISceneVisibleChange(self:getUISceneVisibleWithUI())
	elseif self.uiScene == scene then
		if not scene.expire then
			scene:removeUICtrlKey(self.module)

			if not scene:checkHasUICtrlBind() then
				pg.game.uiScene:switchOutScene(self._uiSceneName, false, nil, self.module)
			end
		end

		self.uiScene = nil
	end

	self:_dispatchDeferredUISceneLoadCallbacks(loadedScene)
end

function PetManagementCtrl:_waitForDeferredUISceneLoad(scene)
	if not self._isOpen or self.uiScene ~= scene or scene.expire then
		self:_finishDeferredUISceneLoad(scene, false)

		return
	end

	if scene:checkLoaded() then
		self:_finishDeferredUISceneLoad(scene, scene:checkLoadSucceed())

		return
	end

	self.deferredUISceneWaitTimer = self:startTimer(function()
		self.deferredUISceneWaitTimer = nil

		self:_waitForDeferredUISceneLoad(scene)
	end, self.DEFERRED_UI_SCENE_WAIT_INTERVAL)
end

function PetManagementCtrl:_ensureDeferredUISceneLoaded(callback)
	if callback then
		self.deferredUISceneLoadCallbacks = self.deferredUISceneLoadCallbacks or {}

		table.insert(self.deferredUISceneLoadCallbacks, callback)
	end

	if not self._isOpen then
		self:_dispatchDeferredUISceneLoadCallbacks(nil)

		return
	end

	if not self.uiScene then
		self:initUIScene()
	end

	local scene = self.uiScene

	if scene:checkLoaded() then
		self:_finishDeferredUISceneLoad(scene, scene:checkLoadSucceed())

		return
	end

	if self.isLoadingDeferredUIScene then
		return
	end

	self.isLoadingDeferredUIScene = true

	if scene:checkLoadStateIsNone() then
		scene:startLoad()
	end

	self:_waitForDeferredUISceneLoad(scene)
end

function PetManagementCtrl:preloadDeferredUIScene()
	self:_ensureDeferredUISceneLoaded()
end

function PetManagementCtrl:requestPetPreviewScene()
	self:_clearDeferredUIScenePreloadTimer()

	if self.hasPendingPetPreviewSceneRequest then
		return
	end

	self.hasPendingPetPreviewSceneRequest = true

	self:_ensureDeferredUISceneLoaded(function(scene)
		self.hasPendingPetPreviewSceneRequest = false

		if not scene or not self.view or not self.petDetails then
			return
		end

		if self:getRightPanelCurrentPage() ~= 2 then
			return
		end

		if not self:checkUIVisible() then
			return
		end

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_PET_EVOLUTION) then
			self._previewWaitEvolutionClose = true

			return
		end

		local uiSceneSystem = pg.game.uiScene

		if not uiSceneSystem then
			return
		end

		local uiSceneStack = uiSceneSystem and uiSceneSystem.uiSceneStack
		local topScene = uiSceneStack and uiSceneStack[#uiSceneStack]
		local previewOwnerKey = self.module or self._uiSceneName

		if topScene and (topScene.name ~= self._uiSceneName or topScene.ownerKey ~= previewOwnerKey) then
			return
		end

		if not self.isPetPreviewSceneActive then
			scene:onCtrlVisibleChange(self.module, true)
			uiSceneSystem:switchToScene(self._uiSceneName, nil, nil, nil, self.module)

			self.isPetPreviewSceneActive = true
		end

		self.petDetails:onPetPreviewSceneReady()
	end)
end

function PetManagementCtrl:flushPreviewSceneAfterEvolution()
	if not self._previewWaitEvolutionClose then
		return
	end

	if not self:checkUIOpen() then
		self._previewWaitEvolutionClose = nil

		return
	end

	local evolution = pg.game and pg.game.evolution

	if evolution and evolution.isEvolutionPresentationBusy and evolution:isEvolutionPresentationBusy() then
		return
	end

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_PET_EVOLUTION) then
		return
	end

	self._previewWaitEvolutionClose = nil

	self:requestPetPreviewScene()
end

function PetManagementCtrl:isPetBanned(templateId)
	return templateId ~= nil and self.petBanCheck and self.petBanCheck(templateId) or false
end

function PetManagementCtrl:refreshPetBanPage(button, templateId)
	local isBan = self:isPetBanned(templateId)

	button:TryChangePage("state", isBan and 1 or 0)
	button:TryChangePage("Ban", isBan and 1 or 0)
end

function PetManagementCtrl:onOpen(info)
	local enableQuickLinkFormation = info and info.enableQuickLinkFormation == true or false
	local formationPolicyChanged = self.model.enableQuickLinkFormation ~= enableQuickLinkFormation

	self.model.enableQuickLinkFormation = enableQuickLinkFormation

	if formationPolicyChanged then
		self.model:setSelectGroupId(pg.me.curPetFormationIndex)
	end

	local petBanCheck = info and info.isPetBanned
	local rulesChanged = self.petBanCheck ~= petBanCheck

	self.petBanCheck = petBanCheck

	self.fightPets:onOpen(info)

	if formationPolicyChanged then
		self:onPetFormationUpdate()
	end

	if rulesChanged then
		self.boxPets:refreshPetList()
		self.explorePets:refreshExploreList()
		self.petDetails:refreshPetBanControls()
	end

	self.boxPets:refreshReleaseAvailability()

	local initSelectSlotIndex = info and info.selectSlot or self._initSelectSlotIndex

	if initSelectSlotIndex then
		self.boxPets:selectSlot(initSelectSlotIndex)

		self._initSelectSlotIndex = nil

		if pg.game.input:isUsingGamepad() then
			local initGamepadFocusSlot = initSelectSlotIndex - 1

			self._initGamepadFocusSlot = initGamepadFocusSlot

			self.boxPets:restoreBoxNavFocusSlot(initGamepadFocusSlot)
			self:startFrameTimer(function()
				if self._initGamepadFocusSlot == initGamepadFocusSlot then
					self._initGamepadFocusSlot = nil
				end
			end, 2)
		else
			self._initGamepadFocusSlot = nil
		end
	end

	self.boxPets:enablePetsDrag()

	if info and info.subTab == 2 then
		self:startTimer(function()
			self.view.skillBtn:OnClickSimulate()
		end, 0.15)
	end

	if info and info.subTab == 3 then
		self:startTimer(function()
			if self.view.infoBtn then
				self.view.infoBtn:OnClickSimulate()
			end
		end, 0.15)
	end

	if info and info.selectMinLevelBattlePet then
		self.fightPets:selectMinLevelBattlePet()
	end

	if info then
		self.closeCallback = info.closeAction
	else
		self.closeCallback = nil
	end

	if info and info.cancelBlur then
		self.view.bgBlurUWidget:SetActive(false)
	end

	self:refreshTopRightTabList(info)
	self.model:initBoxManualLockStatues()
	self:checkAndApplyIntelligentFilter()
	self.explorePets:selectSlotOnOpen(info and info.exploreSlotIndex)
	ClientTextUtils.setText(self.view.disableStateTipsTextUSDFText, ClientTextUtils.getGameString("NPCDUEL_BATTLE_GAMEPLAY_BAN_DESC"))
	self:_clearDeferredUIScenePreloadTimer()

	self.deferredUIScenePreloadTimer = self:startTimer(function()
		self.deferredUIScenePreloadTimer = nil

		self:preloadDeferredUIScene()
	end, self.DEFERRED_UI_SCENE_PRELOAD_DELAY)
end

function PetManagementCtrl:onUISceneVisibleChange(visible)
	local evolutionSystem = pg.game and pg.game.evolution
	local ui = pg.global.ui
	local evolutionUIOpen = ui and ui:checkUIOpen(UIConst.UI_ID_PET_EVOLUTION)
	local shinyPresentationOpen = evolutionSystem and evolutionSystem.presentationOnly and ui and ui:checkUIOpen(UIConst.UI_ID_PET_SHINY)
	local keepPreviewOwner = evolutionSystem and evolutionSystem:isInEvolution() and (evolutionUIOpen or shinyPresentationOpen)

	if keepPreviewOwner then
		self._uiSceneVisibleWithUICtrl = visible
		self._uiSceneHiddenWithUICtrl = false

		if self.uiScene then
			self.uiScene:onCtrlVisibleChange(self.module, visible)
		end

		if visible and self.uiScene then
			self.uiScene:resumeTargetTexture()
		end

		return
	end

	UICtrl.onUISceneVisibleChange(self, visible)

	if visible and self.uiScene then
		self.uiScene:resumeTargetTexture()
	end
end

function PetManagementCtrl:onVisibleChange(visible)
	if visible and self._uiSceneVisibleWithUICtrl == true and self.uiScene and not self.uiScene.expire then
		self.uiScene:resumeTargetTexture()
	end

	if visible then
		if self.petDetails and self.model and self.model.curSelectPetId then
			self:showPetInfo(self.model:setUpPetInfo(pg.me:getPetInfo(self.model.curSelectPetId)), true)
		end

		if self.fightPets then
			if self.fightPets.isRogueMode then
				self.fightPets:refreshRoguePetInfos(true)
			else
				self.fightPets:refreshFightList()
			end
		end

		if self.boxPets then
			self:refreshPetBox()
			self.boxPets:enablePetsDrag()
			self:refreshWorldRacingPageBtns()
		end

		if self.refreshAfterEvolutionPending and self.explorePets then
			self.explorePets:refreshExploreList()

			self.refreshAfterEvolutionPending = nil
		end

		if self:getRightPanelCurrentPage() == 2 then
			self:requestPetPreviewScene()
		end
	end
end

function PetManagementCtrl:onPlayerStartCarry()
	pg.global.ui:closeAllNormalPanel()
end

function PetManagementCtrl:tick()
	if self.boxPets then
		self.boxPets:tickFilterCreation()
	end

	self.boxLists:tick()

	if self.warehouseLeftBatch then
		self.warehouseLeftBatch:tick()
	end

	if self.isDragging or self._draggingPetExpiredBadge then
		self:refreshDraggingPetExpiredBadge()
	end
end

function PetManagementCtrl:onDestroy()
	self.petBanCheck = nil

	if self.boxPets then
		self.boxPets:destroyFilterCreation()
	end

	local token = self.petManagementPrefabPreloadToken

	self.petManagementPrefabPreloadToken = nil

	if token then
		pg.global.resMgr:EndPrefabPreloadScope(token)
	end

	self:clearDragReleaseXBright()
	self:clearOptPetBoxRefreshFrame()

	self._recycleRefreshVersion = (self._recycleRefreshVersion or 0) + 1
	self._recycleFormationRefreshDirty = nil
	self._refreshAllPending = nil

	self:moveActiveSwitchBoxPetsToTombstones()

	self.refreshAfterEvolutionPending = nil
	self.player = nil

	pg.global.navMgr:RemoveLuaBeforeDragBeginListener("PetManagementCtrl")
	pg.global.navMgr:RemoveLuaDragEndListener("PetManagementCtrl")
	self:_clearDeferredUIScenePreloadTimer()

	if self.deferredUISceneWaitTimer then
		self:killTimer(self.deferredUISceneWaitTimer)

		self.deferredUISceneWaitTimer = nil
	end

	self.deferredUISceneLoadCallbacks = nil
	self.isLoadingDeferredUIScene = false
	self.isPetPreviewSceneActive = false
	self.hasPendingPetPreviewSceneRequest = false

	UICtrl.onDestroy(self)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_DRAGGING, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_START_DRAG, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.CAN_DROP, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_EMPTY_PET_BOX, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_EMPTY_SKILL, false)
	self:setConsoleBarState(self.CONSOLE_BAR_STATE.IN_BAG_MANAGE, false)
	PetManagementFilterModel.clearSessionCache()

	self.inReleaseMode = nil
	self.petDetails = nil

	self.boxPets:clearAllTempStorageGo()
	self.boxPets:clearData()

	self.boxPets = nil
	self.explorePets = nil

	self.model:saveWorldRacingTeam()

	if self.fightPets then
		self.fightPets:saveRogueTeam()
	end

	self.fightPets = nil

	self.boxLists:destroyAll()

	self.boxLists = nil

	if self.tickTimer then
		self:killTimer(self.tickTimer)

		self.tickTimer = nil
	end

	self.model:clearIntelligentFilter()

	PetResearchUtils.inDetailLoading = nil

	self.model:redDot_Save()
	self.model:resetOnDestroy(self.boxIdRecord)

	self.m_openAutoSelectedTab = nil
	self.m_topRightTabListFinished = nil
	self.m_topRightTabItemList = nil
	self._topRightTabsWereHidden = nil

	self:killTimer(self.delayActiveBlurTimer)

	self.delayActiveBlurTimer = nil
end

function PetManagementCtrl:close()
	if self.petWarehouse then
		self.petWarehouse:cancelDetailWaitNotice()
	end

	UICtrl.close(self)
end

function PetManagementCtrl:closePanel()
	self:dismiss()

	if self.closeCallback then
		self.closeCallback()
	end
end

function PetManagementCtrl.resolveManageX(resolvedAction, heldSeconds)
	local manageToggle = resolvedAction == "toggleBag" or resolvedAction == "toggleBatch"

	if not manageToggle then
		return "now"
	end

	if heldSeconds == nil then
		return "defer"
	end

	if heldSeconds <= 0.25 then
		return "toggle"
	end

	return "ignore"
end

function PetManagementCtrl:tryWarehouseGamepad(action, isPrev)
	if not pg.game.input:isUsingGamepad() then
		return true
	end

	if self.currentPage ~= UIConst.PetMgrTabType.WAREHOUSE or not self.petWarehouse then
		return true
	end

	return self:performWarehouseGamepad(self.petWarehouse:resolveWarehouseGamepad(action), isPrev)
end

function PetManagementCtrl:performWarehouseGamepad(action, isPrev)
	if action == nil or action == "pass" then
		return true
	end

	if action == "block" then
		return false
	end

	local warehouse = self.petWarehouse

	if action == "cancelDrag" then
		self:cancelNavDragExplicit()

		return false
	end

	if action == "releaseDrag" then
		if warehouse and NotNil(warehouse.dragAreaUButton) and warehouse.dragAreaUButton.luaClick then
			warehouse.dragAreaUButton.luaClick()
		end

		if self.boxPets and NotNil(self.boxPets.dragAreaUButton) and self.boxPets.dragAreaUButton.luaClick then
			self.boxPets.dragAreaUButton.luaClick()
		end

		return false
	end

	if action == "moveDrag" then
		if warehouse and warehouse.moveDraggingPet then
			warehouse:moveDraggingPet()
		end

		return false
	end

	if action == "closeSelector" then
		if warehouse and warehouse.closeBoxSelectorToPreviousPet then
			warehouse:closeBoxSelectorToPreviousPet()
		elseif warehouse and NotNil(warehouse.listSelectorUSelector) then
			warehouse.listSelectorUSelector:ClosePopup(true)
		end

		return false
	end

	if action == "exitTipsModal" then
		if warehouse then
			warehouse:exitTipsModal()
		end

		return false
	end

	if action == "closeTip" then
		if warehouse and warehouse.closeFocusedPetTip then
			warehouse:closeFocusedPetTip()
		elseif warehouse and warehouse.dismissPetSelection then
			warehouse:dismissPetSelection()
		end

		return false
	end

	if action == "enterTipsModal" then
		if warehouse then
			warehouse:enterTipsModal()
		end

		return false
	end

	if action == "leaveBatch" then
		if warehouse and warehouse.batch then
			warehouse.batch:leave()
			warehouse:refreshWarehouse()
		end

		return false
	end

	if action == "leaveBagManage" then
		if self.boxPets then
			self.boxPets:endReleaseMode()
		end

		self:openManagePage(false)

		return false
	end

	if action == "batchMove" then
		if warehouse and warehouse.batch and NotNil(warehouse.batch.moveButton) then
			warehouse.batch.moveButton:OnClickSimulate()
		end

		return false
	end

	if action == "toggleBatch" then
		if warehouse then
			warehouse:toggleFocusedBatchPet()
		end

		return false
	end

	if action == "toggleBag" then
		if warehouse then
			warehouse:toggleFocusedBagPet()
		end

		return false
	end

	if action == "move" then
		if warehouse then
			warehouse:moveFocusedPet()
		end

		return false
	end

	if action == "release" then
		if warehouse then
			warehouse:releaseFocusedPet()
		end

		return false
	end

	if action == "details" then
		if warehouse then
			warehouse:openFocusedPetDetails()
		end

		return false
	end

	if action == "switchFocus" then
		if warehouse then
			warehouse:switchGamepadFocusSide()
		end

		return false
	end

	if action == "tipMove" then
		if warehouse then
			warehouse:activateTipMove()
		end

		return false
	end

	if action == "tipRelease" then
		if warehouse then
			warehouse:activateTipRelease()
		end

		return false
	end

	if action == "switchWarehouse" then
		if warehouse then
			local offset = -1

			if not isPrev then
				offset = 1
			end

			warehouse:switchBox(offset)
		end

		return false
	end

	if action == "switchBag" then
		local button = self.view.btnRightUButton

		if isPrev then
			button = self.view.btnLeftUButton
		end

		if NotNil(button) then
			button:OnClickSimulate()
		end

		return false
	end

	if action == "close" then
		self:closePanel()

		return false
	end

	return true
end

function PetManagementCtrl:onCancelPerformed()
	if self._ignoreCancelAfterDrag then
		return
	end

	if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE and self.petWarehouse then
		local navMgr = pg.global and pg.global.navMgr

		if navMgr and navMgr.IsDragging or self.isDragging then
			self:cancelNavDragExplicit()

			return
		end

		local action = self.petWarehouse:resolveWarehouseGamepad("B")

		if action ~= "close" and action ~= "pass" then
			self:performWarehouseGamepad(action)

			return
		end

		local input = pg.game and pg.game.input

		if input and input.isUsingGamepad and input:isUsingGamepad() then
			self:closePanel()

			return
		end

		if self.inReleaseMode and self.boxPets then
			self.boxPets:endReleaseMode()
		end

		self:switchManagementPages(self.warehouseReturnPage or UIConst.PetMgrTabType.BATTLE)

		return
	end

	if self.inReleaseMode then
		if self.boxPets then
			self.boxPets:endReleaseMode()
		end

		self:openManagePage(false)

		return
	end

	if self.model and self.model:isHomePetMode() and self.boxPets then
		self.boxPets:exitHomePetMode()

		return
	end

	self:closePanel()
end

function PetManagementCtrl:addListener()
	self.cancelBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "cancelBind")
	self.cancelBind.isVirtual = true
	self.cancelBind.priority = -1
	self.cancelBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel

	function self.cancelBind.luaTrigger(inputInfo)
		if pg.game.input:isUsingGamepad() and self.fightPets and self.fightPets.groupSelector.isPopup then
			return true
		end

		if inputInfo.phase == "Performed" then
			self:onCancelPerformed()
		end
	end

	local closeBind2 = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "closeBind2")

	closeBind2.isVirtual = true
	closeBind2.priority = -1
	closeBind2.actionPath = LuaUIUtils.getFuncActionPath(Const.FUNCTION_IDS.PETENTRY)

	function closeBind2.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:closePanel()
		end
	end

	function self.view.closeBtn.luaClick()
		self:closePanel()
	end

	function self.view.btnDisableStateTipsUButton.luaClick()
		local petBanTipsId = self._openInfo and self._openInfo.petBanTipsId

		if petBanTipsId then
			pg.global.ui.tips:openCommonPopUpTipById(petBanTipsId)
		end
	end

	function self.view.root.luaTryChangePage(name, pageIdx)
		local previousPage = self.m_listTypePage

		if name == "ListType" then
			if self.model.worldRacingTrackId and previousPage == UIConst.PetMgrTabType.BATTLE and pageIdx == UIConst.PetMgrTabType.EXPLORE then
				self.worldRacingBattleAutoFilterEnabled = self.model.inAutoFilterMode == true
			end

			self.m_listTypePage = pageIdx
		end

		if name == "ListType" and pageIdx == 0 then
			self.fightPets:hideFilterWhenSwitchBackToFightList()
			self.boxPets:showAllPetCardsElementIcon(false)
			self:refreshWorldRacingPageBtns()

			if previousPage == UIConst.PetMgrTabType.EXPLORE and self.isWorldRacingIntelligentFilter and self.worldRacingBattleAutoFilterEnabled == true then
				self.boxPets:applyWorldRacingIntelligentFilter()
				self.boxPets:refreshAutoFilterBtnState()
			end
		elseif name == "ListType" and pageIdx == 1 then
			self:refreshWorldRacingPageBtns()
			self.boxPets:hideFilterWhenSwitchBackToFightList()
			self.boxPets:showAllPetCardsElementIcon(true)
		elseif name == "ListType" and pageIdx == 2 then
			-- block empty
		end
	end

	self.currentPage = 0
	self.m_listTypePage = 0
	self.m_racingRecommendIconsShown = nil

	function self.view.btnBoxUButton.luaClick()
		if self.model:isHomePetMode() then
			PetManagementUtils.checkHomePetOperationLocked(self.model.curSelectPetId)

			return
		end

		pg.global.ui:open(UIConst.UI_ID_PET_MANAGEMENT_TIDY_UP, {
			boxId = self.model:getSelectBoxId()
		})
	end

	if self.view.leftHotKeyContent and self.view.leftHotKeyContent.SetHotKeyPaths then
		self.view.leftHotKeyContent:SetHotKeyPaths("Hud/LeftTriggerPagePrev")
	end

	if self.view.rightHotKeyContent and self.view.rightHotKeyContent.SetHotKeyPaths then
		self.view.rightHotKeyContent:SetHotKeyPaths("Hud/RightTriggerPageNxt")
	end

	self:bindHotKeyPerform("Hud/LeftTriggerPagePrev", function()
		if pg.game.input:isUsingGamepad() then
			return self:tryWarehouseGamepad("LT", true)
		end

		self.view.btnLeftUButton:OnClickSimulate()
	end, self.view.btnLeftUButton.gameObject)
	self:bindHotKeyPerform("Hud/RightTriggerPageNxt", function()
		if pg.game.input:isUsingGamepad() then
			return self:tryWarehouseGamepad("RT", false)
		end

		self.view.btnRightUButton:OnClickSimulate()
	end, self.view.btnRightUButton.gameObject)
	self:bindHotKeyPerform("Hud/InteractScroll", self.onPerformPetBoxScroll, self.view.gameObject, "petBoxScroll")
	self:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth, function()
		return self:tryWarehouseGamepad("Y")
	end)

	local westPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest
	local westBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, westPath)

	westBind.isVirtual = true
	westBind.priority = 999
	westBind.actionPath = westPath

	function westBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Checked" then
			return false
		end

		if not pg.game.input:isUsingGamepad() then
			return true
		end

		if inputInfo.phase == "Performed" then
			if self.isDragging then
				return self:performWarehouseGamepad("releaseDrag")
			end

			local resolved

			if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE and self.petWarehouse then
				resolved = self.petWarehouse:resolveWarehouseGamepad("X")
			end

			if PetManagementCtrl.resolveManageX(resolved, nil) == "defer" then
				self._bagManageXDownTime = Time.unscaledTime

				return true
			end

			self._bagManageXDownTime = nil

			return self:tryWarehouseGamepad("X")
		end

		if inputInfo.phase == "Canceled" then
			local downTime = self._bagManageXDownTime

			self._bagManageXDownTime = nil

			if downTime == nil then
				return true
			end

			local resolved

			if self.petWarehouse then
				resolved = self.petWarehouse:resolveWarehouseGamepad("X")
			end

			if PetManagementCtrl.resolveManageX(resolved, Time.unscaledTime - downTime) == "toggle" then
				return self:tryWarehouseGamepad("X")
			end

			return true
		end

		return true
	end

	self:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftStickPress, function()
		return self:tryWarehouseGamepad("LS")
	end)
	self:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickPress, function()
		return self:tryWarehouseGamepad("RS")
	end)
	self.view.gamepadVirtualButtonUButton:SetGamepadAction("Raw/GamepadButtonWest", nil, function()
		if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE then
			return true
		end

		if self.inReleaseMode and self.boxPets and self.boxPets.normalListBtnCaches and not self.inFilterMode then
			local ClickedBtn = {}

			for _, btn in pairs(self.boxPets.normalListBtnCaches) do
				if not IsNil(btn) and btn.isSelected and self.boxPets.btnFunctionCache and self.boxPets.btnFunctionCache[btn] then
					if not ClickedBtn[btn] then
						self.boxPets.btnFunctionCache[btn]()
					end

					ClickedBtn[btn] = true
				end
			end
		elseif self.inReleaseMode and self.boxPets and self.boxPets.filterListBtnCaches and self.inFilterMode then
			local ClickedBtn = {}

			for _, btn in pairs(self.boxPets.filterListBtnCaches) do
				if not IsNil(btn) and btn.isSelected and self.boxPets.btnFunctionCache and self.boxPets.btnFunctionCache[btn] then
					if not ClickedBtn[btn] then
						self.boxPets.btnFunctionCache[btn]()
					end

					ClickedBtn[btn] = true
				end
			end
		end
	end)
	self.view.gamepadVirtualButtonUButton:SetHotkeyConsoleBar("CONSOLE_BAR_MULTI_SELECT", -1)
	self:refreshMultiSelectBtnForbidden()

	function self.view.boxSelector.luaOnPopupChanged(isOpen)
		pg.global.ui:refreshLockCursor()
	end

	pg.global.navMgr:AddLuaBeforeDragBeginListener("PetManagementCtrl", function()
		if not self:getUIVisible() then
			return
		end

		local warehouse = self.petWarehouse

		if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE and warehouse and (warehouse:isWarehouseSelectorPopupOpen() or warehouse:isTipsModal() or warehouse:isPetTipOpen()) then
			self:startFrameTimer(function()
				if pg.global.navMgr and pg.global.navMgr.IsDragging then
					self:cancelNavDragExplicit()
				end
			end, 1)

			return
		end

		pg.global.navMgr.IsOffsetOverride = true
		pg.global.navMgr.KeepFocusOnSuccessfulDrag = true
		pg.global.navMgr.OffsetOverrideValue = Vector2(0, 0.4)
	end)
	pg.global.navMgr:AddLuaDragEndListener("PetManagementCtrl", function()
		pg.global.navMgr.IsOffsetOverride = false
		pg.global.navMgr.KeepFocusOnSuccessfulDrag = false
	end)
	self.view.midPanelUComponent:SetNavGroupAllowSelectOnRestore(true)
	self.view.petListUWidget:SetNavGroupAllowSelectOnRestore(true)
end

function PetManagementCtrl:onPerformPetBoxScroll(inputInfo)
	if pg.game.input:isUsingGamepad() then
		return true
	end

	if self.onMoveDisplay or self.isDragging then
		return true
	end

	local isPre = PetManagementDataHelper.getSwitchBoxPageIsPre(inputInfo and inputInfo.valueVec2 and inputInfo.valueVec2.y)

	if isPre == nil then
		return true
	end

	local warehouse = self.petWarehouse

	if warehouse and warehouse.handleWarehouseBoxScroll then
		local result = warehouse:handleWarehouseBoxScroll(isPre)

		if result == "pass" then
			return true
		end

		if result == "consume" then
			return false
		end
	end

	if self.inFilterMode then
		return true
	end

	if self.view.boxSelector and self.view.boxSelector.isPopup then
		return true
	end

	local button = isPre and self.view.btnLeftUButton or self.view.btnRightUButton

	if IsNil(button) then
		return true
	end

	button:OnClickSimulate()

	return false
end

function PetManagementCtrl:getWhiteList()
	local whiteList = {}

	whiteList[UIConst.UI_ID_REPLACE_SKILL_POPUP] = true
	whiteList[UIConst.UI_ID_PET_MANAGEMENT_FILTER] = true

	return whiteList
end

function PetManagementCtrl:applyManagementUIMode(uiMode)
	self.view.root:TryChangePage("UIMode", uiMode)

	if uiMode == 2 then
		local rightPanel = self.view.rightPanelUComponent

		if not IsNil(rightPanel) then
			rightPanel:SetActive(true)
			rightPanel:SetActiveFastest(true)
		end
	end
end

function PetManagementCtrl:switchManagementPages(index)
	if self.inReleaseMode then
		return
	end

	if index == self.currentPage then
		return
	end

	if index == UIConst.PetMgrTabType.WAREHOUSE then
		self.warehouseReturnPage = self.currentPage

		if self.boxPets and self.model and self.model:isHomePetMode() then
			self.boxPets:exitHomePetMode()
		end

		self:applyManagementUIMode(1)
		self.petWarehouse:showWarehouse()
	else
		self:applyManagementUIMode(self.model:isHomePetMode() and 2 or 0)
		self.petWarehouse:hideWarehouse()

		if self.boxPets then
			self.boxPets:invalidateDragReleaseSession()
		end
	end

	if index ~= UIConst.PetMgrTabType.WAREHOUSE then
		self.view.root:TryChangePage("ListType", index)
	end

	self.currentPage = index

	if self.boxPets then
		self.boxPets:refreshBoxPetsActions()

		if index == UIConst.PetMgrTabType.WAREHOUSE then
			self.petWarehouse:clearBagPetSelection()
			self.boxPets:restoreDefaultHeadOverlayOnWarehouseTab()
		end
	end

	self.warehouseLeftBatch:refreshVisibility()

	if self.model.worldRacingTrackId then
		self.fightPets:refreshGroupSelector()
	end

	if index == UIConst.PetMgrTabType.BATTLE or self.model.worldRacingTrackId then
		self.fightPets:refreshFightBtn()
	end

	self:refreshBaseNavigationSubArea(0)
	self:_syncTopRightTabVisual()

	if pg.global.navMgr then
		local NavFocusState = CS.XGUI.Navigation.NavFocusState
		local isWareHouse = index == UIConst.PetMgrTabType.WAREHOUSE

		pg.global.navMgr:SetNavGroupItemFocusStateOverride("ComPetList", true, isWareHouse and NavFocusState.Hover or NavFocusState.Select)
		pg.global.navMgr:SetNavGroupItemFocusStateOverride("WarehouseRightPanel", true, isWareHouse and NavFocusState.Hover or NavFocusState.Select)
		self:refreshConsoleBarState()
	end
end

function PetManagementCtrl:isInRightNavigation()
	return false
end

function PetManagementCtrl:refreshBaseNavigationSubArea(areaIdx)
	return
end

function PetManagementCtrl:getBaseGamepadSubAreaIdx(areaIdx)
	if areaIdx == 0 then
		if self.inReleaseMode then
			return 2
		end

		if self.currentPage == 1 then
			return 1
		end

		local isSupportMode

		isSupportMode = not not self.fightPets and not self.fightPets.isNormalBattleMode ~= false

		if isSupportMode then
			return 3
		else
			return 0
		end
	elseif areaIdx == 1 then
		if self.inFilterMode then
			return 1
		else
			return 0
		end
	end

	return 0
end

function PetManagementCtrl:onReleaseModeChange(isInReleaseMode)
	if self.petWarehouse then
		self.petWarehouse:refreshBatchDimming()
	end

	self:_refreshTopRightTabsState()
	self:refreshBaseNavigationSubArea(0)
	self:refreshMultiSelectBtnForbidden()

	if self.warehouseLeftBatch then
		self.warehouseLeftBatch:refreshVisibility()
	end

	self:refreshConsoleBarState()
end

function PetManagementCtrl:initNavBattleMode()
	self:refreshBaseNavigationSubArea(0)
end

function PetManagementCtrl:openManagePage(show)
	if show then
		self.view.root:TryChangePage("ListType", 2)
	else
		self.view.root:TryChangePage("ListType", self.currentPage)
		self.fightPets:refreshFightBtn()
	end
end

function PetManagementCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function PetManagementCtrl:getRightPanelCurrentPage()
	local _, page = self.view.rightPanelUComponent:TryGetCurrentPage("tabInfo")

	return page
end

function PetManagementCtrl:getListTypeCurrentPage()
	local _, page = self.view.root:TryGetCurrentPage("ListType")

	return page
end

function PetManagementCtrl:shouldHoldRecycleRefresh()
	local petManage = pg and pg.game and pg.game.petManage

	if not petManage then
		return false
	end

	return petManage:isRecycleVisualHeld()
end

function PetManagementCtrl:refreshPetBox(isHoverIn)
	local patchUnchangedSlots = false

	if self.boxPets and self.boxPets._patchUnchangedPetSlots == true then
		patchUnchangedSlots = true
	end

	if self.boxPets then
		self.boxPets._patchUnchangedPetSlots = nil
	end

	if self:shouldHoldRecycleRefresh() or pg.me and pg.me.isRecycling then
		return
	end

	if Utils.isTable(isHoverIn) then
		isHoverIn = nil
	end

	self.boxPets:refreshPetList(isHoverIn, nil, patchUnchangedSlots)
	self.boxPets:refreshBoxSelector()
	self.boxLists:refreshBoxList()
	self.petDetails:refreshHomeState()
end

function PetManagementCtrl:onPetFormationUpdate()
	if self:shouldHoldRecycleRefresh() then
		self._recycleFormationRefreshDirty = true

		return
	end

	local temporaryFormation = self.model:getTemporaryFormation()
	local quickLinkPetId = temporaryFormation and temporaryFormation[1]
	local quickLinkChanged = self.quickLinkPetId ~= quickLinkPetId

	if quickLinkChanged then
		self.quickLinkPetId = quickLinkPetId

		local petInfos = self.model:getGroupInfoById(self.model:getSelectGroupId())

		self.model:setCurSelectPetId(quickLinkPetId or petInfos[1] and petInfos[1].id)

		if self.model.curSelectPetId then
			local boxId = self.model:findBoxIdByPetId(self.model.curSelectPetId)

			if boxId then
				self.model.selectBoxId = boxId
			end
		end
	end

	self.fightPets:refreshFightList()
	self.fightPets:refreshGroupSelector()

	local refreshVersion = self._recycleRefreshVersion

	TimerManager.addNextFrameCb(function()
		if not self.boxPets or refreshVersion ~= self._recycleRefreshVersion then
			return
		end

		if self:shouldHoldRecycleRefresh() then
			self._recycleFormationRefreshDirty = true

			return
		end

		if not self.boxPets:tryRefreshChangedBattleBadges() then
			self.boxPets:refreshPetList()
		end

		if quickLinkChanged then
			self.boxPets:selectItemIfExists(self.model.curSelectPetId)
			self.explorePets:selectItemIfExists(self.model.curSelectPetId)
		end
	end)
	self.boxPets:refreshBoxSelector()
	self.boxLists:refreshBoxList()

	if self.delayRefreshPetFormationTimer then
		TimerManager.removeTimer(self.delayRefreshPetFormationTimer)

		self.delayRefreshPetFormationTimer = nil
	end

	self.delayRefreshPetFormationTimer = TimerManager.addTimer(0.1, function()
		if refreshVersion ~= self._recycleRefreshVersion then
			return
		end

		self.delayRefreshPetFormationTimer = nil

		if self:shouldHoldRecycleRefresh() then
			self._recycleFormationRefreshDirty = true

			return
		end

		self:showPetInfo(self.model:setUpPetInfo(pg.me:getPetInfo(self.model.curSelectPetId)), true)
	end)
end

function PetManagementCtrl:onPetIsPutInHomeChanged()
	if not self.boxPets then
		return
	end

	self.boxPets:refreshPetList()
	self.boxPets:refreshBoxSelector()
end

function PetManagementCtrl:onPetExploreFormationUpdate()
	if self:shouldHoldRecycleRefresh() then
		self._recycleFormationRefreshDirty = true

		return
	end

	self.explorePets:refreshExploreList()

	local refreshVersion = self._recycleRefreshVersion

	TimerManager.addNextFrameCb(function()
		if not self.boxPets or refreshVersion ~= self._recycleRefreshVersion then
			return
		end

		if self:shouldHoldRecycleRefresh() then
			self._recycleFormationRefreshDirty = true

			return
		end

		if not self.boxPets:tryRefreshChangedBattleBadges() then
			self.boxPets:refreshPetList()
		end
	end)
	self.boxPets:refreshBoxSelector()
	self.boxLists:refreshBoxList()

	if self.delayRefreshPetExploreTimer then
		TimerManager.removeTimer(self.delayRefreshPetExploreTimer)

		self.delayRefreshPetExploreTimer = nil
	end

	self.delayRefreshPetExploreTimer = TimerManager.addTimer(0.1, function()
		if refreshVersion ~= self._recycleRefreshVersion then
			return
		end

		self.delayRefreshPetExploreTimer = nil

		if self:shouldHoldRecycleRefresh() then
			self._recycleFormationRefreshDirty = true

			return
		end

		self:showPetInfo(self.model:setUpPetInfo(pg.me:getPetInfo(self.model.curSelectPetId)), true)
	end)
end

function PetManagementCtrl:onWorldRacingTeamEdited(trackId)
	if trackId == self.model.worldRacingTrackId then
		self:refreshAll()
	end
end

function PetManagementCtrl:requestRefreshAfterEvolution()
	if not self:checkUIOpen() then
		return
	end

	if not self:checkUIVisible() then
		self.refreshAfterEvolutionPending = true

		return
	end

	self.refreshAfterEvolutionPending = nil

	self:refreshAll()
end

function PetManagementCtrl:refreshAll()
	if self:shouldHoldRecycleRefresh() then
		self._recycleFormationRefreshDirty = true

		return
	end

	self._refreshAllPending = true

	local refreshVersion = self._recycleRefreshVersion

	TimerManager.addNextFrameCb(function()
		if not self.fightPets or refreshVersion ~= self._recycleRefreshVersion then
			return
		end

		self._refreshAllPending = nil

		if self:shouldHoldRecycleRefresh() then
			self._recycleFormationRefreshDirty = true

			return
		end

		self.fightPets:refreshFightList()
		self.explorePets:refreshExploreList()
		self.boxPets:refreshPetList()
		self.boxPets:refreshBoxSelector()
		self.boxLists:refreshBoxList()
	end)
end

function PetManagementCtrl:onFightGroupChanged()
	if self:shouldHoldRecycleRefresh() then
		self._recycleFormationRefreshDirty = true

		return
	end

	self.fightPets:refreshFightBtn()
	self:onPetFormationUpdate()
end

function PetManagementCtrl:onBoxMapSequenceChanged(isManual)
	if self:shouldHoldRecycleRefresh() then
		return
	end

	self.boxPets:refreshPetList(nil, isManual)
	self.boxPets:refreshBoxSelector()
	self.boxLists:refreshBoxList()
	self.petDetails:refreshHomeState()
end

function PetManagementCtrl:checkInCombat()
	local pawn = pg.pawn
	local isRogue = self.fightPets and self.fightPets.isRogueMode

	if pawn:isInCombat() and not isRogue then
		pg.global.showBubbleMessage(NoticeDef.SWITCH_PET_IN_COMBAT)

		return true
	end

	return false
end

function PetManagementCtrl:showRename(renameType, forceId, ensureCb, cancelCb, loadCb)
	local title, id, text

	if renameType == self.model.RENAME_FOR_PET then
		title = pg.getGameString("RENAME_TIPS_PET")
		id = self.model.curSelectPetId
		text = self.model:getPetName(id)
	elseif renameType == self.model.RENAME_FOR_GROUP then
		title = pg.getGameString("RENAME_TIPS_GROUP")
		text = self.model:getGroupNameByIndex(forceId)
	elseif renameType == self.model.RENAME_FOR_BOX then
		title = pg.getGameString("RENAME_TIPS_BOX")
		text = self.model:getBoxNameById(forceId)
	end

	if forceId then
		id = forceId
	end

	if renameType == self.model.RENAME_FOR_PET and not PetRenameValidator.canRenamePet(id) then
		PetRenameValidator.showRenameLockedTip()

		return
	end

	local extraConfig = {
		plainTextOnly = true,
		characterLimit = renameType == self.model.RENAME_FOR_BOX and 12 or 14,
		text = text or ""
	}

	if renameType == self.model.RENAME_FOR_GROUP then
		extraConfig.placeholder = text or ""
		extraConfig.text = ""
		extraConfig.emptyAsCancel = true
	end

	pg.global.ui.tips:showCommonInput(title, function(newName)
		if string.isNilOrEmpty(newName) or string.find(newName, "%s") then
			pg.global.showBubbleMessageRaw(pg.getGameString("NAME_NOT_VALID"))

			return true
		end

		self.model:trySyncRename(newName, renameType, id)

		if ensureCb then
			ensureCb()
		end
	end, function()
		if cancelCb then
			cancelCb()
		end
	end, extraConfig, loadCb)
end

function PetManagementCtrl:onGroupNameChanged(info)
	self.fightPets:refreshGroupSelector()
	self.fightPets:refreshSingleGroupSelectorItemName(info.index, info.newName)
end

function PetManagementCtrl:onBoxNameChanged(info)
	self.boxPets:refreshBoxSelector()
	self.boxPets:refreshSingleBoxSelectorItemName(info.index, info.newName)
end

function PetManagementCtrl:onPetBalanceReset(body)
	if not Utils.isTable(body) or type(body.petId) ~= "string" then
		return
	end

	if not body.success then
		if self.petDetails and self.petDetails.refreshBalanceResetEntry then
			self.petDetails:refreshBalanceResetEntry()
		end

		return
	end

	local petId = body.petId

	self:tryRefreshFightPets(petId)

	if self.boxPets then
		self.boxPets:refreshPetList()
		self.boxPets:refreshBoxSelector()
	end

	if self.boxLists then
		self.boxLists:refreshBoxList()
	end

	if self.model and self.model.curSelectPetId == petId and pg.me then
		local petInfo = pg.me:getPetInfo(petId)

		if petInfo then
			self:showPetInfo(self.model:setUpPetInfo(petInfo))

			return
		end
	end

	if self.petDetails and self.petDetails.refreshBalanceResetEntry then
		self.petDetails:refreshBalanceResetEntry()
	end
end

function PetManagementCtrl:onRecyclePet()
	self:refreshRecyclePetVisual(true)
end

function PetManagementCtrl:onRecyclePetInterrupted()
	self:refreshRecyclePetVisual(false)
end

function PetManagementCtrl:refreshRecyclePetVisual(completed)
	if self:shouldHoldRecycleRefresh() or pg.me and pg.me.isRecycling then
		return
	end

	self:clearOptPetBoxRefreshFrame()

	self._recycleRefreshVersion = (self._recycleRefreshVersion or 0) + 1

	if self.delayRefreshPetFormationTimer then
		TimerManager.removeTimer(self.delayRefreshPetFormationTimer)

		self.delayRefreshPetFormationTimer = nil
	end

	if self.delayRefreshPetExploreTimer then
		TimerManager.removeTimer(self.delayRefreshPetExploreTimer)

		self.delayRefreshPetExploreTimer = nil
	end

	local warehouse = self.petWarehouse

	if warehouse then
		warehouse._bagRefreshNeedsFocus = nil
		warehouse._bagRefreshBypassHold = nil
		warehouse._bagPatchUnchanged = nil
	end

	if warehouse and warehouse.prepareBagFocusAfterMoveIn then
		warehouse:prepareBagFocusAfterMoveIn()
	end

	local selectedPetInfo

	if not completed and self.model.curSelectPetId then
		selectedPetInfo = self.model:getSinglePetInfo(self.model.curSelectPetId)

		if selectedPetInfo and not selectedPetInfo.id then
			selectedPetInfo = nil
		end
	end

	if not selectedPetInfo then
		self.model:setCurSelectPetId(nil)
	end

	if self._recycleFormationRefreshDirty or self._refreshAllPending then
		self._recycleFormationRefreshDirty = nil
		self._refreshAllPending = nil

		self.fightPets:refreshFightList()
		self.fightPets:refreshGroupSelector()
		self.fightPets:refreshFightBtn()
		self.explorePets:refreshExploreList()
	end

	self.boxPets:refreshReleaseAvailability()
	self.boxPets:refreshPetList()
	self.boxPets:refreshBoxSelector()
	self.boxLists:refreshBoxList()

	if completed then
		self.boxPets:modifyBatchReleasePetIds(nil, nil, true)
	else
		self.boxPets:refreshBatchReleasePanelState()
	end

	self:showPetInfo(selectedPetInfo)

	if warehouse and warehouse.restoreBagFocusAfterMoveIn then
		warehouse:restoreBagFocusAfterMoveIn()
	end

	TimerManager.addNextFrameCb(function()
		if self._isOpen and self.inReleaseMode and self.boxPets and pg.me and not pg.me.isRecycling and not self:shouldHoldRecycleRefresh() then
			self.boxPets:enablePetsDrag()
		end
	end)
end

function PetManagementCtrl:onGivePet(errorCode)
	if errorCode and errorCode == Const.FollowGivePetError.SUCCESS then
		self.model:setCurSelectPetId(nil)
		self.boxPets:refreshPetList()
		self.boxPets:refreshBoxSelector()
		self.boxLists:refreshBoxList()
		self.boxPets:modifyBatchReleasePetIds(nil, nil, true)
		self:showPetInfo()
	end
end

function PetManagementCtrl:showPetInfo(data, force)
	self.petDetails:refreshPetInfoDetail(data, force)
end

function PetManagementCtrl:onPetEvolveChange(info)
	if info.canStageUp == nil then
		return
	end

	self.petDetails:refreshCanEvolve(info.canStageUp)

	if info.petId == self.model.curSelectPetId then
		self.petDetails:refreshEvolveRedDot()
	end
end

function PetManagementCtrl:onPetEvolveRedDotRecordUpdate()
	if self.model.curSelectPetId ~= nil then
		self.petDetails:refreshEvolveRedDot()
	end
end

function PetManagementCtrl:onPetCustomNameChanged(info)
	local petId = info.petId

	self:tryRefreshFightPets(petId)

	if petId == self.model.curSelectPetId then
		local name = self.model:getCurPetName()

		self.petDetails:refreshPetName(name)
	end
end

function PetManagementCtrl:updatePetIntimacyListCache(petId, intimacy)
	local petInfoLists = {
		self.boxPets.petInfos,
		self.boxPets.inFightPetInfos,
		self.boxPets.inExplorePetInfos
	}

	for _, petInfos in pairs(petInfoLists) do
		for _, petInfo in pairs(petInfos) do
			if petInfo.id == petId then
				petInfo.fetter = intimacy

				break
			end
		end
	end

	local uiLists = {
		self.fightPets.fightPetList,
		self.fightPets.listSupportUList,
		self.fightPets.rogueBattleUList,
		self.fightPets.bossRushBattleUList,
		self.explorePets.listCharUList
	}

	for _, uiList in pairs(uiLists) do
		if uiList then
			local buttons = uiList:GetAllButtons()

			for i = 0, buttons.Length - 1 do
				local petInfo = buttons[i].dataFromUList

				if petInfo and petInfo.id == petId then
					petInfo.fetter = intimacy

					break
				end
			end
		end
	end
end

function PetManagementCtrl:onPetIntimacyChanged(info)
	self:updatePetIntimacyListCache(info.petId, info.intimacy)

	if self.petDetails then
		self.petDetails:onPetIntimacyChanged(info)
	end
end

function PetManagementCtrl:tryRefreshFightPets(petId)
	if self.model:checkInCurrentFight(petId) then
		self.fightPets:refreshFightList()
	end

	if self.fightPets and self.fightPets.isRogueMode then
		self.fightPets:TryRefreshRoguePetElement(petId)
	end
end

function PetManagementCtrl:onPetLevelChanged(info)
	local oldProp = {
		[Const.BASE_PROPERTY_HP_IDX] = {
			total = 0
		},
		[Const.BASE_PROPERTY_ATK_IDX] = {
			total = 0
		},
		[Const.BASE_PROPERTY_DEF_IDX] = {
			total = 0
		},
		[Const.BASE_PROPERTY_EP_REGEN_FORCE_IDX] = {
			total = 0
		},
		[Const.BASE_PROPERTY_DEF_MAG_IDX] = {
			total = 0
		},
		[Const.BASE_PROPERTY_ATK_MAG_IDX] = {
			total = 0
		}
	}

	if self.recordCurPetPropData then
		for k, v in pairs(self.recordCurPetPropData) do
			if oldProp[k] then
				oldProp[k].total = v
			end
		end
	end

	TimerManager.addTimer(0.2, function()
		local petId = info.petId

		self:tryRefreshFightPets(petId)
		self.boxPets:refreshPetList()
		self.boxPets:refreshBoxSelector()
		self.boxLists:refreshBoxList()
		self:showPetInfo(self.model:setUpPetInfo(pg.me:getPetInfo(petId)))

		local index = self.boxPets:getListIndexByPetId(petId)

		if index ~= nil then
			self.boxPets:refreshPetSelectedStatus(index)
		else
			index = self.fightPets:getListIndexByPetId(petId)

			if index ~= nil then
				self.fightPets:refreshPetSelectedStatus(index)
			end
		end

		info.oldProp = oldProp

		if info.oldLevel < info.newLevel then
			pg.global.ui:open(UIConst.UI_ID_PET_LEVEL_UP, info)
		end
	end)
end

function PetManagementCtrl:onPetFavoriteChanged(info)
	TimerManager.addNextFrameCb(function()
		local pet = self.player:getPetInfo(info[1])
		local petInfo = self.model:setUpPetInfo(pet)

		self.petDetails:resetBtnState(petInfo)
		self.boxPets:refreshSingleCardFavoriteState(info[1], info[2], petInfo)

		if self.inFilterMode then
			self.boxPets:refreshPetList()
		end

		self.fightPets:refreshFightList()
	end)
end

function PetManagementCtrl:onPetFavoriteTypeChanged(info)
	TimerManager.addNextFrameCb(function()
		local pet = self.player:getPetInfo(info[1])
		local petInfo = self.model:setUpPetInfo(pet)

		self.petDetails:resetBtnState(petInfo)
		self.boxPets:refreshSingleCardFavoriteState(info[1], petInfo.favoriteType, petInfo)

		if self.inFilterMode then
			self.boxPets:refreshPetList()
		end

		self.fightPets:refreshFightList()
		PetManagementUtils.onPetFavoriteChanged(pet)
	end)
end

function PetManagementCtrl:onPetCurAbilityChanged(info)
	local petId = info.petId

	if petId == self.model.curSelectPetId then
		self.petDetails:refreshSkillList(petId)
	end
end

function PetManagementCtrl:checkCurrentPetInfosContainsPet(isFight, exploreSlotIndex)
	return self.boxPets:checkCurrentPetInfosContainsPet(isFight, exploreSlotIndex)
end

function PetManagementCtrl:onPetHpChanged(info)
	return
end

function PetManagementCtrl:onExplorePetRevivePercentChanged(petInfoMessageBody)
	self.explorePets:onExplorePetRevivePercentChanged(petInfoMessageBody)
end

function PetManagementCtrl:highLightExploreSlot(resetAll, exploreSkillsData)
	self.explorePets:highLightExploreSlot(resetAll, exploreSkillsData)
end

function PetManagementCtrl:onPetMoveFinished(info)
	local warehouse = self.petWarehouse

	if warehouse and warehouse.consumeWarehouseSlotMove and warehouse:consumeWarehouseSlotMove(info) then
		return
	end

	local moveRecords = self.toSwitchBoxPets
	local moveRecord, moveRecordId = self:getSwitchBoxPetsRecord(info.preBoxIndex, info.preSlotIndex, info.toBoxIndex, info.toSlotIndex, moveRecords)
	local isTimedOutRecord = false

	if not moveRecord then
		moveRecords = self:getTimedOutSwitchBoxPets()
		moveRecord, moveRecordId = self:getSwitchBoxPetsRecord(info.preBoxIndex, info.preSlotIndex, info.toBoxIndex, info.toSlotIndex, moveRecords)
		isTimedOutRecord = moveRecord ~= nil
	end

	if isTimedOutRecord then
		self:removeSwitchBoxPetsRecord(moveRecordId, moveRecord, moveRecords)

		return
	end

	if not moveRecord then
		return
	end

	self._petMoveFinishSeq = (self._petMoveFinishSeq or 0) + 1

	local moveFinishSeq = self._petMoveFinishSeq

	self:removeSwitchBoxPetsRecord(moveRecordId, moveRecord, moveRecords)

	local useFilterSafeCompletion = moveRecord and (moveRecord.inFilterModeAtDispatch or self.inFilterMode)

	if useFilterSafeCompletion then
		self.onMoveDisplay = true

		self.boxPets:disablePetsDrag()
		self:startTimer(function()
			if not self:canFinishPetMove(moveFinishSeq) then
				return
			end

			self.onMoveDisplay = false

			self.boxPets:clearNavMoveFocus()
			self.boxPets:enablePetsDrag()
		end, 0.2)

		return
	end

	local isSameBoxMove = info.preBoxIndex == info.toBoxIndex

	if isSameBoxMove then
		self.onMoveDisplay = true

		self.boxPets:disablePetsDrag()
		self:startTimer(function()
			if not self:canFinishPetMove(moveFinishSeq) then
				return
			end

			self.boxPets:refreshPetSelectedStatus(info.toSlotIndex - 1)

			self.onMoveDisplay = false

			self.boxPets:clearNavMoveFocus()
			self.boxPets:enablePetsDrag()
		end, 0.2)

		return
	end

	self.boxPets:playAniEventByBoxIndexAndSlotIndex(info.toBoxIndex, info.toSlotIndex)

	if info.isSwap then
		self.boxPets:playAniEventByBoxIndexAndSlotIndex(info.preBoxIndex, info.preSlotIndex)
	end

	self.onMoveDisplay = true

	self.boxPets:disablePetsDrag()

	local showMovedBoxAfterDrop = self:shouldShowMovedBoxAfterDrop(moveRecord)

	if not showMovedBoxAfterDrop then
		if self.model:getSelectBoxId() ~= info.preBoxIndex then
			self.boxPets:switchBoxToIdx(info.preBoxIndex)
		end

		self:startTimer(function()
			if not self:canFinishPetMove(moveFinishSeq) then
				return
			end

			self.onMoveDisplay = false

			self.boxPets:clearNavMoveFocus()
			self.boxPets:enablePetsDrag()
		end, 0.2)

		return
	end

	if self.model:getSelectBoxId() ~= info.toBoxIndex then
		self.boxPets:switchBoxToIdx(info.toBoxIndex)
	end

	self:startTimer(function()
		self.boxPets:refreshPetSelectedStatus(info.toSlotIndex - 1)
	end, 0.2)
	self:startTimer(function()
		self.boxPets:switchBoxToIdx(info.preBoxIndex)
	end, 1)
	self:startTimer(function()
		if not self:canFinishPetMove(moveFinishSeq) then
			return
		end

		self.onMoveDisplay = false

		self.boxPets:clearNavMoveFocus()
	end, 1.1)
	self:startTimer(function()
		if not self:canFinishPetMove(moveFinishSeq) then
			return
		end

		self.boxPets:enablePetsDrag()
	end, 1.2)
end

function PetManagementCtrl:event_CarryEquipped(info)
	if self.petDetails then
		self.petDetails:setCarryItem(info.petId)
		self:startTimer(function()
			self.petDetails:setTotalAttribute(info.petId)
			self.petDetails:previewMaxLevel()
		end, 0.2)
	end
end

function PetManagementCtrl:event_CarryUnload(info)
	if self.petDetails then
		self.petDetails:setCarryItem(info.petId)
		self:startTimer(function()
			self.petDetails:setTotalAttribute(info.petId)
			self.petDetails:previewMaxLevel()
		end, 0.2)
	end
end

function PetManagementCtrl:event_CarryCertify(info)
	if not info or info.petId ~= self.model.curSelectPetId or not self.petDetails then
		return
	end

	self.petDetails:setCarryItem(info.petId)
end

function PetManagementCtrl:onInputDeviceChanged()
	if pg.global.navMgr and pg.global.navMgr.IsDragging then
		self:cancelNavDragExplicit(true)
	end

	if self.petDetails then
		self.petDetails:onInputDeviceChanged()
	end

	if self.petWarehouse and self.petWarehouse.refreshWarehousePageHotkeyPaths then
		self.petWarehouse:refreshWarehousePageHotkeyPaths()
	end

	self:refreshConsoleBarState()
	self:refreshLeftPanelHotKeyVisible()
	self:refreshLeftPanelNavFocus()
end

function PetManagementCtrl:refreshLeftPanelHotKeyVisible()
	self:changeLeftPanelHotKeyVisible(false)
end

function PetManagementCtrl:changeLeftPanelHotKeyVisible(isVisible)
	if not pg.game.input:isUsingGamepad() then
		isVisible = false
	end
end

function PetManagementCtrl:onPetBreakThroughSuccess(info)
	if self.petDetails then
		local petInfo = pg.me:getPetInfo(info.petId)

		self.petDetails:refreshCanBreakThrough(Utils.isPetNeedBreakthrough(petInfo))

		local index = self.boxPets:getListIndexByPetId(info.petId)

		if index ~= nil then
			self.boxPets:refreshPetSelectedStatus(index)
		else
			index = self.fightPets:getListIndexByPetId(info.petId)

			if index ~= nil then
				self.fightPets:refreshPetSelectedStatus(index)
			end
		end
	end
end

function PetManagementCtrl:dismiss()
	UICtrl.dismiss(self)
	self.model:clearOnDismiss()
end

function PetManagementCtrl:showNormalList(enable)
	if enable then
		self.view.boxPetNewList:SetActiveFastestAndMarkIgnoreLayout(true)
		self.view.boxPetFilterList:SetActiveFastestAndMarkIgnoreLayout(false)
		self:showBoxLock(self._preMidBoxLockStatusCode or 0, true)
	else
		self.view.boxPetNewList:SetActiveFastestAndMarkIgnoreLayout(false)
		self.view.boxPetFilterList:SetActiveFastestAndMarkIgnoreLayout(true)
		self:showBoxLock(0, true)
	end

	self.view.animationWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

	if self.boxPets then
		self.boxPets:applyMidListsNavInteractable(enable)
	end
end

function PetManagementCtrl:refreshTopRightTabList(info)
	self.m_openAutoSelectedTab = info and info.tab or 1

	local isHideOtherTab = info and info.hideOtherTab
	local tabListData = self.model:getTopRightTabUListData(isHideOtherTab)

	if tabListData and not self.m_topRightTabListFinished then
		function self.view.topRightTabUList.luaRenderItem(button, index, data)
			self:m_refreshTopRightTabItem(button, index, data)
		end

		self.view.topRightTabUList:SetList(tabListData)

		self.m_topRightTabListFinished = true
	end
end

function PetManagementCtrl:m_refreshTopRightTabItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local name1 = objectReference:GetRefValue("name1")
	local name2 = objectReference:GetRefValue("name2")

	ClientTextUtils.setText(name1, pg.getGameString(data.nameKey or ""))
	ClientTextUtils.setText(name2, pg.getGameString(data.nameKey or ""))

	function button.luaClick()
		self:switchManagementPages(index)
	end

	self.m_topRightTabItemList = self.m_topRightTabItemList or {}
	self.m_topRightTabItemList[index] = {
		button = button,
		data = data
	}

	self:_refreshTopRightTabsState()

	if self.m_openAutoSelectedTab == index + 1 then
		button:OnClickSimulate()

		self.m_openAutoSelectedTab = nil

		self.explorePets:trySelectInitialSlot()
	end
end

function PetManagementCtrl:refreshBoxListBtnHoverPro(val)
	self.boxPets:refreshOnDragPro(val)
end

function PetManagementCtrl:setTopRightTabsSwitchLocked(locked)
	if self.view and self.view.topRightTabUList then
		self.view.topRightTabUList:SetSwitchForceHidden(locked and true or false)
	end
end

function PetManagementCtrl:_syncTopRightTabVisual()
	local items = self.m_topRightTabItemList

	if not items then
		return
	end

	local current = self.currentPage
	local selectedIndex

	for index, item in pairs(items) do
		local isSelected = index == current

		if isSelected then
			selectedIndex = index
		end

		local button = item and item.button

		if button and not IsNil(button) then
			button:TryChangePage("button", isSelected and 5 or 0)
		end
	end

	local tabList = self.view and self.view.topRightTabUList

	if selectedIndex ~= nil and tabList and not IsNil(tabList) then
		tabList:SelectItem(selectedIndex, false)
	end
end

function PetManagementCtrl:_refreshTopRightTabsState()
	local inReleaseMode = self.inReleaseMode == true
	local batch = self.petWarehouse and self.petWarehouse.batch
	local inWarehouseBatch = batch and batch.active == true
	local hideTabList = inReleaseMode

	if self.currentPage == UIConst.PetMgrTabType.WAREHOUSE then
		hideTabList = inReleaseMode or inWarehouseBatch
	end

	local showTabsAgain = hideTabList ~= true and self._topRightTabsWereHidden == true

	self._topRightTabsWereHidden = hideTabList == true

	self:setTopRightTabsSwitchLocked(hideTabList or self.isDragging == true)

	local tabList = self.view and self.view.topRightTabUList

	if tabList then
		tabList:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, hideTabList)
	end

	if not self.m_topRightTabItemList then
		return
	end

	for index, item in pairs(self.m_topRightTabItemList) do
		local button = item and item.button

		if button and not IsNil(button) then
			button:SetActive(not hideTabList)
		end
	end

	if showTabsAgain then
		self:_syncTopRightTabVisual()
	end

	self:_setTopRightTabGamepadHintsVisible(not hideTabList)
end

function PetManagementCtrl:_setTopRightTabGamepadHintsVisible(visible)
	local view = self.view

	if not view then
		return
	end

	local keys = {
		view.barLHotKeyContent,
		view.barRHotKeyContent
	}

	for i = 1, #keys do
		local key = keys[i]

		if key and not IsNil(key) then
			local go = key.gameObject

			if go and not IsNil(go) then
				go:SetActiveEx(visible)
			end
		end
	end
end

function PetManagementCtrl:_refreshPvpAverage()
	local average = self.model.isPvp

	self.view.tipInfoUWidget:SetActive(average)
	self.view.tabBarUWidget:SetActive(not average)

	if average then
		local tipInfoRefObj = self.view.tipInfoUWidget:GetComponent("ObjectReference")
		local textTipsUSDFText = tipInfoRefObj:GetRefValue("textTipsUSDFText")
		local buttonUButton = tipInfoRefObj:GetRefValue("buttonUButton")

		ClientTextUtils.setText(textTipsUSDFText, pg.getGameString("PET_PVP_AVARAGE_TIP"))

		function buttonUButton.luaClick()
			pg.global.ui:open(UIConst.UI_ID_HELP, {
				helpId = SysConfigData.PET_PVP_AVARAGE_HELP_ID or 1
			})
		end
	end
end

function PetManagementCtrl:getPetBoxPosition(petId)
	local petBoxMap = pg and pg.me and pg.me.petBoxMap

	if not petBoxMap then
		return nil, nil
	end

	for boxIndex = 1, #petBoxMap do
		local petBox = petBoxMap[boxIndex]

		if petBox then
			for slotIndex = 1, petBox.slotCount do
				if petBox[slotIndex] == petId then
					return boxIndex, slotIndex
				end
			end
		end
	end

	return nil, nil
end

function PetManagementCtrl:hasSwitchBoxPetsRecord()
	return self.toSwitchBoxPets ~= nil and next(self.toSwitchBoxPets) ~= nil
end

function PetManagementCtrl:getTimedOutSwitchBoxPets()
	local uid = pg and pg.me and pg.me.uid

	if not uid then
		return nil
	end

	local timedOutRecords = PetManagementCtrl.timedOutSwitchBoxPetsByUid[uid]

	if not timedOutRecords then
		timedOutRecords = {}
		PetManagementCtrl.timedOutSwitchBoxPetsByUid[uid] = timedOutRecords
	end

	local expiredRecordIds = {}

	for recordId, record in pairs(timedOutRecords) do
		if not record.tombstoneExpireAt or record.tombstoneExpireAt <= Time.millisecondCache then
			table.insert(expiredRecordIds, recordId)
		end
	end

	for _, recordId in ipairs(expiredRecordIds) do
		timedOutRecords[recordId] = nil
	end

	return timedOutRecords
end

function PetManagementCtrl:moveActiveSwitchBoxPetsToTombstones(expectedDispatchSeq)
	if expectedDispatchSeq and self._activePetMoveDispatchSeq ~= expectedDispatchSeq then
		return false
	end

	if not self:hasSwitchBoxPetsRecord() then
		return false
	end

	local timedOutRecords = self:getTimedOutSwitchBoxPets()

	if not timedOutRecords then
		return false
	end

	for recordId, record in pairs(self.toSwitchBoxPets) do
		record.tombstoneExpireAt = Time.millisecondCache + self.PET_MOVE_TOMBSTONE_TTL_MS
		timedOutRecords[recordId] = record
	end

	self.toSwitchBoxPets = {}
	self._activePetMoveDispatchSeq = nil

	return true
end

function PetManagementCtrl:recordSwitchBoxPets(petIds, targetBoxIndexes, targetSlotIndexes, showMovedBoxAfterDrop)
	if self:hasSwitchBoxPetsRecord() then
		return false
	end

	local timedOutRecords = self:getTimedOutSwitchBoxPets()
	local preparedRecords = {}

	for i, petId in ipairs(petIds) do
		local preBoxIndex, preSlotIndex = self:getPetBoxPosition(petId)

		if not preBoxIndex or not preSlotIndex then
			return false
		end

		local targetBoxIndex = targetBoxIndexes[i]
		local targetSlotIndex = targetSlotIndexes[i]
		local timedOutRecord = self:getSwitchBoxPetsRecord(preBoxIndex, preSlotIndex, targetBoxIndex, targetSlotIndex, timedOutRecords)

		if timedOutRecord then
			return false
		end

		preparedRecords[i] = {
			petId = petId,
			preBoxIndex = preBoxIndex,
			preSlotIndex = preSlotIndex,
			boxIndex = targetBoxIndex,
			slotIndex = targetSlotIndex
		}
	end

	self.toSwitchBoxPets = {}
	self._petMoveDispatchSeq = (self._petMoveDispatchSeq or 0) + 1

	local dispatchSeq = self._petMoveDispatchSeq

	self._activePetMoveDispatchSeq = dispatchSeq

	for _, preparedRecord in ipairs(preparedRecords) do
		PetManagementCtrl._switchBoxPetRecordSeq = PetManagementCtrl._switchBoxPetRecordSeq + 1

		local recordId = PetManagementCtrl._switchBoxPetRecordSeq

		self.toSwitchBoxPets[recordId] = {
			petId = preparedRecord.petId,
			recordSeq = recordId,
			dispatchSeq = dispatchSeq,
			preBoxIndex = preparedRecord.preBoxIndex,
			preSlotIndex = preparedRecord.preSlotIndex,
			boxIndex = preparedRecord.boxIndex,
			slotIndex = preparedRecord.slotIndex,
			showMovedBoxAfterDrop = showMovedBoxAfterDrop ~= false,
			inFilterModeAtDispatch = self.inFilterMode == true
		}
	end

	self.onMoveDisplay = true

	self.boxPets:disablePetsDrag()
	self:startTimer(function()
		if not self:moveActiveSwitchBoxPetsToTombstones(dispatchSeq) then
			return
		end

		self._petMoveFinishSeq = (self._petMoveFinishSeq or 0) + 1
		self.onMoveDisplay = false

		self.boxPets:clearNavMoveFocus()
		self.boxPets:enablePetsDrag()
	end, self.PET_MOVE_REQUEST_TIMEOUT)

	return true
end

function PetManagementCtrl:getSwitchBoxPetsRecord(preBoxIndex, preSlotIndex, toBoxIndex, toSlotIndex, records)
	if not records then
		return nil, nil
	end

	local matchedRecord, matchedRecordId

	for recordId, record in pairs(records) do
		if record.preBoxIndex == preBoxIndex and record.preSlotIndex == preSlotIndex and record.boxIndex == toBoxIndex and record.slotIndex == toSlotIndex and (not matchedRecord or record.recordSeq < matchedRecord.recordSeq) then
			matchedRecord = record
			matchedRecordId = recordId
		end
	end

	return matchedRecord, matchedRecordId
end

function PetManagementCtrl:shouldShowMovedBoxAfterDrop(moveRecord)
	if not moveRecord then
		return true
	end

	return moveRecord.showMovedBoxAfterDrop ~= false
end

function PetManagementCtrl:removeSwitchBoxPetsRecord(recordId, expectedRecord, records)
	if not records or not recordId then
		return
	end

	if records[recordId] ~= expectedRecord then
		return
	end

	records[recordId] = nil

	if records == self.toSwitchBoxPets and not self:hasSwitchBoxPetsRecord() then
		self._activePetMoveDispatchSeq = nil
	end
end

function PetManagementCtrl:canFinishPetMove(moveFinishSeq)
	return self._petMoveFinishSeq == moveFinishSeq and not self:hasSwitchBoxPetsRecord()
end

function PetManagementCtrl:showBoxLock(lockStatusCode, notRecord)
	self.view.midPanelUComponent:TryChangePage("Lock", lockStatusCode)

	if notRecord then
		return
	end

	self._preMidBoxLockStatusCode = lockStatusCode
end

function PetManagementCtrl:onPetPropLearnChange(info)
	self:refreshAll()
end

function PetManagementCtrl:onPetInheritChange(info)
	self:refreshAll()
end

function PetManagementCtrl:onPetCarryLockChange(retInfo)
	self.petDetails:refreshOnCarryLockChange(retInfo.isLocked)
end

function PetManagementCtrl:onPetTransmogSchemeApplied()
	if self.petDetails then
		self.petDetails:tryRefreshPetPreview(true)
	end
end

function PetManagementCtrl:pauseUIScene()
	if self.uiScene then
		self.uiScene:pauseTargetTexture()
	end
end

function PetManagementCtrl:onSystemFunctionUnlocked(info)
	if self.petDetails then
		self.petDetails:refreshGotoCultivateUIBtnsActive()
	end
end

function PetManagementCtrl:requestRefreshPetBox(isHoverIn)
	if self:shouldHoldRecycleRefresh() then
		return
	end

	if Utils.isTable(isHoverIn) then
		isHoverIn = nil
	end

	local warehouse = self.petWarehouse
	local holdTransfer = false

	if warehouse and warehouse.shouldHoldTransferListRefresh and warehouse:shouldHoldTransferListRefresh() then
		holdTransfer = true
	end

	if holdTransfer and warehouse._bagRefreshBypassHold ~= true then
		return
	end

	if isHoverIn ~= nil then
		self._petBoxRefreshHover = isHoverIn
	end

	self._petBoxRefreshDirty = true

	if self._petBoxRefreshPending then
		return
	end

	self._petBoxRefreshPending = true
	self._petBoxRefreshFrameId = TimerManager.addNextFrameCb(function()
		self:_flushRefreshPetBox()
	end)
end

function PetManagementCtrl:_flushRefreshPetBox()
	self._petBoxRefreshFrameId = nil

	if self:shouldHoldRecycleRefresh() then
		self:clearOptPetBoxRefreshFrame()

		return
	end

	if self.boxPets then
		self.boxPets._patchUnchangedPetSlots = nil
	end

	if not self.boxPets then
		self._petBoxRefreshPending = nil
		self._petBoxRefreshDirty = nil
		self._petBoxRefreshHover = nil

		return
	end

	local warehouse = self.petWarehouse
	local holdTransfer = false

	if warehouse and warehouse.shouldHoldTransferListRefresh and warehouse:shouldHoldTransferListRefresh() then
		holdTransfer = true
	end

	if holdTransfer and (not warehouse or warehouse._bagRefreshBypassHold ~= true) then
		self._petBoxRefreshPending = nil
		self._petBoxRefreshDirty = nil
		self._petBoxRefreshHover = nil
		self._petBoxRefreshWaitedWarehouse = nil

		if warehouse then
			warehouse._bagRefreshNeedsFocus = nil
			warehouse._bagPatchUnchanged = nil
		end

		return
	end

	local petManage = pg and pg.game and pg.game.petManage

	if petManage and petManage.m_warehouseFlushPending and not self._petBoxRefreshWaitedWarehouse then
		self._petBoxRefreshWaitedWarehouse = true
		self._petBoxRefreshDirty = true
		self._petBoxRefreshFrameId = TimerManager.addNextFrameCb(function()
			self:_flushRefreshPetBox()
		end)

		return
	end

	self._petBoxRefreshWaitedWarehouse = nil

	if self._petBoxRefreshDirty then
		self._petBoxRefreshPending = true
		self._petBoxRefreshDirty = nil

		local hover = self._petBoxRefreshHover

		self._petBoxRefreshHover = nil
		warehouse = self.petWarehouse

		local wrapFocus = warehouse and warehouse._bagRefreshNeedsFocus == true

		if wrapFocus and pg.me and pg.me.isRecycling then
			warehouse._bagRefreshNeedsFocus = nil
			wrapFocus = false
		end

		if wrapFocus then
			warehouse._bagRefreshNeedsFocus = nil

			warehouse:prepareBagFocusAfterMoveIn()
		end

		if warehouse then
			warehouse._bagRefreshBypassHold = nil
		end

		local patchSlots = false

		if warehouse and warehouse.consumeBagSlotPatch and warehouse:consumeBagSlotPatch() then
			patchSlots = true
		end

		if patchSlots then
			self.boxPets._patchUnchangedPetSlots = true
		end

		self:refreshPetBox(hover)

		if patchSlots then
			self.boxPets._patchUnchangedPetSlots = nil
		end

		if wrapFocus then
			warehouse:restoreBagFocusAfterMoveIn()
		end
	end

	self._petBoxRefreshPending = nil

	if self._petBoxRefreshDirty then
		self:requestRefreshPetBox()
	end
end

function PetManagementCtrl:clearOptPetBoxRefreshFrame()
	if self._petBoxRefreshFrameId then
		TimerManager.delFrameCb(self._petBoxRefreshFrameId)

		self._petBoxRefreshFrameId = nil
	end

	self._petBoxRefreshPending = nil
	self._petBoxRefreshDirty = nil
	self._petBoxRefreshHover = nil
	self._petBoxRefreshWaitedWarehouse = nil
end

return PetManagementCtrl
