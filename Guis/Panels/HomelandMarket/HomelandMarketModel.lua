-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomelandMarket\\HomelandMarketModel.lua

local Class = require("Core.Framework.Class")
local ItemUtils = require("Common.Utils.ItemUtils")
local ItemConst = require("Common.Const.ItemConst")
local UIModel = require("Guis.UIModel")
local HomelandItemToMaterialData = require("Data.homeland_item_to_material_data")
local HomelandMaterialConfigData = require("Data.homeland_material_config_data")
local HomelandMaterialShopData = require("Data.homeland_material_shop_data")
local HomelandConfigData = require("Data.homeland_config_data")
local HomeObjectData = require("Data.home_object_data")
local ItemData = require("Data.item_data")
local HomelandMarketModel = Class.LightClass("HomelandMarketModel", UIModel)

function HomelandMarketModel:isHighPrice(shopId, materialId)
	local highPriceStore = pg.me.homelandOrderInfo.highPriceStore[shopId]

	if not highPriceStore then
		return false
	end

	for _, highMaterialId in ipairs(highPriceStore.materials) do
		if materialId == highMaterialId then
			return true
		end
	end

	return false
end

function HomelandMarketModel:getHighPriceCountLeft(shopId, materialId)
	if not shopId or not materialId then
		return
	end

	local highPriceStore = pg.me.homelandOrderInfo.highPriceStore[shopId] or {}
	local soldMaterialToNum = highPriceStore.highPriceCountToday or {}
	local soldNum = soldMaterialToNum[materialId] or 0
	local materialInfo = HomelandMaterialConfigData[materialId] or {}

	return materialInfo.goodPriceLimit - soldNum
end

function HomelandMarketModel:getOwnCount(itemId)
	local ownCount = ItemUtils.getItemCountById(pg.me, itemId)

	if pg.me.space.itemMap[itemId] then
		ownCount = ownCount + pg.me.space.itemMap[itemId]
	end

	return ownCount
end

function HomelandMarketModel:getMarketList(shopId)
	local res = {}
	local highPriceStore = pg.me.homelandOrderInfo.highPriceStore[shopId] or {}
	local rate = highPriceStore.priceMultiple or 1
	local shopData = HomelandMaterialShopData[shopId] or {}

	for _, materialId in ipairs(shopData) do
		local materialInfo = HomelandMaterialConfigData[materialId] or {}
		local itemId = materialInfo.itemId

		if itemId then
			local itemInfo = ItemData[itemId]

			if itemInfo then
				local isHighPrice = self:isHighPrice(shopId, materialId)

				if isHighPrice then
					local highPriceCountLeft = self:getHighPriceCountLeft(shopId, materialId)
					local ownCount = self:getOwnCount(itemId)

					table.insert(res, {
						itemId = itemId,
						materialId = materialId,
						currencyItemId = materialInfo.price[1],
						currencyNum = math.ceil(materialInfo.price[2] * rate),
						icon = itemInfo.icon,
						count = highPriceCountLeft,
						ownCount = ownCount,
						selectorCount = math.min(ownCount, highPriceCountLeft),
						quality = itemInfo.quality
					})
				end
			end
		end
	end

	return res
end

function HomelandMarketModel:isMaterialInShop(shopId, materialId)
	local shopData = HomelandMaterialShopData[shopId] or {}

	for _, matIdForSell in ipairs(shopData) do
		if matIdForSell == materialId then
			return true
		end
	end

	return false
end

function HomelandMarketModel:getShopItemInfo(shopId, itemId, itemCount, currencyItemFilter, homeType)
	if not shopId or not itemId then
		return
	end

	local itemData = ItemData[itemId]

	if not itemData or homeType ~= 0 and itemData.homeType ~= homeType then
		return
	end

	local furnitureData = HomeObjectData[itemId]
	local furnitureShopId = furnitureData and furnitureData.canSellInHomelandShop

	if furnitureShopId and furnitureShopId ~= 0 then
		if shopId ~= furnitureShopId or not furnitureData.buyMoneyType or not furnitureData.buyMoneyNum or furnitureData.buyMoneyNum <= 0 then
			return
		end

		local sellPriceRate = HomelandConfigData.homelandSellPriceRate or 0.5

		if not sellPriceRate or sellPriceRate <= 0 then
			return
		end

		if currencyItemFilter and furnitureData.buyMoneyType ~= currencyItemFilter then
			return
		end

		return {
			rate = 1,
			itemId = itemId,
			icon = itemData.icon,
			quality = itemData.quality,
			count = itemCount,
			currencyItemId = furnitureData.buyMoneyType,
			currencyNum = math.ceil(furnitureData.buyMoneyNum * sellPriceRate)
		}
	end

	local materialId = HomelandItemToMaterialData[itemId]

	if materialId then
		local materialInfo = HomelandMaterialConfigData[materialId]

		if materialInfo and self:isMaterialInShop(shopId, materialId) then
			local price = materialInfo.price or {}

			if currencyItemFilter and price[1] ~= currencyItemFilter then
				return
			end

			local highPriceStore = pg.me.homelandOrderInfo.highPriceStore[shopId] or {}
			local priceMultiple = highPriceStore.priceMultiple or 1
			local rate = self:isHighPrice(shopId, materialId) and priceMultiple or 1

			return {
				itemId = itemId,
				materialId = materialId,
				icon = itemData.icon,
				quality = itemData.quality,
				count = itemCount,
				currencyItemId = price[1],
				currencyNum = math.ceil(price[2] * rate),
				rate = rate
			}
		end
	end
end

function HomelandMarketModel:getInventoryList(shopId, currencyItemFilter, homeType)
	local itemDic = {}
	local homelandInvIds = {
		ItemConst.INV_TYPE_HOMELAND,
		ItemConst.INV_TYPE_HOMELAND_FURNITURE
	}

	for _, invId in ipairs(homelandInvIds) do
		local itemBag = ItemUtils.getTypedBag(pg.me, invId)

		if itemBag then
			for _, packSlot in itemBag:items() do
				local packSlotCount = packSlot.count

				if packSlotCount > 0 and not packSlot:isStatusLocked() then
					local itemId = packSlot.id
					local itemInfo = self:getShopItemInfo(shopId, itemId, packSlotCount, currencyItemFilter, homeType)

					if itemInfo then
						if itemDic[itemId] then
							itemDic[itemId].count = itemDic[itemId].count + itemInfo.count
						else
							itemDic[itemId] = itemInfo
						end
					end
				end
			end
		end
	end

	for itemId, itemCount in pairs(pg.me.space.itemMap) do
		if itemCount > 0 then
			local itemInfo = self:getShopItemInfo(shopId, itemId, itemCount, currencyItemFilter, homeType)

			if itemInfo then
				if itemDic[itemId] then
					itemDic[itemId].count = itemDic[itemId].count + itemInfo.count
				else
					itemDic[itemId] = itemInfo
				end
			end
		end
	end

	local res = {}

	for _, itemInfo in pairs(itemDic) do
		table.insert(res, itemInfo)
	end

	itemDic = nil

	table.sort(res, function(a, b)
		if a.rate ~= b.rate then
			return a.rate > b.rate
		elseif a.quality ~= b.quality then
			return a.quality > b.quality
		elseif a.currencyNum ~= b.currencyNum then
			return a.currencyNum > b.currencyNum
		elseif a.count ~= b.count then
			return a.count > b.count
		else
			return a.itemId < b.itemId
		end
	end)

	return res
end

return HomelandMarketModel
