-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Evolution\\EvolutionScene.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ID_EVO_SCENE_MOVE_CAMERA = "evoSceneMoveCamera"
local EvolutionScene = Class.LightClass("EvolutionScene")

function EvolutionScene:ctor(resId, pos, rot, isolateWorldCamera)
	self.resId = resId
	self.pos = pos
	self.rot = rot
	self.isolateWorldCamera = isolateWorldCamera == true
end

function EvolutionScene:startLoad(callback)
	local extraData = {
		dontDestroy = true
	}

	self._closed = false
	self._loadedCallback = callback
	extraData.createCallback = CallbackHandler(self, "onCutscenePrefabReady")

	local scene = pg.game.cutscene:playCutscene(self.resId, self.resId, self.pos, self.rot, nil, nil, extraData)

	if not self._closed then
		self.scene = scene
	end

	if self.isolateWorldCamera and not scene then
		error("EvolutionScene failed to create isolated scene: " .. self.resId)
	end
end

function EvolutionScene:onCutscenePrefabReady(scene)
	if self._closed then
		return
	end

	self.scene = scene

	if self.isolateWorldCamera then
		self:onSceneCreated(scene)
	end

	local callback = self._loadedCallback

	self._loadedCallback = nil

	self:onCutsceneLoaded(callback)
end

function EvolutionScene:onSceneCreated(scene)
	self.scene = scene

	local cutscene = scene and scene.cutscene
	local root = cutscene and cutscene.prefabRoot

	if IsNil(root) then
		return
	end

	local objectReference = root:GetComponent("ObjectReference")
	local renderCamera = objectReference:GetRefValue("camera001Camera")
	local refCamera = objectReference:GetRefValue("gameObjectRefVirtualCameraBehavior")

	refCamera.enabled = false
	self.renderCamera = renderCamera

	local streamingType = typeof(CS.UnityEngine.StreamingController)

	self.streamingController = self.renderCamera:GetComponent(streamingType)

	if IsNil(self.streamingController) then
		self.streamingController = self.renderCamera.gameObject:AddComponent(streamingType)
	end

	self.streamingController.enabled = true
end

function EvolutionScene:destroy()
	self._closed = true
	self._loadedCallback = nil
	self._pendingCameraTargetOffset = nil

	local scene = self.scene

	self.scene = nil
	self.mainCamera = nil
	self.cameraTarget = nil

	if self.isolateWorldCamera then
		local root = scene and scene.cutscene and scene.cutscene.prefabRoot

		if not IsNil(root) then
			root.gameObject:SetActiveEx(false)
		end

		if not IsNil(self.streamingController) then
			self.streamingController.enabled = false
		end
	end

	if scene then
		scene:destroy()
	end

	self.renderCamera = nil
	self.streamingController = nil
end

function EvolutionScene:onCutsceneLoaded(cb)
	self:initMainCamera()

	if cb then
		cb()
	end
end

function EvolutionScene:initMainCamera()
	local cutscene = self.scene and self.scene.cutscene
	local root = cutscene and cutscene.prefabRoot

	if IsNil(root) then
		return
	end

	local objectReference = root:GetComponent("ObjectReference")

	if objectReference then
		self.mainCamera = objectReference:GetRefValue("mainCamera")
		self.cameraTarget = objectReference:GetRefValue("cameraTarget")
	end

	if self._pendingCameraTargetOffset then
		self:setCameraTarget(self._pendingCameraTargetOffset)
	end
end

function EvolutionScene:setCameraOffset(offSet)
	if self.mainCamera then
		local oriPos = self.mainCamera.transform.position
		local newPos = oriPos + offSet

		self.mainCamera.transform.position = newPos
	end
end

function EvolutionScene:setCameraTarget(offset)
	if not self.cameraTarget then
		self._pendingCameraTargetOffset = offset

		return
	end

	self._pendingCameraTargetOffset = nil

	local oriPos = self.cameraTarget.transform.position

	self.cameraTarget.transform.position = oriPos + offset
end

function EvolutionScene:tweenMoveCamera(moveDelta)
	if not moveDelta or IsNil(self.mainCamera) then
		return
	end

	local cameraTs = self.mainCamera.transform
	local oriPos = cameraTs.position
	local targetPos = oriPos + moveDelta

	DoTweenAnimMgr.GlobalMove(cameraTs, LuaUIUtils.TweenId(ID_EVO_SCENE_MOVE_CAMERA), targetPos, 0.75, 0, CS.DG.Tweening.Ease.__CastFrom(6), nil, nil, false)
end

return EvolutionScene
