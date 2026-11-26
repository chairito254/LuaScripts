-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Shop\\ShopView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ShopView = Class.LightClass("ShopView", UIView)

function ShopView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.listCoins = self.objectReference:GetRefValue("listCoins")
	self.pbBuyUComponent = self.objectReference:GetRefValue("pbBuyUComponent")
	self.pbBuyListProp = self.objectReference:GetRefValue("pbBuyListProp")
	self.pbBuyListRogue = self.objectReference:GetRefValue("pbBuyListRogue")
	self.btnExit = self.objectReference:GetRefValue("btnExit")
	self.minusBtn = self.objectReference:GetRefValue("minusBtn")
	self.btnJumpUWidget = self.objectReference:GetRefValue("btnJumpUWidget")
	self.jumpUButton = self.objectReference:GetRefValue("jumpUButton")
	self.uIPrefabShopPanelUComponent = self.objectReference:GetRefValue("uIPrefabShopPanelUComponent")
	self.btnBuffListUButton = self.objectReference:GetRefValue("btnBuffListUButton")
	self.consoleKeyUList = self.objectReference:GetRefValue("consoleKeyUList")
	self.listTabIconUList = self.objectReference:GetRefValue("listTabIconUList")
	self.panelPropInfoUContainer = self.objectReference:GetRefValue("panelPropInfoUContainer")
	self.shopName = self.objectReference:GetRefValue("txtShopName")
	self.listTabSubUList = self.objectReference:GetRefValue("listTabSubUList")
	self.rogueBuffUBaseText = self.objectReference:GetRefValue("rogueBuffUBaseText")
	self.backgroundUImage = self.objectReference:GetRefValue("backgroundUImage")
end

function ShopView:initView()
	return
end

function ShopView:getShopTagPage()
	local ret, page = self.pbBuy:TryGetCurrentPage("switcher")

	return page
end

local buyShopTagItemComs = {}

function ShopView:getBuyShopTagItemComs(btn)
	if buyShopTagItemComs[btn] == nil then
		buyShopTagItemComs[btn] = {}

		local objectReference = btn.transform:GetComponent("ObjectReference")

		buyShopTagItemComs[btn].nameTxt = objectReference:GetRefValue("txtNameUText")
		buyShopTagItemComs[btn].consoleSelected = objectReference:GetRefValue("consoleSelected")
	end

	return buyShopTagItemComs[btn]
end

local buyPropItemsComs = {}

function ShopView:getBuyPropItemComs(btn)
	if buyPropItemsComs[btn] == nil then
		buyPropItemsComs[btn] = ClientCashShopUtils.getBuyPropItemComs(btn)
	end

	return buyPropItemsComs[btn]
end

local buyPropPriceRuleComs = {}

function ShopView:getBuyPropPriceRuleComs(btn)
	if buyPropPriceRuleComs[btn] == nil then
		buyPropPriceRuleComs[btn] = {}
		buyPropPriceRuleComs[btn].nameTxt = btn:Find("TxtName"):GetComponent("UBaseText")
		buyPropPriceRuleComs[btn].numberTxt = btn:Find("TxtNumber"):GetComponent("UBaseText")
		buyPropPriceRuleComs[btn].icon = btn:Find("TxtNumber/Icon"):GetComponent("UImage")
	end

	return buyPropPriceRuleComs[btn]
end

local currencyItemsComs = {}

function ShopView:getCurrencyItemComs(btn)
	if currencyItemsComs[btn] == nil then
		currencyItemsComs[btn] = {}

		local objectReference = btn.transform:GetComponent("ObjectReference")

		currencyItemsComs[btn].icon = objectReference:GetRefValue("iconUImage")
		currencyItemsComs[btn].countTxt = objectReference:GetRefValue("countUText")
	end

	return currencyItemsComs[btn]
end

function ShopView:onDestroy()
	for k in next, currencyItemsComs do
		currencyItemsComs[k] = nil
	end

	for k in next, buyPropPriceRuleComs do
		buyPropPriceRuleComs[k] = nil
	end

	for k in next, buyShopTagItemComs do
		buyShopTagItemComs[k] = nil
	end

	for k in next, buyPropItemsComs do
		buyPropItemsComs[k] = nil
	end
end

return ShopView
