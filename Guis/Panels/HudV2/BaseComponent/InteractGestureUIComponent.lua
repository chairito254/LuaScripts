-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\InteractGestureUIComponent.lua

local AppearanceOptionComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceOptionComponent")
local AppearanceData = require("Data.appearance_data")
local AppearanceSuitFormData = require("Data.appearance_suit_form_data")
local ClientModelUtils = require("Utils.ClientModelUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local ClientConst = require("Const.ClientConst")
local AbilityConst = require("Common.Const.AbilityConst")
local InteractGestureUIComponent = Class.LightClass("InteractGestureUIComponent", HudBaseComponent)
local SysConfigData = require("Data.sys_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Const = require("Common.Const.Const")
local RedDotConst = require("Const.RedDotConst")
local MessageName = require("Const.MessageName")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local NoticeDef = require("Common.NoticeDef")
local ItemData = require("Data.item_data")
local ItemSourceData = require("Data.item_source_data")
local HomeObjectData = require("Data.home_object_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HotkeyConst = require("Const.HotkeyConst")
local logger = require("Core.Log.LoggerManager").getLogger("InteractGestureUIComponent")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AddressDataConst = require("Const.AddressDataConst")
local HandheldAppearanceUtils = require("Utils.HandheldAppearanceUtils")

InteractGestureUIComponent.messages = {
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	},
	[MessageName.GESTURE_TARGET_CHANGE] = {
		"onGestureTargetChanged",
		true
	},
	[MessageName.COMMON_SWITCH_STATE_CHANGED] = {
		"onSuitFormSwitchChanged",
		true
	},
	[MessageName.INTERACT_GESTURE_UNLOCK_CHANGED] = {
		"onInteractGestureUnlockChanged",
		true
	},
	[MessageName.APPEARANCE_SUIT_FORM_CHANGED] = {
		"onSuitFormChanged",
		true
	},
	[MessageName.APPEARANCE_CUR_SUIT_ID_CHANGED] = {
		"onInteractGestureUnlockChanged",
		true
	},
	[MessageName.INTERACT_GESTURE_STATE_CHANGE] = {
		"onInteractGestureStateChanged",
		true
	}
}
InteractGestureUIComponent.petIcon = "$UI_HUD_Entry_Manage.png"
InteractGestureUIComponent.GestureMaxNumber = 7
InteractGestureUIComponent.AppearanceGestureMaxNumber = 6
InteractGestureUIComponent.BlockedActions = {
	"Skill/LockTarget",
	"Catch/SwitchCatchMode"
}

function InteractGestureUIComponent:onCtor()
	self.appearanceOptions = AppearanceOptionComponent(self)
end

function InteractGestureUIComponent:getGestureMaxNumber()
	return self.curInteractAction == Const.APPEARANCE_ACTION_TYPE.Appearance and InteractGestureUIComponent.AppearanceGestureMaxNumber or InteractGestureUIComponent.GestureMaxNumber
end

function InteractGestureUIComponent:onRootNodeLoaded(trans)
	if self.closeAfterLoad or not pg.me or pg.me:isInCatchMode() then
		self.closeAfterLoad = nil
		self._resLoading = false
		self.pendingOpenEmoticonInfo = nil

		self.view:destroyInstance(trans.gameObject)

		return
	end

	HudBaseComponent.onRootNodeLoaded(self, trans)
end

function InteractGestureUIComponent:closeForCatchMode()
	if self._resLoading then
		self.closeAfterLoad = true
	end

	self.pendingOpenEmoticonInfo = nil

	if self.transform or self.inputActionsBlocked or self.restoreOtherHudBaseFrameId then
		self:closeEmoticonPanel(nil, true)
	end
end

function InteractGestureUIComponent:prepareOpenEmoticonPanel(info)
	if self.closeAfterLoad then
		self.closeAfterLoad = nil
		self._resLoading = true
	end

	self.pendingOpenEmoticonInfo = info
end

function InteractGestureUIComponent:setBlockedActionsEnabled(enabled)
	local inputMgr = pg.global and pg.global.inputMgr

	if not inputMgr then
		return
	end

	for _, action in ipairs(InteractGestureUIComponent.BlockedActions) do
		inputMgr:SetInputActionEnabled(action, enabled, HotkeyConst.INPUT_BLOCK_FLAG.InteractGesture)
	end

	self.inputActionsBlocked = not enabled
end

function InteractGestureUIComponent:setOtherHudBaseVisible(visible)
	local hud = pg.global.ui.hudV2

	if not hud then
		return
	end

	local reason = self.compName or HudSplicingCfg.componentName.interactGesture
	local fnName = visible and "showBaseComponent" or "hideBaseComponent"

	if not hud[fnName] then
		return
	end

	hud[fnName](hud, HudSplicingCfg.LayoutName.RM, nil, reason)
	hud[fnName](hud, HudSplicingCfg.LayoutName.MD, nil, reason)
	self:setBlockedActionsEnabled(visible)
	pg.global.ui.tips:refreshShortCutKey()

	if hud.LD then
		if pg.global.ui:runPlatformByMobile() then
			if hud.LD.btnPetModeUContainer then
				hud.LD.btnPetModeUContainer.gameObject:SetActiveEx(visible)
			end
		elseif hud.LD.ball then
			hud.LD.ball:refreshUIVisible()
		end
	end
end

function InteractGestureUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listUList = objectReference:GetRefValue("listUList")
	self.listTabUList = objectReference:GetRefValue("listTabUList")
	self.scrollHotKeyContent = objectReference:GetRefValue("scrollHotKeyContent")
	self.scrollTextUSDFText = objectReference:GetRefValue("scrollTextUSDFText")
	self.tipUComponent = objectReference:GetRefValue("tipUComponent")

	local tipsReference = self.tipUComponent:GetComponent("ObjectReference")

	self.tipNameUSDFText = tipsReference:GetRefValue("tipNameUSDFText")
	self.tipDescTextPlus = tipsReference:GetRefValue("tipDescTextPlus")
	self.tipGoUButton = tipsReference:GetRefValue("tipGoUButton")
	self.tipGoUSDFText = tipsReference:GetRefValue("tipGoUSDFText")
	self.tipGoHotKeyContent = tipsReference:GetRefValue("tipGoHotKeyContent")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.keyLeftHotKeyContent = objectReference:GetRefValue("keyLeftHotKeyContent")
	self.keyRightHotKeyContent = objectReference:GetRefValue("keyRightHotKeyContent")
	self.btnRefreshUButton = objectReference:GetRefValue("btnRefreshUButton")
	self.imageSuitUImage = objectReference:GetRefValue("imageSuitUImage")
	self.textSuitUSDFText = objectReference:GetRefValue("textSuitUSDFText")
	self.btnSuitSpecialUButton = objectReference:GetRefValue("btnSuitSpecialUButton")
	self.textSuitEmptyUSDFText = objectReference:GetRefValue("textSuitEmptyUSDFText")
	self.listPoseUList = objectReference:GetRefValue("listPoseUList")
	self.vXWidgetUWidget = objectReference:GetRefValue("vXWidgetUWidget")
	self.cutUWidget = objectReference:GetRefValue("cutUWidget")
	self.btnUpUButton = objectReference:GetRefValue("btnUpUButton")
	self.btnDownUButton = objectReference:GetRefValue("btnDownUButton")
end

function InteractGestureUIComponent:initView()
	self:bindHotKeyPerform("Hud/OpenEmotion", function()
		self:closeEmoticonPanel()
	end, self.gameObject, "Hud/OpenEmotion")
	self:bindHotKeyPerform("Common/ClosePanelCommon", function()
		self:closeEmoticonPanel()
	end, self.gameObject, "Common/ClosePanelCommon")

	local scrollBind = self:bindHotKeyPerform("Hud/InteractScroll", function(_, inputInfo)
		if pg.game.input:isUsingGamepad() and inputInfo.valueVec2.y > 0 and self.curInteractAction == Const.APPEARANCE_ACTION_TYPE.Appearance and self:getSuitFormCount(self.suitId) > 0 then
			self:onSuitFormClicked()

			return
		end

		local delta = inputInfo.valueVec2.y > 0 and -1 or 1

		self:handleSwitchGesturePage(delta)
	end, self.gameObject, "Hud/InteractScroll")

	scrollBind.priority = 60000

	function self.btnUpUButton.luaClick()
		local delta = -1

		self:handleSwitchGesturePage(delta)
	end

	function self.btnDownUButton.luaClick()
		local delta = 1

		self:handleSwitchGesturePage(delta)
	end

	function self.btnCloseUButton.luaClick()
		self:closeEmoticonPanel()
	end

	self.scrollHotKeyContent.useRawBindingPath = true

	self.scrollHotKeyContent:SetHotKeyPaths("Hud/InteractScroll")

	function self.listUList.luaRenderItem(button, index, data)
		self:renderInteractGestureButton(button, index, data)
	end

	function self.listUList.luaFinishRender()
		self:refreshGestureFocus()
	end

	function self.listPoseUList.luaRenderItem(button, index, data)
		self:renderInteractGestureButton(button, index, data)
	end

	function self.listTabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")
		local imageIconUImage = objectReference:GetRefValue("imageIconUImage")

		ClientTextUtils.setText(txtNameUBaseText, data.label)
		button:TryChangePage("Icon", data.interactAction - 1)

		if data.interactAction == Const.APPEARANCE_ACTION_TYPE.Appearance then
			local quality = pg.game.social.interactGestureComponent:getAppearanceSuitActionQuality()

			if not AddressDataConst.AVATAR_APPEARANCE_SUIT_QUALITY_ICON[quality] then
				quality = 4
			end

			imageIconUImage.url = AddressDataConst.AVATAR_APPEARANCE_SUIT_QUALITY_ICON[quality]
		end

		pg.global.setPreViewRedDot(string.format(RedDotConst.RedDotPath.INTERACT_GESTURE_TAB_ITEM, data.interactAction), button, function()
			return pg.game.social.interactGestureComponent:hasNewInteractGesture(data.interactAction)
		end)
	end

	function self.listTabUList.luaSelectedChanged(ulist, isSelected)
		if not isSelected then
			return
		end

		self.curInteractAction = ulist.selectedItem.interactAction
		self.gestureDataOffset = 0

		self:refreshGestureDataList(self.gestureDataOffset)

		if ulist.selectedItem.interactAction == Const.APPEARANCE_ACTION_TYPE.Double then
			pg.game.social.interactGestureComponent:startSelectPlayer(self.curSelectedPlayerId)
		else
			self.friendshipLevel = 0
			self.curSelectedPlayerId = nil

			pg.game.social.interactGestureComponent:stopSelectPlayer()
		end

		self.vXWidgetUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom2)
	end

	local consoleDetailBind = KeyBindingPro.GetOrAddKeyBindingByName(self.gameObject, "consoleDetailBind")

	consoleDetailBind.isVirtual = true
	consoleDetailBind.priority = 100000
	consoleDetailBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest

	function consoleDetailBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			local itemId = self.consoleSelectedData and self.consoleSelectedData.itemId or nil

			if not itemId or not ItemData[itemId] then
				return
			end

			self.tipUComponent.gameObject:SetActiveEx(true)
		end
	end

	function self.btnRefreshUButton.luaClick()
		self:onSuitFormClicked()
	end

	ClientTextUtils.setText(self.textSuitEmptyUSDFText, pg.getGameString("CUR_SUIT_EMPTY"))
	self:openEmoticonPanel(self.pendingOpenEmoticonInfo)
end

function InteractGestureUIComponent:renderInteractGestureButton(button, index, data)
	local bindName = "gestureActionSlot"

	button.navForceNonInteractable = data.isEmpty == true

	button:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, false)
	button:SetActiveFastest(true)

	if data.itemId and ItemData[data.itemId] then
		button:TryChangePage("Quality", ItemData[data.itemId].quality or 0)
	else
		button:TryChangePage("Quality", 0)
	end

	if data.isEmpty then
		button:TryChangePage("Empty", 1)
		button:TryChangePage("Icon", 0)

		button.interactable = false
		button.luaClick = nil
		button.luaHover = nil
		button.luaUnhover = nil
		button.luaNavFocused = nil

		button:ClearRedDot()

		local binding = KeyBindingPro.GetKeyBindingByName(button.gameObject, bindName)

		if binding then
			binding.actionPath = ""
		end

		local objectReference = button:GetComponent("ObjectReference")

		objectReference:GetRefValue("packUpUWidget").gameObject:SetActiveEx(false)
		objectReference:GetRefValue("propsUImage").gameObject:SetActiveEx(false)

		objectReference:GetRefValue("costItemUImage").url = ""

		return
	else
		button:TryChangePage("Empty", 0)

		button.interactable = true
	end

	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")
	local propsUImage = objectReference:GetRefValue("propsUImage")
	local costItemUImage = objectReference:GetRefValue("costItemUImage")
	local packUpUWidget = objectReference:GetRefValue("packUpUWidget")

	iconUImage.url = data.icon

	ClientTextUtils.setText(txtNameUSDFText, data.name)

	local gestureComponent = pg.game.social.interactGestureComponent
	local actionType = data.interactAction
	local isDoubleAction = actionType == Const.APPEARANCE_ACTION_TYPE.Double
	local isFurnitureAction = actionType == Const.APPEARANCE_ACTION_TYPE.Furniture
	local isVehicleAction = actionType == Const.APPEARANCE_ACTION_TYPE.Vehicle
	local isHomeObjectAction = isFurnitureAction or isVehicleAction
	local targetPlayerId = self.curSelectedPlayerId
	local costItemId = data.costItemId and data.costItemId[1]
	local costItemData = costItemId and ItemData[costItemId]
	local itemUrl = costItemData and costItemData.icon or data.pet and InteractGestureUIComponent.petIcon or ""

	propsUImage.gameObject:SetActiveEx(not string.isNilOrEmpty(itemUrl))

	costItemUImage.url = itemUrl

	if not gestureComponent:isActionUnlocked(data) then
		button:TryChangePage("Icon", 1)

		function button.luaClick()
			if isHomeObjectAction then
				pg.global.showBubbleMessageById(NoticeDef.HOME_ORNAMENT_UNLOCKED)
			elseif HandheldAppearanceUtils.isHandheldAction(data.index) then
				pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_ACTION_HANDHELD"))
			else
				pg.global.showBubbleMessageById(NoticeDef.INTERACT_ACTION_LOCKED)
			end
		end
	elseif not gestureComponent:isActionCostEnough(data) then
		button:TryChangePage("Icon", 2)

		function button.luaClick()
			pg.global.showBubbleMessageById(NoticeDef.ITEM_COUNT_LACK)
		end
	elseif isDoubleAction and not targetPlayerId then
		button:TryChangePage("Icon", 0)

		function button.luaClick()
			pg.global.showBubbleMessageRaw(pg.getGameString("ACTION_NO_TARGET_TOAST"))
		end
	elseif data.friendshipLevel and self.friendshipLevel < data.friendshipLevel then
		button:TryChangePage("Icon", 2)

		function button.luaClick()
			pg.global.showBubbleMessageById(NoticeDef.FRIEND_INTIMACY_NOT_ENOUGH)
		end
	elseif not gestureComponent:isFriendActionPermissionUnlocked(data, targetPlayerId) then
		button:TryChangePage("Icon", 2)

		function button.luaClick()
			pg.global.showBubbleMessageById(NoticeDef.INTERACT_ACTION_LOCKED)
		end
	else
		button:TryChangePage("Icon", 0)

		function button.luaClick()
			pg.pawn:dismountSelf()
			gestureComponent:handleActionPlayed(data)
		end
	end

	if data.homeTemplateId then
		local shouldRecycle = false

		if pg.me.placedHomeTemplateId and pg.me.placedHomeTemplateId == data.homeTemplateId then
			shouldRecycle = true
		end

		packUpUWidget.gameObject:SetActiveEx(shouldRecycle)
	else
		packUpUWidget.gameObject:SetActiveEx(false)
	end

	local actionPath = "Raw/KeyNum" .. index + 1
	local actionBind = self:bindHotKeyPerform(actionPath, function()
		button.luaClick()

		return false
	end, button.gameObject, bindName)

	actionBind.priority = 60000

	keyHotKeyContent:SetHotKeyPaths(actionPath)

	function button.luaHover()
		data.itemId = data.itemId or data.homeTemplateId

		if not data.itemId or not ItemData[data.itemId] then
			return
		end

		ClientTextUtils.setText(self.tipNameUSDFText, pg.getLocalizationText(ItemData[data.itemId].itemName))
		ClientTextUtils.setText(self.tipDescTextPlus, pg.getLocalizationText(ItemData[data.itemId].itemDes))

		local sourceId = ItemData[data.itemId].source and ItemData[data.itemId].source[1]

		if sourceId then
			local sourceData = ItemSourceData[sourceId]

			ClientTextUtils.setText(self.tipGoUSDFText, pg.getLocalizationText(sourceData.buttonTxt))
			self.tipUComponent:TryChangePage("Condition", 0)
			self.tipGoUButton:TryChangePage("Gain", 0)
			self.tipGoHotKeyContent:SetHotKeyPaths("Hud/InteractGestureGo")

			function self.tipGoUButton.luaClick()
				LuaUIUtils.clueSeek(sourceData)
			end

			self:bindHotKeyPerform("Hud/InteractGestureGo", self.tipGoUButton.luaClick, self.tipGoUButton.gameObject, "Hud/InteractGestureGo")
		else
			self.tipUComponent:TryChangePage("Condition", 1)
		end

		self.tipUComponent.gameObject:SetActiveEx(not pg.game.input:isUsingGamepad())
	end

	function button.luaUnhover()
		self.tipUComponent.gameObject:SetActiveEx(false)
	end

	if button.isPointerInside then
		button.luaHover()
	end

	function button.luaNavFocused()
		if not pg.game.input:isUsingGamepad() then
			return
		end

		self:setConsoleSelectedItem(data)
	end

	local isNew = pg.game.social.interactGestureComponent:isNewInteractGesture(data.index)

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.INTERACT_GESTURE_ACTION_ITEM, data.index), button, isNew, RedDotConst.RedDotStyle.NEW)
end

function InteractGestureUIComponent:setConsoleSelectedItem(data)
	self.consoleSelectedData = data
end

function InteractGestureUIComponent:onInteractGestureUnlockChanged()
	if not self.gestureDatas then
		return
	end

	self.gestureDatas = pg.game.social.interactGestureComponent:getGestureDatas()

	if self.listTabUList then
		self.listTabUList:RefreshList()
	end

	self:refreshGestureDataList(0)
end

function InteractGestureUIComponent:onInteractGestureStateChanged()
	self:closeEmoticonPanel()
end

function InteractGestureUIComponent:handleSwitchGesturePage(delta)
	self:refreshGestureDataList(self.gestureDataOffset + delta)
end

function InteractGestureUIComponent:refreshGestureDataList(offset)
	self:handleTabChanged()

	local gestureDataGroup = self.gestureDatas[self.curInteractAction] and self.gestureDatas[self.curInteractAction].actions or {}
	local gestureMaxNumber = self:getGestureMaxNumber()
	local isMobile = pg.global.ui:runPlatformByMobile()

	self.listUList.EnableDrag = isMobile
	self.listPoseUList.EnableDrag = isMobile

	local pageCount = isMobile and 1 or math.max(1, math.ceil(#gestureDataGroup / gestureMaxNumber))
	local _, module = self.uWidget:TryGetCurrentPage("Module")

	self.cutUWidget.gameObject:SetActiveEx(module == 2 and pageCount > 1)

	if pageCount == 1 and offset ~= 0 then
		return
	end

	local ret = {}

	if isMobile then
		for i, data in ipairs(gestureDataGroup) do
			ret[i] = data
		end

		self:setGestureList(ret)
	else
		offset = offset % pageCount

		for i = offset * gestureMaxNumber + 1, offset * gestureMaxNumber + gestureMaxNumber do
			ret[#ret + 1] = gestureDataGroup[i] or {
				isEmpty = true
			}
		end

		self:setGestureList(ret)

		self.gestureDataOffset = offset

		ClientTextUtils.setText(self.scrollTextUSDFText, offset + 1)
	end
end

function InteractGestureUIComponent:clearGestureFocus()
	if self.gestureFocusFrameId then
		self:killFrameTimer(self.gestureFocusFrameId)

		self.gestureFocusFrameId = nil
	end

	self.gestureFocusIndex = nil
end

function InteractGestureUIComponent:setGestureList(data)
	self:clearGestureFocus()

	self.consoleSelectedData = nil

	self.tipUComponent.gameObject:SetActiveEx(false)

	if pg.game.input:isUsingGamepad() then
		for index, item in ipairs(data) do
			if not item.isEmpty then
				self.gestureFocusIndex = index - 1

				break
			end
		end
	end

	self.listUList:SetList(data)
end

function InteractGestureUIComponent:refreshGestureFocus()
	if self.gestureFocusFrameId then
		self:killFrameTimer(self.gestureFocusFrameId)

		self.gestureFocusFrameId = nil
	end

	local index = self.gestureFocusIndex

	if index == nil or not pg.game.input:isUsingGamepad() then
		return
	end

	local list = self.listUList

	self.gestureFocusFrameId = self:startFrameTimer(function()
		self.gestureFocusFrameId = nil

		if not self.transform or self.listUList ~= list or self.gestureFocusIndex ~= index or not pg.game.input:isUsingGamepad() then
			return
		end

		local found, button = list:TryGetChildAt(index)

		if found and not button.navForceNonInteractable and pg.global.navMgr:FocusItem(button) then
			self.gestureFocusIndex = nil
		end
	end, 1)
end

function InteractGestureUIComponent:onClose()
	self:clearGestureFocus()
end

function InteractGestureUIComponent:getCurrentSuitId()
	if not pg.me or pg.me.appearanceCustomizationDisposed then
		return 0
	end

	local customization = pg.me.appearanceCustomization

	if not customization or customization.disposed then
		return 0
	end

	return customization.formModelComponent:getWornFormSuitId(AppearanceData, AppearanceSuitData, true)
end

function InteractGestureUIComponent:onSuitFormSwitchChanged()
	if self.gestureDatas and self.curInteractAction == Const.APPEARANCE_ACTION_TYPE.Appearance then
		self:handleTabChanged()
	end
end

function InteractGestureUIComponent:getSuitFormCount(suitId)
	if not pg.me or pg.me.appearanceCustomizationDisposed then
		return 0
	end

	local customization = pg.me.appearanceCustomization

	if not customization or customization.disposed then
		return 0
	end

	local count = customization.formModelComponent:getFullSuitFormCount(suitId, AppearanceData, AppearanceSuitData, true)

	if count == 0 then
		return 0
	end

	local suit = AppearanceSuitData[suitId]

	if suit and type(suit.skillId) == "number" and suit.skillId > 0 then
		local show = pg.me.curShow
		local equippedId = show and show.customShow and LuaUIUtils.tryGetEquippedSuitId(pg.me)

		return equippedId == suitId and count or 0
	end

	if not self.appearanceOptions:isSuitFormSwitchEnabled(suitId) then
		return 0
	end

	if not suit or suit.form == nil then
		return count
	end

	local unlocked = 0

	for index, formId in ipairs(suit.form) do
		local rows = AppearanceSuitFormData[formId]

		if self.appearanceOptions:isOptionAvailable({
			index = index,
			formId = formId,
			initialClaim = rows and rows[1] and rows[1].initialClaim
		}) then
			unlocked = unlocked + 1
		end
	end

	return unlocked
end

function InteractGestureUIComponent:onSuitFormClicked()
	if not pg.me or pg.me.appearanceCustomizationDisposed then
		return false
	end

	if self.curInteractAction ~= Const.APPEARANCE_ACTION_TYPE.Appearance then
		return false
	end

	local customization = pg.me.appearanceCustomization

	if not customization or customization.disposed then
		return false
	end

	local suit = AppearanceSuitData[self.suitId]
	local skillId = suit and suit.skillId

	if type(skillId) == "number" and skillId > 0 then
		if self:getSuitFormCount(self.suitId) == 0 then
			return false
		end

		local pawn = pg.pawn

		if not pawn then
			return false
		end

		local realAbilityId = pawn:getRealCastAbilityId(skillId)
		local ability = pawn:getRawAbility(realAbilityId)

		if ability and ability.cdEndTime and ability.cdEndTime > pawn:getAbilityCdTime() then
			pg.game.controller:showUseSkillFailedMsg(skillId, false, AbilityConst.ABILITY_CAST_FAILED_IN_CD)

			return false
		end

		local result, reason = pawn:clientCastAbilityOnTarget(skillId, pawn.actorId, AbilityConst.CAST_SOURCE.SKILL)

		if not result then
			pg.game.controller:showUseSkillFailedMsg(skillId, result, reason)
		end

		return result
	end

	if not self.appearanceOptions:isSuitFormSwitchEnabled(self.suitId) then
		return false
	end

	local count = customization.formModelComponent:getFullSuitFormCount(self.suitId, AppearanceData, AppearanceSuitData)

	if count == 0 then
		return false
	end

	local selected = customization.formModelComponent:getSelectedIndex(self.suitId, AppearanceData, AppearanceSuitData) or 0
	local suit = AppearanceSuitData[self.suitId]
	local nextIndex

	for offset = 1, count do
		local candidate = (selected + offset) % (count + 1)
		local available = candidate == 0 or not suit or suit.form == nil

		if not available then
			local formId = suit.form[candidate]
			local rows = formId and AppearanceSuitFormData[formId]
			local firstRow = rows and rows[1]

			available = formId ~= nil and self.appearanceOptions:isOptionAvailable({
				index = candidate,
				formId = formId,
				initialClaim = firstRow and firstRow.initialClaim
			})
		end

		if available then
			nextIndex = candidate

			break
		end
	end

	if nextIndex == nil then
		return false
	end

	local applied, err = customization.formModelComponent:apply(self.suitId, nextIndex, AppearanceData, AppearanceSuitData)

	if applied then
		local index = customization.formModelComponent:getSelectedIndex(self.suitId, AppearanceData, AppearanceSuitData)
		local saved, saveError = customization.persistence:save(self.suitId, index)

		if not saved and saveError then
			logger:error("suit form save failed: suitId=%s reason=%s", tostring(self.suitId), tostring(saveError))
			pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
		end

		ClientModelUtils.applyClothesStainInfo(pg.me, pg.me.curShow)
		customization.suitFormComponent:requestSwitchAnimation(self.suitId)
		self.vXWidgetUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end

	if not applied and err then
		logger:error("suit form switch failed: suitId=%s reason=%s", tostring(self.suitId), tostring(err))
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
	end

	self.gestureDatas = pg.game.social.interactGestureComponent:getGestureDatas()

	self:refreshGestureDataList(0)

	return applied
end

function InteractGestureUIComponent:onSuitFormChanged(suitId)
	if self.gestureDatas and self.curInteractAction == Const.APPEARANCE_ACTION_TYPE.Appearance and self.suitId == suitId then
		self:refreshSuitFormCard(suitId)
	end
end

function InteractGestureUIComponent:refreshSuitFormCard(suitId)
	local customization = pg.me and not pg.me.appearanceCustomizationDisposed and pg.me.appearanceCustomization
	local selectedForm = customization and not customization.disposed and customization.formModelComponent:getSelectedIndex(suitId, AppearanceData, AppearanceSuitData) or 0
	local suit = AppearanceSuitData[suitId]
	local displayId = suit and type(suit.skillId) == "number" and suit.skillId > 0 and suit.formMap and suit.formMap[selectedForm]
	local suitItem = ItemData[displayId or suitId] or ItemData[suitId] or {}

	self.imageSuitUImage.url = self.appearanceOptions:getFormIcon(suitId, selectedForm, AppearanceData, AppearanceSuitData) or suitItem.icon or ""

	self.textSuitUSDFText.gameObject:SetActiveEx(suitItem.itemName ~= nil)

	if suitItem.itemName then
		ClientTextUtils.setText(self.textSuitUSDFText, pg.getLocalizationText(suitItem.itemName))
	end
end

function InteractGestureUIComponent:handleTabChanged()
	self.suitId = self:getCurrentSuitId()

	local formCount = self:getSuitFormCount(self.suitId)
	local showFormButton = self.curInteractAction == Const.APPEARANCE_ACTION_TYPE.Appearance and formCount > 0

	self.btnRefreshUButton:SetForceActive(CS.XGUI.ForceActiveSource.Business, showFormButton)
	self.btnRefreshUButton:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not showFormButton)

	if self.curInteractAction ~= Const.APPEARANCE_ACTION_TYPE.Appearance then
		self.uWidget:TryChangePage("Module", 2)
		self.uWidget:TryChangePage("State", 0)
	else
		self.uWidget:TryChangePage("Module", 0)

		local suitId = self.suitId or 0
		local suitData = AppearanceSuitData[suitId]
		local hasActions = suitData and suitData.action and #suitData.action > 0
		local inSuit = suitId > 0 and (hasActions or formCount > 0)

		self:refreshSuitFormCard(suitId)
		self.uWidget:TryChangePage("State", inSuit and 0 or 1)
	end
end

function InteractGestureUIComponent:openEmoticonPanel(info)
	pg.game.social.interactGestureComponent:hideRecommendGesture()

	info = info or self.pendingOpenEmoticonInfo
	self.pendingOpenEmoticonInfo = nil
	self.consoleSelectedData = nil

	if self.restoreOtherHudBaseFrameId then
		self:killFrameTimer(self.restoreOtherHudBaseFrameId)

		self.restoreOtherHudBaseFrameId = nil
	end

	self:setOtherHudBaseVisible(false)

	self.gestureDatas = pg.game.social.interactGestureComponent:getGestureDatas()

	local targetPlayerId = info and info.playerId or nil

	self.curSelectedPlayerId = targetPlayerId
	self.friendshipLevel = targetPlayerId and pg.game.chat:getFriendship(targetPlayerId) or 0

	local tabDatas = {}
	local selectedIndex = 0
	local curSuitId = self:getCurrentSuitId()

	self.suitId = curSuitId

	local suitData = AppearanceSuitData[curSuitId]
	local hasActions = suitData and suitData.action and #suitData.action > 0

	if curSuitId > 0 and (hasActions or self:getSuitFormCount(curSuitId) > 0) and self.suitId then
		info = info or {}
		info.interactAction = info.interactAction or Const.APPEARANCE_ACTION_TYPE.Appearance
	end

	for idx, data in pairs(self.gestureDatas) do
		tabDatas[#tabDatas + 1] = {
			tIndex = 2,
			label = data.label,
			interactAction = idx
		}

		if info and info.interactAction == idx then
			selectedIndex = #tabDatas - 1
		end
	end

	if tabDatas and #tabDatas > 0 then
		tabDatas[1].tIndex = 0
		tabDatas[#tabDatas].tIndex = 1

		self.listTabUList:SetList(tabDatas)

		self.curSelectedPlayerId = targetPlayerId
		self.friendshipLevel = targetPlayerId and pg.game.chat:getFriendship(targetPlayerId) or 0

		self.listTabUList:SelectItem(selectedIndex)
		self:focusGestureAction(info and info.actionId, info and info.interactAction)
	end
end

function InteractGestureUIComponent:focusGestureAction(actionId, interactAction)
	if not actionId or not interactAction then
		return
	end

	local gestureDataGroup = self.gestureDatas[interactAction].actions

	for index, data in ipairs(gestureDataGroup) do
		if data.index == actionId then
			local listIndex = index - 1

			if not pg.global.ui:runPlatformByMobile() then
				local offset = math.floor(listIndex / self:getGestureMaxNumber())

				self:refreshGestureDataList(offset)

				listIndex = listIndex % self:getGestureMaxNumber()
			end

			self.listUList:SelectItem(listIndex, false)
			self.listUList:GoToIndex(listIndex, true)

			if pg.game.input:isUsingGamepad() then
				self.gestureFocusIndex = listIndex

				self:refreshGestureFocus()
			end

			return
		end
	end
end

function InteractGestureUIComponent:closeEmoticonPanel(delayShowOtherHudBase, forceClose)
	if not forceClose and pg.game.input:isUsingGamepad() and self.transform and NotNil(self.tipUComponent.gameObject) and self.tipUComponent.gameObject.activeSelf then
		self.tipUComponent.gameObject:SetActiveEx(false)

		return
	end

	self:tryCloseComponent()

	if self.restoreOtherHudBaseFrameId then
		self:killFrameTimer(self.restoreOtherHudBaseFrameId)

		self.restoreOtherHudBaseFrameId = nil
	end

	if delayShowOtherHudBase then
		self.restoreOtherHudBaseFrameId = self:startFrameTimer(function()
			self.restoreOtherHudBaseFrameId = nil

			self:setOtherHudBaseVisible(true)
		end, 1)
	else
		self:setOtherHudBaseVisible(true)
	end

	self.curSelectedPlayerId = nil
	self.friendshipLevel = 0
	self.gestureDataOffset = nil
	self.gestureDatas = nil
	self.suitId = 0
	self.consoleSelectedData = nil

	local interactGestureCacheKey = pg.me.uid .. pg.game.social.interactGestureComponent.InteractGestureCacheKey
	local curActions = {}

	for actionId, unlock in pairs(pg.me.actionShowIds or EMPTY_TABLE) do
		if unlock then
			curActions[#curActions + 1] = tostring(actionId)
		end
	end

	pg.global.prefsCacheUtils:setString(interactGestureCacheKey, table.concat(curActions, "|"))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.HUD_INTERACT_GESTURE)
	pg.game.social.interactGestureComponent:stopSelectPlayer()
end

function InteractGestureUIComponent:onGestureTargetChanged(info)
	local curSelectedPlayerId = info and info.playerId and info.playerId or nil

	self.curSelectedPlayerId = curSelectedPlayerId
	self.friendshipLevel = curSelectedPlayerId and pg.game.chat:getFriendship(curSelectedPlayerId) or 0

	self.listUList:RefreshList()
end

function InteractGestureUIComponent:onInputDeviceChanged()
	if not pg.game.input:isUsingGamepad() then
		self:clearGestureFocus()
	end

	self.tipUComponent.gameObject:SetActiveEx(false)
end

function InteractGestureUIComponent:onDestroy()
	self:clearGestureFocus()

	if self.restoreOtherHudBaseFrameId then
		self:killFrameTimer(self.restoreOtherHudBaseFrameId)

		self.restoreOtherHudBaseFrameId = nil
	end

	if self.inputActionsBlocked then
		self:setBlockedActionsEnabled(true)
	end

	HudBaseComponent.onDestroy(self)
end

return InteractGestureUIComponent
