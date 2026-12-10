-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Inventory\\InventoryCtrl.lua

local MessageName = require("Const.MessageName")
local ItemConst = require("Common.Const.ItemConst")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local InventoryCtrl = Class.LightClass("InventoryCtrl", UICtrl)
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemUtils = require("Common.Utils.ItemUtils")
local Utils = require("Common.Utils.Utils")
local HotkeyConst = require("Const.HotkeyConst")
local Const = require("Common.Const.Const")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local AppearanceVariableData = require("Data.appearance_variable_data")
local ItemEffectData = require("Data.item_effect_data")
local PropListComponent = require("Guis.Panels.Inventory.Component.PropListComponent")
local PropDetailComponent = require("Guis.Panels.Inventory.Component.PropDetailComponent")
local DecomposeComponent = require("Guis.Panels.Inventory.Component.DecomposeComponent")
local CatchBallSlotComponent = require("Guis.Panels.Inventory.Component.CatchBallSlotComponent")

InventoryCtrl.messages = {
	[MessageName.ON_BACKPACK_QUICK_BALL_CHANGE] = {
		"event_CatchBallSlotChanged",
		true
	},
	[MessageName.ON_BACKPACK_QUICK_PLAYER_ITEM_CHANGE] = {
		"event_PlayerPropSlotChanged",
		true
	},
	[MessageName.ITEM_GEN_STATUS_LOCKED] = {
		"event_ItemLockStatusChanged",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"event_PropCountChanged",
		true
	},
	[MessageName.ITEM_GEN_COUNT_CHANGE] = {
		"event_PropGenCountChanged",
		true
	},
	[MessageName.PET_LEVEL_CHANGED] = {
		"event_PetLevelChange",
		true
	},
	[MessageName.PREPARE_PETS_UPDATE] = {
		"event_PetListChanged",
		true
	},
	[MessageName.PLAYER_START_CARRY] = {
		"onPlayerStartCarry",
		true
	},
	[MessageName.CURRENCY_CHANGE] = {
		"event_CurrencyChange",
		true
	},
	[MessageName.BATTLEPASS_CHANGE] = {
		"onBattlePassChange",
		true
	},
	[MessageName.CARRY_EQUIP] = {
		"event_CarryDataChanged",
		true
	},
	[MessageName.CARRY_UNLOAD] = {
		"event_CarryDataChanged",
		true
	},
	[MessageName.CARRY_ASSIST_CHANGE] = {
		"event_CarryDataChanged",
		true
	},
	[MessageName.CARRY_UPGRADE] = {
		"event_CarryDataChanged",
		true
	},
	[MessageName.PET_CARRY_BATCH_EQUIP_SUCCESS] = {
		"event_CarryDataChanged",
		true
	},
	[MessageName.CAPTURE_LOGIN_ITEM_CHANGE] = {
		"event_RefreshInvPropList",
		true
	},
	[MessageName.ITEM_USE_TIME_CHANGE] = {
		"event_ItemCdChanged",
		true
	}
}

function InventoryCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self._destroyed = false
	self.pendingPropGenRefresh = {}
	self.pendingPropGenRefreshScheduled = false
	self.pendingPropGenFullRefresh = false

	self:resetItemCdState()

	self.decompose = DecomposeComponent.new(self, self.view.recyclePanel)
	self.propDetail = PropDetailComponent.new(self, self.view.propInfoUContainer)
	self.propInventory = PropListComponent.new(self, self.view.listProp)
	self.catchBallSlot = CatchBallSlotComponent.new(self, self.view.ballPanel)
end

function InventoryCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function InventoryCtrl:onDestroy()
	self._destroyed = true

	if CS.XGUI.Navigation.NavManager.Instance then
		CS.XGUI.Navigation.NavManager.Instance:RemoveLuaFocusCursorMovedListener("Inventory")
		CS.XGUI.Navigation.NavManager.Instance:RemoveLuaBeforeDragBeginListener("Inventory")
		CS.XGUI.Navigation.NavManager.Instance:RemoveLuaDragEndListener("Inventory")

		CS.XGUI.Navigation.NavManager.Instance.IsOffsetOverride = false
	end

	UICtrl.onDestroy(self)
	self:resetItemCdState()

	self.decompose = nil
	self.propDetail = nil
	self.propInventory = nil

	self.model:redDot_CheckSaveDirty()
	self.model:setOperationState(self.model.STATE_NORMAL)
end

function InventoryCtrl:onPlayerStartCarry()
	pg.global.ui:closeAllNormalPanel()
end

function InventoryCtrl:addListener()
	self.closeBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "closeBind")
	self.closeBind.isVirtual = true
	self.closeBind.priority = -1
	self.closeBind.actionPath = "Common/ClosePanelCommon"

	function self.closeBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			if self.model:isInOperationState(self.model.STATE_DECOMPOSE) then
				self:exitDecomposeState()
			else
				self:closePanel()
			end
		end
	end

	function self.view.btnBack.luaClick()
		self:closePanel()
	end

	function self.view.btnRecycle.luaClick()
		self.decompose:onEnterDecomposeSate()
	end

	function self.view.listTabIconUList.luaRenderItem(button, index, data)
		self:onRenderTabItem(button, data)
	end

	function self.view.listTabIconUList.luaSelectedChanged(uList, select)
		if not select then
			return
		end

		self:onTabSelectChanged()
	end

	if CS.XGUI.Navigation.NavManager.Instance then
		CS.XGUI.Navigation.NavManager.Instance:AddLuaFocusCursorMovedListener("Inventory", function()
			self:refreshConsoleBarState()
		end)
		CS.XGUI.Navigation.NavManager.Instance:AddLuaBeforeDragBeginListener("Inventory", function()
			CS.XGUI.Navigation.NavManager.Instance.IsOffsetOverride = true
			CS.XGUI.Navigation.NavManager.Instance.OffsetOverrideValue = Vector2(0.7, 0.7)
		end)
		CS.XGUI.Navigation.NavManager.Instance:AddLuaDragEndListener("Inventory", function()
			CS.XGUI.Navigation.NavManager.Instance.IsOffsetOverride = false
		end)
	end
end

function InventoryCtrl:refreshConsoleBarState()
	if CS.XGUI.Navigation.NavManager.Instance then
		local groupName = CS.XGUI.Navigation.NavManager.Instance.CurrentFocusedGroupName
		local isInCurrency = groupName == "ListCurrency"
		local isInTreeDetail = groupName == "TreeDetail"

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("isInCurrency", isInCurrency)
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("isInTreeDetail", isInTreeDetail)

		local focusedItem = CS.XGUI.Navigation.NavManager.Instance.CurrentFocusedUContent
		local canChangePos = NotNil(focusedItem) and focusedItem.draggable == true

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("canChangePos", canChangePos)
	end
end

function InventoryCtrl:checkCanOpen(showNotice, info)
	return UICtrl.checkCanOpen(self, showNotice, info)
end

function InventoryCtrl:closePanel()
	self:dismiss()

	if self.closeCallback then
		self.closeCallback()
	end
end

function InventoryCtrl:onOpen(info)
	pg.game.controller:setCatchModeEnable(false)
end

function InventoryCtrl:onShow()
	self:refreshCommonView()
end

function InventoryCtrl:refreshCommonView()
	self:refreshCurrencyView()

	local defaultTabIndex = 0
	local restoreLastSelection = self.oldTabIndex ~= nil
	local tabData = self.model:getTabList()

	if Utils.isPlayerInSpaceCatchRogueDungeon(pg.me) then
		restoreLastSelection = false

		for index, data in ipairs(tabData) do
			if data.invId == ItemConst.INV_TYPE_BALL then
				defaultTabIndex = index - 1

				self.view.listTabIconUList:SelectItem(index - 1)
			end
		end

		self.view.listTabIconUList:SetActive(false)
		self.view.btnRecycle:SetActive(false)
	else
		self.oldTabIndex = self.oldTabIndex or 0
		defaultTabIndex = self.oldTabIndex
	end

	function self.view.listTabIconUList.luaFinishRender()
		if not pg.game.input:isUsingGamepad() then
			return
		end
	end

	self.view.listTabIconUList:SetList(tabData)

	self.restoreLastSelection = restoreLastSelection

	self.view.listTabIconUList:SelectItem(defaultTabIndex)

	self.restoreLastSelection = nil

	if restoreLastSelection then
		self.propInventory:refreshPropList(false, true, true)
	end
end

function InventoryCtrl:refreshCurrencyView()
	LuaUIUtils.setTopCurrencyItemList(self.view.listCurrency, UIConst.UI_ID_INVENTORY)
end

function InventoryCtrl:onRenderTabItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local textUBaseText = objectReference:GetRefValue("textUBaseText")
	local hasIcon = not string.isNilOrEmpty(data.icon)

	if iconUImage then
		iconUImage:SetActive(hasIcon)

		if hasIcon then
			iconUImage.url = data.icon
		end
	end

	if textUBaseText then
		ClientTextUtils.setText(textUBaseText, data.name)
	end
end

function InventoryCtrl:onTabSelectChanged()
	local sData = self.view.listTabIconUList.selectedItem
	local restoreLastSelection = self.restoreLastSelection

	ClientTextUtils.setText(self.view.txtTitle, sData.name)

	self.oldTabIndex = self.view.listTabIconUList.selectedIndex or 0

	self.model:setCurInvType(sData.invId)
	self.propInventory:onTabSelectChanged(restoreLastSelection)
	self.decompose:onTabSelectChanged()
	self:refreshCapacity()
	self.catchBallSlot:onExitCatchBallState()
	self.view.rootComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

	if pg.game.input:isUsingGamepad() then
		TimerManager.addNextFrameCb(function()
			if not self.view then
				return
			end

			self:refreshConsoleBarState()
		end)
	end
end

function InventoryCtrl:onThirdTabSelectedChange()
	self.decompose:onTabSelectChanged(true)
end

function InventoryCtrl:refreshCapacity()
	local curCount = self.model:getPropsCount()
	local capacity = self.model:getCapacity()
	local showCapacity = curCount >= capacity * 0.9

	self.view.txtCapacity:SetActive(showCapacity)

	if showCapacity then
		ClientTextUtils.setText(self.view.txtCapacity, string.format("%s/%s", self.model:getPropsCount(), self.model:getCapacity()))
	end
end

function InventoryCtrl:showPropDetails(propData, fromSlot)
	if not fromSlot then
		local selectedData = self.model:getSelectPropData()

		if not selectedData or selectedData.index ~= propData.index then
			self.model:tryCancelSelectPropNewStatus(propData.index)
		end

		self.model:setSelectPropData(propData)
	else
		self.model:setSelectPropData(nil)
	end

	self.propDetail:showPropDetails(propData, fromSlot)
end

function InventoryCtrl:tryAddDecompose(button, propData, navConfirm)
	self.decompose:tryAddDecompose(button, propData, navConfirm)
end

function InventoryCtrl:noAddDecompose(propData)
	self.decompose:noAddDecompose(propData)
end

function InventoryCtrl:onDecomposeNavToDisabled()
	self.decompose:onNavToDisabled()
end

function InventoryCtrl:exitDecomposeState()
	self.decompose:onExitDecomposeSate()
end

function InventoryCtrl:enterCatchBallState()
	self.catchBallSlot:onEnterCatchBallState()
end

function InventoryCtrl:refreshPropList(resetSelect)
	self.propInventory:refreshPropList(resetSelect)
end

function InventoryCtrl:refreshCatchBallBtnState()
	self.catchBallSlot:refreshEquipBtnState()
end

function InventoryCtrl:switchListBtnState(flag)
	self.propInventory:switchListBtnState(flag)
end

function InventoryCtrl:resetDecomposeStateList()
	local buttons = self.view.listProp:GetAllButtons()

	for i = 0, buttons.Length - 1 do
		local data = buttons[i].dataFromUList

		if data and data.tIndex == 0 then
			local objectReference = buttons[i]:GetComponent("ObjectReference")
			local btnDelUButton = objectReference:GetRefValue("btnDelUButton")
			local selectedULayoutBox = objectReference:GetRefValue("selectedULayoutBox")
			local imgCheckOneUImage = objectReference:GetRefValue("imgCheckOneUImage")
			local txtNameUText = objectReference:GetRefValue("selectedName")

			btnDelUButton.gameObject:SetActiveEx(false)

			btnDelUButton.luaClick = nil

			ClientTextUtils.setText(txtNameUText, 0)
			selectedULayoutBox.gameObject:SetActiveEx(false)
			imgCheckOneUImage.gameObject:SetActiveEx(false)
			txtNameUText.gameObject:SetActiveEx(false)
		end
	end
end

function InventoryCtrl:refreshBtnDecomposeState(selectedGensTable)
	local buttons = self.view.listProp:GetAllButtons()

	for i = 0, buttons.Length - 1 do
		local data = buttons[i].dataFromUList

		if data and data.tIndex == 0 then
			local objectReference = buttons[i]:GetComponent("ObjectReference")
			local btnDelUButton = objectReference:GetRefValue("btnDelUButton")
			local selectedULayoutBox = objectReference:GetRefValue("selectedULayoutBox")
			local imgCheckOneUImage = objectReference:GetRefValue("imgCheckOneUImage")
			local txtNameUText = objectReference:GetRefValue("selectedName")
			local num = selectedGensTable[data.genID] or 0

			btnDelUButton.gameObject:SetActiveEx(num > 0)

			if num > 0 then
				function btnDelUButton.luaClick()
					self.decompose:decreaseSelected(data.genID, true)
				end
			else
				btnDelUButton.luaClick = nil
			end

			ClientTextUtils.setText(txtNameUText, num)
			selectedULayoutBox.gameObject:SetActiveEx(num > 0)

			local stackCount = ItemUtils.getItemStackCount(data.itemId)

			if stackCount == 1 then
				imgCheckOneUImage.gameObject:SetActiveEx(true)
				txtNameUText.gameObject:SetActiveEx(false)
			else
				imgCheckOneUImage.gameObject:SetActiveEx(false)
				txtNameUText.gameObject:SetActiveEx(true)
			end
		end
	end
end

function InventoryCtrl:event_RefreshInvPropList()
	return
end

function InventoryCtrl:event_CarryDataChanged()
	self.propInventory:refreshPropList(false)
end

function InventoryCtrl:event_PropCountChanged(info)
	self:refreshCapacity()
end

function InventoryCtrl:event_CurrencyChange()
	self:refreshCurrencyView()
end

function InventoryCtrl:onBattlePassChange(data)
	LuaUIUtils.tryOpenBattlePassUnlockPopup(data)
end

function InventoryCtrl:event_PropGenCountChanged(info)
	local invId = info.invId
	local genId = info.genId
	local changeType = info.changeType

	if invId ~= self.model.curInvType then
		return
	end

	if changeType == ItemConst.INV_GEN_CHANGE then
		self.pendingPropGenRefresh[genId] = true
	else
		self.pendingPropGenFullRefresh = true
	end

	self:schedulePropGenRefresh()
end

function InventoryCtrl:schedulePropGenRefresh()
	if self.pendingPropGenRefreshScheduled then
		return
	end

	self.pendingPropGenRefreshScheduled = true

	TimerManager.addNextFrameCb(function()
		self.pendingPropGenRefreshScheduled = false

		if self._destroyed or not self.view or not self.propInventory then
			return
		end

		local fullRefresh = self.pendingPropGenFullRefresh

		self.pendingPropGenFullRefresh = false

		if fullRefresh then
			self.pendingPropGenRefresh = {}

			self.propInventory:refreshPropList(false)
		else
			local refreshGenIds = self.pendingPropGenRefresh

			self.pendingPropGenRefresh = {}

			for refreshGenId in pairs(refreshGenIds) do
				self.propInventory:refreshGenCount(refreshGenId, ItemConst.INV_GEN_CHANGE)
			end
		end

		self:refreshCapacity()
	end)
end

function InventoryCtrl:event_ItemLockStatusChanged(info)
	local invId = info.invId
	local genId = info.genId

	if invId == self.model.curInvType then
		self.propInventory:refreshPropStatusByGenId(genId)
	end

	self.propDetail:refreshLockStatus()
end

function InventoryCtrl:event_PlayerPropSlotChanged()
	return
end

function InventoryCtrl:event_CatchBallSlotChanged(info)
	if self.pendingCatchBallSlotChanged then
		self.pendingCatchBallSlotChangedInfo = info

		return
	end

	self.pendingCatchBallSlotChanged = true
	self.pendingCatchBallSlotChangedInfo = info
	self.pendingCatchBallFocusItemId = self.propInventory:getFocusedListItemId() or info.itemId

	TimerManager.addNextFrameCb(function()
		local changeInfo = self.pendingCatchBallSlotChangedInfo
		local focusItemId = self.pendingCatchBallFocusItemId

		self.pendingCatchBallSlotChanged = nil
		self.pendingCatchBallSlotChangedInfo = nil
		self.pendingCatchBallFocusItemId = nil

		if not self.propInventory or not self.catchBallSlot then
			return
		end

		if not self.propInventory:refreshChangedBallItems() then
			self.propInventory:refreshPropList(false)
		end

		self.catchBallSlot:refreshBallList(true)
		self.catchBallSlot:playEquipAnim(changeInfo.itemId)
		self.propInventory:tryRestoreFocusToItem(focusItemId)
	end)
end

function InventoryCtrl:event_PetLevelChange(info)
	self:startTimer(function()
		pg.global.ui:open(UIConst.UI_ID_PET_LEVEL_UP, info)
	end, 0.1)
end

function InventoryCtrl:event_PetListChanged()
	return
end

function InventoryCtrl:showDetailLockBtn(show)
	if self.propDetail then
		self.propDetail:showLockBtn(show)
	end
end

function InventoryCtrl:onClickLockBtn(sData)
	local sDataTab = self.view.listTabIconUList.selectedItem

	if sDataTab.funcType == 3 and self.model:getSelectPropLockStatus() ~= true then
		self.catchBallSlot:delCatchBall(sData)
	end
end

function InventoryCtrl:resetItemCdState()
	local playing = self.playingByContainer

	if playing then
		for container in pairs(playing) do
			if NotNil(container) then
				local countDown = self:getItemCdCountDown(container)

				if countDown then
					countDown.luaFinished = nil

					countDown:Stop()
				end
			end
		end
	end

	self.cdEndByItemId = {}
	self.cdTotalByItemId = {}
	self.playingByContainer = {}
	self.loadingContainer = {}
	self.pendingItemId = {}
	self.glowingByContainer = {}
end

function InventoryCtrl:asItemCdNumber(value)
	if value == nil then
		return nil
	end

	return tonumber(value)
end

function InventoryCtrl:getItemCdCountDown(container)
	local content = container.content

	if IsNil(content) then
		return nil
	end

	local countDown = content:GetComponent("UCountDown")

	if IsNil(countDown) then
		return nil
	end

	return countDown
end

function InventoryCtrl:getItemCdGlowAnimation(root)
	if IsNil(root) then
		return nil
	end

	local objectReference = root:GetComponent("ObjectReference")

	if IsNil(objectReference) then
		return nil
	end

	local animation = objectReference:GetRefValue("glowAnimation")

	if IsNil(animation) then
		return nil
	end

	return animation
end

function InventoryCtrl:hideItemCd(container)
	self.playingByContainer[container] = nil
	self.loadingContainer[container] = nil
	self.pendingItemId[container] = nil
	self.glowingByContainer[container] = nil

	local countDown = self:getItemCdCountDown(container)

	if countDown then
		countDown.luaFinished = nil

		countDown:Stop()
	end

	local animation = self:getItemCdGlowAnimation(container.content)

	if animation then
		animation.gameObject:SetActiveEx(false)
	end

	container:SetActive(false)
end

function InventoryCtrl:playItemCdEndGlow(container)
	local animation = self:getItemCdGlowAnimation(container.content)

	if not animation then
		container:SetActive(false)

		return
	end

	self.glowingByContainer[container] = true

	animation.gameObject:SetActiveEx(true)
	animation:Play("VX_Node_ItemProp_Inventory_CD_Glow")
	self:startTimer(function()
		if self._destroyed or IsNil(container) then
			return
		end

		self.glowingByContainer[container] = nil

		if self.playingByContainer[container] then
			return
		end

		if NotNil(animation) then
			animation.gameObject:SetActiveEx(false)
		end

		container:SetActive(false)
	end, 0.5)
end

function InventoryCtrl:playItemCd(container, itemId, remain, total, endTs)
	local countDown = self:getItemCdCountDown(container)

	if not countDown then
		return
	end

	local playing = self.playingByContainer[container]

	if playing and playing.itemId == itemId and math.abs(playing.endTs - endTs) < 1 and math.abs(playing.total - total) < 0.25 and container.gameObject.activeSelf then
		return
	end

	self.glowingByContainer[container] = nil

	local animation = self:getItemCdGlowAnimation(countDown)

	if animation then
		animation.gameObject:SetActiveEx(false)
	end

	if itemId == AppearanceVariableData.BODY_TRANSFORM_ITEM then
		function countDown.onGetL10nFormatText()
			return LuaUIUtils.getCountDownString(math.max(1, endTs - Time.secondCache), UIConst.TimeType.Short, true)
		end
	else
		countDown.onGetL10nFormatText = nil
	end

	self.playingByContainer[container] = {
		itemId = itemId,
		endTs = endTs,
		total = total
	}

	countDown:Play(remain, total)

	function countDown.luaFinished()
		self.playingByContainer[container] = nil

		if IsNil(container) then
			return
		end

		self:playItemCdEndGlow(container)
	end
end

function InventoryCtrl:syncItemCd(container, itemId)
	local remain, total = self:getItemCdRemain(itemId)

	if remain <= 0 then
		if self.glowingByContainer[container] then
			return
		end

		if self.playingByContainer[container] or self.loadingContainer[container] or container.gameObject.activeSelf then
			self:hideItemCd(container)
		end

		return
	end

	local endTs = Time.secondCache + remain

	self.pendingItemId[container] = itemId

	container:SetActive(true)

	if container:CheckURLLoaded() then
		self:playItemCd(container, itemId, remain, total, endTs)

		return
	end

	if self.loadingContainer[container] then
		return
	end

	self.loadingContainer[container] = true

	container:LoadDefaultUrlManually(function()
		self.loadingContainer[container] = nil

		if IsNil(container) then
			return
		end

		local latestItemId = self.pendingItemId[container]

		if not latestItemId then
			return
		end

		self:syncItemCd(container, latestItemId)
	end)
end

function InventoryCtrl:noteItemCdEndTs(itemId, nextTs)
	itemId = self:asItemCdNumber(itemId)

	if not itemId then
		return
	end

	local ts = self:asItemCdNumber(nextTs)

	if not ts or ts <= 0 then
		self.cdEndByItemId[itemId] = nil
		self.cdTotalByItemId[itemId] = nil

		return
	end

	if self.cdEndByItemId[itemId] ~= ts then
		local remain = ts - Time.secondCache

		if remain > 0 then
			self.cdTotalByItemId[itemId] = remain
		end
	end

	self.cdEndByItemId[itemId] = ts
end

function InventoryCtrl:getItemCdEndTs(itemId)
	itemId = self:asItemCdNumber(itemId)

	if not itemId then
		return nil
	end

	local me = pg.me

	if itemId == AppearanceVariableData.BODY_TRANSFORM_ITEM then
		local effect = ItemEffectData[itemId]

		return me and me.roleTransformCDEndTime, effect and effect.cd
	end

	local propTs
	local cdMap = me and me.itemCanUseTime

	if cdMap then
		propTs = self:asItemCdNumber(cdMap[itemId])
	end

	local cached = self.cdEndByItemId[itemId]

	if propTs and propTs > 0 and (not cached or cached <= propTs) then
		return propTs
	end

	return cached
end

function InventoryCtrl:getItemCdRemain(itemId)
	local endTs, total = self:getItemCdEndTs(itemId)

	if not endTs then
		return 0, 0
	end

	local remain = endTs - Time.secondCache

	if remain <= 0 then
		return 0, 0
	end

	total = total or self.cdTotalByItemId[itemId]

	if not total or total < remain then
		total = remain
	end

	return remain, total
end

function InventoryCtrl:isItemCooling(itemId)
	return self:getItemCdRemain(itemId) > 0
end

function InventoryCtrl:getItemCdToastText()
	return pg.getGameString("ITEM_STILL_IN_COOLDOWN")
end

function InventoryCtrl:applyItemCd(objectReference, itemId)
	if objectReference == nil then
		return
	end

	local container = objectReference:GetRefValue("itemCdUContainer")

	if IsNil(container) then
		return
	end

	self:syncItemCd(container, itemId)
end

function InventoryCtrl:event_ItemCdChanged(info)
	if self._destroyed then
		return
	end

	local itemId = info and info.itemId

	self:noteItemCdEndTs(itemId, info and info.nextTs)

	if self.propInventory then
		self.propInventory:refreshItemCd(itemId)
	end

	if self.propDetail and self.propDetail:checkUIShow() then
		self.propDetail:refreshUseButtonCd()
	end
end

return InventoryCtrl
