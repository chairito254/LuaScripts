-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Scenes\\UIScenes\\LotteryScene.lua

local Class = require("Core.Framework.Class")
local AvatarScene = require("GameApp.Scenes.UIScenes.AvatarScene")
local UIScenePreviewController = require("GameApp.Scenes.UIScenes.UIScenePreviewController")
local ClientModelUtils = require("Utils.ClientModelUtils")
local ClientVirtualEntityUtils = require("Utils.ClientVirtualEntityUtils")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local TimerManager = require("Core.Timer.TimerManager")
local PlayableConst = require("Common.Const.PlayableConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Utils = require("Common.Utils.Utils")
local PetData = require("Data.pet_data")
local AvatarManager = CS.FunPlus.WorldX.Manager.AvatarManager
local logger = require("Core.Log.LoggerManager").getLogger("LotteryScene")
local CAMERA_BLEND_DURATION = 0.5
local CAMERA_MOVE_TWEEN_ID = LuaUIUtils.TweenId("lotterySceneCameraMove")
local CAMERA_ROTATE_TWEEN_ID = LuaUIUtils.TweenId("lotterySceneCameraRotate")
local CAMERA_FOV_TWEEN_ID = LuaUIUtils.TweenId("lotterySceneCameraFov")
local CAMERA_ORTHOGRAPHIC_TWEEN_ID = LuaUIUtils.TweenId("lotterySceneCameraOrthographic")
local LotteryScene = Class.LightClass("LotteryScene", AvatarScene)

function LotteryScene:getAvatarManager()
	return self:getIndependentAvatarManager()
end

function LotteryScene:onStart()
	self._timelineSerial = 0
	self._activeTimelineSerial = nil
	self._destroyed = false
	self._avatarReady = false
	self._furnitureCameraActive = false
	self.gestures = {}
	self.cameraModes = {}
	self.dontSetCamera = true

	local globalTransform = self.scene and self.scene.transform:Find("Global")
	local reference = globalTransform and globalTransform:GetComponent("ObjectReference")

	if IsNil(reference) then
		logger:error("抽奖 UI 场景缺少 Global/ObjectReference, res=%s", tostring(self.resId))

		return
	end

	self:bindSceneReferences(reference, reference:GetRefValue("camera"), reference:GetRefValue("entityRootTransform"))

	self.nameObjectPool = {}
	self.previewSceneController = UIScenePreviewController.new(self)

	self:initCameraModes()
end

function LotteryScene:bindSceneReferences(reference, camera, entityRoot)
	self.objectReference = reference
	self.camera = camera
	self.entityRootTransform = entityRoot
	self.boyLight = reference:GetRefValue("boyLight")
	self.girlLight = reference:GetRefValue("girlLight")

	if NotNil(self.camera) then
		self.cameraPosition = self.camera.transform.position
		self.cameraRotation = self.camera.transform.rotation
		self.cameraLocalEulerAngles = self.camera.transform.localEulerAngles
		self.cameraFieldOfView = self.camera.fieldOfView
		self.cameraOrthographicSize = self.camera.orthographicSize
		self.cameraEnabled = self.camera.enabled
	else
		logger:error("抽奖 UI 场景缺少 camera, res=%s", tostring(self.resId))
	end

	if IsNil(self.entityRootTransform) then
		logger:error("抽奖 UI 场景缺少 entityRootTransform, res=%s", tostring(self.resId))
	end
end

function LotteryScene:switchSceneResource(resId, request, finished)
	local instantiatePriority, loadPriority = self:getResourceLoadPriorities()

	request.loadId = pg.global.resMgr:GetInstanceFromCacheByLua(resId, function(obj)
		request.loadId = nil

		if request.cancelled or self.expire or not self.enable then
			if NotNil(obj) then
				pg.global.resMgr:RemoveInstanceToCache(obj, true)
			end

			finished(false)

			return
		end

		local global = NotNil(obj) and obj.transform:Find("Global")
		local reference = global and global:GetComponent("ObjectReference")
		local camera = reference and reference:GetRefValue("camera")
		local entityRoot = reference and reference:GetRefValue("entityRootTransform")

		if not reference or IsNil(camera) or IsNil(entityRoot) then
			logger:error("抽奖切换场景加载失败或缺少相机、模型挂点, res=%s", tostring(resId))

			if NotNil(obj) then
				pg.global.resMgr:RemoveInstanceToCache(obj, true)
			end

			finished(false)

			return
		end

		obj.transform:SetParent(appFacade.uiManager.uiSceneRoot)

		local position = obj.transform.position

		obj.transform.position = Vector3.New(position.x, position.y + 500, position.z)

		local listeners = obj:GetComponentsInChildren(typeof(CS.AkAudioListener))

		for i = 0, (listeners and listeners.Length or 0) - 1 do
			listeners[i].enabled = false
		end

		local oldScene, oldResId = self.scene, self.resId

		self:stopCameraBlend()
		self:resetSingleCameraParam(oldScene)
		self:applySingleCameraParam(obj)

		for _, entity in pairs(self.entPool) do
			if NotNil(entity.eModel) and entity.eModel.transform.parent == self.entityRootTransform then
				entity.eModel:SetTransformParent(entityRoot, false)
			end
		end

		self.addIns[oldResId] = nil
		self.addIns[resId] = obj

		for index, id in ipairs(self.addRes) do
			if id == oldResId then
				self.addRes[index] = resId

				break
			end
		end

		self.resId, self.scene = resId, obj

		self:bindSceneReferences(reference, camera, entityRoot)
		oldScene:SetActiveEx(false)
		obj:SetActiveEx(true)
		self:switchLight()
		pg.global.resMgr:RemoveInstanceToCache(oldScene, true)
		finished(true)
	end, 1, nil, nil, false, instantiatePriority, loadPriority)
end

function LotteryScene:switchLight()
	AvatarScene.switchLight(self, true)

	local presetData = self.curEntityId and pg.game.avatar:getAvatarPresetData(self.curEntityId)

	if not presetData and (not self.curEntityId or not PetData[self.curEntityId]) then
		return
	end

	local body = presetData and tonumber(presetData.body)
	local isFemale = body and math.floor(body / 10) == 1

	if NotNil(self.boyLight) then
		self.boyLight.gameObject:SetActiveEx(not isFemale)
	end

	if NotNil(self.girlLight) then
		self.girlLight.gameObject:SetActiveEx(isFemale == true)
	end
end

function LotteryScene:setAvatarReady(ready)
	self._avatarReady = ready == true

	if not self._avatarReady or not self._playEntranceOnAvatarReady then
		return
	end

	self._playEntranceOnAvatarReady = false

	self:playEntranceTimeline()
end

function LotteryScene:isEntranceTimelinePlaying()
	return self._activeTimelineSerial ~= nil
end

function LotteryScene:hasEntranceTimeline()
	return self._entranceTimelineRes ~= nil
end

function LotteryScene:isEntranceTimelinePending()
	return self._playEntranceOnAvatarReady or self._playEntranceOnActive or self._activeTimelineSerial ~= nil and not self._entrancePlaybackStarted
end

function LotteryScene:rotatePreviewEntity(deltaAngle)
	if self._activeTimelineSerial then
		return
	end

	AvatarScene.rotatePreviewEntity(self, deltaAngle)
end

function LotteryScene:setPreviewAnimationKey(animKey)
	self._previewAnimationKey = animKey
end

function LotteryScene:playPreviewAnimation(entity)
	if not entity then
		return
	end

	if self._previewAnimationKey then
		entity:playAnimation(self._previewAnimationKey, true, nil, true, PlayableConst.AnimationLayer.HUMAN_LAYER_FULLBODY)

		return
	end

	self:playIdleAnimation(entity, 0)
end

function LotteryScene:restorePreviewAnimation()
	if self._activeTimelineSerial then
		return
	end

	local entity = self:getCurEntity()

	if not entity then
		return
	end

	self:runWhenAnimatorReady(entity, function()
		if self._destroyed or self._activeTimelineSerial or self:getCurEntity() ~= entity then
			return
		end

		self:playPreviewAnimation(entity)
	end)
end

function LotteryScene:resetPreviewEntity()
	local entity = self:getCurEntity()

	if not entity or IsNil(entity.eModel) or IsNil(self.entityRootTransform) then
		return
	end

	entity.eModel:SetTransformParent(self.entityRootTransform, false)
	entity.eModel:SetTransformLocalPosition()
	entity.eModel:SetTransformLocalRotation(0, 0, 0, 1)
	entity.eModel:SetTransformLocalScale()

	self._resultPreviewRotationRange = nil

	self:playPreviewAnimation(entity)
end

function LotteryScene:setResultPreviewTransform(transformData)
	local entity = self:getCurEntity()

	if not entity or IsNil(entity.eModel) or IsNil(self.entityRootTransform) or not transformData then
		return false
	end

	local position = transformData.position
	local rotation = transformData.rotation
	local scale = transformData.scale

	if not position or not rotation or not scale then
		return false
	end

	entity.eModel:SetTransformParent(self.entityRootTransform, false)
	entity.eModel:SetTransformLocalPosition(position[1], position[2], position[3])
	entity.eModel:SetTransformRotationByEulerAngle(rotation[1], rotation[2], rotation[3])
	entity.eModel:SetTransformLocalScale(scale[1], scale[2], scale[3])

	self._resultPreviewRotationRange = {
		min = rotation,
		max = transformData.maxRotation
	}

	return true
end

function LotteryScene:setEntranceTimeline(timelineRes, videoTimelineRes)
	videoTimelineRes = type(videoTimelineRes) == "string" and videoTimelineRes:match("^%s*(.-)%s*$") or ""

	local useVideoTracks = videoTimelineRes ~= "" and videoTimelineRes ~= "0"

	if useVideoTracks then
		timelineRes = videoTimelineRes
	elseif type(timelineRes) == "string" then
		timelineRes = timelineRes:match("^%s*(.-)%s*$")
	end

	if timelineRes == "" or timelineRes == "0" then
		timelineRes = nil
	end

	if self._entranceTimelineRes == timelineRes and (self._useEntranceVideoTracks or false) == useVideoTracks then
		return
	end

	self:stopEntranceTimeline()

	self._entranceTimelineRes = timelineRes
	self._useEntranceVideoTracks = useVideoTracks
end

function LotteryScene:setEntranceTimelineEndCallback(callback)
	self._entranceTimelineEndCallback = callback
end

function LotteryScene:setEntranceTimelineReadyCallback(callback)
	self._entranceTimelineReadyCallback = callback
end

function LotteryScene:beginTimelineCamera()
	if IsNil(self.camera) then
		return false
	end

	self:resetCamera()

	local vcManager = pg.global.cameraMgr.vcManager
	local rootGroup = vcManager and vcManager.rootGroup

	if not rootGroup then
		return false
	end

	if self.timelineRootGroup ~= rootGroup then
		self:endTimelineCamera()

		self.timelineRootGroup = rootGroup
		self.timelineOriginalOutputCamera = rootGroup.targetCamera
	end

	rootGroup.targetCamera = self.camera

	self:resetTimelineCameraBlend()

	return true
end

function LotteryScene:resetTimelineCameraBlend()
	local vcManager = pg.global.cameraMgr.vcManager
	local ownsOutput = vcManager and self.timelineRootGroup and vcManager.rootGroup == self.timelineRootGroup and self.timelineRootGroup.targetCamera == self.camera

	if ownsOutput and vcManager.rootCameraGroup then
		vcManager.rootCameraGroup:ResetBlendStack()
	end
end

function LotteryScene:stopCameraBlend()
	self.cameraBlendSerial = (self.cameraBlendSerial or 0) + 1
	self._cameraBlending = false
	self.timelineEndCameraPose = nil

	if IsNil(self.camera) then
		return
	end

	local cameraObject = self.camera.gameObject

	DoTweenAnimMgr.Kill(cameraObject, CAMERA_MOVE_TWEEN_ID, false)
	DoTweenAnimMgr.Kill(cameraObject, CAMERA_ROTATE_TWEEN_ID, false)
	DoTweenAnimMgr.Kill(cameraObject, CAMERA_FOV_TWEEN_ID, false)
	DoTweenAnimMgr.Kill(cameraObject, CAMERA_ORTHOGRAPHIC_TWEEN_ID, false)
end

function LotteryScene:releaseTimelineCamera()
	self:resetTimelineCameraBlend()

	local rootGroup = self.timelineRootGroup

	if rootGroup and rootGroup.targetCamera == self.camera then
		rootGroup.targetCamera = self.timelineOriginalOutputCamera
	end

	self.timelineRootGroup = nil
	self.timelineOriginalOutputCamera = nil
end

function LotteryScene:finishTimelineCamera()
	if IsNil(self.camera) then
		self:endTimelineCamera()

		return
	end

	self:stopCameraBlend()

	self.timelineEndCameraPose = {
		position = self.camera.transform.position,
		localRotation = self.camera.transform.localRotation,
		fieldOfView = self.camera.fieldOfView,
		orthographicSize = self.camera.orthographicSize
	}

	self:releaseTimelineCamera()
	self.camera.gameObject:SetActiveEx(true)

	self.camera.enabled = self.cameraEnabled
	self.camera.transform.position = self.timelineEndCameraPose.position
	self.camera.transform.localRotation = self.timelineEndCameraPose.localRotation
	self.camera.fieldOfView = self.timelineEndCameraPose.fieldOfView
	self.camera.orthographicSize = self.timelineEndCameraPose.orthographicSize
end

function LotteryScene:blendTimelineCameraToDefault()
	local pose = self.timelineEndCameraPose

	if not pose or IsNil(self.camera) then
		self:resetCamera()

		return
	end

	self.timelineEndCameraPose = nil

	local camera = self.camera

	camera.transform.position = pose.position
	camera.transform.localRotation = pose.localRotation
	camera.fieldOfView = pose.fieldOfView
	camera.orthographicSize = pose.orthographicSize
	self._cameraBlending = true

	local serial = self.cameraBlendSerial
	local ease = CS.DG.Tweening.Ease.__CastFrom(1)

	DoTweenAnimMgr.GlobalMove(camera.transform, CAMERA_MOVE_TWEEN_ID, self.cameraPosition, CAMERA_BLEND_DURATION, 0, ease, nil, function()
		if self.cameraBlendSerial == serial then
			self:resetCamera()
		end
	end)
	DoTweenAnimMgr.Rotate(camera.transform, CAMERA_ROTATE_TWEEN_ID, self.cameraLocalEulerAngles, CAMERA_BLEND_DURATION, 0, ease, nil)
	DoTweenAnimMgr.Scalar(camera.transform, CAMERA_FOV_TWEEN_ID, pose.fieldOfView, self.cameraFieldOfView, CAMERA_BLEND_DURATION, 0, ease, function(value)
		if self.cameraBlendSerial == serial and NotNil(self.camera) then
			self.camera.fieldOfView = value
		end
	end)
	DoTweenAnimMgr.Scalar(camera.transform, CAMERA_ORTHOGRAPHIC_TWEEN_ID, pose.orthographicSize, self.cameraOrthographicSize, CAMERA_BLEND_DURATION, 0, ease, function(value)
		if self.cameraBlendSerial == serial and NotNil(self.camera) then
			self.camera.orthographicSize = value
		end
	end)
end

function LotteryScene:endTimelineCamera()
	self:releaseTimelineCamera()
	self:resetCamera()
end

function LotteryScene:resetCamera()
	self:stopCameraBlend()

	self._furnitureCameraActive = false

	if IsNil(self.camera) then
		return
	end

	self.camera.gameObject:SetActiveEx(true)

	self.camera.enabled = self.cameraEnabled

	if self.cameraPosition then
		self.camera.transform.position = self.cameraPosition
	end

	if self.cameraRotation then
		self.camera.transform.rotation = self.cameraRotation
	end

	if self.cameraFieldOfView then
		self.camera.fieldOfView = self.cameraFieldOfView
	end

	if self.cameraOrthographicSize then
		self.camera.orthographicSize = self.cameraOrthographicSize
	end
end

function LotteryScene:getCameraBlendDuration(blendDuration)
	local configuredDuration = tonumber(blendDuration)

	return configuredDuration and configuredDuration >= 0 and configuredDuration or CAMERA_BLEND_DURATION
end

function LotteryScene:getFurnitureCameraPose(furniturePos)
	if not Utils.isTable(furniturePos) then
		return nil, nil
	end

	local position = furniturePos.position or furniturePos.pos
	local rotation = furniturePos.rotation or furniturePos.rot

	if not position then
		if Utils.isTable(furniturePos[1]) then
			position = furniturePos[1]
			rotation = rotation or furniturePos[2]
		else
			position = furniturePos
		end
	end

	if not Utils.isTable(position) then
		return nil, nil
	end

	local positionX = tonumber(position[1])
	local positionY = tonumber(position[2])
	local positionZ = tonumber(position[3])

	if not positionX or not positionY or not positionZ then
		return nil, nil
	end

	local targetRotation

	if Utils.isTable(rotation) then
		local rotationX = tonumber(rotation[1])
		local rotationY = tonumber(rotation[2])
		local rotationZ = tonumber(rotation[3])

		if rotationX and rotationY and rotationZ then
			targetRotation = Vector3.New(rotationX, rotationY, rotationZ)
		end
	end

	return Vector3.New(positionX, positionY, positionZ), targetRotation
end

function LotteryScene:blendCameraToFurniture(furniturePos, blendDuration)
	if IsNil(self.camera) then
		return false
	end

	local targetPosition, targetRotation = self:getFurnitureCameraPose(furniturePos)

	if not targetPosition then
		return false
	end

	local cameraParent = self.camera.transform.parent

	if NotNil(cameraParent) then
		targetPosition = cameraParent:TransformPoint(targetPosition)
	end

	self:stopCameraBlend()

	self._furnitureCameraActive = true

	local duration = self:getCameraBlendDuration(blendDuration)

	self._furnitureCameraBlendDuration = duration

	local ease = CS.DG.Tweening.Ease.__CastFrom(1)

	DoTweenAnimMgr.GlobalMove(self.camera.transform, CAMERA_MOVE_TWEEN_ID, targetPosition, duration, 0, ease, nil, nil)

	if targetRotation then
		DoTweenAnimMgr.Rotate(self.camera.transform, CAMERA_ROTATE_TWEEN_ID, targetRotation, duration, 0, ease, nil)
	end

	return true
end

function LotteryScene:blendFurnitureCameraToDefault(finished)
	if not self._furnitureCameraActive or IsNil(self.camera) then
		return false
	end

	self:stopCameraBlend()

	self._furnitureCameraActive = false

	local serial = self.cameraBlendSerial
	local duration = self:getCameraBlendDuration(self._furnitureCameraBlendDuration)

	self._furnitureCameraBlendDuration = nil

	local ease = CS.DG.Tweening.Ease.__CastFrom(1)

	DoTweenAnimMgr.GlobalMove(self.camera.transform, CAMERA_MOVE_TWEEN_ID, self.cameraPosition, duration, 0, ease, nil, function()
		if self.cameraBlendSerial == serial then
			self:resetCamera()

			if finished then
				finished()
			end
		end
	end)
	DoTweenAnimMgr.Rotate(self.camera.transform, CAMERA_ROTATE_TWEEN_ID, self.cameraLocalEulerAngles, duration, 0, ease, nil)

	return true
end

function LotteryScene:setRewardShowFootprintPreview(active)
	local entity = self:getCurEntity()

	if not entity then
		return
	end

	if active == true then
		entity:playAnimation(PlayableConst.Walk, true, nil, false, PlayableConst.AnimationLayer.HUMAN_LAYER_FULLBODY)
	else
		self:restorePreviewAnimation()
	end
end

function LotteryScene:getValidEntranceTimelineEntities()
	local context = self._entranceTimelineContext
	local source = context and context.sourceEntity
	local actor = context and context.timelineEntity

	if source and source == self:getCurEntity() and NotNil(source.eModel) and actor and NotNil(actor.eModel) then
		return source, actor
	end
end

function LotteryScene:onEntranceTimelineCreated(cutscene, timelineSerial)
	if timelineSerial ~= self._activeTimelineSerial or self._destroyed then
		return
	end

	self._entranceCutscene = cutscene

	if self._useEntranceVideoTracks then
		local root = cutscene.cutscene.prefabRoot
		local director = NotNil(root) and root:GetComponent(typeof(CS.UnityEngine.Playables.PlayableDirector))

		if not director or IsNil(director) or IsNil(director.playableAsset) then
			logger:error("抽奖剧情视频 Timeline 缺少 PlayableDirector 或轨道资源: %s", tostring(self._entranceTimelineRes))
			self:stopEntranceTimeline()

			return
		end

		director:CheckGroupTrackCondition()

		return
	end

	if not self:getValidEntranceTimelineEntities() then
		self:stopEntranceTimeline()

		return
	end

	local presetData = self:getPresetData()
	local body = presetData and tonumber(presetData.body)
	local isFemale = body == nil or math.floor(body / 10) == 1

	cutscene.cutscene:SetGroupActiveWithName("BOY", not isFemale)
	cutscene.cutscene:SetGroupActiveWithName("GIRL", isFemale)
	self:bindEntranceEffectCamera(cutscene, timelineSerial)
end

function LotteryScene:bindEntranceEffectCamera(cutscene, timelineSerial)
	if self._destroyed or self._useEntranceVideoTracks or self._activeTimelineSerial ~= timelineSerial or self._entranceCutscene ~= cutscene then
		return
	end

	local rootObject = cutscene.cutscene and cutscene.cutscene.rootObject

	if NotNil(rootObject) and NotNil(self.camera) then
		pgUtils.SetAllEffLodCamera(rootObject.transform, self.camera)
	end
end

function LotteryScene:createEntranceTimelineEntity(sourceEntity)
	local sourceAvatarManager = self:getAvatarManager()
	local success, customData = pcall(function()
		sourceAvatarManager:SetAvatarInstance(sourceEntity.eModel)
		sourceAvatarManager:InitAvatarPart()

		return sourceAvatarManager:GetCustomDataString()
	end)

	if not success or string.isNilOrEmpty(customData) then
		logger:error("抽奖 Timeline 获取当前面容失败: %s", tostring(customData))

		return nil
	end

	local timelineContext = {
		sourceEntity = sourceEntity
	}
	local initialized, result = pcall(function()
		local avatarManager = AvatarManager.CreatePreviewManager()

		timelineContext.avatarManager = avatarManager

		avatarManager:InitWorkSpace(pg.game.avatar:getPresetKey(sourceEntity), sourceEntity.templateId, "")

		local timelineEntity = ClientVirtualEntityUtils.copySimpleVirtualPlayerFrom({
			syncLoad = true,
			isIgnoreEffectLod = true,
			copyEntity = sourceEntity,
			avatarManager = avatarManager
		})

		timelineContext.timelineEntity = timelineEntity

		if not timelineEntity or IsNil(timelineEntity.eModel) then
			return false
		end

		timelineEntity.eModel:SetModelVisible(false)
		avatarManager:SetAvatarInstance(timelineEntity.eModel)
		avatarManager:InitAvatarPart()

		local modelView = timelineEntity.eModel.modelModelView

		modelView.modelInfo:ParseCustomData(customData)
		modelView.modelInfo:ProcessCustomData()
		modelView:RefreshMakeup()

		return true
	end)

	if not initialized or not result then
		self:destroyEntranceTimelineEntity(timelineContext)
		logger:error("抽奖 Timeline 初始化面容失败: %s", tostring(result))

		return nil
	end

	return timelineContext
end

function LotteryScene:destroyEntranceTimelineEntity(timelineContext)
	if not timelineContext or timelineContext.destroyed then
		return
	end

	timelineContext.destroyed = true

	local timelineEntity = timelineContext.timelineEntity

	timelineContext.timelineEntity = nil

	if timelineEntity then
		timelineEntity:destroy()
	end

	local avatarManager = timelineContext.avatarManager

	timelineContext.avatarManager = nil

	if avatarManager then
		avatarManager:ReleasePreviewManager()
	end

	local sourceEntity = timelineContext.sourceEntity

	timelineContext.sourceEntity = nil

	if sourceEntity and sourceEntity == self:getCurEntity() and NotNil(sourceEntity.eModel) then
		sourceEntity.eModel:SetModelVisible(true)
	end
end

function LotteryScene:waitForEntranceTimelineStart(cutscene, timelineSerial, start)
	if timelineSerial ~= self._activeTimelineSerial or self._entranceCutscene ~= cutscene then
		if cutscene then
			pg.game.cutscene:stopCutscene(cutscene.id)
		end

		return
	end

	local function startCurrent()
		if not self.enable or self._destroyed or self._activeTimelineSerial ~= timelineSerial or self._entranceCutscene ~= cutscene or self._entrancePlaybackStarted then
			return
		end

		if not self._useEntranceVideoTracks then
			local source, actor = self:getValidEntranceTimelineEntities()

			if not source then
				self:stopEntranceTimeline()

				return
			end

			if not self:beginTimelineCamera() then
				logger:error("抽奖入场 Timeline 无法接管场景相机, timeline=%s", tostring(self._entranceTimelineRes))
				self:stopEntranceTimeline()

				return
			end

			actor.eModel:SetModelVisible(true)
			source.eModel:SetModelVisible(false)
		end

		self._entrancePlaybackStarted = true

		start()
	end

	if self._entranceTimelineReadyCallback then
		self._entranceTimelineReadyCallback(startCurrent)
	else
		startCurrent()
	end
end

function LotteryScene:onEntranceTimelineEnd(timelineSerial, timelineContext)
	if timelineSerial ~= self._activeTimelineSerial then
		self:destroyEntranceTimelineEntity(timelineContext)

		return
	end

	self._entranceCutscene = nil
	self._activeTimelineSerial = nil
	self._entranceTimelineContext = nil

	if self._entranceTimelineEndCallback then
		self._entranceTimelineEndCallback()
	end

	if not timelineContext then
		return
	end

	local cameraBlendSerial

	if self.timelineRootGroup then
		self:finishTimelineCamera()

		cameraBlendSerial = self.cameraBlendSerial
	else
		self:endTimelineCamera()
	end

	TimerManager.addNextFrameCb(function()
		self:destroyEntranceTimelineEntity(timelineContext)

		if self._destroyed or self._activeTimelineSerial then
			return
		end

		if cameraBlendSerial and self.cameraBlendSerial == cameraBlendSerial then
			self:blendTimelineCameraToDefault()
		end

		self:resetPreviewEntity()
	end)
end

function LotteryScene:prepareEntranceTimelineEntity()
	local sourceEntity = self:getCurEntity()

	if not sourceEntity or IsNil(sourceEntity.eModel) then
		return nil
	end

	local timelineContext = self:createEntranceTimelineEntity(sourceEntity)

	if not timelineContext then
		return nil
	end

	local timelineEntity = timelineContext.timelineEntity

	timelineEntity:setModelLayer(ClientConst.LayerDefine.LAYER_UI_SCENE)
	timelineEntity:setLodTickEnable(Const.LOD_TICK_KEY.CASHSHOP, false)
	timelineEntity.eModel:SetTransformParent(self.entityRootTransform, false)
	timelineEntity.eModel:SetTransformLocalPosition()
	timelineEntity.eModel:SetTransformLocalRotation(0, 0, 0, 1)
	timelineEntity.eModel:SetTransformLocalScale()

	timelineEntity.eModel.enableCameraHitCheck = false

	timelineEntity:setDisableEffectLod(true)
	timelineEntity.eModel:SetModelVisible(false)

	return timelineContext
end

function LotteryScene:playEntranceTimeline()
	local timelineRes = self._entranceTimelineRes

	if not timelineRes then
		return false
	end

	local useVideoTracks = self._useEntranceVideoTracks

	if not useVideoTracks and not self._avatarReady then
		self._playEntranceOnAvatarReady = true

		return true
	end

	if not self.enable then
		self._playEntranceOnActive = true

		return true
	end

	self._playEntranceOnActive = false

	self:stopEntranceTimeline()

	local timelineContext, position, rotation

	if not useVideoTracks then
		if IsNil(self.camera) or IsNil(self.entityRootTransform) then
			logger:error("抽奖入场 Timeline 播放条件不足, timeline=%s", tostring(timelineRes))

			return false
		end

		timelineContext = self:prepareEntranceTimelineEntity()

		if not timelineContext then
			return false
		end

		position = self.entityRootTransform.position
		rotation = self.entityRootTransform.rotation
	end

	self._timelineSerial = (self._timelineSerial or 0) + 1

	local timelineSerial = self._timelineSerial

	self._activeTimelineSerial = timelineSerial
	self._entrancePlaybackStarted = false
	self._entranceTimelineContext = timelineContext

	local cutscene = pg.game.cutscene:playCutscene(self.name .. "EntranceTimeline" .. tostring(timelineSerial), timelineRes, position, rotation, nil, true, {
		applySoundListener = false,
		keepPrefabTrans = useVideoTracks,
		uiVisibilityHandledByCaller = useVideoTracks,
		bindEntity = timelineContext and timelineContext.timelineEntity,
		createCallback = function(createdCutscene)
			self:onEntranceTimelineCreated(createdCutscene, timelineSerial)
		end,
		waitForStart = function(createdCutscene, start)
			self:waitForEntranceTimelineStart(createdCutscene, timelineSerial, start)
		end,
		endCallback = function()
			self:onEntranceTimelineEnd(timelineSerial, timelineContext)
		end
	}, nil, function(startedCutscene)
		self:bindEntranceEffectCamera(startedCutscene, timelineSerial)
	end)

	if not cutscene then
		self._activeTimelineSerial = nil
		self._entranceTimelineContext = nil

		self:destroyEntranceTimelineEntity(timelineContext)
		logger:error("抽奖入场 Timeline 创建失败, timeline=%s", tostring(timelineRes))

		return false
	end

	if self._activeTimelineSerial == timelineSerial then
		self._entranceCutscene = cutscene

		return true
	end

	return false
end

function LotteryScene:stopEntranceTimeline(blendCamera)
	local hadPendingTimeline = self._activeTimelineSerial ~= nil or self._playEntranceOnActive == true or self._playEntranceOnAvatarReady == true

	self._playEntranceOnActive = false
	self._playEntranceOnAvatarReady = false

	local cutscene = self._entranceCutscene
	local timelineContext = self._entranceTimelineContext
	local shouldBlendCamera = blendCamera == true and cutscene ~= nil and self.timelineRootGroup ~= nil and not self._destroyed

	self._entranceCutscene = nil
	self._entranceTimelineContext = nil
	self._activeTimelineSerial = nil

	local cameraBlendSerial

	if shouldBlendCamera then
		self:finishTimelineCamera()

		cameraBlendSerial = self.cameraBlendSerial
	end

	if cutscene then
		pg.game.cutscene:stopCutscene(cutscene.id)
	end

	self:destroyEntranceTimelineEntity(timelineContext)

	if cameraBlendSerial then
		TimerManager.addNextFrameCb(function()
			if self._destroyed or not self.enable or self._activeTimelineSerial or self.cameraBlendSerial ~= cameraBlendSerial then
				return
			end

			self:blendTimelineCameraToDefault()
		end)
	elseif not blendCamera or not self.timelineEndCameraPose and not self._cameraBlending then
		self:endTimelineCamera()
	end

	self:resetPreviewEntity()

	if hadPendingTimeline and self._entranceTimelineEndCallback then
		self._entranceTimelineEndCallback()
	end
end

function LotteryScene:onActiveChanged(active)
	if active then
		self:resetCamera()

		if self._playEntranceOnActive then
			self:playEntranceTimeline()
		end

		return
	end

	self:stopEntranceTimeline()
end

function LotteryScene:onDestroy()
	local avatarMgr = self:getAvatarManager()

	self._destroyed = true

	self:stopEntranceTimeline()

	self._playEntranceOnAvatarReady = false
	self._avatarReady = false

	self:destroyPreviewController()

	pg.game.avatar.eyeNormalFixEntity = nil

	if avatarMgr then
		if avatarMgr.ClearCachedAvatarCustomData then
			avatarMgr:ClearCachedAvatarCustomData()
		end

		if avatarMgr.ClearCachedAvatarHairCustomData then
			avatarMgr:ClearCachedAvatarHairCustomData()
		end

		avatarMgr:ClearAvatar()
		avatarMgr:ClearRuntimeDataPool()
	end

	if pg.me then
		ClientModelUtils.refreshAvatarMakeup(pg.me)
	end

	self._entranceTimelineRes = nil
	self._entranceTimelineReadyCallback = nil
	self._entranceTimelineEndCallback = nil
	self._previewAnimationKey = nil
	self.camera = nil
	self.cameraPosition = nil
	self.cameraRotation = nil
	self.cameraLocalEulerAngles = nil
	self.cameraFieldOfView = nil
	self.cameraOrthographicSize = nil
	self.cameraEnabled = nil
	self.entityRootTransform = nil
	self.objectReference = nil
end

return LotteryScene
