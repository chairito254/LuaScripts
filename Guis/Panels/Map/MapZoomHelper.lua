-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\MapZoomHelper.lua

local MapZoomHelper = {}
local EPSILON = 1e-06

local function clamp(value, minimum, maximum)
	return math.max(minimum, math.min(maximum, value))
end

function MapZoomHelper.snapGlobalMinimum(scales, zoom, targetLog, hasGlobalStage, snapRatio)
	local minimum = scales[1]

	if hasGlobalStage and targetLog <= math.log(minimum) and zoom <= minimum * (1 + snapRatio) then
		return minimum
	end

	return zoom
end

function MapZoomHelper.getStage(scales, zoom, previousStage, hasGlobalStage, hysteresis)
	local count = #scales

	if zoom <= scales[1] or not hasGlobalStage and zoom <= scales[1] + EPSILON then
		return count
	end

	if zoom >= scales[count] - EPSILON then
		return 1
	end

	local first = hasGlobalStage and count > 1 and 2 or 1
	local value = math.log(zoom)
	local nearest, distance = first, math.huge

	for i = first, count do
		local candidate = math.abs(value - math.log(scales[i]))

		if candidate < distance then
			nearest, distance = i, candidate
		end
	end

	local previous = previousStage and count + 1 - previousStage

	if previous and first <= previous and previous <= count and math.abs(previous - nearest) == 1 then
		local old, new = math.log(scales[previous]), math.log(scales[nearest])
		local margin = math.abs(new - old) * (hysteresis or 0)
		local middle = (old + new) * 0.5

		if old < new and value < middle + margin or new < old and value > middle - margin then
			nearest = previous
		end
	end

	return count + 1 - nearest
end

function MapZoomHelper.getSliderValue(scales, zoom)
	if #scales < 2 or zoom <= scales[1] then
		return 0
	end

	for i = 2, #scales do
		if zoom <= scales[i] then
			local lower, upper = math.log(scales[i - 1]), math.log(scales[i])
			local fraction = lower < upper and (math.log(zoom) - lower) / (upper - lower) or 0

			return (i - 2 + fraction) / (#scales - 1)
		end
	end

	return 1
end

function MapZoomHelper.getSliderZoom(scales, value)
	if #scales < 2 or value <= 0 then
		return scales[1]
	end

	if value >= 1 then
		return scales[#scales]
	end

	local position = value * (#scales - 1)
	local index = math.floor(position) + 1
	local fraction = position - (index - 1)

	return math.exp(math.log(scales[index]) * (1 - fraction) + math.log(scales[index + 1]) * fraction)
end

function MapZoomHelper.getNextZoom(scales, zoom, direction)
	if direction > 0 then
		for i = 1, #scales do
			if scales[i] > zoom + EPSILON then
				return scales[i]
			end
		end

		return scales[#scales]
	end

	for i = #scales, 1, -1 do
		if scales[i] < zoom - EPSILON then
			return scales[i]
		end
	end

	return scales[1]
end

function MapZoomHelper.getStickSpeed(value, deadzone)
	deadzone = clamp(deadzone, 0, 0.99)

	if deadzone >= math.abs(value) then
		return 0
	end

	return (value < 0 and -1 or 1) * clamp((math.abs(value) - deadzone) / (1 - deadzone), 0, 1)
end

function MapZoomHelper.advance(current, target, speed, deltaTime, followTime, minimum, maximum)
	local nextTarget = clamp(target + speed * deltaTime, minimum, maximum)

	if deltaTime <= 0 then
		return current, target
	end

	if followTime <= 0 then
		return nextTarget, nextTarget
	end

	local rate = (nextTarget - target) / deltaTime
	local decay = math.exp(-deltaTime / followTime)
	local nextCurrent = nextTarget - rate * followTime + (current - target + rate * followTime) * decay

	nextCurrent = clamp(nextCurrent, minimum, maximum)

	if math.abs(nextCurrent - nextTarget) < EPSILON then
		nextCurrent = nextTarget
	end

	return nextCurrent, nextTarget
end

return MapZoomHelper
