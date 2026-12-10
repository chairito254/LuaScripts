-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Interact\\InteractCtrl.lua

local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local UICtrl = require("Guis.UICtrl")
local InteractUIComponent = require("Guis.Panels.Interact.Component.InteractUIComponent")
local InteractClassicUIComponent = require("Guis.Panels.Interact.Component.InteractClassicUIComponent")
local InteractHomeFacilityPetComponent = require("Guis.Panels.Interact.Component.InteractHomeFacilityPetComponent")
local InteractCtrl = Class.LightClass("InteractCtrl", UICtrl)
local Utils = require("Common.Utils.Utils")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local TimerManager = require("Core.Timer.TimerManager")
local LuaUIUtils = require("Utils.LuaUIUtils")
local InteractionConst = require("Common.Const.InteractionConst")
local AbilityConst = require("Common.Const.AbilityConst")
local Const = require("Common.Const.Const")
local ClientCaptureUtils = require("Utils.ClientCaptureUtils")
local SysConfigData = require("Data.sys_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PuppetData = require("Data.puppet_data")
local HotkeyConst = require("Const.HotkeyConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro

InteractCtrl.messages = {
	[MessageName.UPDATE_INTERACT_VIEW] = {
		"onInteractChange",
		true
	},
	[MessageName.UPDATE_QUICK_CAPTURE_STATE] = {
		"onQuickCaptureChange",
		false
	},
	[MessageName.CONTROLLER_SWITCH_UPDATE] = {
		"onControllerSwitchUpdate",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChange",
		true
	},
	[MessageName.UPDATE_INTERACT_VISIBLE] = {
		"refreshUIVisible",
		true
	},
	[MessageName.SPECIAL_ABILITY_TRIGGERED] = {
		"doSpecialAbility",
		true
	},
	[MessageName.UPDATE_INTERACT_MODE] = {
		"onInteractModeChange",
		true
	},
	[MessageName.TIMESCALE_CHANGE] = {
		"onTimescaleChange",
		true
	},
	[MessageName.HOMELAND_FACILITY_ALLOCATE_CHANGED] = {
		"onFacilityAllocateChanged",
		true
	},
	[MessageName.SPACE_FOLLOW_UPDATE] = {
		"refreshSwitchCtrlBtnVisible",
		true
	}
}

function InteractCtrl:ctor()
	UICtrl.ctor(self)

	self.photoInteractingSandbox = {}
end

function InteractCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.interactNew = InteractUIComponent.new(self, nil, {
		needLoadRes = true
	})
	self.interactClassic = InteractClassicUIComponent.new(self, nil, {
		needLoadRes = true
	})
	self.interactHomeFacilityPet = InteractHomeFacilityPetComponent.new(self, nil, {
		needLoadRes = true
	})
	self.breakPuppetMap = {}
	self.curInteractInfo = {}
	self.curSwitchCtrlInfo = {}
	self.visibleInfo = {}
	self.quickCaptureTimer = nil
	self.extraControllerSwitchActive = true
	self.controllerSwitchActive = false
	self.quickCaptureVisible = false
	self.panelLoading = false
	self.captureLoading = false
	self.panelLoadVersion = 0
	self.captureLoadVersion = 0

	self:refreshInteractMode()
	self:onInteractChange()

	if self._pendingQuickCaptureInfo then
		self:onQuickCaptureChange(self._pendingQuickCaptureInfo)

		self._pendingQuickCaptureInfo = nil
	end
end

function InteractCtrl:refreshInteractMode()
	if self.interact then
		self.interact:releaseView()
	end

	if pg.game.interaction.isClassic then
		self.interact = self.interactClassic
	else
		self.interact = self.interactNew
	end

	if self.view.interactionNewUWidget then
		self.view.equipmentWidget:SetActive(false)
		self.interact:findObjects()
		self.interact:initView()
	end

	self:refreshCameraZoomInput()
end

function InteractCtrl:onInteractModeChange()
	self:refreshInteractMode()
	self:refreshPanelContent()
end

function InteractCtrl:onVisibleChange(visible)
	self:refreshCameraZoomInput()

	if not self.interact then
		return
	end

	if visible then
		self:refreshPanelContent()
		self:refreshCaptureContent()
	elseif self:checkUIOpen() then
		self:releasePanelContent()
		self:releaseCaptureContent()
	end
end

function InteractCtrl:refreshPanelContent(info)
	if not self.interact or not self:checkUIVisible() then
		return
	end

	local interactData = self.interact:getCurrentInteractInfo()
	local petData = self.interactHomeFacilityPet:getCurrentPetList()
	local hasEquipment = self.interact == self.interactClassic and self.interactClassic:getEquipmentName() ~= nil
	local needed = not self.quickCaptureVisible and (#interactData > 0 or #petData > 0 or hasEquipment or self.controllerSwitchActive and self.extraControllerSwitchActive)

	if not needed then
		self:releasePanelContent()

		return
	end

	local view = self.view

	if view.interactionNewUWidget then
		self.interact:onInteractChange(info, interactData)
		self.interactHomeFacilityPet:refreshPetList(petData)

		if self.switchData then
			view:showSwitchCtrl(self.switchData)
		end

		view.petSwitchCtrlInteractBtn:SetActiveFastest(self.controllerSwitchActive and self.extraControllerSwitchActive, true)
		self:refreshCurInteractInfo()

		return
	end

	if self.panelLoading then
		return
	end

	self.panelLoading = true
	self.panelLoadVersion = self.panelLoadVersion + 1

	local version = self.panelLoadVersion

	view.interactionUContainer:SetActive(true)
	view.interactionUContainer:LoadDefaultUrlManually(function(content)
		if self.view ~= view or self.panelLoadVersion ~= version then
			return
		end

		if not content then
			self:releasePanelContent()
			error("UI_Pb_Interaction failed to load $UI_Node_Interaction_Panel.prefab")
		end

		self.panelLoading = false

		view:bindPanelContent(content)

		view.petSwitchCtrlInteractBtn.luaPress = CallbackHandler(self, "doSpecialAbility")

		self.interact:findObjects()
		self.interact:initView()
		self.interactHomeFacilityPet:findObjects()
		self.interactHomeFacilityPet:initView()
		self:refreshPanelContent()
	end)
end

function InteractCtrl:releasePanelContent()
	if not self.panelLoading and not self.view.interactionNewUWidget and not self.view.interactionUContainer.content then
		return
	end

	self.panelLoadVersion = self.panelLoadVersion + 1
	self.panelLoading = false

	self.interactNew:releaseView()
	self.interactClassic:releaseView()
	self.interactHomeFacilityPet:releaseView()
	self.view:releasePanelContent()
	self:refreshCurInteractInfo()
	self.interactNew:onEmptyInteraction()
end

function InteractCtrl:releaseCaptureContent()
	self.captureLoadVersion = self.captureLoadVersion + 1
	self.captureLoading = false

	if self.quickCaptureTimer then
		self:killTimer(self.quickCaptureTimer)

		self.quickCaptureTimer = nil
	end

	self.quickCaptureBtn = nil

	self.view:releaseCaptureContent()
end

function InteractCtrl:refreshCameraZoomInput()
	return
end

function InteractCtrl:onDestroy()
	self.panelLoadVersion = (self.panelLoadVersion or 0) + 1
	self.captureLoadVersion = (self.captureLoadVersion or 0) + 1

	if self.panelLoading then
		self.view.interactionUContainer:DestroyContent()

		self.panelLoading = false
	end

	if self.captureLoading then
		self.view.panelCaptureUContainer:DestroyContent()

		self.captureLoading = false
	end

	if self.quickCaptureTimer then
		self:killTimer(self.quickCaptureTimer)

		self.quickCaptureTimer = nil
	end

	if self.view.quickProgress then
		self.view.quickProgress:KillProcessAnim()
	end

	self.view:unbindContent()

	self.quickCaptureBtn = nil

	UICtrl.onDestroy(self)

	self.interact = nil
	self.interactHomeFacilityPet = nil
end

function InteractCtrl:shouldPassGamepadDPadToHomeMenu()
	local hud = pg.global.ui.hudV2
	local homeFunc = hud and hud.MD and hud.MD.homeFunc

	return homeFunc ~= nil and homeFunc:isGamepadHomeCaptureActive()
end

function InteractCtrl:addListener()
	local scrollBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "interactScroll")

	scrollBinding.actionPath = "Hud/InteractScroll"
	scrollBinding.isVirtual = true

	function scrollBinding.luaTrigger(inputInfo)
		if self:shouldPassGamepadDPadToHomeMenu() then
			return true
		end

		if inputInfo.phase == "Performed" then
			local deltaZoom = inputInfo.valueVec2.y

			if self:triggerOnMouseScroll(deltaZoom) then
				return false
			end
		end

		return true
	end

	local gamepadMoveUpBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "padMoveUp")

	gamepadMoveUpBinding.isVirtual = true
	gamepadMoveUpBinding.actionPath = "Hud/DPadMoveUp"

	function gamepadMoveUpBinding.luaTrigger(inputInfo)
		if self:shouldPassGamepadDPadToHomeMenu() then
			return true
		end

		if inputInfo.phase == "Performed" and self:triggerOnGamepadSwitchUp() then
			return false
		end

		return true
	end

	local gamepadMoveDownBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.gameObject, "padMoveDown")

	gamepadMoveDownBinding.isVirtual = true
	gamepadMoveDownBinding.actionPath = "Hud/DPadMoveDown"

	function gamepadMoveDownBinding.luaTrigger(inputInfo)
		if self:shouldPassGamepadDPadToHomeMenu() then
			return true
		end

		if inputInfo.phase == "Performed" and self:triggerOnGamepadSwitchDown() then
			return false
		end

		return true
	end
end

function InteractCtrl:doSpecialAbility()
	if self.model.abilityIndex and self.model.switchGlobalId then
		pg.pawn.eModel:TryAutoSwitch(Const.COMPONENT_INDEX_CHARACETER_CONTROLLER, self.model.abilityIndex, self.model.switchGlobalId, true)
	else
		pg.game.controller:onHandleSpecialAbility(true)
	end
end

function InteractCtrl:onShow()
	return
end

function InteractCtrl:getWhiteList()
	local whiteList = {}

	whiteList[UIConst.UI_ID_VEHICLE_INTERATION_PANEL] = true
	whiteList[UIConst.UI_ID_MOBILE_VEHICLE_INTERATION_PANEL] = true

	return whiteList
end

function InteractCtrl:onCatchModeChange()
	self:refreshCaptureContent()
	self:refreshUIVisible()
end

function InteractCtrl:setInteractVisible(key, visible)
	if not self.interact then
		return
	end

	if visible then
		self.visibleInfo[key] = nil
	else
		self.visibleInfo[key] = false
	end

	self:refreshUIVisible()
end

function InteractCtrl:getUIVisible()
	local visible = UICtrl.getUIVisible(self)

	if not visible then
		return false
	end

	for key, _ in pairs(self.visibleInfo) do
		if key == ClientConst.InteractVisibleKey.GamepadSkillModifier then
			if pg.game.input:isUsingGamepad() then
				return false
			end
		else
			return false
		end
	end

	local me = pg.me

	if me and me:INTERACT_ST() then
		return false
	end

	return true
end

function InteractCtrl:onInteractChange(info)
	self:refreshUIVisible()
	self:refreshPanelContent(info)

	local currentInteractList = pg.game.interaction.currentInteractList

	if #currentInteractList == 0 then
		pg.global.ui.interactSecond:close()
	end
end

function InteractCtrl:triggerOnMouseScroll(delta)
	if self.interact and self.interact.interactList and self.interact:onMouseScroll(delta) then
		return true
	end

	return false
end

function InteractCtrl:triggerOnGamepadSwitchUp()
	if self.interact and self.interact.interactList and self.interact:onGamepadSwitch(-1) then
		return true
	end

	return false
end

function InteractCtrl:triggerOnGamepadSwitchDown()
	if self.interact and self.interact.interactList and self.interact:onGamepadSwitch(1) then
		return true
	end

	return false
end

function InteractCtrl:setControllerSwitchActive(active)
	self.controllerSwitchActive = active

	self:refreshPanelContent()
end

function InteractCtrl:onControllerSwitchUpdate(info)
	local show = info.show

	pg.game.interaction:setCanClimbHereState(show and info.abilityIndex == AbilityConst.SPECIFIC_ABILITY_INDEX_CLIMB)

	show = (not pg.global.ui.uiMgr:CheckIsMobileInteract() or info.abilityIndex ~= AbilityConst.SPECIFIC_ABILITY_INDEX_GLIDE or false) and show

	if show then
		self.model:setSwitchCtrlInfo(info)

		self.switchData = self.model:getSwitchCtrlBtnStyle()

		self:setControllerSwitchActive(true)
	else
		self.model:setSwitchCtrlInfo({})
		self:setControllerSwitchActive(false)
	end

	self:refreshCurSwitchInfo()
end

function InteractCtrl:refreshSwitchCtrlBtnVisible()
	self.extraControllerSwitchActive = true

	if pg.me and pg.me.followState == Const.SpaceFollowMemberState.Attach then
		self.extraControllerSwitchActive = false
	end

	self:refreshPanelContent()
end

function InteractCtrl:onSelectItemChange()
	self:refreshCurInteractInfo()
end

function InteractCtrl:refreshCurInteractInfo()
	self.curInteractInfo = self:innerGetCurInteractInfo()

	facade:SendMessageCommand(MessageName.INTERACT_ITEM_CHANGE, {})
end

function InteractCtrl:getCurInteractInfo()
	return self.curInteractInfo
end

function InteractCtrl:checkHasMultiInteract()
	return self.interact and self.interact.interactList ~= nil and self.interact.interactList.itemCount > 1
end

function InteractCtrl:innerGetCurInteractInfo()
	local interactItem = self:getSelectItem()

	if not Utils.tableIsEmptyOrNil(interactItem) then
		return interactItem
	end

	return nil
end

function InteractCtrl:getSelectItem()
	return self.interact and self.interact:getCurInteractItem()
end

function InteractCtrl:refreshCurSwitchInfo()
	self.curSwitchCtrlInfo = self:innerGetCurSwitchInfo()

	facade:SendMessageCommand(MessageName.SWITCH_ITEM_CHANGE, {})
end

function InteractCtrl:innerGetCurSwitchInfo()
	if self.controllerSwitchActive then
		return self.switchData
	end

	return nil
end

function InteractCtrl:getCurSwitchInfo()
	return self.curSwitchCtrlInfo
end

function InteractCtrl:onInputDeviceChange()
	self:refreshUIVisible()
	self:refreshPanelContent()
end

function InteractCtrl:refreshInteractionData()
	return
end

function InteractCtrl:enterTriggerPhotoIdentifyInteract(sandboxId)
	if self.photoInteractingSandbox[sandboxId] then
		return
	end

	self.photoInteractingSandbox[sandboxId] = true

	facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
		dist = 0,
		interactionType = InteractionConst.INTERACTION_TYPE_QUICK_PHOTO,
		actionPrototypeId = InteractionConst.STYLE_CONST.PHOTO_IDENTIFY,
		interactFunc = function()
			local photo = pg.global.ui.photo

			photo:open({
				photoMode = photo.ModeType.PHOTO_IDENTIFY
			})
		end
	})
end

function InteractCtrl:onQuickCaptureChange(info)
	if not self.view then
		self._pendingQuickCaptureInfo = info

		return
	end

	self.quickCaptureVisible = info.visible == true

	self.view.widget:TryChangePage("InteractionMode", self.quickCaptureVisible and "QuickCatch" or "Normal")
	self:refreshPanelContent()
	self:refreshCaptureContent()
end

function InteractCtrl:refreshCaptureContent()
	if not self.interact or not self:checkUIVisible() then
		return
	end

	local needed = self.quickCaptureVisible and pg.game.interaction.quickCaptureEntId ~= nil and (not pg.me or not pg.me:isInCatchMode())

	if not needed then
		if self.captureLoading or self.quickCaptureBtn or self.view.panelCaptureUContainer.content then
			self:releaseCaptureContent()
		end

		return
	end

	if self.quickCaptureBtn then
		local quickCaptureUnit = pg.game.interaction.quickCaptureUnit
		local quickCaptureData = quickCaptureUnit and quickCaptureUnit:getInteractBtnStyle()

		if not quickCaptureData or not quickCaptureData[1] then
			self:releaseCaptureContent()

			return
		end

		self:setupQuickCatchBtn(self.quickCaptureBtn, quickCaptureData[1])
		self.quickCaptureBtn:SetActiveFastest(true)

		if not self.quickCaptureTimer then
			self.quickCaptureTimer = self:startTimer(CallbackHandler(self, "refreshQuickCaptureData"), 0.2, true)
		end

		return
	end

	if self.captureLoading then
		return
	end

	local view = self.view

	self.captureLoading = true
	self.captureLoadVersion = self.captureLoadVersion + 1

	local version = self.captureLoadVersion

	view.panelCaptureUContainer:SetActive(true)
	view.panelCaptureUContainer:LoadDefaultUrlManually(function(content)
		if self.view ~= view or self.captureLoadVersion ~= version then
			return
		end

		self.captureLoading = false

		if not content then
			self:releaseCaptureContent()
			error("UI_Pb_Interaction failed to load $UI_Node_Interaction_CapturePanel.prefab")
		end

		view:bindCaptureContent(content)

		self.quickCaptureBtn = view.catchUButton
		self.quickCaptureBtn.luaClick = CallbackHandler(self, "onQuickCaptureClick")

		self:refreshCaptureContent()
	end)
end

function InteractCtrl:onQuickCaptureClick()
	local quickCaptureData = pg.game.interaction.quickCaptureUnit:getInteractBtnStyle()

	if quickCaptureData then
		pg.game.interaction.quickCaptureUnit:tryInteractive()
	end
end

function InteractCtrl:refreshQuickCaptureData()
	local btnStyle = pg.game.interaction.quickCaptureUnit:getInteractBtnStyle()

	if btnStyle and btnStyle[1] then
		local data = btnStyle[1]
		local colorState = ClientCaptureUtils.getColorPageByRate(data.rate or 0)

		colorState = colorState == 5 and 1 or colorState

		self.quickCaptureBtn:TryChangePage("SuccessRate", colorState)
		ClientTextUtils.setText(self.view.quickTxtName, pg.getLocalizationText(data.actionName))
		ClientTextUtils.setText(self.view.quickEmptyTxtName, pg.getLocalizationText(data.actionName))

		self.view.quickItemIcon.url = pg.game.interaction.quickCaptureUnit:getIcon()

		self.quickCaptureBtn:TryChangePage("BallState", data.ballState or 0)
		ClientTextUtils.setText(self.view.quickTxtRate, LuaUIUtils.formatCatchRate(data.rate or 0) .. "%")
	end
end

function InteractCtrl:leaveTriggerPhotoIdentifyInteract(sandboxId)
	if not self.photoInteractingSandbox[sandboxId] then
		return
	end

	self.photoInteractingSandbox[sandboxId] = nil

	for k, v in pairs(self.photoInteractingSandbox) do
		return
	end

	facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
		interactionType = InteractionConst.INTERACTION_TYPE_QUICK_PHOTO
	})
end

function InteractCtrl:setupQuickCatchBtn(button, data)
	button.enableInputActon = true

	local colorState = ClientCaptureUtils.getColorPageByRate(data.rate or 0)

	colorState = colorState == 5 and 1 or colorState

	button:TryChangePage("SuccessRate", colorState)
	ClientTextUtils.setText(self.view.quickTxtName, pg.getLocalizationText(data.actionName))
	ClientTextUtils.setText(self.view.quickEmptyTxtName, pg.getLocalizationText(data.actionName))

	self.view.quickItemIcon.url = pg.game.interaction.quickCaptureUnit:getIcon()

	button:TryChangePage("BallState", data.ballState or 0)

	local rate = data.rate or 0

	ClientTextUtils.setText(self.view.quickTxtRate, LuaUIUtils.formatCatchRate(rate) .. "%")

	local duration
	local ent = data.entity
	local totalTime

	if not ent then
		duration = 0
	elseif ent:isDead() then
		duration = SysConfigData.deadCatchTimeTolerance or 1
	else
		local bpInfo = Utils.getEntityBreakInfo(data.entity)
		local puppetData = PuppetData[ent.templateId]

		totalTime = puppetData and puppetData.battleBreakTime or nil
		duration = bpInfo.breakEndTime - pg.me:getGameTime()
	end

	self.view.quickProgress.maxValue = 100

	local curValue

	if totalTime and duration <= totalTime then
		curValue = duration / totalTime * 100
	else
		curValue = 100
	end

	self.view.quickProgress.value = curValue

	self.view.quickProgress:ProgressToValue(0, nil, duration, 0, CS.DG.Tweening.Ease.__CastFrom(1))

	data.selected = true

	if data.selected then
		button.enableInputActon = true
		button.interactable = true
		button.visualInteractable = true
	else
		button.enableInputActon = false
	end

	local bind = button.transform:GetComponent("KeyBindingPro")

	bind.isVirtual = true

	function bind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			button:OnClickSimulate()
		end
	end
end

function InteractCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function InteractCtrl:onTimescaleChange(timeScale)
	if not self.view.quickProgress then
		return
	end

	local _, curPage = self.view.widget:TryGetCurrentPage("InteractionMode")

	if curPage == 1 then
		if timeScale < 1 then
			local target = self.view.quickProgress.value

			self.view.quickProgress:ProgressToValue(target, nil, 0.1, 0, CS.DG.Tweening.Ease.__CastFrom(1))
		else
			local quickCaptureData = pg.game.interaction.quickCaptureUnit:getInteractBtnStyle()
			local data = quickCaptureData[1]
			local duration
			local ent = data.entity
			local totalTime

			if not ent then
				duration = 0
			elseif ent:isDead() then
				duration = SysConfigData.deadCatchTimeTolerance or 1
			else
				local bpInfo = Utils.getEntityBreakInfo(data.entity)
				local puppetData = PuppetData[ent.templateId]

				totalTime = puppetData and puppetData.battleBreakTime or nil
				duration = bpInfo.breakEndTime - pg.me:getGameTime()
			end

			self.view.quickProgress:ProgressToValue(0, nil, duration, 0, CS.DG.Tweening.Ease.__CastFrom(1))
		end
	end
end

function InteractCtrl:onFacilityAllocateChanged()
	self:refreshPanelContent()
end

return InteractCtrl
