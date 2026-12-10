-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Homeland\\HomePlotUtils.lua

local HomePlotUtils = {}
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local POSITION_INT_BASE = HomeLandUtils.ORNAMENT_POSITION_INT_BASE
local PLOT_HALF_WIDTH = 10 * POSITION_INT_BASE
local PLOT_HALF_DEPTH = 7.5 * POSITION_INT_BASE
local _plotDataLoaded = false
local _plotData

local function _loadPlotData()
	if _plotDataLoaded then
		return _plotData
	end

	_plotDataLoaded = true

	local ok, data = pcall(require, "Data.new_homeland_zone_unlock_config_data")

	if ok and type(data) == "table" then
		_plotData = data
	end

	return _plotData
end

function HomePlotUtils.getPlotRange(_, plotId)
	plotId = tonumber(plotId)

	if not plotId then
		return nil
	end

	local data = _loadPlotData()
	local plot = data and data[plotId]
	local prefabPos = plot and plot.prefabPos

	if type(prefabPos) ~= "table" then
		return nil
	end

	local centerX = tonumber(prefabPos[1])
	local centerZ = tonumber(prefabPos[2])

	if not centerX or not centerZ then
		return nil
	end

	return {
		minX = centerX * POSITION_INT_BASE - PLOT_HALF_WIDTH,
		maxX = centerX * POSITION_INT_BASE + PLOT_HALF_WIDTH,
		minZ = centerZ * POSITION_INT_BASE - PLOT_HALF_DEPTH,
		maxZ = centerZ * POSITION_INT_BASE + PLOT_HALF_DEPTH
	}
end

function HomePlotUtils.isPositionInPlot(space, plotId, pos3)
	local range = HomePlotUtils.getPlotRange(space, plotId)

	if not range or type(pos3) ~= "table" then
		return false
	end

	local x = tonumber(pos3[1])
	local z = tonumber(pos3[3])

	return x ~= nil and z ~= nil and x >= range.minX and x <= range.maxX and z >= range.minZ and z <= range.maxZ
end

function HomePlotUtils.getPlotCenter(_, plotId)
	plotId = tonumber(plotId)

	if not plotId then
		return nil
	end

	local data = _loadPlotData()
	local plot = data and data[plotId]
	local prefabPos = plot and plot.prefabPos

	if type(prefabPos) ~= "table" then
		return nil
	end

	local centerX = tonumber(prefabPos[1])
	local centerZ = tonumber(prefabPos[2])

	if not centerX or not centerZ then
		return nil
	end

	return {
		centerX * POSITION_INT_BASE,
		0,
		centerZ * POSITION_INT_BASE
	}
end

return HomePlotUtils
