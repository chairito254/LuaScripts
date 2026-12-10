-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Map\\CustomMapMarkHelper.lua

local MapHelper = require("GameApp.Map.MapHelper")
local SceneUtils = require("Common.Utils.SceneUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local CustomMapMarkHelper = {}

CustomMapMarkHelper.MAX_HORIZONTAL_SNAP = 2

function CustomMapMarkHelper.containsPoint(mapX, mapY, polygon)
	local aabb = polygon.aabb

	if mapX < aabb[1] - 0.0001 or mapX > aabb[2] + 0.0001 or mapY < aabb[3] - 0.0001 or mapY > aabb[4] + 0.0001 then
		return false
	end

	if LuaUIUtils.isPointInPoly2(mapX, mapY, polygon) then
		return true
	end

	local count = #polygon

	if count < 6 then
		return false
	end

	local x1, y1 = polygon[count - 1], polygon[count]

	for i = 1, count, 2 do
		local x2, y2 = polygon[i], polygon[i + 1]
		local dx, dy = x2 - x1, y2 - y1
		local lengthSqr = dx * dx + dy * dy
		local t = lengthSqr > 0 and ((mapX - x1) * dx + (mapY - y1) * dy) / lengthSqr or 0

		t = math.max(0, math.min(1, t))

		local ex, ey = mapX - x1 - t * dx, mapY - y1 - t * dy

		if ex * ex + ey * ey <= 1e-08 then
			return true
		end

		x1, y1 = x2, y2
	end

	return false
end

function CustomMapMarkHelper.belongsToScene(sceneId, mapX, mapY)
	local x, z = MapHelper.convertPos(mapX, mapY, sceneId, false)

	mapX, mapY = MapHelper.convertPos(x, z, sceneId, true, true)

	for _, polygon in ipairs(MapHelper.GetMainSceneBlockList(sceneId)) do
		if MapHelper.getAreaSceneId(polygon.blockId) == sceneId and CustomMapMarkHelper.containsPoint(mapX, mapY, polygon) then
			return true
		end
	end

	return false
end

function CustomMapMarkHelper.getCandidateScenes(mapSceneId, mapX, mapY, preferredSceneId, playerSceneId)
	mapSceneId = SceneUtils.getMainSceneId(mapSceneId)

	if #MapHelper.GetMainSceneBlockList(mapSceneId) == 0 then
		return {
			mapSceneId
		}
	end

	local candidates, seen = {}, {}

	for _, sceneId in ipairs(MapHelper.getAllChildrenScene(mapSceneId)) do
		if not seen[sceneId] and CustomMapMarkHelper.belongsToScene(sceneId, mapX, mapY) then
			seen[sceneId] = true
			candidates[#candidates + 1] = sceneId
		end
	end

	preferredSceneId = preferredSceneId and SceneUtils.getMainSceneId(preferredSceneId)
	playerSceneId = playerSceneId and SceneUtils.getMainSceneId(playerSceneId)

	table.sort(candidates, function(a, b)
		local pa = a == preferredSceneId and 0 or a == playerSceneId and 1 or 2
		local pb = b == preferredSceneId and 0 or b == playerSceneId and 1 or 2

		return pa < pb or pa == pb and a < b
	end)

	return candidates
end

function CustomMapMarkHelper.isFiniteCoordinate(value)
	return value ~= nil and value == value and math.abs(value) ~= math.huge
end

function CustomMapMarkHelper.isValidPoint(sceneId, x, z, point)
	if not point then
		return false
	end

	for i = 1, 3 do
		if not CustomMapMarkHelper.isFiniteCoordinate(point[i]) then
			return false
		end
	end

	local dx, dz = point[1] - x, point[3] - z

	if dx * dx + dz * dz > CustomMapMarkHelper.MAX_HORIZONTAL_SNAP^2 then
		return false
	end

	if #MapHelper.GetMainSceneBlockList(sceneId) > 0 then
		local mapX, mapY = MapHelper.convertPos(point[1], point[3], sceneId, true)

		return CustomMapMarkHelper.belongsToScene(sceneId, mapX, mapY)
	end

	return true
end

function CustomMapMarkHelper.findPosition(map, mapSceneId, mapX, mapY, preferredSceneId, playerSceneId, callback)
	local query = {
		index = 0,
		map = map,
		mapX = mapX,
		mapY = mapY,
		callback = callback,
		candidates = CustomMapMarkHelper.getCandidateScenes(mapSceneId, mapX, mapY, preferredSceneId, playerSceneId)
	}

	CustomMapMarkHelper.findNextPosition(query)
end

function CustomMapMarkHelper.findNextPosition(query)
	query.index = query.index + 1

	local sceneId = query.candidates[query.index]

	if not sceneId then
		query.callback(nil, nil)

		return
	end

	local x, z = MapHelper.convertPos(query.mapX, query.mapY, sceneId, false)

	query.map:findHighestNavMeshPoint(sceneId, x, z, function(point)
		if CustomMapMarkHelper.isValidPoint(sceneId, x, z, point) then
			query.callback(sceneId, point)
		else
			CustomMapMarkHelper.findNextPosition(query)
		end
	end)
end

return CustomMapMarkHelper
