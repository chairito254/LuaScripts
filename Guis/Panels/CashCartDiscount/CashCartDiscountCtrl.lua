-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CashCartDiscount\\CashCartDiscountCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local CashCartDiscountModel = require("Guis.Panels.CashCartDiscount.CashCartDiscountModel")
local CashCartDiscountView = require("Guis.Panels.CashCartDiscount.CashCartDiscountView")
local NoticeDef = require("Common.NoticeDef")
local MessageName = require("Const.MessageName")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local CashCartDiscountCtrl = Class.LightClass("CashCartDiscountCtrl", UICtrl)

CashCartDiscountCtrl.modelClz = CashCartDiscountModel
CashCartDiscountCtrl.viewClz = CashCartDiscountView
CashCartDiscountCtrl.messages = {
	[MessageName.COMMON_SWITCH_STATE_CHANGED] = {
		"onCommonSwitchStateChanged",
		true
	}
}

function CashCartDiscountCtrl:checkOpenExtra(info)
	return ClientCashShopUtils.isDiscountCouponEnabled()
end

function CashCartDiscountCtrl:onCommonSwitchStateChanged()
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		self._onConfirm = nil

		self:dismiss()
	end
end

function CashCartDiscountCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function CashCartDiscountCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		self:onCommonSwitchStateChanged()

		return
	end

	self._onConfirm = info and info.onConfirm

	self.model:initialize(info and info.commodityId, info and info.couponContext)
	self.view:setupView()
	self:refreshView()
end

function CashCartDiscountCtrl:onDestroy()
	self._onConfirm = nil

	UICtrl.onDestroy(self)
end

function CashCartDiscountCtrl:addListener()
	function self.view.closeBtn.luaClick()
		self:dismiss()
	end

	function self.view.btnConfirmUButton.luaClick()
		self:confirmSelection()
	end

	self.view.infoBtnUButton.enabledTooltip = false
	self.view.infoBtnUButton.luaRenderTooltip = nil

	function self.view.infoBtnUButton.luaClick()
		pg.global.ui.tips:openEventRuleDesc(pg.getGameString("CASH_DISCOUNT_CARD_RULE"))
	end

	function self.view.listUList.luaRenderItem(button, _, coupon)
		self.view:renderCouponItem(button, coupon, coupon.genId == self.model.selectedGenId, function()
			self.model:toggleCoupon(coupon.genId)
			self:refreshView()
		end, function()
			self.model:refreshCoupons()
			self:refreshView()
		end, function()
			pg.global.ui.tips:showTextTip(pg.getGameString("CASH_DISCOUNT_CARD_CANT_TIPS"))
		end)
	end
end

function CashCartDiscountCtrl:refreshView()
	self.view:refresh(self.model.coupons, self.model:getDisplayCost())
end

function CashCartDiscountCtrl:confirmSelection()
	if not ClientCashShopUtils.isDiscountCouponEnabled() then
		self:onCommonSwitchStateChanged()

		return
	end

	local success, coupon = self.model:confirmSelection()

	if not success then
		self.model:refreshCoupons()
		self:refreshView()
		pg.global.showBubbleMessage(NoticeDef.SHOPMALL_COMMODITY_CANT_BUY)

		return
	end

	local onConfirm = self._onConfirm

	self:dismiss()

	if onConfirm then
		onConfirm(coupon)
	end
end

return CashCartDiscountCtrl
