-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Map\\MapAirWallHelper.lua

local SceneData = require("Data.scene_data")
local MapAirWallData = require("Data.map_air_wall_data")
local GameObject = GameObject
local NotNil = NotNil
local MapAirWallHelper = {}

MapAirWallHelper.SceneAirWall = {}

function MapAirWallHelper.needCondition(sceneId, wallId)
	local sceneEnum = MapAirWallHelper.SceneAirWall[sceneId]

	if not sceneEnum or wallId == nil then
		return false
	end

	for _, id in pairs(sceneEnum) do
		if id == wallId then
			return true
		end
	end

	return false
end

function MapAirWallHelper.toMapAreaPos(sceneId, refPos, offset)
	local mapX, mapY = pg.game.map:convertPos(refPos[1], refPos[2], sceneId, true)
	local mapUISize = SceneData[sceneId].mapUISize
	local halfX = mapUISize[1] / 2
	local halfY = mapUISize[2] / 2

	return mapX - halfX + offset[1], mapY + halfY + offset[2]
end

function MapAirWallHelper.getScale(wall, isMiniMap)
	if isMiniMap then
		return tonumber(wall.miniMapScale)
	end

	return tonumber(wall.mapScale)
end

function MapAirWallHelper.getOffset(wall, isMiniMap)
	if isMiniMap then
		return wall.offsetMiniMap
	end

	return wall.offsetMap
end

function MapAirWallHelper.getYaw(wall, isMiniMap)
	if isMiniMap then
		return wall.yawMiniMap
	end

	return wall.yawMap
end

function MapAirWallHelper.getWalls(sceneId)
	local sceneData = SceneData[sceneId]
	local wallIds = sceneData and sceneData.mapAirWalls

	if not wallIds then
		return nil
	end

	local walls = {}

	for _, wallId in ipairs(wallIds) do
		if MapAirWallData[wallId] then
			walls[#walls + 1] = wallId
		end
	end

	return walls
end

function MapAirWallHelper.applyImageSize(rect, uimage)
	local sprite = uimage.sprite
	local texture = sprite and sprite.texture

	if not texture or texture.width <= 0 or texture.height <= 0 then
		return
	end

	rect.sizeDelta = Vector2(texture.width, texture.height)
end

function MapAirWallHelper.mount(parent, sceneId, isMiniMap)
	local nodes = {}

	if not parent or not sceneId then
		return nodes
	end

	local walls = MapAirWallHelper.getWalls(sceneId)

	if not walls then
		return nodes
	end

	for _, wallId in ipairs(walls) do
		local wall = MapAirWallData[wallId]

		if wall.image and wall.image ~= "" and wall.refPos and not MapAirWallHelper.needCondition(sceneId, wallId) then
			local go = GameObject("MapAirWall_" .. wallId)

			go.layer = 5

			local rect = go:AddComponent(typeof(CS.UnityEngine.RectTransform))
			local uimage = go:AddComponent(typeof(CS.XGUI.UImage))

			rect:SetParent(parent, false)

			rect.anchorMin = Vector2(0.5, 0.5)
			rect.anchorMax = Vector2(0.5, 0.5)
			rect.pivot = Vector2(0.5, 0.5)

			local scale = MapAirWallHelper.getScale(wall, isMiniMap)

			rect.localScale = Vector3(scale, scale, 1)
			rect.localEulerAngles = Vector3(0, 0, MapAirWallHelper.getYaw(wall, isMiniMap))

			local posX, posY = MapAirWallHelper.toMapAreaPos(sceneId, wall.refPos, MapAirWallHelper.getOffset(wall, isMiniMap))

			rect.anchoredPosition = Vector2(posX, posY)

			uimage:SetUrlWithCallback(wall.image, function()
				if NotNil(rect) then
					MapAirWallHelper.applyImageSize(rect, uimage)
				end
			end)

			nodes[#nodes + 1] = go
		end
	end

	return nodes
end

function MapAirWallHelper.clear(nodes)
	if not nodes then
		return
	end

	for _, go in ipairs(nodes) do
		if NotNil(go) then
			GameObject.Destroy(go)
		end
	end
end

return MapAirWallHelper
