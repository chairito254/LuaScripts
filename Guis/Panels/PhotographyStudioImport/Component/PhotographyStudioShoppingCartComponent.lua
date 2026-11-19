-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioImport\\Component\\PhotographyStudioShoppingCartComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local RechargeUtils = require("GameApp.Recharge.RechargeUtils")
local CashShopConst = require("Const.CashShopConst")
local ItemConst = require("Common.Const.ItemConst")
local ItemData = require("Data.item_data")
local PhotoStudioImportUtils = require("Utils.PhotographyStudioImportUtils")
local PhotographyStudioShoppingCartComponent = Class.LightClass("PhotographyStudioShoppingCartComponent", UIComponent)

function PhotographyStudioShoppingCartComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.bgCloseUButton = objectReference:GetRefValue("bgCloseUButton")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.listUList = objectReference:GetRefValue("listUList")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.btnAllSelectedUButton = objectReference:GetRefValue("btnAllSelectedUButton")
	self.priceListUList = objectReference:GetRefValue("priceListUList")
end

function PhotographyStudioShoppingCartComponent:onCtor(info)
	self.openInfo = info
end

function PhotographyStudioShoppingCartComponent:initView()
	function self.listUList.luaRenderItem(button, _, data)
		self:renderCartItem(button, data)
	end

	function self.priceListUList.luaRenderItem(button, _, data)
		local objectReference = button:GetComponent("ObjectReference")
		local icon = objectReference:GetRefValue("icon")
		local txtNum = objectReference:GetRefValue("txtNum")

		icon.url = LuaUIUtils.getIconByItemId(data.itemId)

		ClientTextUtils.setText(txtNum, data.totalPrice)
	end

	function self.btnCloseUButton.luaClick()
		self.ctrl:close()
	end

	function self.btnAllSelectedUButton.luaSelectChanged(isSelected)
		if self.isRefreshingAllSelected then
			return
		end

		self:setAllSelected(isSelected)
	end

	function self.btnConfirmUButton.luaClick()
		self:buySelectedItems()
	end
end

function PhotographyStudioShoppingCartComponent:renderPartItem(button, _, data)
	local objectReference = button:GetComponent("ObjectReference")
	local itemIconUImage = objectReference:GetRefValue("itemIconUImage")

	itemIconUImage:SetActive(true)

	itemIconUImage.url = data.icon

	local itemConfig = ItemData[data.id]

	if itemConfig then
		button:TryChangePage("Quality", itemConfig.quality or 0)
	end

	local tipData = {
		num = 1,
		id = data.id
	}

	function button.luaClick(navConfirm)
		LuaUIUtils.onRewardItemClick(button, tipData, nil, navConfirm)
	end
end

function PhotographyStudioShoppingCartComponent:renderCartParts(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local partListUList = objectReference:GetRefValue("partListUList")
	local btnArrawUButton = objectReference:GetRefValue("btnArrawUButton")
	local colCount = partListUList.colCount
	local canExpand = colCount < #data.partItems
	local expanded = data.partsExpanded == true
	local partItems = data.partItems

	if canExpand and not expanded then
		partItems = {}

		for index = 1, colCount do
			partItems[index] = data.partItems[index]
		end
	end

	button:TryChangePage("Selected", canExpand and (expanded and 2 or 3) or 1)

	function btnArrawUButton.luaClick()
		data.partsExpanded = not expanded

		self:renderCartParts(button, data)
	end

	function partListUList.luaRenderItem(partButton, partIndex, partData)
		self:renderPartItem(partButton, partIndex, partData)
	end

	partListUList:SetList(partItems)
	partListUList:SetActive(#data.partItems > 0)
end

function PhotographyStudioShoppingCartComponent:renderMaterialCount(objectReference, data, isMaterial)
	local itemUButton = objectReference:GetRefValue("itemUButton")
	local txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")

	itemUButton:TryChangePage("TxtState", PhotoStudioImportUtils.ItemState.NUMBER)
	txtNumUSDFText:SetActive(isMaterial == true)

	if not isMaterial then
		ClientTextUtils.setText(txtNumUSDFText, "")

		return
	end

	local ownedCount = ClientUtils.getItemCountById(data.id, true)

	LuaUIUtils.renderConsumeText(txtNumUSDFText, ownedCount, data.num, nil, nil, nil, false)
end

function PhotographyStudioShoppingCartComponent:renderCartItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local mainItemObjectReference = objectReference:GetRefValue("mainItemObjectReference")
	local mainPriceItemObjectReference = objectReference:GetRefValue("mainPriceItemObjectReference")
	local mainTxtNameUSDFText = objectReference:GetRefValue("mainTxtNameUSDFText")
	local mainTxtTagUSDFText = objectReference:GetRefValue("mainTxtTagUSDFText")
	local mainToggleUButton = objectReference:GetRefValue("mainToggleUButton")

	mainToggleUButton.luaSelectChanged = nil

	button:TryChangePage("HiddenState", data.hiddenState)

	do
		local itemIconUImage = mainItemObjectReference:GetRefValue("itemIconUImage")

		itemIconUImage.url = data.main.icon
	end

	do
		local itemUButton = mainItemObjectReference:GetRefValue("itemUButton")
		local itemConfig = ItemData[data.main.id]

		itemUButton:TryChangePage("Quality", itemConfig and itemConfig.quality or 0)

		function itemUButton.luaClick(navConfirm)
			LuaUIUtils.onRewardItemClick(itemUButton, {
				id = data.main.id,
				num = data.main.num or 1
			}, nil, navConfirm)
		end
	end

	self:renderMaterialCount(mainItemObjectReference, data.main, data.hasMaterial and not data.subItems[1])
	ClientTextUtils.setText(mainTxtNameUSDFText, data.main.name)

	if data.tagName then
		ClientTextUtils.setText(mainTxtTagUSDFText, data.tagName)
	else
		ClientTextUtils.setText(mainTxtTagUSDFText, pg.getGameString(data.tagKey))
	end

	do
		local iconUImage = mainPriceItemObjectReference:GetRefValue("iconUImage")
		local countUText = mainPriceItemObjectReference:GetRefValue("countUText")

		iconUImage:SetActive(data.main.state == PhotoStudioImportUtils.ItemState.MONEY or data.main.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)
		countUText:SetActive(data.main.state == PhotoStudioImportUtils.ItemState.MONEY or data.main.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)
		ClientTextUtils.setText(countUText, data.main.costNum)

		if data.main.costItemId then
			iconUImage.url = LuaUIUtils.getIconByItemId(data.main.costItemId)
		end
	end

	self:renderCartParts(button, data)

	if data.subItems[1] then
		local subItemObjectReference = objectReference:GetRefValue("subItemObjectReference")
		local subPriceItemObjectReference = objectReference:GetRefValue("subPriceItemObjectReference")
		local subTxtNameUSDFText = objectReference:GetRefValue("subTxtNameUSDFText")
		local subTxtTagUSDFText = objectReference:GetRefValue("subTxtTagUSDFText")
		local subToggleUButton = objectReference:GetRefValue("subToggleUButton")

		subToggleUButton.luaSelectChanged = nil

		local subData = data.subItems[1]

		do
			local itemIconUImage = subItemObjectReference:GetRefValue("itemIconUImage")

			itemIconUImage.url = subData.icon
		end

		do
			local itemUButton = subItemObjectReference:GetRefValue("itemUButton")
			local itemConfig = ItemData[subData.id]

			itemUButton:TryChangePage("Quality", itemConfig and itemConfig.quality or 0)

			function itemUButton.luaClick(navConfirm)
				LuaUIUtils.onRewardItemClick(itemUButton, {
					id = subData.id,
					num = subData.num or 1
				}, nil, navConfirm)
			end
		end

		do
			local iconUImage = subPriceItemObjectReference:GetRefValue("iconUImage")
			local countUText = subPriceItemObjectReference:GetRefValue("countUText")

			iconUImage:SetActive(subData.state == PhotoStudioImportUtils.ItemState.MONEY or subData.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)
			countUText:SetActive(subData.state == PhotoStudioImportUtils.ItemState.MONEY or subData.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)
			ClientTextUtils.setText(countUText, subData.costNum)

			if subData.costItemId then
				iconUImage.url = LuaUIUtils.getIconByItemId(subData.costItemId)
			end
		end

		self:renderMaterialCount(subItemObjectReference, subData, data.hasMaterial)
		ClientTextUtils.setText(subTxtNameUSDFText, subData.name)

		if subData.tagName then
			ClientTextUtils.setText(subTxtTagUSDFText, subData.tagName)
		else
			ClientTextUtils.setText(subTxtTagUSDFText, pg.getGameString(subData.tagKey))
		end

		mainToggleUButton.isSelected = data.mainSelected ~= false
		subToggleUButton.isSelected = data.subSelected ~= false

		subToggleUButton:SetActive(data.mainSelected ~= false)

		function mainToggleUButton.luaSelectChanged(isSelected)
			data.mainSelected = isSelected

			subToggleUButton:SetActive(isSelected)

			self.isChangingSelection = true

			if not isSelected then
				data.subSelected = false
				subToggleUButton.isSelected = false
			else
				data.subSelected = true
				subToggleUButton.isSelected = true
			end

			self.isChangingSelection = false

			self:refreshAllSelected()
		end

		function subToggleUButton.luaSelectChanged(isSelected)
			if self.isChangingSelection then
				return
			end

			data.subSelected = isSelected

			self:refreshAllSelected()
		end
	else
		mainToggleUButton.isSelected = data.mainSelected ~= false

		function mainToggleUButton.luaSelectChanged(isSelected)
			data.mainSelected = isSelected

			self:refreshAllSelected()
		end
	end
end

function PhotographyStudioShoppingCartComponent:setAllSelected(isSelected)
	for _, data in ipairs(self.cartItems) do
		data.mainSelected = isSelected
		data.subSelected = isSelected
	end

	self.listUList:RefreshList()
	self:refreshAllSelected()
end

function PhotographyStudioShoppingCartComponent:refreshAllSelected()
	local selected = true

	for _, data in ipairs(self.cartItems) do
		selected = selected and data.mainSelected ~= false

		if data.subItems[1] then
			selected = selected and data.subSelected ~= false
		end
	end

	self.isRefreshingAllSelected = true
	self.btnAllSelectedUButton.isSelected = selected
	self.isRefreshingAllSelected = false

	self:refreshPriceList()
	self.openInfo.onShoppingCartSelectionChanged(self.cartItems)
end

function PhotographyStudioShoppingCartComponent:getSelectedPurchases()
	PhotoStudioImportUtils.refreshCartMaterialPurchases(self.cartItems)

	local selected = {}

	for _, data in ipairs(self.cartItems) do
		if data.mainSelected ~= false and data.mainPurchase then
			selected[#selected + 1] = {
				field = "mainPurchase",
				commodityId = data.mainPurchase.commodityId,
				count = data.mainPurchase.count,
				data = data
			}
		end

		if data.mainSelected ~= false and data.subSelected ~= false and data.subPurchase then
			selected[#selected + 1] = {
				field = "subPurchase",
				commodityId = data.subPurchase.commodityId,
				count = data.subPurchase.count,
				data = data
			}
		end
	end

	return selected
end

function PhotographyStudioShoppingCartComponent:getPurchaseCostList(purchases)
	local priceList, priceByItemId = {}, {}

	for _, purchase in ipairs(purchases) do
		local costs, errorCode = ClientCashShopUtils.getCommodityCostList(purchase.commodityId, purchase.count)

		if not costs then
			return nil, errorCode
		end

		for _, cost in ipairs(costs) do
			local price = priceByItemId[cost.itemId]

			if not price then
				price = {
					totalPrice = 0,
					itemId = cost.itemId
				}
				priceByItemId[cost.itemId] = price
				priceList[#priceList + 1] = price
			end

			price.totalPrice = price.totalPrice + cost.totalPrice
		end
	end

	table.sort(priceList, function(a, b)
		return a.itemId < b.itemId
	end)

	return priceList
end

function PhotographyStudioShoppingCartComponent:refreshPriceList()
	local priceList = self:getPurchaseCostList(self:getSelectedPurchases())

	priceList = priceList or {}

	self.priceListUList:SetList(priceList)
	self.listUList:RefreshList()
end

function PhotographyStudioShoppingCartComponent:buySelectedItems()
	if self.isBuying then
		return
	end

	local selected = self:getSelectedPurchases()

	if #selected == 0 then
		self.openInfo.onShoppingCartPurchased(self.cartItems)

		return
	end

	self:confirmPurchase(selected)
end

function PhotographyStudioShoppingCartComponent:confirmPurchase(selected, confirmedExchangeNum)
	if not self.ctrl or self.ctrl.isDestroyed or self.isBuying then
		return
	end

	local costs, errorCode = self:getPurchaseCostList(selected)

	if not costs then
		ClientCashShopUtils.showCommodityPriceCalcError(errorCode)

		return
	end

	local costIdNums = ClientCashShopUtils.genMallCostIdNums(costs)
	local cashId = ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND
	local canAfford, adjustedCostIdNums = ClientCashShopUtils.canAffordCostIdNums(costIdNums)

	if not canAfford then
		for itemId, itemNum in pairs(costIdNums) do
			if itemId ~= cashId and itemNum > ClientUtils.getItemCountById(itemId) then
				pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))

				return
			end
		end

		local cartItems, player = self.cartItems, pg.me

		RechargeUtils.openQuickPay({
			itemId = 0,
			itemNum = 0,
			needCount = costIdNums[cashId],
			currencyID = cashId,
			categoryType = CashShopConst.CategoryType.ITEM,
			buyCallBack = function()
				if not self.ctrl or self.ctrl.isDestroyed or self.cartItems ~= cartItems or pg.me ~= player then
					return
				end

				self:buySelectedItems()
			end
		})

		return
	end

	local exchangeNum = (adjustedCostIdNums[cashId] or 0) - (costIdNums[cashId] or 0)

	if exchangeNum > (confirmedExchangeNum or 0) then
		local cartItems, player = self.cartItems, pg.me

		ClientCashShopUtils.openCurrencyPurchaseExchangeConfirm({
			cashId,
			exchangeNum
		}, {
			ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND,
			exchangeNum
		}, function()
			if self.cartItems ~= cartItems or pg.me ~= player then
				return
			end

			self:confirmPurchase(selected, exchangeNum)
		end, {
			exchangeTextKey = "SHOPMALL_EXCHANGE_TEXT"
		})

		return
	end

	self.isBuying = true
	self.btnConfirmUButton.interactable = false

	self:buyNextItem(selected, 1)
end

function PhotographyStudioShoppingCartComponent:buyNextItem(selected, index)
	if not self.ctrl or self.ctrl.isDestroyed then
		return
	end

	local purchase = selected[index]

	if not purchase then
		self.isBuying = false
		self.btnConfirmUButton.interactable = true

		self.openInfo.onShoppingCartPurchased(self.cartItems)

		return
	end

	ClientCashShopUtils.requestBuyItem(purchase.commodityId, purchase.count, nil, function(retStatus)
		if not self.ctrl or self.ctrl.isDestroyed then
			return
		end

		if retStatus ~= 0 then
			self.isBuying = false
			self.btnConfirmUButton.interactable = true

			self.listUList:SetList(self.cartItems)

			return
		end

		purchase.data[purchase.field] = nil

		self:refreshPriceList()
		self:buyNextItem(selected, index + 1)
	end)
end

function PhotographyStudioShoppingCartComponent:refresh(content, cartItems)
	self.cartItems = cartItems or PhotoStudioImportUtils.buildShoppingCart(content)

	for _, data in ipairs(self.cartItems) do
		data.mainSelected = data.selected
		data.subSelected = data.selected
	end

	function self.listUList.luaFinishLayout(listUList)
		local found, button = listUList:TryGetChildAt(0)

		if not found then
			return
		end

		local objectReference = button:GetComponent("ObjectReference")
		local mainToggleUButton = objectReference:GetRefValue("mainToggleUButton")

		listUList.luaFinishLayout = nil

		listUList:SetNavGroupDefaultItem(mainToggleUButton)

		if pg.game.input:isUsingGamepad() then
			pg.global.navMgr:FocusItem(mainToggleUButton)
		end
	end

	self.listUList:SetList(self.cartItems)
	self:refreshAllSelected()
end

return PhotographyStudioShoppingCartComponent
