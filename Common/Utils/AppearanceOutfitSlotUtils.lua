-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AppearanceOutfitSlotUtils.lua

local AppearanceData = require("Data.appearance_data")
local Point = require("Data.appearance_point_enum")
local AppearanceOutfitSlotUtils = {}

function AppearanceOutfitSlotUtils.resolveClothesSlots(customShow, canFill)
	local result = {}

	for point, configId in pairs(customShow) do
		result[point] = configId
	end

	for point = Point.Coat, Point.Cloak do
		local configId = customShow[point]
		local data = configId and AppearanceData[configId]

		if data and data.type == 2 and data.points and table.contains(data.points, point) and (not canFill or canFill(configId, point)) then
			for _, occupiedPoint in ipairs(data.points) do
				if occupiedPoint >= Point.Coat and occupiedPoint <= Point.Cloak and (result[occupiedPoint] == nil or result[occupiedPoint] == 0) then
					result[occupiedPoint] = configId
				end
			end
		end
	end

	return result
end

function AppearanceOutfitSlotUtils.getClothesDesign(outfit, point, configId)
	local designs = outfit.clothesDesigns

	if outfit.customShow[point] == configId and designs[point] then
		return designs[point]
	end

	local data = AppearanceData[configId]

	for _, sourcePoint in ipairs(data and data.points or {}) do
		if outfit.customShow[sourcePoint] == configId and designs[sourcePoint] then
			return designs[sourcePoint]
		end
	end
end

return AppearanceOutfitSlotUtils
