-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Photo\\Component\\PhotoFuncGazeComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local PhotoFuncGazeComponent = Class.LightClass("PhotoFuncGazeComponent", UIComponent)
local Const = require("Common.Const.Const")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Utils = require("Common.Utils.Utils")
local PetData = require("Data.pet_data")
local EModelUtils = require("Entities.Utils.EModelUtils")
local Time = require("Core.Common.Time")
local HotkeyConst = require("Const.HotkeyConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local GAMEPAD_MOVE_SPEED = 800
local GAMEPAD_STICK_DEADZONE = 0.15
local GAZE_DRAG_FOCUSED_STATE = "PhotoGazeDragFocused"
local BUTTON_CONTROLLER = "button"
local BUTTON_PRESSED_PAGE = 1
local BUTTON_FOCUS_PAGE = 3
local BUTTON_NORMAL_PAGE = 0
local TabType = {
	Pet = 2,
	Player = 1,
	Npc = 3
}
local GazeType = {
	Camera = 2,
	Normal = 1,
	Manual = 3
}
local TabList = {
	{
		name = "PHOTO_PLAYER_GAZE",
		tabType = TabType.Player
	},
	{
		name = "PHOTO_PET_GAZE",
		tabType = TabType.Pet
	},
	{
		name = "PHOTO_NPC_GAZE",
		tabType = TabType.Npc
	}
}
local TabListWithoutNpc = {
	TabList[1],
	TabList[2]
}
local GazeList = {
	{
		name = "PHOTO_NORMAL_GAZE",
		gazeType = GazeType.Normal
	},
	{
		name = "PHOTO_CAMERA_GAZE",
		gazeType = GazeType.Camera
	},
	{
		name = "PHOTO_MANUAL_GAZE",
		gazeType = GazeType.Manual
	}
}

function PhotoFuncGazeComponent:onCtor(info)
	if not info then
		return
	end

	self.preset = info.preset
	self.hideNpcGaze = info.hideNpcGaze == true
end

function PhotoFuncGazeComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.listFirstUList = self.objectReference:GetRefValue("listFirstUList")
	self.listCharacterUList = self.objectReference:GetRefValue("listCharacterUList")
	self.listPetUList = self.objectReference:GetRefValue("listPetUList")
	self.btnDragUButton = self.objectReference:GetRefValue("btnDragUButton")
	self.btnAllSelectedUButton = self.objectReference:GetRefValue("btnAllSelectedUButton")
	self.btnDragUButton.dragBounds = self.view.transform
end

function PhotoFuncGazeComponent:initView()
	self.musicianPerformanceBlocked = self.ctrl:isMusicianPhotoFunctionBlocked(self.ctrl.Funcs.Gaze)

	if self.musicianPerformanceBlocked then
		return
	end

	self:initGaze()
	self:initGamepad()
end

function PhotoFuncGazeComponent:onDestroy()
	if self.musicianPerformanceBlocked then
		UIComponent.onDestroy(self)

		return
	end

	self:setGamepadDragVisual(false)
	self:setDragFocusConsoleState(false)

	if self.focusDragButtonTimer then
		self:killTimer(self.focusDragButtonTimer)

		self.focusDragButtonTimer = nil
	end

	if self.gamepadTickTimer then
		self:killTimer(self.gamepadTickTimer)

		self.gamepadTickTimer = nil
	end

	local selfEntity = self.ctrl:getSelfEntity()

	if selfEntity then
		selfEntity:cancelLookAtRole(0.5)
	end

	local myCurPet = pg.me:getCurPetEntity()

	if myCurPet then
		self:petNormalGazeOnClick(myCurPet)
	end

	if not self.ctrl.getStudioUid then
		for id, gazeType in pairs(self.petGazeType) do
			if gazeType == GazeType.Camera then
				local pet = pg.getEntity(id)

				if pet and not pet.isDestroyed then
					self:petNormalGazeOnClick(pet)
				end
			end
		end
	end

	for _, entity in ipairs(self.npcEntities) do
		entity:cancelLookAtRole()
	end

	UIComponent.onDestroy(self)
end

function PhotoFuncGazeComponent:initGaze()
	self.curTabType = TabType.Player
	self.curPlayerGazeType = GazeType.Camera
	self.curNpcGazeType = GazeType.Camera
	self.petGazeType = {}
	self.petGazePos = {}
	self.petGazeScreenPos = {}
	self.petLookAtPos = {}
	self.mulPetGazePos = nil
	self.manualCount = 0
	self.manualPetId = 0
	self.petManualGazeApplyToken = {}
	self.playerGazePos = Vector3.New(self.btnDragUButton.transform.position.x, self.btnDragUButton.transform.position.y, self.btnDragUButton.transform.position.z)
	self.playerLookAtPos = nil
	self.npcGazePos = Vector3.New(self.playerGazePos.x, self.playerGazePos.y, self.playerGazePos.z)
	self.npcEntities = {}
	self.firstPetGaze = GazeType.Camera

	self:updateNpcEntities()

	self.defaultPlayerGazeTimer = self:startTimer(function()
		self.defaultPlayerGazeTimer = nil

		if not self.hasAppliedPreset then
			self:playerCameraGazeOnClick()
		end
	end, 0.1)

	self:petCameraGazeOnClick(pg.me:getCurPetEntity())
	self:npcCameraGazeOnClick()

	function self.listFirstUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

		ClientTextUtils.setText(txtNameUBaseText, pg.getGameString(data.name))

		function button.luaSelectChanged(isSelect)
			if not isSelect then
				return
			end

			self.curTabType = data.tabType

			if data.tabType == TabType.Player then
				self.ctrl.gazeUComponent:TryChangePage("type", 0)
				self.listCharacterUList:SelectItem(self.curPlayerGazeType - 1)
			elseif data.tabType == TabType.Pet then
				self.ctrl.gazeUComponent:TryChangePage("type", 1)
			elseif data.tabType == TabType.Npc then
				self.ctrl.gazeUComponent:TryChangePage("type", 0)
				self.listCharacterUList:SelectItem(self.curNpcGazeType - 1)
			end

			self:refreshDragBtn(true)
		end

		local targetList = data.tabType == TabType.Pet and self.listPetUList or self.listCharacterUList

		PhotographyStudioUtils.bindTabEnterFirstItem(button, targetList)
	end

	function self.listCharacterUList.luaRenderItem(button, index, data)
		button:TryChangePage("sight", index)

		local objectReference = button:GetComponent("ObjectReference")
		local textUBaseText = objectReference:GetRefValue("textUBaseText")

		ClientTextUtils.setText(textUBaseText, pg.getGameString(data.name))

		if data.gazeType == GazeType.Normal then
			function button.luaSelectChanged(isSelect)
				if not isSelect then
					return
				end

				if self.curTabType == TabType.Player then
					self:playerNormalGazeOnClick()
				elseif self.curTabType == TabType.Npc then
					self:npcNormalGazeOnClick()
				end

				if self.ctrl.recordHistoryStep then
					self.ctrl:recordHistoryStep("gaze_type")
				end
			end
		elseif data.gazeType == GazeType.Camera then
			function button.luaSelectChanged(isSelect)
				if not isSelect then
					return
				end

				if self.curTabType == TabType.Player then
					self:playerCameraGazeOnClick()
				elseif self.curTabType == TabType.Npc then
					self:npcCameraGazeOnClick()
				end

				if self.ctrl.recordHistoryStep then
					self.ctrl:recordHistoryStep("gaze_type")
				end
			end
		elseif data.gazeType == GazeType.Manual then
			function button.luaSelectChanged(isSelect)
				if not isSelect then
					return
				end

				local wasManual = self.curTabType == TabType.Player and self.curPlayerGazeType == GazeType.Manual or self.curTabType == TabType.Npc and self.curNpcGazeType == GazeType.Manual

				if self.curTabType == TabType.Player then
					self:playerManualGazeOnClick()
				elseif self.curTabType == TabType.Npc then
					self:npcManualGazeOnClick()
				end

				self:refreshDragBtn(wasManual)

				if not wasManual then
					self:focusDragButton()
				end

				if self.ctrl.recordHistoryStep then
					self.ctrl:recordHistoryStep("gaze_type")
				end
			end

			function button.luaClick()
				self:focusDragButton()
			end
		end

		self:refreshDragBtn(true)
	end

	function self.listPetUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local petUImage = objectReference:GetRefValue("petUImage")
		local config = data.petData

		petUImage.url = LuaUIUtils.getPetIcon(config.iconName, LuaUIUtils.PET_ICON, Const.PET_LABEL_MASK.NORMAL)

		local entity = data.entity

		if index == 0 then
			self.firstPetGaze = self.petGazeType[entity.id] or GazeType.Camera
		end

		if not self.petGazeType[entity.id] then
			self.petGazeType[entity.id] = self.btnAllSelectedUButton.isSelected and self.firstPetGaze or GazeType.Camera
		end

		if not self.petGazePos[entity.id] then
			self.petGazePos[entity.id] = Vector3.New(self.playerGazePos.x, self.playerGazePos.y, self.playerGazePos.z)
		end

		if not self.mulPetGazePos then
			self.mulPetGazePos = Vector3.New(self.playerGazePos.x, self.playerGazePos.y, self.playerGazePos.z)
		end

		local gazeType = self.petGazeType[entity.id]

		button:TryChangePage("sight", gazeType - 1)

		function button.luaClick()
			local gazeType = self.petGazeType[entity.id] % 3 + 1

			if index == 0 then
				self.firstPetGaze = gazeType
			end

			local changeFunc

			if gazeType == GazeType.Normal then
				function changeFunc(button)
					self:petNormalGazeOnClick(button.dataFromUList.entity)
					button:TryChangePage("sight", 0)
					self.ctrl:showParamTip(1, pg.getGameString("PHOTO_PET_GAZE"), pg.getGameString("PHOTO_NORMAL_GAZE"))
				end
			elseif gazeType == GazeType.Camera then
				function changeFunc(button)
					self:petCameraGazeOnClick(button.dataFromUList.entity)
					button:TryChangePage("sight", 1)
					self.ctrl:showParamTip(1, pg.getGameString("PHOTO_PET_GAZE"), pg.getGameString("PHOTO_CAMERA_GAZE"))
				end
			elseif gazeType == GazeType.Manual then
				function changeFunc(button)
					self:petManualGazeOnClick(button.dataFromUList.entity)
					button:TryChangePage("sight", 2)
					self.ctrl:showParamTip(1, pg.getGameString("PHOTO_PET_GAZE"), pg.getGameString("PHOTO_MANUAL_GAZE"))
				end
			end

			if not changeFunc then
				return
			end

			if not self.btnAllSelectedUButton.isSelected then
				changeFunc(button)
			else
				local buttons = self.listPetUList:GetAllButtons()

				for i = 0, buttons.Length - 1 do
					changeFunc(buttons[i])
				end
			end

			self:refreshDragBtn()

			if gazeType == GazeType.Manual then
				pg.global.navMgr:PushFocusItem(self.btnDragUButton)
			end

			if self.ctrl.recordHistoryStep then
				self.ctrl:recordHistoryStep("pet_gaze_type")
			end
		end
	end

	function self.btnAllSelectedUButton.luaSelectChanged(isSelected)
		if not isSelected then
			return
		end

		local buttons = self.listPetUList:GetAllButtons()

		if buttons.Length <= 0 then
			return
		end

		local button = buttons[0]
		local gazeType = self.firstPetGaze

		gazeType = (gazeType - 1) % 3

		for id in pairs(self.petGazeType) do
			local entity = self.ctrl:getPetEntity(id)

			if self:canControlPetGaze(entity) then
				self.petGazeType[id] = gazeType
			end
		end

		button.luaClick()
	end

	function self.btnDragUButton.luaDrag()
		local btnX = self.btnDragUButton.transform.position.x
		local btnY = self.btnDragUButton.transform.position.y
		local btnZ = self.btnDragUButton.transform.position.z

		if self.curTabType == TabType.Player then
			self.playerGazePos.x = btnX
			self.playerGazePos.y = btnY
			self.playerGazePos.z = btnZ
		elseif self.curTabType == TabType.Pet then
			self.mulPetGazePos.x = btnX
			self.mulPetGazePos.y = btnY
			self.mulPetGazePos.z = btnZ

			local screenPos = UIUtils.WorldToScreenPoint(self.btnDragUButton.transform.position)
			local normalizedX = math.clamp(screenPos.x / Screen.width, 0, 1)
			local normalizedY = math.clamp(screenPos.y / Screen.height, 0, 1)

			for id, type in pairs(self.petGazeType) do
				local entity = self.ctrl:getPetEntity(id)

				if type == GazeType.Manual and self:canControlPetGaze(entity) then
					self.petGazePos[id].x = btnX
					self.petGazePos[id].y = btnY
					self.petGazePos[id].z = btnZ
					self.petGazeScreenPos[id] = {
						x = normalizedX,
						y = normalizedY
					}
				end
			end
		elseif self.curTabType == TabType.Npc then
			self.npcGazePos.x = btnX
			self.npcGazePos.y = btnY
			self.npcGazePos.z = btnZ
		end

		self:updateLookAt()
	end

	function self.btnDragUButton.luaEndDrag()
		if self.ctrl.recordHistoryStep then
			self.ctrl:recordHistoryStep("gaze_manual")
		end
	end

	function self.btnDragUButton.luaNavFocused()
		self:setDragFocusConsoleState(true)
	end

	function self.btnDragUButton.luaNavUnfocused()
		self:setGamepadDragVisual(false)
		self:setDragFocusConsoleState(false)
	end

	self:setDragFocusConsoleState(false)

	if self.preset then
		self:applyPreset(self.preset)
	end
end

function PhotoFuncGazeComponent:canControlPetGaze(entity)
	if not entity then
		return false
	end

	if not self.ctrl or type(self.ctrl.isMaster) ~= "function" or self.ctrl:isMaster() then
		return true
	end

	local ownerUid = entity.getOwnerUid and entity:getOwnerUid()

	return ownerUid ~= nil and tostring(ownerUid) == tostring(pg.me.uid)
end

function PhotoFuncGazeComponent:refreshUI()
	if self.musicianPerformanceBlocked then
		return
	end

	if not self.haveRefreshed then
		self.listFirstUList:SetList(self.hideNpcGaze and TabListWithoutNpc or TabList)
		self.listFirstUList:DeselectAll()
		self.listFirstUList:SelectItem(0)
		self.listCharacterUList:SetList(GazeList)
		self.listCharacterUList:DeselectAll()

		if self.curTabType == TabType.Player and self.defaultPlayerGazeType then
			self.listCharacterUList:SelectItem(self.defaultPlayerGazeType - 1)
		elseif self.curTabType == TabType.Npc and self.defaultNpcGazeType then
			self.listCharacterUList:SelectItem(self.defaultPlayerGazeType - 1)
		else
			self.listCharacterUList:SelectItem(1)
		end

		self.haveRefreshed = true
	end

	local entities = self.ctrl:getCreatedPets()
	local listData = {}

	for k, entity in pairs(entities) do
		if self:canControlPetGaze(entity) then
			local pData = PetData[entity.templateId] or {}

			listData[#listData + 1] = {
				petData = pData,
				entity = entity
			}
		end
	end

	self.listPetUList:SetList(listData)
	self:refreshDragBtn(true)
end

function PhotoFuncGazeComponent:applyPreset(preset)
	if self.ctrl:isMusicianPhotoFunctionBlocked(self.ctrl.Funcs.Gaze) then
		return
	end

	self.hasAppliedPreset = true
	self.playerManualGazeApplyToken = nil
	self.petManualGazeApplyToken = {}

	if self.npcGazeApplyTimer then
		self:killTimer(self.npcGazeApplyTimer)

		self.npcGazeApplyTimer = nil
	end

	if self.defaultPlayerGazeTimer then
		self:killTimer(self.defaultPlayerGazeTimer)

		self.defaultPlayerGazeTimer = nil
	end

	if type(preset.gazeType) == "userdata" then
		if preset.gazeType then
			self.defaultPlayerGazeType = preset.gazeType:GetHashCode()
		end

		if preset.npcGazeType then
			self.defaultNpcGazeType = preset.npcGazeType:GetHashCode()
		end
	else
		self.defaultPlayerGazeType = tonumber(preset.gazeType)
		self.defaultNpcGazeType = tonumber(preset.npcGazeType)
	end

	if self.defaultPlayerGazeType == GazeType.Normal then
		self:playerNormalGazeOnClick()
	elseif self.defaultPlayerGazeType == GazeType.Camera then
		self:playerCameraGazeOnClick()
	elseif self.defaultPlayerGazeType == GazeType.Manual then
		self:playerManualGazeOnClick()
		self:applyPlayerManualGaze(preset)
	end

	if self.defaultNpcGazeType == GazeType.Normal then
		self:npcNormalGazeOnClick()
	elseif self.defaultNpcGazeType == GazeType.Camera then
		self:npcCameraGazeOnClick()
	elseif self.defaultNpcGazeType == GazeType.Manual then
		self:npcManualGazeOnClick()

		local npcGazePos = preset.npcGazePos

		if npcGazePos then
			self.npcGazePos = Vector3.New(npcGazePos.x, npcGazePos.y, npcGazePos.z)

			self:updateNpcLookAt()

			self.npcGazeApplyTimer = self:startTimer(function()
				self.npcGazeApplyTimer = nil

				if self.curNpcGazeType == GazeType.Manual then
					self:updateNpcLookAt()
				end
			end, 0.3)
		end
	end

	local petInfoList = preset.petInfo

	if IsNil(petInfoList) then
		return
	end

	self.ctrl:createPresetPets(preset)

	local handlerSet = {}
	local entities = self.ctrl:getCreatedPets()

	local function handlerEntity(entity, data, index)
		local playerPos = self.ctrl:getSelfEntity():getPosition()
		local position = Vector3(playerPos.x + data.position.x, playerPos.y + data.position.y, playerPos.z + data.position.z)
		local quaternion = Quaternion.Euler(data.rotation.x, data.rotation.y, data.rotation.z)

		EModelUtils.setAgentPositionAndRotation(entity, position, quaternion)

		local gazeType

		if type(data.gazeType) == "userdata" then
			gazeType = data.gazeType:GetHashCode()
		else
			gazeType = tonumber(data.gazeType)
		end

		if gazeType then
			local gazePos = type(data) == "table" and data.gazePos or nil
			local gazeScreenPos = type(data) == "table" and data.gazeScreenPos or nil

			self:applyStudioPetGaze(entity, gazeType, gazePos, gazeScreenPos)
		end

		handlerSet[entity] = true
		handlerSet[index] = true
	end

	if type(petInfoList) == "userdata" then
		for i = 0, petInfoList.Count - 1 do
			local data = petInfoList[i]

			for k, entity in pairs(entities) do
				if entity.templateId == data.id and not handlerSet[entity] and not handlerSet[i] then
					handlerEntity(entity, data, i)
				end
			end
		end

		for i = 0, petInfoList.Count - 1 do
			local data = petInfoList[i]

			for k, entity in pairs(entities) do
				if not handlerSet[entity] and not handlerSet[i] then
					handlerEntity(entity, data, i)
				end
			end
		end
	else
		for i = 1, #petInfoList do
			local data = petInfoList[i]

			for k, entity in pairs(entities) do
				if entity.templateId == data.id and not handlerSet[entity] and not handlerSet[i] then
					handlerEntity(entity, data, i)
				end
			end
		end

		for i = 1, #petInfoList do
			local data = petInfoList[i]

			for k, entity in pairs(entities) do
				if not handlerSet[entity] and not handlerSet[i] then
					handlerEntity(entity, data, i)
				end
			end
		end
	end
end

function PhotoFuncGazeComponent:savePlayerToPreset(preset)
	preset.gazeType = self.curPlayerGazeType

	if self.curPlayerGazeType == GazeType.Manual and self.playerLookAtPos then
		preset.gazePos = {
			x = self.playerLookAtPos.x,
			y = self.playerLookAtPos.y,
			z = self.playerLookAtPos.z
		}
	else
		preset.gazePos = nil
	end
end

function PhotoFuncGazeComponent:saveToPreset(preset)
	local isBlocked = self.musicianPerformanceBlocked or self.ctrl:isMusicianPhotoFunctionBlocked(self.ctrl.Funcs.Gaze)

	if isBlocked then
		return
	end

	self:savePlayerToPreset(preset)

	if not self.ctrl.getStudioUid then
		preset.gazeScreenPos = nil

		if preset.gazePos and Screen.width > 0 and Screen.height > 0 then
			local camera = self.ctrl:getPhotoCameraMode().cameraMode:GetPhotoCamera()

			if not IsNil(camera) then
				local screenPos = camera:WorldToScreenPoint(self.playerLookAtPos)

				if screenPos.z > 0 and screenPos.x >= 0 and screenPos.x <= Screen.width and screenPos.y >= 0 and screenPos.y <= Screen.height then
					preset.gazeScreenPos = {
						x = screenPos.x / Screen.width,
						y = screenPos.y / Screen.height
					}
				end
			end
		end
	end

	preset.npcGazeType = self.curNpcGazeType

	if self.curNpcGazeType == GazeType.Manual and self.npcGazePos then
		preset.npcGazePos = {
			x = self.npcGazePos.x,
			y = self.npcGazePos.y,
			z = self.npcGazePos.z
		}
	else
		preset.npcGazePos = nil
	end

	local petInfo = preset.petInfo
	local hasPetInfo = petInfo ~= nil

	petInfo = petInfo or {}

	local entities = self.ctrl:getCreatedPets()

	for k, ent in pairs(entities) do
		local gazeData = self:getStudioPetGazeData(ent)
		local screenPos = gazeData.gazeType == GazeType.Manual and self.petGazeScreenPos[ent.id] or nil

		if not screenPos and gazeData.gazeType == GazeType.Manual and self.petGazePos[ent.id] then
			local projected = UIUtils.WorldToScreenPoint(self.petGazePos[ent.id])

			screenPos = {
				x = math.clamp(projected.x / Screen.width, 0, 1),
				y = math.clamp(projected.y / Screen.height, 0, 1)
			}
		end

		local gazeScreenPos = screenPos and {
			x = screenPos.x,
			y = screenPos.y
		} or nil

		if hasPetInfo then
			for k, v in ipairs(petInfo) do
				if v.entityId == ent.id then
					v.gazeType = gazeData.gazeType
					v.gazePos = gazeData.gazePos
					v.gazeScreenPos = gazeScreenPos

					break
				end
			end
		else
			petInfo[#petInfo + 1] = {
				id = ent.templateId,
				entityId = ent.id,
				gazeType = gazeData.gazeType,
				gazePos = gazeData.gazePos,
				gazeScreenPos = gazeScreenPos
			}
		end
	end

	preset.petInfo = petInfo
end

function PhotoFuncGazeComponent:update()
	return
end

function PhotoFuncGazeComponent:updateLookAt()
	if self.curTabType == TabType.Player then
		if self.curPlayerGazeType == GazeType.Manual then
			self.playerManualGazeApplyToken = nil

			local selfEntity = self.ctrl:getSelfEntity()
			local screenPos = UIUtils.WorldToScreenPoint(self.playerGazePos)
			local worldPos = self.ctrl:getPhotoCameraMode():getLookAtPos(screenPos.x, screenPos.y, selfEntity)

			if worldPos then
				self.playerLookAtPos = Vector3.New(worldPos.x, worldPos.y, worldPos.z)

				selfEntity:lookAtPos(worldPos, false)
			end
		end
	elseif self.curTabType == TabType.Pet then
		for id, type in pairs(self.petGazeType) do
			if type == GazeType.Manual then
				local entity = self.ctrl:getPetEntity(id)
				local pos = self.petGazePos[id]

				if self:canControlPetGaze(entity) and pos then
					local screenPos = UIUtils.WorldToScreenPoint(pos)
					local worldPos = self.ctrl:getPhotoCameraMode():getLookAtPos(screenPos.x, screenPos.y, entity)

					if worldPos then
						self.petManualGazeApplyToken[id] = nil
						self.petGazeScreenPos[id] = {
							x = math.clamp(screenPos.x / Screen.width, 0, 1),
							y = math.clamp(screenPos.y / Screen.height, 0, 1)
						}
						self.petLookAtPos[id] = Vector3.New(worldPos.x, worldPos.y, worldPos.z)

						entity:lookAtPos(worldPos, false)
					end
				end
			end
		end
	elseif self.curTabType == TabType.Npc and self.curNpcGazeType == GazeType.Manual then
		self:updateNpcLookAt()
	end
end

function PhotoFuncGazeComponent:updateNpcLookAt()
	local screenPos = UIUtils.WorldToScreenPoint(self.npcGazePos)

	for _, entity in ipairs(self.npcEntities) do
		local worldPos = self.ctrl:getPhotoCameraMode():getLookAtPos(screenPos.x, screenPos.y, entity)

		if worldPos then
			entity:lookAtPos(worldPos, false)
		end
	end
end

function PhotoFuncGazeComponent:playerNormalGazeOnClick()
	self.playerManualGazeApplyToken = nil
	self.curPlayerGazeType = GazeType.Normal

	self.btnDragUButton:SetActive(false)
	self.ctrl:getPhotoCameraMode():setEnableCameraLookAt(false, self.ctrl:getSelfEntity())
	self.ctrl:getSelfEntity():cancelLookAtRole(0.5)
end

function PhotoFuncGazeComponent:tryLookAtPhotoCamera(entity)
	if self.ctrl.getStudioUid or not entity.canModelLookAt or IsNil(entity.simpleIKComp) then
		return false
	end

	local camera = self.ctrl:getPhotoCameraMode().cameraMode:GetPhotoCamera()

	if IsNil(camera) then
		return false
	end

	entity:lookAtCamera(camera, true)

	return true
end

function PhotoFuncGazeComponent:playerCameraGazeOnClick()
	local wasManual = self.curPlayerGazeType == GazeType.Manual

	self.playerManualGazeApplyToken = nil
	self.curPlayerGazeType = GazeType.Camera

	self.btnDragUButton:SetActive(false)

	local entity = self.ctrl:getSelfEntity()

	if not self:tryLookAtPhotoCamera(entity) then
		local mode = self.ctrl:getPhotoCameraMode()
		local keepManualGaze = wasManual and self.ctrl.getStudioUid and not IsNil(mode.renderCamera) and entity.lookAtCamera and entity.canModelLookAt and not IsNil(entity.simpleIKComp)

		if not keepManualGaze then
			entity:cancelLookAtRole()
		end

		mode:setEnableCameraLookAt(true, entity)
	end
end

function PhotoFuncGazeComponent:playerManualGazeOnClick()
	self.curPlayerGazeType = GazeType.Manual

	self.btnDragUButton:SetActive(true)
	self.ctrl:getSelfEntity():cancelLookAtRole()
end

function PhotoFuncGazeComponent:applyPlayerManualGaze(preset)
	local entity = self.ctrl:getSelfEntity()
	local gazePos = preset.gazePos
	local worldPos = gazePos and Vector3.New(gazePos.x, gazePos.y, gazePos.z)
	local screenPos = not self.ctrl.getStudioUid and type(preset) == "table" and preset.gazeScreenPos

	if not Utils.isTable(screenPos) or type(screenPos.x) ~= "number" or type(screenPos.y) ~= "number" or not (screenPos.x >= 0) or not (screenPos.x <= 1) or not (screenPos.y >= 0) or not (screenPos.y <= 1) then
		screenPos = nil
	end

	local playerPos = not self.ctrl.getStudioUid and preset.playerPos

	if worldPos and playerPos then
		local x, y, z = entity.eModel:GetPositionAgentPosEx()

		worldPos = Vector3.New(worldPos.x - playerPos.x + x, worldPos.y - playerPos.y + y, worldPos.z - playerPos.z + z)
	end

	local token = {}

	self.playerManualGazeApplyToken = token

	local function applyGaze()
		if self.playerManualGazeApplyToken ~= token or entity.isDestroyed or self.ctrl:getSelfEntity() ~= entity or self.curPlayerGazeType ~= GazeType.Manual then
			return
		end

		local targetPos = worldPos

		if screenPos then
			targetPos = self.ctrl:getPhotoCameraMode():getLookAtPos(screenPos.x * Screen.width, screenPos.y * Screen.height, entity)
		end

		if targetPos then
			self.playerLookAtPos = Vector3.New(targetPos.x, targetPos.y, targetPos.z)

			entity:lookAtPos(self.playerLookAtPos, false)
			Vector3.Copy(self.playerGazePos, self:getGazeUIPos(screenPos, self.playerLookAtPos))
			self:refreshDragBtn(true)
		end
	end

	if playerPos or screenPos then
		self:startTimer(applyGaze, 0.3)
	else
		applyGaze()
	end
end

function PhotoFuncGazeComponent:petNormalGazeOnClick(entity)
	if not entity then
		return
	end

	if self.petGazeType[entity.id] == GazeType.Normal then
		return
	end

	self.petManualGazeApplyToken[entity.id] = nil
	self.petGazeType[entity.id] = GazeType.Normal

	local photoCameraMode = self.ctrl:getPhotoCameraMode()

	if photoCameraMode then
		photoCameraMode:setEnableCameraLookAt(false, entity)
	end

	entity:cancelLookAtRole(0.5)
end

function PhotoFuncGazeComponent:onPetPlaced(entity)
	local gazeType = self.petGazeType[entity.id]

	if not gazeType or gazeType == GazeType.Camera then
		self:petCameraGazeOnClick(entity)
	end
end

function PhotoFuncGazeComponent:petCameraGazeOnClick(entity)
	if not entity or entity.isDestroyed then
		return
	end

	self.petManualGazeApplyToken[entity.id] = nil
	self.petGazeType[entity.id] = GazeType.Camera

	if self:tryLookAtPhotoCamera(entity) then
		return
	end

	entity:cancelLookAtRole()

	local photoCameraMode = self.ctrl:getPhotoCameraMode()

	if photoCameraMode then
		photoCameraMode:setEnableCameraLookAt(true, entity)
	end

	entity:addEModelComponent(Const.COMPONENT_INDEX_IK)

	local lookAtComponent = entity.eModel.ikLookAtComponent

	if not IsNil(lookAtComponent) then
		entity.eModel:EnableRigComponent(Const.COMPONENT_INDEX_IK, lookAtComponent, true)
	end
end

function PhotoFuncGazeComponent:petManualGazeOnClick(entity)
	if not entity then
		return false
	end

	local previousGaze = self.petGazeType[entity.id]

	if previousGaze == GazeType.Manual then
		return true
	end

	self.petGazeType[entity.id] = GazeType.Manual

	self.btnDragUButton:SetActive(true)

	if self.ctrl.getStudioUid and previousGaze == GazeType.Camera then
		return true
	end

	entity:cancelLookAtRole()

	return true
end

function PhotoFuncGazeComponent:applyPetManualGaze(entity, worldPos, gazeScreenPos)
	if not entity then
		return
	end

	local entityId = entity.id
	local token = {}

	self.petManualGazeApplyToken[entityId] = token
	self.petGazeType[entityId] = GazeType.Manual

	local function applyGaze()
		if self.petManualGazeApplyToken[entityId] ~= token or entity.isDestroyed or self.petGazeType[entityId] ~= GazeType.Manual then
			return
		end

		local targetPos = worldPos

		if gazeScreenPos then
			targetPos = self.ctrl:getPhotoCameraMode():getLookAtPos(gazeScreenPos.x * Screen.width, gazeScreenPos.y * Screen.height, entity)
		end

		entity:cancelLookAtRole()

		if targetPos then
			entity:lookAtPos(targetPos, false)

			self.petLookAtPos[entityId] = Vector3.New(targetPos.x, targetPos.y, targetPos.z)
		end
	end

	if gazeScreenPos then
		self:startTimer(applyGaze, 0.3)
	else
		applyGaze()
	end
end

function PhotoFuncGazeComponent:getGazeUIPos(gazeScreenPos, worldPos)
	local screenPos = Vector3.New(Screen.width * 0.5, Screen.height * 0.5, 0)

	if gazeScreenPos then
		screenPos.x = gazeScreenPos.x * Screen.width
		screenPos.y = gazeScreenPos.y * Screen.height
	elseif worldPos then
		local camera = self.ctrl:getPhotoCameraMode().cameraMode:GetPhotoCamera()

		if not IsNil(camera) then
			local projected = camera:WorldToScreenPoint(worldPos)

			if projected.z > 0 and projected.x >= 0 and projected.x <= Screen.width and projected.y >= 0 and projected.y <= Screen.height then
				screenPos = projected
			end
		end
	end

	local uiPos = UIUtils.ScreenPointToUIPoint(self.view.transform, screenPos)

	return Vector3.New(uiPos.x, uiPos.y, uiPos.z)
end

function PhotoFuncGazeComponent:getStudioPetGazeData(entity)
	if not entity then
		return nil
	end

	local gazeType = self.petGazeType[entity.id] or GazeType.Camera
	local result = {
		gazeType = gazeType
	}
	local gazePos = self.petLookAtPos[entity.id]

	if gazeType == GazeType.Manual and gazePos then
		result.gazePos = {
			x = gazePos.x,
			y = gazePos.y,
			z = gazePos.z
		}
	end

	return result
end

function PhotoFuncGazeComponent:applyStudioPetGaze(entity, gazeType, gazePos, gazeScreenPos)
	if not entity then
		return
	end

	if type(gazeType) == "userdata" then
		gazeType = gazeType:GetHashCode()
	else
		gazeType = tonumber(gazeType)
	end

	gazeType = gazeType or GazeType.Camera
	self.petManualGazeApplyToken[entity.id] = nil
	self.petGazeScreenPos[entity.id] = nil
	self.petGazeType[entity.id] = nil

	if gazeType == GazeType.Normal then
		self:petNormalGazeOnClick(entity)
	elseif gazeType == GazeType.Camera then
		self:petCameraGazeOnClick(entity)
	elseif gazeType == GazeType.Manual then
		local normalized

		if type(gazeScreenPos) == "table" and type(gazeScreenPos.x) == "number" and type(gazeScreenPos.y) == "number" and gazeScreenPos.x == gazeScreenPos.x and gazeScreenPos.y == gazeScreenPos.y then
			normalized = {
				x = math.clamp(gazeScreenPos.x, 0, 1),
				y = math.clamp(gazeScreenPos.y, 0, 1)
			}
		end

		self.petGazeScreenPos[entity.id] = normalized

		local worldPos

		if gazePos then
			worldPos = Vector3.New(gazePos.x, gazePos.y, gazePos.z)
		end

		self.petLookAtPos[entity.id] = worldPos
		self.petGazePos[entity.id] = self:getGazeUIPos(normalized, worldPos)

		if worldPos or normalized then
			self:applyPetManualGaze(entity, worldPos, normalized)
		else
			self:petManualGazeOnClick(entity)
		end
	end
end

function PhotoFuncGazeComponent:npcNormalGazeOnClick()
	self.curNpcGazeType = GazeType.Normal

	self.btnDragUButton:SetActive(false)

	for _, entity in ipairs(self.npcEntities) do
		entity:cancelLookAtRole(0.5)
	end
end

function PhotoFuncGazeComponent:npcCameraGazeOnClick()
	self.curNpcGazeType = GazeType.Camera

	self.btnDragUButton:SetActive(false)

	for _, entity in ipairs(self.npcEntities) do
		entity:lookAtCamera(self.ctrl:getPhotoCameraMode().cameraMode:GetPhotoCamera(), false)
	end
end

function PhotoFuncGazeComponent:npcManualGazeOnClick()
	self.curNpcGazeType = GazeType.Manual

	self.btnDragUButton:SetActive(true)

	for _, entity in ipairs(self.npcEntities) do
		entity:cancelLookAtRole(0.5)
	end
end

function PhotoFuncGazeComponent:updateNpcEntities()
	table.clear(self.npcEntities)

	local actorIds = pg.me:entitiesInRange(10, Const.SEARCH_USR_TYPE_ACTOR)

	for _, actorId in ipairs(actorIds) do
		local entity = pg.getEntityByActorId(actorId)

		if Utils.isPeopleNpc(entity) or Utils.isPetNpc(entity) then
			self.npcEntities[#self.npcEntities + 1] = entity
		end
	end
end

function PhotoFuncGazeComponent:isDragBtnFocused()
	if IsNil(self.btnDragUButton) then
		return false
	end

	return pg.global.navMgr.CurrentFocusedUContent == self.btnDragUButton
end

function PhotoFuncGazeComponent:setDragFocusConsoleState(focused)
	if pg.global.navMgr then
		pg.global.navMgr:SetConsoleBarState(GAZE_DRAG_FOCUSED_STATE, focused == true)
	end
end

function PhotoFuncGazeComponent:setGamepadDragVisual(dragging)
	dragging = dragging == true

	if self.isGamepadDragVisual == dragging then
		return
	end

	self.isGamepadDragVisual = dragging

	if IsNil(self.btnDragUButton) then
		return
	end

	local page = BUTTON_NORMAL_PAGE

	if dragging then
		page = BUTTON_PRESSED_PAGE
	elseif self:isDragBtnFocused() then
		page = BUTTON_FOCUS_PAGE
	end

	self.btnDragUButton:TryChangePage(BUTTON_CONTROLLER, page)
end

function PhotoFuncGazeComponent:focusDragButton()
	if not pg.game.input:isUsingGamepad() then
		return
	end

	if self.focusDragButtonTimer then
		self:killTimer(self.focusDragButtonTimer)
	end

	local timerId

	timerId = self:startTimer(function()
		if self.focusDragButtonTimer ~= timerId then
			return
		end

		self.focusDragButtonTimer = nil

		if NotNil(self.btnDragUButton) and self.btnDragUButton.gameObject.activeInHierarchy then
			pg.global.navMgr:PushFocusItem(self.btnDragUButton)
		end
	end, 0)
	self.focusDragButtonTimer = timerId
end

function PhotoFuncGazeComponent:initGamepad()
	self.gamepadStick = Vector2(0, 0)

	local root = self.transform.gameObject
	local stickBind = KeyBindingPro.GetOrAddKeyBindingByName(root, "PhotoGaze_RightStick")

	stickBind.isVirtual = true
	stickBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickMove

	function stickBind.luaTrigger(inputInfo)
		if not self:isDragBtnFocused() then
			self.gamepadStick = Vector2(0, 0)

			return true
		end

		if inputInfo.phase == "Performed" then
			self.gamepadStick = Vector2(inputInfo.valueVec2.x, inputInfo.valueVec2.y)
		else
			self.gamepadStick = Vector2(0, 0)
		end
	end

	self.gamepadTickTimer = self:startTimer(function()
		self:gamepadTick()
	end, 0, true)
end

function PhotoFuncGazeComponent:gamepadTick()
	if not self:isDragBtnFocused() then
		self:setGamepadDragVisual(false)

		return
	end

	local sx, sy = self.gamepadStick.x, self.gamepadStick.y

	if math.abs(sx) <= GAMEPAD_STICK_DEADZONE and math.abs(sy) <= GAMEPAD_STICK_DEADZONE then
		self:setGamepadDragVisual(false)

		return
	end

	self:setGamepadDragVisual(true)

	local dt = Time.deltaTime
	local rect = self.btnDragUButton:GetComponent("RectTransform")
	local cur = rect.anchoredPosition

	rect.anchoredPosition = Vector2(cur.x + sx * GAMEPAD_MOVE_SPEED * dt, cur.y + sy * GAMEPAD_MOVE_SPEED * dt)

	if self.btnDragUButton.luaDrag then
		self.btnDragUButton.luaDrag()
	end
end

function PhotoFuncGazeComponent:refreshDragBtn(skipUpdateLookAt)
	if self.curTabType == TabType.Player then
		self.btnDragUButton.transform.position = self.playerGazePos

		self.btnDragUButton:SetActive(self.curPlayerGazeType == GazeType.Manual)
	elseif self.curTabType == TabType.Pet then
		self.manualCount = 0
		self.manualPetId = nil

		for id, type in pairs(self.petGazeType) do
			local entity = self.ctrl:getPetEntity(id)

			if type == GazeType.Manual and self:canControlPetGaze(entity) then
				self.manualCount = self.manualCount + 1
				self.manualPetId = self.manualPetId or id
				self.petGazePos[id] = self:getGazeUIPos(self.petGazeScreenPos[id], self.petLookAtPos[id])
			end
		end

		self.btnDragUButton:SetActive(self.manualCount > 0)

		if self.manualCount > 0 then
			local pos = self.petGazePos[self.manualPetId]

			self.mulPetGazePos = Vector3.New(pos.x, pos.y, pos.z)
			self.btnDragUButton.transform.position = pos
		end
	elseif self.curTabType == TabType.Npc then
		self.btnDragUButton.transform.position = self.npcGazePos

		self.btnDragUButton:SetActive(self.curNpcGazeType == GazeType.Manual)
	end

	if not skipUpdateLookAt then
		self:updateLookAt()
	end
end

return PhotoFuncGazeComponent
