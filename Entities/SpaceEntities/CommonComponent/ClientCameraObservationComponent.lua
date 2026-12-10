-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientCameraObservationComponent.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local ClientConst = require("Const.ClientConst")
local CameraObservationConst = require("Common.Const.CameraObservationConst")
local EntityCacheValueUtils = require("Common.Utils.EntityCacheValueUtils")
local BLOCK_MASK = bit.bor(bit.lshift(1, ClientConst.LayerDefine.LAYER_GROUND), bit.lshift(1, ClientConst.LayerDefine.LAYER_WALL), bit.lshift(1, ClientConst.LayerDefine.LAYER_DEFAULT))
local ClientCameraObservationComponent = Class.Component("ClientCameraObservationComponent")

function ClientCameraObservationComponent:start()
	self:refreshCameraObservation()
end

function ClientCameraObservationComponent:EVENT_EnterScene()
	self:refreshCameraObservation()
end

function ClientCameraObservationComponent:onEnterSpace()
	self:refreshCameraObservation()
end

function ClientCameraObservationComponent:EVENT_OnEntityCacheValChanged(key)
	if key == CameraObservationConst.CONFIG_CACHE_KEY then
		self:refreshCameraObservation()
	end
end

function ClientCameraObservationComponent:refreshCameraObservation()
	local config = EntityCacheValueUtils.getCacheValue(self, CameraObservationConst.CONFIG_CACHE_KEY)
	local distance = type(config) == "table" and config.distance

	if type(distance) ~= "number" or distance ~= distance or distance <= 0 or distance >= math.huge or not self.space or self.isInScene == false then
		self:stopCameraObservation()

		return
	end

	self._cameraObservationConfig = config
	self._cameraObservationLastReportTime = nil

	if self._cameraObservationTimerId then
		return
	end

	local camera = pg.game and pg.game.camera

	if not camera then
		return
	end

	self._cameraObservationPoint = self._cameraObservationPoint or Vector3.New(0, 0, 0)
	self._cameraObservationCamera = camera
	self._cameraObservationTimerId = camera:addLateUpdateTimer(function()
		self:updateCameraObservation()
	end)
end

function ClientCameraObservationComponent:isVisibleInObservationCamera(player, camera)
	local config = self._cameraObservationConfig

	if self.destroyed or self.isInScene == false or self.active == false or self.visible == false or not self:isAlive() or player.space ~= self.space or config.excludeEggMode and player:isControllingEgg() then
		return false
	end

	local observer = pg.pawn or player

	if observer.space ~= self.space or not observer:isAlive() then
		return false
	end

	local observerPos = observer:getPosition()
	local targetPos = self:getPosition()
	local dx = observerPos[1] - targetPos[1]
	local dy = observerPos[2] - targetPos[2]
	local dz = observerPos[3] - targetPos[3]
	local distance = config.distance

	if dx * dx + dy * dy + dz * dz > distance * distance then
		return false
	end

	if not camera or camera.enableWorldCamera == false then
		return false
	end

	local cameraMgr = pg.global and pg.global.cameraMgr
	local worldCamera = cameraMgr and cameraMgr.worldCameraInst

	if IsNil(worldCamera) or not worldCamera.isActiveAndEnabled then
		return false
	end

	if self._cameraObservationWorldCamera ~= worldCamera or IsNil(self._cameraObservationCameraData) then
		self._cameraObservationWorldCamera = worldCamera
		self._cameraObservationCameraData = worldCamera:GetComponent("XCameraData")
	end

	local cameraData = self._cameraObservationCameraData

	if IsNil(cameraData) or not cameraData.enableRender then
		return false
	end

	local height = self:getRealHeight()
	local point = self._cameraObservationPoint
	local cameraPos = camera:getCameraPosition()

	for i = 1, 2 do
		Vector3.Set(point, targetPos[1], targetPos[2] + height * (i == 1 and 0.5 or 0.9), targetPos[3])

		if camera:checkInViewportFull(point) then
			local rayLength = Vector3.Distance(cameraPos, point)

			if rayLength <= 0.001 or not pgUtils.IsBlocked(cameraPos, point, rayLength, BLOCK_MASK) then
				return true
			end
		end
	end

	return false
end

function ClientCameraObservationComponent:updateCameraObservation()
	local player = pg.me

	if not player or not player.isMainPlayer or player.space ~= self.space then
		self._cameraObservationLastVisible = nil
		self._cameraObservationLastReportTime = nil

		return
	end

	local visible = self:isVisibleInObservationCamera(player, self._cameraObservationCamera)
	local now = Time.secondCache

	if self._cameraObservationReportPlayerId ~= player.id or self._cameraObservationLastVisible ~= visible or not self._cameraObservationLastReportTime or now - self._cameraObservationLastReportTime >= CameraObservationConst.HEARTBEAT_INTERVAL then
		player:serverMsg("RPC_CS_ReportCameraObservation", self.actorId, visible)

		self._cameraObservationReportPlayerId = player.id
		self._cameraObservationLastVisible = visible
		self._cameraObservationLastReportTime = now
	end
end

function ClientCameraObservationComponent:stopCameraObservation()
	local player = pg.me

	if self._cameraObservationLastVisible and player and player.id == self._cameraObservationReportPlayerId and player.space == self.space then
		player:serverMsg("RPC_CS_ReportCameraObservation", self.actorId, false)
	end

	local camera = self._cameraObservationCamera

	if self._cameraObservationTimerId and camera then
		camera:removeLateUpdateTimer(self._cameraObservationTimerId)
	end

	self._cameraObservationTimerId = nil
	self._cameraObservationCamera = nil
	self._cameraObservationWorldCamera = nil
	self._cameraObservationCameraData = nil
	self._cameraObservationConfig = nil
	self._cameraObservationLastVisible = nil
	self._cameraObservationLastReportTime = nil
	self._cameraObservationReportPlayerId = nil
end

function ClientCameraObservationComponent:EVENT_LeaveScene()
	self:stopCameraObservation()
end

function ClientCameraObservationComponent:onLeaveSpace()
	self:stopCameraObservation()
end

function ClientCameraObservationComponent:destroy()
	self:stopCameraObservation()
end

return ClientCameraObservationComponent
