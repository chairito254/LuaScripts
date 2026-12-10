-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioImport\\PhotographyStudioImportCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemData = require("Data.item_data")
local UIConst = require("Const.UIConst")
local PhotoStudioImportUtils = require("Utils.PhotographyStudioImportUtils")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local PhotographyStudioImportSaveUtils = require("Utils.PhotographyStudioImportSaveUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local Utils = require("Common.Utils.Utils")
local ClientConst = require("Const.ClientConst")
local TimerManager = require("Core.Timer.TimerManager")
local NoticeDef = require("Common.NoticeDef")
local MessageName = require("Const.MessageName")
local PhotographyStudioShoppingCartComponent = require("Guis.Panels.PhotographyStudioImport.Component.PhotographyStudioShoppingCartComponent")
local PhotographyStudioPlanComponent = require("Guis.Panels.PhotographyStudioImport.Component.PhotographyStudioPlanComponent")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local PhotographyStudioImportCtrl = Class.LightClass("PhotographyStudioImportCtrl", UICtrl)

PhotographyStudioImportCtrl.messages = {
	[MessageName.CURRENCY_CHANGE] = {
		"onInventoryChanged",
		true
	},
	[MessageName.MONEY_COUNT_CHANGE] = {
		"onInventoryChanged",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"onInventoryChanged",
		true
	},
	[MessageName.ITEM_CONDITION_CONVERT_CHANGED] = {
		"onInventoryChanged",
		true
	}
}

local STATE_TEXT = {
	[PhotoStudioImportUtils.ItemState.NOT_BUY] = "SHOP_CART_LOCK",
	[PhotoStudioImportUtils.ItemState.HAVE] = "COMMODITY_STATE_POSSESS"
}
local ASSET_TAG_STATE = {
	[PhotographyAssetRedDotUtils.AssetType.Filter] = 0,
	[PhotographyAssetRedDotUtils.AssetType.DIY] = 1,
	[PhotographyAssetRedDotUtils.AssetType.PlayerPose] = 2
}

function PhotographyStudioImportCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.openInfo = info
	self.sourceContent = PhotoStudioImportUtils.normalizeSourceContent(self.openInfo.sourceContent)
	self.sourceStudioUid = self.openInfo.sourceStudioUid
	self.targetStudioUid = self.openInfo.targetStudioUid
	self.studioComponent = self.openInfo.studioComponent
	self.savedStudioUid = nil
	self.currencyItemIds = {}
	self.previewDIYObjs = {}
	self.previewPlayerData = nil
	self.isDestroyed = false
end

function PhotographyStudioImportCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	function self.view.listItemUList.luaRenderItem(button, _, data)
		self:renderSection(button, data)
	end
end

function PhotographyStudioImportCtrl:renderSection(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local listUList = objectReference:GetRefValue("listUList")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(data.titleKey))

	function listUList.luaRenderItem(itemButton, _, itemData)
		self:renderItem(itemButton, itemData)
	end

	listUList:SetList(data.items)
end

function PhotographyStudioImportCtrl:refreshCurrencyList()
	LuaUIUtils.setTopCurrencyItemList(self.view.listCurrencyUList, nil, self.currencyItemIds)
end

function PhotographyStudioImportCtrl:onInventoryChanged()
	self:refreshCurrencyList()

	local shoppingCartComponent = self.shoppingCartComponent

	if shoppingCartComponent and shoppingCartComponent.cartItems and not shoppingCartComponent.isBuying then
		shoppingCartComponent:refreshPriceList()
	end
end

function PhotographyStudioImportCtrl:renderItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local itemIconUImage = objectReference:GetRefValue("itemIconUImage")
	local iconMoneyUImage = objectReference:GetRefValue("iconMoneyUImage")
	local costUSDFText = objectReference:GetRefValue("costUSDFText")
	local txtStateUSDFText = objectReference:GetRefValue("txtStateUSDFText")
	local imgGetUWidget = objectReference:GetRefValue("imgGetUWidget")
	local dyeUWidget = objectReference:GetRefValue("dyeUWidget")
	local itemUButton = objectReference:GetRefValue("itemUButton")
	local itemConfig = ItemData[data.id]

	function itemUButton.luaClick()
		if itemConfig then
			LuaUIUtils.onRewardItemClick(itemUButton, data)
		else
			pg.global.ui:open(UIConst.UI_ID_SIMPLE_TEXT_TIP, {
				targetRect = itemUButton,
				infoText = data.name or pg.getGameString("APPEARANCE_OUTFIT")
			})
		end
	end

	local quality = data.kind == PhotographyAssetRedDotUtils.AssetType.Background and 7 or itemConfig and itemConfig.quality or 0

	button:TryChangePage("Quality", quality)
	button:TryChangePage("TagState", ASSET_TAG_STATE[data.kind] or 3)

	itemIconUImage.url = data.icon

	imgGetUWidget:SetActive(data.previewSelected == true)
	dyeUWidget:SetActive(data.hasDye == true)

	local hasCost = data.state == PhotoStudioImportUtils.ItemState.MONEY or data.state == PhotoStudioImportUtils.ItemState.NOT_MONEY

	iconMoneyUImage.gameObject:SetActiveEx(hasCost)
	costUSDFText.gameObject:SetActiveEx(hasCost)

	if hasCost then
		iconMoneyUImage.url = LuaUIUtils.getIconByItemId(data.costItemId)

		ClientTextUtils.setText(costUSDFText, data.costNum)
	else
		ClientTextUtils.setText(txtStateUSDFText, pg.getGameString(STATE_TEXT[data.state]))
	end

	button:TryChangePage("TxtState", data.state)
end

function PhotographyStudioImportCtrl:renderLeftPreview(cartItems)
	local previewItemIds = {}

	for _, cartItem in ipairs(cartItems or EMPTY_TABLE) do
		local selected = cartItem.mainSelected ~= false and cartItem.main.state ~= PhotoStudioImportUtils.ItemState.NOT_BUY

		for _, item in ipairs(cartItem.partItems or EMPTY_TABLE) do
			previewItemIds[item.id] = selected
		end

		for _, itemId in ipairs(cartItem.sourceIds or EMPTY_TABLE) do
			previewItemIds[itemId] = selected
		end
	end

	local sections = PhotoStudioImportUtils.buildSections(self.sourceContent)

	for _, section in ipairs(sections) do
		for _, item in ipairs(section.items) do
			item.previewSelected = previewItemIds[item.id]

			if item.previewSelected == nil then
				item.previewSelected = item.owned == true
			end
		end
	end

	for index = #sections, 1, -1 do
		if #sections[index].items == 0 then
			table.remove(sections, index)
		end
	end

	self.previewSections = sections

	self.view.listItemUList:SetList(sections)
end

function PhotographyStudioImportCtrl:applySourcePreview(cartItems, ownedOnly)
	if not self.studioComponent or not self.sourceContent then
		return
	end

	local scene = self.studioComponent:getAvatarScene()

	if not scene then
		return
	end

	local entityId = scene:getCurEntityId()

	if not self.previewPlayerData then
		local settings = {}
		local ok, customData = pcall(AvatarUtils.getCustomDataStringForSave)

		if ok and not string.isNilOrEmpty(customData) then
			settings.avatarConfig = compressToStr(customData)
		end

		self.previewPlayerData = PhotographyStudioUtils.buildStudioPreviewPlayerData(nil, scene:getEntity(entityId), settings)
	end

	local previewContent = PhotoStudioImportUtils.buildPreviewContent(self.sourceContent, cartItems, ownedOnly, self.previewPlayerData)

	if not previewContent then
		return
	end

	local owner = PhotoStudioImportUtils.getSourceOwner(previewContent)
	local common = scene:applyPhotographyStudioFullPreview(self.sourceStudioUid, previewContent, {
		ignoreUnlock = true,
		showAllPlayers = true,
		mainPlayerUid = previewContent.masterUid,
		mainEntityId = entityId,
		mainPlayerData = owner
	})

	self.previewDIYObjs = PhotographyStudioUtils.renderReadonlyDIY(self.view, self.view.dIYPreviewRootRectTransform, common.diyInfo, self.previewDIYObjs, true)
end

function PhotographyStudioImportCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local sourceOwner = PhotoStudioImportUtils.getSourceOwner(self.sourceContent)

	if PhotoStudioImportUtils.isSourceBodyDifferent(sourceOwner) then
		pg.global.ui.tips:showTextTip(pg.getGameString("PHOTOGRAPHY_STUDIO_APPLY_MISMATCH"))
	end

	self.view.widget:TryChangePage("RightPng", 1)

	function self.openInfo.onShoppingCartSelectionChanged(cartItems)
		self:renderLeftPreview(cartItems)
		self:applySourcePreview(cartItems, false)
	end

	function self.openInfo.onShoppingCartPurchased(cartItems)
		self.planCartItems = cartItems

		self:showPlan()
	end

	function self.openInfo.onPlanConfirmed(planSections)
		self:savePlans(planSections)
	end

	local cartItems = PhotoStudioImportUtils.buildShoppingCart(self.sourceContent)

	self:renderLeftPreview(cartItems)

	self.currencyItemIds = PhotoStudioImportUtils.getCurrencyItemIds(self.sourceContent, cartItems)

	self:refreshCurrencyList()

	if #cartItems == 0 then
		self.planCartItems = cartItems

		self:showPlan()

		return
	end

	self:applySourcePreview(cartItems, false)

	if self.shoppingCartComponent then
		self.shoppingCartComponent:refresh(self.sourceContent, cartItems)
		self.shoppingCartComponent:show()
	else
		self.view.nodeShoppingUContainer:LoadDefaultUrlManually(function(content)
			if self.isDestroyed then
				return
			end

			self.shoppingCartComponent = PhotographyStudioShoppingCartComponent.new(self, content, self.openInfo)

			self.shoppingCartComponent:refresh(self.sourceContent, cartItems)
			self.shoppingCartComponent:show()
		end)
	end
end

function PhotographyStudioImportCtrl:showPlan()
	self.view.widget:TryChangePage("RightPng", 0)
	self:applySourcePreview(self.planCartItems, true)

	if self.planComponent then
		self.planComponent:refresh(self.sourceContent)
		self.planComponent:show()

		return
	end

	self.view.nodePlanUContainer:LoadDefaultUrlManually(function(content)
		if self.isDestroyed then
			return
		end

		self.planComponent = PhotographyStudioPlanComponent.new(self, content, self.openInfo)

		self.planComponent:refresh(self.sourceContent)
	end)
end

function PhotographyStudioImportCtrl:setPlanSaving(saving)
	self.view.btnBackUButton.interactable = not saving
	self.planComponent.btnCloseUButton.interactable = not saving

	self.planComponent:setSaving(saving)
end

function PhotographyStudioImportCtrl:savePlans(planSections)
	if self.saveTask or not self.planComponent:canConfirm() then
		return
	end

	local scene = self.studioComponent:getAvatarScene()
	local previewPlayerData = scene and scene:getPhotographyStudioMainPlayerPreviewData()
	local prepared, task, tip = pcall(PhotographyStudioImportSaveUtils.prepare, self.sourceContent, planSections, previewPlayerData)

	if not prepared or not task then
		if prepared and tip then
			pg.global.ui.tips:showTextTip(pg.getGameString(tip))
		else
			pg.global.showBubbleMessage(NoticeDef.APPEARANCE_FAIL)
		end

		return
	end

	self.saveTask = task

	self:setPlanSaving(true)
	self:startPlanSave(task)
end

function PhotographyStudioImportCtrl:startPlanSave(task)
	if self.isDestroyed or self.saveTask ~= task then
		return
	end

	if pg.me ~= task.player or not task:checkCosts() then
		task:cancel()

		self.saveTask = nil

		self:setPlanSaving(false)
		pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))

		return
	end

	self:capturePlanPhoto(function(sprite)
		if self.isDestroyed or self.saveTask ~= task then
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		if IsNil(sprite) then
			task:cancel()

			self.saveTask = nil

			self:setPlanSaving(false)
			pg.global.ui.tips:showTextTip(pg.getGameString("VERIFY_PIC_UPLOAD_FAIL"))

			return
		end

		task:start(sprite, function(success, errorTip)
			if self.isDestroyed or self.saveTask ~= task then
				return
			end

			self.saveTask = nil

			self.planComponent:invalidatePresetPhotos(task.savedPhotos)
			self:setPlanSaving(false)

			if success then
				self.savedStudioUid = task.savedStudioUid

				pg.game.audio:triggerEvent("SFX_UI_Appearance_Save")
				pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_SAVE_SUCCESS"))
				self:close()
			elseif errorTip then
				pg.global.ui.tips:showTextTip(pg.getGameString(errorTip))
			else
				pg.global.showBubbleMessage(NoticeDef.APPEARANCE_FAIL)
			end
		end)
	end)
end

function PhotographyStudioImportCtrl:capturePlanPhoto(callback)
	local photoLogo = pg.global.ui.photoLogo

	if photoLogo and photoLogo.view then
		self:capturePlanPhotoWithLogo(photoLogo, callback)

		return
	end

	self.ownsPhotoLogo = true

	pg.global.ui:open(UIConst.UI_ID_PHOTO_LOGO, nil, function()
		if self.isDestroyed then
			pg.global.ui:close(UIConst.UI_ID_PHOTO_LOGO)

			return
		end

		self:capturePlanPhotoWithLogo(pg.global.ui.photoLogo, callback)
	end)
end

function PhotographyStudioImportCtrl:capturePlanPhotoWithLogo(photoLogo, callback)
	local view, objects = self.view, self.previewDIYObjs
	local restored, finished, timeout = false, false

	local function restore()
		if restored then
			return
		end

		restored = true

		if timeout then
			TimerManager.removeTimer(timeout)

			timeout = nil
		end

		for _, obj in pairs(objects) do
			if NotNil(obj) and NotNil(view.dIYPreviewRootRectTransform) then
				obj.transform:SetParent(view.dIYPreviewRootRectTransform, false)
			end
		end

		photoLogo:hideLogo()
		pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.PRESET_SNAPSHOT)
		pg.game.input:setEnabledViewCtrl(true, ClientConst.ViewControl.PRESET_SNAPSHOT)

		self.restoreCaptureUI = nil
	end

	local function finish(sprite)
		if finished then
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		finished = true

		restore()
		callback(sprite)
	end

	function self.restoreCaptureUI()
		finished = true

		restore()
	end

	local ok = pcall(function()
		pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.PRESET_SNAPSHOT, {
			[UIConst.UI_ID_PHOTO_LOGO] = true
		})
		pg.game.input:setEnabledViewCtrl(false, ClientConst.ViewControl.PRESET_SNAPSHOT)
		photoLogo:hideLogo()

		for _, obj in pairs(objects) do
			if NotNil(obj) then
				obj.transform:SetParent(photoLogo.view.transform, false)
			end
		end

		timeout = TimerManager.addTimer(10, function()
			finish(nil)
		end)

		Utils.capturePhoto(finish)
	end)

	if not ok then
		finish(nil)
	end
end

function PhotographyStudioImportCtrl:onDestroy()
	self.isDestroyed = true

	if self.restoreCaptureUI then
		self.restoreCaptureUI()
	end

	if self.saveTask then
		self.saveTask:cancel()

		self.saveTask = nil
	end

	if self.ownsPhotoLogo then
		pg.global.ui:close(UIConst.UI_ID_PHOTO_LOGO)

		self.ownsPhotoLogo = nil
	end

	PhotographyStudioUtils.clearReadonlyDIY(self.view, self.previewDIYObjs)

	self.previewDIYObjs = nil
	self.shoppingCartComponent = nil
	self.planComponent = nil
	self.openInfo.onShoppingCartPurchased = nil
	self.openInfo.onShoppingCartSelectionChanged = nil
	self.openInfo.onPlanConfirmed = nil
	self.previewPlayerData = nil

	if self.studioComponent then
		if self.savedStudioUid then
			if self.studioComponent:selectStudioByUid(self.savedStudioUid) then
				self.studioComponent:playStudioAppliedEffect(self.savedStudioUid)
			end
		else
			self.studioComponent:previewSelectedStudio()
		end
	end

	UICtrl.onDestroy(self)
end

return PhotographyStudioImportCtrl
