-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioEdit\\Component\\StudioPlacePetUIComponent.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local StudioPlacePetUIComponent = Class.LightClass("StudioPlacePetUIComponent", UIComponent)
local AddressDataConst = require("Const.AddressDataConst")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local PetData = require("Data.pet_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local EModelUtils = require("Entities.Utils.EModelUtils")
local HotkeyConst = require("Const.HotkeyConst")
local Time = require("Core.Common.Time")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local GAMEPAD_MOVE_SPEED = 800
local GAMEPAD_ROTATE_SPEED = 120
local GAMEPAD_STEP_REPEAT_INTERVAL = 0.1
local GAMEPAD_STICK_DEADZONE = 0.15
local SELECTED_CONTENT_VISIBLE_DURATION = 3
local DEFAULT_SELECTION_RADIUS = 0.4
local MIN_ORNAMENT_SELECTION_SIZE = 0.1
local EDIT_MODE = {
	Move = 1,
	Scale = 4,
	Rotation = 3,
	Height = 2
}

StudioPlacePetUIComponent.DEFAULT_BODY_HEIGHT = 2

function StudioPlacePetUIComponent:onCtor()
	self.curSelectedEntity = nil
	self.rotationMap = {}
	self.quaternion = Quaternion.Euler(0, 0, 0)
	self.isDragging = false
	self.selectionColliderEntities = {}
	self.gamepadStick = Vector2(0, 0)
	self.gamepadSwitchDir = 0
	self.gamepadRotateLeftHeld = false
	self.gamepadRotateRightHeld = false
	self.gamepadRotateDir = 0
	self.gamepadVirtualCursor = nil
	self.gamepadMoved = false
	self.gamepadRotated = false
	self.editMode = EDIT_MODE.Move
	self.gamepadLTDown = false
	self.gamepadHeightUpHeld = false
	self.gamepadHeightDownHeld = false
	self.gamepadHeightRepeatTimer = 0
	self.gamepadScaleRepeatTimer = 0
end

function StudioPlacePetUIComponent:initView()
	self:ensureUI()
end

function StudioPlacePetUIComponent:ensureUI()
	if self.resObj or self.loadingUI then
		return
	end

	local root = self.ctrl.getPlacePetUIRoot and self.ctrl:getPlacePetUIRoot()

	if IsNil(root) then
		return
	end

	self.loadingUI = true
	self.taskId = self.view:addPrefabWithPathAsync(root, AddressDataConst.STUDIO_PLACE_ENTITY_PREFAB, function(obj)
		self.loadingUI = false

		if IsNil(obj) or IsNil(obj.gameObject) then
			return
		end

		self.resObj = obj.gameObject
		self.resObjRef = self.resObj:GetComponent("ObjectReference")
		self.btnWorldPet = self.resObjRef:GetRefValue("btnWorldPet")
		self.btnWorldPet.enableNavItem = true
		self.selectedPetUIFollowTrans = self.resObjRef:GetRefValue("selectedPetUIFollowTrans")
		self.objectEditRoot = self.resObjRef:GetRefValue("objectEditRoot")
		self.selectedPetUContainer = self.resObjRef:GetRefValue("selectedPetUContainer")

		local dragAreaUWidget = self.resObjRef:GetRefValue("dragAreaUWidget")

		dragAreaUWidget:SetActive(false)

		local objectReference = self.btnWorldPet:GetComponent("ObjectReference")

		self.btnUpDown = objectReference:GetRefValue("btnUpDown")
		self.btnMove = objectReference:GetRefValue("btnMove")
		self.btnRotate = objectReference:GetRefValue("btnRotate")
		self.btnScalingCheckUButton = objectReference:GetRefValue("btnScalingCheckUButton")
		self.btnRecycleUButton = objectReference:GetRefValue("btnRecycleUButton")
		self.sliderUButton = objectReference:GetRefValue("sliderUButton")

		local sliderObjectReference = objectReference:GetRefValue("sliderObjectReference")

		self.sliderUSlider = sliderObjectReference:GetRefValue("sliderUSlider")
		self.txtValueUSDFText = sliderObjectReference:GetRefValue("txtValueUSDFText")

		local btnLUButton = sliderObjectReference:GetRefValue("btnLUButton")
		local btnRUButton = sliderObjectReference:GetRefValue("btnRUButton")

		function self.sliderUSlider.luaValueChanged(value)
			self:onAdjustValueChanged(value)
		end

		function btnLUButton.luaClick()
			self:adjustValueByStep(-1)
		end

		function btnRUButton.luaClick()
			self:adjustValueByStep(1)
		end

		function self.btnMove.luaClick()
			self:setEditMode(EDIT_MODE.Move)
		end

		function self.btnUpDown.luaClick()
			self:setEditMode(EDIT_MODE.Height)
		end

		function self.btnRotate.luaClick()
			self:setEditMode(EDIT_MODE.Rotation)
		end

		function self.btnScalingCheckUButton.luaClick()
			self:setEditMode(EDIT_MODE.Scale)
		end

		function self.btnRecycleUButton.luaClick()
			self.ctrl:onClickRecycleOrnament()
		end

		function self.btnMove.luaBeginDrag(screenPos)
			self:setEditMode(EDIT_MODE.Move)
			self:onDragStart(screenPos)
		end

		function self.btnMove.luaDrag(screenPos)
			self:onDragUpdate(screenPos)
		end

		function self.btnMove.luaEndDrag(screenPos)
			self:onDragEnd(screenPos)
		end

		function self.btnUpDown.luaBeginDrag(screenPos)
			self:onHeightDragStart(screenPos)
		end

		function self.btnUpDown.luaDrag(screenPos)
			self:onHeightDragUpdate(screenPos)
		end

		function self.btnUpDown.luaEndDrag()
			self:onHeightDragEnd()
		end

		self:initGamepad()
		self:initOrnamentEditingModalHotkeys()
		self:refreshAdjustSlider()
		self:updateUIAttach()
		self:restartSelectedContentHideTimer()
		self:setOrnamentEditingModalActive(self.ctrl:isOrnamentEditing())
	end)
end

function StudioPlacePetUIComponent:setEditMode(mode)
	self:resetGamepadInput(true)

	if self.ctrl.flushPendingHistoryStep then
		self.ctrl:flushPendingHistoryStep()
	end

	self.editMode = mode

	self:refreshAdjustSlider()
end

function StudioPlacePetUIComponent:refreshAdjustSlider()
	if not self.resObj then
		return
	end

	local mode = self.editMode

	self.btnMove.isSelected = mode == EDIT_MODE.Move
	self.btnUpDown.isSelected = mode == EDIT_MODE.Height
	self.btnRotate.isSelected = mode == EDIT_MODE.Rotation
	self.btnScalingCheckUButton.isSelected = mode == EDIT_MODE.Scale

	self.sliderUButton:SetActive(mode ~= EDIT_MODE.Move)

	local entity = self.curSelectedEntity

	if not entity or not entity.eModel or mode == EDIT_MODE.Move then
		return
	end

	local minValue, maxValue, stepSize, value

	if mode == EDIT_MODE.Height then
		minValue, maxValue = PhotographyStudioUtils.ENTITY_HEIGHT_MIN, PhotographyStudioUtils.ENTITY_HEIGHT_MAX
		stepSize = PhotographyStudioUtils.ENTITY_HEIGHT_STEP

		local _, y = entity.eModel:GetPositionAgentLocalPosEx()

		value = y
	elseif mode == EDIT_MODE.Scale then
		minValue, maxValue = PhotographyStudioUtils.getStudioEntityScaleRange(entity)
		stepSize = PhotographyStudioUtils.ENTITY_SCALE_STEP
		value = PhotographyStudioUtils.getStudioEntityScale(entity)
	else
		minValue, maxValue, stepSize = 0, 360, 0

		local _, rotationY = entity.eModel:GetPositionAgentLocalEulerEx()

		value = rotationY % 360
		self.rotationMap[entity.id] = value
	end

	self.sliderUSlider:SetMinWithoutNotify(minValue)
	self.sliderUSlider:SetMaxWithoutNotify(maxValue)
	self.sliderUSlider:SetStepSizeWithoutNotify(stepSize)
	self.sliderUSlider:SetValueWithoutCallback(value)
	self:refreshAdjustValueText(value)
end

function StudioPlacePetUIComponent:refreshAdjustValueText(value)
	local text

	if self.editMode == EDIT_MODE.Rotation then
		text = string.format("%.0f°", value)
	elseif self.editMode == EDIT_MODE.Scale then
		text = string.format("×%.1f", value)
	else
		text = string.format("%.1f", value)
	end

	ClientTextUtils.setText(self.txtValueUSDFText, text)
end

function StudioPlacePetUIComponent:adjustValueByStep(direction)
	local step = self.editMode == EDIT_MODE.Rotation and 90 or self.sliderUSlider.stepSize

	self.sliderUSlider.value = math.clamp(self.sliderUSlider.value + direction * step, self.sliderUSlider.minValue, self.sliderUSlider.maxValue)
end

function StudioPlacePetUIComponent:onAdjustValueChanged(value)
	if self.editMode == EDIT_MODE.Height then
		self:onHeightChanged(value)
	elseif self.editMode == EDIT_MODE.Scale then
		local entity = self.curSelectedEntity

		if not entity or not entity.eModel then
			return
		end

		PhotographyStudioUtils.setStudioEntityScale(entity, value)
		self:updateUIAttach()
		self.ctrl:scheduleStudioHistoryStep("entity_scale", 0.2)
	elseif self.editMode == EDIT_MODE.Rotation then
		self:onRotate(value)
	end

	self:refreshAdjustValueText(value)
end

function StudioPlacePetUIComponent:onHeightChanged(value)
	local entity = self.curSelectedEntity

	if not entity or not entity.eModel then
		return
	end

	value = math.clamp(value, PhotographyStudioUtils.ENTITY_HEIGHT_MIN, PhotographyStudioUtils.ENTITY_HEIGHT_MAX)

	local x, _, z = entity.eModel:GetPositionAgentLocalPosEx()

	entity:setPositionAgentLocalPos(x, value, z)

	if not self.heightDragStartPos then
		self.ctrl:scheduleStudioHistoryStep("entity_height", 0.2)
	end
end

function StudioPlacePetUIComponent:adjustHeightByStep(direction)
	local entity = self.curSelectedEntity

	if not entity or not entity.eModel then
		return
	end

	local _, y = entity.eModel:GetPositionAgentLocalPosEx()

	self:onHeightChanged(y + direction * PhotographyStudioUtils.ENTITY_HEIGHT_STEP)

	if self.editMode == EDIT_MODE.Height then
		self:refreshAdjustSlider()
	end
end

function StudioPlacePetUIComponent:adjustScaleByStep(direction)
	local entity = self.curSelectedEntity

	if not entity or not entity.eModel then
		return
	end

	local value = PhotographyStudioUtils.getStudioEntityScale(entity) + direction * PhotographyStudioUtils.ENTITY_SCALE_STEP

	PhotographyStudioUtils.setStudioEntityScale(entity, value)
	self:updateUIAttach()
	self.ctrl:scheduleStudioHistoryStep("entity_scale", 0.2)

	if self.editMode == EDIT_MODE.Scale then
		self:refreshAdjustSlider()
	end
end

function StudioPlacePetUIComponent:getDragHeight(screenPos)
	local camera = self.ctrl:getStudioCamera()
	local root = self.ctrl:getStudioEntityRoot()

	if IsNil(camera) or IsNil(root) or not self.heightDragStartPos then
		return
	end

	local rayOrigin = camera:ScreenToWorldPoint(Vector3(screenPos.x, screenPos.y, 1))
	local rayPoint = camera:ScreenToWorldPoint(Vector3(screenPos.x, screenPos.y, 5))
	local axis = root.up
	local direction = Vector3.Normalize(rayPoint - rayOrigin)
	local diff = self.heightDragStartPos - rayOrigin
	local dot = Vector3.Dot(axis, direction)
	local denominator = 1 - dot * dot

	if denominator < 0.0001 then
		return
	end

	local distance = (dot * Vector3.Dot(direction, diff) - Vector3.Dot(axis, diff)) / denominator
	local localPos = root:InverseTransformPoint(self.heightDragStartPos + axis * distance)

	return localPos.y
end

function StudioPlacePetUIComponent:onHeightDragStart(screenPos)
	local entity = self.curSelectedEntity

	if not entity or not entity.eModel then
		return
	end

	self:setEditMode(EDIT_MODE.Height)

	local x, y, z = entity.eModel:GetPositionAgentPosEx()

	self.heightDragStartPos = Vector3(x, y, z)

	local height = self:getDragHeight(screenPos)

	if not height then
		self.heightDragStartPos = nil

		return
	end

	local _, localY = entity.eModel:GetPositionAgentLocalPosEx()

	self.heightDragOffset = height - localY
	self.isDragging = true
end

function StudioPlacePetUIComponent:onHeightDragUpdate(screenPos)
	if not self.heightDragStartPos then
		return
	end

	local height = self:getDragHeight(screenPos)

	if height then
		self:onHeightChanged(height - self.heightDragOffset)
		self:refreshAdjustSlider()
	end
end

function StudioPlacePetUIComponent:onHeightDragEnd()
	if not self.heightDragStartPos then
		return
	end

	self.heightDragStartPos = nil
	self.heightDragOffset = nil
	self.isDragging = false

	self.ctrl:recordStudioHistoryStep("entity_height")
end

function StudioPlacePetUIComponent:selectEntity(entity)
	if entity and self.ctrl.canOperateStudioEntity and not self.ctrl:canOperateStudioEntity(entity) then
		return
	end

	self:onHeightDragEnd()

	if self.ctrl.flushPendingHistoryStep then
		self.ctrl:flushPendingHistoryStep()
	end

	self:resetGamepadInput(true)

	self.curSelectedEntity = entity

	if entity then
		self:ensureUI()

		if entity.eModel then
			local _, rotationY = entity.eModel:GetPositionAgentLocalEulerEx()

			self.rotationMap[entity.id] = rotationY
		end
	end

	self:refreshAdjustSlider()
	self:updateUIAttach()
	self:restartSelectedContentHideTimer()
	self:refreshStudioEntityEditingState()
end

function StudioPlacePetUIComponent:stopSelectedContentHideTimer()
	if self.selectedContentHideTimer then
		self:killTimer(self.selectedContentHideTimer)

		self.selectedContentHideTimer = nil
	end
end

function StudioPlacePetUIComponent:restartSelectedContentHideTimer()
	self:stopSelectedContentHideTimer()

	if not self.curSelectedEntity or not self.resObj then
		return
	end

	if not self.selectedPetUContainer:CheckURLLoaded() then
		if self.selectedContentLoading then
			return
		end

		self.selectedContentLoading = true

		self.selectedPetUContainer:LoadDefaultUrlManually(function(content)
			self.selectedContentLoading = false

			if IsNil(content) or not self.curSelectedEntity or not self.resObj then
				return
			end

			self:restartSelectedContentHideTimer()
		end)

		return
	end

	local content = self.selectedPetUContainer.content

	content:SetActive(true)

	local timerId

	timerId = self:startTimer(function()
		if self.selectedContentHideTimer ~= timerId then
			return
		end

		self.selectedContentHideTimer = nil

		if self.curSelectedEntity then
			content:SetActive(false)
		end
	end, SELECTED_CONTENT_VISIBLE_DURATION)
	self.selectedContentHideTimer = timerId
end

function StudioPlacePetUIComponent:refreshHotspots()
	local entities = self.ctrl.getStudioSelectableEntities and self.ctrl:getStudioSelectableEntities()
	local alive = {}

	if entities then
		for _, entity in ipairs(entities) do
			if self.ctrl:isStudioEntityVisible(entity) and entity.eModel and entity.actorId then
				alive[entity.id] = true
				self.selectionColliderEntities[entity.id] = entity

				self:ensureSelectionCollider(entity)
			end
		end
	end

	for entityId, entity in pairs(self.selectionColliderEntities) do
		if not alive[entityId] then
			self:removeSelectionCollider(entity)

			self.selectionColliderEntities[entityId] = nil
		end
	end
end

function StudioPlacePetUIComponent:ensureSelectionCollider(entity)
	if not entity:hasEModelComponent(Const.COMPONENT_IDX_PHYSX) then
		return false
	end

	entity.eModel:SetTag(Const.COMPONENT_IDX_PHYSX, Const.TAG_ACTOR, entity.actorId, 0)

	if entity.studioOrnamentId then
		entity.studioSelectionEnabled = true

		if entity.eModel.isModelLoaded ~= true then
			return false
		end

		return entity:ensureStudioSelectionBox(MIN_ORNAMENT_SELECTION_SIZE)
	end

	local configData = entity.getConfigData and entity:getConfigData()
	local height = self:getBodyHeight(entity)
	local radius = configData and tonumber(configData.bodySize) or DEFAULT_SELECTION_RADIUS

	radius = math.min(radius, height * 0.5)

	entity.eModel:EnsureStudioSelectionCapsule(Const.COMPONENT_IDX_PHYSX, radius, height, Vector3(0, height * 0.5, 0))

	return true
end

function StudioPlacePetUIComponent:removeSelectionCollider(entity)
	if entity then
		entity.studioSelectionEnabled = false
	end

	if entity and entity.eModel and entity:hasEModelComponent(Const.COMPONENT_IDX_PHYSX) then
		entity.eModel:RemoveStudioSelectionCollider(Const.COMPONENT_IDX_PHYSX)
	end
end

function StudioPlacePetUIComponent:selectEntityAtScreenPosition(screenPosition)
	local camera = self.ctrl.getStudioCamera and self.ctrl:getStudioCamera()

	if IsNil(camera) then
		return false
	end

	local selectionLayerMask = bit.lshift(1, ClientConst.LayerDefine.LAYER_NO_COLLISION)
	local csEntity = pg.global.physicsMgr:GetRaycastEntityFromScreenPoint(camera, screenPosition, selectionLayerMask)

	if IsNil(csEntity) then
		return false
	end

	local entity = self.selectionColliderEntities[csEntity.id]

	if not entity then
		return false
	end

	if self.ctrl.canOperateStudioEntity and not self.ctrl:canOperateStudioEntity(entity) then
		return false
	end

	if self.ctrl.selectStudioEntity then
		self.ctrl:selectStudioEntity(entity)
	else
		self:selectEntity(entity)
	end

	local menu = self.ctrl.funcMenu

	if menu then
		menu:setPlacePetUIInFront(true)
	end

	return true
end

function StudioPlacePetUIComponent:getSelectedEntity()
	return self.curSelectedEntity
end

function StudioPlacePetUIComponent:refreshStudioEntityEditingState()
	local editing = self:isEntityEditing() == true
	local ornamentEditing = self.ctrl and self.ctrl.isOrnamentEditing and self.ctrl:isOrnamentEditing() or false

	pg.global.navMgr:SetConsoleBarState("StudioEntityEditing", editing)
	pg.global.navMgr:SetConsoleBarState("StudioOrnamentEditing", editing and ornamentEditing)
end

function StudioPlacePetUIComponent:isEntityEditing()
	local entity = self.curSelectedEntity

	if not entity then
		return false
	end

	if entity.studioOrnamentId then
		return self.ctrl.isOrnamentEditing and self.ctrl:isOrnamentEditing() or false
	end

	return true
end

function StudioPlacePetUIComponent:canGamepadEditEntity()
	if not pg.game.input:isUsingGamepad() or not self.ctrl.cameraControlEnabled then
		return false
	end

	local menu = self.ctrl.funcMenu

	if not menu or not menu:isMenuRaised() then
		return false
	end

	local entity = self.curSelectedEntity

	if not entity or not entity.eModel then
		return false
	end

	if self.ctrl.canOperateStudioEntity and not self.ctrl:canOperateStudioEntity(entity) then
		return false
	end

	if entity.studioOrnamentId then
		return menu.curSelectTab == menu.Funcs.Ornament and self.ctrl.isOrnamentEditing and self.ctrl:isOrnamentEditing()
	end

	if entity.isPet and entity:isPet() then
		return menu.curSelectTab == menu.Funcs.PetPose
	end

	return menu.curSelectTab == menu.Funcs.PlayerPose
end

function StudioPlacePetUIComponent:getSwitchEntityKind(entity)
	if not entity then
		return nil
	end

	if entity.studioOrnamentId then
		return "ornament"
	end

	if entity.isPet and entity:isPet() then
		return "pet"
	end

	return "player"
end

function StudioPlacePetUIComponent:selectNextGamepadEntity(direction)
	local entities = self.ctrl.getStudioSelectableEntities and self.ctrl:getStudioSelectableEntities()

	if not entities or #entities == 0 then
		return
	end

	local kind = self:getSwitchEntityKind(self.curSelectedEntity)

	if not kind then
		return
	end

	local candidates = {}

	for _, entity in ipairs(entities) do
		if self:getSwitchEntityKind(entity) == kind and self.ctrl:isStudioEntityVisible(entity) and (not self.ctrl.canOperateStudioEntity or self.ctrl:canOperateStudioEntity(entity)) and entity.eModel then
			local x, y, z = entity.eModel:GetPositionAgentPosEx()
			local screenPos = UIUtils.GetPositionScreenPoint(Vector3(x, y, z))

			candidates[#candidates + 1] = {
				entity = entity,
				screenX = screenPos.x
			}
		end
	end

	if #candidates <= 1 then
		return
	end

	table.sort(candidates, function(a, b)
		return a.screenX < b.screenX
	end)

	local currentIndex = 0

	for index, item in ipairs(candidates) do
		if item.entity == self.curSelectedEntity then
			currentIndex = index

			break
		end
	end

	if currentIndex == 0 then
		currentIndex = direction > 0 and 0 or 1
	end

	local nextIndex = (currentIndex - 1 + direction) % #candidates + 1
	local nextEntity = candidates[nextIndex].entity

	if nextEntity ~= self.curSelectedEntity then
		self.ctrl:selectStudioEntity(nextEntity)

		local menu = self.ctrl.funcMenu
		local ornament = menu and menu.getOrnamentComponent and menu:getOrnamentComponent()

		if ornament and ornament.setFocusedOrnamentEntityFromGamepad then
			ornament:setFocusedOrnamentEntityFromGamepad(nextEntity)
		end
	end
end

function StudioPlacePetUIComponent:initGamepad()
	if self.gamepadBindings then
		return
	end

	self.gamepadBindings = {}
	self.defaultGamepadBindings = {}
	self.ornamentGamepadBindings = {}

	local function bindEditingInput(root, nameSuffix, isOrnamentModal)
		local stateBindings = isOrnamentModal and self.ornamentGamepadBindings or self.defaultGamepadBindings
		local stickBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "StudioEntityRightStick" .. nameSuffix)

		stickBind.isVirtual = true
		stickBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickMove
		stickBind.enabled = not isOrnamentModal

		function stickBind.luaTrigger(inputInfo)
			if self.ctrl:isOrnamentEditing() ~= isOrnamentModal then
				return
			end

			if not self:canGamepadEditEntity() then
				self:resetGamepadInput(true)

				return
			end

			if inputInfo.phase == "Performed" then
				self.gamepadStick = Vector2(inputInfo.valueVec2.x, inputInfo.valueVec2.y)
			else
				self.gamepadStick = Vector2(0, 0)
			end
		end

		table.insert(self.gamepadBindings, stickBind)
		table.insert(stateBindings, stickBind)

		local switchBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "StudioEntityLeftStick" .. nameSuffix)

		switchBind.isVirtual = true
		switchBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftStickMove
		switchBind.enabled = not isOrnamentModal

		function switchBind.luaTrigger(inputInfo)
			if not self:canGamepadEditEntity() or not self.ctrl:isOrnamentEditing() then
				self.gamepadSwitchDir = 0

				return true
			end

			local x = inputInfo.phase == "Performed" and inputInfo.valueVec2.x or 0
			local direction = math.abs(x) > GAMEPAD_STICK_DEADZONE and (x > 0 and 1 or -1) or 0

			if direction ~= 0 and direction ~= self.gamepadSwitchDir then
				self:selectNextGamepadEntity(direction)
			end

			self.gamepadSwitchDir = direction

			return false
		end

		table.insert(self.gamepadBindings, switchBind)
		table.insert(stateBindings, switchBind)

		local rotateLeftBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "StudioEntityRotateLeft" .. nameSuffix)

		rotateLeftBind.isVirtual = true
		rotateLeftBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadLeft
		rotateLeftBind.enabled = not isOrnamentModal

		function rotateLeftBind.luaTrigger(inputInfo)
			if not self:canGamepadEditEntity() then
				self:resetGamepadInput(true)

				return true
			end

			self.gamepadRotateLeftHeld = inputInfo.phase == "Performed" and inputInfo.isPressed == true

			self:refreshGamepadRotateDir()

			return false
		end

		table.insert(self.gamepadBindings, rotateLeftBind)
		table.insert(stateBindings, rotateLeftBind)

		local rotateRightBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "StudioEntityRotateRight" .. nameSuffix)

		rotateRightBind.isVirtual = true
		rotateRightBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadRight
		rotateRightBind.enabled = not isOrnamentModal

		function rotateRightBind.luaTrigger(inputInfo)
			if not self:canGamepadEditEntity() then
				self:resetGamepadInput(true)

				return true
			end

			self.gamepadRotateRightHeld = inputInfo.phase == "Performed" and inputInfo.isPressed == true

			self:refreshGamepadRotateDir()

			return false
		end

		table.insert(self.gamepadBindings, rotateRightBind)
		table.insert(stateBindings, rotateRightBind)

		local ltBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "StudioEntityModifierLT" .. nameSuffix)

		ltBind.isVirtual = true
		ltBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftTrigger
		ltBind.enabled = not isOrnamentModal

		function ltBind.luaTrigger(inputInfo)
			if not self:canGamepadEditEntity() then
				self.gamepadLTDown = false

				return true
			end

			self.gamepadLTDown = inputInfo.phase == "Performed" and inputInfo.isPressed == true

			return false
		end

		table.insert(self.gamepadBindings, ltBind)
		table.insert(stateBindings, ltBind)

		local function bindHeightStep(actionPath, bindName, direction, heldField)
			local bind = KeyBindingPro.GetOrAddKeyBindingByName(root, bindName .. nameSuffix)

			bind.isVirtual = true
			bind.actionPath = actionPath
			bind.enabled = not isOrnamentModal

			function bind.luaTrigger(inputInfo)
				local held = inputInfo.phase == "Performed" and inputInfo.isPressed == true

				if not self:canGamepadEditEntity() or not self.gamepadLTDown then
					self[heldField] = false

					return true
				end

				local wasHeld = self[heldField]

				self[heldField] = held

				if held and not wasHeld then
					self:adjustHeightByStep(direction)

					self.gamepadHeightRepeatTimer = 0
				end

				return false
			end

			table.insert(self.gamepadBindings, bind)
			table.insert(stateBindings, bind)
		end

		bindHeightStep(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadUp, "StudioEntityHeightUp", 1, "gamepadHeightUpHeld")
		bindHeightStep(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadDPadDown, "StudioEntityHeightDown", -1, "gamepadHeightDownHeld")
	end

	bindEditingInput(self.ctrl.view.transform.gameObject, "", false)
	bindEditingInput(self.ctrl.view.transform.gameObject, "OrnamentModal", true)

	self.gamepadTickTimer = self:startTimer(function()
		self:gamepadTick()
	end, 0, true)
end

function StudioPlacePetUIComponent:initOrnamentEditingModalHotkeys()
	if self.ornamentEditingModalHotkeysBound then
		return
	end

	self.ornamentEditingModalHotkeysBound = true

	local root = self.ctrl.view.transform.gameObject

	self.ctrl:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadCancel, function()
		if not pg.game.input:isUsingGamepad() or not self.ctrl:isOrnamentEditing() then
			return true
		end

		self.ctrl:exitOrnamentEdit(true)

		return true
	end, root, "StudioOrnamentModalCancel")
end

function StudioPlacePetUIComponent:setOrnamentEditingModalActive(active)
	self.ornamentEditingModalActive = active == true

	self:resetGamepadInput(true)
	self:refreshStudioEntityEditingState()

	if self.ctrl.refreshEditingHotkeyState then
		self.ctrl:refreshEditingHotkeyState(self.ornamentEditingModalActive)
	end

	for _, binding in ipairs(self.defaultGamepadBindings or EMPTY_TABLE) do
		binding.enabled = not self.ornamentEditingModalActive
	end

	for _, binding in ipairs(self.ornamentGamepadBindings or EMPTY_TABLE) do
		binding.enabled = self.ornamentEditingModalActive
	end

	if IsNil(self.btnWorldPet) then
		return
	end

	if self.ornamentEditingModalActive then
		pg.global.navMgr:FocusItem(self.btnWorldPet)
	elseif self.btnWorldPet.isNavFocused then
		pg.global.navMgr:ClearFocus()
	end
end

function StudioPlacePetUIComponent:refreshGamepadRotateDir()
	self.gamepadRotateDir = (self.gamepadRotateLeftHeld and 1 or 0) - (self.gamepadRotateRightHeld and 1 or 0)

	if self.gamepadRotateDir == 0 then
		self:finishGamepadRotate()
	end
end

function StudioPlacePetUIComponent:finishGamepadMove()
	if self.gamepadMoved and self.ctrl.recordStudioHistoryStep then
		self.ctrl:recordStudioHistoryStep("entity_move")
	end

	self.gamepadMoved = false
end

function StudioPlacePetUIComponent:finishGamepadRotate()
	if self.gamepadRotated and self.ctrl.flushPendingHistoryStep then
		self.ctrl:flushPendingHistoryStep()
	end

	self.gamepadRotated = false
end

function StudioPlacePetUIComponent:resetGamepadInput(recordHistory)
	if recordHistory then
		self:finishGamepadMove()
		self:finishGamepadRotate()
	else
		self.gamepadMoved = false
		self.gamepadRotated = false
	end

	self.gamepadStick = Vector2(0, 0)
	self.gamepadSwitchDir = 0
	self.gamepadRotateLeftHeld = false
	self.gamepadRotateRightHeld = false
	self.gamepadRotateDir = 0
	self.gamepadLTDown = false
	self.gamepadHeightUpHeld = false
	self.gamepadHeightDownHeld = false
	self.gamepadHeightRepeatTimer = 0
	self.gamepadScaleRepeatTimer = 0
	self.gamepadVirtualCursor = nil
	self.gamepadPlaneY = nil
	self.gamepadLocalY = nil
end

function StudioPlacePetUIComponent:hasGamepadInput()
	return self.gamepadStick.x ~= 0 or self.gamepadStick.y ~= 0 or self.gamepadRotateLeftHeld or self.gamepadRotateRightHeld or self.gamepadLTDown or self.gamepadHeightUpHeld or self.gamepadHeightDownHeld or self.gamepadMoved or self.gamepadRotated or self.gamepadVirtualCursor ~= nil
end

function StudioPlacePetUIComponent:gamepadTick()
	if not self:canGamepadEditEntity() then
		if self:hasGamepadInput() then
			self:resetGamepadInput(true)
		end

		return
	end

	local entity = self.curSelectedEntity
	local deltaTime = Time.unscaledDeltaTime
	local stickX, stickY = self.gamepadStick.x, self.gamepadStick.y
	local moving = not self.gamepadLTDown and (math.abs(stickX) > GAMEPAD_STICK_DEADZONE or math.abs(stickY) > GAMEPAD_STICK_DEADZONE)

	if moving then
		if not self.gamepadVirtualCursor then
			local x, y, z = entity.eModel:GetPositionAgentPosEx()
			local screenPos = UIUtils.GetPositionScreenPoint(Vector3(x, y, z))

			self.gamepadVirtualCursor = Vector2(screenPos.x, screenPos.y)
			self.gamepadPlaneY = y

			local root = self.ctrl:getStudioEntityRoot()
			local localPos = root:InverseTransformPoint(Vector3(x, y, z))

			self.gamepadLocalY = localPos.y
		end

		local screenW, screenH = Screen.width, Screen.height
		local nextCursor = Vector2(math.max(0, math.min(screenW, self.gamepadVirtualCursor.x + stickX * GAMEPAD_MOVE_SPEED * deltaTime)), math.max(0, math.min(screenH, self.gamepadVirtualCursor.y + stickY * GAMEPAD_MOVE_SPEED * deltaTime)))
		local targetX, targetZ = self:getPlaneTargetLocal(nextCursor, self.gamepadPlaneY)

		if targetX then
			local radius = AppearanceVariableData.STUDIO_CHARACTER_ADJUST
			local distSq = targetX * targetX + targetZ * targetZ

			if distSq <= radius * radius then
				self.gamepadVirtualCursor = nextCursor

				if self:moveSelectedEntityToScreenPos(nextCursor, self.gamepadPlaneY, self.gamepadLocalY) then
					self.gamepadMoved = true
				end
			else
				local scale = radius / math.sqrt(distSq)

				entity:setPositionAgentLocalPos(targetX * scale, self.gamepadLocalY, targetZ * scale)

				self.gamepadMoved = true

				local x, y, z = entity.eModel:GetPositionAgentPosEx()
				local screenPos = UIUtils.GetPositionScreenPoint(Vector3(x, y, z))

				self.gamepadVirtualCursor = Vector2(math.max(0, math.min(screenW, screenPos.x)), math.max(0, math.min(screenH, screenPos.y)))
			end
		end
	else
		self:finishGamepadMove()

		self.gamepadVirtualCursor = nil
		self.gamepadPlaneY = nil
		self.gamepadLocalY = nil
	end

	if self.gamepadRotateDir ~= 0 then
		local value = (self.rotationMap[entity.id] or 0) + self.gamepadRotateDir * GAMEPAD_ROTATE_SPEED * deltaTime

		value = value % 360

		self:onRotate(value)

		self.gamepadRotated = true

		if self.resObj and self.editMode == EDIT_MODE.Rotation then
			self.sliderUSlider:SetValueWithoutCallback(value)
			self:refreshAdjustValueText(value)
		end
	end

	local heightDir = 0

	if self.gamepadLTDown then
		heightDir = (self.gamepadHeightUpHeld and 1 or 0) - (self.gamepadHeightDownHeld and 1 or 0)
	end

	if heightDir ~= 0 then
		self.gamepadHeightRepeatTimer = self.gamepadHeightRepeatTimer + deltaTime

		if self.gamepadHeightRepeatTimer >= GAMEPAD_STEP_REPEAT_INTERVAL then
			self.gamepadHeightRepeatTimer = self.gamepadHeightRepeatTimer - GAMEPAD_STEP_REPEAT_INTERVAL

			self:adjustHeightByStep(heightDir)
		end
	else
		self.gamepadHeightRepeatTimer = 0
	end

	local scaleDir = 0

	if self.gamepadLTDown then
		if stickY > GAMEPAD_STICK_DEADZONE then
			scaleDir = 1
		elseif stickY < -GAMEPAD_STICK_DEADZONE then
			scaleDir = -1
		end
	end

	if scaleDir ~= 0 then
		self.gamepadScaleRepeatTimer = self.gamepadScaleRepeatTimer + deltaTime

		if self.gamepadScaleRepeatTimer >= GAMEPAD_STEP_REPEAT_INTERVAL then
			self.gamepadScaleRepeatTimer = self.gamepadScaleRepeatTimer - GAMEPAD_STEP_REPEAT_INTERVAL

			self:adjustScaleByStep(scaleDir)
		end
	else
		self.gamepadScaleRepeatTimer = 0
	end
end

function StudioPlacePetUIComponent:updateUIAttach()
	if IsNil(self.resObj) then
		return
	end

	local entity = self.curSelectedEntity

	self.btnRecycleUButton:SetActive(entity ~= nil and entity.studioOrnamentId ~= nil)

	if not entity or not entity.eModel or not entity.actorId then
		self.resObj:SetActiveEx(false)

		return
	end

	if pg.game.input:isUsingGamepad() and entity.studioOrnamentId and self.ctrl.isOrnamentEditing and not self.ctrl:isOrnamentEditing() then
		self.resObj:SetActiveEx(false)

		return
	end

	self.resObj:SetActiveEx(true)
	self.objectEditRoot:AttachToTransByActorId(entity.actorId)
	self.selectedPetUIFollowTrans:AttachToTransByActorId(entity.actorId)
	self.selectedPetUIFollowTrans:SmoothHeightTo(self:getBodyHeight(entity) * PhotographyStudioUtils.getStudioEntityScale(entity), 0)
end

function StudioPlacePetUIComponent:refreshSelectedEntityUI()
	self:resetGamepadInput(true)
	self:refreshAdjustSlider()
	self:updateUIAttach()
	self:restartSelectedContentHideTimer()
	self:refreshStudioEntityEditingState()
end

function StudioPlacePetUIComponent:getBodyHeight(entity)
	if entity.isPet and entity:isPet() and entity.templateId then
		local petData = PetData[entity.templateId]

		if petData and petData.bodyHeight then
			return petData.bodyHeight
		end
	end

	return self.DEFAULT_BODY_HEIGHT
end

function StudioPlacePetUIComponent:onDragStart(screenPos)
	if not self.curSelectedEntity or not self.curSelectedEntity.eModel then
		return false
	end

	local menu = self.ctrl.funcMenu

	if menu then
		menu:setPlacePetUIInFront(true)
	end

	self:onHeightDragEnd()

	self.isDragging = true

	local x, y, z = self.curSelectedEntity.eModel:GetPositionAgentPosEx()

	self.dragPlaneY = y

	local root = self.ctrl.getStudioEntityRoot and self.ctrl:getStudioEntityRoot()

	if NotNil(root) then
		self.dragPlaneY = root.position.y

		local localStart = root:InverseTransformPoint(Vector3(x, y, z))

		self.dragLocalY = localStart.y
	end

	local unitScreen = UIUtils.GetPositionScreenPoint(Vector3(x, self.dragPlaneY, z))

	self.dragPositionDiff = screenPos - Vector2(unitScreen.x, unitScreen.y)

	return true
end

function StudioPlacePetUIComponent:onDragUpdate(screenPos)
	if not self.isDragging or not self.curSelectedEntity then
		return
	end

	local target = screenPos - self.dragPositionDiff
	local moved, clamped = self:moveSelectedEntityToScreenPos(target, self.dragPlaneY, self.dragLocalY)

	if not moved or clamped then
		local x, _, z = self.curSelectedEntity.eModel:GetPositionAgentPosEx()
		local unitScreen = UIUtils.GetPositionScreenPoint(Vector3(x, self.dragPlaneY, z))

		self.dragPositionDiff = screenPos - Vector2(unitScreen.x, unitScreen.y)
	end
end

function StudioPlacePetUIComponent:getPlaneTargetLocal(screenPos, planeY)
	local camera = self.ctrl.getStudioCamera and self.ctrl:getStudioCamera()
	local mode = self.ctrl.getStudioFreeCameraMode and self.ctrl:getStudioFreeCameraMode()
	local root = self.ctrl.getStudioEntityRoot and self.ctrl:getStudioEntityRoot()

	if IsNil(camera) or not mode or IsNil(root) then
		return nil
	end

	local valid, worldPos = mode:getPlanePos(camera, screenPos, planeY)

	if not valid then
		return nil
	end

	local localPos = root:InverseTransformPoint(Vector3(worldPos.x, planeY, worldPos.z))

	return localPos.x, localPos.z
end

function StudioPlacePetUIComponent:moveSelectedEntityToScreenPos(screenPos, planeY, localY)
	local camera = self.ctrl.getStudioCamera and self.ctrl:getStudioCamera()
	local mode = self.ctrl.getStudioFreeCameraMode and self.ctrl:getStudioFreeCameraMode()
	local root = self.ctrl.getStudioEntityRoot and self.ctrl:getStudioEntityRoot()

	if IsNil(camera) or not mode or IsNil(root) then
		return false
	end

	local valid, worldPos = mode:getPlanePos(camera, screenPos, planeY)

	if not valid then
		return false
	end

	local targetLocalPos = root:InverseTransformPoint(Vector3(worldPos.x, planeY, worldPos.z))
	local lx, lz = targetLocalPos.x, targetLocalPos.z
	local distSq = lx * lx + lz * lz
	local r = AppearanceVariableData.STUDIO_CHARACTER_ADJUST

	if distSq > r * r then
		local s = r / math.sqrt(distSq)

		lx, lz = lx * s, lz * s
	end

	self.curSelectedEntity:setPositionAgentLocalPos(lx, localY or targetLocalPos.y, lz)

	return true, distSq > r * r
end

function StudioPlacePetUIComponent:onDragEnd(_)
	self.dragPositionDiff = nil
	self.isDragging = false

	if self.ctrl and self.ctrl.recordStudioHistoryStep then
		self.ctrl:recordStudioHistoryStep("entity_move")
	end
end

function StudioPlacePetUIComponent:onRotate(value)
	if not self.curSelectedEntity then
		return
	end

	self.quaternion:SetEuler(0, value, 0)
	EModelUtils.setAgentRotation(self.curSelectedEntity, self.quaternion)

	self.rotationMap[self.curSelectedEntity.id] = value

	if self.ctrl and self.ctrl.scheduleStudioHistoryStep then
		self.ctrl:scheduleStudioHistoryStep("entity_rotate", 0.2)
	end
end

function StudioPlacePetUIComponent:showUI(show)
	if NotNil(self.resObj) then
		self.resObj:SetActiveEx(show)
	end
end

function StudioPlacePetUIComponent:onDestroy()
	self.heightDragStartPos = nil
	self.heightDragOffset = nil
	self.isDragging = false

	self:resetGamepadInput(false)
	self:stopSelectedContentHideTimer()

	if self.gamepadBindings then
		for _, binding in ipairs(self.gamepadBindings) do
			binding.luaTrigger = nil
		end

		self.gamepadBindings = nil
		self.defaultGamepadBindings = nil
		self.ornamentGamepadBindings = nil
	end

	if self.taskId then
		self.view:cancelUIAsyncTask(self.taskId)

		self.taskId = nil
	end

	if self.resObj and self.view:checkInstanceExists(self.resObj) then
		self.view:destroyInstance(self.resObj)
	end

	for entityId, entity in pairs(self.selectionColliderEntities) do
		self:removeSelectionCollider(entity)

		self.selectionColliderEntities[entityId] = nil
	end

	self.selectionColliderEntities = {}
	self.resObj = nil
	self.curSelectedEntity = nil
	self.rotationMap = {}

	self:refreshStudioEntityEditingState()
end

return StudioPlacePetUIComponent
