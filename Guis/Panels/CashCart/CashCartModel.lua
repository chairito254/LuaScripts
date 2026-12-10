-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CashCart\\CashCartModel.lua

local logger = require("Core.Log.LoggerManager").getLogger("CashCartModel")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local CommodityData = require("Data.shopmall_commodity_data")
local ItemData = require("Data.item_data")
local ShopmallTabGroupData = require("Data.shopmall_tab_group_data")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local CashCartModel = Class.LightClass("CashCartModel", UIModel)

function CashCartModel.getPlayerCartCommodityList()
	local result = {}
	local shopMallCart = pg.me and pg.me.shopMallCart

	if shopMallCart then
		for commodityId, cartItem in pairs(shopMallCart) do
			local finalCommodityId = tonumber(cartItem.shopCommodityId) or tonumber(commodityId)

			if finalCommodityId then
				result[#result + 1] = {
					commodityId = finalCommodityId,
					buyCount = math.max(1, tonumber(cartItem.num) or 1),
					time = tonumber(cartItem.time) or 0
				}
			end
		end
	end

	table.sort(result, function(a, b)
		if a.time == b.time then
			return a.commodityId < b.commodityId
		end

		return a.time > b.time
	end)

	return result
end

function CashCartModel:setCommodityList(commodityList)
	self._selectedByCommodityId = {}
	self._countByCommodityId = {}
	self._unavailableCommodityIds = {}

	local groupOrder = {}
	local groupItems = {}
	local unavailableItems = {}

	for _, cartItem in ipairs(commodityList or {}) do
		local commodityId = cartItem.commodityId
		local commodityInfo = CommodityData[commodityId]

		if commodityInfo then
			local data = {}

			for k, v in pairs(commodityInfo) do
				data[k] = v
			end

			data.tIndex = 0
			data.commodityId = commodityId
			data.buyCount = math.max(1, tonumber(cartItem.buyCount) or 1)
			data.selected = true

			if self:isCommodityPurchasable(data) then
				local groupId = commodityInfo.tabGroupId or 0

				if not groupItems[groupId] then
					groupItems[groupId] = {}
					groupOrder[#groupOrder + 1] = groupId
				end

				groupItems[groupId][#groupItems[groupId] + 1] = data
			else
				data.isUnavailable = true
				unavailableItems[#unavailableItems + 1] = data
				self._unavailableCommodityIds[#self._unavailableCommodityIds + 1] = commodityId
			end

			self._selectedByCommodityId[commodityId] = true
			self._countByCommodityId[commodityId] = data.buyCount
		else
			logger:warning("setCommodityList: commodityId=%s 配置不存在", tostring(commodityId))
		end
	end

	self._listData = {}

	for _, groupId in ipairs(groupOrder) do
		local groupData = ShopmallTabGroupData[groupId]

		self._listData[#self._listData + 1] = {
			tIndex = 1,
			groupId = groupId,
			tabName = groupData and groupData.tabName
		}

		for _, item in ipairs(groupItems[groupId]) do
			self._listData[#self._listData + 1] = item
		end
	end

	if #unavailableItems > 0 then
		self._listData[#self._listData + 1] = {
			gameStringKey = "SHOP_CART_LOCK",
			tIndex = 1,
			isUnavailableGroup = true
		}

		for _, item in ipairs(unavailableItems) do
			self._listData[#self._listData + 1] = item
		end
	end
end

function CashCartModel:getListData()
	return self._listData or {}
end

function CashCartModel:isCommodityPurchasable(data)
	if not data or not ClientCashShopUtils.isCommodityOnShelf(data, data.commodityId) then
		return false
	end

	return ClientCashShopUtils.getCommodityState(data) == ClientCashShopUtils.COMMODITY_STATE.NORMAL
end

function CashCartModel:setCommoditySelected(commodityId, selected)
	self._selectedByCommodityId[commodityId] = selected == true
end

function CashCartModel:setAllSelected(selected)
	local target = selected == true

	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 then
			data.selected = target
			self._selectedByCommodityId[data.commodityId] = target
		end
	end
end

function CashCartModel:isAllSelected()
	local hasCommodity = false

	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 then
			hasCommodity = true

			if not self._selectedByCommodityId[data.commodityId] then
				return false
			end
		end
	end

	return hasCommodity
end

function CashCartModel:getSelectedCommodityIds(purchasableOnly)
	local result = {}

	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 and self._selectedByCommodityId[data.commodityId] and (not purchasableOnly or self:isCommodityPurchasable(data)) then
			result[#result + 1] = data.commodityId
		end
	end

	return result
end

function CashCartModel:getUnavailableCommodityIds()
	local result = {}

	for _, commodityId in ipairs(self._unavailableCommodityIds or {}) do
		result[#result + 1] = commodityId
	end

	return result
end

function CashCartModel:cancelCommodityCountEditing()
	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 then
			data.isEditingCount = false
			data.pendingBuyCount = nil
		end
	end
end

function CashCartModel:setCommodityCount(commodityId, count)
	local finalCount = math.max(1, tonumber(count) or 1)
	local changed = self._countByCommodityId[commodityId] ~= finalCount

	self._countByCommodityId[commodityId] = finalCount

	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 and data.commodityId == commodityId then
			data.buyCount = finalCount

			break
		end
	end

	if changed then
		self:refreshDiscountSelections()
	end
end

function CashCartModel:getSelectedCostList(strict)
	self:refreshDiscountSelections()

	local costByItemId = {}
	local itemIdOrder = {}

	for _, data in ipairs(self._listData or {}) do
		if data.tIndex == 0 and self._selectedByCommodityId[data.commodityId] and self:isCommodityPurchasable(data) then
			local costs = ClientCashShopUtils.getCommodityCostList(data.commodityId, self._countByCommodityId[data.commodityId] or data.buyCount or 1)

			if strict and not costs then
				return nil
			end

			local coupon = self:getSelectedDiscountCoupon(data.commodityId)

			for _, cost in ipairs(costs or {}) do
				if not costByItemId[cost.itemId] then
					costByItemId[cost.itemId] = 0
					itemIdOrder[#itemIdOrder + 1] = cost.itemId
				end

				costByItemId[cost.itemId] = costByItemId[cost.itemId] + (cost.totalPrice or 0)
			end

			if coupon then
				costByItemId[coupon.currencyId] = costByItemId[coupon.currencyId] - coupon.reductionAmount
			end
		end
	end

	local result = {}

	for _, itemId in ipairs(itemIdOrder) do
		result[#result + 1] = {
			itemId = itemId,
			itemCount = costByItemId[itemId]
		}
	end

	return result
end

function CashCartModel:getPurchaseConfirmationData()
	local commodityIds = self:getSelectedCommodityIds(true)
	local cart = pg.me and pg.me.shopMallCart

	if #commodityIds == 0 or not cart then
		return nil
	end

	local couponUniqueIds = self:getPurchaseDiscountCoupons(commodityIds)

	if not couponUniqueIds then
		return nil
	end

	local confirmation = {
		commodityIds = commodityIds,
		counts = {},
		items = {},
		couponUniqueIds = couponUniqueIds
	}
	local gender = ClientCashShopUtils.getPlayerGender()

	for _, commodityId in ipairs(commodityIds) do
		local commodity = CommodityData[commodityId]
		local count = self._countByCommodityId[commodityId]
		local cartItem = cart[commodityId]

		if not commodity or not count or not cartItem or tonumber(cartItem.num) ~= count then
			return nil
		end

		local itemId = ClientCashShopUtils.getGenderConvertedItemId(commodity.itemId, gender)

		itemId = itemId and ItemData[itemId] and itemId or commodity.itemId

		if not ItemData[itemId] then
			return nil
		end

		confirmation.counts[commodityId] = count
		confirmation.items[#confirmation.items + 1] = {
			ownNum = 1,
			hideOwnNum = true,
			id = itemId,
			sourceItemId = commodity.itemId,
			skipConditionConvert = itemId ~= commodity.itemId,
			num = (commodity.num or 1) * count
		}
	end

	confirmation.costs = self:getSelectedCostList(true)

	return confirmation.costs and confirmation or nil
end

function CashCartModel:isPurchaseConfirmationValid(confirmation)
	local current = self:getPurchaseConfirmationData()

	if not current or #current.commodityIds ~= #confirmation.commodityIds or #current.costs ~= #confirmation.costs then
		return false
	end

	for index, commodityId in ipairs(current.commodityIds) do
		if commodityId ~= confirmation.commodityIds[index] or current.counts[commodityId] ~= confirmation.counts[commodityId] or current.couponUniqueIds[commodityId] ~= confirmation.couponUniqueIds[commodityId] or current.items[index].id ~= confirmation.items[index].id or current.items[index].num ~= confirmation.items[index].num then
			return false
		end
	end

	for index, cost in ipairs(current.costs) do
		local previous = confirmation.costs[index]

		if cost.itemId ~= previous.itemId or cost.itemCount ~= previous.itemCount then
			return false
		end
	end

	return true
end

function CashCartModel:getDiscountBuyCount(commodityId)
	return self._countByCommodityId[commodityId] or 1
end

function CashCartModel:isDiscountCommodityValid(commodityId)
	for _, data in ipairs(self._listData or EMPTY_TABLE) do
		if data.tIndex == 0 and data.commodityId == commodityId then
			return self:isCommodityPurchasable(data)
		end
	end

	return false
end

function CashCartModel:refreshDiscountSelections()
	local used = {}

	for _, data in ipairs(self._listData or EMPTY_TABLE) do
		local id = data.commodityId
		local genId = self._discountSelections and self._discountSelections[id]

		if genId and genId ~= 0 then
			local valid = false

			if not used[genId] and self:isCommodityPurchasable(data) then
				for _, coupon in ipairs(ClientCashShopUtils.getCommodityDiscountCouponList(id, self:getDiscountBuyCount(id))) do
					if coupon.genId == genId and coupon.canUse then
						valid = true

						break
					end
				end
			end

			if valid then
				used[genId] = true
			else
				self._discountSelections[id] = 0
			end
		end
	end

	for id in pairs(self._discountSelections or EMPTY_TABLE) do
		if not self._countByCommodityId[id] then
			self._discountSelections[id] = nil
		end
	end
end

function CashCartModel:getDiscountCouponList(commodityId)
	self:refreshDiscountSelections()

	local coupons = ClientCashShopUtils.getCommodityDiscountCouponList(commodityId, self:getDiscountBuyCount(commodityId))
	local valid = self:isDiscountCommodityValid(commodityId)
	local occupied = {}

	for id, genId in pairs(self._discountSelections or EMPTY_TABLE) do
		if id ~= commodityId and genId ~= 0 then
			occupied[genId] = true
		end
	end

	for _, coupon in ipairs(coupons) do
		coupon.canUseForCommodity = valid and coupon.canUse
		coupon.isOccupiedByOtherCommodity = occupied[coupon.genId] == true
		coupon.isOccupied = coupon.isOccupied or coupon.isOccupiedByOtherCommodity
		coupon.canUse = coupon.canUseForCommodity and not coupon.isOccupied
	end

	table.sort(coupons, ClientCashShopUtils.compareDiscountCoupons)

	return coupons
end

function CashCartModel:getSelectedDiscountCoupon(commodityId, coupons)
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		return nil
	end

	local genId = self._discountSelections and self._discountSelections[commodityId]

	if not genId or genId == 0 then
		return nil
	end

	for _, coupon in ipairs(coupons or self:getDiscountCouponList(commodityId)) do
		if coupon.genId == genId and coupon.canUse then
			return coupon
		end
	end
end

function CashCartModel:setDiscountCoupon(commodityId, genId)
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		return false
	end

	if not self._discountActive or not self:isDiscountCommodityValid(commodityId) then
		return false
	end

	local selected

	if genId ~= 0 then
		for _, coupon in ipairs(self:getDiscountCouponList(commodityId)) do
			if coupon.genId == genId and coupon.canUse then
				selected = coupon

				break
			end
		end

		if not selected then
			return false
		end
	end

	self._discountSelections[commodityId] = genId

	return true, selected
end

function CashCartModel:getDiscountPrice(commodityId, buyCount)
	local count = buyCount or self:getDiscountBuyCount(commodityId)
	local coupons = ClientCashShopUtils.getCommodityDiscountCouponList(commodityId, count)
	local coupon = self:getSelectedDiscountCoupon(commodityId, coupons)

	return ClientCashShopUtils.getCommodityDiscountPrice(commodityId, coupon, count)
end

function CashCartModel:getPurchaseDiscountCoupons(commodityIds)
	local previous = {}

	for _, id in ipairs(commodityIds) do
		previous[id] = (self._discountSelections or EMPTY_TABLE)[id] or 0
	end

	self:refreshDiscountSelections()

	local result = {}

	for _, id in ipairs(commodityIds) do
		local genId = (self._discountSelections or EMPTY_TABLE)[id] or 0

		if genId ~= previous[id] then
			return nil
		end

		result[id] = tostring(genId)
	end

	return result
end

function CashCartModel.compareDiscountExpiry(left, right)
	if left.endTime ~= right.endTime then
		return left.endTime < right.endTime
	end

	return left.genId < right.genId
end

function CashCartModel:matchDiscountCoupons(commodityIds, candidates, coupons)
	local u, v, matched, previous = {}, {}, {
		[0] = 0
	}, {}
	local columnCount = #coupons + #commodityIds

	for row = 0, #commodityIds do
		u[row] = 0
	end

	for col = 0, columnCount do
		v[col] = 0
		matched[col] = 0
	end

	for row = 1, #commodityIds do
		matched[0] = row

		local col, minimum, visited = 0, {}, {}

		for j = 1, columnCount do
			minimum[j] = math.huge
		end

		repeat
			visited[col] = true

			local currentRow, delta, nextCol = matched[col], math.huge, 0

			for j = 1, columnCount do
				if not visited[j] then
					local coupon = coupons[j] and candidates[currentRow][coupons[j].genId]
					local cost = -(coupon and coupon.reductionAmount or 0) - u[currentRow] - v[j]

					if cost < minimum[j] then
						minimum[j] = cost
						previous[j] = col
					end

					if delta > minimum[j] then
						delta = minimum[j]
						nextCol = j
					end
				end
			end

			for j = 0, columnCount do
				if visited[j] then
					u[matched[j]] = u[matched[j]] + delta
					v[j] = v[j] - delta
				elseif j > 0 then
					minimum[j] = minimum[j] - delta
				end
			end

			col = nextCol
		until matched[col] == 0

		repeat
			local before = previous[col]

			matched[col] = matched[before]
			col = before
		until col == 0
	end

	local result = {}

	for _, id in ipairs(commodityIds) do
		result[id] = 0
	end

	for col, coupon in ipairs(coupons) do
		local row = matched[col]

		if row > 0 and candidates[row][coupon.genId] then
			result[commodityIds[row]] = coupon.genId
		end
	end

	return result
end

function CashCartModel:initializeDiscountCoupons()
	self._discountActive = true
	self._discountSession = (self._discountSession or 0) + 1

	local ids, candidates, coupons, seen = {}, {}, {}, {}

	for _, data in ipairs(self._listData or EMPTY_TABLE) do
		if data.tIndex == 0 and self:isCommodityPurchasable(data) then
			ids[#ids + 1] = data.commodityId

			local row = {}

			candidates[#candidates + 1] = row

			for _, coupon in ipairs(ClientCashShopUtils.getCommodityDiscountCouponList(data.commodityId, self:getDiscountBuyCount(data.commodityId))) do
				if coupon.canUse then
					row[coupon.genId] = coupon

					if not seen[coupon.genId] then
						seen[coupon.genId] = true
						coupons[#coupons + 1] = coupon
					end
				end
			end
		end
	end

	table.sort(coupons, CashCartModel.compareDiscountExpiry)

	self._discountSelections = self:matchDiscountCoupons(ids, candidates, coupons)
end

return CashCartModel
