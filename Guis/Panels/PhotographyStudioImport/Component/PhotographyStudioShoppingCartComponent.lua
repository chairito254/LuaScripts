-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioImport\\Component\\PhotographyStudioShoppingCartComponent.lua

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
local DiscountCouponData = require("Data.discount_coupon_data")
local NoticeDef = require("Common.NoticeDef")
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
	self.discountContextByRow = {}
end

function PhotographyStudioShoppingCartComponent:onDestroy()
	for _, context in pairs(self.discountContextByRow) do
		context._discountActive = false
	end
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

		local ownNum = ClientUtils.getItemCountById(data.itemId)

		ClientTextUtils.setText(txtNum, LuaUIUtils.formatStyledItemNum(nil, data.totalPrice, nil, ownNum < data.totalPrice, false))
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

function PhotographyStudioShoppingCartComponent:isDiscountCouponType(commodityId)
	local commodity = ClientCashShopUtils.getCommodityData(commodityId)

	if not commodity then
		return false
	end

	for _, couponData in pairs(DiscountCouponData) do
		local groups, groupCount = ClientCashShopUtils.getDiscountCouponIdSet(couponData.typeld)
		local goods, goodsCount = ClientCashShopUtils.getDiscountCouponIdSet(couponData.containedGoodsId)

		if groups and goods and groupCount + goodsCount > 0 and (groupCount == 0 or groups[commodity.tabGroupId]) and (goodsCount == 0 or goods[commodityId]) then
			return true
		end
	end

	return false
end

function PhotographyStudioShoppingCartComponent:renderCartParts(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local partListUList = objectReference:GetRefValue("partListUList")
	local btnArrawUButton = objectReference:GetRefValue("btnArrawUButton")
	local discountBtnUButton = objectReference:GetRefValue("discountBtnUButton")

	ClientCashShopUtils.refreshDiscountCoupon(discountBtnUButton, data.commodityId, function()
		self:refreshPriceList()
	end, self.discountContextByRow[data])
	discountBtnUButton:SetActive(self:isDiscountCouponType(data.commodityId))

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
		local txtOriPriceUSDFText = mainPriceItemObjectReference:GetRefValue("txtOriPriceUSDFText")

		iconUImage:SetActive(data.main.state == PhotoStudioImportUtils.ItemState.MONEY or data.main.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)
		countUText:SetActive(data.main.state == PhotoStudioImportUtils.ItemState.MONEY or data.main.state == PhotoStudioImportUtils.ItemState.NOT_MONEY)

		local costItemId, costNum = data.main.costItemId, data.main.costNum
		local originalPrice
		local context = self.discountContextByRow[data]

		if context._discountActive then
			local coupon = context:getSelectedDiscountCoupon(data.commodityId)
			local cost = ClientCashShopUtils.getCommodityDiscountPrice(data.commodityId, coupon, context.count)

			if cost then
				costItemId, costNum, originalPrice = cost[1], cost[2], cost[3]
			end
		end

		ClientTextUtils.setText(countUText, costNum)
		txtOriPriceUSDFText:SetActive(originalPrice ~= nil)

		if originalPrice then
			ClientTextUtils.setText(txtOriPriceUSDFText, originalPrice)
		end

		if costItemId then
			iconUImage.url = LuaUIUtils.getIconByItemId(costItemId)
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
				data = data,
				couponUniqueId = tostring(self.discountContextByRow[data].selectedGenId or 0)
			}
		end

		if data.mainSelected ~= false and data.subSelected ~= false and data.subPurchase then
			selected[#selected + 1] = {
				couponUniqueId = "0",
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
	local priceList, priceByItemId, usedCoupons = {}, {}, {}

	for _, purchase in ipairs(purchases) do
		local costs, errorCode = ClientCashShopUtils.getCommodityCostList(purchase.commodityId, purchase.count)

		if not costs then
			return nil, errorCode
		end

		local valid, coupon = ClientCashShopUtils.checkPurchaseDiscountCoupon(purchase.commodityId, purchase.count, purchase.couponUniqueId)

		if not valid or coupon and usedCoupons[coupon.genId] then
			return nil, NoticeDef.SHOPMALL_COMMODITY_CANT_BUY
		end

		if coupon then
			usedCoupons[coupon.genId] = true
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

		if coupon then
			local price = priceByItemId[coupon.currencyId]

			price.totalPrice = price.totalPrice - coupon.reductionAmount
		end
	end

	table.sort(priceList, function(a, b)
		return a.itemId < b.itemId
	end)

	return priceList
end

function PhotographyStudioShoppingCartComponent:createDiscountContext(data)
	local context = {
		_discountSession = 1,
		count = 1,
		_discountActive = false
	}

	function context.getDiscountBuyCount()
		return context.count
	end

	function context.getDiscountCouponList(_, commodityId)
		local coupons = ClientCashShopUtils.getCommodityDiscountCouponList(commodityId, context.count)
		local occupied = {}

		for _, other in pairs(self.discountContextByRow) do
			local genId = other.selectedGenId

			if other ~= context and other._discountActive and genId and genId ~= 0 then
				occupied[genId] = true
			end
		end

		for _, coupon in ipairs(coupons) do
			coupon.canUseForCommodity = context._discountActive and commodityId == data.commodityId and coupon.canUse
			coupon.isOccupiedByOtherCommodity = occupied[coupon.genId] == true
			coupon.isOccupied = coupon.isOccupied or coupon.isOccupiedByOtherCommodity
			coupon.canUse = coupon.canUseForCommodity and not coupon.isOccupied
		end

		table.sort(coupons, ClientCashShopUtils.compareDiscountCoupons)

		return coupons
	end

	function context.getSelectedDiscountCoupon(_, commodityId, coupons)
		if not context._discountActive or commodityId ~= data.commodityId or not ClientCashShopUtils.isDiscountCouponEnabled() or not context.selectedGenId or context.selectedGenId == 0 then
			return nil
		end

		for _, coupon in ipairs(coupons or context:getDiscountCouponList(commodityId)) do
			if coupon.genId == context.selectedGenId and coupon.canUse then
				return coupon
			end
		end
	end

	function context.setDiscountCoupon(_, commodityId, genId)
		if not context._discountActive or commodityId ~= data.commodityId or not self.ctrl or self.ctrl.isDestroyed or self.isBuying or not ClientCashShopUtils.isDiscountCouponEnabled() then
			return false
		end

		local selected

		if genId ~= 0 then
			for _, coupon in ipairs(context:getDiscountCouponList(commodityId)) do
				if coupon.genId == genId and coupon.canUse then
					selected = coupon

					break
				end
			end

			if not selected then
				return false
			end
		end

		context.selectedGenId = genId

		return true, selected
	end

	return context
end

function PhotographyStudioShoppingCartComponent:refreshDiscountContexts(purchases)
	for data, context in pairs(self.discountContextByRow) do
		local purchase = data.mainSelected ~= false and data.mainPurchase
		local id = data.commodityId

		context._discountActive = not not purchase
		context.count = purchase and purchase.count or 1

		if id and (not purchase or not ClientCashShopUtils.checkPurchaseDiscountCoupon(id, context.count, context.selectedGenId)) then
			context.selectedGenId = 0
		end
	end

	for _, purchase in ipairs(purchases) do
		if purchase.field == "mainPurchase" then
			local context = self.discountContextByRow[purchase.data]
			local id = purchase.commodityId

			if context.selectedGenId == nil then
				local coupons = context:getDiscountCouponList(id)

				context.selectedGenId = coupons[1] and coupons[1].canUse and coupons[1].genId or 0
			end

			purchase.couponUniqueId = tostring(context.selectedGenId)
		end
	end
end

function PhotographyStudioShoppingCartComponent:refreshPriceList()
	local purchases = self:getSelectedPurchases()

	self:refreshDiscountContexts(purchases)

	local priceList = self:getPurchaseCostList(purchases)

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

	local current = self:getSelectedPurchases()
	local unchanged = #current == #selected

	for index, purchase in ipairs(selected) do
		local latest = current[index]

		if not latest or latest.data ~= purchase.data or latest.field ~= purchase.field or latest.commodityId ~= purchase.commodityId or latest.count ~= purchase.count or latest.couponUniqueId ~= purchase.couponUniqueId then
			unchanged = false

			break
		end
	end

	if not unchanged then
		ClientUtils.showBubbleMessage(NoticeDef.SHOPMALL_COMMODITY_CANT_BUY)
		self:refreshPriceList()

		return
	end

	local costs, errorCode = self:getPurchaseCostList(selected)

	if not costs then
		ClientCashShopUtils.showCommodityPriceCalcError(errorCode)
		self:refreshPriceList()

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
			itemNum = 0,
			itemId = 0,
			needCount = costIdNums[cashId],
			currencyID = cashId,
			categoryType = CashShopConst.CategoryType.ITEM,
			buyCallBack = function()
				if not self.ctrl or self.ctrl.isDestroyed or self.cartItems ~= cartItems or pg.me ~= player then
					return
				end

				self:confirmPurchase(selected, confirmedExchangeNum)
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

			self:refreshPriceList()

			return
		end

		purchase.data[purchase.field] = nil

		self:refreshPriceList()
		self:buyNextItem(selected, index + 1)
	end, purchase.couponUniqueId)
end

function PhotographyStudioShoppingCartComponent:refresh(content, cartItems)
	for _, context in pairs(self.discountContextByRow) do
		context._discountActive = false
	end

	self.discountContextByRow = {}
	self.cartItems = cartItems or PhotoStudioImportUtils.buildShoppingCart(content)

	for _, data in ipairs(self.cartItems) do
		data.mainSelected = data.selected
		data.subSelected = data.selected
		self.discountContextByRow[data] = self:createDiscountContext(data)
	end

	self:refreshDiscountContexts(self:getSelectedPurchases())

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
