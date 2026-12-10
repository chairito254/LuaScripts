-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\MapRegionPolygonUtils.lua

local MapRegionPolygonUtils = {}
local loadedModules = {}
local EPSILON = 1e-08
local LEGACY_EMPTY_SCENE = {}
local LEGACY_EMPTY_AABB = {
	99999999,
	-99999999,
	99999999,
	-99999999
}

function MapRegionPolygonUtils.emptyScene()
	return setmetatable({}, LEGACY_EMPTY_SCENE)
end

function MapRegionPolygonUtils.isEmptyScene(sceneData)
	return getmetatable(sceneData) == LEGACY_EMPTY_SCENE
end

local function fail(sceneId, blockId, message)
	error(string.format("Map region polygon sceneId=%s blockId=%s: %s", tostring(sceneId), tostring(blockId), message), 3)
end

local function finite(value)
	return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

local function positiveInteger(value)
	return finite(value) and value > 0 and value == math.floor(value)
end

local function cross(a, b, c)
	return (b[1] - a[1]) * (c[3] - a[3]) - (b[3] - a[3]) * (c[1] - a[1])
end

local function onSegment(a, b, p)
	return math.abs(cross(a, b, p)) <= EPSILON and p[1] >= math.min(a[1], b[1]) - EPSILON and p[1] <= math.max(a[1], b[1]) + EPSILON and p[3] >= math.min(a[3], b[3]) - EPSILON and p[3] <= math.max(a[3], b[3]) + EPSILON
end

local function intersects(a, b, c, d)
	local abC, abD, cdA, cdB = cross(a, b, c), cross(a, b, d), cross(c, d, a), cross(c, d, b)

	if (abC > EPSILON and abD < -EPSILON or abC < -EPSILON and abD > EPSILON) and (cdA > EPSILON and cdB < -EPSILON or cdA < -EPSILON and cdB > EPSILON) then
		return true
	end

	return onSegment(a, b, c) or onSegment(a, b, d) or onSegment(c, d, a) or onSegment(c, d, b)
end

function MapRegionPolygonUtils.getBlockSceneId(blockId, block, mapAreas)
	local area = block and (mapAreas[block.mapAreaId] or mapAreas[tostring(block.mapAreaId)])
	local sceneId = area and area.Mapid

	if not positiveInteger(sceneId) then
		fail(sceneId, blockId, "missing mapAreaId -> map_area_config_data.Mapid")
	end

	return sceneId
end

function MapRegionPolygonUtils.getBlockIds(sceneId, blocks, mapAreas)
	local ids = {}

	for blockId, block in pairs(blocks) do
		if not positiveInteger(blockId) then
			fail(sceneId, blockId, "business blockId must be a positive integer")
		end

		if MapRegionPolygonUtils.getBlockSceneId(blockId, block, mapAreas) == sceneId then
			ids[#ids + 1] = blockId
		end
	end

	table.sort(ids)

	return ids
end

function MapRegionPolygonUtils.loadScene(sceneId, loader, prefix)
	if not positiveInteger(sceneId) then
		fail(sceneId, nil, "sceneId must be a positive integer")
	end

	local moduleName = string.format("%s.%d.scene_region_polygon_data", prefix or "Data.Scene", sceneId)
	local ok, data = pcall(loader or require, moduleName)

	if not ok or type(data) ~= "table" then
		fail(sceneId, nil, string.format("cannot load %s: %s; export region coordinates first (no legacy fallback)", moduleName, tostring(data)))
	end

	if not loader then
		loadedModules[moduleName] = true
	end

	return data
end

function MapRegionPolygonUtils.clearCache()
	for moduleName in pairs(loadedModules) do
		package.loaded[moduleName] = nil
	end

	loadedModules = {}
end

function MapRegionPolygonUtils.getPolygon(sceneId, blockId, sceneData)
	local region = sceneData and sceneData[blockId]

	if MapRegionPolygonUtils.isEmptyScene(sceneData) then
		return {}
	end

	if type(region) ~= "table" then
		fail(sceneId, blockId, "missing expanded polygon; legacy dividingLine is not a fallback")
	end

	if region.sceneId ~= nil and region.sceneId ~= sceneId then
		fail(sceneId, blockId, "region belongs to another scene")
	end

	local polygon = region.polygon

	if type(polygon) ~= "table" or #polygon < 3 then
		fail(sceneId, blockId, "polygon needs at least three XYZ vertices")
	end

	local count = 0

	for index in pairs(polygon) do
		if not positiveInteger(index) or index > #polygon then
			fail(sceneId, blockId, "polygon must be a dense vertex array")
		end

		count = count + 1
	end

	if count ~= #polygon then
		fail(sceneId, blockId, "polygon has missing vertex indexes")
	end

	local result = {}

	for i, point in ipairs(polygon) do
		if type(point) ~= "table" or #point ~= 3 or not finite(point[1]) or point[2] ~= 0 or not finite(point[3]) then
			fail(sceneId, blockId, string.format("vertex %d must be finite {x,0,z}", i))
		end

		for j = 1, i - 1 do
			if point[1] == result[j][1] and point[3] == result[j][3] then
				fail(sceneId, blockId, string.format("vertices %d and %d coincide (closing vertex is implicit)", j, i))
			end
		end

		result[i] = {
			point[1],
			0,
			point[3]
		}
	end

	local area = 0

	for i, a in ipairs(result) do
		local b = result[i % count + 1]

		area = area + (a[1] - result[1][1]) * (b[3] - result[1][3]) - (b[1] - result[1][1]) * (a[3] - result[1][3])

		for j = i + 1, count do
			if j ~= i + 1 and (i ~= 1 or j ~= count) and intersects(a, b, result[j], result[j % count + 1]) then
				fail(sceneId, blockId, string.format("edges %d and %d intersect", i, j))
			end
		end

		local c = result[(i + 1) % count + 1]

		if math.abs(cross(a, b, c)) <= EPSILON and (onSegment(a, b, c) or onSegment(b, c, a)) then
			fail(sceneId, blockId, string.format("edge %d overlaps its next edge", i))
		end
	end

	if math.abs(area) <= EPSILON then
		fail(sceneId, blockId, "polygon area is zero")
	end

	return result
end

function MapRegionPolygonUtils.flatten(sceneId, blockId, polygon, convert)
	local points = {}
	local minX, maxX, minY, maxY = math.huge, -math.huge, math.huge, -math.huge

	for _, point in ipairs(polygon) do
		local x, y = point[1], point[3]

		if convert then
			x, y = convert(x, y)
		end

		if not finite(x) or not finite(y) then
			fail(sceneId, blockId, "invalid coordinate projection")
		end

		points[#points + 1], points[#points + 2] = x, y
		minX, maxX = math.min(minX, x), math.max(maxX, x)
		minY, maxY = math.min(minY, y), math.max(maxY, y)
	end

	if #polygon == 0 then
		points.aabb = {
			LEGACY_EMPTY_AABB[1],
			LEGACY_EMPTY_AABB[2],
			LEGACY_EMPTY_AABB[3],
			LEGACY_EMPTY_AABB[4]
		}
	else
		points.aabb = {
			minX,
			maxX,
			minY,
			maxY
		}
	end

	return points
end

function MapRegionPolygonUtils.buildScene(sceneId, blocks, mapAreas, areaIndexes, loader, convert)
	local ids = MapRegionPolygonUtils.getBlockIds(sceneId, blocks, mapAreas)
	local infos, list, orderedIds = {}, {}, {}

	if #ids == 0 then
		return infos, list, orderedIds
	end

	local sceneData = loader(sceneId)

	for _, blockId in ipairs(ids) do
		local block = blocks[blockId]

		if not finite(block.priority) then
			fail(sceneId, blockId, "priority must be finite")
		end

		local points = MapRegionPolygonUtils.flatten(sceneId, blockId, MapRegionPolygonUtils.getPolygon(sceneId, blockId, sceneData), convert)

		points.priority = block.priority
		points.functionTypeValue = block["function"] and block["function"][1] or nil
		points.blockId = blockId
		infos[blockId] = {
			priority = points.priority,
			functionTypeValue = points.functionTypeValue
		}
		list[#list + 1] = points
	end

	table.sort(list, function(a, b)
		if a.priority ~= b.priority then
			return a.priority < b.priority
		end

		if areaIndexes[a.blockId] ~= nil ~= (areaIndexes[b.blockId] ~= nil) then
			return areaIndexes[a.blockId] ~= nil
		end

		return a.blockId < b.blockId
	end)

	for i, points in ipairs(list) do
		orderedIds[i] = points.blockId
	end

	return infos, list, orderedIds
end

return MapRegionPolygonUtils
