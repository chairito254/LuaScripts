-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\LotteryShop\\LotteryShopCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("LotteryShopCtrl")
local Class = require("Core.Framework.Class")
local ShopCtrl = require("Guis.Panels.Shop.ShopCtrl")
local LotteryShopModel = require("Guis.Panels.LotteryShop.LotteryShopModel")
local GachaEntryData = require("Data.gacha_entry_data")
local Utils = require("Common.Utils.Utils")
local LotteryUtils = require("Utils.LotteryUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local Time = require("Core.Common.Time")
local ClientUtils = require("Utils.ClientUtils")
local NoticeDef = require("Common.NoticeDef")
local LotteryShopCtrl = Class.LightClass("LotteryShopCtrl", ShopCtrl)

LotteryShopCtrl.modelClz = LotteryShopModel
LotteryShopCtrl.messages = {}

for messageName, messageInfo in pairs(ShopCtrl.messages) do
	LotteryShopCtrl.messages[messageName] = messageInfo
end

LotteryShopCtrl.messages[MessageName.GACHA_SCHEDULE_CHANGED] = {
	"onGachaScheduleChanged",
	true
}

function LotteryShopCtrl:checkOpenExtra(info)
	return LotteryUtils.isOpen(Utils.isTable(info) and info.drawId or nil)
end

function LotteryShopCtrl:buildShopOpenInfo(info)
	local drawId = Utils.isTable(info) and tonumber(info.drawId) or nil
	local entryConfig = drawId and GachaEntryData[drawId] or nil

	if not Utils.isTable(entryConfig) then
		logger:error("抽奖商店入口配置不存在, drawId=%s", tostring(drawId))

		return nil
	end

	local shopId = tonumber(entryConfig.shopId)
	local specialShopTagId = tonumber(entryConfig.shopItemId)

	if not shopId or not specialShopTagId then
		logger:error("抽奖商店配置缺少 shopId 或 shopItemId, drawId=%s, shopId=%s, shopItemId=%s", tostring(drawId), tostring(entryConfig.shopId), tostring(entryConfig.shopItemId))

		return nil
	end

	local shopInfo = {}

	for key, value in pairs(info) do
		shopInfo[key] = value
	end

	shopInfo.shopTags = {
		shopId
	}
	shopInfo.shopTag = nil
	shopInfo.shopItemId = tonumber(info.commodityId)
	shopInfo.specialShopTagId = specialShopTagId
	shopInfo.hideSource = true

	return shopInfo
end

function LotteryShopCtrl:open(info, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
	local shopInfo = self:buildShopOpenInfo(info)

	if not shopInfo then
		if closeCb then
			closeCb()
		end

		return
	end

	LotteryShopCtrl.super.open(self, shopInfo, cb, closeCb, sceneParams, onSceneLoadedCb, forceNoBlack)
end

function LotteryShopCtrl:setLotteryShopContext(info)
	self.specialShopTagId = Utils.isTable(info) and tonumber(info.specialShopTagId) or nil
	self.drawId = Utils.isTable(info) and tonumber(info.drawId) or nil
	self.entryConfig = self.drawId and GachaEntryData[self.drawId] or nil
	self.model.lotteryShopInfo = self.entryConfig and {
		drawId = self.drawId,
		specialShopTagId = self.specialShopTagId
	} or nil
end

function LotteryShopCtrl:_rebuildShopContext(info)
	self:setLotteryShopContext(info)
	LotteryShopCtrl.super._rebuildShopContext(self, info)
end

function LotteryShopCtrl:onOpen(info)
	self._scheduleClosed = false

	local previousSpecialShopTagId = self.specialShopTagId
	local previousDrawId = self.drawId

	self:setLotteryShopContext(info)
	LotteryShopCtrl.super.onOpen(self, info)

	if previousSpecialShopTagId ~= self.specialShopTagId or previousDrawId ~= self.drawId then
		self:refreshVisibleShopList()
	end
end

function LotteryShopCtrl:getNavigationListenerName()
	return "LotteryShop"
end

function LotteryShopCtrl:addListener()
	LotteryShopCtrl.super.addListener(self)

	function self.view.listLottery.luaRenderItem(button, index, data)
		self:renderLotteryShopItem(button, index, data)
	end
end

function LotteryShopCtrl:partitionBuyShopListItems(shopTagType, shopItems)
	if tonumber(shopTagType) == self.specialShopTagId then
		return {}, shopItems
	end

	return shopItems, {}
end

function LotteryShopCtrl:onBuyShopListRefreshed(shopTagType, extensionItems, selectedExtensionIndex)
	local isLotteryList = tonumber(shopTagType) == self.specialShopTagId

	self.view.listLottery.gameObject:SetActiveEx(isLotteryList)
	self.view.listLottery:SetList(isLotteryList and extensionItems or {})

	if isLotteryList and selectedExtensionIndex ~= nil then
		self.view.listLottery:SelectItem(selectedExtensionIndex)
	end
end

function LotteryShopCtrl:refreshLotteryShopList()
	if self.view and self.view.listLottery then
		self.view.listLottery:RefreshList()
	end
end

function LotteryShopCtrl:onGachaScheduleChanged()
	if self:checkUIOpen() and not self:checkUIClosing() then
		if not LotteryUtils.isOpen(self.drawId) then
			self:closeExpiredShop()

			return
		end

		self:refreshLotteryShopList()
	end
end

function LotteryShopCtrl:closeExpiredShop()
	self._scheduleClosed = true

	local confirm = pg.global.ui.commonUseConfirm
	local confirmData = confirm and confirm.iData

	if confirmData and confirmData.shopBuyOwner == self then
		confirmData.confirmCb = nil

		confirm:close()
	end

	if self:checkUIOpen() and not self:checkUIClosing() then
		self:dismiss()
	end
end

function LotteryShopCtrl:checkBuyCommodityAvailable()
	if self._scheduleClosed or not self:checkUIOpen() or self:checkUIClosing() then
		return false
	end

	if not LotteryUtils.isOpen(self.drawId) then
		ClientUtils.showBubbleMessage(NoticeDef.GACHA_NOT_OPEN)
		self:closeExpiredShop()

		return false
	end

	return true
end

function LotteryShopCtrl:onBuyItemsCallback(data)
	LotteryShopCtrl.super.onBuyItemsCallback(self, data)
	self:refreshLotteryShopList()
end

function LotteryShopCtrl:onMoneyChanged(data)
	LotteryShopCtrl.super.onMoneyChanged(self, data)
	self:refreshLotteryShopList()
end

function LotteryShopCtrl:onHomelandWarehouseItemChanged(data)
	LotteryShopCtrl.super.onHomelandWarehouseItemChanged(self, data)
	self:refreshLotteryShopList()
end

function LotteryShopCtrl:onRefreshList()
	LotteryShopCtrl.super.onRefreshList(self)
	self:refreshLotteryShopList()
end

function LotteryShopCtrl:openBuyCommodityConfirm(shopItemId, buyCount, confirmCb)
	if not self:checkBuyCommodityAvailable() then
		return
	end

	local drawId = self.drawId
	local shopItemConfig = self.model:getShopItemConfig(shopItemId)

	if not Utils.isTable(shopItemConfig) then
		logger:error("抽奖商店购买确认商品配置不存在, shopItemId=%s", tostring(shopItemId))

		return
	end

	local costList = self.model:getBuyPriceInfo(shopItemId, buyCount)
	local firstCost = Utils.isTable(costList) and costList[1] or nil
	local costItemId = Utils.isTable(firstCost) and firstCost[1] or nil
	local costNum = Utils.isTable(firstCost) and (tonumber(firstCost[2]) or 0) or 0
	local costText = costItemId and LuaUIUtils.getItemShowText(costItemId) or ""
	local desc = pg.getFormatText(pg.getGameString("SHOP_BUY_SELF"), costText, costNum)
	local displayItemId = ClientCashShopUtils.getGenderConvertedItemId(shopItemConfig.itemId, ClientCashShopUtils.getPlayerGender()) or shopItemConfig.itemId
	local openData = {
		muteCheckEnough = true,
		hideSource = true,
		type = 1,
		title = self.model:getGameString("SHOP_BUY_READY"),
		tipTop = desc,
		data = {
			{
				displayItemId,
				(tonumber(shopItemConfig.itemNum) or 1) * buyCount,
				hideOwnNum = true,
				ownNum = 1
			}
		},
		shopBuyOwner = self,
		confirmCb = function()
			if self.drawId == drawId and self:checkBuyCommodityAvailable() then
				confirmCb()
			end
		end
	}

	if costItemId then
		openData.costId = costItemId
	else
		openData.hideCurrency = 1
	end

	pg.global.ui.commonUseConfirm:open(openData)
end

function LotteryShopCtrl:renderLotteryShopItem(button, index, data)
	local shopItemConfig = self.model:getShopItemConfig(data.id)

	if not Utils.isTable(shopItemConfig) then
		logger:error("抽奖商店商品配置不存在, shopItemId=%s", tostring(data.id))

		return
	end

	local itemId = LuaUIUtils.getConditionConvertedItemId(shopItemConfig.itemId)
	local itemConfig = self.model:getItemConfig(itemId)

	if not Utils.isTable(itemConfig) then
		logger:error("抽奖商店道具配置不存在, itemId=%s", tostring(itemId))

		return
	end

	local itemComs = self.view:getLotteryShopItemComs(button)

	ClientCashShopUtils.refreshItemName(itemComs.txtTitle, pg.getLocalizationText(itemConfig.itemName), shopItemConfig.itemNum)

	local _, _, limitText = self.shopBuyComponent:refreshItemLimitInfo(button, itemComs, shopItemConfig, data.id)

	ClientTextUtils.setText(itemComs.txtTips, limitText)

	local cost = self.model:getBuyPriceInfo(data.id, 1)
	local firstCost = Utils.isTable(cost) and cost[1] or nil

	if Utils.isTable(firstCost) then
		local costNum = firstCost[2] or 0

		itemComs.imgCost.url = LuaUIUtils.getIconByItemId(firstCost[1], LuaUIUtils.ITEM_ICON_TYPE.ICON_SMALL)

		local costColor = costNum <= self.model:getCostItemOwnCount(firstCost[1]) and "" or "<color=#F67574>"

		ClientTextUtils.setText(itemComs.txtBaseCost, costColor, LuaUIUtils.formatShortItemNum(costNum))
	else
		ClientTextUtils.setText(itemComs.txtBaseCost, 0)
	end

	local commodityBanner = ClientCashShopUtils.getCommodityBannerByGender(shopItemConfig)

	if not string.isNilOrEmpty(commodityBanner) then
		itemComs.iconUImage.url = commodityBanner
	else
		itemComs.iconUImage.url = LuaUIUtils.getIconByIconId(itemConfig.icon)
	end

	local isLocked = not self.model:isPropUnlock(data.id)
	local isSellOut = self.model:isPropSellOut(data.id)
	local state = 0

	if isLocked then
		state = 1
	elseif self.model:shouldDisplayCommodityAsOwned(shopItemConfig, isSellOut) then
		state = 3
	end

	button:TryChangePage("State", state)
	ClientTextUtils.setText(itemComs.ownedTextUSDFText, state == 3 and pg.getGameString("SHOP_ALREADYHAVE") or "")

	if isLocked then
		ClientTextUtils.setText(itemComs.textLocke, self.model:getPropUnlockDesc(shopItemConfig))
	else
		ClientTextUtils.setText(itemComs.textLocke, "")
	end

	function button.luaClick()
		if not self:checkBuyCommodityAvailable() then
			return
		end

		button.isSelected = true

		self.shopBuyComponent:onShowBuyShopItemDetail(data.id)
	end

	button.name = tostring(data.id)

	self:renderLotteryShopItemSpecial(button, index, data, itemComs, shopItemConfig, itemConfig)
end

function LotteryShopCtrl:renderLotteryShopItemSpecial(button, index, data, itemComs, shopItemConfig, itemConfig)
	local objectReference = button:GetComponent("ObjectReference")

	button:TryChangePage("Quality", itemConfig.quality or 0)

	local isGlass = ClientCashShopUtils.renderItemGlassLabel(objectReference:GetRefValue("labelGlassUWidget"), itemConfig)

	button:TryChangePage("labelGlass", isGlass and 1 or 0)

	local layoutBoxUWidget = objectReference:GetRefValue("layoutBoxUWidget")
	local discount1UWidget = objectReference:GetRefValue("discount1UWidget")
	local textDiscount = objectReference:GetRefValue("textDiscount")
	local discountCountdownUWidget = objectReference:GetRefValue("discountCountdownUWidget")
	local countDownUCountDown = objectReference:GetRefValue("countDownUCountDown")
	local textDiscountTime = objectReference:GetRefValue("textDiscountTime")

	ClientTextUtils.setText(textDiscountTime, pg.getGameString("LOTTERY_DISCOUNT_TIME"))

	local _, originalCost = self.model:getBuyPriceInfo(data.id, 1)
	local hasDiscount = originalCost ~= nil
	local discountText = hasDiscount and shopItemConfig.tagName and pg.getLocalizationText(shopItemConfig.tagName) or ""

	layoutBoxUWidget:SetActive(isGlass or hasDiscount)

	if NotNil(discount1UWidget) then
		discount1UWidget:SetActive(hasDiscount)
	end

	ClientTextUtils.setText(textDiscount, discountText)

	countDownUCountDown.luaFinished = nil

	countDownUCountDown:Stop()

	local _, closeTime = LotteryUtils.getScheduleTimes(self.drawId)
	local showCountDown = closeTime ~= nil and closeTime > Time.getSecond()

	discountCountdownUWidget:SetActive(showCountDown)
	countDownUCountDown:SetActive(showCountDown)

	if showCountDown then
		function countDownUCountDown.luaFinished()
			discountCountdownUWidget:SetActive(false)
			countDownUCountDown:SetActive(false)
		end

		LuaUIUtils.setCountDownTime(countDownUCountDown, closeTime, UIConst.TimeType.Short)
	end
end

return LotteryShopCtrl
