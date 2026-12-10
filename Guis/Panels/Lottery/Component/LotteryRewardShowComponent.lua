-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Lottery\\Component\\LotteryRewardShowComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local LotteryUtils = require("Utils.LotteryUtils")
local Utils = require("Common.Utils.Utils")
local ItemData = require("Data.item_data")
local ItemShowTypeData = require("Data.item_type_show_data")
local LotteryRewardShowComponent = Class.LightClass("LotteryRewardShowComponent", UIComponent)

function LotteryRewardShowComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.listLeftUList = objectReference:GetRefValue("listLeftUList")
	self.listRightUList = objectReference:GetRefValue("listRightUList")
	self.btnReward = objectReference:GetRefValue("btnReward")
	self.txtBtnReward = objectReference:GetRefValue("txtBtnReward")
	self.btnGotoGacha = objectReference:GetRefValue("btnGotoGacha")
	self.btnMakeupUButton = objectReference:GetRefValue("btnMakeupUButton")
	self.txtTitle = objectReference:GetRefValue("txtTitle")
	self.txtBtnGotoGacha = objectReference:GetRefValue("txtBtnGotoGacha")
	self.txtFrom = objectReference:GetRefValue("txtFrom")
	self.listUList = objectReference:GetRefValue("listUList")
end

function LotteryRewardShowComponent:registerObjects()
	function self.listLeftUList.luaRenderItem(button, index, data)
		self:renderLeftItem(button, index, data)
	end

	function self.listLeftUList.luaClick(button, data)
		self:selectItem(data)
	end

	function self.listRightUList.luaRenderItem(button, index, data)
		LuaUIUtils.renderRewardItem(button, data)
	end

	function self.listUList.luaRenderItem(button, index, data)
		self:renderSourceItem(button, index, data)
	end

	function self.btnReward.luaClick()
		self:openOtherReward()
	end

	function self.btnGotoGacha.luaClick()
		self:gotoSelectedItemSource()
	end

	function self.btnMakeupUButton.luaClick()
		self:toggleLotteryMakeup()
	end
end

function LotteryRewardShowComponent:initView()
	ClientTextUtils.setText(self.txtBtnReward, pg.getGameString("LOTTERY_OTHER_REWARD"))
	ClientTextUtils.setText(self.txtTitle, pg.getGameString("LOTTERY_HAS_REWARD"))
	self.rootUComponent:TryChangePage("State", 1)
	ClientTextUtils.setText(self.txtFrom, pg.getFormatText(pg.getGameString("LOTTERY_FROM"), ""))
	self.listLeftUList:SetList({})
	self.listRightUList:SetList({})
	self.listUList:SetList({})
	self.btnMakeupUButton:SetSelected(false)
	self.btnMakeupUButton:TryChangePage("showType", 0)
end

function LotteryRewardShowComponent:setInfo(info)
	self._info = Utils.isTable(info) and info or {}
	self._itemList = Utils.isTable(self._info.itemList) and self._info.itemList or {}
	self._drawId = tonumber(self._info.drawId)
	self._lotteryMakeupId = tonumber(self._info.makeupId)
	self._useLotteryMakeup = false

	self.btnMakeupUButton:SetActive(self._lotteryMakeupId ~= nil)
	self.btnMakeupUButton:SetSelected(false)
	self.btnMakeupUButton:TryChangePage("showType", 0)

	self._selectedItemKeys = {}
	self._selectedItemOrder = {}
	self._focusedItem = nil

	self:refreshItemMap()

	local firstItem = self._itemList[1]

	if firstItem and firstItem.rewardShowKey then
		self._focusedItem = firstItem
		self._selectedItemKeys[firstItem.rewardShowKey] = true
		self._selectedItemOrder[1] = firstItem.rewardShowKey
	end

	self.listLeftUList:SetList(self._itemList)
	self:refreshContentList()
	self:refreshAppearancePreview()
end

function LotteryRewardShowComponent:refreshSchedule(drawId)
	if not Utils.isTable(self._info) or tonumber(drawId) ~= self._drawId then
		return
	end

	local _, closeTime = LotteryUtils.getScheduleTimes(drawId)

	self._info.closeTime = closeTime

	self.listLeftUList:RefreshList()
end

function LotteryRewardShowComponent:refreshItemMap()
	self._itemByKey = {}
	self._wearPartsByKey = {}

	for _, itemData in ipairs(self._itemList) do
		if itemData.rewardShowKey then
			self._itemByKey[itemData.rewardShowKey] = itemData
			self._wearPartsByKey[itemData.rewardShowKey] = self.model:getRewardShowWearParts(itemData)
		end
	end
end

function LotteryRewardShowComponent:updateItemSelection(rewardShowKey)
	local selecting = not self._selectedItemKeys[rewardShowKey]
	local newParts = selecting and self._wearPartsByKey[rewardShowKey]

	for index = #self._selectedItemOrder, 1, -1 do
		local selectedKey = self._selectedItemOrder[index]
		local selectedItem = self._itemByKey[selectedKey]
		local remove = selectedKey == rewardShowKey or tonumber(selectedItem.showType) == 4

		if newParts then
			for part in pairs(self._wearPartsByKey[selectedKey]) do
				if newParts[part] then
					remove = true

					break
				end
			end
		end

		if remove then
			self._selectedItemKeys[selectedKey] = nil

			table.remove(self._selectedItemOrder, index)
		end
	end

	if selecting then
		self._selectedItemKeys[rewardShowKey] = true
		self._selectedItemOrder[#self._selectedItemOrder + 1] = rewardShowKey
	end
end

function LotteryRewardShowComponent:renderLeftItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")

	if not objectReference then
		return
	end

	local txtTitle = objectReference:GetRefValue("txtTitle")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local imgCost = objectReference:GetRefValue("imgCost")
	local txtBaseCost = objectReference:GetRefValue("txtBaseCost")
	local txtHas = objectReference:GetRefValue("txtHas")
	local txtDiscountCost = objectReference:GetRefValue("txtDiscountCost")
	local discountUWidget = objectReference:GetRefValue("discountUWidget")
	local txtDiscount = objectReference:GetRefValue("txtDiscount")
	local newUWidget = objectReference:GetRefValue("newUWidget")
	local pullUWidget = objectReference:GetRefValue("pullUWidget")
	local itemConfig = ItemData[data.itemId]

	ClientCashShopUtils.renderItemGlassLabel(objectReference:GetRefValue("labelGlassUWidget"), itemConfig)

	local isCommodity = data.rewardShowType == "commodity"
	local showDiscount = isCommodity and tonumber(data.onlyExchange) == 1

	ClientTextUtils.setText(txtTitle, data.name and pg.getLocalizationText(data.name) or LuaUIUtils.getNameByItemId(data.itemId))

	if iconUImage then
		local commodityBanner = isCommodity and ClientCashShopUtils.getCommodityBannerByGender(data) or nil

		if not string.isNilOrEmpty(commodityBanner) then
			iconUImage.url = commodityBanner
		else
			iconUImage.url = itemConfig and LuaUIUtils.getIconByIconId(itemConfig.icon) or ""
		end
	end

	if imgCost then
		imgCost:SetActive(false)
	end

	if txtBaseCost then
		txtBaseCost:SetActive(isCommodity)

		local itemShowType = itemConfig and ItemShowTypeData[itemConfig.displayType] or nil

		ClientTextUtils.setText(txtBaseCost, isCommodity and itemShowType and pg.getLocalizationText(itemShowType.type) or "")
	end

	if txtHas then
		ClientTextUtils.setText(txtHas, pg.getGameString("SHOP_ALREADYHAVE"))
	end

	if txtDiscountCost then
		txtDiscountCost:SetActive(false)
	end

	if discountUWidget then
		discountUWidget:SetActive(showDiscount)
	end

	if txtDiscount then
		ClientTextUtils.setText(txtDiscount, showDiscount and pg.getGameString("LOTTERY_SHOP_OLNY") or "")
	end

	if newUWidget then
		newUWidget:SetActive(false)
	end

	if pullUWidget then
		pullUWidget:SetActive(false)
	end

	button:TryChangePage("State", data.owned and 1 or 0)
	button:TryChangePage("Quality", itemConfig and itemConfig.quality or 0)
	button:SetSelected(self._selectedItemKeys[data.rewardShowKey] == true)
end

function LotteryRewardShowComponent:selectItem(data)
	if not Utils.isTable(data) or not data.rewardShowKey then
		return
	end

	self._focusedItem = data

	self:updateItemSelection(data.rewardShowKey)
	self.listLeftUList:RefreshList()
	self:refreshContentList()
	self:refreshAppearancePreview()
end

function LotteryRewardShowComponent:refreshContentList()
	local isSuit = Utils.isTable(self._focusedItem) and tonumber(self._focusedItem.isSuit) == 1

	self.rootUComponent:TryChangePage("IsSuit", isSuit and 1 or 0)

	local contentList = self.model:getRewardShowContentList(self._focusedItem)

	self.listRightUList:SetList(contentList)
	self:refreshSourceInfo()
end

function LotteryRewardShowComponent:refreshSourceInfo()
	local sourceInfo = Utils.isTable(self._focusedItem) and self._focusedItem.sourceInfo or nil
	local onlyShop = Utils.isTable(sourceInfo) and sourceInfo.onlyShop == true

	ClientTextUtils.setText(self.txtBtnGotoGacha, pg.getGameString(onlyShop and "LOTTERY_GO_SHOP" or "LOTTERY_GO_GACHA"))

	local sourceItems = {}

	if Utils.isTable(sourceInfo) then
		if sourceInfo.fromShop then
			sourceItems[#sourceItems + 1] = {
				name = pg.getGameString("LOTTERY_FROM_SHOP")
			}
		end

		if sourceInfo.fromGacha then
			sourceItems[#sourceItems + 1] = {
				name = pg.getGameString("LOTTERY_FROM_GACHA")
			}
		end

		if sourceInfo.fromTimes then
			sourceItems[#sourceItems + 1] = {
				name = pg.getGameString("LOTTERY_FROM_EXCHANGE")
			}
		end
	end

	self.listUList:SetList(sourceItems)
end

function LotteryRewardShowComponent:renderSourceItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtName = objectReference:GetRefValue("txtName")

	ClientTextUtils.setText(txtName, data.name)
end

function LotteryRewardShowComponent:gotoSelectedItemSource()
	local sourceInfo = Utils.isTable(self._focusedItem) and self._focusedItem.sourceInfo or nil

	if Utils.isTable(sourceInfo) and sourceInfo.onlyShop then
		self.ctrl:openLotteryShop(sourceInfo.shopCommodityId)
	else
		self.ctrl:gotoGacha()
	end
end

function LotteryRewardShowComponent:getSelectedItemList()
	local selectedItems = {}

	for _, rewardShowKey in ipairs(self._selectedItemOrder or {}) do
		local itemData = self._itemByKey and self._itemByKey[rewardShowKey] or nil

		if itemData then
			selectedItems[#selectedItems + 1] = itemData
		end
	end

	return selectedItems
end

function LotteryRewardShowComponent:refreshAppearancePreview()
	if not self.ctrl or not self.ctrl.updateRewardShowPreview then
		return
	end

	local previewData = self.model:getRewardShowPreviewData(self:getSelectedItemList(), self._focusedItem)

	if self._useLotteryMakeup and self._lotteryMakeupId then
		local hasMakeup = false

		for _, makeupId in ipairs(previewData.makeupIds) do
			if tonumber(makeupId) == self._lotteryMakeupId then
				hasMakeup = true

				break
			end
		end

		if not hasMakeup then
			previewData.makeupIds[#previewData.makeupIds + 1] = self._lotteryMakeupId
		end
	end

	self.ctrl:updateRewardShowPreview(previewData)
end

function LotteryRewardShowComponent:toggleLotteryMakeup()
	if not self._lotteryMakeupId then
		return
	end

	self._useLotteryMakeup = not self._useLotteryMakeup

	self.btnMakeupUButton:SetSelected(self._useLotteryMakeup)
	self.btnMakeupUButton:TryChangePage("showType", self._useLotteryMakeup and 1 or 0)
	self:refreshAppearancePreview()
end

function LotteryRewardShowComponent:openOtherReward()
	local drawId = Utils.isTable(self._info) and self._info.drawId or nil

	pg.global.ui:open(UIConst.UI_ID_LOTTERY_OTHER_REWARD, {
		drawId = drawId
	})
end

function LotteryRewardShowComponent:onDestroy()
	self.listLeftUList.luaRenderItem = nil
	self.listLeftUList.luaClick = nil
	self.listRightUList.luaRenderItem = nil
	self.listUList.luaRenderItem = nil
	self.btnReward.luaClick = nil
	self.btnGotoGacha.luaClick = nil
	self.btnMakeupUButton.luaClick = nil
	self._info = nil
	self._itemList = nil
	self._itemByKey = nil
	self._wearPartsByKey = nil
	self._selectedItemKeys = nil
	self._selectedItemOrder = nil
	self._focusedItem = nil
	self._drawId = nil
	self._lotteryMakeupId = nil
	self._useLotteryMakeup = nil
end

return LotteryRewardShowComponent
