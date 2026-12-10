-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CashCartDiscount\\CashCartDiscountModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local CashCartDiscountModel = Class.LightClass("CashCartDiscountModel", UIModel)

function CashCartDiscountModel:initialize(commodityId, couponContext)
	self.commodityId = commodityId
	self.couponContext = couponContext
	self.couponSession = couponContext and couponContext._discountSession
	self.selectedGenId = 0

	self:refreshCoupons()

	local coupon

	if couponContext then
		coupon = couponContext:getSelectedDiscountCoupon(commodityId, self.coupons)
	else
		coupon = ClientCashShopUtils.getSelectedCommodityDiscountCoupon(commodityId, self.coupons)
	end

	self.selectedGenId = coupon and coupon.genId or 0
end

function CashCartDiscountModel:refreshCoupons()
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		self.coupons = {}
		self.selectedGenId = 0

		return
	end

	if self.couponContext then
		if self.couponContext._discountActive and self.couponSession == self.couponContext._discountSession then
			self.coupons = self.couponContext:getDiscountCouponList(self.commodityId)
		else
			self.coupons = {}
		end
	else
		self.coupons = ClientCashShopUtils.getCommodityDiscountCouponList(self.commodityId)
	end

	if not self:getSelectedCoupon() then
		self.selectedGenId = 0
	end
end

function CashCartDiscountModel:getSelectedCoupon()
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		return nil
	end

	for _, coupon in ipairs(self.coupons or {}) do
		if coupon.genId == self.selectedGenId and coupon.canUse then
			return coupon
		end
	end
end

function CashCartDiscountModel:toggleCoupon(genId)
	self:refreshCoupons()

	if self.selectedGenId == genId then
		self.selectedGenId = 0

		return
	end

	for _, coupon in ipairs(self.coupons) do
		if coupon.genId == genId and coupon.canUse then
			self.selectedGenId = genId

			return
		end
	end
end

function CashCartDiscountModel:getDisplayCost()
	local count = self.couponContext and self.couponContext:getDiscountBuyCount(self.commodityId) or 1

	return ClientCashShopUtils.getCommodityDiscountPrice(self.commodityId, self:getSelectedCoupon(), count)
end

function CashCartDiscountModel:confirmSelection()
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		return false
	end

	if self.couponContext then
		if not self.couponContext._discountActive or self.couponSession ~= self.couponContext._discountSession then
			return false
		end

		return self.couponContext:setDiscountCoupon(self.commodityId, self.selectedGenId)
	end

	return ClientCashShopUtils.setCommodityDiscountCoupon(self.commodityId, self.selectedGenId)
end

return CashCartDiscountModel
