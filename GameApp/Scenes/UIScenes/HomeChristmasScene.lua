-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Scenes\\UIScenes\\HomeChristmasScene.lua

local Class = require("Core.Framework.Class")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local UISceneBase = require("GameApp.UIScene.UISceneBase")
local ClientSimpleVirtualEntity = require("Entities.ClientSimpleVirtualEntity")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local ClientUtils = require("Utils.ClientUtils")
local AddressDataConst = require("Const.AddressDataConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local HomeChristmasScene = Class.LightClass("HomeChristmasScene", UISceneBase)
local fingerGestures = fingerGestures
local DoTweenAnimMgr = DoTweenAnimMgr
local VOTE_MODULE_ID = Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_VOTE
local TREE_ROTATION_TWEEN_NAME = "homeChristmasTreeRotation"
local logger = require("Core.Log.LoggerManager").getLogger("HomeChristmasScene")

HomeChristmasScene.CAMERA_COUNT = 5
HomeChristmasScene.DEFAULT_BLEND_TIME = 0.5
HomeChristmasScene.DRAG_ROTATE_SENSITIVITY = 0.2
HomeChristmasScene.CAMERA_MOVE_SENSITIVITY = 0.002
HomeChristmasScene.CAMERA_ZOOM_SENSITIVITY = 0.01
HomeChristmasScene.CAMERA_MIN_Y = 0.6
HomeChristmasScene.CAMERA_MAX_Y = 2.1
HomeChristmasScene.CAMERA_MIN_Z = -5
HomeChristmasScene.CAMERA_MAX_Z = -1.5

function HomeChristmasScene:onCtor()
	self.cameras = {}
	self.cameraInputEnabled = true
end

function HomeChristmasScene:onStart()
	local homeChristmasChild = self.scene.transform:GetChild(0)
	local objectReference = homeChristmasChild:GetComponent("ObjectReference")

	self.camera = objectReference:GetRefValue("cameraCamera")
	self.cameraGroup = objectReference:GetRefValue("cameraGroupTransform")
	self.treeTransform = objectReference:GetRefValue("treeTransform")

	for cameraId = 1, self.CAMERA_COUNT do
		local nodeName = "VCamera" .. cameraId
		local transform = self.cameraGroup:Find(nodeName)
		local virtualCamera = transform:GetComponent("RefVirtualCameraBehavior")

		self.cameras[cameraId] = {
			transform = transform,
			virtualCamera = virtualCamera,
			basePosition = transform.localPosition
		}
	end

	for _, camera in ipairs(self.cameras) do
		camera.transform.gameObject:SetActiveEx(false)
	end

	self:onActiveChanged(self.enable)
end

function HomeChristmasScene:getDecorationSlots()
	if not pg.space or not pg.space:isHomeCamp() then
		return
	end

	local buildingId = pg.space.homeSeasonVoteResultMap[VOTE_MODULE_ID]

	return buildingId, buildingId and pg.space.seasonBuildingDecorationMap[buildingId]
end

function HomeChristmasScene:readSavedDecorations()
	local _, slots = self:getDecorationSlots()

	return HomeSeasonUtils.readChristmasTreeDecorations(slots)
end

function HomeChristmasScene:refreshSavedDecorations()
	local previous = self.savedDecorations

	self.savedDecorations = self:readSavedDecorations()

	local modelView = self.treeEntity.eModel.modelModelView

	if HomeSeasonUtils.applyChristmasTreeDecorations(modelView, previous, self.savedDecorations) then
		modelView:RefreshModels(-1, false)
	end

	return previous
end

function HomeChristmasScene:createTreeEntity(treePrefabResId)
	self.savedDecorations = self:readSavedDecorations()

	local entity = ClientSimpleVirtualEntity.new()

	self.treeEntity = entity

	function entity.applyModelAttachments(modelView)
		HomeSeasonUtils.applyChristmasTreeDecorations(modelView, EMPTY_TABLE, self.savedDecorations)
	end

	function entity.postModelLoadedCallback()
		self:buildTreePointCache()
	end

	entity:setConfigData({
		modelResId = treePrefabResId
	})

	local initInfo = {}

	entity:init(initInfo)
	entity:postInit(initInfo)
	entity:start()
	entity:setLodTickEnable(Const.LOD_TICK_KEY.DEFAULT, false)
	entity:setRendererLod(0)
	entity:setModelLayer(ClientConst.LayerDefine.LAYER_UI_SCENE)
	entity.eModel:SetTransformParent(self.treeTransform, false)
end

function HomeChristmasScene:buildTreePointCache()
	local pointRoot = self.treeEntity.eModel.transform:FindRecursive("Point")
	local points = pointRoot:GetComponentsInChildren(typeof(CS.UnityEngine.Transform), true)
	local pointCache = {}

	for i = 0, points.Length - 1 do
		local point = points[i]
		local pointName = point.name

		if string.startsWith(pointName, "CTree_") then
			local position = pointRoot:InverseTransformPoint(point.position)
			local frontAngle = 0

			if position.x ~= 0 or position.z ~= 0 then
				frontAngle = (180 - math.deg(math.atan2(position.x, position.z))) % 360
			end

			pointCache[pointName] = {
				areaId = point.parent.name,
				gameObj = point.gameObject,
				frontAngle = frontAngle
			}
		end
	end

	self.treePointCache = pointCache
end

function HomeChristmasScene:showOrnamentPreview(prefabResId, pointTransform, instanceId)
	local entity = self.ornamentPreviewEntity

	if entity and entity:getConfigData().modelResId ~= prefabResId then
		self:clearOrnamentPreview()

		entity = nil
	end

	if not entity then
		entity = ClientSimpleVirtualEntity.new()
		self.ornamentPreviewEntity = entity

		function entity.postModelLoadedCallback(loadedEntity)
			loadedEntity.eModel.modelShaderView:ChangeHomeOutlineEffectMaterial({
				AddressDataConst.HOMELAND_OUTLINE_GREEN,
				AddressDataConst.HOMELAND_OUTLINE_BASE
			}, {
				AddressDataConst.HOMELAND_OUTLINE_GREEN_NC,
				AddressDataConst.HOMELAND_OUTLINE_BASE_NC
			})
		end

		entity:setConfigData({
			modelResId = prefabResId
		})

		local initInfo = {}

		entity:init(initInfo)
		entity:postInit(initInfo)
		entity:start()
		entity:setLodTickEnable(Const.LOD_TICK_KEY.DEFAULT, false)
		entity:setRendererLod(0)
		entity:setModelLayer(ClientConst.LayerDefine.LAYER_UI_SCENE)
		entity.eModel:SetTransformParent(self.treeTransform, false)
	end

	local position = self.treeTransform:InverseTransformPoint(pointTransform.position)

	entity.eModel:SetTransformLocalPosition(position.x, position.y, position.z)

	local rotation = pointTransform.rotation

	entity.eModel:SetTransformRotation(rotation.x, rotation.y, rotation.z, rotation.w)
	self:setPreviewedAttachment(instanceId)
end

function HomeChristmasScene:setPreviewedAttachment(instanceId)
	if self.previewedAttachmentId == instanceId then
		return
	end

	local modelView = self.treeEntity.eModel.modelModelView

	if self.previewedAttachmentId then
		modelView:SetAttachVisibleByInstanceId(self.previewedAttachmentId, true)
	end

	if instanceId then
		modelView:SetAttachVisibleByInstanceId(instanceId, false)
	end

	self.previewedAttachmentId = instanceId
end

function HomeChristmasScene:setOrnamentPreviewScale(value)
	if self.ornamentPreviewEntity then
		self.ornamentPreviewEntity.eModel:SetTransformLocalScale(value, value, value)
	end
end

function HomeChristmasScene:clearOrnamentPreview()
	self:setPreviewedAttachment(nil)

	if self.ornamentPreviewEntity then
		ClientUtils.safeDestroy(self.ornamentPreviewEntity)

		self.ornamentPreviewEntity = nil
	end
end

function HomeChristmasScene:switchCamera(cameraId, blendTime)
	if blendTime == nil then
		blendTime = self.DEFAULT_BLEND_TIME
	end

	local camera = self.cameras[cameraId]

	if self.currentCameraId then
		self.cameras[self.currentCameraId].transform.gameObject:SetActiveEx(false)
	end

	self.currentCameraId = cameraId
	camera.transform.localPosition = camera.basePosition
	camera.virtualCamera.blendInTime = blendTime

	camera.transform.gameObject:SetActiveEx(true)
end

function HomeChristmasScene:setCameraInputEnabled(enabled)
	self.cameraInputEnabled = enabled

	self:refreshCameraInput()
end

function HomeChristmasScene:refreshCameraInput()
	if self.cameraInputEnabled and self.enable then
		self:startCameraInput()
	else
		self:stopCameraInput()
	end
end

function HomeChristmasScene:isGestureTarget(gesture)
	local pickedUIElement = gesture.pickedUIElement

	if gesture.touchCount >= 2 then
		local position = gesture.position

		pickedUIElement = pg.global.uiMgr:GetOverUI(Vector3(position.x, position.y, 0), 0)
	end

	return pickedUIElement ~= nil and pickedUIElement.name == "GestureRayBox"
end

function HomeChristmasScene:startCameraInput()
	fingerGestures.Active()
	fingerGestures.EnablePinch(true)

	function fingerGestures.luaOnSwipe(gesture)
		if self.cameraInputEnabled and self.enable and gesture.touchCount == 1 and self:isGestureTarget(gesture) then
			local deltaPosition = gesture.deltaPosition

			if self.currentCameraId ~= 1 and math.abs(deltaPosition.y) > math.abs(deltaPosition.x) then
				self:moveDressCamera(deltaPosition.y, 0)
			else
				self:onDragRotateTree(deltaPosition)
			end
		end
	end

	function fingerGestures.luaOnPinchIn(gesture)
		if self:isGestureTarget(gesture) then
			self:moveDressCamera(0, gesture.deltaPinch)
		end
	end

	function fingerGestures.luaOnPinchOut(gesture)
		if self:isGestureTarget(gesture) then
			self:moveDressCamera(0, -gesture.deltaPinch)
		end
	end

	self:claimGlobalGesture()
end

function HomeChristmasScene:moveDressCamera(deltaY, deltaZoom)
	if not self.cameraInputEnabled or not self.enable or not self.currentCameraId or self.currentCameraId == 1 then
		return
	end

	local camera = self.cameras[self.currentCameraId]
	local position = camera.transform.localPosition

	position.y = math.clamp(position.y - deltaY * self.CAMERA_MOVE_SENSITIVITY, self.CAMERA_MIN_Y, self.CAMERA_MAX_Y)
	position.z = math.clamp(position.z - deltaZoom * self.CAMERA_ZOOM_SENSITIVITY, self.CAMERA_MIN_Z, self.CAMERA_MAX_Z)
	camera.transform.localPosition = position
end

function HomeChristmasScene:stopCameraInput()
	if self:tryReleaseGlobalGesture() then
		fingerGestures.DeActive()
	end
end

function HomeChristmasScene:rotateTreeTo(angle, duration)
	local treeTransform = self.treeTransform

	DoTweenAnimMgr.Kill(treeTransform.gameObject, LuaUIUtils.TweenId(TREE_ROTATION_TWEEN_NAME), false)

	local eulerX, _, eulerZ = treeTransform:GetLocalEulerAnglesEx()

	DoTweenAnimMgr.Rotate(treeTransform, LuaUIUtils.TweenId(TREE_ROTATION_TWEEN_NAME), Vector3(eulerX, angle, eulerZ), duration, 0, CS.DG.Tweening.Ease.__CastFrom(1), nil)
end

function HomeChristmasScene:onDragRotateTree(deltaPosition)
	DoTweenAnimMgr.Kill(self.treeTransform.gameObject, LuaUIUtils.TweenId(TREE_ROTATION_TWEEN_NAME), false)

	local deltaAngle = -deltaPosition.x * self.DRAG_ROTATE_SENSITIVITY

	self.treeTransform:RotateAround(self.treeTransform.position, Vector3.up, deltaAngle)
end

function HomeChristmasScene:onActiveChanged(active)
	if active and self.camera then
		pg.game.camera:setUICameraObject(self.camera)
	end

	self:refreshCameraInput()
end

function HomeChristmasScene:onDestroy()
	self.cameraInputEnabled = false

	self:stopCameraInput()

	if self.treeTransform then
		DoTweenAnimMgr.Kill(self.treeTransform.gameObject, LuaUIUtils.TweenId(TREE_ROTATION_TWEEN_NAME), false)
	end

	self:clearOrnamentPreview()

	if self.treeEntity then
		ClientUtils.safeDestroy(self.treeEntity)

		self.treeEntity = nil
	end

	self.treePointCache = nil
	self.treeTransform = nil
	self.cameras = {}
	self.currentCameraId = nil
	self.camera = nil
end

return HomeChristmasScene
