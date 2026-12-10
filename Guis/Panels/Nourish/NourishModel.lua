-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Nourish\\NourishModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ClientUtils = require("Utils.ClientUtils")
local ItemData = require("Data.item_data")
local MapAreaConfigData = require("Data.map_area_config_data")
local MapBlockConfigData = require("Data.map_block_config_data")
local SceneLeylineTreeTemplateData = require("Data.scene_leylineTree_template_data")
local SysConfigData = require("Data.sys_config_data")
local LeylineFlowerUtils = require("Common.Utils.LeylineFlowerUtils")
local ItemUtils = require("Common.Utils.ItemUtils")
local PetEvolveItemSubData = require("Data.pet_evolve_item_sub_data")
local NourishModel = Class.LightClass("NourishModel", UIModel)

function NourishModel:getConsumeCostItemCount(itemId)
	local num = ClientUtils.getItemCountById(itemId) or 0

	return num
end

function NourishModel:getConsumeCostItemInfo(itemId)
	local ret = {}

	ret.icon = ItemData[itemId].icon

	return ret
end

function NourishModel:getWeatherCost(leylineTreeId, blockId)
	local blockData = blockId and MapBlockConfigData[blockId]

	if blockId and not blockData then
		return nil
	end

	local treeData = SceneLeylineTreeTemplateData[leylineTreeId]
	local areaId = blockData and blockData.mapAreaId or treeData and treeData.areaId
	local areaData = areaId and MapAreaConfigData[areaId]

	return areaData and areaData.leylinetreeChangeMeteorologyCost
end

function NourishModel:getCurrencyItemList(curFunc, leylineTreeId, blockId)
	local cost

	if curFunc == "Weather" then
		cost = self:getWeatherCost(leylineTreeId, blockId)
	else
		cost = SysConfigData.LEYLINEFLOWER_NOURISH_COST
	end

	local itemList, seen = {}, {}

	for itemId in pairs(cost or {}) do
		itemList[#itemList + 1] = itemId
		seen[itemId] = true
	end

	table.sort(itemList)

	if curFunc == "Weather" then
		local costItemCount = #itemList

		for i = 1, costItemCount do
			local subData = PetEvolveItemSubData[itemList[i]]
			local alternativeItem = subData and subData.alternativeItem

			if alternativeItem and not seen[alternativeItem] then
				itemList[#itemList + 1] = alternativeItem
				seen[alternativeItem] = true
			end
		end
	end

	return itemList
end

function NourishModel:getWeatherConsumeInfo(leylineTreeId, blockId)
	local cost = self:getWeatherCost(leylineTreeId, blockId)

	if not cost then
		return nil
	end

	local itemId, needNum = next(cost)

	if not itemId or needNum <= 0 then
		return nil
	end

	local enough, realCost, _, replacedInfo = ItemUtils._getRealIdNumDictWithAlternative(pg.me, cost)
	local shortageKind

	if not enough then
		local totalOwn = ItemUtils.getItemCountById(pg.me, itemId, true)
		local enoughWithLocked = needNum <= totalOwn
		local subData = PetEvolveItemSubData[itemId]

		if not enoughWithLocked and subData then
			local alternativeNeed = math.ceil((needNum - totalOwn) / subData.num * subData.alternativeItemNum)

			enoughWithLocked = alternativeNeed <= ItemUtils.getItemCountById(pg.me, subData.alternativeItem, true)
		end

		shortageKind = enoughWithLocked and "locked" or "lack"
	end

	return {
		itemId = itemId,
		needNum = needNum,
		enough = enough,
		realCost = realCost,
		replacedInfo = replacedInfo,
		shortageKind = shortageKind
	}
end

function NourishModel:isSameWeatherCost(confirmedCost, realCost)
	if not confirmedCost then
		return false
	end

	for itemId, num in pairs(realCost) do
		if num ~= (confirmedCost[itemId] or 0) then
			return false
		end
	end

	for itemId, num in pairs(confirmedCost) do
		if num ~= (realCost[itemId] or 0) then
			return false
		end
	end

	return true
end

function NourishModel:getLeylineTreeDesc(leylineTreeId)
	for k, v in pairs(MapAreaConfigData) do
		if v.treeId == leylineTreeId then
			return v.probabilityDes
		end
	end
end

function NourishModel:getLeylineTreeWeatherDesc(leylineTreeId)
	for k, v in pairs(MapAreaConfigData) do
		if v.treeId == leylineTreeId then
			return v.meteorologyDetailDes
		end
	end

	return nil
end

function NourishModel:getBlockAreaInfo(leylineTreeId)
	local allBlockAreaIds = SceneLeylineTreeTemplateData[leylineTreeId].blockArea
	local leftStart = 1
	local leftEnd = math.ceil(#allBlockAreaIds / 2)
	local rightStart = leftEnd + 1
	local rightEnd = #allBlockAreaIds
	local leftAreas = {}

	for i = leftStart, leftEnd do
		leftAreas[#leftAreas + 1] = {
			blockId = allBlockAreaIds[i],
			areaName = pg.getLocalizationText(MapBlockConfigData[allBlockAreaIds[i]].areaName)
		}
	end

	local rightAreas = {}

	for i = rightStart, rightEnd do
		rightAreas[#rightAreas + 1] = {
			blockId = allBlockAreaIds[i],
			areaName = pg.getLocalizationText(MapBlockConfigData[allBlockAreaIds[i]].areaName)
		}
	end

	return leftAreas, rightAreas
end

function NourishModel:setNourishProp(propId, count)
	self.nourishPropId = propId
	self.nourishPropCount = count
end

function NourishModel:getNourishCountInfo(treeId)
	local freeMaxCount = SysConfigData.LEYLINEFLOWER_NOURISH_FREEMAXCOUNT or 0
	local nourishCount = pg.me.nourishCount

	if nourishCount == nil then
		nourishCount = -freeMaxCount
	end

	local dailyNourishMap = pg.me.dailyNourishMap
	local dailyNourishCount = treeId and dailyNourishMap and dailyNourishMap[treeId] or 0
	local maxCount = LeylineFlowerUtils.getNourishMaxCount(pg.me)
	local hasFree = nourishCount < 0

	return {
		nourishCount = nourishCount,
		freeMaxCount = freeMaxCount,
		freeRemainCount = hasFree and -nourishCount or 0,
		hasFree = hasFree,
		needPay = not hasFree,
		displayCount = dailyNourishCount,
		maxCount = maxCount,
		reachMax = maxCount ~= nil and maxCount <= dailyNourishCount
	}
end

return NourishModel
