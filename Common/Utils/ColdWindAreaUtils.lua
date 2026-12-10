-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\ColdWindAreaUtils.lua

local Utils = require("Common.Utils.Utils")
local ColdWindAreaUtils = {}
local FLOAT_EPSILON = 1.401298464324817e-45
local DEFAULT_EFFECT_VANISH_TIME = 0.8

local function readVector(value, fallback)
	if value == nil then
		value = fallback
	end

	if not Utils.isTable(value) then
		return
	end

	local x, y, z = value[1] or value.x, value[2] or value.y, value[3] or value.z

	if x ~= nil and y ~= nil and z ~= nil then
		return {
			x,
			y,
			z
		}
	end
end

local function readEffectKey(value)
	if type(value) ~= "string" or value == "" then
		return ""
	end

	return value
end

local function readVanishTime(value)
	if type(value) ~= "number" or value ~= value or value <= 0 or value == math.huge then
		return DEFAULT_EFFECT_VANISH_TIME
	end

	return value
end

local function readLeadTime(value)
	if type(value) ~= "number" or value ~= value or value < 0 or value == math.huge then
		return 0
	end

	return value
end

function ColdWindAreaUtils.makeAreaKey(sandboxId, levelItemId)
	return tostring(sandboxId) .. ":" .. tostring(levelItemId)
end

function ColdWindAreaUtils.readConfig(majorConfig)
	if not Utils.isTable(majorConfig) then
		return
	end

	local config = {
		shapeType = majorConfig.shapeType or 1,
		center = readVector(majorConfig.center, {
			0,
			0,
			0
		}),
		radius = majorConfig.radius == nil and 5 or majorConfig.radius,
		height = majorConfig.height == nil and 5 or majorConfig.height,
		points = {},
		windDirection = readVector(majorConfig.windDirection, {
			0,
			0,
			1
		}),
		windForce = majorConfig.windForce == nil and 0 or majorConfig.windForce,
		windInterval = majorConfig.windInterval == nil and 10 or majorConfig.windInterval,
		windDuration = majorConfig.windDuration == nil and 5 or majorConfig.windDuration,
		fixedTemperature = majorConfig.fixedTemperature == nil and 0 or majorConfig.fixedTemperature,
		heatRadiationRate = majorConfig.heatRadiationRate == nil and 0 or majorConfig.heatRadiationRate,
		buffId = majorConfig.buffId == nil and 0 or majorConfig.buffId,
		buffSettlementInterval = majorConfig.buffSettlementInterval == nil and 1 or majorConfig.buffSettlementInterval,
		debuffTemperatureThreshold = majorConfig.debuffTemperatureThreshold == nil and 0 or majorConfig.debuffTemperatureThreshold,
		playerWindEffectKey = readEffectKey(majorConfig.playerWindEffectKey),
		screenWindEffectKey = readEffectKey(majorConfig.screenWindEffectKey),
		playerWindEffectVanishTime = readVanishTime(majorConfig.playerWindEffectVanishTime),
		windEffectLeadTime = readLeadTime(majorConfig.windEffectLeadTime)
	}

	for _, key in ipairs({
		"radius",
		"height",
		"windForce",
		"windInterval",
		"windDuration",
		"fixedTemperature",
		"heatRadiationRate",
		"buffId",
		"buffSettlementInterval",
		"debuffTemperatureThreshold"
	}) do
		if config[key] == nil then
			return
		end
	end

	if config.center == nil or config.windDirection == nil or config.shapeType ~= 0 and config.shapeType ~= 1 and config.shapeType ~= 2 or config.windForce < 0 or config.heatRadiationRate < 0 or config.windInterval <= 0 or config.windDuration <= 0 or config.windDuration >= config.windInterval or config.buffId < 0 or config.buffId ~= math.floor(config.buffId) or config.buffSettlementInterval <= 0 then
		return
	end

	local direction = config.windDirection

	if direction[1] * direction[1] + direction[2] * direction[2] + direction[3] * direction[3] <= FLOAT_EPSILON then
		return
	end

	if config.shapeType ~= 2 and config.radius <= 0 or config.shapeType ~= 1 and config.height <= 0 then
		return
	end

	if config.shapeType == 2 then
		if not Utils.isTable(majorConfig.points) or #majorConfig.points < 3 then
			return
		end

		for i, value in ipairs(majorConfig.points) do
			config.points[i] = readVector(value)

			if config.points[i] == nil then
				return
			end
		end
	end

	return config
end

function ColdWindAreaUtils.getCycleState(config, started, epoch, now)
	if not started or not config or epoch == nil or now == nil then
		return false, -1, nil, nil, nil
	end

	local interval, duration = config.windInterval, config.windDuration

	if interval == nil or duration == nil or interval <= 0 or duration <= 0 or interval <= duration then
		return false, -1, nil, nil, nil
	end

	local calm = interval - duration

	if now < epoch then
		return false, -1, epoch + calm, epoch + interval, epoch + calm
	end

	local serial = math.floor((now - epoch) / interval)

	if now < epoch + serial * interval then
		serial = serial - 1
	elseif now >= epoch + (serial + 1) * interval then
		serial = serial + 1
	end

	local first, last = epoch + serial * interval + calm, epoch + (serial + 1) * interval
	local active = first <= now and now < last

	return active, serial, first, last, active and last or first
end

function ColdWindAreaUtils.buildWorldShape(config, position, rotation, scale)
	if not config then
		return
	end

	position = readVector(position, {
		0,
		0,
		0
	})
	rotation = readVector(rotation, {
		0,
		0,
		0
	})
	scale = readVector(scale, {
		1,
		1,
		1
	})

	if not position or not rotation or not scale then
		return
	end

	local determinant = scale[1] * scale[2] * scale[3]

	if math.abs(determinant) <= FLOAT_EPSILON then
		return
	end

	local rot = Quaternion.Euler(rotation[1], rotation[2], rotation[3])

	local function transformPoint(point)
		local world = rot:MulVec3(Vector3(point[1] * scale[1], point[2] * scale[2], point[3] * scale[3]))

		return {
			world.x + position[1],
			world.y + position[2],
			world.z + position[3]
		}
	end

	local shape = {
		shapeType = config.shapeType,
		center = transformPoint(config.center),
		radius = config.radius,
		height = config.height
	}

	if not readVector(shape.center) then
		return
	end

	if config.shapeType == 2 then
		shape.points = {}

		for i, point in ipairs(config.points) do
			local world = transformPoint({
				config.center[1] + point[1],
				config.center[2],
				config.center[3] + point[3]
			})

			if not readVector(world) then
				return
			end

			shape.points[i] = {
				world[1],
				world[3]
			}
		end
	end

	return shape
end

local function dcamp(value, less, equal, greater)
	if value < 0 then
		return less
	end

	if value < FLOAT_EPSILON then
		return equal
	end

	return greater
end

local function containsPolygon(points, x, z)
	local updown, crossing = 0, false
	local j = #points

	for i = 1, #points do
		local p1, p2 = points[j], points[i]
		local cross = 0

		if math.abs(p2[2] - p1[2]) >= FLOAT_EPSILON and (z - p1[2]) * (z - p2[2]) < FLOAT_EPSILON then
			cross = dcamp((z - p1[2]) * (p2[1] - p1[1]) / (p2[2] - p1[2]) + p1[1] - x, 0, 2, 1)
		end

		if cross == 2 then
			return true
		end

		if cross == 1 then
			local first, last = dcamp(p1[2] - z, -1, 0, 1), dcamp(p2[2] - z, -1, 0, 1)

			if first * last < 0 then
				crossing, updown = not crossing, last
			elseif first == 0 and last ~= 0 and updown * last <= 0 then
				crossing, updown = not crossing, -last
			elseif last == 0 and first ~= 0 and updown * first <= 0 then
				crossing, updown = not crossing, -first
			end
		end

		j = i
	end

	return crossing
end

function ColdWindAreaUtils.containsPosition(shape, position)
	local point = readVector(position)

	if not shape or not point then
		return false
	end

	local dx, dy, dz = point[1] - shape.center[1], point[2] - shape.center[2], point[3] - shape.center[3]

	if shape.shapeType == 1 then
		return dx * dx + dy * dy + dz * dz < shape.radius * shape.radius
	end

	if dy < 0 or dy > shape.height then
		return false
	end

	if shape.shapeType == 0 then
		return dx * dx + dz * dz < shape.radius * shape.radius
	end

	return shape.shapeType == 2 and containsPolygon(shape.points, point[1], point[3]) or false
end

function ColdWindAreaUtils.getWindLeadState(config, started, epoch, now)
	local active, _serial, windStart, _windEnd, nextTransition = ColdWindAreaUtils.getCycleState(config, started, epoch, now)

	if windStart == nil then
		return false, nil
	end

	local lead = readLeadTime(config.windEffectLeadTime)

	if lead <= 0 then
		return active, nextTransition
	end

	if active then
		return true, nextTransition
	end

	local leadStart = windStart - lead

	if leadStart <= now then
		return true, windStart
	end

	return false, leadStart
end

return ColdWindAreaUtils
