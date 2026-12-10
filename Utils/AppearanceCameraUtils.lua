-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\AppearanceCameraUtils.lua

local AppearanceData = require("Data.appearance_data")
local AppearancePointData = require("Data.appearance_point_data")
local cameraDataLoaded, AppearanceCameraData = pcall(require, "Data.appearance_camera_data")

if not cameraDataLoaded then
	if not tostring(AppearanceCameraData):find("module 'Data.appearance_camera_data' not found", 1, true) then
		require("Core.Log.LoggerManager").getLogger("Avatar"):error("Failed to load appearance_camera_data: " .. tostring(AppearanceCameraData))
	end

	AppearanceCameraData = {}
elseif type(AppearanceCameraData) ~= "table" and type(AppearanceCameraData) ~= "userdata" then
	require("Core.Log.LoggerManager").getLogger("Avatar"):error("appearance_camera_data must return a table")

	AppearanceCameraData = {}
end

local Utils = require("Common.Utils.Utils")
local AppearanceCameraUtils = {}

local function isFinite(value)
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function readRange(value)
	if Utils.isTable(value) and isFinite(value[1]) and isFinite(value[2]) and value[1] <= value[2] then
		return {
			value[1],
			value[2]
		}
	end
end

function AppearanceCameraUtils.getPreset(cameraId, body)
	if body ~= 11 and body ~= 21 then
		return nil
	end

	if not isFinite(cameraId) or cameraId <= 0 or cameraId % 1 ~= 0 then
		return nil
	end

	local camera = AppearanceCameraData[cameraId]
	local data = Utils.isTable(camera) and camera[body] or nil

	if not Utils.isTable(data) then
		return nil
	end

	local state = {}

	for _, key in ipairs({
		"springArmLen",
		"pivotX",
		"pivotY",
		"dirX",
		"dirY",
		"dirZ",
		"duration"
	}) do
		state[key] = data[key]
	end

	state.dirX = state.dirX or 0
	state.dirY = state.dirY or 180
	state.dirZ = state.dirZ or 0
	state.duration = state.duration or 0.35

	for _, value in pairs(state) do
		if not isFinite(value) then
			return nil
		end
	end

	if not isFinite(state.springArmLen) or state.springArmLen <= 0 or not isFinite(state.pivotX) or not isFinite(state.pivotY) or state.duration < 0 or state.dirX < -80 or state.dirX > 80 or state.dirZ ~= 0 then
		return nil
	end

	return state, cameraId
end

function AppearanceCameraUtils.resolve(pointId, appearanceId, body)
	local appearance = appearanceId and AppearanceData[appearanceId]

	if appearance then
		local state, presetId = AppearanceCameraUtils.getPreset(appearance.camera, body)

		if state then
			return state, presetId
		end
	end

	if not pointId and appearance then
		pointId = appearance.partId or appearance.points and appearance.points[1]
	end

	local point = pointId and AppearancePointData[pointId]

	if point then
		return AppearanceCameraUtils.getPreset(point.camera, body)
	end
end

function AppearanceCameraUtils.getCameraConfig(fallback, configured)
	local config = Utils.deepCopyTable(fallback or {})

	config.constrainPivot = true

	if not Utils.isTable(configured) then
		return config
	end

	for _, key in ipairs({
		"zoomSpeed",
		"fov",
		"minZoomVerticalMoveScale",
		"maxZoomOffsetY",
		"defaultY"
	}) do
		if isFinite(configured[key]) and (key ~= "fov" or configured[key] > 0 and configured[key] < 180) then
			config[key] = configured[key]
		end
	end

	local minZoom = configured.minZoom == nil and config.minZoom or configured.minZoom
	local maxZoom = configured.maxZoom == nil and config.maxZoom or configured.maxZoom

	if isFinite(minZoom) and isFinite(maxZoom) and minZoom > 0 and minZoom <= maxZoom then
		config.minZoom, config.maxZoom = minZoom, maxZoom
	end

	if isFinite(configured.defaultZoom) and configured.defaultZoom > 0 then
		config.defaultZoom = math.max(config.minZoom, math.min(config.maxZoom, configured.defaultZoom))
	end

	for _, key in ipairs({
		"minZoomOffsetY",
		"maxZoomOffsetYRange",
		"pivotXRange"
	}) do
		config[key] = readRange(configured[key]) or config[key]
	end

	if Utils.isTable(configured.minZoomOffsetYSplit) then
		config.minZoomOffsetYSplit = config.minZoomOffsetYSplit or {}

		for _, key in ipairs({
			"Hair",
			"Chest",
			"Waist",
			"Thigh",
			"Foot"
		}) do
			if isFinite(configured.minZoomOffsetYSplit[key]) then
				config.minZoomOffsetYSplit[key] = configured.minZoomOffsetYSplit[key]
			end
		end
	end

	return config
end

return AppearanceCameraUtils
