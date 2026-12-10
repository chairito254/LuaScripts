-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Communication\\DialogueCamera.lua

local CameraConst = require("GameApp.Camera.CameraConst")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local DialogueConst = require("Const.DialogueConst")
local IS_MOBILE = IS_MOBILE
local Vector3 = Vector3
local DialogueCamera = {}
local DCTools = {}
local _dialogueSessions = setmetatable({}, {
	__mode = "k"
})

function DialogueCamera.hasDialogueParticipants(mode, entities)
	local session = _dialogueSessions[mode]

	if mode.cameraMode == nil or mode.cameraMode.isActive ~= true or session == nil or session.participants == nil then
		return false
	end

	if #session.participants ~= #entities then
		return false
	end

	for i, entity in ipairs(entities) do
		if session.participants[i] ~= entity then
			return false
		end
	end

	return true
end

function DialogueCamera.setDialogueParticipants(mode, entities)
	local session = _dialogueSessions[mode] or {
		cameraSystem = pg.game.camera
	}

	session.participants = {}

	for i, entity in ipairs(entities) do
		session.participants[i] = entity
	end

	_dialogueSessions[mode] = session
end

function DialogueCamera.trackDialogueDof(mode, entities)
	DialogueCamera.stopDialogueSession(mode)

	local session = {
		cameraSystem = pg.game.camera,
		defaults = {}
	}

	_dialogueSessions[mode] = session
	session.timerId = session.cameraSystem:addLateUpdateTimer(function()
		DialogueCamera.updateDialogueDof(entities, session.defaults)
	end)
end

function DialogueCamera.stopDialogueSession(mode)
	local session = _dialogueSessions[mode]

	if session == nil then
		return
	end

	_dialogueSessions[mode] = nil

	if session.timerId ~= nil then
		session.cameraSystem:removeLateUpdateTimer(session.timerId)
	end

	for key, original in pairs(session.defaults or {}) do
		if session.cameraSystem:getDof(key) == original.volume then
			pgUtils.SetDofVolumeValue(original.volume, "m_FocalDistance", original.focus)
			pgUtils.SetDofVolumeValue(original.volume, "m_FStop", original.aperture)
			pgUtils.SetDofVolumeValue(original.volume, "m_SensorWidth", original.sensor)
			pgUtils.SetDofVolumeValue(original.volume, "m_DepthBlurRadius", original.depthBlurRadius)
		end
	end
end

function DialogueCamera.getTools()
	return DCTools
end

DialogueCamera.NPC_HEIGHT_RATIO_THRESHOLD = 1.1

function DialogueCamera.triggerCameraAnim(cameraPresetType, targetNpcEntity)
	if targetNpcEntity == nil then
		return
	end

	if cameraPresetType ~= DialogueConst.CAMERA_MODE.FREEDOM then
		return
	end

	DialogueCamera.triggerCameraDof(targetNpcEntity)
end

function DialogueCamera.triggerCameraDof(targetNpcEntity)
	if pg.pawn == nil or targetNpcEntity == nil then
		return
	end

	local entities = {
		pg.pawn,
		targetNpcEntity
	}

	if DialogueCamera.hasDialogueParticipants(pg.game.camera.npcDialogueCameraMode, entities) == true then
		return
	end

	local selfPos = pg.pawn:getPositionAgentPosition()
	local targetNpcPos = targetNpcEntity:getPositionAgentPosition()
	local midPoint = (selfPos + targetNpcPos) * 0.5
	local minDis, maxDis, distance, fov = 3, 5, 4, 40

	if not Utils.isPlayer(pg.pawn) and DCTools.__isTargetNpcPet(targetNpcEntity) then
		minDis, maxDis, distance, fov = DCTools.__calcPetPetCameraParams(targetNpcEntity, minDis, maxDis)
		midPoint.y = midPoint.y + DCTools.__calcPetPetHeightOffset(targetNpcEntity)

		DCTools.__enablePetPetDof(targetNpcEntity, pg.pawn)
	elseif Utils.isPlayer(pg.pawn) and not DCTools.__isTargetNpcPet(targetNpcEntity) then
		local playerHeight = DCTools.__getPlayerCameraHeight()

		midPoint.y = midPoint.y + playerHeight - 0.2

		DCTools.__enableDialogueDof(CameraConst.DofStateKeys.Dialogue_HumanVSHuman)
	else
		local playerHeight = DCTools.__getPlayerCameraHeight()

		midPoint.y = midPoint.y + playerHeight

		DCTools.__enableDialogueDof(CameraConst.DofStateKeys.Dialogue_HumanVSAniimo)
	end

	local initRot = DialogueCamera.calculateClosestInitialRotation(selfPos, targetNpcPos)

	DialogueCamera.enterAdaptiveDialogueCamera(entities, initRot, fov, {
		focusPosition = midPoint,
		minDistance = minDis,
		maxDistance = maxDis,
		distance = distance
	})
end

function DialogueCamera.calculateClosestInitialRotation(playerPos, npcPos)
	Vector3.enableCreateFromCache()

	local player2NpcDir = npcPos - playerPos

	player2NpcDir.y = 0

	player2NpcDir:SetNormalize()

	local cameraPosX, cameraPosY, cameraPosZ = pg.global.cameraMgr:GetWorldCameraPositionEx()
	local cameraPos = Vector3(cameraPosX, cameraPosY, cameraPosZ)
	local player2CameraDir = cameraPos - playerPos

	player2CameraDir.y = 0

	player2CameraDir:SetNormalize()

	local isRight = Vector3.Cross(player2NpcDir, player2CameraDir).y < 0
	local angle = Vector3.Angle(player2NpcDir, player2CameraDir)
	local resultDir
	local xRotBiasSign = player2NpcDir.z > 0 and 1 or -1

	if isRight then
		if angle <= 90 then
			resultDir = Quaternion.Euler(xRotBiasSign * -20, -20, 0):MulVec3(-player2NpcDir)
		else
			resultDir = Quaternion.Euler(xRotBiasSign * 20, 20, 0):MulVec3(player2NpcDir)
		end
	elseif angle <= 90 then
		resultDir = Quaternion.Euler(xRotBiasSign * -20, 20, 0):MulVec3(-player2NpcDir)
	else
		resultDir = Quaternion.Euler(xRotBiasSign * 20, -20, 0):MulVec3(player2NpcDir)
	end

	Vector3.disableCreateFromCache()

	if Vector3.SqrMagnitude(resultDir) < 0.001 then
		return pg.pawn:getRotation()
	end

	return Quaternion.LookRotation(resultDir, Vector3.up)
end

function DialogueCamera.enterAdaptiveDialogueCamera(entities, rotation, fov, original)
	if entities == nil or next(entities) == nil or pg.pawn == nil then
		return
	end

	local mode = pg.game.camera.npcDialogueCameraMode

	if DialogueCamera.hasDialogueParticipants(mode, entities) == true then
		return
	end

	local playerHeight = math.max(0.1, pg.pawn:getHeight() * math.abs(pg.pawn.curModelScale or 1))
	local needsAdaptation = false

	for _, entity in ipairs(entities) do
		if entity ~= pg.pawn then
			local npcHeight = entity:getHeight() * math.abs(entity.curModelScale or 1)

			if npcHeight / playerHeight >= DialogueCamera.NPC_HEIGHT_RATIO_THRESHOLD then
				needsAdaptation = true

				break
			end
		end
	end

	if needsAdaptation ~= true and original ~= nil and original.focusPosition ~= nil then
		mode:enableFreedomCamera(true, rotation, original.focusPosition, original.minDistance or 3, original.maxDistance or 5, original.distance or 4, fov)
		DialogueCamera.stopDialogueSession(mode)
		DialogueCamera.setDialogueParticipants(mode, entities)

		return
	end

	local worldCamera = pg.global.cameraMgr.worldCameraInst
	local aspect = worldCamera ~= nil and worldCamera.aspect or 1.7777777777777777
	local framing = DialogueCamera.calculateCameraFraming(entities, rotation, fov, math.max(0.1, aspect))

	if framing == nil then
		return
	end

	original = original or {}

	local focus = original.focusPosition or framing.center
	local distance = original.distance or 4
	local minDistance = original.minDistance or 3
	local maxDistance = original.maxDistance or 5
	local required = DCTools._getRequiredDialogueDistance(entities, rotation, focus, framing.fov, aspect, 0.9)

	if distance < required then
		focus = framing.center
		required = DCTools._getRequiredDialogueDistance(entities, rotation, focus, framing.fov, aspect, 0.8)
		distance = required
		minDistance = required
		maxDistance = math.max(maxDistance, required * 1.5)
	end

	minDistance = math.max(minDistance, required)
	distance = math.max(distance, minDistance)
	maxDistance = math.max(maxDistance, minDistance, distance)

	mode:enableFreedomCamera(true, rotation, focus, minDistance, maxDistance, distance, framing.fov)
	DialogueCamera.trackDialogueDof(mode, entities)
	DialogueCamera.setDialogueParticipants(mode, entities)
end

function DialogueCamera.calculateCameraFraming(entities, rotation, fov, aspect)
	if entities == nil or next(entities) == nil then
		return nil
	end

	local right = rotation:MulVec3(Vector3.right)
	local up = rotation:MulVec3(Vector3.up)
	local forward = rotation:MulVec3(Vector3.forward)
	local origin = entities[1]:getPosition()
	local bounds = {
		minX = math.huge,
		maxX = -math.huge,
		minY = math.huge,
		maxY = -math.huge,
		minZ = math.huge,
		maxZ = -math.huge
	}
	local seen = {}
	local count = 0

	for _, entity in ipairs(entities) do
		local entityId = entity.id or entity

		if entity ~= nil and seen[entityId] ~= true then
			seen[entityId] = true

			local head, radius, height = DCTools._getDialogueHeadBounds(entity)

			DCTools.__encapsulateDialogueBounds(bounds, head, radius, right, up, forward, origin)

			local chest, chestRadius = DCTools._getDialogueChestBounds(entity, radius, height)

			DCTools.__encapsulateDialogueBounds(bounds, chest, chestRadius, right, up, forward, origin)

			count = count + 1
		end
	end

	if count == 0 then
		return nil
	end

	local center = origin + right * ((bounds.minX + bounds.maxX) * 0.5) + up * ((bounds.minY + bounds.maxY) * 0.5) + forward * ((bounds.minZ + bounds.maxZ) * 0.5)
	local halfWidth = (bounds.maxX - bounds.minX) * 0.5
	local halfHeight = (bounds.maxY - bounds.minY) * 0.5
	local halfDepth = (bounds.maxZ - bounds.minZ) * 0.5

	fov = math.max(1, math.min(179, fov or 45))

	local tangent = math.tan(math.rad(fov) * 0.5)
	local occupancy = count <= 2 and 0.7 or 0.55
	local distance = halfDepth + math.max(halfHeight / (tangent * occupancy), halfWidth / (tangent * aspect * occupancy))
	local worldCamera = pg.global.cameraMgr.worldCameraInst
	local nearClip = worldCamera ~= nil and worldCamera.nearClipPlane or 0.3

	distance = math.max(distance, halfDepth + nearClip + 0.1)

	return {
		position = center - forward * distance - up * ((distance - halfDepth) * tangent * 0.1),
		rotation = rotation,
		fov = fov,
		center = center,
		distance = distance
	}
end

DCTools.DIALOGUE_DOF_KEYS = {
	CameraConst.DofStateKeys.Dialogue,
	CameraConst.DofStateKeys.Dialogue_AniimoHuge,
	CameraConst.DofStateKeys.Dialogue_AniimoSmall,
	CameraConst.DofStateKeys.Dialogue_HumanVSAniimo,
	CameraConst.DofStateKeys.Dialogue_HumanVSHuman
}

function DialogueCamera.updateDialogueDof(entities, defaults)
	local camera = pg.global.cameraMgr.worldCameraInst

	if camera == nil then
		return
	end

	local cameraPosition = camera.transform.position
	local forward = camera.transform.forward
	local nearest = math.huge
	local farthest = 0

	for _, entity in ipairs(entities) do
		if entity.eModel ~= nil then
			local head, radius, height = DCTools._getDialogueHeadBounds(entity)
			local depth = Vector3.Dot(head - cameraPosition, forward)
			local chestDepth = depth - forward.y * math.max(radius * 2, height * 0.3)

			nearest = math.min(nearest, depth - radius, chestDepth - radius)
			farthest = math.max(farthest, depth + radius, chestDepth + radius)
		end
	end

	if farthest <= 0 then
		return
	end

	nearest = math.max(0.01, nearest)

	local focus = math.max(0.01, math.min(50, 2 * nearest * farthest / (nearest + farthest)))
	local error = math.max(math.abs(1 - focus / nearest), math.abs(1 - focus / farthest))
	local tangent = math.tan(math.rad(camera.fieldOfView) * 0.5)
	local width = math.max(1, tonumber(CS.UnityEngine.Screen.width) or 1920)
	local cameraSystem = pg.game.camera
	local getValue = pgUtils.GetDofVolumeValue
	local setValue = pgUtils.SetDofVolumeValue

	for _, key in ipairs(DCTools.DIALOGUE_DOF_KEYS) do
		local volume = cameraSystem:getDof(key)

		if volume ~= nil then
			local original = defaults[key]

			if original == nil or original.volume ~= volume then
				original = {
					volume = volume,
					sensor = getValue(volume, "m_SensorWidth"),
					aperture = getValue(volume, "m_FStop"),
					focus = getValue(volume, "m_FocalDistance"),
					depthBlurRadius = getValue(volume, "m_DepthBlurRadius")
				}
				defaults[key] = original
			end

			if original.sensor > 0 and original.aperture > 0 then
				local quality = getValue(volume, "m_RecombineQuality")
				local aspect = quality > 0 and camera.aspect or 1.7777
				local squeeze = getValue(volume, "m_SqueezeFactor")
				local sensor = original.sensor
				local aperture = original.aperture

				for _ = 1, 16 do
					local sensorHeight = sensor * 0.001 * squeeze / aspect
					local focalLength = sensorHeight / (2 * tangent)
					local infinityRadius = focalLength * focalLength / (math.max(1e-05, focus - focalLength) * 2 * sensorHeight * aspect)
					local requiredAperture = infinityRadius * error * width / 0.5

					aperture = math.max(original.aperture, requiredAperture)

					if aperture <= 16 or sensor <= 0.1 then
						break
					end

					sensor = math.max(0.1, sensor * 0.5)
				end

				setValue(volume, "m_FocalDistance", focus * 100)
				setValue(volume, "m_FStop", math.min(16, aperture))
				setValue(volume, "m_SensorWidth", sensor)
				setValue(volume, "m_DepthBlurRadius", 0)
			end
		end
	end
end

function DCTools.__encapsulateDialogueBounds(bounds, position, radius, right, up, forward, origin)
	local offset = position - origin
	local x = Vector3.Dot(offset, right)
	local y = Vector3.Dot(offset, up)
	local z = Vector3.Dot(offset, forward)

	bounds.minX = math.min(bounds.minX, x - radius)
	bounds.maxX = math.max(bounds.maxX, x + radius)
	bounds.minY = math.min(bounds.minY, y - radius)
	bounds.maxY = math.max(bounds.maxY, y + radius)
	bounds.minZ = math.min(bounds.minZ, z - radius)
	bounds.maxZ = math.max(bounds.maxZ, z + radius)
end

function DCTools._getDialogueHeadBounds(entity)
	local scale = math.abs(entity.curModelScale or 1)
	local height = math.max(0.1, entity:getHeight() * scale)
	local head = entity:getPosition() + Vector3(0, height * 0.9, 0)
	local radius = height * 0.15

	if entity.eModel ~= nil then
		local success, position, headRadius = entity.eModel:TryGetHead(Const.COMPONENT_INDEX_MODEL)

		if success == true and position ~= nil then
			head = position
			radius = math.max(radius, (headRadius or 0) * scale)
		end
	end

	return head, math.max(0.1, radius) + height * 0.05, height
end

function DCTools._getDialogueChestBounds(entity, headRadius, height)
	local chest = entity:getPosition() + Vector3(0, height * 0.6, 0)

	return chest, math.min(headRadius, height * 0.2)
end

function DCTools._getRequiredDialogueDistance(entities, rotation, focus, fov, aspect, occupancy)
	local right = rotation:MulVec3(Vector3.right)
	local up = rotation:MulVec3(Vector3.up)
	local forward = rotation:MulVec3(Vector3.forward)
	local tangent = math.tan(math.rad(fov) * 0.5)
	local distance = 0.1
	local worldCamera = pg.global.cameraMgr.worldCameraInst
	local nearClip = worldCamera ~= nil and worldCamera.nearClipPlane or 0.3

	for _, entity in ipairs(entities) do
		local head, radius, height = DCTools._getDialogueHeadBounds(entity)
		local chest, chestRadius = DCTools._getDialogueChestBounds(entity, radius, height)

		for pointIndex = 1, 2 do
			local point = pointIndex == 1 and head or chest
			local offset = point - focus
			local pointRadius = pointIndex == 1 and radius or chestRadius
			local margin = pointRadius + math.sqrt(offset.x * offset.x + offset.z * offset.z) * 0.261053
			local x = math.abs(Vector3.Dot(offset, right)) + margin
			local y = math.abs(Vector3.Dot(offset, up)) + margin
			local z = Vector3.Dot(offset, forward)

			distance = math.max(distance, margin - z + math.max(nearClip + 0.1, x / (tangent * aspect * occupancy), y / (tangent * occupancy)))
		end
	end

	return distance
end

function DCTools.__isTargetNpcPet(targetNpcEntity)
	if Utils.isPetNpc(targetNpcEntity) then
		return true
	else
		local npcType = targetNpcEntity:getConfigData().npcType

		return Utils.isPuppet(targetNpcEntity) and npcType ~= nil and npcType ~= Const.NPC_TYPE.Human
	end
end

function DCTools.__calcPetPetCameraParams(targetNpcEntity, minDis, maxDis)
	local npcModelScale = targetNpcEntity.curModelScale or 1
	local pNearHeight = pg.pawn:getCameraHeightInfo()
	local tNearHeight = targetNpcEntity.getCameraHeightInfo and targetNpcEntity:getCameraHeightInfo() or pNearHeight
	local avgHeight = (pNearHeight + tNearHeight * npcModelScale) * 0.5

	if pNearHeight < avgHeight then
		return minDis * npcModelScale, maxDis * npcModelScale, minDis, 45
	end

	local miniScale = 1.2
	local d = 0.4

	return minDis * miniScale, maxDis * miniScale, (minDis + (maxDis - minDis) * d) * miniScale, 40
end

function DCTools.__calcPetPetHeightOffset(targetNpcEntity)
	local pNearHeight = pg.pawn:getCameraHeightInfo()
	local tNearHeight = targetNpcEntity.getCameraHeightInfo and targetNpcEntity:getCameraHeightInfo() or pNearHeight
	local npcModelScale = targetNpcEntity.curModelScale or 1

	return (pNearHeight + tNearHeight * npcModelScale) * 0.5
end

function DCTools.__enablePetPetDof(targetNpcEntity, pawnEnt)
	local pNearHeight = pawnEnt:getCameraHeightInfo()
	local tNearHeight = targetNpcEntity.getCameraHeightInfo and targetNpcEntity:getCameraHeightInfo() or pNearHeight
	local npcModelScale = targetNpcEntity.curModelScale or 1
	local avgHeight = (pNearHeight + tNearHeight * npcModelScale) * 0.5
	local dofKey = pNearHeight < avgHeight and CameraConst.DofStateKeys.Dialogue_AniimoHuge or CameraConst.DofStateKeys.Dialogue_AniimoSmall

	DCTools.__enableDialogueDof(dofKey)
end

function DCTools.__getPlayerCameraHeight()
	if pg.me ~= nil then
		local playerHeight = pg.me:getCameraHeightInfo()

		if playerHeight ~= nil then
			return playerHeight
		end
	end

	return 0
end

function DCTools.__enableDialogueDof(dofKey)
	if IS_MOBILE then
		return
	end

	pg.game.camera:setDofEnable(dofKey, true)
end

return DialogueCamera
