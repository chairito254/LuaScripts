-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GiftPackReward\\GiftPackRewardView.lua

local logger = require("Core.Log.LoggerManager").getLogger("GiftPackRewardView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local GiftPackRewardView = Class.LightClass("GiftPackRewardView", UIView)

function GiftPackRewardView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.textLimitUBaseText = objectReference:GetRefValue("textLimitUBaseText")
	self.listItemUList = objectReference:GetRefValue("listItemUList")
	self.txtTltleUBaseText = objectReference:GetRefValue("txtTltleUBaseText")
	self.textContentBaseText = objectReference:GetRefValue("textContentBaseText")
	self.moneyUButton = objectReference:GetRefValue("moneyUButton")
	self.btnBuyUButton = objectReference:GetRefValue("btnBuyUButton")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.giftUImage = objectReference:GetRefValue("giftUImage")
	self.root = objectReference:GetRefValue("root")
	self.discountUContent = objectReference:GetRefValue("discountUContent")

	local buyObjectReference = self.btnBuyUButton:GetComponent("ObjectReference")

	self.btnBuyConfirmUButton = buyObjectReference:GetRefValue("uIBtn1stConfirmUButton")
	self.btnBuyTxtNameUText = buyObjectReference:GetRefValue("txtNameUText")
	self.btnBuyKeyHotKeyContent = buyObjectReference:GetRefValue("keyHotKeyContent")
	self.btnCloseBGUButton = objectReference:GetRefValue("btnCloseBGUButton")
	self.timeUCountDown = objectReference:GetRefValue("timeUCountDown")
	self.tagUWidget = objectReference:GetRefValue("tagUWidget")
	self.tagTxt = objectReference:GetRefValue("tagTxt")
end

function GiftPackRewardView:refreshDiscountCoupon(commodityId, couponContext)
	local coupon = self.discountUContent and ClientCashShopUtils.refreshDiscountCoupon(self.discountUContent, commodityId, function(selectedCoupon)
		self:onDiscountCouponChanged(commodityId, selectedCoupon)
	end, couponContext)

	self:onDiscountCouponChanged(commodityId, coupon)
end

function GiftPackRewardView:onDiscountCouponChanged(commodityId, coupon)
	self.discountCoupon = coupon

	local availableCoupon = self.discountUContent and ClientCashShopUtils.getCommodityDiscountCoupon(commodityId)

	self.root:TryChangePage("Discount", availableCoupon and 1 or 0)

	if self.moneyUButton then
		ClientCashShopUtils.refreshDiscountMoney(self.moneyUButton, ClientCashShopUtils.getCommodityDiscountPrice(commodityId, coupon))
	end
end

return GiftPackRewardView
