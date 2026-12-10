-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\InteractSecond\\InteractSecondCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("InteractSecondCtrl")
local MessageName = require("Const.MessageName")
local LuaUIUtils = require("Utils.LuaUIUtils")
local InteractData = require("Data.interact_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local NpcDialogueData = require("Data.npc_dialogue_data")
local AddressDataConst = require("Const.AddressDataConst")
local Class = require("Core.Framework.Class")
local InteractionConst = require("Common.Const.InteractionConst")
local HotkeyConst = require("Const.HotkeyConst")
local TimerManager = require("Core.Timer.TimerManager")
local InteractFocusUtils = require("Guis.Panels.Interact.InteractFocusUtils")
local InteractContentUtils = require("Guis.Panels.Interact.InteractContentUtils")
local UICtrl = require("Guis.UICtrl")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local InteractSecondCtrl = Class.LightClass("InteractSecondCtrl", UICtrl)

InteractSecondCtrl.messages = {
	[MessageName.UPDATE_INTERACT_VIEW] = {
		"onInteractChange",
		true
	}
}

function InteractSecondCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.unitRoot = info.unitRoot
	self.interactData = nil
	self.selectData = nil
	self.isRefreshingInteractList = false
	self.focusProtectionFrameId = nil
	self.interactionLoadSerial = 0
	self.dialogueLoadSerial = 0
	self.interactionLoading = false
	self.dialogueLoading = false
end

function InteractSecondCtrl:bindInteractionList()
	self.view.listUList.luaSetToPool = InteractContentUtils.clearButton

	function self.view.listUList.luaRenderItem(button, idx, data)
		self:setupMultInteractBtn(button, idx, data)

		if data.btnHierarchyName then
			button.gameObject.name = data.btnHierarchyName
		end
	end

	function self.view.listUList.luaClick(button, data)
		if data.interactUnit then
			data.interactUnit:tryInteractive(data.interactIdx)
		elseif data.customClick then
			data.customClick()
		end

		self:dismiss()
	end

	function self.view.listUList.luaSelectedChanged(uList)
		if self.isRefreshingInteractList then
			return
		end

		local selectData = uList.selectedItem

		if selectData and not InteractFocusUtils.isSameOption(self.selectData, selectData) then
			self.selectData = selectData

			self.view.listUList:RefreshList()

			if not self.skipGotoIndex then
				self.view.listUList:GoToIndex(self.view.listUList.selectedIndex)
			end
		end
	end

	local hotkeyContent = self.view.multiSelectHintUContainer:GetComponent("HotKeyContent")

	if hotkeyContent then
		hotkeyContent.useRawBindingPath = true

		hotkeyContent:SetHotKeyPaths("Hud/InteractScroll")
	end
end

function InteractSecondCtrl:addListener()
	local closeBind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "closeBind")

	closeBind.isVirtual = true
	closeBind.priority = -1
	closeBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel

	function closeBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:dismiss()
		end
	end

	local closeRight = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "closeRight")

	closeRight.isVirtual = true
	closeRight.priority = -1
	closeRight.actionPath = "Raw/MouseRight"

	function closeRight.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:dismiss()
		end
	end

	local scrollBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "interactScroll")

	scrollBinding.actionPath = "Hud/InteractScroll"
	scrollBinding.isVirtual = true

	function scrollBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			local deltaZoom = inputInfo.valueVec2.y

			if self:onMouseScroll(deltaZoom) then
				return false
			end
		end

		return true
	end

	local scrollUpGamepadBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "interactScrollUp")

	scrollUpGamepadBinding.actionPath = "Hud/DPadMoveUp"
	scrollUpGamepadBinding.isVirtual = true

	function scrollUpGamepadBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and self:onMouseScroll(1) then
			return false
		end

		return true
	end

	local scrollDownGamepadBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "interactScrollDown")

	scrollDownGamepadBinding.actionPath = "Hud/DPadMoveDown"
	scrollDownGamepadBinding.isVirtual = true

	function scrollDownGamepadBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and self:onMouseScroll(-1) then
			return false
		end

		return true
	end
end

function InteractSecondCtrl:onDestroy()
	if self.focusProtectionFrameId then
		TimerManager.delFrameCb(self.focusProtectionFrameId)

		self.focusProtectionFrameId = nil
	end

	self.interactionLoadSerial = self.interactionLoadSerial + 1
	self.dialogueLoadSerial = self.dialogueLoadSerial + 1

	if self.interactionLoading and not self.view.interactionUContainer.content then
		self.view.interactionUContainer:DestroyContent()
	end

	if self.dialogueLoading and not self.view.dialogueUContainer.content then
		self.view.dialogueUContainer:DestroyContent()
	end

	self.interactionLoading = false
	self.dialogueLoading = false

	self.view:unbindInteractionContent()

	self.interactData = nil
	self.selectData = nil
	self.dialogueData = nil

	UICtrl.onDestroy(self)
end

function InteractSecondCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.unitRoot = info.unitRoot
	self.interactData = nil
	self.selectData = nil

	if self:checkUIVisible() then
		self:refreshInteractList()
	end
end

function InteractSecondCtrl:loadInteractionContent()
	if self.interactionLoading then
		return
	end

	local view = self.view
	local container = view.interactionUContainer

	self.interactionLoading = true
	self.interactionLoadSerial = self.interactionLoadSerial + 1

	local serial = self.interactionLoadSerial

	container:SetActive(true)
	container:LoadDefaultUrlManually(function(content)
		if self.view ~= view or view._destroyed then
			if container.content == content then
				container:DestroyContent()
			end

			return
		end

		if serial ~= self.interactionLoadSerial then
			return
		end

		self.interactionLoading = false

		if not content then
			view:releaseInteractionContent()
			error("UI_Pb_Interaction secondary interaction failed to load $UI_Node_Interaction_Panel.prefab")
		end

		view:bindInteractionContent(content)
		self:bindInteractionList()
		self:refreshInteractList()
	end)
end

function InteractSecondCtrl:releaseContent()
	self.interactionLoadSerial = self.interactionLoadSerial + 1
	self.dialogueLoadSerial = self.dialogueLoadSerial + 1
	self.interactionLoading = false
	self.dialogueLoading = false

	if self.focusProtectionFrameId then
		TimerManager.delFrameCb(self.focusProtectionFrameId)

		self.focusProtectionFrameId = nil
	end

	self.view:releaseInteractionContent()
	self.view:releaseDialogueContent()

	self.interactData = nil
	self.selectData = nil
	self.dialogueData = nil
end

function InteractSecondCtrl:onVisibleChange(visible)
	if not self:checkUIOpen() then
		return
	end

	if visible then
		self:refreshInteractList()
	else
		self:releaseContent()
	end
end

function InteractSecondCtrl:scheduleFocusProtection()
	if self.focusProtectionFrameId then
		return
	end

	self.focusProtectionFrameId = TimerManager.addSpecificFrameCb(1, false, function()
		self.focusProtectionFrameId = nil

		local list = self.view and self.view.listUList

		if not list or not NotNil(list) then
			return
		end

		InteractFocusUtils.protectFocusVisible(list)
	end)
end

function InteractSecondCtrl:refreshInteractList()
	if not self:checkUIVisible() then
		return
	end

	self:tryShowBottomDialogue()

	if not self.view.listUList then
		self:loadInteractionContent()

		return
	end

	local interactDatas = self:getCurrentInteractInfo()
	local selectIdx = InteractFocusUtils.getSelectIndex(interactDatas, self.interactData, self.selectData)

	for index, data in ipairs(interactDatas) do
		data.selected = selectIdx ~= nil and index - 1 == selectIdx
	end

	self.view.listUList.ScrollType = CS.XGUI.EScrollType.Vertical

	if not pg.global.ui.uiMgr:CheckIsMobileInteract() then
		self.view.listUList.EnableDrag = false
	end

	self.isRefreshingInteractList = true

	self.view.listUList:SetList(interactDatas)

	self.isRefreshingInteractList = false

	self.view.listUList:SelectItem(selectIdx or 0, false)

	local ret, btn = self.view.listUList:TryGetChildAt(selectIdx or 0)

	if ret then
		self:refreshBtnSelectState(btn, selectIdx or 0, interactDatas[(selectIdx or 0) + 1])
	end

	self.interactData = interactDatas
	self.selectData = selectIdx and interactDatas[selectIdx + 1] or nil

	if selectIdx then
		self:scheduleFocusProtection()
	end

	LuaUIUtils.setUIViewVisible(self.view.multiSelectHintUWidget, #interactDatas > 1)
end

function InteractSecondCtrl:tryShowBottomDialogue()
	local ent = self.unitRoot:getEnt()

	if ent then
		local dialogueId = ent:getConfigData().defaultDialogue

		if dialogueId then
			local dialogueData = NpcDialogueData[dialogueId]

			if dialogueData then
				self.dialogueData = dialogueData

				if self.view.dialogueUWidget then
					self:refreshDialogueContent()
				elseif not self.dialogueLoading then
					self:loadDialogueContent()
				end

				return
			end
		end
	end

	self.dialogueData = nil
	self.dialogueLoadSerial = self.dialogueLoadSerial + 1
	self.dialogueLoading = false

	self.view:releaseDialogueContent()
end

function InteractSecondCtrl:loadDialogueContent()
	local view = self.view
	local container = view.dialogueUContainer

	self.dialogueLoading = true
	self.dialogueLoadSerial = self.dialogueLoadSerial + 1

	local serial = self.dialogueLoadSerial

	container:SetActive(true)
	container:LoadDefaultUrlManually(function(content)
		if self.view ~= view or view._destroyed then
			if container.content == content then
				container:DestroyContent()
			end

			return
		end

		if serial ~= self.dialogueLoadSerial then
			return
		end

		self.dialogueLoading = false

		if not content then
			view:releaseDialogueContent()
			error("UI_Pb_Interaction secondary interaction failed to load $UI_Node_Dialogue_Simple.prefab")
		end

		view:bindDialogueContent(content)
		self:refreshDialogueContent()
	end)
end

function InteractSecondCtrl:refreshDialogueContent()
	ClientTextUtils.setText(self.view.textInfoUSDFText, pg.getLocalizationText(self.dialogueData.chat))
	ClientTextUtils.setText(self.view.txtNameUSDFText, pg.getLocalizationText(self.dialogueData.npcName))
	self.view.dialogueUWidget:SetActive(true)
end

function InteractSecondCtrl:onInteractChange()
	local interactSys = pg.game.interaction
	local currentUnitRoot

	for _, rootNode in pairs(interactSys.currentInteractList) do
		if rootNode == self.unitRoot or rootNode.globalId and rootNode.globalId == self.unitRoot.globalId or not rootNode.globalId and not self.unitRoot.globalId and rootNode:compareOtherRootNode(self.unitRoot) then
			currentUnitRoot = rootNode

			break
		end
	end

	if not currentUnitRoot then
		self:dismiss()

		return
	end

	if currentUnitRoot ~= self.unitRoot then
		local interactChanged = not currentUnitRoot:compareOtherRootNode(self.unitRoot)

		self.unitRoot = currentUnitRoot

		if interactChanged then
			self:refreshInteractList()
		end
	end
end

function InteractSecondCtrl:onShow()
	return
end

function InteractSecondCtrl:onHide()
	return
end

function InteractSecondCtrl:getCurrentInteractInfo()
	local ret = {}

	for _, unit in ipairs(self.unitRoot.interactUnits) do
		local btnStyleIds = unit:getInteractBtnStyle()
		local isMultiStyle = #btnStyleIds > 1

		for idx, btnStyleIdInfo in pairs(btnStyleIds) do
			local temp = {}

			if btnStyleIdInfo.styleId == InteractionConst.DEFAULT_INTERACTION_CUSTOM_ID then
				if isMultiStyle then
					temp.btnIcon = btnStyleIdInfo.iconId
				else
					temp.btnIcon = unit:getIcon()
				end

				temp.btnTitle = btnStyleIdInfo.actionName
				temp.hotkeyType = btnStyleIdInfo.hotkeyType
			else
				local configInfo = InteractData[btnStyleIdInfo.styleId]

				if isMultiStyle then
					temp.btnIcon = configInfo.iconId
				else
					temp.btnIcon = unit:getIcon()
				end

				temp.hotkeyType = configInfo.hotkeyType
				temp.styleId = btnStyleIdInfo.styleId
				temp.rate = btnStyleIdInfo.rate

				local btnName = unit:getText(btnStyleIdInfo)

				btnName = pg.getFormatText(btnName, idx)
				temp.btnTitle = btnName
			end

			if temp.hotkeyType then
				temp.actionPath = temp.hotkeyType
			else
				temp.actionPath = "Hud/Interact"
			end

			temp.interactIdx = btnStyleIdInfo.index or idx
			temp.interactId = unit.interactId
			temp.interactUnit = unit
			temp.disableButton = btnStyleIdInfo.disableButton
			temp.textColor = btnStyleIdInfo.textColor
			temp.btnHierarchyName = self:getBtnHierarchyName(unit, btnStyleIdInfo.styleId)
			temp.btnIcon = temp.btnIcon or AddressDataConst.UI_INTERACT_COMMON_ICON
			ret[#ret + 1] = temp
		end
	end

	ret[#ret + 1] = {
		btnHierarchyName = "UI_Node_Interaction_Second_Exit",
		isExit = true,
		actionPath = "Hud/Interact",
		btnTitle = pg.getGameString("exitNpcMenu"),
		customClick = function()
			self:dismiss()
		end,
		btnIcon = AddressDataConst.UI_EXIT_INTERACT_ICON
	}

	return ret
end

function InteractSecondCtrl:setupMultInteractBtn(button, idx, data)
	button.customData = data

	local keybind = button:GetComponent("KeyBindingPro")

	keybind.actionPath = data.actionPath or "Hud/Interact"
	keybind.isVirtual = true

	function keybind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			button:GetComponent("UButton"):OnClickSimulate()
		end
	end

	self:refreshBtnSelectState(button, idx, data)

	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local lvUpUImage = objectReference:GetRefValue("lvUpUImage")

	if lvUpUImage then
		lvUpUImage:SetActive(false)
	end

	iconUImage:SetActiveFastest(true)
	button:TryChangePage("stage", 0)

	local btnTitle = ClientTextUtils.applyTextColor(pg.getLocalizationText(data.btnTitle), data.textColor)

	ClientTextUtils.setText(txtNameUSDFText, btnTitle)
	iconUImage:SetUrlWithCallback(data.btnIcon, function()
		if button.customData ~= data then
			return
		end

		local width = iconUImage:GetSpriteSize()[1]

		if width >= 100 then
			button:TryChangePage("stage", 1)
		elseif width <= 36 then
			button:TryChangePage("stage", 0)
		else
			button:TryChangePage("stage", 2)
		end
	end, nil, true)

	function button.luaHover()
		self.skipGotoIndex = true

		local index = self.view.listUList:GetChildIndex(button)

		if index >= 0 then
			self.view.listUList:SelectItem(index)
		end

		self.skipGotoIndex = nil
	end
end

function InteractSecondCtrl:refreshBtnSelectState(button, idx, data)
	if data.selected then
		button.enableInputActon = true
		button.interactable = true
		button.visualInteractable = true
	else
		button.enableInputActon = false
	end

	button.interactable = data.disableButton ~= true
end

function InteractSecondCtrl:onMouseScroll(delta)
	if not self.view.listUList then
		return false
	end

	local curIdx = self.view.listUList.selectedIndex
	local itemCount = self.view.listUList.itemCount
	local nextIdx = curIdx

	if itemCount > 0 and curIdx then
		if delta > 0 then
			nextIdx = math.max(curIdx - 1, 0)
		else
			nextIdx = math.min(curIdx + 1, itemCount - 1)
		end

		if nextIdx ~= curIdx then
			self.view.listUList:SelectItem(nextIdx)
		end
	end

	return itemCount > 1
end

function InteractSecondCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function InteractSecondCtrl:getBtnHierarchyName(interactUnit, styleId)
	local btnHierarchyName = "UI_Node_Interaction_Second"
	local ent = interactUnit:getEntity()

	if ent and ent.staticId then
		btnHierarchyName = string.format("%s_%s", btnHierarchyName, ent.staticId)
	end

	if styleId ~= nil and styleId > -1 then
		btnHierarchyName = string.format("%s_%s", btnHierarchyName, styleId)
	end

	return btnHierarchyName
end

return InteractSecondCtrl
