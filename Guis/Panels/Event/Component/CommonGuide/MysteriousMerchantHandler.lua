-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\CommonGuide\\MysteriousMerchantHandler.lua

local Class = require("Core.Framework.Class")
local GuideHandlerBase = require("Guis.Panels.Event.Component.CommonGuide.GuideHandlerBase")
local EventCommonGuideData = require("Data.event_common_guide_data")
local NoticeDef = require("Common.NoticeDef")
local ShopConst = require("Common.Const.ShopConst")
local RedDotConst = require("Const.RedDotConst")
local Utils = require("Common.Utils.Utils")
local ItemData = require("Data.item_data")
local ShopCommodityData = require("Data.shop_commodity_data")
local ShopClassifyData = require("Data.shop_classify_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ShopCommonHelper = require("Utils.ShopCommonHelper")
local ShopBaseModel = require("Guis.Panels.Shop.ShopBaseModel")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local ActivityConst = require("Common.Const.ActivityConst")
local logger = LoggerManager.getLogger("EventCommonGuideComponent")
local MysteriousMerchantHandler = Class.LightClass("MysteriousMerchantHandler", GuideHandlerBase)

function MysteriousMerchantHandler:getOwnedRefKeys()
	return {
		"secretStoreUContainer"
	}
end

function MysteriousMerchantHandler:getOwnedContainers()
	return {
		"secretStoreUContainer"
	}
end

function MysteriousMerchantHandler:ctor(comp)
	GuideHandlerBase.ctor(self, comp)

	self._merchantRequestToken = 0
	self._secondShopItems = {}
	self._shopQueryModel = ShopBaseModel.new()
end

function MysteriousMerchantHandler:onFindObjects(objectReference)
	self.secretStoreUContainer = objectReference:GetRefValue("secretStoreUContainer")
	self.comp.secretStoreUContainer = self.secretStoreUContainer
end

function MysteriousMerchantHandler:onRefresh()
	self.comp.listRewardUList.luaRenderItem = LuaUIUtils.renderRewards

	self:_setRandomMerchantItems({})
	self:_bindMysteriousMerchantRedDot()

	self._merchantRequestToken = self._merchantRequestToken + 1
	self._secondShopItems = self:_getSecondShopItems()

	local requestToken = self._merchantRequestToken
	local currentEventId = self.comp.eventId
	local currentSerial = self.comp.prepareEnterSerial

	self:_requestMysteriousMerchantList(requestToken, currentEventId, currentSerial)

	if not self.secretStoreUContainer then
		return
	end

	self.secretStoreUContainer:SetActive(true)

	if self.secretStoreUContainer:CheckURLLoaded() then
		self:_refreshSecretStore(requestToken, currentEventId, currentSerial)
	else
		self.secretStoreUContainer:LoadDefaultUrlManually(function()
			self:_refreshSecretStore(requestToken, currentEventId, currentSerial)
		end)
	end
end

function MysteriousMerchantHandler:_bindMysteriousMerchantRedDot()
	local button = self.comp.btnGotoUButton

	if not button then
		return
	end

	local eventId = self.comp.eventId
	local treePath = string.format(RedDotConst.RedDotPath.EVENT_MYSTERIOUS_MERCHANT_GOTO, eventId)

	button:ClearRedDot()
	pg.global.setPreViewRedDot(treePath, button, function()
		return ClientActivityUtils.getMysteriousMerchantRedDotStyle(eventId)
	end)
end

function MysteriousMerchantHandler:onActivityDayUpdated()
	ClientActivityUtils.refreshMysteriousMerchantRedDots(self.comp.eventId)
end

function MysteriousMerchantHandler:_isRequestContextValid(requestToken, currentEventId, currentSerial)
	return requestToken == self._merchantRequestToken and not self.comp.isDestroyed and self.comp.prepareEnterSerial == currentSerial and self.comp.eventId == currentEventId and self.comp.eventType == ActivityConst.EventType.MysteriousMerchant
end

function MysteriousMerchantHandler:_getSecondShopTagId()
	for _, classifyData in pairs(ShopClassifyData) do
		local shopTags = classifyData.classify

		if Utils.isTable(shopTags) and shopTags[1] == ShopConst.ShopTagId.Mystic and shopTags[2] then
			return shopTags[2]
		end
	end

	return nil
end

function MysteriousMerchantHandler:_getSecondShopItems()
	local secondShopTagId = self:_getSecondShopTagId()

	if not secondShopTagId or not self._shopQueryModel:isShopTagOpen(secondShopTagId) then
		return {}
	end

	local shopItems = self._shopQueryModel:getBuyShopProps(secondShopTagId)
	local items = {}

	for _, shopItem in ipairs(shopItems) do
		local shopItemCfg = ShopCommodityData[shopItem.id]

		if shopItemCfg and shopItemCfg.itemId then
			items[#items + 1] = {
				tIndex = 0,
				type = 0,
				id = shopItemCfg.itemId,
				num = shopItemCfg.itemNum or 1
			}
		end
	end

	return items
end

function MysteriousMerchantHandler:_refreshSecretStore(requestToken, currentEventId, currentSerial)
	if not self:_isRequestContextValid(requestToken, currentEventId, currentSerial) then
		return
	end

	local content = self.secretStoreUContainer.content
	local objectReference = content and content:GetComponent("ObjectReference")

	if not objectReference then
		return
	end

	self.txtTitle = objectReference:GetRefValue("txtTitle")
	self.listUList = objectReference:GetRefValue("listUList")
	self.tipsUWidget = objectReference:GetRefValue("tipsUWidget")

	if self.txtTitle then
		ClientTextUtils.setText(self.txtTitle, pg.getGameString("GUIDE_SHOP_TITLE"))
	end

	if self.tipsUWidget then
		self.tipsUWidget:SetActive(#self._secondShopItems > 0)
	end

	if not self.listUList then
		return
	end

	self.listUList.luaRenderItem = LuaUIUtils.renderRewards

	self.listUList:SetList(self._secondShopItems)
end

function MysteriousMerchantHandler:_requestMysteriousMerchantList(requestToken, currentEventId, currentSerial)
	if not pg.me then
		return
	end

	pg.me:serverMsg("RPC_CS_GetShopRefreshList", ShopConst.ShopTagId.Mystic, function(err, globalIds, personalIds)
		if not self:_isRequestContextValid(requestToken, currentEventId, currentSerial) then
			if LoggerManager.checkLogger(LoggerConst.INFO) then
				logger:info("RPC_CS_GetShopRefreshList response dropped: token=%s current=%s isDestroyed=%s serial=%s/%s eventId=%s/%s", tostring(requestToken), tostring(self._merchantRequestToken), tostring(self.comp.isDestroyed), tostring(currentSerial), tostring(self.comp.prepareEnterSerial), tostring(currentEventId), tostring(self.comp.eventId))
			end

			return
		end

		if err == NoticeDef.SHOP_BACKOP_PULL_CIDS then
			self:_setRandomMerchantItems({})

			return
		end

		self:_renderMysteriousMerchantList(err, self:_mergeShopIds(globalIds, personalIds), false)
	end)
end

function MysteriousMerchantHandler:_mergeShopIds(globalIds, personalIds)
	local idList = {}

	if globalIds then
		for i = 1, #globalIds do
			idList[#idList + 1] = globalIds[i]
		end
	end

	if personalIds then
		for i = 1, #personalIds do
			idList[#idList + 1] = personalIds[i]
		end
	end

	return idList
end

function MysteriousMerchantHandler:_renderMysteriousMerchantList(err, idList, isAsync)
	if err == NoticeDef.SUCCESS then
		if #idList == 0 and not isAsync then
			if LoggerManager.checkLogger(LoggerConst.INFO) then
				logger:info("RPC_CS_GetShopRefreshList returned empty list, waiting for async notification")
			end

			return
		end

		local items = {}
		local areaNo = Utils.getServerArea()

		if Utils.isTable(idList) then
			for _, shopItemId in ipairs(idList) do
				local shopItemCfg = ShopCommodityData[shopItemId]
				local itemCfg = shopItemCfg and ItemData[shopItemCfg.itemId]

				if shopItemCfg and shopItemCfg.itemId and ShopCommonHelper.isConfigAvailableInArea(shopItemCfg, areaNo) and ShopCommonHelper.isConfigAvailableInArea(itemCfg, areaNo) then
					items[#items + 1] = {
						tIndex = 0,
						type = 0,
						id = shopItemCfg.itemId,
						num = shopItemCfg.itemNum or 1
					}
				end
			end
		end

		self:_setRandomMerchantItems(items)
	else
		self:_setRandomMerchantItems({})

		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("_renderMysteriousMerchantList fail err=%s", err)
		end
	end
end

function MysteriousMerchantHandler:_setRandomMerchantItems(items)
	local listRewardUList = self.comp.listRewardUList

	if not listRewardUList then
		return
	end

	local hasItems = #items > 0
	local commonGuideData = EventCommonGuideData[self.comp.commonGuideId]
	local rewardId = commonGuideData and commonGuideData.showRewardId

	if commonGuideData and self.comp.commonGuideType == ActivityConst.CommonGuideType.WaterAreaPreview then
		rewardId = commonGuideData.preRewardId
	end

	local showReward = hasItems or rewardId ~= nil

	self.comp.rewardContentUWidget:SetActive(showReward)
	listRewardUList:SetActive(showReward)

	if hasItems then
		listRewardUList.luaRenderItem = LuaUIUtils.renderRewards

		listRewardUList:SetList(items)
	elseif rewardId then
		LuaUIUtils.setRewardListByDropId(listRewardUList, rewardId)
	else
		listRewardUList:SetList({})
	end
end

function MysteriousMerchantHandler:onMysteriousMerchantRefresh(err, globalIds, personalIds)
	if self.comp.isDestroyed or self.comp.eventType ~= ActivityConst.EventType.MysteriousMerchant then
		return
	end

	local idList = self:_mergeShopIds(globalIds, personalIds)

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		local itemCount = Utils.isTable(idList) and #idList or 0

		logger:info("@EventCommonGuideComponent RPC_SC_NtfShopCidList refresh eventId=%s err=%s itemCount=%s", tostring(self.comp.eventId), tostring(err), tostring(itemCount))
	end

	self:_renderMysteriousMerchantList(err, idList, true)
end

function MysteriousMerchantHandler:onExit()
	self._merchantRequestToken = self._merchantRequestToken + 1
	self._secondShopItems = {}

	if self.secretStoreUContainer then
		self.secretStoreUContainer:SetActive(false)
	end

	if self.comp.btnGotoUButton then
		self.comp.btnGotoUButton:ClearRedDot()
	end
end

function MysteriousMerchantHandler:onDestroy()
	self._merchantRequestToken = self._merchantRequestToken + 1
end

return MysteriousMerchantHandler
