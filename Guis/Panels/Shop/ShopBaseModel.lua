-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Shop\\ShopBaseModel.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("ShopBaseModel")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local Const = require("Common.Const.Const")
local ShopConst = require("Common.Const.ShopConst")
local ShopCommodityData = require("Data.shop_commodity_data")
local ItemShopData = require("Data.item_shop_data")
local ShopTagData = require("Data.shop_tag_data")
local ShopClassifyData = require("Data.shop_classify_data")
local ItemData = require("Data.item_data")
local lume = require("Core.Common.lume")
local ItemQuality = require("Data.item_quality")
local SysConfigData = require("Data.sys_config_data")
local ItemConst = require("Common.Const.ItemConst")
local ClientConst = require("Const.ClientConst")
local TimeUtils = require("Common.Utils.TimeUtils")
local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local CommonSwitch = require("Common.CommonSwitch")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemShowTypeData = require("Data.item_type_show_data")
local GameStringConfig = require("Data.gamestring_config_data")
local AttributeConst = require("Common.Const.AttributeConst")
local ItemThirdPageData = require("Data.item_third_page_data")
local LimitData = require("Data.limit_data")
local LimitRevertData = require("Data.shop_commodity_limitId_revert_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local ShopCommonHelper = require("Utils.ShopCommonHelper")
local ClientUtils = require("Utils.ClientUtils")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local RogueUtils = require("Utils.RogueUtils")
local ShopBaseModel = Class.LightClass("ShopBaseModel", UIModel)
local REFRESH_LIST_STATUS = {
	DISABLED = 3,
	READY = 2,
	PENDING = 1,
	FAILED = 4
}

local function sortFunc(a, b)
	local itemConfigA, shopConfigA = ShopBaseModel:getItemConfigByShopItemId(a.id)
	local itemConfigB, shopConfigB = ShopBaseModel:getItemConfigByShopItemId(b.id)
	local isUnlcokA = ShopBaseModel:isPropUnlock(a.id)
	local isUnlcokB = ShopBaseModel:isPropUnlock(b.id)

	if isUnlcokA ~= isUnlcokB then
		return isUnlcokA
	else
		local isSellOutA = ShopBaseModel:isPropSellOut(a.id)
		local isSellOutB = ShopBaseModel:isPropSellOut(b.id)

		if isSellOutA ~= isSellOutB then
			return not isSellOutA
		else
			if a.isPersonal ~= b.isPersonal then
				return not a.isPersonal
			end

			if shopConfigA.sort ~= shopConfigB.sort then
				return shopConfigA.sort < shopConfigB.sort
			else
				return a.id < b.id
			end
		end
	end
end

function ShopBaseModel:getBuyShopProps(shopTag, locateShopItemId, paginationId)
	local items = {}
	local locateIndex = 0
	local personalSet = self._refreshShopPersonalIds and self._refreshShopPersonalIds[shopTag]

	paginationId = paginationId or -1

	for k, v in pairs(ShopCommodityData) do
		if v.tag == shopTag and (paginationId == -1 or v.paginationId == paginationId) and self:getShopItemDisplayInfo(k, v) then
			table.insert(items, {
				id = k,
				isPersonal = personalSet ~= nil and personalSet[k] == true
			})
		end
	end

	table.sort(items, sortFunc)

	if locateShopItemId ~= nil then
		for index, item in ipairs(items) do
			if item.id == locateShopItemId then
				locateIndex = index - 1

				break
			end
		end
	end

	return items, locateIndex
end

function ShopBaseModel:getShopItemDisplayInfo(id, config)
	if config.onSale ~= 1 or not self:isInRefreshList(config.tag, id) or not self:isInRogueGoodsList(id, config) or not self:isItemOnSale(config) or self:isPropHideByCondition(config) then
		return false
	end

	local serverPicked = config.tag == ShopConst.ShopTagId.Mystic and self._refreshShopState and self._refreshShopState[config.tag] == REFRESH_LIST_STATUS.READY

	if not serverPicked then
		local inDisplayTime, nextChange = ShopCommonHelper.isShopItemInDisplayTime(config)

		if not inDisplayTime then
			return false, nextChange
		end
	end

	return self:getShopItemSaleVisibility(config)
end

function ShopBaseModel:getVisibleShopTabs(shopTags)
	local pagesByTag, visibleTags, nextChange = {}, {}

	for _, tag in ipairs(shopTags) do
		pagesByTag[tag.id] = {}
	end

	for id, config in pairs(ShopCommodityData) do
		local pages = pagesByTag[config.tag]

		if pages then
			local visible, changeTime = self:getShopItemDisplayInfo(id, config)

			if visible then
				pages[-1] = true

				if config.paginationId then
					pages[config.paginationId] = true
				end
			end

			if changeTime and (not nextChange or changeTime < nextChange) then
				nextChange = changeTime
			end
		end
	end

	for _, tag in ipairs(shopTags) do
		if pagesByTag[tag.id][-1] then
			visibleTags[#visibleTags + 1] = tag
		end
	end

	return visibleTags, pagesByTag, nextChange
end

function ShopBaseModel:isConfigAvailableInArea(config, areaNo)
	return ShopCommonHelper.isConfigAvailableInArea(config, areaNo)
end

function ShopBaseModel:isItemOnSale(shopItemConfig)
	local areaNo = Utils.getServerArea()

	if not self:isConfigAvailableInArea(shopItemConfig, areaNo) then
		return false
	end

	local itemConfig = shopItemConfig and ItemData[shopItemConfig.itemId]

	return self:isConfigAvailableInArea(itemConfig, areaNo)
end

function ShopBaseModel:getSellShopProps(invenId)
	local items = {}
	local itemBag = ItemUtils.getTypedBag(pg.me, invenId) or {}

	for k, packSlot in itemBag:items() do
		local itemConfig = ItemData[packSlot.id]

		if itemConfig ~= nil and itemConfig.sellPrice ~= nil then
			table.insert(items, packSlot)
		end
	end

	local function sortFunc(a, b)
		return a.genID < b.genID
	end

	table.sort(items, sortFunc)

	return items
end

function ShopBaseModel:getThirdTabList(shopTag)
	if not self.shopTag2thirdTabList then
		self.shopTag2thirdTabList = {}
	end

	if not self.shopTag2thirdTabList[shopTag] then
		self.shopTag2thirdTabList[shopTag] = {}

		if ShopTagData[shopTag] and ShopTagData[shopTag].typePage then
			local thirdPageList = ShopTagData[shopTag].typePage
			local ret = self.shopTag2thirdTabList[shopTag]

			for _, id in ipairs(thirdPageList) do
				local curData = ItemThirdPageData[id]

				ret[#ret + 1] = {
					paginationId = id,
					nameHashId = curData.name
				}
			end

			table.sort(ret, function(a, b)
				local sortA = ItemThirdPageData[a.paginationId].displayPriority
				local sortB = ItemThirdPageData[b.paginationId].displayPriority

				return sortB < sortA
			end)
			table.insert(ret, 1, {
				paginationId = -1,
				nameHashId = GameStringConfig.ALL.desc
			})
		end
	end

	return self.shopTag2thirdTabList[shopTag]
end

function ShopBaseModel:getSellShopTags(param)
	local shopClassifyId = 0
	local temp = {}
	local classifyOrder = {}

	if param ~= nil and param.shopTags ~= nil and not Utils.isEmptyTable(param.shopTags) then
		shopClassifyId = param.shopTags[1]

		local shopTags = ShopClassifyData[shopClassifyId] and ShopClassifyData[shopClassifyId].classify or {}

		for i = 1, #shopTags do
			local tag = shopTags[i]

			if self:isShopTagOpen(tag) then
				classifyOrder[tag] = i

				table.insert(temp, {
					id = tag
				})
			end
		end
	elseif param ~= nil and param.shopTag ~= nil then
		if self:isShopTagOpen(param.shopTag) then
			table.insert(temp, {
				id = param.shopTag
			})
		end
	else
		for i, v in pairs(ShopTagData) do
			if self:isShopTagOpen(i) then
				table.insert(temp, {
					id = i
				})
			end
		end
	end

	local locateShopTag = param ~= nil and param.locateShopTag
	local locateShopItemId

	if param ~= nil then
		if param.shopTag ~= nil then
			locateShopTag = param.shopTag
		elseif param.shopItemId ~= nil then
			local shopItemConfig = self:getShopItemConfig(param.shopItemId)

			if shopItemConfig ~= nil and self:containsShopTag(temp, shopItemConfig.tag) then
				locateShopTag = shopItemConfig.tag
				locateShopItemId = param.shopItemId
			end
		elseif param.itemId ~= nil then
			local shopItems = ItemShopData[param.itemId]

			if shopItems ~= nil then
				for i = 1, #shopItems do
					local shopItemConfig = self:getShopItemConfig(shopItems[i])

					if shopItemConfig and self:containsShopTag(temp, shopItemConfig.tag) then
						locateShopItemId = shopItems[1]
						locateShopTag = shopItemConfig.tag

						break
					end
				end
			end
		end
	end

	table.sort(temp, function(a, b)
		local sortA = ShopTagData[a.id].sort or math.huge
		local sortB = ShopTagData[b.id].sort or math.huge

		if sortA ~= sortB then
			return sortA < sortB
		end

		return (classifyOrder[a.id] or a.id) < (classifyOrder[b.id] or b.id)
	end)

	if temp and #temp > 0 and not self:isLocateShopTagValid(temp, locateShopTag) then
		locateShopTag = temp[1].id

		if locateShopItemId ~= nil then
			locateShopItemId = nil
		end
	end

	return temp, locateShopTag, locateShopItemId, shopClassifyId
end

function ShopBaseModel:containsShopTag(shopTags, tag)
	for i = 1, #shopTags do
		if shopTags[i].id == tag then
			return true
		end
	end

	return false
end

function ShopBaseModel:isLocateShopTagValid(shopTags, locateShopTag)
	return self:containsShopTag(shopTags, locateShopTag)
end

function ShopBaseModel:getShopTagConfig(shopTagId)
	return ShopTagData[shopTagId]
end

function ShopBaseModel:isShopTagOpen(shopTagId)
	local shopTagConfig = ShopTagData[shopTagId]

	if shopTagConfig == nil then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("%d商品库配置不存在！", shopTagId)
		end

		return false
	end

	if self:isGmCloseShopTag(shopTagId) then
		return false
	end

	if shopTagId == HomeSeasonConfigData.SeasonShopType and not HomeSeasonUtils.isSeasonShopOpen(pg.me) then
		return false
	end

	local startTime, endTime = self:getShopTagLimitTime(shopTagConfig)

	if self:isShopTagTimeConfigInvalid(shopTagConfig, "startTime", "startTimeRefId", startTime) or self:isShopTagTimeConfigInvalid(shopTagConfig, "endTime", "endTimeRefId", endTime) then
		return false
	end

	local currentTime = Time.secondCache

	if startTime and currentTime < startTime then
		return false
	end

	if endTime and endTime <= currentTime then
		return false
	end

	return true
end

function ShopBaseModel:isShopTagTimeConfigInvalid(shopTagConfig, timeField, timeRefField, resolvedTime)
	local timeRefId = shopTagConfig[timeRefField]
	local hasTimeRef = timeRefId ~= nil and timeRefId ~= 0
	local hasDirectTime = shopTagConfig[timeField] ~= nil

	return (hasTimeRef or hasDirectTime) and resolvedTime == nil
end

function ShopBaseModel:getShopTagConfigTime(shopTagConfig, timeField, timeRefField)
	local timeRefId = shopTagConfig[timeRefField]

	if timeRefId and timeRefId ~= 0 then
		return Utils.getConfigTimeOfAreaByData(nil, timeRefId)
	end

	local timeData = shopTagConfig[timeField]

	if not Utils.isTable(timeData) then
		return nil
	end

	return Utils.getConfigTimeOfAreaByData(timeData)
end

function ShopBaseModel:getShopTagLimitTime(shopTagConfig)
	local startTime = self:getShopTagConfigTime(shopTagConfig, "startTime", "startTimeRefId")
	local endTime = self:getShopTagConfigTime(shopTagConfig, "endTime", "endTimeRefId")

	return startTime, endTime
end

function ShopBaseModel:isGmCloseShopTag(shopTagId)
	if CommonSwitch.SHOP_TAG and type(CommonSwitch.SHOP_TAG) == "table" then
		return CommonSwitch.SHOP_TAG[shopTagId] ~= nil
	end

	return false
end

function ShopBaseModel:isPropInLimitTime(itemShopConfig)
	local startTime, endTime = self:getShopItemLimitTime(itemShopConfig)

	if itemShopConfig.startTimeRefId and itemShopConfig.startTimeRefId ~= 0 and startTime == nil or itemShopConfig.endTimeRefId and itemShopConfig.endTimeRefId ~= 0 and endTime == nil then
		return false
	end

	if startTime ~= nil or endTime then
		local isIn = TimeUtils.isInRangeTimestamp(startTime, endTime)

		return isIn, startTime, endTime
	end

	return true
end

function ShopBaseModel:getShopItemLimitTime(shopItemConfig)
	local startTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.startTime, shopItemConfig.startTimeRefId)
	local endTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.endTime, shopItemConfig.endTimeRefId)

	return startTime, endTime
end

function ShopBaseModel:getShopItemSaleVisibility(config)
	local inDates, startTime, endTime = self:isPropInLimitTime(config)
	local now = Time.secondCache

	if not inDates then
		return false, startTime and now < startTime and startTime or nil
	end

	local nextChange = endTime and endTime + 1 or nil
	local openSec, closeSec = config.dailyOpenSec, config.dailyCloseSec

	if not openSec or not closeSec then
		return true, nextChange
	end

	local isOpen = TimeUtils.isInDailyOpenTime(openSec, closeSec)
	local day = Const.SECONDS_ONE_DAY

	if openSec >= 0 and openSec < day and closeSec >= 0 and closeSec <= day then
		local boundary = isOpen and math.min(closeSec + 1, day) or openSec
		local delay = (boundary - TimeUtils.getSecsFromDayBegOfLocalArea()) % day
		local dailyChange = now + (delay == 0 and day or delay)

		nextChange = math.min(nextChange or dailyChange, dailyChange)
	end

	return isOpen, nextChange
end

function ShopBaseModel:isShopItemInSpecialTime(shopItemConfig)
	local startTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.specialStartTime, shopItemConfig.specialStartTimeRefId)
	local endTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.specialEndTime, shopItemConfig.specialEndTimeRefId)

	if shopItemConfig.specialStartTimeRefId and shopItemConfig.specialStartTimeRefId ~= 0 and startTime == nil or shopItemConfig.specialEndTimeRefId and shopItemConfig.specialEndTimeRefId ~= 0 and endTime == nil then
		return false
	end

	return TimeUtils.isInRangeTimestamp(startTime, endTime)
end

function ShopBaseModel:isInRogueGoodsList(goodsId, itemShopConfig)
	if not itemShopConfig then
		return true
	end

	local rogueShopId = RogueUtils.getCurRogueShopId()

	if rogueShopId == nil then
		return true
	end

	local classifyTags = (ShopClassifyData[rogueShopId] or EMPTY_TABLE).classify

	if not classifyTags or not table.contains(classifyTags, itemShopConfig.tag) then
		return true
	end

	return pg.me.randomGoodsList ~= nil and table.contains(pg.me.randomGoodsList, goodsId)
end

function ShopBaseModel:getLimitPropLeftTime(itemShopConfig)
	local startTime, endTime = self:getShopItemLimitTime(itemShopConfig)

	if endTime ~= nil then
		local leftTime = endTime - Time.secondCache

		return math.max(leftTime, 0)
	end

	return 0
end

function ShopBaseModel:getItemConfig(itemId)
	return ItemData[itemId]
end

function ShopBaseModel:isNewSellProp(shopItemId)
	local shopItemConfig = ShopCommodityData[shopItemId]

	if shopItemConfig.new ~= 1 or not self:isPropUnlock(shopItemId) then
		return false
	end

	local flag = pg.global.prefsCacheUtils:getInt(string.format(ClientConst.PrefKey.ShopCheckNewPropTag, shopItemId), 0)

	return flag == 0
end

function ShopBaseModel:setCheckedNewProp(shopItemId)
	if not self:isNewSellProp(shopItemId) then
		return false
	end

	pg.global.prefsCacheUtils:setInt(string.format(ClientConst.PrefKey.ShopCheckNewPropTag, shopItemId), 1)

	return true
end

function ShopBaseModel:deleteCheckedNewProp(shopItemId)
	local shopItemConfig = ShopCommodityData[shopItemId]

	if shopItemConfig.new == nil or shopItemConfig.new ~= 1 then
		return
	end

	pg.global.prefsCacheUtils:deleteKey(string.format(ClientConst.PrefKey.ShopCheckNewPropTag, shopItemId))
end

function ShopBaseModel:getBuyLimit()
	return SysConfigData.SHOP_BUY_LIMIT
end

function ShopBaseModel:getBuyPriceInfo(shopItemId, buyCount)
	local shopItemConfig = self:getShopItemConfig(shopItemId)

	if shopItemConfig.specialCost ~= nil and self:isShopItemInSpecialTime(shopItemConfig) then
		local totalCost = Utils.deepCopyTable(shopItemConfig.specialCost)

		for i = 1, #totalCost do
			totalCost[i][2] = totalCost[i][2] * buyCount

			self:calcPriceOnRogue(totalCost[i])
		end

		return totalCost, shopItemConfig.cost
	end

	if shopItemConfig.cost == nil or #shopItemConfig.cost == 0 then
		return nil
	end

	local totalCost = Utils.deepCopyTable(shopItemConfig.cost)
	local hadBuyCount = pg.me.shopLevelCounts[shopItemId] or 0
	local totalCount = hadBuyCount + buyCount

	if shopItemConfig.levelCost == nil or #shopItemConfig.levelCost == 0 or totalCount < shopItemConfig.levelCost[1][1] then
		for j = 1, #totalCost do
			totalCost[j][2] = totalCost[j][2] * buyCount
		end
	else
		local lastPrice
		local totalPrice = {}

		for i = 1, #shopItemConfig.cost do
			table.insert(totalPrice, 0)
		end

		local levelCostCount = #shopItemConfig.levelCost

		for i = 1, levelCostCount do
			local levelCost = shopItemConfig.levelCost[i]
			local threshold = levelCost[1]

			if hadBuyCount < threshold then
				local curBuyCount = math.min(buyCount, threshold - hadBuyCount - 1)

				if lastPrice == nil then
					for j = 1, #shopItemConfig.cost do
						totalPrice[j] = totalPrice[j] + shopItemConfig.cost[j][2] * curBuyCount
					end
				else
					for j = 2, #lastPrice do
						totalPrice[j - 1] = totalPrice[j - 1] + lastPrice[j] * curBuyCount
					end
				end

				hadBuyCount = hadBuyCount + curBuyCount
				buyCount = buyCount - curBuyCount

				if buyCount == 0 then
					break
				end
			end

			lastPrice = levelCost

			if i == levelCostCount then
				for j = 2, #lastPrice do
					totalPrice[j - 1] = totalPrice[j - 1] + lastPrice[j] * buyCount
				end
			end
		end

		for i = 1, #totalCost do
			totalCost[i][2] = totalPrice[i]
		end
	end

	for i = 1, #totalCost do
		self:calcPriceOnRogue(totalCost[i])
	end

	return totalCost
end

function ShopBaseModel:calcPriceOnRogue(costArray)
	if not costArray or #costArray < 2 then
		return
	end

	if costArray[1] == ItemConst.ITEM_SPECIAL_ROGUE_COIN then
		local coinReduceP = pg.me.actorCombatAttribute:getAttribValue(AttributeConst.rogue_coin_cost_reduce_p)
		local coinReduceV = pg.me.actorCombatAttribute:getAttribValue(AttributeConst.rogue_coin_cost_reduce_v)

		costArray[2] = math.max(0, math.round(costArray[2] * (1 - coinReduceP) - coinReduceV))
	end
end

function ShopBaseModel:canBuyMaxCount(shopItemId)
	local low = 0
	local high = math.max(0, math.floor(math.min(self:getBuyLimit(), self:getLeftBuyPropCount(shopItemId))))

	while low < high do
		local count = math.floor((low + high + 1) / 2)

		if self:isCurrencyEnough(shopItemId, count) then
			low = count
		else
			high = count - 1
		end
	end

	return low
end

function ShopBaseModel:isRareItem(itemId)
	local itemConfig = ItemData[itemId]

	if itemConfig and lume.find(SysConfigData.ITEM_QUALITY_WARN, itemConfig.quality) ~= nil then
		return true
	end

	return false
end

function ShopBaseModel:getItemDisplayType(itemConfig)
	return ItemShowTypeData[itemConfig.displayType].type
end

function ShopBaseModel:getItemConfigByShopItemId(shopItemId)
	local shopItemConfig = self:getShopItemConfig(shopItemId)

	return ItemData[shopItemConfig.itemId], shopItemConfig
end

function ShopBaseModel:getShopItemConfig(shopItemId)
	return ShopCommodityData[shopItemId]
end

function ShopBaseModel:prepareShopRefreshList(shopTags)
	self._refreshShopIds = {}
	self._refreshShopPersonalIds = {}
	self._refreshShopState = {}

	if not shopTags then
		return
	end

	for i = 1, #shopTags do
		local tag = shopTags[i]
		local tagId = Utils.isTable(tag) and tag.id or tag

		if tagId then
			local tagCfg = ShopTagData[tagId]
			local refreshType = tagCfg and tagCfg.refreshType or 0
			local refreshLimit = tagCfg and tagCfg.refreshLimit or 0

			if refreshType > 0 and refreshLimit > 0 then
				self._refreshShopState[tagId] = REFRESH_LIST_STATUS.PENDING
			end
		end
	end
end

function ShopBaseModel:setShopRefreshList(tagId, cidList, personalIds)
	self._refreshShopIds = self._refreshShopIds or {}
	self._refreshShopPersonalIds = self._refreshShopPersonalIds or {}
	self._refreshShopState = self._refreshShopState or {}

	local set = {}

	if cidList then
		for i = 1, #cidList do
			set[cidList[i]] = true
		end
	end

	local personalSet = {}

	if personalIds then
		for i = 1, #personalIds do
			local cid = personalIds[i]

			if not set[cid] then
				personalSet[cid] = true
				set[cid] = true
			end
		end
	end

	self._refreshShopIds[tagId] = set
	self._refreshShopPersonalIds[tagId] = personalSet
	self._refreshShopState[tagId] = REFRESH_LIST_STATUS.READY
end

function ShopBaseModel:setShopRefreshDisabled(tagId)
	self._refreshShopIds = self._refreshShopIds or {}
	self._refreshShopPersonalIds = self._refreshShopPersonalIds or {}
	self._refreshShopState = self._refreshShopState or {}
	self._refreshShopIds[tagId] = nil
	self._refreshShopPersonalIds[tagId] = nil
	self._refreshShopState[tagId] = REFRESH_LIST_STATUS.DISABLED
end

function ShopBaseModel:setShopRefreshRequestFailed(tagId)
	self._refreshShopIds = self._refreshShopIds or {}
	self._refreshShopPersonalIds = self._refreshShopPersonalIds or {}
	self._refreshShopState = self._refreshShopState or {}
	self._refreshShopIds[tagId] = {}
	self._refreshShopPersonalIds[tagId] = {}
	self._refreshShopState[tagId] = REFRESH_LIST_STATUS.FAILED
end

function ShopBaseModel:clearShopRefreshList(tagId)
	if tagId then
		if self._refreshShopIds then
			self._refreshShopIds[tagId] = nil
		end

		if self._refreshShopPersonalIds then
			self._refreshShopPersonalIds[tagId] = nil
		end

		if self._refreshShopState then
			self._refreshShopState[tagId] = nil
		end
	else
		self._refreshShopIds = {}
		self._refreshShopPersonalIds = {}
		self._refreshShopState = {}
	end
end

function ShopBaseModel:isShopRefreshPending(tagId)
	return self._refreshShopState and self._refreshShopState[tagId] == REFRESH_LIST_STATUS.PENDING
end

function ShopBaseModel:isInRefreshList(tagId, shopItemId)
	local state = self._refreshShopState and self._refreshShopState[tagId]

	if state == nil then
		return true
	end

	if state == REFRESH_LIST_STATUS.DISABLED then
		return true
	end

	if state ~= REFRESH_LIST_STATUS.READY then
		return false
	end

	local set = self._refreshShopIds and self._refreshShopIds[tagId]

	if set == nil then
		return false
	end

	return set[shopItemId] == true
end

function ShopBaseModel:getShopItemLimitInfo(shopItemCfg, curShopItemId)
	local hasLimit, hadBuyCount, totalCount, limitType, limitId = ShopCommonHelper.getShopItemLimitInfo(shopItemCfg, curShopItemId, pg.me)

	if hasLimit then
		local title = LuaUIUtils.getLimitTitleString(limitType)
		local desc = limitId and self:getLimitIdDesc(limitId) or nil

		return true, title, hadBuyCount, totalCount, desc
	end

	return false
end

function ShopBaseModel:getLimitIdDesc(limitId)
	local limitCfg = LimitData[limitId]
	local shopItemIds = LimitRevertData[limitId]

	if not limitCfg or not shopItemIds or #shopItemIds == 0 then
		return nil
	end

	local limitText = LuaUIUtils.formatShopLimitText(LuaUIUtils.getLimitTitleString(limitCfg.type or 0), tostring(limitCfg.countLimit))
	local itemFormatText = pg.getGameString("SHOP_LIMIT_ID_ITEN_DESC")
	local lines = {}

	for _, shopItemId in ipairs(shopItemIds) do
		local shopItemCfg = self:getShopItemConfig(shopItemId)

		if shopItemCfg then
			local shopTagCfg = self:getShopTagConfig(shopItemCfg.tag)
			local itemCfg = self:getDisplayItemConfig(shopItemCfg)

			if shopTagCfg and itemCfg then
				lines[#lines + 1] = {
					shopSort = shopTagCfg.sort or math.huge,
					itemSort = shopItemCfg.sort or math.huge,
					text = pg.getFormatText(itemFormatText, pg.getLocalizationText(shopTagCfg.name), pg.getLocalizationText(itemCfg.itemName))
				}
			end
		end
	end

	if #lines == 0 then
		return nil
	end

	table.sort(lines, function(a, b)
		if a.shopSort ~= b.shopSort then
			return a.shopSort < b.shopSort
		elseif a.itemSort ~= b.itemSort then
			return a.itemSort < b.itemSort
		else
			return a.shopItemId < b.shopItemId
		end
	end)

	local lineTexts = {}

	for i = 1, #lines do
		lineTexts[i] = lines[i].text
	end

	return pg.getFormatText(pg.getGameString("SHOP_LIMIT_ID_DESC"), limitText, table.concat(lineTexts, "\n"))
end

function ShopBaseModel:getDisplayItemConfig(shopItemCfg)
	local itemId = LuaUIUtils.getConditionConvertedItemId(shopItemCfg.itemId)

	return self:getItemConfig(itemId)
end

function ShopBaseModel:getItemQualityInfoConfig()
	local items = {}

	for k, v in pairs(ItemQuality) do
		table.insert(items, {
			selected = false,
			id = k,
			name = v.name
		})
	end

	local function sortFunc(a, b)
		return a.id < b.id
	end

	table.sort(items, sortFunc)

	return items
end

function ShopBaseModel:isPropUnlock(shopItemId)
	local shopItemConfig = self:getShopItemConfig(shopItemId)

	if shopItemConfig.condition ~= nil and shopItemConfig.condition ~= 0 then
		return pg.me.triggerMap:isCompleteOrMeetCondition(shopItemConfig.condition)
	end

	return true
end

function ShopBaseModel:isPropHideByCondition(shopItemConfig)
	return ShopCommonHelper.isShopItemHiddenByCondition(shopItemConfig, pg.me)
end

function ShopBaseModel:getPropUnlockDesc(shopItemConfig, overrideDescMap, overrideHandler)
	if shopItemConfig.condition ~= nil and shopItemConfig.condition ~= 0 then
		if shopItemConfig.showConditionNum == 1 then
			local numDesc = LuaUIUtils.getConditionTriggerNumDesc(shopItemConfig.condition)

			if numDesc ~= "" then
				return numDesc
			end
		end

		return LuaUIUtils.getConditionUnlockDesc(shopItemConfig.condition, overrideDescMap, overrideHandler)
	end

	return false
end

function ShopBaseModel:getLeftBuyPropCount(shopItemId)
	local buyCountLimit = self:getBuyLimit()
	local shopItemConfig = self:getShopItemConfig(shopItemId)
	local hasLimit, _, limitHadBuyCount, limitTotalCount = self:getShopItemLimitInfo(shopItemConfig, shopItemId)

	if hasLimit then
		return limitTotalCount - limitHadBuyCount
	end

	return buyCountLimit
end

function ShopBaseModel:isPropSellOut(shopItemId)
	local shopItemConfig = self:getShopItemConfig(shopItemId)

	return ShopCommonHelper.isShopItemSoldOut(shopItemConfig, shopItemId, pg.me)
end

function ShopBaseModel:isPropLimitNum(shopItemId)
	local shopItemConfig = self:getShopItemConfig(shopItemId)
	local hasLimit = self:getShopItemLimitInfo(shopItemConfig, shopItemId)

	return hasLimit
end

function ShopBaseModel:isPropInsufficient(shopItemId, buyCount)
	local ret, leftCount = self:isPropSellOut(shopItemId)

	if not ret and leftCount < buyCount then
		return true
	end

	return false
end

function ShopBaseModel:getCostItemOwnCount(itemId, skipConditionConvert)
	itemId = LuaUIUtils.getDisplayItemId(itemId, skipConditionConvert)

	local ownCount = pg.me:getItemCountById(itemId)
	local itemCfg = ItemData[itemId]

	if itemCfg and itemCfg.isHomeItem == 1 and pg.me:isInSelfHomeland() then
		ownCount = ownCount + ClientUtils.getHomelandItemCountById(itemId)
	end

	return ownCount
end

function ShopBaseModel:getResolvedCostIdNums(cost)
	local costIdNums = {}

	for _, entry in ipairs(cost or {}) do
		local itemId = LuaUIUtils.getConditionConvertedItemId(entry[1])

		costIdNums[itemId] = (costIdNums[itemId] or 0) + entry[2]
	end

	return costIdNums
end

function ShopBaseModel:getAdjustedCostIdNums(cost)
	local costIdNums = self:getResolvedCostIdNums(cost)
	local _, adjustedCostIdNums = ItemUtils.adjustCostIdNumsWithBoundCashFallback(pg.me, costIdNums)

	return adjustedCostIdNums
end

function ShopBaseModel:isCurrencyEnough(shopItemId, buyCount)
	local cost = self:getBuyPriceInfo(shopItemId, buyCount)
	local adjustedCostIdNums = self:getAdjustedCostIdNums(cost)
	local hasCost = false

	for _, count in pairs(adjustedCostIdNums) do
		if count > 0 then
			hasCost = true
		end
	end

	if not hasCost then
		return true
	end

	local notEnoughItems = {}
	local isEnough = true
	local hasLockedItem = false

	for costItem, costCount in pairs(adjustedCostIdNums) do
		local hadCount = self:getCostItemOwnCount(costItem, true)

		if costCount > 0 and hadCount < costCount then
			isEnough = false

			table.insert(notEnoughItems, costItem)

			if ClientUtils.isItemLockedForConsume(costItem, costCount, hadCount) then
				hasLockedItem = true
			end
		end
	end

	return isEnough, notEnoughItems, hasLockedItem
end

function ShopBaseModel:getBoundCashExchangeNum(shopItemId, buyCount)
	local cost = self:getBuyPriceInfo(shopItemId, buyCount)

	if cost == nil then
		return nil
	end

	local costIdNums = self:getResolvedCostIdNums(cost)
	local needCoinBound = costIdNums[ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND] or 0

	if needCoinBound <= 0 then
		return nil
	end

	local ownCoinBound = pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_COIN_BOUND)

	if ownCoinBound < 0 or needCoinBound <= ownCoinBound then
		return nil
	end

	local deficit = needCoinBound - ownCoinBound
	local ownCashBound = pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND)

	if ownCashBound < deficit + (costIdNums[ItemConst.ITEM_SPECIAL_MONEY_CASH_BOUND] or 0) then
		return nil
	end

	return deficit
end

function ShopBaseModel:isPropLocked(itemData)
	return itemData:hasStatus(ItemConst.ITEM_STATUS_LOCKED)
end

function ShopBaseModel:getSellPrice(itemId, count)
	local itemConfig = self:getItemConfig(itemId)

	if itemConfig ~= nil and itemConfig.sellPrice ~= nil then
		return itemConfig.sellPrice[2] * count, itemConfig.sellPrice[1]
	end

	return 0, 0
end

function ShopBaseModel:buyCommodity(shopClassifyId, commodityId, num)
	pg.me:buyCommodity(shopClassifyId, commodityId, num)
end

function ShopBaseModel:sellItemByGenId(inveId, items, costItem, totalPrice)
	pg.me:sellItemByGenId(inveId, items, costItem, totalPrice)
end

function ShopBaseModel:getGameString(key)
	local str = GameStringConfig[key]

	if str ~= nil then
		return pg.getLocalizationText(str.desc)
	elseif LoggerManager.checkLogger(LoggerConst.ERROR) then
		logger:error("GameString获取不到！", key)
	end
end

function ShopBaseModel:isCurRogueShopClassifyId(classifyId)
	return RogueUtils.isCurRogueShopClassifyId(classifyId)
end

return ShopBaseModel
