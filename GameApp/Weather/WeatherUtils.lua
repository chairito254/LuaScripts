-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Weather\\WeatherUtils.lua

local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local VoxelConst = require("Common.Const.VoxelConst")
local SceneData = require("Data.scene_data")
local MapBlockConfigData = require("Data.map_block_config_data")
local WeatherUtils = {}

WeatherUtils.SNOW_WEATHER_IDS = {
	[3] = true,
	[13] = true
}
WeatherUtils.FOOTSTEP_WEATHER_EXCLUDE = bit.bor(VoxelConst.VoxelMaterialDef.Water, VoxelConst.VoxelMaterialDef.WaterBottom, VoxelConst.VoxelMaterialDef.AirWall)

function WeatherUtils.isSnowWeather(weatherId)
	return WeatherUtils.SNOW_WEATHER_IDS[weatherId] == true
end

function WeatherUtils.needsFootStepWeather(material)
	local voxel = VoxelConst.VoxelMaterialDef

	return bit.band(material, voxel.Snow) == 0 and bit.band(material, voxel.WeatherCheck) ~= 0 and bit.band(material, voxel.Ground) ~= 0 and bit.band(material, WeatherUtils.FOOTSTEP_WEATHER_EXCLUDE) == 0
end

local function getFootStepWeather(entity, position)
	local space = entity.space

	if not space or space ~= pg.space then
		return 0
	end

	if space:isHomeland() then
		return space:getWeather()
	end

	local map = pg.game and pg.game.map

	if not map then
		return 0
	end

	position = position or entity:getPosition()

	local sceneId = map.mainSceneId
	local MapHelper = require("GameApp.Map.MapHelper")
	local blockList = map:checkValidScene(sceneId) and MapHelper.GetMainSceneBlockList(sceneId) or nil
	local areaChanged = entity._footStepWeatherSpace ~= space or entity._footStepWeatherSceneId ~= sceneId or entity._footStepWeatherMap ~= map or entity._footStepWeatherBlocks ~= blockList or entity._footStepWeatherAreaId == nil or entity._footStepWeatherX ~= position.x or entity._footStepWeatherZ ~= position.z

	if areaChanged then
		local areaId

		if blockList then
			areaId = MapHelper.queryMinPriorityBlock(sceneId, position, blockList)
		end

		entity._footStepWeatherSpace = space
		entity._footStepWeatherSceneId = sceneId
		entity._footStepWeatherMap = map
		entity._footStepWeatherBlocks = blockList
		entity._footStepWeatherX = position.x
		entity._footStepWeatherZ = position.z
		entity._footStepWeatherAreaId = areaId
	end

	local areaId = entity._footStepWeatherAreaId
	local block = MapBlockConfigData[areaId]
	local performance = block and block.weatherPerformance

	if performance and #performance == 1 and performance[1][2] > 0 then
		return performance[1][1]
	end

	local scene = SceneData[space.sceneId]

	if scene and scene.forceWeatherType and scene.forceWeatherType > 0 then
		return scene.forceWeatherType
	end

	return space:getWeatherByAreaId(areaId)
end

function WeatherUtils.resolveFootStepMaterial(entity, material, position)
	if WeatherUtils.needsFootStepWeather(material) and WeatherUtils.isSnowWeather(getFootStepWeather(entity, position)) then
		return bit.bor(material, VoxelConst.VoxelMaterialDef.Snow)
	end

	return material
end

function WeatherUtils.canLeaveFootPrint(material)
	return bit.band(VoxelConst.FootStepMaterialVal, material) ~= 0
end

function WeatherUtils:getWeatherStateName(weatherId)
	for key, value in pairs(UIConst.WeatherState) do
		if value == weatherId then
			return key
		end
	end

	return nil
end

return WeatherUtils
