-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\TemperatureUtils.lua

local TemperatureUtils = {}
local pages = {
	"Cold3",
	"Cold2",
	"Cold1",
	"Normal",
	"Hot1",
	"Hot2",
	"Hot3"
}

function TemperatureUtils.isFinite(value)
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

function TemperatureUtils.reloadConfigs()
	TemperatureUtils.segments = require("Data.temperature_display_data")

	local profiles = require("Data.temperature_adaptability_config_data")

	TemperatureUtils.profiles = profiles

	assert((type(profiles) == "table" or type(profiles) == "userdata") and (type(profiles[0]) == "table" or type(profiles[0]) == "userdata"), "温度适应性数据必须包含默认方案 0")

	for id = 1, 7 do
		local row = TemperatureUtils.segments[id]

		assert(row and (row.page == nil or row.page == pages[id]) and TemperatureUtils.isFinite(row.tempMin) and TemperatureUtils.isFinite(row.tempMax) and row.tempMin < row.tempMax, "温度显示表 ID 1～7 或区间无效")
		assert(row.tempMin == math.floor(row.tempMin) and row.tempMax == math.floor(row.tempMax), "温度通知和上报使用整数，分档边界必须是整数")
		assert(id == 1 or TemperatureUtils.segments[id - 1].tempMax == row.tempMin, "温度显示表区间必须连续")
	end

	for _, row in pairs(profiles) do
		assert(type(row) == "table" or type(row) == "userdata", "温度适应性方案必须是列表")

		for id = 1, 7 do
			local buffId = row[pages[id]] or 0

			assert(TemperatureUtils.isFinite(buffId) and buffId >= 0 and buffId == math.floor(buffId), "温度耐受列表必须包含七个非负整数")
		end
	end
end

function TemperatureUtils.getTemperatureSegmentId(temperature)
	if not TemperatureUtils.isFinite(temperature) then
		return
	end

	for id = 1, 6 do
		if temperature < TemperatureUtils.segments[id].tempMax then
			return id
		end
	end

	return 7
end

function TemperatureUtils.getEntityAdaptabilityId(entity)
	return entity:getConfigData().temperatureAdapt or 0
end

function TemperatureUtils.getTemperatureBuffId(adaptabilityId, segmentId)
	adaptabilityId = adaptabilityId or 0

	local profile = TemperatureUtils.profiles[adaptabilityId]

	if not profile then
		return nil, "温度耐受 ID 不存在: " .. tostring(adaptabilityId)
	end

	local page = pages[segmentId]

	if page then
		return profile[page] or 0
	end
end

TemperatureUtils.reloadConfigs()

return TemperatureUtils
