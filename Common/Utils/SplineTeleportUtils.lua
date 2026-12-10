-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\SplineTeleportUtils.lua

local Utils = require("Common.Utils.Utils")
local SplineTeleportUtils = {}
local corridorBoundsCache = setmetatable({}, {
	__mode = "k"
})

function SplineTeleportUtils.clearCache()
	corridorBoundsCache = setmetatable({}, {
		__mode = "k"
	})
end

local CHUNK_SEGMENTS = 32

local function buildChunkBounds(samples, count, firstSeg, lastSeg)
	local minX, maxX, minZ, maxZ, maxHalfWidth = math.huge, -math.huge, math.huge, -math.huge, 0

	for seg = firstSeg, lastSeg do
		local a, b = samples[seg], samples[seg % count + 1]
		local ax, az = a.position[1], a.position[3]
		local bx, bz = b.position[1], b.position[3]

		if ax < minX then
			minX = ax
		end

		if maxX < ax then
			maxX = ax
		end

		if bx < minX then
			minX = bx
		end

		if maxX < bx then
			maxX = bx
		end

		if az < minZ then
			minZ = az
		end

		if maxZ < az then
			maxZ = az
		end

		if bz < minZ then
			minZ = bz
		end

		if maxZ < bz then
			maxZ = bz
		end

		if maxHalfWidth < a.halfWidth then
			maxHalfWidth = a.halfWidth
		end

		if maxHalfWidth < b.halfWidth then
			maxHalfWidth = b.halfWidth
		end
	end

	return {
		minX = minX - maxHalfWidth,
		maxX = maxX + maxHalfWidth,
		minZ = minZ - maxHalfWidth,
		maxZ = maxZ + maxHalfWidth,
		firstSeg = firstSeg,
		lastSeg = lastSeg
	}
end

local function getCorridorBounds(corridor)
	local samples = corridor and corridor.samples
	local count = samples and #samples or 0

	if count == 0 then
		return nil
	end

	local cached = corridorBoundsCache[corridor]

	if cached and cached.count == count and cached.first == samples[1] then
		return cached
	end

	local bounds = {
		count = count,
		first = samples[1]
	}
	local segCount = corridor.closed and count or count - 1
	local chunks

	if segCount > 0 then
		chunks = {}

		for firstSeg = 1, segCount, CHUNK_SEGMENTS do
			local lastSeg = firstSeg + CHUNK_SEGMENTS - 1

			if segCount < lastSeg then
				lastSeg = segCount
			end

			chunks[#chunks + 1] = buildChunkBounds(samples, count, firstSeg, lastSeg)
		end

		local minX, maxX, minZ, maxZ = math.huge, -math.huge, math.huge, -math.huge

		for i = 1, #chunks do
			local chunk = chunks[i]

			if minX > chunk.minX then
				minX = chunk.minX
			end

			if maxX < chunk.maxX then
				maxX = chunk.maxX
			end

			if minZ > chunk.minZ then
				minZ = chunk.minZ
			end

			if maxZ < chunk.maxZ then
				maxZ = chunk.maxZ
			end
		end

		bounds.minX, bounds.maxX, bounds.minZ, bounds.maxZ = minX, maxX, minZ, maxZ
	else
		bounds.minX, bounds.maxX, bounds.minZ, bounds.maxZ = math.huge, -math.huge, math.huge, -math.huge
	end

	bounds.chunks = chunks
	corridorBoundsCache[corridor] = bounds

	return bounds
end

local function finite(value)
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function array(value, minimum)
	if not Utils.isTable(value) or minimum > #value then
		return false
	end

	local count = 0

	for key in pairs(value) do
		if type(key) ~= "number" or key < 1 or key ~= math.floor(key) or key > #value then
			return false
		end

		count = count + 1
	end

	return count == #value
end

local function position(value)
	return array(value, 3) and #value == 3 and finite(value[1]) and finite(value[2]) and finite(value[3])
end

function SplineTeleportUtils.validateConfig(areaData)
	if not Utils.isTable(areaData) or not position(areaData.position) then
		return false, "invalid_outer_position"
	end

	local shape = areaData.areaShapeType or 0

	if shape ~= 0 and shape ~= 2 then
		return false, "unsupported_outer_shape"
	end

	local loadType = areaData.areaLoadType or 0

	if loadType ~= 0 and loadType ~= 1 then
		return false, "unsupported_load_type"
	end

	if areaData.height ~= nil and not finite(areaData.height) then
		return false, "invalid_outer_height"
	end

	if shape == 0 then
		if not finite(areaData.radius) or areaData.radius <= 0 then
			return false, "invalid_outer_radius"
		end
	else
		local points = areaData.areaPoints

		if not array(points, 6) or #points % 2 ~= 0 then
			return false, "invalid_outer_polygon"
		end

		for _, value in ipairs(points) do
			if not finite(value) then
				return false, "invalid_outer_polygon_number"
			end
		end

		local signedArea = 0

		for i = 1, #points, 2 do
			local j = i + 2

			if j > #points then
				j = 1
			end

			signedArea = signedArea + points[i] * points[j + 1] - points[j] * points[i + 1]
		end

		if signedArea == 0 then
			return false, "degenerate_outer_polygon"
		end
	end

	local config = areaData.splineTeleport

	if not Utils.isTable(config) or config.schemaVersion ~= 1 then
		return false, "unknown_schema"
	end

	if type(config.effectKey) ~= "string" then
		return false, "invalid_identity"
	end

	if not array(config.corridors, 1) then
		return false, "empty_corridors"
	end

	local ids = {}

	for _, corridor in ipairs(config.corridors) do
		if not Utils.isTable(corridor) or type(corridor.id) ~= "string" or corridor.id == "" or ids[corridor.id] then
			return false, "invalid_corridor_id"
		end

		ids[corridor.id] = true

		if type(corridor.closed) ~= "boolean" or not array(corridor.samples, corridor.closed and 3 or 2) then
			return false, "invalid_samples"
		end

		for _, sample in ipairs(corridor.samples) do
			if not Utils.isTable(sample) or not position(sample.position) or not finite(sample.halfWidth) or sample.halfWidth <= 0 or not finite(sample.heightAbove) or sample.heightAbove < 0 or not finite(sample.heightBelow) or sample.heightBelow < 0 or sample.heightAbove + sample.heightBelow <= 0 then
				return false, "invalid_sample"
			end
		end

		local count = #corridor.samples

		for i = 1, corridor.closed and count or count - 1 do
			local a, b = corridor.samples[i].position, corridor.samples[i % count + 1].position

			if a[1] == b[1] and a[3] == b[3] then
				return false, "degenerate_segment"
			end
		end
	end

	return true
end

function SplineTeleportUtils.isInsideOuter(areaData, point)
	local center = areaData.position
	local height = areaData.height or 0

	if height > 0 and (point[2] < center[2] or point[2] > center[2] + height) then
		return false
	end

	if (areaData.areaShapeType or 0) == 0 then
		return (point[1] - center[1])^2 + (point[3] - center[3])^2 < areaData.radius^2
	end

	local points, inside = areaData.areaPoints, false

	for i = 1, #points, 2 do
		local j = i + 2

		if j > #points then
			j = 1
		end

		local ax, az, bx, bz = points[i], points[i + 1], points[j], points[j + 1]
		local cross = (point[1] - ax) * (bz - az) - (point[3] - az) * (bx - ax)

		if cross == 0 and point[1] >= math.min(ax, bx) and point[1] <= math.max(ax, bx) and point[3] >= math.min(az, bz) and point[3] <= math.max(az, bz) then
			return true
		end

		if az > point[3] ~= (bz > point[3]) and point[1] < (bx - ax) * (point[3] - az) / (bz - az) + ax then
			inside = not inside
		end
	end

	return inside
end

function SplineTeleportUtils.isInsideSegment(a, b, point)
	local ap, bp = a.position, b.position
	local dx, dz = bp[1] - ap[1], bp[3] - ap[3]
	local lengthSquared = dx * dx + dz * dz

	if lengthSquared <= 0 then
		return false
	end

	local t = math.max(0, math.min(1, ((point[1] - ap[1]) * dx + (point[3] - ap[3]) * dz) / lengthSquared))
	local x, y, z = ap[1] + dx * t, ap[2] + (bp[2] - ap[2]) * t, ap[3] + dz * t
	local width = a.halfWidth + (b.halfWidth - a.halfWidth) * t
	local above = a.heightAbove + (b.heightAbove - a.heightAbove) * t
	local below = a.heightBelow + (b.heightBelow - a.heightBelow) * t

	return (point[1] - x)^2 + (point[3] - z)^2 <= width * width and point[2] >= y - below and point[2] <= y + above
end

function SplineTeleportUtils.isInsideCorridors(corridors, point)
	local x, z = point[1], point[3]

	for _, corridor in ipairs(corridors) do
		local bounds = getCorridorBounds(corridor)

		if bounds == nil or x >= bounds.minX and x <= bounds.maxX and z >= bounds.minZ and z <= bounds.maxZ then
			local samples, count = corridor.samples, #corridor.samples
			local chunks = bounds and bounds.chunks

			if chunks then
				for i = 1, #chunks do
					local chunk = chunks[i]

					if x >= chunk.minX and x <= chunk.maxX and z >= chunk.minZ and z <= chunk.maxZ then
						for seg = chunk.firstSeg, chunk.lastSeg do
							if SplineTeleportUtils.isInsideSegment(samples[seg], samples[seg % count + 1], point) then
								return true
							end
						end
					end
				end
			else
				for i = 1, corridor.closed and count or count - 1 do
					if SplineTeleportUtils.isInsideSegment(samples[i], samples[i % count + 1], point) then
						return true
					end
				end
			end
		end
	end

	return false
end

return SplineTeleportUtils
