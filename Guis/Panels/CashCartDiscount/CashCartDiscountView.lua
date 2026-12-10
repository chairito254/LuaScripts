-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CashCartDiscount\\CashCartDiscountView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ItemData = require("Data.item_data")
local Time = require("Core.Common.Time")
local UIConst = require("Const.UIConst")
local CashCartDiscountView = Class.LightClass("CashCartDiscountView", UIView)

function CashCartDiscountView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.listUList = objectReference:GetRefValue("listUList")
	self.titleTxt = objectReference:GetRefValue("titleTxt")
	self.title2Txt = objectReference:GetRefValue("title2Txt")
	self.allSelectTxt = objectReference:GetRefValue("allSelectTxt")
	self.closeBtn = objectReference:GetRefValue("closeBtn")
	self.moneyUButton = objectReference:GetRefValue("moneyUButton")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.infoBtnUButton = objectReference:GetRefValue("infoBtnUButton")

	local confirmReference = self.btnConfirmUButton:GetComponent("ObjectReference")

	self.confirmTxtNameUText = confirmReference:GetRefValue("txtNameUText")
end

function CashCartDiscountView:setupView()
	self.listUList.groupType = CS.XGUI.EGroupType.None

	ClientTextUtils.setText(self.titleTxt, pg.getGameString("CASH_DISCOUNT_CARD_TITLE1"))
	ClientTextUtils.setText(self.title2Txt, pg.getGameString("CASH_DISCOUNT_CARD_TITLE2"))
	ClientTextUtils.setText(self.confirmTxtNameUText, pg.getGameString("CASH_DISCOUNT_CARD_USE"))
end

function CashCartDiscountView:refresh(coupons, cost)
	self.listUList:SetList(coupons)
	ClientCashShopUtils.refreshDiscountMoney(self.moneyUButton, cost)
end

function CashCartDiscountView:renderCouponItem(button, coupon, selected, onToggle, onExpired, onUnavailable)
	local objectReference = button:GetComponent("ObjectReference")
	local cartItem = objectReference:GetRefValue("CartItemUButton")
	local btnCheck = objectReference:GetRefValue("btnCheckUButton")
	local itemButton = objectReference:GetRefValue("itemUButton")
	local nameTxt = objectReference:GetRefValue("nameTxt")
	local txtDesc = objectReference:GetRefValue("txtDesc")
	local txtTips = objectReference:GetRefValue("txtTips")
	local countDown = objectReference:GetRefValue("countDownUCountDown")

	ClientTextUtils.setText(nameTxt, LuaUIUtils.getNameByItemId(coupon.id, true))

	local itemData = ItemData[coupon.id]
	local description = not coupon.canUse and coupon.unavailableReason and pg.getGameString(coupon.unavailableReason) or pg.getLocalizationText(itemData and itemData.itemDes or "")

	ClientTextUtils.setText(txtDesc, description)
	LuaUIUtils.renderItem(itemButton, {
		skipConditionConvert = true,
		id = coupon.id,
		num = coupon.count
	})

	local isLimited = coupon.endTime ~= nil and coupon.endTime > 0 and coupon.endTime < math.huge
	local isExpired = isLimited and coupon.endTime <= Time.getSecond()
	local applicable = coupon.canUseForCommodity

	if applicable == nil then
		applicable = coupon.canUse
	end

	local state = (isExpired or not applicable) and 2 or isLimited and 1 or 0

	cartItem:TryChangePage("State", state)
	cartItem:TryChangePage("Tips", coupon.isOccupiedByOtherCommodity and 1 or 0)
	ClientTextUtils.setText(txtTips, isExpired and pg.getGameString("CASH_DISCOUNT_CARD_OUT") or coupon.isOccupied and pg.getGameString("CASH_DISCOUNT_CARD_USED") or not coupon.canUse and pg.getGameString("CASH_DISCOUNT_CARD_CANT") or "")

	countDown.luaFinished = nil

	countDown:Stop()

	local showCountDown = isLimited and not isExpired

	countDown:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not showCountDown)
	countDown:SetActive(showCountDown)

	if showCountDown then
		countDown.luaFinished = onExpired

		LuaUIUtils.setCountDownTime(countDown, coupon.endTime, UIConst.TimeType.Short)
	end

	btnCheck.luaSelectChanged = nil
	btnCheck.buttonType = CS.XGUI.EButtonType.Default
	cartItem.buttonType = CS.XGUI.EButtonType.Default

	local canSelect = coupon.canUse and state ~= 2

	selected = selected and canSelect

	cartItem:SetSelected(selected)
	btnCheck:SetSelected(selected)
	btnCheck:TryChangePage("button", selected and 5 or 0)

	btnCheck.interactable = true
	btnCheck.visualInteractable = canSelect
	btnCheck.luaClick = canSelect and onToggle or onUnavailable
	cartItem.luaClick = canSelect and onToggle or onUnavailable
end

return CashCartDiscountView
