-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetTransmogItemGet\\PetTransmogItemGetView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PetTransmogItemGetView = Class.LightClass("PetTransmogItemGetView", UIView)

function PetTransmogItemGetView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnClose = objectReference:GetRefValue("btnClose")
	self.txtName = objectReference:GetRefValue("txtName")
	self.txtDesc = objectReference:GetRefValue("txtDesc")
	self.item = objectReference:GetRefValue("item")
	self.txtPrize = objectReference:GetRefValue("txtPrize")
	self.numSelector = objectReference:GetRefValue("numSelector")
	self.txtCost = objectReference:GetRefValue("txtCost")
	self.currencyList = objectReference:GetRefValue("currencyList")
	self.btnConfirm = objectReference:GetRefValue("btnConfirm")
	self.itemName = objectReference:GetRefValue("itemName")
	self.txtBtnConfirm = objectReference:GetRefValue("txtBtnConfirm")
	self.txtGiftTipsUSDFText = objectReference:GetRefValue("txtGiftTipsUSDFText")
	self.btn1UButton = objectReference:GetRefValue("btn1UButton")

	if self.btn1UButton then
		local btn1 = self.btn1UButton:GetComponent("ObjectReference")

		self.txtBtn1 = btn1 and btn1:GetRefValue("txtNameUText")
	end

	self.btn2UButton = objectReference:GetRefValue("btn2UButton")

	if self.btn2UButton then
		local btn2 = self.btn2UButton:GetComponent("ObjectReference")

		self.txtBtn2 = btn2 and btn2:GetRefValue("txtNameUText")
	end
end

function PetTransmogItemGetView:registerObjects()
	return
end

function PetTransmogItemGetView:setCashShopGiftVisible(visible)
	if self.btnConfirm then
		self.btnConfirm:SetActive(not visible)
	end

	if self.btn1UButton then
		self.btn1UButton:SetActive(visible)
	end

	if self.btn2UButton then
		self.btn2UButton:SetActive(visible)
	end
end

function PetTransmogItemGetView:initView()
	ClientTextUtils.setText(self.txtName, pg.getGameString("PETTRANSMOGRIFY_QUICK_PURCHASE"))
	ClientTextUtils.setText(self.txtDesc, pg.getGameString("PETTRANSMOGRIFY_CRYSTAL_SHORTAGE"))
	ClientTextUtils.setText(self.txtBtnConfirm, pg.getGameString("PETTRANSMOGRIFY_BUY"))
	ClientTextUtils.setText(self.txtGiftTipsUSDFText, pg.getGameString("PETTRANSMOGRIFY_CASH_GIFT_TIPS"))

	if self.txtBtn1 then
		ClientTextUtils.setText(self.txtBtn1, pg.getGameString("PETTRANSMOGRIFY_ITEM_BUY"))
	end

	if self.txtBtn2 then
		ClientTextUtils.setText(self.txtBtn2, pg.getGameString("PETTRANSMOGRIFY_CASH_GIFT_BUY"))
	end
end

return PetTransmogItemGetView
