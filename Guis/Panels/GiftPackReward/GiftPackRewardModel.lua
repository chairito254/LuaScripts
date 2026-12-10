-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GiftPackReward\\GiftPackRewardModel.lua

local logger = require("Core.Log.LoggerManager").getLogger("GiftPackRewardModel")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ShopMallCommodityData = require("Data.shopmall_commodity_data")
local ShopMallGiftData = require("Data.shopmall_gift_data")
local GiftPackRewardModel = Class.LightClass("GiftPackRewardModel", UIModel)

function GiftPackRewardModel:beginDiscountSelection(commodityId)
	self._discountSession = (self._discountSession or 0) + 1
	self._discountActive = commodityId ~= nil
	self._commodityId = commodityId
	self._selectedCouponId = nil
end

function GiftPackRewardModel:getDiscountBuyCount()
	return 1
end

function GiftPackRewardModel:getDiscountCouponList(commodityId)
	if not self._discountActive or commodityId ~= self._commodityId then
		return {}
	end

	return ClientCashShopUtils.getCommodityDiscountCouponList(commodityId)
end

function GiftPackRewardModel:getSelectedDiscountCoupon(commodityId, coupons)
	if not self._discountActive or commodityId ~= self._commodityId or self._selectedCouponId == 0 then
		return nil
	end

	for _, coupon in ipairs(coupons or self:getDiscountCouponList(commodityId)) do
		if coupon.canUse and (self._selectedCouponId == nil or coupon.genId == self._selectedCouponId) then
			return coupon
		end
	end
end

function GiftPackRewardModel:setDiscountCoupon(commodityId, genId)
	if not self._discountActive or commodityId ~= self._commodityId or not ClientCashShopUtils.isDiscountCouponEnabled() then
		return false
	end

	local valid, coupon = ClientCashShopUtils.checkPurchaseDiscountCoupon(commodityId, 1, genId)

	if not valid then
		return false
	end

	self._selectedCouponId = genId

	return true, coupon
end

function GiftPackRewardModel:costItemEnough(commodityId)
	local commodityData = ShopMallCommodityData[commodityId]
	local giftData = ShopMallGiftData[commodityData.itemId]

	if giftData.giftPackType == 3 then
		return true
	end

	return ClientCashShopUtils.canAffordCommodity(commodityId, 1)
end

return GiftPackRewardModel
