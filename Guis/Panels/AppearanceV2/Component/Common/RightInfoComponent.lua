-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\RightInfoComponent.lua

local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local AppearanceOwnershipUIUtils = require("Utils.AppearanceOwnershipUIUtils")
local Time = require("Core.Common.Time")
local MessageName = require("Const.MessageName")
local CallbackHandler = require("Core.Common.CallbackHandler")
local AppearanceOptionComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceOptionComponent")
local Logger = require("Core.Log.LoggerManager").getLogger("RightInfoComponent")
local ColorJewelryData = require("Data.appearance_color_jewelry_data")
local AppearanceJewelryInfo = require("CustomTypes.AppearanceJewelryInfo")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AppearanceJewelryPetData = require("Data.appearance_jewelry_pet_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AppearanceData = require("Data.appearance_data")
local Class = require("Core.Framework.Class")
local ClientModelUtils = require("Utils.ClientModelUtils")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local HotkeyConst = require("Const.HotkeyConst")
local ItemData = require("Data.item_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local AppearanceActionData = require("Data.appearance_action_data")
local AppearanceFacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local AppearancePurchaseUtils = require("Utils.AppearancePurchaseUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local AppearancePrivilegeComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearancePrivilegeComponent")
local AddressDataConst = require("Const.AddressDataConst")
local AppearanceRightInfoConfig = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceRightInfoConfig")
local AppearanceRightInfoContentComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceRightInfoContentComponent")
local AppearanceRightInfoPresentationComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceRightInfoPresentationComponent")
local AppearanceWardrobeNewDetailLayout = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceWardrobeNewDetailLayout")
local RightInfoComponent = Class.LightClass("RightInfoComponent", UIComponent)

local function getAppearanceSuitId(config, body)
	for _, suitId in ipairs(config.suit or {}) do
		local suit = AppearanceSuitData[suitId]

		if suit and (not body or not suit.body or table.contains(suit.body, body)) then
			return suitId
		end
	end
end

RightInfoComponent.messages = {
	[MessageName.COMMON_SWITCH_STATE_CHANGED] = {
		"onSuitFormSwitchChanged",
		true
	},
	[MessageName.ON_PART_MODEL_ALL_LOADED] = {
		"onPartModelLoaded",
		true
	}
}
RightInfoComponent.DETAIL_PAGE_INDEX = {
	buy = 2,
	source = 1,
	setting = 0
}
RightInfoComponent.BTN_TYPE_PAGE_INDEX = {
	accessoryAdjust = 2,
	accessory = 1,
	normal = 0,
	none = 3
}
RightInfoComponent.TAB_PAGE_INDEX = {
	form = 2,
	info = 1
}
RightInfoComponent.INFO_KIND = {
	HAIR = 3,
	ACCESSORY = 2,
	CLOTH = 1
}
RightInfoComponent.TEXT_KEY = AppearanceFacePresetService.TEXT_KEY

function RightInfoComponent:onCtor()
	self._visible = true
	self.itemId = nil
	self.extra = nil
	self.itemIdHolder = nil
	self.refreshCallback = nil
	self.tabGroup = {}
	self.selectedPage = 1
	self.avatarScene = self.ctrl.avatarScene
	self.presetKey = self.ctrl.curPresetKey
end

function RightInfoComponent:getCurrentBody()
	local presetData = self.presetKey and pg.game.avatar:getAvatarPresetData(self.presetKey)

	return presetData and presetData.body
end

function RightInfoComponent:findObjects()
	return
end

function RightInfoComponent:initView()
	self.optionComponent = AppearanceOptionComponent.new(self)
	self.contentComponent = AppearanceRightInfoContentComponent.new()
	self.presentationComponent = AppearanceRightInfoPresentationComponent.new(self, nil, self)
end

function RightInfoComponent:setupButtonTexts(btnPresetUButton, btnDesignUButton, btnColorfulUButton, btnAdjustUButton, btnBuyUButton)
	local objectReference1, txtNameUText

	objectReference1 = btnPresetUButton:GetComponent("ObjectReference")
	txtNameUText = objectReference1:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("APPEARANCE_PRESET"))

	objectReference1 = btnDesignUButton:GetComponent("ObjectReference")
	txtNameUText = objectReference1:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("APPEARANCE_WORK_SHOP"))

	objectReference1 = btnColorfulUButton:GetComponent("ObjectReference")
	txtNameUText = objectReference1:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("COLORFUL"))

	objectReference1 = btnAdjustUButton:GetComponent("ObjectReference")
	txtNameUText = objectReference1:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("ACCESSORY_ADJUST"))

	btnBuyUButton.luaClick = nil
	objectReference1 = btnBuyUButton:GetComponent("ObjectReference")
	txtNameUText = objectReference1:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("SHOP_BUY"))
end

function RightInfoComponent:isAccessoryInfo()
	if self.faceOption or not self.extra then
		return false
	end

	if self.extra.accessoryId then
		return true
	end

	local config = AppearanceData[self.itemId]

	return config ~= nil and config.type == AppearancePurchaseUtils.APPEARANCE_TYPE.JEWELRY
end

function RightInfoComponent:setupAccessoryActions(showThumbnail)
	local refs = self.view:getWardrobeRefs()
	local buyButton, sources = refs.btnBuyUButton, refs.listUList
	local prices = buyButton:GetComponent("ObjectReference"):GetRefValue("listUList")

	buyButton.luaClick = nil

	prices:SetList({})

	sources.luaClick = nil

	sources:SetList({})
	self.view:setWardrobeSourceVisible(false)

	local isPet = self.extra.accessoryId ~= nil
	local config = not isPet and AppearanceData[self.itemId]
	local canAdjust = isPet or config and config.noAdjust ~= 1

	self.view:setWardrobeAccessoryAdjust(canAdjust and refs.btnAdjustUButton.luaClick or nil)

	local canBuy = showThumbnail and not self.extra.claimed and self:setupBuyButton(buyButton)

	self.acquisitionMode = canBuy and "purchase" or "normal"

	local hasDye = not isPet and self.accessoryBtnTypePage == self.BTN_TYPE_PAGE_INDEX.accessory

	self.view:setWardrobeButtonGroup(canBuy and 3 or hasDye and 1 or 5)

	if canBuy then
		self:setupRequiredItemsList(buyButton)
	elseif not self.extra.claimed then
		local sourceData = isPet and self.extra.sourceList or AppearancePurchaseUtils.getItemSourceData(self.itemId)

		if sourceData and #sourceData > 0 then
			if isPet then
				function sources.luaRenderItem(button, _, data)
					local rowRefs = button:GetComponent("ObjectReference")

					ClientTextUtils.setText(rowRefs:GetRefValue("txtNameUSDFText"), data.text)
					rowRefs:GetRefValue("arrowUImage").gameObject:SetActiveEx(true)

					button.luaClick = data.func
				end

				sources:SetList(sourceData)
			else
				AppearancePurchaseUtils.renderAppearanceItemSourceList(sources, sourceData)
			end

			self.acquisitionMode = "sources"

			self.view:setWardrobeSourceVisible(true)
		end
	end
end

function RightInfoComponent:setupAcquisitionRows(wardrobe, detailPage, btnTypePage, extra)
	self.accessoryBtnTypePage = btnTypePage

	if self:isAccessoryInfo() then
		self:setupAccessoryActions(not self.presentationComponent.expanded)

		return
	end

	local refs = self.view:getWardrobeRefs()
	local buyButton = refs.btnBuyUButton
	local sources = refs.listUList
	local prices = buyButton:GetComponent("ObjectReference"):GetRefValue("listUList")

	buyButton.luaClick = nil

	sources:SetList({})

	sources.luaClick = nil

	prices:SetList({})
	self.view:setWardrobeSourceVisible(false)

	self.acquisitionMode = "normal"

	local unclaimed = extra and not extra.claimed or self.itemId == self.itemIdHolder and self.extra and not self.extra.claimed

	if not unclaimed then
		return
	end

	if self:setupBuyButton(buyButton) then
		self.acquisitionMode = "purchase"

		local withAdjust = detailPage == RightInfoComponent.DETAIL_PAGE_INDEX.source and btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.accessoryAdjust

		self.view:setWardrobeButtonGroup(withAdjust and 4 or 3)
		self:setupRequiredItemsList(buyButton)
	else
		local sourceData = AppearancePurchaseUtils.getItemSourceData(self.itemId)

		if sourceData and #sourceData > 0 then
			self.acquisitionMode = "sources"

			self.view:setWardrobeSourceVisible(true)

			if self.isClothesSuit then
				self.view:setWardrobeButtonGroup(5)
			end

			AppearancePurchaseUtils.renderAppearanceItemSourceList(sources, sourceData)
		end
	end
end

function RightInfoComponent:setBtnGroupPage(wardrobe, detailPage, btnTypePage)
	if detailPage == RightInfoComponent.DETAIL_PAGE_INDEX.setting then
		if btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.normal then
			self.view:setWardrobeButtonGroup(0)
		elseif btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.accessory then
			self.view:setWardrobeButtonGroup(1)
		elseif btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.accessoryAdjust then
			self.view:setWardrobeButtonGroup(2)
		else
			self.view:setWardrobeButtonGroup(5)
		end
	elseif detailPage == RightInfoComponent.DETAIL_PAGE_INDEX.source then
		if btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.normal then
			self.view:setWardrobeButtonGroup(0)
		elseif btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.accessory then
			self.view:setWardrobeButtonGroup(1)
		elseif btnTypePage == RightInfoComponent.BTN_TYPE_PAGE_INDEX.accessoryAdjust then
			self.view:setWardrobeButtonGroup(2)
		else
			self.view:setWardrobeButtonGroup(5)
		end
	else
		self.view:setWardrobeButtonGroup(3)
	end
end

function RightInfoComponent:setupTextInfo(itemName, fashionValue, itemDesc, extra)
	if not extra then
		return
	end

	if extra.name then
		ClientTextUtils.setText(itemName, extra.name)
	end

	if extra.fashion then
		ClientTextUtils.setText(fashionValue, extra.fashion)
	end

	if extra.desc then
		ClientTextUtils.setText(itemDesc, extra.desc)
	end
end

function RightInfoComponent:setupBuyButton(btnBuyUButton)
	local canPurchase = AppearancePurchaseUtils.CanPurchase(self.itemId)

	if not canPurchase then
		return false
	end

	local purchaseInfo = AppearancePurchaseUtils.GetPurchaseInfo(self.itemId)

	if not purchaseInfo then
		return false
	end

	function btnBuyUButton.luaClick()
		self:onBuyButtonClick(purchaseInfo)
	end

	return true
end

function RightInfoComponent:onBuyButtonClick(purchaseInfo)
	local commodityId = purchaseInfo.commodityId
	local rewardItems = AppearancePurchaseUtils.GetPurchaseRewardItems(self.itemId)

	if not rewardItems or #rewardItems == 0 then
		return
	end

	local selectedCoupon = self.discountCommodityId == commodityId and self.discountCoupon or nil
	local couponUniqueId = selectedCoupon and tostring(selectedCoupon.genId) or "0"
	local valid, coupon = ClientCashShopUtils.checkPurchaseDiscountCoupon(commodityId, 1, couponUniqueId)

	if not valid then
		self:refreshDiscountCoupon()
		pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))

		return
	end

	local requiredItems = self:getPurchaseRequiredItems(commodityId, coupon)

	if not requiredItems or #requiredItems == 0 then
		return
	end

	local mainCost = requiredItems[1]

	if coupon then
		for _, cost in ipairs(requiredItems) do
			if cost.itemId == coupon.currencyId then
				mainCost = cost

				break
			end
		end
	end

	local costItemId = mainCost.itemId
	local costCount = mainCost.count
	local ownNum = ClientUtils.getItemCountById(costItemId)
	local costCountText = LuaUIUtils.formatStyledItemNum(nil, costCount, nil, ownNum < costCount)
	local tipFormat = string.gsub(pg.getGameString("APPEARANCE_DIRECT_BUY"), "%%d", "%%s", 1)
	local tipTop = string.format(tipFormat, costItemId, costCountText)

	pg.global.ui.commonUseConfirm:open({
		muteCheckEnough = true,
		hideCurrency = false,
		type = 1,
		title = pg.getGameString("SHOP_BUY"),
		tipTop = tipTop,
		data = rewardItems,
		costId = costItemId,
		confirmCb = function()
			self:doPurchase(commodityId, couponUniqueId)
		end,
		cancelCb = function()
			pg.global.ui.commonUseConfirm:close()
		end,
		notEnoughCallback = function()
			pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))
		end
	})
end

function RightInfoComponent:doPurchase(commodityId, couponUniqueId)
	if not ClientCashShopUtils.checkPurchaseDiscountCoupon(commodityId, 1, couponUniqueId) then
		pg.global.ui.commonUseConfirm:close()
		self:refreshDiscountCoupon()
		pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))

		return
	end

	pg.me:serverMsg("RPC_CS_ShopMallBuyCommodity", commodityId, 1, {}, couponUniqueId or "0", function(retStatus, _)
		if retStatus == 0 then
			if self.refreshCallback then
				self.refreshCallback()
			end
		else
			pg.global.ui.tips:showTextTip(pg.getGameString("CASH_SHOP_BUY_FAIL"))
		end
	end)
	pg.global.ui.commonUseConfirm:close()
end

function RightInfoComponent:getPurchaseRequiredItems(commodityId, coupon)
	local costs = ClientCashShopUtils.getCommodityCostList(commodityId, 1)

	if not costs then
		return nil
	end

	local amounts = ClientCashShopUtils.genMallCostIdNums(costs)
	local discountCost = coupon and ClientCashShopUtils.getCommodityDiscountPrice(commodityId, coupon)
	local requiredItems = {}

	for _, cost in ipairs(costs) do
		if amounts[cost.itemId] ~= nil then
			local item = {
				itemId = cost.itemId,
				count = amounts[cost.itemId]
			}

			if discountCost and item.itemId == discountCost[1] then
				item.count = discountCost[2]
				item.originalCount = discountCost[3]
			end

			requiredItems[#requiredItems + 1] = item
			amounts[cost.itemId] = nil
		end
	end

	return requiredItems
end

function RightInfoComponent:setupRequiredItemsList(btnBuyUButton)
	local purchaseInfo = AppearancePurchaseUtils.GetPurchaseInfo(self.itemId)
	local commodityId = purchaseInfo and purchaseInfo.commodityId
	local coupon = self.discountCommodityId == commodityId and self.discountCoupon or nil
	local requiredItems = commodityId and self:getPurchaseRequiredItems(commodityId, coupon) or {}
	local objectReference2 = btnBuyUButton:GetComponent("ObjectReference")
	local listUList = objectReference2:GetRefValue("listUList")

	function listUList.luaRenderItem(button, _, data)
		ClientCashShopUtils.refreshDiscountMoney(button, {
			data.itemId,
			data.count,
			data.originalCount
		})

		local objectReference3 = button:GetComponent("ObjectReference")
		local txtNum = objectReference3:GetRefValue("txtNum")
		local ownNum = ClientUtils.getItemCountById(data.itemId)

		ClientTextUtils.setText(txtNum, LuaUIUtils.formatStyledItemNum(nil, data.count, nil, ownNum < data.count))
	end

	listUList:SetList(requiredItems)
end

function RightInfoComponent:selectSingleTab(wardrobe)
	if self.selectedPage == RightInfoComponent.TAB_PAGE_INDEX.form then
		self:resetPrivilegePreview()
	end

	if not self.selectedPage then
		return
	end

	if not self.tabGroup or not self.tabGroup[self.selectedPage] then
		return
	end

	self.presentationComponent:refreshTabSelection()
	self.view:setWardrobeFormVisible(self.selectedPage == RightInfoComponent.TAB_PAGE_INDEX.form)

	if self.itemId then
		local refs = self.view:getWardrobeRefs()
		local setList = refs.sourceListUList

		setList.gameObject:SetActiveEx(self.selectedPage == RightInfoComponent.TAB_PAGE_INDEX.info and (self.isClothesSuit or self.isClothesPart) or false)
		self.ctrl.wardrobeScrollComponent:fit(setList, wardrobe)
	end
end

function RightInfoComponent:setTabBtnsEvent(wardrobe)
	if not self.tabGroup or not self.tabGroup[RightInfoComponent.TAB_PAGE_INDEX.info] then
		return
	end

	if not self.tabGroup[self.selectedPage] then
		self.selectedPage = RightInfoComponent.TAB_PAGE_INDEX.info
	end

	for page, tabBtn in pairs(self.tabGroup) do
		function tabBtn.luaClick()
			self.selectedPage = page

			if page == RightInfoComponent.TAB_PAGE_INDEX.form then
				self:refreshCutFormList(wardrobe)
			end

			self:selectSingleTab(wardrobe)
			self.presentationComponent:setExpanded(true)
		end
	end

	self:selectSingleTab(wardrobe)
	self.presentationComponent:refresh(wardrobe)
end

function RightInfoComponent:onSuitFormSwitchChanged()
	if self.optionsSuspended or not self.itemId or not AppearanceSuitData[self.itemId] then
		return
	end

	local wardrobe = self.presentationComponent and self.presentationComponent.wardrobe

	if not NotNil(wardrobe) or self.formSwitchEnabled == self.optionComponent:isSuitFormSwitchEnabled(self.itemId) then
		return
	end

	self:setupFormPage(wardrobe, self.view:getWardrobeRefs().tab02UButton)
	self:setTabBtnsEvent(wardrobe)
end

function RightInfoComponent:setupFormPage(wardrobe, tab02UButton)
	self.formSwitchEnabled = self.optionComponent:isSuitFormSwitchEnabled(self.itemId)

	local isPetAccessory = self.extra and self.extra.accessoryId ~= nil
	local forms = not isPetAccessory and self.optionComponent:buildForms(self.itemId, AppearanceData, AppearanceSuitData) or nil

	if forms and #forms <= 1 then
		forms = nil
	end

	local cropRows = not isPetAccessory and self.optionComponent:buildCropRows(self.itemId, AppearanceData, AppearanceSuitData) or {}
	local refs = self.view:getWardrobeRefs()
	local formList = refs.formListUList
	local hasOptions = forms ~= nil or #cropRows > 0
	local showFormTab = hasOptions

	tab02UButton.gameObject:SetActiveEx(showFormTab)

	tab02UButton.luaClick = nil
	self.tabGroup[RightInfoComponent.TAB_PAGE_INDEX.form] = showFormTab and tab02UButton or nil

	self.view:setWardrobeTabsVisible(showFormTab)

	if not hasOptions then
		self.optionWidget = nil
		self.selectedPage = RightInfoComponent.TAB_PAGE_INDEX.info
		self.cutUIState = nil

		self.optionComponent:renderSections(formList, {})

		return
	end

	self:refreshCutFormList(wardrobe, forms, cropRows)
end

function RightInfoComponent:refreshCutFormList(wardrobe, forms, cropRows)
	self.optionWidget = wardrobe

	local formList = self.view:getWardrobeRefs().formListUList
	local entity = self.avatarScene and self.avatarScene:getCurEntity()
	local appearanceCustomizationComponent = entity and entity.appearanceCustomization

	self.cutUIState = nil

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		self.optionComponent:renderSections(formList, {})

		return
	end

	local itemId = self.itemId
	local sections = {}

	forms = forms or self.optionComponent:buildForms(itemId, AppearanceData, AppearanceSuitData)

	if forms and #forms > 1 then
		self.cutUIState = {
			itemId = itemId,
			selectedIndex = appearanceCustomizationComponent.formModelComponent:getSelectedIndex(itemId, AppearanceData, AppearanceSuitData)
		}
		sections[#sections + 1] = {
			titleKey = "APPEARANCE_FORM_PREVIEW",
			forms = forms,
			state = self.cutUIState,
			tIndex = AppearanceOptionComponent.ROW_TEMPLATE_INDEX.form,
			onSelected = function(form)
				if not self:isCustomizationCurrent(itemId, entity, appearanceCustomizationComponent) then
					return false
				end

				local selectedIndex = self.cutUIState and self.cutUIState.selectedIndex
				local applied = self:onCutFormSelected(form)

				if applied and selectedIndex ~= form.index then
					self:refreshCutFormList(wardrobe)
				end

				return applied
			end
		}
	end

	cropRows = cropRows or self.optionComponent:buildCropRows(itemId, AppearanceData, AppearanceSuitData) or {}

	for _, row in ipairs(cropRows) do
		self:setupCropRow(row, entity, appearanceCustomizationComponent, itemId)

		sections[#sections + 1] = row
	end

	self.optionComponent:renderSections(formList, sections)
end

function RightInfoComponent:onPartModelLoaded(entityId)
	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if self.optionsSuspended or not entity or entity.id ~= entityId or not NotNil(self.optionWidget) then
		return
	end

	self:refreshCutFormList(self.optionWidget)
end

function RightInfoComponent:setupCropRow(row, entity, appearanceCustomizationComponent, parentItemId)
	local itemId = row.itemId

	row.state = {
		itemId = itemId,
		selectedIndex = appearanceCustomizationComponent.tailorComponent:getSelectedIndex(itemId)
	}

	function row.onSelected(option)
		return self:onCropSelected(option, itemId, parentItemId, entity, appearanceCustomizationComponent)
	end
end

function RightInfoComponent:isCustomizationCurrent(itemId, entity, appearanceCustomizationComponent)
	return not self.optionsSuspended and self.itemId == itemId and self.avatarScene and entity and appearanceCustomizationComponent and self.avatarScene:getCurEntity() == entity and entity.appearanceCustomization == appearanceCustomizationComponent and not appearanceCustomizationComponent.disposed
end

function RightInfoComponent:onCropSelected(option, itemId, parentItemId, entity, appearanceCustomizationComponent)
	if not option or option.itemId ~= itemId then
		return false
	end

	if not self:isCustomizationCurrent(parentItemId, entity, appearanceCustomizationComponent) then
		return false
	end

	local selected = appearanceCustomizationComponent.tailorComponent:select(itemId, option.index, AppearanceData)

	if selected and not appearanceCustomizationComponent.tailorComponent:isDefaultForm(itemId) then
		pg.global.showBubbleMessageRaw(pg.getGameString("CROP_ONLY_APPLIES_TO_DEFAULT"))
	end

	return selected
end

function RightInfoComponent:onCutFormSelected(form)
	if not form or form.itemId ~= self.itemId or not AppearanceSuitData[self.itemId] or not self.optionComponent:isSuitFormSwitchEnabled(self.itemId) then
		return false
	end

	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if not entity then
		return false
	end

	local appearanceCustomizationComponent = entity.appearanceCustomization

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		return false
	end

	if appearanceCustomizationComponent.formModelComponent:getSelectedIndex(form.itemId, AppearanceData, AppearanceSuitData) == form.index and (form.index ~= 0 or not appearanceCustomizationComponent.suitFormComponent:getState()) then
		return true
	end

	local applied, err = appearanceCustomizationComponent.formModelComponent:preview(form.itemId, form.index, AppearanceData, AppearanceSuitData, function()
		if not self:isCustomizationCurrent(form.itemId, entity, appearanceCustomizationComponent) or not NotNil(self.optionWidget) then
			return
		end

		self:refreshCutFormList(self.optionWidget)
	end)

	if applied then
		self:applyClothesStainForEntity(entity, entity.customShowPreview and next(entity.customShowPreview))
	end

	if not applied and err then
		Logger:error("preview suit form failed: %s", tostring(err))
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
	end

	if applied then
		local avatarScene = self.avatarScene

		appearanceCustomizationComponent.suitFormComponent:requestSwitchAnimation(form.itemId, function(playable)
			if not avatarScene.expire and avatarScene:getCurEntity() == entity then
				avatarScene:playShowAnimation(nil, playable)
			end
		end)
	end

	return applied
end

function RightInfoComponent:isClothesPartInSuit(itemId)
	local config = AppearanceData[itemId]

	if not config or config.type ~= 2 then
		return false
	end

	return config.suit ~= nil
end

function RightInfoComponent:setupFaceDesignButton(wardrobe, data, openEditor)
	local button = self.view:getWardrobeRefs().btnFaceUButton

	if not button then
		return
	end

	self.faceDesignButton = button

	local canEdit = data ~= nil and data.unlocked == true and (data.category == "face" or data.category == "makeupCustom") and openEditor ~= nil

	button.luaClick = nil
	button.interactable = canEdit

	self.view:setWardrobeButtonBlocked(button, not canEdit)

	if canEdit then
		function button.luaClick()
			if self.ctrl and self.faceOption == data then
				openEditor()
			end
		end
	end

	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString(self.TEXT_KEY.ENTER_PINCH_FACE))
end

function RightInfoComponent:setupFacePresetButtons(wardrobe, data, extra)
	local refs = self.view:getWardrobeRefs()
	local canManage = data ~= nil and data.unlocked == true and (data.state == 1 or data.state == 3) and (data.category == "face" or data.category == "makeupCustom")

	for _, action in ipairs({
		{
			ref = "btnDeletUButton",
			field = "faceDeleteButton",
			callback = extra and extra.deleteFacePreset
		},
		{
			ref = "btnSetUButton",
			field = "faceRenameButton",
			callback = extra and extra.renameFacePreset
		}
	}) do
		local button = refs[action.ref]

		if button then
			self[action.field] = button

			local enabled = canManage and action.callback ~= nil

			button.luaClick = nil
			button.interactable = enabled

			self.view:setWardrobeButtonBlocked(button, not enabled)

			if enabled then
				local callback = action.callback

				function button.luaClick()
					if self.ctrl and self.faceOption == data then
						callback()
					end
				end
			end
		end
	end
end

function RightInfoComponent:restoreFaceDescriptionLayout()
	if self.faceLayoutFrame then
		self:killFrameTimer(self.faceLayoutFrame)

		self.faceLayoutFrame = nil
	end

	local state = self.faceDescriptionLayout

	self.faceDescriptionLayout = nil

	if state and self.presentationComponent then
		self.presentationComponent:restoreNativeLayout(state.scroll, state.layout)
	end
end

function RightInfoComponent:layoutFaceDescription()
	local refs = self.view:getWardrobeRefs()
	local scroll, title, buttons = refs.nativeScroll, refs.titleContainer, refs.buttonLayout

	if not NotNil(scroll) or not NotNil(title) or not NotNil(buttons) then
		return
	end

	if not self.faceDescriptionLayout then
		self.faceDescriptionLayout = {
			scroll = scroll,
			layout = self.presentationComponent:captureNativeLayout(scroll)
		}
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(title)
	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(buttons)

	local rect, titleRect, buttonRect = scroll.rectTransform, title.rectTransform, buttons.rectTransform
	local parent = rect.parent

	if not NotNil(parent) then
		return
	end

	local top = parent:InverseTransformPoint(titleRect:TransformPoint(CS.UnityEngine.Vector3(titleRect.rect.xMin, titleRect.rect.yMin, 0)))
	local bottom = parent:InverseTransformPoint(buttonRect:TransformPoint(CS.UnityEngine.Vector3(buttonRect.rect.xMin, buttonRect.rect.yMax, 0)))

	rect.anchorMin = CS.UnityEngine.Vector2(0, 0)
	rect.anchorMax = rect.anchorMin
	rect.pivot = rect.anchorMin
	rect.anchoredPosition = CS.UnityEngine.Vector2(top.x - parent.rect.xMin, bottom.y - parent.rect.yMin)

	scroll:SetSizeY(math.max(1, top.y - bottom.y))
	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(refs.detailContent)
	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(scroll)
	scroll:SetNormalizedScrollPositionEx(0, 1)
end

function RightInfoComponent:showFaceOption(wardrobe, data, extra)
	self.presentationComponent:clearView()

	self.faceOption = data
	self.itemId = nil
	self.itemIdHolder = nil
	self.extra = nil
	self.refreshCallback = nil
	self.isClothesSuit = false
	self.isClothesPart = false
	self.cutUIState = nil
	self.selectedPage = RightInfoComponent.TAB_PAGE_INDEX.info
	self.tabGroup = {}

	local refs = self.view:getWardrobeRefs()

	refs.thumbnailLayoutULayoutBox.gameObject:SetActiveEx(true)
	refs.titleContainer.gameObject:SetActiveEx(true)
	refs.nativeScroll.transform.parent.parent.gameObject:SetActiveEx(true)
	refs.nativeScroll.gameObject:SetActiveEx(true)
	refs.thumbnailLogoGroupUWidget.gameObject:SetActiveEx(false)

	for _, name in ipairs({
		"tab01UButton",
		"tab02UButton",
		"tab03UButton",
		"btnPresetUButton",
		"btnDesignUButton",
		"btnColorfulUButton",
		"btnAdjustUButton",
		"btnBuyUButton"
	}) do
		refs[name].luaClick = nil
	end

	refs.btnDetailFashionUButton.luaRenderTooltip = nil

	ClientTextUtils.setText(refs.itemName, extra.name)
	ClientTextUtils.setText(refs.fashionValue, "")
	ClientTextUtils.setText(refs.itemDesc, extra.desc)

	local productDetails = refs.productDetailsObjectReference
	local isMakeupSuit = data.category == "makeupSuit"

	ClientTextUtils.setText(productDetails:GetRefValue("textNameUSDFText"), extra.name)
	ClientTextUtils.setText(productDetails:GetRefValue("type"), extra.typeName)
	productDetails:GetRefValue("btnTriangleUButton").gameObject:SetActiveEx(false)
	productDetails:GetRefValue("fashionUImage").gameObject:SetActiveEx(isMakeupSuit)

	local fashionValue = productDetails:GetRefValue("fashionValue")

	fashionValue.gameObject:SetActiveEx(isMakeupSuit)
	ClientTextUtils.setText(fashionValue, isMakeupSuit and extra.fashion or "")

	local setList = refs.sourceListUList

	setList:SetList({})
	setList.gameObject:SetActiveEx(false)

	local sourceList = refs.listUList

	sourceList:SetList({})

	local sourceData = isMakeupSuit and AppearancePurchaseUtils.getItemSourceData(data.itemId) or {}

	if #sourceData > 0 then
		AppearancePurchaseUtils.renderAppearanceItemSourceList(sourceList, sourceData)
	end

	self.optionComponent:render(refs.formListUList, nil, {})
	self.ctrl.wardrobeScrollComponent:clear()
	self.view:setWardrobeFormVisible(false)
	self.view:setWardrobeSourceVisible(#sourceData > 0)
	self.view:setWardrobeButtonGroup(6)
	self.view:setWardrobeTabsVisible(false)
	self:setupFaceDesignButton(wardrobe, data, extra.openFaceEditor)
	self:setupFacePresetButtons(wardrobe, data, extra)
	self:layoutFaceDescription()

	self.faceLayoutFrame = self:startFrameTimer(function()
		self.faceLayoutFrame = nil

		if self.faceOption == data then
			self:layoutFaceDescription()
		end
	end, 1)
end

function RightInfoComponent:clearTemporaryCountDown(keepSelection)
	local state = self._temporaryCountDown

	self._temporaryCountDown = nil

	if not keepSelection then
		self._temporaryCountDownSelection = nil
	end

	if not state then
		return
	end

	if NotNil(state.countDown) then
		state.countDown.luaFinished = nil

		state.countDown:Stop()
	end

	if NotNil(state.widget) then
		state.widget.gameObject:SetActiveEx(false)
	end
end

function RightInfoComponent:refreshTemporaryCountDown(widget, countDown, data)
	self:clearTemporaryCountDown()

	if not NotNil(widget) or not NotNil(countDown) then
		return
	end

	countDown.luaFinished = nil

	countDown:Stop()
	widget.gameObject:SetActiveEx(false)

	local selection = {
		widget = widget,
		countDown = countDown,
		data = data
	}

	self._temporaryCountDownSelection = selection

	local now = Time.getSecond()
	local expiry = AppearanceOwnershipUIUtils.getTemporaryOptionExpireTime(pg.me, data, now)

	if expiry <= now then
		return
	end

	self._temporaryCountDown = selection
	countDown.positiveTiming = false
	countDown.formatText = AppearanceOwnershipUIUtils.getText("APPEARANCE_TEMPORARY_EXPIRES")

	function countDown.luaFinished()
		if self._temporaryCountDown ~= selection then
			return
		end

		self:refreshTemporaryCountDown(widget, countDown, data)
	end

	widget.gameObject:SetActiveEx(true)
	countDown.gameObject:SetActiveEx(true)
	countDown:Play(expiry - now)
end

function RightInfoComponent:dealPassedControllers(detailPage, btnTypePage, wardrobe, rolePanelObjectReference, extra)
	self:restoreFaceDescriptionLayout()
	self:resetPrivilegePreview()
	self.view:setWardrobeAccessoryAdjust(nil)

	if extra and extra.faceOption then
		local objectReference = self.view:getWardrobeRefs()
		local option = extra.faceOption

		self:refreshTemporaryCountDown(objectReference.countDownIfonUWidget, objectReference.countDownUCountDown, option.category == "makeupSuit" and option or nil)
		self:showFaceOption(wardrobe, option, extra)
		self:refreshDiscountCoupon(option.itemId)

		return
	end

	self.faceOption = nil

	self:setupFaceDesignButton(wardrobe)
	self:setupFacePresetButtons(wardrobe)

	if extra and extra.id then
		self.itemId = extra.id
		self.extra = extra
	else
		self.itemIdHolder = self.itemId
	end

	if extra and extra.refreshCallback then
		self.refreshCallback = extra.refreshCallback
	end

	local rightTransform = rolePanelObjectReference:GetRefValue("rightTransform")
	local rightTransformObjectReference = rightTransform:GetComponent("ObjectReference")
	local presetUButton = rolePanelObjectReference:GetRefValue("presetUButton")
	local workshopUButton = rightTransformObjectReference:GetRefValue("workshopUButton")
	local colorAccessoryUButton = rightTransformObjectReference:GetRefValue("colorAccessoryUButton")
	local designUButton = rightTransformObjectReference:GetRefValue("designUButton")
	local objectReference = self.view:getWardrobeRefs()
	local btnPresetUButton = objectReference.btnPresetUButton
	local btnDesignUButton = objectReference.btnDesignUButton
	local btnColorfulUButton = objectReference.btnColorfulUButton
	local btnAdjustUButton = objectReference.btnAdjustUButton
	local btnBuyUButton = objectReference.btnBuyUButton
	local itemName = objectReference.itemName
	local fashionValue = objectReference.fashionValue
	local itemDesc = objectReference.itemDesc
	local tab01UButton = objectReference.tab01UButton
	local tab02UButton = objectReference.tab02UButton
	local tab03UButton = objectReference.tab03UButton
	local setUList = objectReference.sourceListUList
	local countDownIfonUWidget = objectReference.countDownIfonUWidget
	local countDownUCountDown = objectReference.countDownUCountDown

	self:refreshTemporaryCountDown(countDownIfonUWidget, countDownUCountDown, extra)

	tab03UButton.luaClick = nil

	tab03UButton.gameObject:SetActiveEx(false)

	self.tabGroup = {
		tab01UButton
	}

	self.view:setWardrobeTabsVisible(false)
	tab01UButton:TryChangePage("Bg", 0)
	tab02UButton:TryChangePage("Bg", 2)

	local isPetAccessory = self.extra and self.extra.accessoryId ~= nil

	self.isClothesSuit = not isPetAccessory and AppearancePurchaseUtils.isItemClothesSuit(self.itemId)
	self.isClothesPart = not isPetAccessory and not self.isClothesSuit and self.contentComponent:resolveSuitId(self.itemId, self:getCurrentBody()) ~= nil

	setUList.gameObject:SetActiveEx(self.isClothesSuit or self.isClothesPart)

	if self.isClothesSuit or self.isClothesPart then
		self:renderSetList(setUList, self.itemId, wardrobe)
	else
		setUList:SetList({})
	end

	self:setupFormPage(wardrobe, tab02UButton)
	self:setTabBtnsEvent(wardrobe)

	btnPresetUButton.luaClick = self.ctrl:withWardrobeReturnFocus(not isPetAccessory and presetUButton.luaClick or nil)
	btnDesignUButton.luaClick = self.ctrl:withWardrobeReturnFocus(not isPetAccessory and workshopUButton.luaClick or nil)
	btnColorfulUButton.luaClick = self.ctrl:withWardrobeReturnFocus(not isPetAccessory and colorAccessoryUButton.luaClick or nil)

	local petComponent = extra and extra.accessoryId and self.ctrl.components.pet

	btnAdjustUButton.luaClick = self.ctrl:withWardrobeReturnFocus(petComponent and petComponent.designUButton.luaClick or designUButton.luaClick)

	self:setupButtonTexts(btnPresetUButton, btnDesignUButton, btnColorfulUButton, btnAdjustUButton, btnBuyUButton)
	self:setBtnGroupPage(wardrobe, detailPage, btnTypePage)
	self:setupTextInfo(itemName, fashionValue, itemDesc, extra)
	self:setupAcquisitionRows(wardrobe, detailPage, btnTypePage, extra)

	local appearanceConfig = not isPetAccessory and AppearanceData[self.itemId]

	self.view:setWardrobeButtonBlocked(btnAdjustUButton, self:isAccessoryInfo() or appearanceConfig and appearanceConfig.noAdjust == 1 or false)
	self:refreshDiscountCoupon()
	self.presentationComponent:update(wardrobe)

	if not isPetAccessory then
		self:refreshClothesDesignButtons(self.avatarScene:getCurEntity())
	end
end

function RightInfoComponent:refreshDiscountCoupon(appearanceId)
	local button = self.view:getWardrobeRefs().discountBtnUButton

	appearanceId = appearanceId or self.itemId

	local purchaseInfo = appearanceId and AppearancePurchaseUtils.GetPurchaseInfo(appearanceId)
	local commodityId = purchaseInfo and purchaseInfo.commodityId

	if not commodityId and appearanceId then
		local commodityIds = ClientCashShopUtils.getCommodityIdsByAppearanceItemId(appearanceId)

		for _, id in ipairs(commodityIds or {}) do
			local info = ClientCashShopUtils.getCommodityData(id)

			if info and tonumber(info.itemId) == tonumber(appearanceId) then
				commodityId = id

				break
			end
		end
	end

	self.discountCommodityId = commodityId

	local coupon = ClientCashShopUtils.refreshDiscountCoupon(button, commodityId, function(selectedCoupon)
		self:onDiscountCouponChanged(commodityId, selectedCoupon)
	end)

	self:onDiscountCouponChanged(commodityId, coupon)
end

function RightInfoComponent:onDiscountCouponChanged(commodityId, coupon)
	if self.discountCommodityId ~= commodityId then
		return
	end

	self.discountCoupon = coupon

	local availableCoupon = ClientCashShopUtils.getCommodityDiscountCoupon(commodityId)

	self.view:getWardrobe():TryChangePage("Discount", availableCoupon and 1 or 0)

	if not self.faceOption and self.acquisitionMode == "purchase" then
		self:setupRequiredItemsList(self.view:getWardrobeRefs().btnBuyUButton)
		self.presentationComponent:scheduleWardrobeLayout(false)
	end
end

function RightInfoComponent:getAffinitySection(itemId)
	local entries = AppearancePrivilegeComponent.buildEntries(itemId)

	if #entries > 0 then
		return {
			kind = "affinity",
			tIndex = 1,
			data = entries
		}
	end
end

function RightInfoComponent:resetPrivilegePreview()
	if self.privilegeComponent then
		self.privilegeComponent:reset()
	end
end

function RightInfoComponent:renderAffinitySection(row, entries)
	local refs = row:GetComponent("ObjectReference")
	local title = refs and refs:GetRefValue("titleUSDFText") or row.transform:Find("Title"):GetComponent("USDFText")
	local list = refs and refs:GetRefValue("listUList") or row.transform:Find("List"):GetComponent("UList")

	ClientTextUtils.setText(title, pg.getGameString("APPEARANCE_PLAYER_PET_PRIVILEGE"))

	row.luaClick = nil
	list.luaClick = nil

	if not self.privilegeComponent then
		self.privilegeComponent = AppearancePrivilegeComponent.new(self, nil, {})
	end

	local component = self.privilegeComponent

	if component.listInteraction and component.listInteraction ~= list then
		component.listInteraction.luaRenderItem = nil
		component.listInteraction.luaCheckCanSelected = nil
	end

	component.listInteraction = list

	component:registerObjects()
	component:setInteractionList(entries)
end

function RightInfoComponent:refreshContentListWidthIfNeeded()
	if not self.itemId or self.faceOption or self.extra and self.extra.accessoryId then
		return false
	end

	local refs = self.view:getWardrobeRefs()
	local list = refs and refs.sourceListUList

	if not NotNil(list) then
		return false
	end

	local width = list.rectTransform.rect.width

	if width <= 0 or self.contentListWidth and math.abs(width - self.contentListWidth) < 0.1 then
		return false
	end

	self:renderSetList(list, self.itemId, self.presentationComponent.wardrobe)

	return true
end

function RightInfoComponent:forceRenderSetList(wardrobe)
	if not self.itemId or not NotNil(wardrobe) or self.faceOption or self.extra and self.extra.accessoryId then
		return
	end

	local objectReference = self.view:getWardrobeRefs()
	local setUList = objectReference.sourceListUList

	self:renderSetList(setUList, self.itemId, wardrobe)
	self.presentationComponent:refresh(wardrobe)
end

function RightInfoComponent:isContentOwned(data)
	if data.kind == "hairSuit" then
		return LuaUIUtils.isHairSuitClaimed(pg.me, data.itemId)
	end

	if data.kind == "makeup" then
		return pg.me.avatarSuitUnlockMap and pg.me.avatarSuitUnlockMap[data.itemId] == true or ItemUtils.getItemCountById(pg.me, data.itemId, true) > 0
	end

	if data.kind == "action" then
		local action = AppearanceActionData[data.actionId]

		return pg.game.social.interactGestureComponent:isActionUnlocked({
			index = data.actionId,
			initialClaim = action and action.initialClaim,
			homeTemplateId = action and action.homeTemplateId
		})
	end

	return pg.me.appearanceInfo and pg.me.appearanceInfo[data.itemId] ~= nil
end

function RightInfoComponent:isContentEquipped(entity, data)
	if not entity or not entity.getAppearanceConfigId then
		return false
	end

	if data.kind == "hairSuit" then
		local component = self.ctrl.components.player.suitWearComponent
		local selection = {
			entity = entity,
			hairId = data.itemId,
			slots = {}
		}

		return component:buildHairSelection(selection) and component:isEquipped(selection, true)
	end

	if data.kind == "accessory" then
		return self:checkAccessoryExists(entity, data.itemId)
	end

	local config = AppearanceData[data.itemId]
	local point = config and config.points and config.points[1]

	return point ~= nil and entity:getAppearanceConfigId(point, true, true) == data.itemId
end

function RightInfoComponent:refreshAfterSuitEdit()
	local component = self.ctrl.components.player.curComponent

	if component then
		if component.refreshSlotList then
			component:refreshSlotList()
		end

		if component.refreshOptionList then
			component:refreshOptionList()
		end
	end

	self:forceRenderSetList(self.presentationComponent.wardrobe)
end

function RightInfoComponent:onContentClicked(data)
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	if data.kind == "peripheral" then
		self.ctrl.components.player:toggleSuitItem(data.itemId, function()
			if not self.avatarScene then
				return
			end

			self:refreshAfterSuitEdit()
		end)
	elseif data.kind == "hairSuit" then
		self.ctrl.components.player:toggleSuitHair(data.itemId, function()
			if not self.avatarScene then
				return
			end

			self:refreshAfterSuitEdit()
		end)
	else
		self:handleItemWearOrPreview(data.itemId, data.resId)
	end
end

function RightInfoComponent:renderContentItem(button, data, tipsOnly, entity, wardrobe)
	local refs = button:GetComponent("ObjectReference")

	refs:GetRefValue("itemIconUImage").url = data.icon or LuaUIUtils.getIconByItemId(data.itemId)

	ClientTextUtils.setText(refs:GetRefValue("txtNumUText"), "")

	local item = ItemData[data.itemId]

	button:TryChangePage("Quality", item and item.quality or 0)

	local locked = not self:isContentOwned(data)
	local mask = refs:GetRefValue("imgMaskLockUWidget")

	mask:SetForceActive(CS.XGUI.ForceActiveSource.Business, locked)
	mask:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not locked)
	mask:SetActive(locked)

	local equipped = self:isContentEquipped(entity, data)

	button:SetSelected(false)
	refs:GetRefValue("imgBatchUImage").gameObject:SetActiveEx(equipped)

	button.enabledLongPress = not tipsOnly
	button.luaLongPress = nil
	button.luaPress = nil
	button.luaBeginLongPress = nil
	button.luaRenderTooltip = nil
	button.enabledTooltip = false

	local function showDetails()
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = data.itemId,
			targetRect = button
		})
	end

	if tipsOnly and data.kind == "action" and not ItemData[data.itemId] then
		button.enabledTooltip = true

		function button.luaRenderTooltip(_, tooltip)
			if not tooltip then
				return
			end

			tooltip:TryChangePage("headTitle", 0)
			tooltip:TryChangePage("Btn", 0)
			ClientTextUtils.setText(tooltip:GetComponent("ObjectReference"):GetRefValue("txtDesc"), pg.getLocalizationText(data.name))
		end

		function showDetails()
			button:OpenTooltipWithUrl(AddressDataConst.UI_TOOLTIP_SKILL_INFO_WITH_TITLE)
		end
	end

	local function gamepadDetails()
		showDetails()

		return false
	end

	if tipsOnly then
		button:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth, nil, gamepadDetails)
	else
		button:SetGamepadLongPress(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonSouth, nil, 0, gamepadDetails)
	end

	button:SetHotkeyActiveOnlyInCurrentItem(true)
	button:SetHotkeyConsoleBar(AppearanceRightInfoConfig.TEXT_KEY.detailsTab, 0)

	self.ctrl._wardrobeDetailsOnlyButtons = self.ctrl._wardrobeDetailsOnlyButtons or setmetatable({}, {
		__mode = "k"
	})
	self.ctrl._wardrobeDetailsOnlyButtons[button] = tipsOnly == true

	self.ctrl:refreshConsoleBarState()

	if tipsOnly then
		button.luaClick = showDetails

		return
	end

	local longPressFired = false

	function button.luaPress()
		longPressFired = false
	end

	function button.luaBeginLongPress()
		longPressFired = true

		showDetails()
	end

	function button.luaClick()
		if longPressFired then
			longPressFired = false

			return
		end

		self:onContentClicked(data)
		self:forceRenderSetList(wardrobe)
	end
end

function RightInfoComponent:openRelatedSuit(suitId)
	if not AppearanceSuitData[suitId] then
		return
	end

	local player = self.ctrl.components.player

	player:focusTab("APPEARANCE_CLOTHES")
	player.components.clothes:selectRelatedSuit(suitId)
end

function RightInfoComponent:renderSetList(list, itemId, wardrobe)
	local sets = {}
	local content = self.contentComponent
	local suitId = content:resolveSuitId(itemId)

	if suitId then
		local section = content:buildSection(itemId, content.SECTION_KIND.suit, content:buildSuitItems(suitId), self.isClothesSuit)

		section.title = not self.isClothesSuit and AppearanceRightInfoConfig.getText("belongingSuit") or nil
		section.suitId = not self.isClothesSuit and suitId or nil
		section.tipsOnly = self.isClothesSuit
		sets[#sets + 1] = section
	end

	if self.isClothesSuit then
		local peripherals = content:buildPeripheralItems(suitId)

		if #peripherals > 0 then
			local section = content:buildSection(itemId, content.SECTION_KIND.peripheral, peripherals, true)

			section.title = AppearanceRightInfoConfig.getText("peripherals")
			section.tipsOnly = true
			sets[#sets + 1] = section
		end

		local affinitySection = self:getAffinitySection(itemId)

		if affinitySection then
			sets[#sets + 1] = affinitySection
		end
	end

	local entity = self.avatarScene:getCurEntity()

	self.contentListWidth = list.rectTransform.rect.width

	function list.luaRenderItem(button, _, data)
		if data.kind == "affinity" then
			AppearanceWardrobeNewDetailLayout.privilege(button, list.rectTransform.rect.width)
			self:renderAffinitySection(button, data.data)

			return
		end

		local refs = button:GetComponent("ObjectReference")
		local items = refs:GetRefValue("listUList")
		local hasTitle = data.title ~= nil and data.title ~= ""

		items.colSpacing = content.CONTENT_COLUMN_SPACING

		local itemSize, columns, templateSize, template = AppearanceWardrobeNewDetailLayout.content(button, items, list.rectTransform.rect.width, hasTitle, data.suitId ~= nil)

		columns = columns or content.CONTENT_COLUMNS

		local section = content:buildSection(itemId, data.kind, data.allItems, data.allowCollapse, columns)

		data.data, data.collapsible, data.expanded = section.data, section.collapsible, section.expanded

		local drop = button.transform:Find("BtnDrop"):GetComponent("UButton")

		drop.luaClick = nil

		drop.gameObject:SetActiveEx(data.collapsible)

		local openSuit = data.suitId and function()
			self:openRelatedSuit(data.suitId)
		end or nil

		button.luaClick = openSuit
		button.transform:Find("Line/ImgBtn"):GetComponent("UButton").luaClick = openSuit

		button:TryChangePage("BtnDrop", data.expanded and 0 or 1)

		drop.transform:Find("Arrow").localEulerAngles = CS.UnityEngine.Vector3(0, 0, data.expanded and 180 or 0)

		if data.collapsible then
			function drop.luaClick()
				content:toggleSection(itemId, data.kind)
				self:forceRenderSetList(wardrobe)
			end
		end

		local title = refs:GetRefValue("txtNameUSDFText")

		title.gameObject:SetActiveEx(hasTitle)
		ClientTextUtils.setText(title, data.title)

		items.luaClick = nil
		items.colCount = columns
		items.ScrollType = CS.XGUI.EScrollType.None
		items.EnableDrag = false

		function items.luaRenderItem(itemButton, _, item)
			if template then
				AppearanceWardrobeNewDetailLayout.sizeContentItem(itemButton, itemSize, template, templateSize)
			else
				itemButton:SetSizeX(itemSize)
				itemButton:SetSizeY(itemSize)
			end

			self:renderContentItem(itemButton, item, data.tipsOnly, entity, wardrobe)
		end

		items:SetList(data.data)
	end

	list:SetList(sets)
end

function RightInfoComponent:isHairBodyPart(itemId)
	local config = AppearanceData[itemId]

	if not config or config.type ~= 3 then
		return false
	end

	if not config.points or #config.points == 0 then
		return false
	end

	return config.points[1] == AppearancePointEnum.Body
end

function RightInfoComponent:hasOtherHairPartsEquipped(entity)
	local otherHairPartSlots = {
		AppearancePointEnum.Fringe,
		AppearancePointEnum.Temples,
		AppearancePointEnum.Tail,
		AppearancePointEnum.Plait
	}

	for _, slotId in ipairs(otherHairPartSlots) do
		local configId = entity:getAppearanceConfigId(slotId, true)

		if configId and configId ~= 0 then
			return true
		end
	end

	return false
end

function RightInfoComponent:refreshClothesDesignButtons(entity)
	local suit = AppearanceSuitData[self.itemId]
	local config = AppearanceData[self.itemId]
	local clothes = suit and suit.appearanceList or config and config.type == 2 and {
		self.itemId
	}

	if not clothes and not self.designButtonsHiddenForClothes then
		return
	end

	local canDesign = not clothes or #clothes > 0 and entity ~= nil

	for _, clothesId in ipairs(clothes or {}) do
		local data = AppearanceData[clothesId]
		local slot = data and LuaUIUtils.getClothesPrimarySlot(clothesId)

		if not slot or not entity or entity:getAppearanceConfigId(slot, true, true) ~= clothesId then
			canDesign = false

			break
		end
	end

	local refs = self.view:getWardrobeRefs()

	for _, button in ipairs({
		refs.btnPresetUButton,
		refs.btnDesignUButton
	}) do
		local state = self.view.wardrobeButtonStates[button]

		state.designBlocked = not canDesign

		self.view:applyWardrobeButtonState(button)
		button.gameObject:SetActiveEx(canDesign and state.allowed and not state.blocked or false)
	end

	self.designButtonsHiddenForClothes = not canDesign

	self.view:refreshWardrobeDivider()
end

function RightInfoComponent:handleItemWearOrPreview(itemId, resId)
	if not itemId then
		return
	end

	AvatarUtils.cancelHairTie()

	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	local isClaimed = AppearanceOwnershipUtils.isOwned(pg.me, itemId)
	local appearanceConfig = AppearanceData[itemId]
	local jewelryConfig = AppearanceJewelryPetData[itemId]
	local ignoreSelectFirst = true
	local cameraPointId, cameraAppearanceId

	if appearanceConfig then
		local appearanceType = appearanceConfig.type

		if appearanceType == 1 then
			cameraPointId, cameraAppearanceId = self:handleJewelryWearOrPreview(entity, itemId, isClaimed)
		elseif appearanceType == 2 then
			self:handleClothesWearOrPreview(entity, itemId, isClaimed, appearanceConfig, function()
				self.ctrl:refreshPage(true, itemId)
				self:refreshClothesDesignButtons(entity)
			end)

			return
		elseif appearanceType == 3 then
			local isEquipped = self.avatarScene:checkPartItemExists(entity, resId)

			if isEquipped and self:isHairBodyPart(itemId) and self:hasOtherHairPartsEquipped(entity) then
				pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_HAIR_BODY_CANNOT_UNEQUIP"))

				return
			end

			cameraPointId, cameraAppearanceId = self:handleHairWearOrPreview(entity, itemId, isClaimed, appearanceConfig)
		end
	elseif jewelryConfig then
		self:handleJewelryWearOrPreview(entity, itemId, isClaimed)
	end

	self.ctrl:refreshPage(ignoreSelectFirst, itemId)

	if cameraPointId then
		self:focusAppearanceCamera(cameraPointId, cameraAppearanceId, appearanceConfig.type == 3)
	end
end

function RightInfoComponent:focusAppearanceCamera(pointId, appearanceId, isHair)
	if not self.avatarScene:applyAppearanceCamera(pointId, appearanceId) then
		if isHair then
			self.avatarScene:setAvatarCameraModeCloseHead()
		else
			self.avatarScene:setAvatarCameraModeFar()
		end
	end
end

function RightInfoComponent:handleClothesWearOrPreview(entity, itemId, isClaimed, config, onComplete)
	if not config or not config.points or #config.points == 0 then
		if onComplete then
			onComplete()
		end

		return
	end

	local slotId = LuaUIUtils.getClothesPrimarySlot(itemId) or config.points[1]
	local isPreview = not isClaimed

	local function finishWear(didChange, cameraAppearanceId)
		if didChange then
			self:refreshClothes(entity, isPreview)
		end

		if onComplete then
			onComplete()
		end

		if didChange then
			self:focusAppearanceCamera(slotId, cameraAppearanceId)
		end
	end

	local curClothesId = self.avatarScene:getCurClothesId(self.presetKey, slotId)

	if curClothesId == itemId then
		if isPreview then
			local data = AppearanceData[itemId] or {}

			if data.points then
				for _, point in ipairs(data.points) do
					entity:cancelCustomShowPreview(point)
				end
			end
		else
			entity:setCustomShow(itemId, false)
		end

		finishWear(true)
	elseif isPreview then
		entity:setCustomShowPreview(itemId, true)
		finishWear(true, itemId)
	else
		AvatarUtils.tryEquipClothesWithConflictConfirm(entity, itemId, false, function()
			local data = AppearanceData[itemId] or {}

			if data.points then
				for _, point in ipairs(data.points) do
					entity:cancelCustomShowPreview(point)
				end
			end

			entity:setCustomShow(itemId, true)
			finishWear(true, itemId)
		end)
	end
end

function RightInfoComponent:refreshClothes(entity, isPreview)
	local appearanceCustomizationComponent = entity and entity.appearanceCustomization

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		return
	end

	local modelView = entity.eModel.modelModelView

	appearanceCustomizationComponent.formModelComponent:prune(AppearanceData)

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Shoes do
		local clothesId = entity:getAppearanceConfigId(partId, true, true)
		local data = AppearanceData[clothesId]
		local resource = data and appearanceCustomizationComponent.formModelComponent:resolveResource(clothesId, data)

		ClientModelUtils.applyAppearancePart(entity, partId, clothesId, resource)
	end

	ClientModelUtils.refreshModels(entity, modelView)
	self:applyClothesStainForEntity(entity, isPreview)
end

function RightInfoComponent:applyClothesStainForEntity(entity, isPreview)
	if entity.previewOutfitId then
		ClientModelUtils.applyOutfitClothesStain(entity, entity.previewOutfitId)
	elseif isPreview and entity.customShowPreview and next(entity.customShowPreview) then
		AvatarUtils.applyEquippedClothesStain(entity, true, true)
	else
		ClientModelUtils.applyClothesStainInfo(entity, entity.curShow)
	end
end

function RightInfoComponent:handleHairWearOrPreview(entity, itemId, isClaimed, config)
	if not config or not config.points or #config.points == 0 then
		return
	end

	if not config.hairId then
		return
	end

	local hairSuitId = config.hairId
	local hairSuitConfig = AvatarHairSuitData[hairSuitId]

	if not hairSuitConfig then
		return
	end

	local slotId = config.points[1]
	local isPreview = not isClaimed
	local curHairSuitId = self.avatarScene:getCurHairSuitId(self.presetKey)
	local modifyCurrentHairSuit = curHairSuitId == hairSuitId
	local currentConfigId = entity:getAppearanceConfigId(slotId, true, true)
	local isEquipped = currentConfigId == itemId

	if not modifyCurrentHairSuit then
		self:equipHairSuit(entity, hairSuitId, isPreview)
	end

	local restoredWorldHair = false

	if isEquipped then
		if self:isHairBodyPart(itemId) then
			self.ctrl.model:clearCacheHairSuitId()

			restoredWorldHair = self:unEquipHairSuit(entity, hairSuitId)
		else
			self:unEquipHair(entity, itemId, slotId, isPreview)
		end
	else
		self:equipHair(entity, itemId, slotId, isPreview)
	end

	if restoredWorldHair then
		function entity.modelPartModelAllLoaded()
			if entity.applyPlayerHairCustomData then
				entity:applyPlayerHairCustomData()
			end

			entity.modelPartModelAllLoaded = nil
		end

		self:refreshHair(entity, false)
	else
		self:refreshHair(entity, isPreview)
	end

	if not modifyCurrentHairSuit and not isPreview then
		AvatarUtils.applyHairPresetOrRuntimeDefault(hairSuitId, CallbackHandler(self, "refreshHairByCustom"))
	end

	return slotId, not isEquipped and itemId or nil
end

function RightInfoComponent:unEquipHair(entity, configId, slotId, isPreview)
	if isPreview then
		entity:cancelCustomShowPreview(slotId)
	else
		entity:cancelCustomShowPreview(slotId)
		entity:setCustomShow(configId, false, slotId)
	end
end

function RightInfoComponent:unEquipHairSuit(entity, hairSuitId)
	local worldCustomShow = pg.me.curShow and pg.me.curShow.customShow or {}
	local worldHairSuitId = LuaUIUtils.tryGetHairSuitId(worldCustomShow)

	if hairSuitId and worldHairSuitId and hairSuitId == worldHairSuitId then
		for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			entity:cancelCustomShowPreview(partId)

			local configId = entity:getAppearanceConfigId(partId)

			if configId and configId ~= 0 then
				entity:setCustomShow(configId, false, partId)
			end
		end

		return false
	end

	local hairSuitInfo = worldHairSuitId and AvatarHairSuitData[worldHairSuitId] or {}

	if hairSuitInfo.assetId then
		pg.global.avatarMgr.avatarHair:OnHairSuitChanged(nil, hairSuitInfo.assetId)
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		entity:cancelCustomShowPreview(partId)
		entity:cancelCustomShow(partId, true)

		local worldConfigId = worldCustomShow[partId]

		if worldConfigId and worldConfigId ~= 0 then
			entity:setCustomShow(worldConfigId, true, partId)
		end
	end

	if entity.curShow and pg.me.curShow then
		if not entity.curShow.customShow then
			entity.curShow.customShow = {}
		end

		if not entity.curShow.hairInfo then
			entity.curShow.hairInfo = {}
		end

		for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			entity.curShow.customShow[partId] = worldCustomShow[partId]

			if pg.me.curShow.hairInfo then
				entity.curShow.hairInfo[partId] = pg.me.curShow.hairInfo[partId]
			end
		end
	end

	return true
end

function RightInfoComponent:equipHairSuit(entity, suitId, isPreview)
	local modelInfo = entity.eModel.modelModelViewModelInfo
	local oldAssetId = modelInfo:GetOriginHairAssetId()
	local modelSuitId = self.avatarScene:getCurHairSuitId(self.presetKey)
	local modelSuitInfo = modelSuitId and AvatarHairSuitData[modelSuitId] or nil
	local currentAssetId = modelSuitInfo and modelSuitInfo.assetId
	local partItems = LuaUIUtils.getAllPartInSuit(suitId, oldAssetId, currentAssetId)
	local hairSuitInfo = AvatarHairSuitData[suitId] or {}
	local newAssetId = hairSuitInfo.assetId

	if newAssetId then
		pg.global.avatarMgr.avatarHair:OnHairSuitChanged(nil, newAssetId)
	end

	if isPreview then
		for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			entity:cancelCustomShowPreview(partId)

			local newConfigId = partItems[partId]

			if newConfigId and newConfigId ~= 0 then
				entity:setCustomShowPreview(newConfigId, true, partId)
			end
		end
	else
		for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			entity:cancelCustomShowPreview(partId)
			entity:cancelCustomShow(partId, true)

			local newConfigId = partItems[partId]

			if newConfigId and newConfigId ~= 0 then
				entity:setCustomShow(newConfigId, true, partId)
			end
		end
	end
end

function RightInfoComponent:equipHair(entity, configId, slotId, isPreview)
	if isPreview then
		entity:setCustomShowPreview(configId, true, slotId)
	else
		entity:cancelCustomShowPreview(slotId)
		entity:setCustomShow(configId, true, slotId)
	end
end

function RightInfoComponent:refreshHairByCustom()
	AvatarUtils.refreshHairByCustom()
end

function RightInfoComponent:refreshHair(entity, isPreview)
	AvatarUtils.cancelHairTie()

	local modelView = entity.eModel.modelModelView

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = entity:getAppearanceConfigId(partId, isPreview)
		local data = AppearanceData[configId]

		ClientModelUtils.applyAppearancePart(entity, partId, configId, data and data.res)
	end

	ClientModelUtils.refreshModels(entity, modelView)
end

function RightInfoComponent:handleJewelryWearOrPreview(entity, itemId, isClaimed)
	local isPreview = not isClaimed
	local isEquipped, equippedSlotId = self:isAccessoryEquipped(entity, itemId)

	if isEquipped then
		isPreview = isPreview or entity:getAppearanceConfigId(equippedSlotId, false, true) ~= itemId

		self:unEquipAccessory(entity, equippedSlotId, itemId, isPreview)

		return equippedSlotId
	end

	local suitId = self.avatarScene:getCurSuitId(self.presetKey)
	local suit = suitId and AppearanceSuitData[suitId]
	local suitJewelry = {}

	for _, id in ipairs(suit and suit.jewelryList or {}) do
		suitJewelry[id] = true
	end

	local previewSlotId, emptySlotId, replaceSlotId

	for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		if pg.me.curShow.customShow[slotId] ~= nil and not LuaUIUtils.isAppearancePointHidden(slotId) then
			local equippedId = entity:getAppearanceConfigId(slotId, false, true)
			local shownId = entity:getAppearanceConfigId(slotId, true, true)
			local hasEquipped = equippedId and equippedId ~= 0
			local hasShown = shownId and shownId ~= 0
			local previewId = entity.customShowPreview and entity.customShowPreview[slotId]
			local protected = suitJewelry[equippedId] or suitJewelry[shownId]

			if not protected and previewId and previewId ~= 0 and previewId ~= equippedId then
				previewSlotId = slotId

				break
			elseif not hasEquipped and not hasShown then
				emptySlotId = emptySlotId or slotId
			elseif not protected then
				replaceSlotId = replaceSlotId or slotId
			end
		end
	end

	local targetSlotId = previewSlotId or emptySlotId or replaceSlotId

	if not targetSlotId then
		return
	end

	if isPreview then
		entity:setCustomShowPreview(itemId, true, targetSlotId)
	else
		entity:cancelCustomShowPreview(targetSlotId)
		entity:setCustomShow(itemId, true, targetSlotId)
	end

	self:refreshAccessory(entity)
	entity:refreshAppearanceFunction()

	return targetSlotId, itemId
end

function RightInfoComponent:isAccessoryEquipped(entity, accessoryId)
	for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		local id = entity:getAppearanceConfigId(slotId, true, true)

		if id == accessoryId then
			return true, slotId
		end
	end

	return false
end

function RightInfoComponent:unEquipAccessory(entity, slotId, accessoryId, isPreview)
	if isPreview then
		entity:cancelCustomShowPreview(slotId)
	else
		entity:setCustomShow(accessoryId, false, slotId)
	end

	self:refreshAccessory(entity)
end

function RightInfoComponent:refreshAccessory(entity)
	local avatarMakeup = pg.global.avatarMgr.avatarMakeup

	if avatarMakeup and NotNil(avatarMakeup) then
		avatarMakeup:InitAnimBoneToRootMatrixes()
	end

	local modelView = entity.eModel.modelModelView

	modelView.modelInfo:RemoveAllAttach()

	local attachList = {}

	for partId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		local accessoryId = entity:getAppearanceConfigId(partId, true, true)
		local reactionKey = ClientModelUtils.selectAppearanceAccessory(entity, partId, accessoryId)

		if accessoryId and accessoryId ~= 0 then
			attachList[#attachList + 1] = {
				accessoryId = accessoryId,
				reactionKey = reactionKey
			}
		end
	end

	ClientModelUtils.refreshModels(entity, modelView)

	for _, attachInfo in ipairs(attachList) do
		self:refreshAttachByServer(attachInfo.accessoryId, attachInfo.reactionKey)
	end
end

function RightInfoComponent:refreshAttachByServer(accessoryId, reactionKey)
	local avatarMgr = pg.global.avatarMgr
	local lastInfoStr = pg.me.jewelryLastInfos[accessoryId]

	if not reactionKey or not lastInfoStr then
		return
	end

	local jewelryInfo = AppearanceJewelryInfo.new()

	jewelryInfo:toTable(accessoryId, lastInfoStr)

	local overrideResId = jewelryInfo.colorJewelryId == 0 and "" or ColorJewelryData[jewelryInfo.colorJewelryId].res

	avatarMgr.avatarMakeup:RefreshAttachByServer(reactionKey, jewelryInfo, overrideResId)
end

function RightInfoComponent:checkAccessoryExists(entity, itemId)
	if not entity or not itemId then
		return false
	end

	if not entity.getAppearanceConfigId then
		return false
	end

	for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		local configId = entity:getAppearanceConfigId(slotId, true, true)

		if itemId == configId then
			return true
		end
	end

	return false
end

function RightInfoComponent:onShow()
	local selection = self._temporaryCountDownSelection

	if selection then
		self:refreshTemporaryCountDown(selection.widget, selection.countDown, selection.data)
	end

	if not self.optionsSuspended then
		return
	end

	self.optionsSuspended = false

	self:onSuitFormSwitchChanged()

	if NotNil(self.optionWidget) then
		self:refreshCutFormList(self.optionWidget)
	end

	if self.optionComponent then
		self.optionComponent:onShow()
	end
end

function RightInfoComponent:onVisibleChange(visible)
	if visible then
		self:onShow()
	else
		self:onHide()
	end
end

function RightInfoComponent:onHide()
	self:resetPrivilegePreview()
	self:clearTemporaryCountDown(true)

	self.optionsSuspended = true

	if self.optionComponent then
		self.optionComponent:onHide()
	end
end

function RightInfoComponent:onDestroy()
	self:restoreFaceDescriptionLayout()
	self:clearTemporaryCountDown()

	self.optionWidget = nil

	if NotNil(self.faceDesignButton) then
		self.faceDesignButton.luaClick = nil
	end

	self.faceDesignButton = nil

	for _, field in ipairs({
		"faceDeleteButton",
		"faceRenameButton"
	}) do
		if NotNil(self[field]) then
			self[field].luaClick = nil
		end

		self[field] = nil
	end

	self.faceOption = nil

	for _, button in pairs(self.tabGroup or {}) do
		if NotNil(button) then
			button.luaClick = nil
		end
	end

	self.tabGroup = nil
	self.cutUIState = nil
	self.refreshCallback = nil
	self.discountCommodityId = nil
	self.discountCoupon = nil
	self.avatarScene = nil

	UIComponent.onDestroy(self)
end

return RightInfoComponent
