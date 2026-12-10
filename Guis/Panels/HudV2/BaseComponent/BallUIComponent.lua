-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\BallUIComponent.lua

local ClientUtils = require("Utils.ClientUtils")
local ClientCaptureUtils = require("Utils.ClientCaptureUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Lume = require("Core.Common.lume")
local GmToolUtils = require("Utils.GmToolUtils")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local Class = require("Core.Framework.Class")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local MessageName = require("Const.MessageName")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local CatchRoguePhaseData = require("Data.catch_rogue_phase_data")
local Utils = require("Common.Utils.Utils")
local SceneData = require("Data.scene_data")
local Const = require("Core.Common.Const")
local TimerManager = require("Core.Timer.TimerManager")
local BallUIComponent = Class.LightClass("BallUIComponent", HudBaseComponent)
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local NORMAL_CATCH_KEY = "Catch/SwitchCatchMode"
local PERFORMED_CATCH_KEY = "Catch/SwitchCatchBall"

BallUIComponent.messages = {
	[MessageName.CATCH_MODE_CHANGE_UI] = {
		"onCatchModeChange",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onItemInventoryChanged",
		true
	},
	[MessageName.ON_NOTIFY_ITEM] = {
		"onItemInventoryChanged",
		true
	},
	[MessageName.ON_BACKPACK_QUICK_BALL_CHANGE] = {
		"onQuickBallChange",
		true
	},
	[MessageName.MODULE_ENABLE_CHANGED] = {
		"onModuleEnableChanged",
		true
	},
	[MessageName.INTERACT_GESTURE_STATE_CHANGE] = {
		"onInteractGestureStateChanged",
		true
	},
	[MessageName.CHARACTER_STATE_CHANGED] = {
		"onCharacterStateChanged",
		true
	},
	[MessageName.ON_PLAYER_START_RIFT] = {
		"refreshBallVisible",
		true
	},
	[MessageName.ON_PLAYER_END_RIFT] = {
		"refreshBallVisible",
		true
	},
	[MessageName.APP_FOCUS_CHANGED] = {
		"onAppFocusChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	}
}

function BallUIComponent:onCtor(info)
	self.curSelectCastItem = nil
	self.isOpen = false
	self.openMap = {}
end

function BallUIComponent:onItemInventoryChanged()
	self._itemInventoryRefreshPending = true

	self:scheduleItemInventoryRefresh()
end

function BallUIComponent:scheduleItemInventoryRefresh()
	if self._itemInventoryRefreshFrameId then
		return
	end

	if not self:checkUIShow() then
		return
	end

	self._itemInventoryRefreshFrameId = TimerManager.addNextFrameCb(function()
		self._itemInventoryRefreshFrameId = nil

		if not self.ctrl then
			return
		end

		if not self._itemInventoryRefreshPending then
			return
		end

		if not self:checkUIShow() then
			return
		end

		if self:_isInCaptureMode() then
			return
		end

		self._itemInventoryRefreshPending = false

		self:refreshInventoryInfo()
	end)
end

function BallUIComponent:getBallListGameId()
	return Utils.isPlayerInSpaceCatchRogueDungeon(pg.me) and pg.me:getCatchRogueCurGameId() or false
end

function BallUIComponent:canRefreshInventoryCounts(propList)
	if not self.curItemList or #self.curItemList ~= #propList or self.ballListGameId ~= self:getBallListGameId() then
		return false
	end

	local selectedItem = self.curSelectCastItem

	if #propList > 0 then
		if not self:checkCurItemValid(propList) or self.loopList.selectedIndex ~= self:getCurIndex() - 1 then
			return false
		end
	elseif selectedItem then
		return false
	end

	local savedItemId = pg.global.prefsCacheUtils:getInt(ClientConst.PrefKey.CatchSelectItemId, nil)

	for index, itemInfo in ipairs(propList) do
		local oldItem = self.curItemList[index]

		if oldItem.itemId ~= itemInfo.itemId or oldItem.icon ~= itemInfo.icon or oldItem.name ~= itemInfo.name then
			return false
		end

		if itemInfo.itemId == savedItemId and (not selectedItem or selectedItem.itemId ~= savedItemId) then
			return false
		end
	end

	return true
end

function BallUIComponent:refreshInventoryInfo()
	local propList = self.model:getCapturePropInfos()

	if not self:canRefreshInventoryCounts(propList) then
		self:refreshInfo(false, propList)

		return
	end

	if self.isOpen then
		self:refreshListItemCounts()
	end

	if self.curSelectCastItem then
		local count = ClientUtils.getItemCountById(self.curSelectCastItem.itemId)

		if self.displayedBallCount ~= count then
			ClientTextUtils.setText(self.curBallUSDFText, count)

			self.displayedBallCount = count
		end
	end

	self:refreshUIVisible()
end

function BallUIComponent:refreshListItemCounts()
	for index, itemInfo in ipairs(self.curItemList) do
		local found, itemNode = self.loopList:TryGetChildAt(index - 1)
		local itemRefs = found and itemNode.customData

		if itemRefs and itemRefs.displayedItemId == itemInfo.itemId then
			local count = ClientUtils.getItemCountById(itemInfo.itemId)

			if itemRefs.displayedCount ~= count then
				ClientTextUtils.setText(itemRefs.num, count)

				itemRefs.displayedCount = count
			end
		end
	end
end

function BallUIComponent:onShow()
	self:scheduleItemInventoryRefresh()
end

function BallUIComponent:onHide()
	if self._itemInventoryRefreshFrameId then
		TimerManager.delFrameCb(self._itemInventoryRefreshFrameId)

		self._itemInventoryRefreshFrameId = nil
	end
end

function BallUIComponent:onDestroy()
	if self._itemInventoryRefreshFrameId then
		TimerManager.delFrameCb(self._itemInventoryRefreshFrameId)

		self._itemInventoryRefreshFrameId = nil
	end

	self._itemInventoryRefreshPending = false

	HudBaseComponent.onDestroy(self)
end

function BallUIComponent:_isInCaptureMode()
	return pg.me and pg.me.isInCatchMode and pg.me:isInCatchMode()
end

function BallUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.loopList = objectReference:GetRefValue("loopList")
	self.btnProp = objectReference:GetRefValue("btnPropUButton")
	self.iconCur = objectReference:GetRefValue("iconUImage")
	self.curBallUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	self.txtNumCur = objectReference:GetRefValue("textUSDFText")
	self.arrowLeft = objectReference:GetRefValue("arrowRightUImage")
	self.arrowRight = objectReference:GetRefValue("arrowLeftUImage")
	self.keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")
end

function BallUIComponent:initView()
	self:refreshInfo(true)

	function self.loopList.luaRenderItem(button, index, data)
		self:setListItemNodeData(button, index, data)
	end

	function self.loopList.luaClick(button, data)
		self:onBallListItemClick(button, data)
	end

	self.keyHotKeyContent:SetHotKeyPaths(NORMAL_CATCH_KEY)

	self.keyBindOpen = KeyBindingPro.GetOrAddKeyBindingByName(self.transform.gameObject, "BallSwitch")
	self.keyBindOpen.isVirtual = true
	self.keyBindOpen.actionPath = "Hud/BallSwitch"

	function self.keyBindOpen.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			if not self.isOpen or pg.me:isInBossCatch() then
				return true
			end

			local deltaZoom = inputInfo.valueVec2.y

			pg.game.audio:triggerEvent("SFX_UI_HUD_ItemMenu_Choose")

			local itemList = self:getItemList()

			if not itemList or #itemList == 1 then
				self.btnProp:InvokeCallback(CS.XGUI.EInvokeTime.User1)
			elseif deltaZoom > 0 then
				self:switchPreItem()
			else
				self:switchNextItem()
			end
		end
	end

	self.ballMenuKeyBind = KeyBindingPro.GetOrAddKeyBindingByName(self.transform.gameObject, "ItemMenu")
	self.ballMenuKeyBind.isVirtual = true
	self.ballMenuKeyBind.actionPath = "Hud/BallMenu"

	function self.ballMenuKeyBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			local itemList = self:getItemList()

			if not itemList or #itemList == 0 then
				self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.User2)

				return
			end

			self:switchOpen(true, "ctrShortCut")
		else
			self:switchOpen(false, "ctrShortCut")
		end
	end

	self:refreshNormalPlatformInfo(self.curItemList)
end

function BallUIComponent:handleSwitchCatchModeAction(enable)
	if pg.me == nil or pg.me.space == nil then
		return
	end

	local controller = pg.game.controller

	if controller == nil then
		return
	end

	if pg.me.space:isRogueEnv() then
		return
	end

	if enable == nil then
		return controller:onHandleSwitchCatchMode()
	end

	self:onCatchModeChangeGamePad(enable)

	return controller:onHandleSwitchCatchMode(enable)
end

function BallUIComponent:onCatchModeChange(enable)
	if not pg.game.controller:isInControlMainPlayer() or GmToolUtils and GmToolUtils.captureProbabilityHide then
		return
	end

	if enable then
		pg.game.audio:triggerEvent("ui_sfx_button")

		if not pg.me:isThrowItem() then
			pg.global.ui.captureBall:openOrShow()
		end
	else
		self:switchOpen(false, "ctrShortCut")
		self:switchOpen(false, "captureMode")
	end

	self:onCatchModeChangeGamePad(enable)
	pg.global.ui.interact:onCatchModeChange()

	if not enable then
		self:scheduleItemInventoryRefresh()
	end
end

function BallUIComponent:onCatchModeChangeGamePad(enable)
	if pg.me and pg.me.isInFishingCapture and pg.me:isInFishingCapture() then
		return
	end

	if pg.game.input:isUsingGamepad() and pg.me:checkEnterCatchMode(false) then
		if not ClientCaptureUtils.hasBall(false) then
			return
		end

		if Utils.isPlayerInSpaceCatchRogueDungeon(pg.me) then
			local itemId = pg.global.ui.hudV2:getCurSelectPropId()

			if not itemId or not pg.me.catchRogueInfo:canFireBall(pg.me, itemId) then
				return
			end
		end

		self:switchOpen(enable, "captureMode")
	end
end

function BallUIComponent:refreshItemList(propList)
	propList = propList or self.model:getCapturePropInfos()
	self.ballListGameId = self:getBallListGameId()
	self.curItemList = {}

	table.mergeList(self.curItemList, propList)

	if #propList == 0 then
		self.curSelectCastItem = nil
	end

	self.loopList:SetList(self.curItemList)

	local savedIndex = self:_getSavedItemIndex(propList)

	if not self:checkCurItemValid(propList) then
		self:selectItem(savedIndex or 1, true)
	elseif savedIndex then
		self.curSelectCastItem = propList[savedIndex]
	end
end

function BallUIComponent:getItemList()
	return self.curItemList
end

function BallUIComponent:getSelectItem()
	return self.curSelectCastItem
end

function BallUIComponent:checkItemIndexValid(itemIndex)
	return itemIndex > 0 and itemIndex <= #self.curItemList
end

function BallUIComponent:selectItem(itemIndex, deferDisplayRefresh)
	if self:_isInCaptureMode() then
		return 0
	end

	self:resetItemAndArrowPos(itemIndex)

	itemIndex = math.clamp(itemIndex, 1, #self.curItemList)

	if self:realSelectItem(itemIndex, deferDisplayRefresh) then
		return itemIndex
	end

	return 0
end

function BallUIComponent:getCurIndex()
	for itemIndex = 1, #self.curItemList do
		local ballItem = self.curItemList[itemIndex]

		if self.curSelectCastItem and self.curSelectCastItem.itemId == ballItem.itemId then
			return itemIndex
		end
	end

	return 0
end

function BallUIComponent:realSelectItem(itemIndex, deferDisplayRefresh)
	itemIndex = math.clamp(itemIndex, 1, #self.curItemList)

	local newCastItem = self.curItemList[itemIndex]

	if newCastItem and self.curSelectCastItem and newCastItem.itemId == self.curSelectCastItem.itemId then
		return false
	end

	if newCastItem == nil and self.curSelectCastItem == nil then
		return false
	end

	self.curSelectCastItem = newCastItem

	if not deferDisplayRefresh then
		self:refreshSelectItemData()
	end

	pg.global.prefsCacheUtils:setInt(ClientConst.PrefKey.CatchSelectItemId, newCastItem.itemId)

	if self.curSelectCastItem == nil or self.curSelectCastItem.itemId == nil then
		return false
	end

	if pg.game.controller.onHandleSwitchProp then
		pg.game.controller:onHandleSwitchProp()
	end

	return true
end

function BallUIComponent:refreshNormalPlatformInfo(propList)
	propList = propList or self.model:getCapturePropInfos()

	local savedIndex = self:_getSavedItemIndex(propList)

	if savedIndex then
		self.curSelectCastItem = propList[savedIndex]
	end

	if not self:checkCurItemValid(propList) then
		self:selectItem(1, true)
	end

	self:refreshSelectItemData()
end

function BallUIComponent:_getSavedItemIndex(propList)
	local selectItemId = pg.global.prefsCacheUtils:getInt(ClientConst.PrefKey.CatchSelectItemId, nil)

	for index, data in ipairs(propList) do
		if data.itemId == selectItemId then
			return index
		end
	end
end

function BallUIComponent:refreshSelectItemData(itemInfo)
	if itemInfo then
		self.curSelectCastItem = itemInfo
	end

	self:setItemNodeData(self.curSelectCastItem)
end

function BallUIComponent:syncSelectedItem(itemInfo)
	self.curSelectCastItem = itemInfo

	self:setItemNodeData(self.curSelectCastItem)
end

function BallUIComponent:getUIVisible()
	if ClientUtils.isInDouYinOfflineScene() then
		return true
	end

	if not pg.space or not pg.me then
		return false
	end

	if pg.me.isInFishingCapture and pg.me:isInFishingCapture() then
		return false
	end

	if pg.space:isHomeCamp() or pg.space:isRogueEnv() or pg.space:isNpcDuel() or pg.space:isPlayerDuel() or pg.space:isBossRushEnv() then
		return false
	end

	local sceneData = SceneData[pg.me.space.sceneId]

	if sceneData and sceneData.forbiddenCatch == 1 then
		return false
	end

	if pg.me:checkArkSceneState() then
		return false
	end

	if pg.me.forceControl then
		return false
	end

	if CharacterStateConst.isChildOfState(pg.pawn.characterState, CharacterStateConst.SWIMMING) then
		return false
	end

	if not pg.me:isInCombat() and CharacterStateConst.isChildOfState(pg.pawn.characterState, CharacterStateConst.FLYING) then
		return false
	end

	if not pg.game:checkModuleEnable(ClientConst.ModuleKey.BallAndItem) then
		return false
	end

	if pg.global.ui.hudV2 and pg.global.ui.hudV2.RD and pg.global.ui.hudV2.RD.interactGesture and pg.global.ui.hudV2.RD.interactGesture.transform then
		return false
	end

	if pg.game.social.interactGestureComponent:checkInteractGesturePlaying() then
		return false
	end

	return true
end

function BallUIComponent:checkCurItemValid(propList)
	if self.curSelectCastItem and self.curSelectCastItem.itemId then
		local itemId = self.curSelectCastItem.itemId
		local count = ClientUtils.getItemCountById(itemId)

		if count <= 0 then
			return false
		end

		local itemList = propList or self.model:getCapturePropInfos()

		for _, itemInfo in ipairs(itemList) do
			if itemInfo.itemId == itemId then
				return true
			end
		end
	end

	return false
end

function BallUIComponent:getCurSelectPropId()
	if self:_isInCaptureMode() then
		local captureBallCtrl = pg.global.ui.captureBall

		if captureBallCtrl and captureBallCtrl.getCurSelectPropId then
			return captureBallCtrl:getCurSelectPropId()
		end
	end

	if self.curSelectCastItem then
		return self.curSelectCastItem.itemId
	end

	return nil
end

function BallUIComponent:refreshThrowItemInfo(itemId)
	if self.throwItemComponent == nil then
		return
	end

	self.throwItemComponent:refreshItemView(itemId)
end

function BallUIComponent:refreshInfo(deferDisplayRefresh, propList)
	if self:_isInCaptureMode() then
		return
	end

	self:refreshItemList(propList)
	self:refreshOpenState()

	if not deferDisplayRefresh then
		self:refreshSelectItemData()
	end

	self:refreshUIVisible()
end

function BallUIComponent:onModuleEnableChanged(changeInfo)
	local moduleKey = changeInfo.moduleKey or ""

	if moduleKey == ClientConst.ModuleKey.BallAndItem then
		self:refreshUIVisible()
	end
end

function BallUIComponent:refreshUIVisible()
	if not self.uWidget then
		return
	end

	local uiVisible = self:getUIVisible()

	if not uiVisible and self.isOpen then
		self:switchOpen(false, "ctrShortCut")
		self:switchOpen(false, "captureMode")
	end

	LuaUIUtils.setUIVisible(self.uWidget, uiVisible)

	local ballVisible = self:isBallVisible()

	self.ctrl.uWidget:TryChangePage("LocState", uiVisible and ballVisible and 0 or 1)

	local curIndex = self:getCurIndex()
	local itemList = self:getItemList()

	if #itemList == 1 then
		LuaUIUtils.setUIVisible(self.arrowLeft, false)
		LuaUIUtils.setUIVisible(self.arrowRight, false)

		return
	end

	if curIndex == 1 then
		LuaUIUtils.setUIVisible(self.arrowLeft, true)
		LuaUIUtils.setUIVisible(self.arrowRight, false)
	elseif curIndex == #itemList then
		LuaUIUtils.setUIVisible(self.arrowLeft, false)
		LuaUIUtils.setUIVisible(self.arrowRight, true)
	else
		LuaUIUtils.setUIVisible(self.arrowLeft, true)
		LuaUIUtils.setUIVisible(self.arrowRight, true)
	end
end

function BallUIComponent:switchOpen(isOpen, mode)
	self.openMap[mode] = isOpen

	local open = false

	for _, v in pairs(self.openMap) do
		open = open or v
	end

	if self.isOpen ~= open then
		self.isOpen = open

		if open then
			self:refreshListItemCounts()
		end

		self:refreshOpenState()
	end

	pg.game:setModuleEnable("CATCH_BALL", ClientConst.ModuleKey.Chat, not open)
	self.keyHotKeyContent:SetHotKeyPaths(open and PERFORMED_CATCH_KEY or NORMAL_CATCH_KEY)

	if open then
		pg.game.audio:triggerEvent("SFX_UI_HUD_ItemMenu_Open")
	end
end

function BallUIComponent:refreshOpenState()
	self.ctrl.uWidget:TryChangePage("OpenBall", self.isOpen and 1 or 0)
	self:refreshListSelectState(true)
end

function BallUIComponent:refreshListSelectState(showSelect)
	local curIndex = self:getCurIndex()

	self:resetItemAndArrowPos(curIndex)
end

function BallUIComponent:resetItemAndArrowPos(index)
	if index <= 0 then
		return
	end

	local realIndex = index - 1

	self.loopList:GoToIndexMinCost(realIndex)
end

function BallUIComponent:_findNextEnabledIndex(fromIndex, dir)
	local n = #self.curItemList
	local i = fromIndex + dir

	while i >= 1 and i <= n do
		local item = self.curItemList[i]

		if item and item.itemId and ClientUtils.getItemCountById(item.itemId) > 0 then
			return i
		end

		i = i + dir
	end

	return 0
end

function BallUIComponent:switchPreItem()
	if self.isOpen then
		local curIndex = self:getCurIndex()
		local target = self:_findNextEnabledIndex(curIndex, -1)

		if target <= 0 then
			self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.User1)

			return
		end

		self:selectItem(target)
	end
end

function BallUIComponent:switchNextItem()
	if self.isOpen then
		local curIndex = self:getCurIndex()
		local target = self:_findNextEnabledIndex(curIndex, 1)

		if target <= 0 then
			self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.User1)

			return
		end

		self:selectItem(target)
	end
end

function BallUIComponent:setListItemNodeData(itemNode, index, itemInfo)
	local itemRefs = itemNode.customData

	if not itemRefs then
		local orc = itemNode:GetComponent("ObjectReference")

		itemRefs = {
			itemIcon = orc:GetRefValue("itemIcon"),
			num = orc:GetRefValue("num"),
			exclusiveUWidget = orc:GetRefValue("exclusiveUWidget")
		}
		itemNode.customData = itemRefs
		itemNode.luaClick = nil
	end

	local itemIcon = itemRefs.itemIcon
	local iNumb = itemRefs.num
	local exclusiveUWidget = itemRefs.exclusiveUWidget

	itemRefs.displayedItemId = nil
	itemRefs.displayedCount = nil

	if itemInfo.empty then
		itemNode:TryChangePage("PC_NULL", 1)

		return
	end

	itemNode:TryChangePage("PC_NULL", 0)

	if itemInfo and itemInfo.itemId then
		itemIcon.url = LuaUIUtils.getIconByItemId(itemInfo.itemId)

		local count = ClientUtils.getItemCountById(itemInfo.itemId)

		ClientTextUtils.setText(iNumb, count)

		itemRefs.displayedItemId = itemInfo.itemId
		itemRefs.displayedCount = count

		if Utils.isPlayerInSpaceCatchRogueDungeon(pg.me) then
			local curGameId = pg.me:getCatchRogueCurGameId()
			local gameBallItemIds = curGameId and CatchRoguePhaseData[curGameId].gameBallType

			if gameBallItemIds and table.contains(gameBallItemIds, itemInfo.itemId) then
				exclusiveUWidget:SetActive(true)
			else
				exclusiveUWidget:SetActive(false)
			end
		else
			exclusiveUWidget:SetActive(false)
		end
	end
end

function BallUIComponent:onBallListItemClick(itemNode, itemInfo)
	if not self.isOpen or itemInfo.empty or not itemInfo.itemId then
		return
	end

	local index = self.loopList:GetChildIndex(itemNode)

	if index >= 0 then
		self:selectItem(index + 1)
	end
end

function BallUIComponent:setItemNodeData(itemInfo)
	if not itemInfo then
		self.btnProp:TryChangePage("NullBall", 1)
		ClientTextUtils.setText(self.curBallUSDFText, 0)

		self.displayedBallCount = 0

		ClientTextUtils.setText(self.txtNumCur, "")

		return
	end

	self.btnProp:TryChangePage("NullBall", 0)

	self.iconCur.url = LuaUIUtils.getIconByItemId(itemInfo.itemId)

	local count = ClientUtils.getItemCountById(itemInfo.itemId)

	ClientTextUtils.setText(self.curBallUSDFText, count)

	self.displayedBallCount = count

	ClientTextUtils.setText(self.txtNumCur, pg.getLocalizationText(itemInfo.name))
end

function BallUIComponent:onQuickBallChange()
	if self:_isInCaptureMode() then
		return
	end

	self:refreshInfo()

	if not self:checkCurItemValid(self.curItemList) then
		self:selectItem(1)
	end
end

function BallUIComponent:onInteractGestureStateChanged()
	self:refreshUIVisible()
end

function BallUIComponent:onCharacterStateChanged()
	self:refreshUIVisible()
end

function BallUIComponent:refreshBallVisible()
	if IsNil(self.uWidget) then
		return
	end

	local visible = self:isBallVisible()

	self.ctrl.uWidget:TryChangePage("LocState", visible and 0 or 1)
end

function BallUIComponent:isBallVisible()
	local visible = true

	if pg.me and pg.me.isInRiftMode and pg.me:isInRiftMode() then
		visible = false
	end

	return visible
end

function BallUIComponent:onInputDeviceChanged(deviceType)
	self:switchOpen(false, "ctrShortCut")
end

function BallUIComponent:onAppFocusChanged(focus)
	if not focus then
		self:switchOpen(false, "ctrShortCut")
	end
end

return BallUIComponent
