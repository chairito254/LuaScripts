-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Instrument\\InstrumentPlacementSystem.lua

local SystemBase = require("GameApp.Core.SystemBase")
local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local CallbackHandlerNoGC = require("Core.Common.CallbackHandlerNoGC")
local ClientConst = require("Const.ClientConst")
local ClientUtils = require("Utils.ClientUtils")
local VirtualEntUtils = require("Common.Utils.VirtualEntUtils")
local PhysicsUtils = require("Common.Utils.PhysicsUtils")
local TimerManager = require("Core.Timer.TimerManager")
local MusicianUtils = require("Common.Utils.MusicianUtils")
local Utils = require("Common.Utils.Utils")
local musicianMusicInstrumentData = require("Data.musician_music_instrument_data")
local Vector3 = Vector3
local InstrumentPlacementSystem = Class.LightClass("InstrumentPlacementSystem", SystemBase)
local PLACE_HEIGHT_LIMIT = 20
local PLACE_GROUND_GAP = 0.05
local DEFAULT_PLACE_ANGLE = 45
local PLACE_HEIGHT_TOLERANCE = 0.4
local TRANSFORM_EPSILON = 0.0001
local PREVIEW_TICK_INTERVAL = 0.05
local OVERLAP_LAYER_MASK = bit.lshift(1, ClientConst.LayerDefine.LAYER_DEFAULT) + bit.lshift(1, ClientConst.LayerDefine.LAYER_WALL) + bit.lshift(1, ClientConst.LayerDefine.LAYER_AIR_WALL) + bit.lshift(1, ClientConst.LayerDefine.LAYER_ENTITY) + bit.lshift(1, ClientConst.LayerDefine.LAYER_PET) + bit.lshift(1, ClientConst.LayerDefine.LAYER_PLAYER) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NOCLIMB) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NOACROSS) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NO_CLIMBING_SCENE)
local OVERLAP_LAYER_MASK_WITHOUT_PLAYER = bit.lshift(1, ClientConst.LayerDefine.LAYER_DEFAULT) + bit.lshift(1, ClientConst.LayerDefine.LAYER_WALL) + bit.lshift(1, ClientConst.LayerDefine.LAYER_AIR_WALL) + bit.lshift(1, ClientConst.LayerDefine.LAYER_ENTITY) + bit.lshift(1, ClientConst.LayerDefine.LAYER_PET) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NOCLIMB) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NOACROSS) + bit.lshift(1, ClientConst.LayerDefine.LAYER_NO_CLIMBING_SCENE)

local function getInstrumentConfig(instrumentId)
	local instrumentData = musicianMusicInstrumentData[instrumentId]

	if not instrumentData then
		return nil, nil
	end

	return instrumentData, instrumentData.instrumentModel
end

local function isValidModelResId(modelResId)
	return type(modelResId) == "string" and not string.isNilOrEmpty(modelResId)
end

local function getPreviewVisualTransform(config)
	local player = pg.me

	if not player then
		return nil, nil
	end

	local playerRotation = player:getRotation()
	local forward = playerRotation:Forward()

	forward.y = 0

	if Vector3.SqrMagnitude(forward) <= 0.0001 then
		forward = Vector3.constForward
	else
		forward:Normalize()
	end

	local playerPos = player:getPosition()
	local placementDistance = MusicianUtils.getPlacementDistance(config)
	local right = playerRotation * Vector3.right

	right.y = 0

	if Vector3.SqrMagnitude(right) <= 0.0001 then
		right = Vector3.constRight
	else
		right:Normalize()
	end

	local targetPos = playerPos + forward * placementDistance + right * (config.xOffset or 0)

	targetPos.y = playerPos.y

	local rotation = playerRotation:Clone() * Quaternion.AngleAxis(180, Vector3.up)
	local heightLimit = config.placeHeightLimit or PLACE_HEIGHT_LIMIT
	local maxAngle = config.placeAngle or DEFAULT_PLACE_ANGLE

	return targetPos, rotation, forward, right, playerPos, placementDistance, heightLimit, maxAngle
end

local function getPlacementBoundSize(config)
	if config.boundSize then
		return config.boundSize
	end

	local needArea = config.needArea

	if needArea and needArea[1] == 1 then
		return {
			needArea[3] or 1,
			needArea[2] or 1
		}
	end

	if needArea and needArea[1] == 2 then
		local diameter = (needArea[2] or 0.5) * 2

		return {
			diameter,
			diameter
		}
	end

	return {
		1,
		1
	}
end

local function getPlacementModelHeight(config)
	return config.modelHeight or 1.5
end

local function checkPlacementGround(placementSystem, config, targetPos, forward, right, playerY, heightLimit, maxAngle)
	local boundSize = getPlacementBoundSize(config)
	local scale = config.prefabScale or 1
	local halfRight = (boundSize[1] or 1) * scale * 0.5
	local halfForward = (boundSize[2] or 1) * scale * 0.5
	local sampleOffsets = {
		Vector3.zero,
		right * halfRight + forward * halfForward,
		right * halfRight - forward * halfForward,
		right * -halfRight + forward * halfForward,
		right * -halfRight - forward * halfForward
	}

	for _, offset in ipairs(sampleOffsets) do
		local samplePos = targetPos + offset
		local raycastPos = samplePos + Vector3.constUp * (heightLimit + 0.5)
		local hitInfo, succ = placementSystem:getPlaceRaycast(raycastPos, Vector3.constDown, heightLimit * 2 + 0.5)

		if not succ or not hitInfo or not hitInfo.normal then
			return false
		end

		local heightInvalid = math.abs(hitInfo.point.y - playerY) > PLACE_HEIGHT_TOLERANCE
		local slopeInvalid = maxAngle < Vector3.Angle(hitInfo.normal, Vector3.constUp)

		if heightInvalid or slopeInvalid then
			return false
		end
	end

	return true
end

local function isSameVector3(left, right)
	return left and right and math.abs(left[1] - right[1]) <= TRANSFORM_EPSILON and math.abs(left[2] - right[2]) <= TRANSFORM_EPSILON and math.abs(left[3] - right[3]) <= TRANSFORM_EPSILON
end

local function isSameQuaternion(left, right)
	return left and right and math.abs(left[1] - right[1]) <= TRANSFORM_EPSILON and math.abs(left[2] - right[2]) <= TRANSFORM_EPSILON and math.abs(left[3] - right[3]) <= TRANSFORM_EPSILON and math.abs(left[4] - right[4]) <= TRANSFORM_EPSILON
end

local function applyPreviewTransform(placementSystem, position, rotation)
	local positionChanged = not isSameVector3(placementSystem.previewPosition, position)
	local rotationChanged = not isSameQuaternion(placementSystem.previewRotation, rotation)

	placementSystem.previewPosition = position
	placementSystem.previewRotation = rotation

	if positionChanged then
		placementSystem.previewEntity:setPosition(position)
	end

	if rotationChanged then
		placementSystem.previewEntity:setRotation(rotation, true)
	end
end

function InstrumentPlacementSystem:onCtor()
	self.previewEntity = nil
	self.activeItemId = nil
	self.activeInvId = nil
	self.activeGenId = nil
	self.activeInstrumentId = nil
	self.activePlacementConfig = nil
	self.previewTickTimerId = nil
	self.previewFrameId = nil
	self.previewPosition = nil
	self.previewRotation = nil
	self.isPlaceValid = false
end

function InstrumentPlacementSystem:startPreviewTick()
	if not self.previewEntity then
		return
	end

	if not self.previewFrameId then
		self.previewFrameId = TimerManager.addRepeatNextFrameCb(CallbackHandlerNoGC.new(self, "onPreviewFrame"))
	end

	if not self.previewTickTimerId then
		self.previewTickTimerId = self:startTimer(CallbackHandler(self, "onPreviewTick"), PREVIEW_TICK_INTERVAL, true)
	end
end

function InstrumentPlacementSystem:stopPreviewTick()
	if self.previewFrameId then
		TimerManager.delFrameCb(self.previewFrameId)

		self.previewFrameId = nil
	end

	local timerId = self.previewTickTimerId

	if not timerId then
		return
	end

	self.previewTickTimerId = nil

	self:killTimer(timerId)
end

function InstrumentPlacementSystem:onPreviewFrame()
	self:updatePreviewTransform()
end

function InstrumentPlacementSystem:onPreviewTick()
	self:refreshPreview()
end

function InstrumentPlacementSystem:refreshPreview()
	if self.previewEntity then
		self:updatePreview()
	end
end

function InstrumentPlacementSystem:beginPlace(itemId, invId, genId, instrumentId)
	local instrumentData = getInstrumentConfig(instrumentId)
	local hasInvalidInput = not itemId or not invId or not genId or not instrumentId
	local hasInvalidConfig = not instrumentData or not pg.me

	if hasInvalidInput or hasInvalidConfig then
		return false
	end

	self:cancelPlace()

	self.activeItemId = itemId
	self.activeInvId = invId
	self.activeGenId = genId
	self.activeInstrumentId = instrumentId
	self.activePlacementConfig = instrumentData

	return true
end

function InstrumentPlacementSystem:requiresPreviewEntity()
	local config = self.activePlacementConfig
	local _, modelResId = getInstrumentConfig(self.activeInstrumentId)

	return config ~= nil and not config.vehicleId and isValidModelResId(modelResId)
end

function InstrumentPlacementSystem:getBeginPerformanceTransform()
	local config = self.activePlacementConfig

	if not config then
		return nil, nil
	end

	if self:requiresPreviewEntity() then
		local hasMissingPreviewTransform = not self.previewEntity or not self.previewPosition or not self.previewRotation

		if hasMissingPreviewTransform or not self.isPlaceValid then
			return nil, nil
		end

		return Utils.positionToPos3(self.previewPosition), self.previewRotation:ToEulerAngles()
	end

	local position, rotation, valid = self:getPreviewTransform(config)

	if not position or not rotation or not valid then
		return nil, nil
	end

	if self:checkPreviewOverlap(config, position) then
		return nil, nil
	end

	return Utils.positionToPos3(position), rotation:ToEulerAngles()
end

function InstrumentPlacementSystem:ensurePreviewEntity()
	if self.previewEntity then
		return true
	end

	local instrumentData, modelResId = getInstrumentConfig(self.activeInstrumentId)

	if not instrumentData or not isValidModelResId(modelResId) or not pg.me then
		return false
	end

	self.previewEntity = ClientUtils.createClientEntity("ClientInstrumentPreviewEntity", VirtualEntUtils.getNewVirtualEntityId(), {
		position = pg.me:getPosition(),
		rotation = pg.me:getRotation(),
		resId = modelResId
	})

	if not self.previewEntity then
		return false
	end

	self.previewEntity:setPreviewValid(false)
	self:updatePreview()
	self:startPreviewTick()

	return true
end

function InstrumentPlacementSystem:switchInstrument(instrumentId)
	local instrumentData, modelResId = getInstrumentConfig(instrumentId)

	if not instrumentId or not instrumentData then
		return false
	end

	self.activeInstrumentId = instrumentId
	self.activePlacementConfig = instrumentData

	if self.previewEntity and not isValidModelResId(modelResId) then
		self:stopPreviewTick()
		ClientUtils.safeDestroy(self.previewEntity)

		self.previewEntity = nil
		self.previewPosition = nil
		self.previewRotation = nil
		self.isPlaceValid = false
	elseif self.previewEntity then
		self.previewEntity.resId = modelResId

		self.previewEntity:loadPrefabModel(modelResId)
		self:updatePreview()
	end

	return true
end

function InstrumentPlacementSystem:getPreviewTransform(config)
	local targetPos, rotation, forward, right, playerPos, placementDistance, heightLimit, maxAngle = getPreviewVisualTransform(config)

	if not targetPos or not rotation then
		return nil, nil, false
	end

	local highObstaclePos = playerPos + Vector3.constUp * (heightLimit + 0.5)
	local highObstacleInfo, highObstacleSucc = self:getPlaceRaycast(highObstaclePos, forward, placementDistance)

	if highObstacleSucc and highObstacleInfo then
		return targetPos, rotation, false
	end

	local valid = checkPlacementGround(self, config, targetPos, forward, right, playerPos.y, heightLimit, maxAngle)

	return targetPos, rotation, valid
end

function InstrumentPlacementSystem:updatePreviewTransform()
	local config = self.activePlacementConfig

	if not config or not self.previewEntity or not pg.me then
		return
	end

	local position, rotation = getPreviewVisualTransform(config)

	if not position or not rotation then
		return
	end

	applyPreviewTransform(self, position, rotation)
end

function InstrumentPlacementSystem:isPreviewRaycastHit(hitInfo)
	local previewEntity = self.previewEntity
	local collider = hitInfo and hitInfo.colliderHandle and hitInfo.colliderHandle.collider
	local previewTransform = previewEntity and previewEntity.eModel and previewEntity.eModel.transform

	if IsNil(collider) or IsNil(previewTransform) then
		return false
	end

	local transform = collider.transform

	while NotNil(transform) do
		if transform == previewTransform then
			return true
		end

		transform = transform.parent
	end

	return false
end

function InstrumentPlacementSystem:isPlayerCollider(colliderHandle)
	local playerTransform = pg.me and pg.me.eModel and pg.me.eModel.transform
	local collider = colliderHandle and colliderHandle.collider
	local transform = collider and collider.transform

	if IsNil(playerTransform) or IsNil(transform) then
		return false
	end

	while NotNil(transform) do
		if transform == playerTransform then
			return true
		end

		transform = transform.parent
	end

	return false
end

function InstrumentPlacementSystem:hasPreviewOverlap(position, radius, layerMask)
	local colliders, count = pg.global.physicsMgr:SphereOverlap(position, radius, layerMask, false)

	for index = 1, count or 0 do
		if not self:isPlayerCollider(colliders[index]) then
			return true
		end
	end

	return false
end

function InstrumentPlacementSystem:getPlaceRaycast(raycastPos, direction, maxDistance)
	local currentPosition = raycastPos
	local remainDistance = maxDistance

	while remainDistance > 0 do
		local hitInfo, succ = PhysicsUtils.getRaycastInfo(currentPosition, direction, remainDistance, CS.FunPlus.WorldX.Const.LayerDefine.STABLE_GROUND_LAYERS)

		if not succ or not hitInfo then
			return nil, false
		end

		if not self:isPreviewRaycastHit(hitInfo) then
			return hitInfo, true
		end

		local skipDistance = (hitInfo.distance or 0) + 0.05

		if remainDistance <= skipDistance then
			return nil, false
		end

		currentPosition = currentPosition + direction * skipDistance
		remainDistance = remainDistance - skipDistance
	end

	return nil, false
end

function InstrumentPlacementSystem:checkPreviewOverlap(config, position)
	local boundSize = getPlacementBoundSize(config)
	local scale = config.prefabScale or 1
	local height = math.max(getPlacementModelHeight(config) * scale, PLACE_GROUND_GAP * 2)
	local halfX = (boundSize[1] or 1) * scale * 0.5
	local halfZ = (boundSize[2] or 1) * scale * 0.5
	local radius = math.max(math.sqrt(halfX * halfX + halfZ * halfZ), 0.1)
	local minCenterY = radius + PLACE_GROUND_GAP
	local maxCenterY = math.max(minCenterY, height - radius)
	local sampleStep = radius * 2
	local sampleY = minCenterY
	local layerMask = config.vehicleId and OVERLAP_LAYER_MASK or OVERLAP_LAYER_MASK_WITHOUT_PLAYER

	while sampleY < maxCenterY do
		local samplePosition = position + Vector3.constUp * sampleY

		if self:hasPreviewOverlap(samplePosition, radius, layerMask) then
			return true
		end

		sampleY = sampleY + sampleStep
	end

	local topPosition = position + Vector3.constUp * maxCenterY

	return self:hasPreviewOverlap(topPosition, radius, layerMask)
end

function InstrumentPlacementSystem:updatePreview()
	local config = self.activePlacementConfig

	if not config or not self.previewEntity or not pg.me then
		return
	end

	local position, rotation, valid = self:getPreviewTransform(config)

	if not position or not rotation then
		self.previewPosition = nil
		self.previewRotation = nil
		self.isPlaceValid = false

		self.previewEntity:setPreviewValid(false)

		return
	end

	valid = valid and not self:checkPreviewOverlap(config, position)

	local validChanged = self.isPlaceValid ~= valid

	applyPreviewTransform(self, position, rotation)

	self.isPlaceValid = valid

	if validChanged then
		self.previewEntity:setPreviewValid(valid)
	end
end

function InstrumentPlacementSystem:confirmPlace()
	self:refreshPreview()

	if not self.previewEntity or not self.isPlaceValid or not pg.me then
		return false
	end

	pg.me:serverMsg("RPC_CS_PlaceInstrument", {
		itemId = self.activeItemId,
		invId = self.activeInvId,
		genId = self.activeGenId,
		instrumentId = self.activeInstrumentId,
		position = Utils.positionToPos3(self.previewPosition),
		rotation = self.previewRotation:ToEulerAngles()
	})
	self:cancelPlace()

	return true
end

function InstrumentPlacementSystem:cancelPlace()
	self:stopPreviewTick()

	if self.previewEntity then
		ClientUtils.safeDestroy(self.previewEntity)
	end

	self.previewEntity = nil
	self.activeItemId = nil
	self.activeInvId = nil
	self.activeGenId = nil
	self.activeInstrumentId = nil
	self.activePlacementConfig = nil
	self.previewPosition = nil
	self.previewRotation = nil
	self.isPlaceValid = false
end

function InstrumentPlacementSystem:removeInstrument(instanceId)
	if not instanceId or not pg.me then
		return false
	end

	pg.me:serverMsg("RPC_CS_RemoveInstrument", instanceId)

	return true
end

function InstrumentPlacementSystem:onSceneUnloaded()
	self:cancelPlace()
end

function InstrumentPlacementSystem:onClear()
	self:cancelPlace()
end

return InstrumentPlacementSystem
