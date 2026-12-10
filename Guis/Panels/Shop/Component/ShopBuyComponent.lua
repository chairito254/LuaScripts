-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Shop\\Component\\ShopBuyComponent.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("ShopBuyComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local NoticeDef = require("Common.NoticeDef")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ItemUtils = require("Common.Utils.ItemUtils")
local RogueUtils = require("Utils.RogueUtils")
local ShopCommodityData = require("Data.shop_commodity_data")
local ShopTagData = require("Data.shop_tag_data")
local ShopConst = require("Common.Const.ShopConst")
local Const = require("Common.Const.Const")
local ItemConst = require("Common.Const.ItemConst")
local UIConst = require("Const.UIConst")
local UIComponent = require("Guis.Helper.UIComponent")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local Time = require("Core.Common.Time")
local ItemSourceData = require("Data.item_source_data")
local CatchRoguePhaseData = require("Data.catch_rogue_phase_data")
local RechargeUtils = require("GameApp.Recharge.RechargeUtils")
local ShopBuyComponent = Class.LightClass("ShopBuyComponent", UIComponent)
local ClientUtils = require("Utils.ClientUtils")
local GRAB_EGG_SHOP_CLASSIFY_ID = 35
local GRAB_EGG_SHOP_ITEM_TYPES = {
	[ItemConst.ITEM_TYPE.WEAPON] = true,
	[ItemConst.ITEM_TYPE.ARMOR] = true,
	[ItemConst.ITEM_TYPE.CHIP] = true,
	[ItemConst.ITEM_TYPE.REPAIR_KIT] = true
}

ShopBuyComponent.SHOP_BUY_STATE = {
	SBS_FREE = 6,
	SBS_NOT_ENOUGH_COIN = 5,
	SBS_LOCKED = 4,
	SBS_SELL_OUT = 3,
	SBS_NOT_ENOUGH_BAG = 2,
	SBS_NOT_ENOUGH_COUNT = 1,
	SBS_NORMAL = 0,
	SBS_LIMIT_NUM = 7
}

function ShopBuyComponent:ctor(ctrl, param)
	self.ctrl = ctrl
	self.param = param
	self.model = ctrl.model
	self.view = ctrl.view
	self._pendingAsyncRefreshTags = {}

	self:addListener()
end

function ShopBuyComponent:init()
	self:setItemInfoEmpty(true)

	self.buyCount = 1
	self.curBuyList = self.view.pbBuyListProp

	local shopTags, locateShopTag, locateShopItemId, classifyId = self.model:getSellShopTags(self.param)

	self.candidateShopTags = shopTags
	self.curShopTagType = nil
	self.paginationId = nil
	self.locateShopTagType = locateShopTag
	self.pendingShopItemId = locateShopItemId
	self.pendingPaginationId = nil
	self.shopClassifyId = classifyId

	if self.model:containsShopTag(shopTags, ShopConst.ShopTagId.Mystic) then
		ClientActivityUtils.markMysteriousMerchantRead()
	end

	if self.ctrl.isRogue then
		self.curBuyList = self.view.pbBuyListRogue
	end

	self.model:prepareShopRefreshList(shopTags)
	self:refreshVisibleShopTabs()
	self:requestShopRefreshLists(shopTags)
end

function ShopBuyComponent:getShopTagList()
	return self.view.listTabIconUList or self.view.pbBuyListTag
end

function ShopBuyComponent:refreshVisibleShopTabs()
	local tags, pages, nextChange = self.model:getVisibleShopTabs(self.candidateShopTags)

	self.visiblePagesByTag = pages
	self.shopTags = tags

	self.ctrl:killTimer(self.saleTimeTimer)

	self.saleTimeTimer = nil

	if nextChange then
		self.saleTimeTimer = self.ctrl:startTimer(function()
			self.saleTimeTimer = nil

			self:refreshVisibleShopTabs()
		end, math.max(0.05, nextChange - Time.secondCache))
	end

	local previous = self.curShopTagType
	local target = self.locateShopTagType
	local itemId, paginationId

	if target and pages[target] and pages[target][-1] then
		itemId = self.pendingShopItemId
		paginationId = self.pendingPaginationId
	elseif previous and pages[previous] and pages[previous][-1] then
		target = previous
	else
		target = tags[1] and tags[1].id
	end

	if not self.model:isShopRefreshPending(self.locateShopTagType) then
		self.locateShopTagType, self.pendingShopItemId, self.pendingPaginationId = nil
	end

	self.curShopTagType = target

	if previous ~= target then
		self.paginationId = nil
	end

	local tagList = self:getShopTagList()

	if tagList then
		tagList:SetList(tags)
	end

	if self.ctrl.isAFKShop then
		self.view.tabUWidget.gameObject:SetActiveEx(#tags > 1)
	end

	if not target then
		self.view.uIPrefabShopPanelUComponent:TryChangePage("HaveTab", 0)

		if self.view.listTabSubUList then
			self.view.listTabSubUList:SetList({})
		end

		self.curBuyList:SetList({})

		if self.view.listCoins then
			self.view.listCoins:SetList({})
		end

		self.ctrl:onBuyShopListRefreshed(nil, {}, nil)
		self:setItemInfoEmpty(true)

		return
	end

	if previous ~= target then
		self.ctrl:onShopTagSelected(target)
	end

	local keepBuyCount = previous == target and not itemId

	itemId = itemId or keepBuyCount and self.curShopItemId or nil

	if self.ctrl.isRogue then
		self:onRefreshBuyShopList(target, itemId, nil, keepBuyCount)
	else
		self:onRefreshSubTabList(target, itemId, paginationId or self.paginationId, keepBuyCount)
	end
end

function ShopBuyComponent:getItemInfoContainer()
	return self.view.propInfoUContainer or self.view.panelPropInfoUContainer
end

function ShopBuyComponent:setItemInfoEmpty(isEmpty)
	if isEmpty then
		self.curShopItemId = nil
		self.purchaseModuleWidget = nil
	end

	local expectedShopItemId = self.curShopItemId
	local container = self:getItemInfoContainer()

	LuaUIUtils.refreshItemInfoContainer(container, function(content)
		if self.curShopItemId ~= expectedShopItemId then
			return
		end

		content:TryChangePage("isEmpty", isEmpty and 1 or 0)
	end)
end

function ShopBuyComponent:getPurchaseNumSelector()
	if IsNil(self.purchaseModuleWidget) then
		return nil
	end

	local objectReference = self.purchaseModuleWidget:GetComponent("ObjectReference")

	return objectReference:GetRefValue("pbPropInfoNumSelector")
end

function ShopBuyComponent:requestShopRefreshLists(shopTags)
	if not pg.me or not shopTags then
		return
	end

	self._refreshRequestToken = (self._refreshRequestToken or 0) + 1
	self._pendingAsyncRefreshTags = {}

	local requestToken = self._refreshRequestToken

	for i = 1, #shopTags do
		local tagId = shopTags[i].id
		local tagCfg = ShopTagData[tagId]
		local refreshType = tagCfg and tagCfg.refreshType or 0
		local refreshLimit = tagCfg and tagCfg.refreshLimit or 0

		if refreshType > 0 and refreshLimit > 0 then
			pg.me:serverMsg("RPC_CS_GetShopRefreshList", tagId, function(err, globalIds, personalIds)
				if requestToken ~= self._refreshRequestToken or not self.model then
					return
				end

				if err == NoticeDef.SHOP_BACKOP_PULL_CIDS then
					self._pendingAsyncRefreshTags[tagId] = true

					return
				end

				self._pendingAsyncRefreshTags[tagId] = nil

				self:applyShopRefreshListResult(tagId, err, globalIds, personalIds)
			end)
		end
	end
end

function ShopBuyComponent:applyShopRefreshListResult(tagId, err, globalIds, personalIds)
	if not self.model then
		return
	end

	if err == NoticeDef.SUCCESS then
		self.model:setShopRefreshList(tagId, globalIds or {}, personalIds)
	elseif err == NoticeDef.SHOP_REFRESH_TAG_DISABLED then
		self.model:setShopRefreshDisabled(tagId)
	else
		self.model:setShopRefreshRequestFailed(tagId)

		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("shop refresh list fail tagId=%s err=%s", tagId, err)
		end
	end

	self:refreshVisibleShopTabs()
end

function ShopBuyComponent:onMysteriousMerchantRefresh(err, globalIds, personalIds)
	local tagId = ShopConst.ShopTagId.Mystic

	if not self._pendingAsyncRefreshTags or not self._pendingAsyncRefreshTags[tagId] then
		return
	end

	self._pendingAsyncRefreshTags[tagId] = nil

	self:applyShopRefreshListResult(tagId, err, globalIds, personalIds)
end

function ShopBuyComponent:onShow()
	self:init()
end

function ShopBuyComponent:navigateTo(shopTag, groupId, shopItemId)
	if shopTag and self.model:isShopRefreshPending(shopTag) then
		self.locateShopTagType, self.pendingShopItemId, self.pendingPaginationId = shopTag, shopItemId, groupId

		return
	end

	if not self.curShopTagType or shopTag and not self.model:containsShopTag(self.shopTags, shopTag) then
		return
	end

	self.locateShopItemId = shopItemId

	if self.ctrl.isRogue then
		self:onRefreshBuyShopList(self.curShopTagType, self.locateShopItemId, self.paginationId)

		self.locateShopItemId = nil

		return
	end

	if not shopTag or shopTag == self.curShopTagType then
		self:onRefreshSubTabList(self.curShopTagType, self.locateShopItemId, groupId)

		self.locateShopItemId = nil

		return
	end

	local tagList = self:getShopTagList()

	if self.shopTags and tagList then
		for i = 1, #self.shopTags do
			if self.shopTags[i].id == shopTag then
				tagList:SelectItem(i - 1)

				break
			end
		end
	end

	self.curShopTagType = shopTag
	self.paginationId = nil

	self:onRefreshSubTabList(self.curShopTagType, self.locateShopItemId, groupId)

	self.locateShopItemId = nil
end

function ShopBuyComponent:onDestroy()
	self.ctrl:killTimer(self.saleTimeTimer)

	self.saleTimeTimer = nil
	self._refreshRequestToken = (self._refreshRequestToken or 0) + 1
	self._pendingAsyncRefreshTags = nil
	self.curShopItemId = nil
	self.purchaseModuleWidget = nil
	self.seasonTagIcon = nil

	if self.model then
		self.model:clearShopRefreshList()
	end
end

function ShopBuyComponent:addListener()
	local shopTagList = self:getShopTagList()

	if shopTagList then
		function shopTagList.luaRenderItem(button, index, data)
			self:onSetShopTagItem(button, index, data)
		end
	end

	function self.view.pbBuyListProp.luaRenderItem(button, index, data)
		self:onRefreshItemInfo(button, index, data)
	end

	if self.view.listTabSubUList then
		function self.view.listTabSubUList.luaRenderItem(button, index, data)
			self:onRenderSubTabItem(button, index, data)
		end

		function self.view.listTabSubUList.luaSelectedChanged(uList)
			self:onSubTabSelected(uList)
		end
	end

	if self.view.pbBuyListRogue then
		function self.view.pbBuyListRogue.luaRenderItem(button, index, data)
			self:onRefreshItemInfo(button, index, data)
		end
	end
end

function ShopBuyComponent:onSetShopTagItem(button, index, data)
	local shopTagConfig = self.model:getShopTagConfig(data.id)

	if self.view.listTabIconUList then
		local objectReference = button:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local textUBaseText = objectReference:GetRefValue("textUBaseText")
		local hasIcon = not string.isNilOrEmpty(shopTagConfig.tabIcon)

		if iconUImage then
			iconUImage:SetActive(hasIcon)

			if hasIcon then
				iconUImage.url = shopTagConfig.tabIcon
			end
		end

		if textUBaseText then
			ClientTextUtils.setText(textUBaseText, pg.getLocalizationText(shopTagConfig.name))
		end
	else
		local itemComs = self.view:getBuyShopTagItemComs(button)

		ClientTextUtils.setText(itemComs.nameTxt, pg.getLocalizationText(shopTagConfig.name))
	end

	self.ctrl:onShopTagItemRendered(button, index, data)

	function button.luaClick(btn, subData)
		button.isSelected = true
		self.locateShopTagType = nil
		self.curShopTagType = data.id
		self.paginationId = nil

		self.ctrl:onShopTagSelected(self.curShopTagType)
		self:onRefreshSubTabList(self.curShopTagType, self.locateShopItemId)

		self.locateShopItemId = nil
	end

	button.isSelected = self.curShopTagType == data.id

	if self.ctrl.isAFKShop then
		for i, tag in ipairs(self.candidateShopTags) do
			if tag.id == data.id then
				button:TryChangePage("Status", i - 1)

				break
			end
		end
	end
end

function ShopBuyComponent:onRefreshSubTabList(shopTagType, locateShopItemId, locatePaginationId, keepBuyCount)
	local thirdTabList = {}
	local visiblePages = self.visiblePagesByTag[shopTagType]

	for _, tab in ipairs(self.model:getThirdTabList(shopTagType)) do
		if visiblePages and visiblePages[tab.paginationId] then
			thirdTabList[#thirdTabList + 1] = tab
		end
	end

	local haveThirdList = thirdTabList and next(thirdTabList) and true or false
	local showLeftTab = self.shopTags and #self.shopTags > 1
	local pageId = 0

	if haveThirdList then
		pageId = showLeftTab and 1 or 2
	end

	self.view.uIPrefabShopPanelUComponent:TryChangePage("HaveTab", pageId)

	if haveThirdList then
		local selectIndex = 0

		for i = 1, #thirdTabList do
			local data = thirdTabList[i]

			if i == 1 then
				data.tIndex = 0
			elseif i == #thirdTabList then
				data.tIndex = 2
			else
				data.tIndex = 1
			end

			if locatePaginationId ~= nil and data.paginationId == locatePaginationId then
				selectIndex = i - 1
			end
		end

		self.paginationId = thirdTabList[selectIndex + 1].paginationId
		self.refreshingSubTabs = true

		self.view.listTabSubUList:SetList(thirdTabList)
		self.view.listTabSubUList:SelectItem(selectIndex)

		self.refreshingSubTabs = false
	else
		self.paginationId = nil
	end

	self:onRefreshBuyShopList(shopTagType, locateShopItemId, self.paginationId, keepBuyCount)
end

function ShopBuyComponent:_refreshSeasonTagInfo()
	local seasonStageInfo = Utils.getCurrentSeasonStage()

	self.seasonTagIcon = seasonStageInfo and seasonStageInfo.seasonTagIcon or ""
end

function ShopBuyComponent:refreshSeasonLimitedTag(itemComs, shopItemConfig)
	if not itemComs.seasonTagUWidget then
		return
	end

	local isSeasonLimited = shopItemConfig.isSeasonLimited == 1

	itemComs.seasonTagUWidget:SetActive(isSeasonLimited)

	if not isSeasonLimited then
		return
	end

	local seasonTagText = shopItemConfig.seasonTagText or ""

	if type(seasonTagText) == "number" then
		seasonTagText = pg.getLocalizationText(seasonTagText)
	end

	ClientTextUtils.setText(itemComs.seasonTagTitleUSDFText, seasonTagText)

	local hasSeasonTagIcon = string.notNilOrEmpty(self.seasonTagIcon)

	itemComs.seasonTagUImage:SetActive(hasSeasonTagIcon)

	if hasSeasonTagIcon then
		itemComs.seasonTagUImage.url = self.seasonTagIcon
	end
end

function ShopBuyComponent:_findShopItemIndex(shopItems, shopItemId)
	if shopItemId == nil then
		return nil
	end

	for index, shopItem in ipairs(shopItems or {}) do
		if shopItem.id == shopItemId then
			return index - 1
		end
	end

	return nil
end

function ShopBuyComponent:onRefreshBuyShopList(shopTagType, locateShopItemId, paginationId, keepBuyCount)
	self:_refreshSeasonTagInfo()
	self.ctrl:refreshCurrency(shopTagType)

	local allItems, locateIndex = self.model:getBuyShopProps(shopTagType, locateShopItemId, paginationId or self.paginationId)
	local items, extensionItems = self.ctrl:partitionBuyShopListItems(shopTagType, allItems)

	extensionItems = extensionItems or {}

	local locateItemIndex = self:_findShopItemIndex(items, locateShopItemId)
	local locateExtensionItemIndex = self:_findShopItemIndex(extensionItems, locateShopItemId)

	if locateShopItemId ~= nil then
		locateIndex = locateItemIndex or 0
	end

	local itemCount = #items
	local extensionItemCount = #extensionItems
	local selectedExtensionIndex = locateExtensionItemIndex

	if selectedExtensionIndex == nil and itemCount == 0 and extensionItemCount > 0 then
		selectedExtensionIndex = 0
	end

	self.curBuyList:SetList(items)
	self.ctrl:onBuyShopListRefreshed(shopTagType, extensionItems, selectedExtensionIndex)

	if locateExtensionItemIndex ~= nil then
		self:onShowBuyShopItemDetail(locateShopItemId)
	elseif itemCount > 0 then
		self.curBuyList:SelectItem(locateIndex)

		local selectedId = items[locateIndex + 1].id

		self:onShowBuyShopItemDetail(selectedId, keepBuyCount and selectedId == locateShopItemId)
	elseif extensionItemCount > 0 then
		self:onShowBuyShopItemDetail(extensionItems[1].id)
	else
		self:setItemInfoEmpty(true)
	end
end

function ShopBuyComponent:onBuyItemsCallback(shopItemId)
	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("shopItemId %d", shopItemId)
	end

	self.ctrl:refreshCurrency(ShopCommodityData[shopItemId].tag)
	self.curBuyList:RefreshList()

	if self.curShopItemId == shopItemId then
		self:onShowBuyShopItemDetail(shopItemId, self.ctrl.isHomelandShop)
	end
end

function ShopBuyComponent:refreshNumSelector(maxCount, resetValue)
	self.maxCount = maxCount or 0

	local maxValue = math.max(1, self.maxCount)
	local value = resetValue and 1 or self.buyCount or 1

	self.buyCount = math.max(1, math.min(value, maxValue))
end

function ShopBuyComponent:onMoneyChanged(data)
	if self.curShopItemId == nil then
		return
	end

	local resetValue = (self.maxCount or 0) <= 1

	self:refreshCurrentBuyShopItemDetail(resetValue)

	if self.curBuyList then
		self.curBuyList:RefreshList()
	end
end

function ShopBuyComponent:refreshCurrentBuyShopItemDetail(resetValue)
	if self.curShopItemId == nil or self.model == nil then
		return
	end

	self:refreshNumSelector(self.model:canBuyMaxCount(self.curShopItemId), resetValue)
	self:onRefreshBuyStatePanel()
end

function ShopBuyComponent:onHomelandWarehouseItemChanged(data)
	if self.curShopItemId == nil or data == nil then
		return
	end

	local changedItemId = data.genId

	if changedItemId == nil then
		return
	end

	local cost = self.model:getBuyPriceInfo(self.curShopItemId, 1)

	if cost == nil then
		return
	end

	for i = 1, #cost do
		if LuaUIUtils.getConditionConvertedItemId(cost[i][1]) == changedItemId then
			local resetValue = (self.maxCount or 0) <= 1

			self:refreshCurrentBuyShopItemDetail(resetValue)

			if self.curBuyList then
				self.curBuyList:RefreshList()
			end

			break
		end
	end
end

function ShopBuyComponent:_hasSeparatedItemCostComs(propComs)
	return propComs.imgCoinIcon_1 ~= nil and propComs.txtCoinNumber_1 ~= nil
end

function ShopBuyComponent:isGrabEggShop()
	return self.shopClassifyId == GRAB_EGG_SHOP_CLASSIFY_ID
end

function ShopBuyComponent:formatItemCostNumber(number)
	if self:isGrabEggShop() then
		return LuaUIUtils.formatShortItemNum(number)
	end

	return pg.LocalizationNumber(number)
end

function ShopBuyComponent:_getItemCostNumberText(cost, resolvedCostIdNums)
	local numberText = self:formatItemCostNumber(cost[2])
	local itemId = LuaUIUtils.getConditionConvertedItemId(cost[1])

	if self.model:getCostItemOwnCount(itemId, true) < (resolvedCostIdNums[itemId] or 0) then
		numberText = ClientTextUtils.applyTextColor(numberText, "#F67574")
	end

	return numberText, itemId
end

function ShopBuyComponent:_refreshSeparatedItemCost(propComs, shopItemConfig, costList, originalCost, resolvedCostIdNums)
	if propComs.numCoinUSDFText then
		propComs.numCoinUSDFText:SetActiveFastest(false)
	end

	for index = 1, 2 do
		local cost = costList[index]
		local icon = propComs["imgCoinIcon_" .. index]
		local numberText = propComs["txtCoinNumber_" .. index]
		local hasComponents = icon ~= nil and numberText ~= nil
		local visible = hasComponents and cost ~= nil

		if index > 1 and hasComponents then
			LuaUIUtils.setUIViewActiveAndMarkIgnoreLayout(icon, visible)
			LuaUIUtils.setUIViewActiveAndMarkIgnoreLayout(numberText, visible)
		end

		if visible then
			local costNumberText, itemId = self:_getItemCostNumberText(cost, resolvedCostIdNums)

			icon.url = LuaUIUtils.getIconByItemId(itemId, LuaUIUtils.ITEM_ICON_TYPE.ICON_SMALL, true)

			ClientTextUtils.setText(numberText, costNumberText)
		end
	end

	if shopItemConfig.tagType == 2 and propComs.originalPriceTxt then
		local firstOriginalPrice = originalCost and originalCost[1]
		local originalPriceText = self:formatItemCostNumber(firstOriginalPrice and firstOriginalPrice[2] or 0)

		ClientTextUtils.setText(propComs.originalPriceTxt, originalPriceText)
	end
end

function ShopBuyComponent:_refreshInlineItemCost(propComs, costList, resolvedCostIdNums, shopItemConfig, originalCost)
	propComs.numCoinUSDFText:SetActiveFastest(true)

	local priceText = ""

	for index = 1, math.min(#costList, 2) do
		local cost = costList[index]
		local costNumberText, itemId = self:_getItemCostNumberText(cost, resolvedCostIdNums)

		priceText = priceText .. LuaUIUtils.getItemShowText(itemId, true) .. costNumberText
	end

	ClientTextUtils.setText(propComs.numCoinUSDFText, priceText)

	if propComs.textDiscountUSDFText then
		local firstOriginalPrice = originalCost and originalCost[1]
		local showOriginalPrice = self.ctrl.isRogue and shopItemConfig.specialCost ~= nil and firstOriginalPrice ~= nil

		propComs.textDiscountUSDFText.gameObject:SetActiveEx(showOriginalPrice)

		if showOriginalPrice then
			ClientTextUtils.setText(propComs.textDiscountUSDFText, self:formatItemCostNumber(firstOriginalPrice[2]))
		end
	end
end

function ShopBuyComponent:refreshBuyItemCost(propComs, shopItemConfig, shopItemId)
	local costList, originalCost = self.model:getBuyPriceInfo(shopItemId, 1)
	local hasCost = false

	for _, cost in ipairs(costList or {}) do
		if cost[2] > 0 then
			hasCost = true
		end
	end

	if hasCost then
		local resolvedCostIdNums = self.model:getResolvedCostIdNums(costList)

		if self:_hasSeparatedItemCostComs(propComs) then
			self:_refreshSeparatedItemCost(propComs, shopItemConfig, costList, originalCost, resolvedCostIdNums)
		elseif propComs.numCoinUSDFText then
			self:_refreshInlineItemCost(propComs, costList, resolvedCostIdNums, shopItemConfig, originalCost)
		end

		return true
	end

	if propComs.numCoinUSDFText then
		propComs.numCoinUSDFText:SetActiveFastest(false)
	end

	if propComs.imgCoinIcon_2 and propComs.txtCoinNumber_2 then
		LuaUIUtils.setUIViewActiveAndMarkIgnoreLayout(propComs.imgCoinIcon_2, false)
		LuaUIUtils.setUIViewActiveAndMarkIgnoreLayout(propComs.txtCoinNumber_2, false)
	end

	return false
end

function ShopBuyComponent:refreshItemLimitInfo(button, itemComs, shopItemConfig, shopItemId)
	local hasLimit, limitTitle, limitHadBuyCount, limitTotalCount = self.model:getShopItemLimitInfo(shopItemConfig, shopItemId)
	local limitLeft = math.max(0, (limitTotalCount or 0) - (limitHadBuyCount or 0))

	if self.ctrl.isRogue and limitTotalCount == 1 then
		hasLimit = false
	end

	local limitText = ClientCashShopUtils.refreshItemLimit(button, itemComs.limitTextUSDFText, hasLimit, limitTitle, limitLeft, limitTotalCount)

	return hasLimit, limitLeft, limitText
end

function ShopBuyComponent:onRefreshItemInfo(button, index, data)
	local shopItemConfig = self.model:getShopItemConfig(data.id)
	local itemId = LuaUIUtils.getConditionConvertedItemId(shopItemConfig.itemId)
	local itemConfig = self.model:getItemConfig(itemId)

	if itemConfig == nil then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("道具配置不存在！", itemId)
		end

		return
	end

	local propComs = self.view:getBuyPropItemComs(button)

	self:refreshSeasonLimitedTag(propComs, shopItemConfig)

	propComs.icon.url = LuaUIUtils.getIconByIconId(itemConfig.icon)

	ClientCashShopUtils.refreshItemName(propComs.txtName, pg.getLocalizationText(itemConfig.itemName), shopItemConfig.itemNum)
	button:TryChangePage("Quality", itemConfig.quality)
	button:TryChangePage("ItemType", itemConfig.qualityType or 0)
	button:TryChangePage("Discount", shopItemConfig.tagType ~= nil and shopItemConfig.tagType or 0)

	local isNew = self.model:isNewSellProp(data.id)

	if isNew then
		ClientTextUtils.setText(propComs.txtNew, pg.getGameString("SHOP_ITEM_NEW"))
	end

	button:TryChangePage("isNew", isNew and 1 or 0)

	if shopItemConfig.tagType ~= nil then
		if shopItemConfig.tagType == 1 then
			ClientTextUtils.setText(propComs.imgGreenTxtName, pg.getLocalizationText(shopItemConfig.tagName))
		elseif shopItemConfig.tagType == 2 then
			ClientTextUtils.setText(propComs.imgYellowTxtName, pg.getLocalizationText(shopItemConfig.tagName))
		elseif shopItemConfig.tagType == 3 then
			ClientTextUtils.setText(propComs.imgRedTxtName, pg.getLocalizationText(shopItemConfig.tagName))
		end
	end

	local hasLimit, leftNum = self:refreshItemLimitInfo(button, propComs, shopItemConfig, data.id)

	if hasLimit then
		ClientTextUtils.setText(propComs.txtInfo, string.format("%s:%d", pg.getGameString("SHOP_LEFT_PROP_NUM"), leftNum))
	else
		ClientTextUtils.setText(propComs.txtInfo, "")
	end

	if not self.model:isPropUnlock(data.id) then
		button:TryChangePage("cardStage", 2)
		ClientTextUtils.setText(propComs.txtLock, self.model:getPropUnlockDesc(shopItemConfig))
	else
		button:TryChangePage("cardStage", 0)
	end

	local isSellOut = self.model:isPropSellOut(data.id)

	LuaUIUtils.setUIViewVisible(propComs.imgSellOut, isSellOut)

	if isSellOut then
		button:TryChangePage("cardStage", 1)
	end

	if self:refreshBuyItemCost(propComs, shopItemConfig, data.id) then
		button:TryChangePage("isFree", 0)
	else
		button:TryChangePage("isFree", 1)
	end

	propComs.countDown:Stop()

	local leftTime = self.model:getLimitPropLeftTime(shopItemConfig)

	LuaUIUtils.setUIViewVisible(propComs.countDown, leftTime > 0)

	if leftTime > 0 then
		function propComs.countDown.luaFinished()
			if LoggerManager.checkLogger(LoggerConst.INFO) then
				logger:info("%d道具限时到期，刷新列表", data.id)
			end

			self:onRefreshBuyShopList(self.curShopTagType)
		end

		propComs.countDown:Play(leftTime)
	end

	if self.ctrl.isRogue then
		propComs.buffIconUImage.url = LuaUIUtils.getIconByIconId(itemConfig.icon)

		local tagIcon = RogueUtils.getRogueBuffTagIcon(itemId)

		if string.notNilOrEmpty(tagIcon) then
			LuaUIUtils.setUIViewVisible(propComs.buffTagIconUWidget, true)

			propComs.buffTagIconUImage.url = tagIcon
		else
			LuaUIUtils.setUIViewVisible(propComs.buffTagIconUWidget, false)
		end

		local buffQuality = RogueUtils.getBuffQuality(itemId)
		local isEquipBuff = buffQuality == Const.RogueBuffQuality.Equipment

		propComs.itemLevelUWidget:SetActive(isEquipBuff)

		if isEquipBuff then
			local buffMaxLayer = RogueUtils.getBuffMaxLayer(itemId)
			local buffCount = pg.me.rogueBuffs[itemId] or 0

			for i = 1, 3 do
				propComs.itemLevelSubItems[i]:TryChangePage("Check", i <= buffCount and 1 or 0)
			end

			if buffMaxLayer <= buffCount then
				button:TryChangePage("Quality", Const.RogueBuffQuality.Boss)
			end
		end

		local curSeries = -1

		if pg.me and pg.me.rogueInitSeriesInfo then
			curSeries = pg.me.rogueInitSeriesInfo.curRealSeries
		end

		local isShowRecommend = not isSellOut and RogueUtils.getRogueBuffSeries(itemId) == curSeries
		local isBookLock = pg.me.isBuffUnlock and not pg.me:isBuffUnlock(itemId) or false

		propComs.iconRecommendUImage:SetActiveFastestAndMarkIgnoreLayout(isShowRecommend)
		propComs.guideUnlockUWidget:SetActive(isBookLock)
	elseif propComs.iconRecommendUImage then
		propComs.iconRecommendUImage:SetActiveFastestAndMarkIgnoreLayout(false)
	end

	local showExclusive = data.isPersonal == true

	if not showExclusive then
		local curGameId = pg.me:getCatchRogueCurGameId()
		local gameBallItemIds = curGameId and CatchRoguePhaseData[curGameId] and CatchRoguePhaseData[curGameId].gameBallType or nil

		showExclusive = gameBallItemIds ~= nil and table.contains(gameBallItemIds, itemId)
	end

	local showTagRight = showExclusive or isNew or (shopItemConfig.tagType or 0) > 0
	local exclusiveContainer = propComs.exclusiveUContainer

	if exclusiveContainer then
		exclusiveContainer.transform.parent.gameObject:SetActiveEx(showTagRight)
		exclusiveContainer:SetActive(showExclusive)

		if showExclusive then
			exclusiveContainer:LoadDefaultUrlManually()
		end
	end

	function button.luaClick(btn, subData)
		button.isSelected = true

		self:onShowBuyShopItemDetail(data.id)
	end

	button.name = tostring(data.id)
end

function ShopBuyComponent:onRenderSubTabItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

	ClientTextUtils.setText(txtNameUBaseText, ClientTextUtils.getLocalizationText(data.nameHashId))
end

function ShopBuyComponent:onRenderSubTabIconItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local textUBaseText = objectReference:GetRefValue("textUBaseText")

	ClientTextUtils.setText(textUBaseText, ClientTextUtils.getLocalizationText(data.nameHashId))
end

function ShopBuyComponent:onSubTabSelected(uList)
	local sData = uList.selectedItem

	if self.refreshingSubTabs or sData == nil or self.paginationId == sData.paginationId then
		return
	end

	self.paginationId = sData.paginationId

	self:onRefreshBuyShopList(self.curShopTagType, self.locateShopItemId, self.paginationId)
end

function ShopBuyComponent:onShowBuyShopItemDetail(shopItemId, keepBuyCount)
	self.curShopItemId = shopItemId

	self.ctrl:onBuyShopItemPreviewChanged(shopItemId)

	local shopItemConfig = self.model:getShopItemConfig(self.curShopItemId)
	local itemId = LuaUIUtils.getConditionConvertedItemId(shopItemConfig.itemId)
	local ownNum = ClientUtils.getItemCountById(itemId)
	local itemConfig = self.model:getItemConfig(itemId)
	local itemType = itemConfig and itemConfig.type
	local showGrabEgg = GRAB_EGG_SHOP_ITEM_TYPES[itemType] == true
	local maxDurability = showGrabEgg and ItemUtils.getRobEggItemMaxDurability(itemId) or nil

	self.purchaseModuleWidget = nil

	self:refreshNumSelector(self.model:canBuyMaxCount(shopItemId), not keepBuyCount)

	local selectedShopItemId = shopItemId

	LuaUIUtils.renderShopItemInfo(self:getItemInfoContainer(), {
		fromParamCount = true,
		skipConditionConvert = true,
		skipFoldHotkey = true,
		itemId = itemId,
		itemCount = ownNum,
		shopItemNum = shopItemConfig.itemNum,
		inheritSellPrice = self.ctrl.isHomelandShop,
		uiStyle = UIConst.ITEM_INFO_STATE.SHOP,
		hideSource = self.param and self.param.hideSource == true,
		showGrabEgg = showGrabEgg,
		hideGrabEggPrice = showGrabEgg,
		showGrabEggItemType = showGrabEgg,
		weight = showGrabEgg and ItemUtils.getRobEggItemWeight(itemId) or nil,
		durableText = maxDurability and string.format("%d/%d", maxDurability, maxDurability) or nil
	}, function()
		if self.curShopItemId ~= selectedShopItemId or self.model == nil then
			return nil
		end

		return self:getPurchaseModuleData()
	end)

	if self.model:setCheckedNewProp(shopItemId) then
		if self.curBuyList then
			local allButtons = self.curBuyList:GetAllButtons()

			for i = 0, allButtons.Length - 1 do
				local itemButton = allButtons[i]

				if itemButton.name == tostring(shopItemId) then
					itemButton:TryChangePage("isNew", 0)

					break
				end
			end
		end

		ClientActivityUtils.refreshWorldRaceShopNewRedDotState(shopItemId)
	end

	if self.ctrl.trySleepEnd then
		self.ctrl:trySleepEnd()
	end
end

function ShopBuyComponent:GetBuyState(shopItemId)
	local isUnlock = self.model:isPropUnlock(shopItemId)

	if not isUnlock then
		return ShopBuyComponent.SHOP_BUY_STATE.SBS_LOCKED
	end

	local isSellOut = self.model:isPropSellOut(shopItemId)

	if isSellOut then
		return ShopBuyComponent.SHOP_BUY_STATE.SBS_SELL_OUT
	end

	local isEnough, notEnoughItems = self.model:isCurrencyEnough(shopItemId, self.buyCount)

	if not isEnough then
		return ShopBuyComponent.SHOP_BUY_STATE.SBS_NOT_ENOUGH_COIN
	end

	local isPropInsufficient = self.model:isPropInsufficient(shopItemId, self.buyCount)

	if isPropInsufficient then
		return ShopBuyComponent.SHOP_BUY_STATE.SBS_NOT_ENOUGH_COUNT
	end

	if notEnoughItems == nil then
		return ShopBuyComponent.SHOP_BUY_STATE.SBS_FREE
	end

	return ShopBuyComponent.SHOP_BUY_STATE.SBS_NORMAL
end

function ShopBuyComponent:getPurchaseModuleData(shopItemConfig)
	if self.model == nil or self.curShopItemId == nil then
		return nil
	end

	shopItemConfig = shopItemConfig or self.model:getShopItemConfig(self.curShopItemId)

	if shopItemConfig == nil then
		return nil
	end

	local shopItemId = self.curShopItemId

	self.curBuyState = self:GetBuyState(self.curShopItemId, shopItemConfig)

	local isLocked = self.curBuyState == ShopBuyComponent.SHOP_BUY_STATE.SBS_LOCKED
	local isSellOut = self.curBuyState == ShopBuyComponent.SHOP_BUY_STATE.SBS_SELL_OUT
	local hideBottomContainer = self.model.shouldDisplayCommodityAsOwned and self.model:shouldDisplayCommodityAsOwned(shopItemConfig, isSellOut) or false
	local coinCost = {}
	local itemCost = {}

	if not isLocked and not isSellOut then
		for _, costData in ipairs(self.model:getBuyPriceInfo(self.curShopItemId, self.buyCount) or {}) do
			local costItemId = costData and costData[1] or 0
			local costNum = costData and costData[2] or 0

			if ItemUtils.isCommonMoney(LuaUIUtils.getConditionConvertedItemId(costItemId)) then
				coinCost[#coinCost + 1] = costData
			else
				itemCost[#itemCost + 1] = {
					id = costItemId,
					num = costNum
				}
			end
		end
	end

	local hasLimit, limitTitle, limitHadBuyCount, limitTotalCount, limitDesc = self.model:getShopItemLimitInfo(shopItemConfig, self.curShopItemId)
	local limitLeft = math.max(0, (limitTotalCount or 0) - (limitHadBuyCount or 0))
	local sourceButtonText, onSourceClick
	local clueSeekID = shopItemConfig.source
	local sourceConfig = clueSeekID and clueSeekID > 0 and ItemSourceData[clueSeekID] or nil

	if isLocked and sourceConfig then
		sourceButtonText = pg.getLocalizationText(sourceConfig.buttonTxt)

		function onSourceClick(button)
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return
			end

			local sourceData = {
				clueSeekID = clueSeekID
			}

			table.merge(sourceData, sourceConfig)
			LuaUIUtils.clueSeek(sourceData, nil, button)
		end
	end

	return {
		validate = function()
			return self.curShopItemId == shopItemId and self.model ~= nil
		end,
		buyState = self.curBuyState,
		buyCount = self.buyCount,
		maxCount = self.maxCount,
		isLocked = isLocked,
		isSellOut = isSellOut,
		hideBottomContainer = hideBottomContainer,
		coinCost = coinCost,
		useShortCostNumber = self:isGrabEggShop(),
		itemCost = itemCost,
		hasLimit = hasLimit,
		limitTitle = limitTitle,
		limitLeft = limitLeft,
		limitTotal = limitTotalCount,
		limitDesc = limitDesc,
		sourceButtonText = sourceButtonText,
		onSourceClick = onSourceClick,
		onPurchaseClick = self.ctrl.trySleepEnd and function()
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return
			end

			self.ctrl:trySleepEnd()
		end or nil,
		getCostItemOwnCount = function(itemId)
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return 0
			end

			return self.model:getCostItemOwnCount(itemId)
		end,
		onCountChanged = function(value)
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return
			end

			self.buyCount = value

			self:onRefreshBuyStatePanel()
		end,
		onConfirm = function()
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return
			end

			self:onConfirmToBuy()
		end,
		onRendered = function(content, buyCount)
			if self.curShopItemId ~= shopItemId or self.model == nil then
				return
			end

			self.purchaseModuleWidget = content
			self.buyCount = buyCount
		end
	}
end

function ShopBuyComponent:onRefreshBuyStatePanel()
	if self.curShopItemId == nil or IsNil(self.purchaseModuleWidget) then
		return
	end

	ClientCashShopUtils.renderItemInfoPurchase(self.purchaseModuleWidget, self:getPurchaseModuleData())
end

function ShopBuyComponent:tryOpenQuickPay(notEnoughItems)
	if not notEnoughItems or #notEnoughItems == 0 then
		return false
	end

	local costList = self.model:getBuyPriceInfo(self.curShopItemId, self.buyCount)

	if not costList or #costList == 0 then
		return false
	end

	local shopItemConfig = self.model:getShopItemConfig(self.curShopItemId)

	if not shopItemConfig then
		return false
	end

	local costIdNums = self.model:getAdjustedCostIdNums(costList)

	for i = 1, #notEnoughItems do
		local costItemId = notEnoughItems[i]

		if (costItemId == ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND or costItemId == ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND) and costIdNums[costItemId] then
			RechargeUtils.openQuickPay({
				itemId = shopItemConfig.itemId,
				itemNum = (shopItemConfig.itemNum or 1) * self.buyCount,
				needCount = costIdNums[costItemId],
				currencyID = costItemId,
				buyCallBack = self:getPurchaseResumeCallback()
			})

			return true
		end
	end

	return false
end

function ShopBuyComponent:getCommodityNeedBagSlotCount(commodityId, num)
	local shopItemConfig = self.model:getShopItemConfig(commodityId) or ShopCommodityData[commodityId]

	if not shopItemConfig then
		return num
	end

	local itemNum = shopItemConfig.itemNum or 1
	local totalNum = itemNum * num
	local itemConfig = self.model:getItemConfig(shopItemConfig.itemId)
	local stackCount = itemConfig and itemConfig.stackcount or 1

	if stackCount <= 0 then
		stackCount = 1
	end

	return math.ceil(totalNum / stackCount)
end

function ShopBuyComponent:checkCanBuyCommodity(shopClassifyId, commodityId, num)
	if shopClassifyId ~= Const.SHOP_ID.ROBEGG_SHOP or not pg.me then
		return true
	end

	local needCount = self:getCommodityNeedBagSlotCount(commodityId, num)

	if pg.me.getGrabEggBagEmptyCount then
		local emptyCount = pg.me:getGrabEggBagEmptyCount() or 0

		if emptyCount < needCount then
			ClientUtils.showBubbleMessage(NoticeDef.ITEM_BAG_FULL)

			return false
		end
	elseif pg.me.isGrabEggBagFull and pg.me:isGrabEggBagFull() then
		ClientUtils.showBubbleMessage(NoticeDef.ITEM_BAG_FULL)

		return false
	end

	return true
end

function ShopBuyComponent:performBuyCommodity(shopClassifyId, shopItemId, buyCount)
	if self.model == nil or self.curShopItemId ~= shopItemId or self.buyCount ~= buyCount then
		return
	end

	if self.ctrl and self.ctrl.checkBuyCommodityAvailable and not self.ctrl:checkBuyCommodityAvailable() then
		return
	end

	self.model:buyCommodity(shopClassifyId, shopItemId, buyCount)
end

function ShopBuyComponent:requestBuyCommodity(shopClassifyId, shopItemId, buyCount)
	if self.ctrl and self.ctrl.openBuyCommodityConfirm then
		self.ctrl:openBuyCommodityConfirm(shopItemId, buyCount, function()
			self:performBuyCommodity(shopClassifyId, shopItemId, buyCount)
		end)

		return
	end

	self:performBuyCommodity(shopClassifyId, shopItemId, buyCount)
end

function ShopBuyComponent:getPurchaseResumeCallback(confirmedCostIdNums, confirmedExchangeNum)
	local shopId, itemId, count = self.shopClassifyId, self.curShopItemId, self.buyCount
	local drawId = self.ctrl.drawId

	return function()
		if self.curShopItemId == itemId and self.buyCount == count and self.shopClassifyId == shopId and self.ctrl and self.ctrl.shopBuyComponent == self and self.ctrl.drawId == drawId then
			self:onConfirmToBuy(confirmedCostIdNums, confirmedExchangeNum)
		end
	end
end

function ShopBuyComponent:openConfiguredBuyConfirm(config, costs, exchangeNum, costIdNums)
	local firstCostId, firstIcon, amounts = nil, "", {}

	for i, cost in ipairs(costs) do
		local costId = LuaUIUtils.getConditionConvertedItemId(cost[1])
		local icon = LuaUIUtils.getItemShowText(costId, true)

		if i == 1 then
			firstCostId, firstIcon = costId, icon
			amounts[i] = tostring(cost[2])
		else
			amounts[i] = icon .. tostring(cost[2])
		end
	end

	local key = config.checktext
	local desc = pg.getFormatText(self.model:getGameString(key and key ~= "" and key or "SHOP_BUY_SELF"), firstIcon, firstCostId and table.concat(amounts, " + ") or "0")

	if exchangeNum > 0 then
		desc = desc .. "\n" .. self:getBoundCashExchangeText(exchangeNum)
	end

	pg.global.ui.commonUseConfirm:open({
		muteCheckEnough = true,
		type = 1,
		hideSource = true,
		title = self.model:getGameString("SHOP_BUY_READY"),
		tipTop = desc,
		data = {
			{
				config.itemId,
				(config.itemNum or 1) * self.buyCount,
				hideOwnNum = true,
				ownNum = 1
			}
		},
		costId = exchangeNum > 0 and ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND or firstCostId,
		exchangeCostId = exchangeNum > 0 and ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND or nil,
		hideCurrency = not firstCostId and 1 or nil,
		shopBuyOwner = self.ctrl,
		confirmCb = self:getPurchaseResumeCallback(costIdNums, exchangeNum)
	})
end

function ShopBuyComponent:onConfirmToBuy(confirmedCostIdNums, confirmedExchangeNum)
	local config = self.model and self.curShopItemId and self.model:getShopItemConfig(self.curShopItemId)

	if not config then
		return
	end

	if self.ctrl and self.ctrl.checkBuyCommodityAvailable and not self.ctrl:checkBuyCommodityAvailable() then
		return
	end

	local buyState = self:GetBuyState(self.curShopItemId)

	if buyState == ShopBuyComponent.SHOP_BUY_STATE.SBS_NOT_ENOUGH_COIN then
		local ret, items, hasLockedItem = self.model:isCurrencyEnough(self.curShopItemId, self.buyCount)

		if not ret then
			if hasLockedItem then
				pg.global.showBubbleMessage(NoticeDef.ITEM_LOCKED)

				return
			end

			if self:tryOpenQuickPay(items) then
				return
			end

			for i = 1, #items do
				local itemConfig = self.model:getItemConfig(items[i])

				pg.global.showBubbleMessage(NoticeDef.SHOP_ITEM_NOT_ENOUGH, pg.getLocalizationText(itemConfig.itemName))
			end
		end
	end

	if buyState ~= ShopBuyComponent.SHOP_BUY_STATE.SBS_NORMAL and buyState ~= ShopBuyComponent.SHOP_BUY_STATE.SBS_FREE then
		return
	end

	if not self:checkCanBuyCommodity(self.shopClassifyId, self.curShopItemId, self.buyCount) then
		return
	end

	local exchangeNum = self.model:getBoundCashExchangeNum(self.curShopItemId, self.buyCount) or 0

	if config.ischeck == 1 then
		local costs = self.model:getBuyPriceInfo(self.curShopItemId, self.buyCount) or {}
		local costIdNums = self.model:getAdjustedCostIdNums(costs)

		if confirmedExchangeNum ~= exchangeNum or not Utils.isTableEqual(confirmedCostIdNums, costIdNums) then
			self:openConfiguredBuyConfirm(config, costs, exchangeNum, costIdNums)
		else
			self:performBuyCommodity(self.shopClassifyId, self.curShopItemId, self.buyCount)
		end

		return
	end

	if exchangeNum > 0 then
		local shopClassifyId = self.shopClassifyId
		local shopItemId = self.curShopItemId
		local buyCount = self.buyCount

		self:openBoundCashExchangeConfirm(exchangeNum, function()
			self:performBuyCommodity(shopClassifyId, shopItemId, buyCount)
		end)

		return
	end

	self:requestBuyCommodity(self.shopClassifyId, self.curShopItemId, self.buyCount)
end

function ShopBuyComponent:getBoundCashExchangeText(exchangeNum)
	local cashDesc = pg.getFormatText("{0} {1}", LuaUIUtils.getItemShowText(ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND), exchangeNum)
	local coinDesc = pg.getFormatText("{0} {1}", LuaUIUtils.getItemShowText(ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND), exchangeNum)

	return pg.getFormatText(self.model:getGameString("SHOPMALL_EXCHANGE_TEXT"), cashDesc, coinDesc)
end

function ShopBuyComponent:openBoundCashExchangeConfirm(exchangeNum, confirmCb)
	local shopItemConfig = self.model:getShopItemConfig(self.curShopItemId)

	pg.global.ui.commonUseConfirm:open({
		muteCheckEnough = true,
		type = 1,
		title = self.model:getGameString("SHOP_BUY_READY"),
		tipTop = self:getBoundCashExchangeText(exchangeNum),
		data = {
			{
				shopItemConfig.itemId,
				(shopItemConfig.itemNum or 1) * self.buyCount,
				hideOwnNum = true,
				ownNum = 1
			}
		},
		costId = ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND,
		exchangeCostId = ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND,
		shopBuyOwner = self.ctrl,
		confirmCb = confirmCb
	})
end

function ShopBuyComponent:onInputDeviceChanged(deviceType)
	return
end

function ShopBuyComponent:onRefreshList()
	if self.curBuyList then
		self.curBuyList:RefreshList()
	end

	self:onRefreshBuyStatePanel()
end

return ShopBuyComponent
