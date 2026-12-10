-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Shop\\ShopBaseCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ShopBuyComponent = require("Guis.Panels.Shop.Component.ShopBuyComponent")
local ShopClassifyData = require("Data.shop_classify_data")
local ShopTagData = require("Data.shop_tag_data")
local ShopEventData = require("Data.shop_event_data")
local ItemConst = require("Common.Const.ItemConst")
local ItemData = require("Data.item_data")
local UIConst = require("Const.UIConst")
local CurrencyAutoChangeData = require("Data.currency_auto_change_data")
local Const = require("Common.Const.Const")
local CashShopConst = require("Const.CashShopConst")
local HotkeyConst = require("Const.HotkeyConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RechargeUtils = require("GameApp.Recharge.RechargeUtils")
local PlatformBridgeLuaFacade = CS.FunPlus.WorldX.SDK.Platform.PlatformBridgeLuaFacade
local ItemUtils = require("Common.Utils.ItemUtils")
local ShopBaseCtrl = Class.LightClass("ShopBaseCtrl", UICtrl)

function ShopBaseCtrl:initCtrl(uiConfig, uid, adapter)
	UICtrl.initCtrl(self, setmetatable({}, {
		__index = uiConfig
	}), uid, adapter)
end

function ShopBaseCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
	self:_rebuildShopContext(info)
end

function ShopBaseCtrl:_rebuildShopContext(info)
	if self.shopBuyComponent then
		self.shopBuyComponent:onDestroy()
	end

	self.shopBuyComponent = ShopBuyComponent.new(self, info)
	self.isRogue = false

	if info then
		self.shopId = info.shopTags and info.shopTags[1] or nil
		self.npcGlobalId = info.npcGlobalId
		self.shopClassCfg = info.shopClassCfg or self.shopId and ShopClassifyData[self.shopId]
		self.isAFKShop = self.shopClassCfg and self.shopClassCfg.type == 2
	else
		self.shopId = nil
		self.isAFKShop = false
		self.shopClassCfg = nil
	end

	local bgRes = self.shopClassCfg and self.shopClassCfg.bgRes
	local hasCustomBg = not string.isNilOrEmpty(bgRes)

	self.view.uIPrefabShopPanelUComponent:TryChangePage("BgType", hasCustomBg and 1 or 0)

	if hasCustomBg and self.view.backgroundUImage then
		self.view.backgroundUImage.url = bgRes
	end
end

function ShopBaseCtrl:checkCanOpen(showNotice, info)
	local shopTags, locateShopTag, locateShopItemId, classifyId = self.model:getSellShopTags(info)

	if #shopTags > 0 then
		return true
	else
		pg.global.showBubbleMessageRaw(pg.getGameString("NO_SHOP_OPEN"), 1)

		return false
	end

	return true
end

function ShopBaseCtrl:getShopBgm(info)
	local bgm = self.shopClassCfg and self.shopClassCfg.shopBgm

	if not string.isNilOrEmpty(bgm) then
		return bgm
	end
end

function ShopBaseCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local newShopId = info and info.shopTags and info.shopTags[1] or nil

	if newShopId ~= nil and newShopId ~= self.shopId then
		self:_rebuildShopContext(info)
		self:Init()
	end

	local previousBgm = self.uiConfig.bgm

	self.uiConfig.bgm = self:getShopBgm(info)

	if self.uiConfig.bgm ~= previousBgm and self:checkUIVisible() then
		self.adapter:refreshUIBgm()
	end

	if info and info.onFishingCaptureShopOpened then
		info.onFishingCaptureShopOpened()
	end

	if info and (info.tabId or info.groupId or info.commodityId) then
		self:navigateTo(info.tabId, info.groupId, info.commodityId)
	end
end

function ShopBaseCtrl:navigateTo(tabId, groupId, commodityId)
	if not self.shopBuyComponent then
		return
	end

	if not tabId and commodityId then
		local commodityCfg = self.model:getShopItemConfig(commodityId)

		tabId = commodityCfg and commodityCfg.tag or nil
	end

	if tabId and not self.isRogue then
		local shopTags = self.shopBuyComponent.shopTags

		if not self.model:containsShopTag(shopTags or {}, tabId) and not self.model:isShopRefreshPending(tabId) or not self.model:isShopTagOpen(tabId) then
			pg.global.ui.tips:showTextTip(pg.getGameString("FUNCTION_NOT_OPEN"))

			return
		end
	end

	self.shopBuyComponent:navigateTo(tabId, groupId, commodityId)
end

function ShopBaseCtrl:onShow()
	self:addRelatedNpc(self.npcGlobalId)
end

function ShopBaseCtrl:onHide()
	self:removeRelatedNpc(self.npcGlobalId)
end

function ShopBaseCtrl:onDestroy()
	UICtrl.onDestroy(self)

	self.shopBuyComponent = nil
end

function ShopBaseCtrl:Init()
	self.shopBuyComponent:onShow()
end

function ShopBaseCtrl:getNavigationListenerName()
	return "Shop"
end

function ShopBaseCtrl:addListener()
	function self.view.btnExit.luaClick()
		self:dismiss()
	end

	function self.view.listCoins.luaRenderItem(button, index, data)
		self:onRefreshCurrencyItem(button, index, data)
	end

	if CS.XGUI.Navigation.NavManager.Instance then
		CS.XGUI.Navigation.NavManager.Instance:AddLuaFocusCursorMovedListener(self:getNavigationListenerName(), function()
			self:refreshConsoleBarState()
		end)
	end
end

function ShopBaseCtrl:refreshConsoleBarState()
	if CS.XGUI.Navigation.NavManager.Instance then
		local groupName = CS.XGUI.Navigation.NavManager.Instance.CurrentFocusedGroupName
		local isInCurrency = groupName == "ListCurrency"

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("isInCurrency", isInCurrency)
	end
end

function ShopBaseCtrl:refreshCurrency(shopTagType)
	local shopTagCfg = ShopTagData[shopTagType]

	if shopTagCfg then
		local currencyItems = {}
		local relatedCurrencyIdSet = {}
		local shopItems = self.model:getBuyShopProps(shopTagType)

		for _, shopItem in ipairs(shopItems) do
			local cost = self.model:getBuyPriceInfo(shopItem.id, 1)

			for _, costInfo in ipairs(cost or {}) do
				if not self.isHomelandShop or costInfo[2] > 0 then
					local currencyId = self.isHomelandShop and LuaUIUtils.getConditionConvertedItemId(costInfo[1]) or costInfo[1]

					if self.isHomelandShop and not relatedCurrencyIdSet[currencyId] then
						table.insert(currencyItems, {
							id = costInfo[1]
						})
					end

					relatedCurrencyIdSet[currencyId] = true
				end
			end
		end

		if self.isHomelandShop then
			table.sort(currencyItems, function(a, b)
				return a.id < b.id
			end)
		else
			for _, currencyId in ipairs(shopTagCfg.currency) do
				if relatedCurrencyIdSet[currencyId] then
					table.insert(currencyItems, {
						id = currencyId
					})
				end
			end
		end

		self.view.listCoins:SetList(currencyItems)

		return currencyItems
	end

	return {}
end

function ShopBaseCtrl:onRefreshSellShopList(shopTagType)
	local items = self.model:getSellShopProps(shopTagType)

	self.view.listProp:SetList(items)

	local itemCount = #items

	if itemCount > 0 then
		self.view.listProp:SelectItem(0)
		self:onShowBuyShopItemDetail(items[1].id)
	end
end

function ShopBaseCtrl:onBuyItemsCallback(data)
	self.shopBuyComponent:onBuyItemsCallback(data.shopItemId)

	if self.isAFKShop then
		local shopEventCfg = ShopEventData[self.shopId]

		self:onShopBuyItemsCallback(data, shopEventCfg)
	end
end

function ShopBaseCtrl:onShopBuyItemsCallback(data, shopEventCfg)
	return
end

function ShopBaseCtrl:onItemConditionConvertChanged()
	self:refreshVisibleShopList()
end

function ShopBaseCtrl:onMoneyChanged(data)
	local itemId = data.itemId or data.id
	local btns = self.view.listCoins:GetAllButtons()

	for i = 0, btns.Length - 1 do
		if LuaUIUtils.getConditionConvertedItemId(tonumber(btns[i].name)) == itemId then
			local coms = self.view:getCurrencyItemComs(btns[i])

			ClientTextUtils.setText(coms.countTxt, self:_getCurrencyDisplayCount(itemId))
		end
	end

	if self.shopBuyComponent then
		self.shopBuyComponent:onMoneyChanged(data)
	end
end

function ShopBaseCtrl:onHomelandWarehouseItemChanged(data)
	if self.isHomelandShop then
		self.view.listCoins:RefreshList()
	end

	if self.shopBuyComponent then
		self.shopBuyComponent:onHomelandWarehouseItemChanged(data)
	end
end

function ShopBaseCtrl:onRefreshCurrencyItem(button, index, data)
	local coms = self.view:getCurrencyItemComs(button)
	local itemId = LuaUIUtils.getConditionConvertedItemId(data.id)

	coms.icon.url = LuaUIUtils.getIconByItemId(itemId, LuaUIUtils.ITEM_ICON_TYPE.ICON_SMALL, true)

	ClientTextUtils.setText(coms.countTxt, self:_getCurrencyDisplayCount(itemId))

	button.name = tostring(data.id)

	function button.luaClick()
		local targetId = LuaUIUtils.getConditionConvertedItemId(data.id)

		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			skipConditionConvert = true,
			id = targetId,
			num = self.isHomelandShop and self.model:getCostItemOwnCount(targetId, true) or pg.me:getItemCountById(targetId),
			targetRect = button
		})
	end

	local btnAdd = button:GetComponent("ObjectReference"):GetRefValue("btnAdd")
	local isRecharge = itemId == ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND
	local canAdd = CurrencyAutoChangeData[itemId] ~= nil or isRecharge

	button:RemoveLuaGamepadHotkey()

	if canAdd then
		button:SetGamepadLongPress(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth, nil, 0, function()
			if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_ITEM_TIP) then
				pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)
			else
				pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
					skipConditionConvert = true,
					id = itemId,
					num = self.isHomelandShop and self.model:getCostItemOwnCount(itemId, true) or pg.me:getItemCountById(itemId),
					targetRect = button
				})
			end

			return false
		end)
		button:SetHotkeyActiveOnlyInCurrentItem(true)
		button:SetHotkeyConsoleBar("GIFTPACK_TIPS", 0)
	end

	button:TryChangePage("IsAdd", canAdd and 1 or 0)

	if canAdd and btnAdd then
		function btnAdd.luaClick()
			if pg.global.ui:checkUIOpen(UIConst.UI_ID_COMMON_ITEM_TIP) then
				pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)
			end

			if canAdd then
				if isRecharge then
					if not LuaUIUtils.checkFuncCanOpen(Const.FUNCTION_IDS.CASHSHOP) then
						return
					end

					if pg.global.ui:checkUIOpen(UIConst.UI_ID_CASH_SHOP) then
						pg.global.ui.cashShop:navigateTo(CashShopConst.CategoryType.RECHARGE)
					elseif pg.global.platform:isPS() and RechargeUtils.isEmptyStore() then
						PlatformBridgeLuaFacade.ShowCommonMessageDialogEmptyStore()
					else
						pg.global.ui:open(UIConst.UI_ID_CASH_SHOP, {
							tabId = CashShopConst.CategoryType.RECHARGE
						})
					end
				else
					LuaUIUtils.openVitalityGot(itemId)
				end
			end
		end
	end
end

function ShopBaseCtrl:clearAFKShopTimers()
	if self.sleepTimer then
		self:killTimer(self.sleepTimer)

		self.sleepTimer = nil
	end

	if self.waitTimer then
		self:killTimer(self.waitTimer)

		self.waitTimer = nil
	end
end

function ShopBaseCtrl:removeNavigationListener()
	if CS.XGUI.Navigation.NavManager.Instance then
		CS.XGUI.Navigation.NavManager.Instance:RemoveLuaFocusCursorMovedListener(self:getNavigationListenerName())
	end
end

function ShopBaseCtrl:onInputDeviceChanged(deviceType)
	self.shopBuyComponent:onInputDeviceChanged(deviceType)
end

function ShopBaseCtrl:onRefreshList()
	self.shopBuyComponent:onRefreshList()
end

function ShopBaseCtrl:_getCurrencyDisplayCount(itemId)
	local count = self.isHomelandShop and self.model:getCostItemOwnCount(itemId, true) or pg.me:getItemCountById(itemId)

	if ItemUtils.NEGATIVE_MONEY_TYPE[itemId] and count < 0 then
		return pg.getFormatText("<style=Debuff>{0}</style>", count)
	end

	return count
end

function ShopBaseCtrl:partitionBuyShopListItems(shopTagType, shopItems)
	return shopItems, {}
end

function ShopBaseCtrl:onBuyShopListRefreshed(shopTagType, extensionItems, selectedExtensionIndex)
	return
end

function ShopBaseCtrl:onBuyShopItemPreviewChanged(shopItemId)
	return
end

function ShopBaseCtrl:onShopTagItemRendered(button, index, data)
	return
end

function ShopBaseCtrl:onShopTagSelected(shopTagType)
	return
end

function ShopBaseCtrl:refreshVisibleShopList()
	if not self.shopBuyComponent or not self.shopBuyComponent.candidateShopTags then
		return
	end

	local shopBuyComponent = self.shopBuyComponent

	shopBuyComponent:refreshVisibleShopTabs()
	shopBuyComponent:refreshCurrentBuyShopItemDetail(false)
end

return ShopBaseCtrl
