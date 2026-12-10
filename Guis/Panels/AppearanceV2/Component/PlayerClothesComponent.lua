-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\PlayerClothesComponent.lua

local AppearanceOwnershipUIUtils = require("Utils.AppearanceOwnershipUIUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Class = require("Core.Framework.Class")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("CreatePlayerCtrl")
local Utils = require("Common.Utils.Utils")
local RedDotConst = require("Const.RedDotConst")
local UIComponent = require("Guis.Helper.UIComponent")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local ClientModelUtils = require("Utils.ClientModelUtils")
local WorkShopCostumeDesignComponent = require("Guis.Panels.WorkShopDesign.Component.WorkShopCostumeDesignComponent")
local AppearanceData = require("Data.appearance_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local CommonSwitch = require("Common.CommonSwitch")
local AppearancePointData = require("Data.appearance_point_data")
local AvatarPresetData = require("Data.avatar_preset_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AppearanceSuitData = require("Data.appearance_suit_data")
local ItemData = require("Data.item_data")
local Const = require("Common.Const.Const")
local FunctionEnum = require("Data.function_unlock_enum")
local TimerManager = require("Core.Timer.TimerManager")
local PlayerClothesComponent = Class.LightClass("PlayerClothesComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")

function PlayerClothesComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.nameUText = self.objectReference:GetRefValue("nameUText")
	self.designUButton = self.objectReference:GetRefValue("designUButton")
	self.titleUButton = self.objectReference:GetRefValue("titleUButton")
	self.operationUList = self.objectReference:GetRefValue("operationUList")
	self.cancelUButton = self.objectReference:GetRefValue("cancelUButton")
	self.saveUButton = self.objectReference:GetRefValue("saveUButton")
	self.detailsUBaseText = self.objectReference:GetRefValue("detailsUBaseText")
	self.workshopUButton = self.objectReference:GetRefValue("workshopUButton")
	self.btnFashionValueIconUButton = self.objectReference:GetRefValue("btnFashionValueIconUButton")
	self.btnFashionValue = self.objectReference:GetRefValue("btnFashionValue")
	self.rootUComponent = self.ctrl.rootUComponent
	self.sourceUList = self.ctrl.sourceUList
	self.presetTitleUBaseText = self.ctrl.presetTitleUBaseText
	self.presetNumUBaseText = self.ctrl.presetNumUBaseText
	self.presetUList = self.ctrl.presetUList
	self.presetPartUList = self.ctrl.presetPartUList
end

function PlayerClothesComponent:initView()
	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)
	self.slotOptionComponent = self.ctrl.slotOptionComponent
	self.presetKey = self.ctrl.curPresetKey
end

function PlayerClothesComponent:addListener()
	function self.workshopUButton.luaClick()
		if not CommonSwitch.APPEARANCE_CLOTH_STAIN then
			pg.global.showBubbleMessageRaw(pg.getGameString("CLOTH_STAIN_NOT_VALID_YET"), 3)

			return
		end

		if not pg.me:checkFunctionUnlock(FunctionEnum.APPEARANCE_COSTUME_CUSTOM) then
			pg.global.showBubbleMessageRaw(LuaUIUtils.getFunctionUnlockDesc(FunctionEnum.APPEARANCE_COSTUME_CUSTOM, true), 3)

			return
		end

		local slotData = self.slotOptionComponent.slotUList.selectedItem
		local optionData = self.slotOptionComponent.optionUList.selectedItem

		if optionData and not AppearanceOwnershipUIUtils.checkCanCustomize(pg.me, optionData.clothesId or optionData.suitId or optionData.itemId) then
			return
		end

		if self:isSuit(slotData) then
			pg.global.ui:open(UIConst.UI_ID_WORKSHOP_DESIGN, {
				type = AvatarUtils.DESIGN_TYPE.COSTUME,
				component = WorkShopCostumeDesignComponent
			})
		else
			local entity = self.avatarScene:getCurEntity()
			local checkInitState = AvatarUtils.applyClothesPreset(entity, slotData.slotId, optionData.clothesId)

			if checkInitState then
				pg.global.ui:open(UIConst.UI_ID_WORKSHOP_COSTUME_STAIN, {
					mode = 1,
					clothId = optionData.clothesId,
					slotId = slotData.slotId
				})
			else
				pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_CLOTH_INIT_FAIL"), 3)
			end
		end
	end
end

function PlayerClothesComponent:removeListener()
	return
end

function PlayerClothesComponent:onDestroy()
	UIComponent.onDestroy(self)

	self.slotOptionComponent = nil
	self.avatarScene = nil
end

function PlayerClothesComponent:getSlotListEquippedSuitId()
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return nil
	end

	return LuaUIUtils.tryGetEquippedSuitId(entity, entity.customShow)
end

function PlayerClothesComponent:getSlotListEquippedClothesId(slotId)
	local entity = self.avatarScene:getCurEntity()

	if not entity or not slotId then
		return nil
	end

	local clothesId = entity:getAppearanceConfigId(slotId, false)

	if not clothesId or clothesId == 0 then
		return nil
	end

	if not LuaUIUtils.isClothesBelongToSlot(clothesId, slotId) then
		return nil
	end

	return clothesId
end

function PlayerClothesComponent:resolveForceFirstClothesId(itemId, isSuit)
	if not itemId or itemId == 0 then
		return nil
	end

	local info

	if isSuit then
		info = LuaUIUtils.getSuitInfo(pg.me, itemId, false)
	else
		if not LuaUIUtils.getClothesPrimarySlot(itemId) then
			return nil
		end

		info = LuaUIUtils.getClothesInfo(pg.me, itemId)
	end

	if info and info.claimed then
		return itemId
	end

	return nil
end

function PlayerClothesComponent:focusAppearanceCamera(slotId, appearanceId)
	if self.refreshingAppearanceCamera then
		return
	end

	local presetCameraId

	if slotId == nil and appearanceId == nil then
		presetCameraId = AppearanceVariableData.CLOTHES_CAMERA_PRESET_ID
	end

	if not self.avatarScene:applyAppearanceCamera(slotId, appearanceId, presetCameraId) then
		self.avatarScene:setAvatarCameraModeFar()
	end
end

function PlayerClothesComponent:onEnterPage()
	self:addListener()
	self:initSlotList()

	local slot0 = self.slotOptionComponent:getSlotData(0)
	local visualId = self.avatarScene:getCurSuitId(self.presetKey) or slot0 and (slot0.clothesId or slot0.suitId)
	local forceFirstId = self:resolveForceFirstClothesId(visualId, true) or self:resolveForceFirstClothesId(visualId, false) or self:resolveForceFirstClothesId(slot0 and (slot0.clothesId or slot0.suitId), slot0 and self:isSuit(slot0))

	self:initOptionList(forceFirstId)
	self.slotOptionComponent:setFilterRule()
	self.slotOptionComponent:reset()
	self.slotOptionComponent.slotUList:SelectItem(0)

	local cameraSlot = self.slotOptionComponent.slotUList.selectedItem

	self:focusAppearanceCamera(cameraSlot and cameraSlot.slotId)
	self:setEnterRightInfo()
end

function PlayerClothesComponent:setEnterRightInfo()
	local slotData = self.slotOptionComponent.slotUList.selectedItem or self.slotOptionComponent:getSlotData(0)

	if not slotData then
		return
	end

	self:selectWornOptionInList(slotData)
end

function PlayerClothesComponent:selectWornOptionInList(slotData, skipRightInfo)
	local optionUList = self.slotOptionComponent.optionUList
	local targetId

	if self:isSuit(slotData) then
		targetId = self.avatarScene:getCurSuitId(self.presetKey)
	else
		targetId = self.avatarScene:getCurClothesId(self.presetKey, slotData.slotId)
	end

	if not targetId or targetId == 0 then
		optionUList:DeselectAll()

		if not skipRightInfo then
			self:refreshPageUnEquip()
		end

		return
	end

	for index = 0, optionUList.itemCount - 1 do
		local optionData = optionUList:GetData(index)

		if optionData and (optionData.suitId == targetId or optionData.clothesId == targetId or optionData.itemId == targetId) then
			optionUList:SelectItem(index)

			if not skipRightInfo then
				self:refreshPageEquip(optionData)
			end

			return
		end
	end

	if skipRightInfo then
		return
	end

	local cData

	if self:isSuit(slotData) then
		cData = LuaUIUtils.getSuitInfo(pg.me, targetId, true)
	else
		cData = LuaUIUtils.getClothesInfo(pg.me, targetId)
	end

	if cData then
		self:refreshPageEquip(cData)
	else
		self:refreshPageUnEquip()
	end
end

function PlayerClothesComponent:refreshPage(...)
	local refreshing = self.refreshingAppearanceCamera

	self.refreshingAppearanceCamera = true

	self:refreshPageContent(...)

	self.refreshingAppearanceCamera = refreshing
end

function PlayerClothesComponent:refreshPageContent(ignoreSelectFirst, itemId)
	local keepSlotIndex = ignoreSelectFirst and self.slotOptionComponent.slotUList.selectedIndex or nil

	self:initSlotList(ignoreSelectFirst, itemId, keepSlotIndex)

	local slotData = self.slotOptionComponent.slotUList.selectedItem or self.slotOptionComponent:getSlotData(0)
	local forceFirstId

	if slotData then
		local isSuit = self:isSuit(slotData)

		if isSuit then
			forceFirstId = self.avatarScene:getCurSuitId(self.presetKey) or slotData.suitId
		else
			forceFirstId = self.avatarScene:getCurClothesId(self.presetKey, slotData.slotId) or slotData.clothesId
		end

		forceFirstId = self:resolveForceFirstClothesId(forceFirstId, isSuit) or self:resolveForceFirstClothesId(isSuit and slotData.suitId or slotData.clothesId, isSuit)
	end

	if itemId and forceFirstId == itemId then
		forceFirstId = self:resolveForceFirstClothesId(itemId, slotData and self:isSuit(slotData))
	end

	self:initOptionList(forceFirstId, nil, ignoreSelectFirst)
	self.slotOptionComponent:setFilterRule()
	self.slotOptionComponent:reset()

	if ignoreSelectFirst then
		if slotData then
			self:selectWornOptionInList(slotData, true)
		end

		return
	end

	self.slotOptionComponent.slotUList:SelectItem(0)
end

function PlayerClothesComponent:onSlotSelectedChanged(data)
	self:focusAppearanceCamera(data.slotId)

	if self:isSuit(data) then
		local curSuitId = self.avatarScene:getCurSuitId(self.presetKey)
		local forceFirstId = self:resolveForceFirstClothesId(curSuitId, true) or self:resolveForceFirstClothesId(data.suitId, true)

		self:initOptionList(forceFirstId)
		self:selectWornOptionInList(data)
	elseif data.state == LuaUIUtils.SLOT_STATE.HAVE then
		self:initOptionList(self:resolveForceFirstClothesId(data.clothesId, false))
		self:selectWornOptionInList(data)
	else
		self:initOptionList()
		self:refreshPageUnEquip()
	end
end

function PlayerClothesComponent:onSlotClicked(oldData, data)
	if not oldData or oldData ~= data then
		return
	end

	if oldData.state == LuaUIUtils.SLOT_STATE.HAVE then
		if self:isSuit(oldData) then
			self:unEquipSuit(oldData.suitId)
		else
			self:unEquipClothes(oldData.clothesId, oldData.slotId)
		end

		self:refreshPageUnEquip()
	end
end

function PlayerClothesComponent:refreshPageUnEquip()
	self.presetDetailSelection = nil

	self.rootUComponent:TryChangePage("State", "Normal")
	self:passToRightInfoComponent(self.rootUComponent)
end

function PlayerClothesComponent:refreshPageEquip(data)
	local slotData = self.slotOptionComponent.slotUList.selectedItem

	self.presetDetailSelection = slotData and {
		itemId = data.itemId,
		part = slotData.part,
		slotId = slotData.slotId
	} or nil

	local extra

	self.rootUComponent:TryChangePage("State", "Detail")

	if data.claimed and AvatarUtils.isDyeingEnabled(data.itemId) then
		self.rootUComponent:TryChangePage("detail", "setting")
		self.rootUComponent:TryChangePage("BtnType", 0)
	else
		self.rootUComponent:TryChangePage("detail", "source")
		self.rootUComponent:TryChangePage("BtnType", 3)
		self:refreshSourceList(data.itemId)
	end

	ClientTextUtils.setText(self.nameUText, pg.getLocalizationText(data.name))
	ClientTextUtils.setText(self.btnFashionValue, data.fashion)

	function self.btnFashionValueIconUButton.luaRenderTooltip(btn, prop)
		self.view:renderFashionTips(prop, data.fashion)
	end

	extra = {
		name = pg.getLocalizationText(data.name),
		fashion = data.fashion,
		id = data.itemId,
		claimed = data.claimed,
		refreshCallback = function()
			if AvatarUtils.isDyeingEnabled(data.itemId) then
				self.rootUComponent:TryChangePage("detail", "setting")
				self.rootUComponent:TryChangePage("BtnType", 0)
			else
				self.rootUComponent:TryChangePage("detail", "source")
				self.rootUComponent:TryChangePage("BtnType", 3)
			end

			extra.claimed = true

			self:passToRightInfoComponent(self.rootUComponent, extra)
			self:refreshPage()
		end
	}

	if not ItemData[data.itemId] or not ItemData[data.itemId].itemDes then
		ClientTextUtils.setText(self.detailsUBaseText, "")

		extra.desc = ""

		self:passToRightInfoComponent(self.rootUComponent, extra)

		return
	end

	extra.desc = pg.getLocalizationText(ItemData[data.itemId].itemDes)

	ClientTextUtils.setText(self.detailsUBaseText, pg.getLocalizationText(ItemData[data.itemId].itemDes))
	self:passToRightInfoComponent(self.rootUComponent, extra)
end

function PlayerClothesComponent:onOptionClicked(slotData, oldData, data, button)
	if self:isSuit(slotData) then
		local curSuitId = self.avatarScene:getCurSuitId(self.presetKey)

		if curSuitId == data.suitId then
			if oldData and oldData == data then
				if self:unEquipSuit(data.suitId, self:isSuitPreview()) ~= false then
					self:refreshPageUnEquip()
				end
			else
				self:refreshPageEquip(data)
			end
		else
			self:equipSuit(data.suitId, not data.claimed, function()
				self:refreshPageEquip(data)
			end)
		end
	else
		local curClothesId = self.avatarScene:getCurClothesId(self.presetKey, slotData.slotId)

		if curClothesId == data.clothesId then
			if oldData and oldData == data then
				self:unEquipClothes(data.clothesId, slotData.slotId, not data.claimed)
				self:refreshPageUnEquip()
			end
		else
			self:equipClothes(data.clothesId, slotData.slotId, not data.claimed, function()
				self:refreshPageEquip(data)
			end, function()
				self:selectWornOptionInList(slotData, true)
			end)
		end
	end

	if data.claimed and data.showRedDot then
		local treePath = string.format(RedDotConst.RedDotPath.APPEARANCE_OPTION_LIST_ITEM, data.itemId)

		pg.me:setRedDotRecord(Const.CLIENT_KEY.APPEARANCE_RED_DOT, treePath, false)

		data.showRedDot = false

		local optionUList = self.slotOptionComponent.optionUList
		local index = optionUList:GetChildIndex(button)

		optionUList:RefreshElement(index)
	end
end

function PlayerClothesComponent:onFilterSelectedChanged(slotData, filterFunc)
	self.filterFunc = filterFunc

	self:initOptionList(slotData.clothesId or slotData.suitId, filterFunc)
end

function PlayerClothesComponent:onFilterClicked(slotData, filterFunc)
	self.filterFunc = filterFunc

	self:initOptionList(slotData.clothesId or slotData.suitId, filterFunc)
end

function PlayerClothesComponent:onSearchChanged(slotData, filterFunc)
	self.filterFunc = filterFunc

	self:initOptionList(slotData.clothesId or slotData.suitId, filterFunc)
end

function PlayerClothesComponent:initSlotList(ignoreSelectFirst, itemId, keepSlotIndex)
	local entity = self.avatarScene:getEntity(self.presetKey)
	local equipList = self.model:getClothesEquipInfoList(entity.customShow)

	self.slotOptionComponent.slotUList:SetList(equipList)

	if ignoreSelectFirst then
		local index = keepSlotIndex

		if index == nil or index < 0 or index >= self.slotOptionComponent.slotUList.itemCount then
			index = 0
		end

		self.slotOptionComponent.slotUList:SelectItem(index, false)

		return
	end

	self.slotOptionComponent.slotUList:SelectItem(0, false)
end

function PlayerClothesComponent:refreshSlotList()
	local entity = self.avatarScene:getCurEntity()
	local suitData = self.slotOptionComponent.slotUList:GetData(0)
	local suitId = self:getSlotListEquippedSuitId()

	if suitId then
		local itemData = ItemData[suitId] or {}

		suitData.state = LuaUIUtils.SLOT_STATE.HAVE
		suitData.suitId = suitId
		suitData.icon = itemData.icon
		suitData.quality = itemData.quality
	else
		suitData.state = LuaUIUtils.SLOT_STATE.EMPTY
	end

	self.slotOptionComponent.slotUList:RefreshElement(0)

	for index = 1, self.slotOptionComponent.slotUList.itemCount - 1 do
		local data = self.slotOptionComponent.slotUList:GetData(index)
		local partId = data.slotId
		local clothesId = entity:getAppearanceConfigId(partId, false)

		data.state = LuaUIUtils.getClothesSlotState(partId, clothesId)

		local pointData = AppearancePointData[partId]
		local locked = data.state == LuaUIUtils.SLOT_STATE.LOCKED

		data.costItemId = locked and pointData.costType or nil
		data.costNum = locked and pointData.costNum or nil

		if data.state ~= LuaUIUtils.SLOT_STATE.HAVE then
			data.clothesId = 0
			data.icon = nil
			data.quality = nil
		else
			data.state = LuaUIUtils.SLOT_STATE.HAVE
			data.clothesId = clothesId

			local clothesData = LuaUIUtils.getClothesInfo(pg.me, clothesId)

			data.icon = clothesData.icon
			data.quality = clothesData.quality
		end

		self.slotOptionComponent.slotUList:RefreshElement(index)
	end
end

function PlayerClothesComponent:refreshOptionList()
	local slotData = self.slotOptionComponent.slotUList.selectedItem
	local data = self.slotOptionComponent.optionUList.itemData

	if not slotData then
		return
	end

	local entity = self.avatarScene:getCurEntity()

	if self:isSuit(slotData) then
		local suitId = self:getSlotListEquippedSuitId()

		for _, v in pairs(data) do
			v.equipped = suitId and v.suitId == suitId
			v.state = v.equipped and LuaUIUtils.SELECT_STATE.ROLE_WEAR or v.claimed and LuaUIUtils.SELECT_STATE.HAVE or LuaUIUtils.SELECT_STATE.LOCKED
			v.occupyConflict = false
		end
	else
		local slotId = slotData.slotId
		local curClothesId = self:getSlotListEquippedClothesId(slotId)

		for _, v in pairs(data) do
			v.equipped = curClothesId and v.clothesId == curClothesId
			v.state = v.equipped and LuaUIUtils.SELECT_STATE.ROLE_WEAR or v.claimed and LuaUIUtils.SELECT_STATE.HAVE or LuaUIUtils.SELECT_STATE.LOCKED
		end

		AvatarUtils.markClothesOccupyConflictFlags(entity, data)
	end

	self.slotOptionComponent.optionUList:RefreshList()
end

function PlayerClothesComponent:initOptionList(forceFirstClothesId, filterFunc, ignoreSelectFirst)
	local slotData = self.slotOptionComponent.slotUList.selectedItem

	if not slotData then
		return
	end

	filterFunc = filterFunc or self.filterFunc

	local presetData = pg.game.avatar:getAvatarPresetData(self.presetKey) or {}
	local optionList = {}
	local entity = self.avatarScene:getCurEntity()

	if self:isSuit(slotData) then
		local displaySuitId = self:getSlotListEquippedSuitId()

		optionList = self.model:getSuitList(presetData.body, forceFirstClothesId, filterFunc, displaySuitId) or {}

		for _, v in pairs(optionList) do
			v.occupyConflict = false
		end
	else
		optionList = self.model:getClothesInfoList(slotData.slotId, presetData.body, forceFirstClothesId, filterFunc)

		AvatarUtils.markClothesOccupyConflictFlags(entity, optionList)
	end

	self.slotOptionComponent.optionUList:SetList(optionList)
	self:refreshOptionList()

	for index, optionData in ipairs(optionList) do
		if optionData.itemId == forceFirstClothesId then
			local res, btn = self.slotOptionComponent.optionUList:TryGetChildAt(index - 1)

			if res then
				-- block empty
			end

			break
		end
	end

	if ignoreSelectFirst then
		return
	end

	local wearedCount = 0

	for _, v in pairs(optionList) do
		if v.state == "RoleWear" then
			wearedCount = wearedCount + 1
		end
	end

	if not forceFirstClothesId and wearedCount <= 0 then
		self:refreshPageUnEquip()
	end
end

function PlayerClothesComponent:selectSuitOnOpen(suitId)
	if not suitId then
		return
	end

	self.slotOptionComponent.slotUList:SelectItem(0)
	self:initOptionList(suitId)

	local optionUList = self.slotOptionComponent.optionUList

	for index = 0, optionUList.itemCount - 1 do
		local optionData = optionUList:GetData(index)

		if optionData and (optionData.suitId == suitId or optionData.itemId == suitId) then
			local res, btn = optionUList:TryGetChildAt(index)

			if res then
				btn:OnClickSimulate()
			end

			break
		end
	end
end

function PlayerClothesComponent:selectRelatedSuit(suitId)
	if not AppearanceSuitData[suitId] then
		return
	end

	local slots = self.slotOptionComponent

	slots.slotUList:SelectItem(0, false)
	slots:reset()

	self.filterFunc = nil

	self:initOptionList(nil, nil, true)

	local list = slots.optionUList

	for index = 0, list.itemCount - 1 do
		local data = list:GetData(index)

		if data and (data.suitId == suitId or data.itemId == suitId) then
			list:SelectItem(index, false)
			list:GoToIndex(index, true)
			self:refreshPageEquip(data)

			return
		end
	end
end

function PlayerClothesComponent:refreshSourceList(clothesId)
	local sourceList = self:getSourceList(clothesId)

	self.sourceUList:SetList(sourceList)
end

function PlayerClothesComponent:getSourceList(itemId)
	local list = {}
	local configData = AppearanceData[itemId] or AppearanceSuitData[itemId] or {}

	if configData.shopClassifyId or configData.shopId then
		table.insert(list, {
			text = pg.getGameString("ACCESSORY_SOURCE_SHOP"),
			func = function()
				if LuaUIUtils.checkFuncTemporaryDisable(UIConst.UI_ID_SHOP_MAIN) then
					return
				end

				pg.global.ui:open(UIConst.UI_ID_SHOP_MAIN, {
					shopTags = {
						configData.shopClassifyId
					},
					shopTag = configData.shopId
				}, nil, function()
					self:onEnterPage()
				end)
			end
		})
	end

	return list
end

function PlayerClothesComponent:applyClothesStainForEntity(entity, isPreview)
	if entity.previewOutfitId then
		ClientModelUtils.applyOutfitClothesStain(entity, entity.previewOutfitId)
	elseif isPreview and entity.customShowPreview and next(entity.customShowPreview) then
		AvatarUtils.applyEquippedClothesStain(entity, true, true)
	else
		ClientModelUtils.applyClothesStainInfo(entity, entity.curShow)
	end
end

function PlayerClothesComponent:refreshClothes(isPreview)
	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if not entity or not entity.eModel then
		return
	end

	local modelView = entity.eModel.modelModelView
	local modelInfo = modelView and modelView.modelInfo
	local partModelInfo = modelInfo and modelInfo.partModelInfo

	if not modelView or not partModelInfo then
		return
	end

	local appearanceCustomizationComponent = entity.appearanceCustomization

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		return
	end

	appearanceCustomizationComponent.formModelComponent:prune(AppearanceData)

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local clothesId = entity:getAppearanceConfigId(partId, true, true)
		local data = AppearanceData[clothesId]
		local resource = data and appearanceCustomizationComponent.formModelComponent:resolveResource(clothesId, data)

		ClientModelUtils.applyAppearancePart(entity, partId, clothesId, resource)
	end

	ClientModelUtils.refreshModels(entity, modelView)
	self:applyClothesStainForEntity(entity, isPreview)
	appearanceCustomizationComponent.tailorComponent:reapply(AppearanceData)
end

function PlayerClothesComponent:onPartModelLoaded()
	if not self.avatarScene then
		return
	end

	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	local appearanceCustomizationComponent = entity.appearanceCustomization

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		return
	end

	self:applyClothesStainForEntity(entity, entity.customShowPreview and next(entity.customShowPreview))
	appearanceCustomizationComponent.tailorComponent:reapply(AppearanceData)
end

function PlayerClothesComponent:getShowAnimKey(clothesId, slotId)
	local clothesData = AppearanceData[clothesId] or {}

	if clothesData.playable then
		return clothesData.playable
	end

	slotId = slotId == AppearancePointEnum.Shoes and AppearancePointEnum.Socks or slotId
	slotId = slotId == AppearancePointEnum.Cloak and AppearancePointEnum.Coat or slotId

	local pointName = AppearancePointData[slotId] and AppearancePointData[slotId].name or "Coat"

	return "Show_Change" .. pointName
end

function PlayerClothesComponent:getSuitShowAnimKey(suitId)
	local entity = self.avatarScene and self.avatarScene:getCurEntity()
	local appearanceCustomizationComponent = entity and entity.appearanceCustomization
	local playable = appearanceCustomizationComponent and not appearanceCustomizationComponent.disposed and appearanceCustomizationComponent.suitFormComponent:getPlayable(suitId)

	if playable then
		return playable
	end

	local suitData = AppearanceSuitData[suitId] or {}

	for _, clothesId in ipairs(suitData.appearanceList or EMPTY_TABLE) do
		local clothesData = AppearanceData[clothesId]

		if clothesData and clothesData.playable then
			return clothesData.playable
		end
	end

	return "Show_Change" .. (AppearancePointData[AppearancePointEnum.Coat].name or "Coat")
end

function PlayerClothesComponent:playShowAnim(clothesId, slotId)
	self.avatarScene:playShowAnimation(self.presetKey, self:getShowAnimKey(clothesId, slotId))
end

function PlayerClothesComponent:unEquipClothes(clothesId, slotId, isPreview)
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	if isPreview then
		local data = AppearanceData[clothesId] or {}

		if data.points then
			for _, point in ipairs(data.points) do
				entity:cancelCustomShowPreview(point)
			end
		end
	else
		entity:setCustomShow(clothesId, false)
	end

	self:refreshClothes(isPreview)
	self:refreshSlotList()
	self:refreshOptionList()
	self.slotOptionComponent.optionUList:DeselectAll()
	self:focusAppearanceCamera(slotId)
end

function PlayerClothesComponent:equipClothes(clothesId, slotId, isPreview, onSuccess, onCancel)
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	local function doEquip()
		if isPreview then
			entity:setCustomShowPreview(clothesId, true)
		else
			local data = AppearanceData[clothesId] or {}

			if data.points then
				for _, point in ipairs(data.points) do
					entity:cancelCustomShowPreview(point)
				end
			end

			entity:setCustomShow(clothesId, true)
		end

		self:refreshClothes(isPreview)
		self:refreshSlotList()
		self:refreshOptionList()
		self:playShowAnim(clothesId, slotId)

		if onSuccess then
			onSuccess()
		end

		self:focusAppearanceCamera(slotId, clothesId)
	end

	AvatarUtils.tryEquipClothesWithConflictConfirm(entity, clothesId, isPreview, doEquip, onCancel)
end

function PlayerClothesComponent:unEquipSuit(suitId, isPreview)
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return false
	end

	local suitWear = self.ctrl.suitWearComponent
	local selection = suitWear and suitWear:buildSelection(suitId)

	if selection and selection.isPreview and (isPreview or suitWear:isEquipped(selection, true)) then
		if not self.ctrl:cancelSuitPreview(selection) then
			return false
		end

		self:refreshSlotList()
		self:refreshOptionList()
		self.slotOptionComponent.optionUList:DeselectAll()
		self:focusAppearanceCamera()

		return true
	end

	local suitData = AppearanceSuitData[suitId] or {}
	local appearanceList = suitData.appearanceList or {}

	if isPreview then
		for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
			entity:cancelCustomShowPreview(partId)
		end
	else
		for _, clothesId in ipairs(appearanceList) do
			entity:setCustomShow(clothesId, false)
		end
	end

	self:refreshClothes(isPreview)
	self:refreshSlotList()
	self:refreshOptionList()
	self.slotOptionComponent.optionUList:DeselectAll()
	self:focusAppearanceCamera()
end

function PlayerClothesComponent:isSuitPreview()
	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return false
	end

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local previewId = entity:getAppearanceConfigId(partId, true, true) or 0
		local equippedId = entity:getAppearanceConfigId(partId, false, true) or 0

		if previewId ~= equippedId then
			return true
		end
	end

	return false
end

function PlayerClothesComponent:equipSuit(suitId, isPreview, onComplete)
	local entity = self.avatarScene:getCurEntity()
	local appearanceCustomizationComponent = entity and entity.appearanceCustomization

	if not appearanceCustomizationComponent or appearanceCustomizationComponent.disposed then
		return
	end

	if not entity or not entity.cancelCustomShowPreview then
		return
	end

	local suitData = AppearanceSuitData[suitId] or {}
	local appearanceList = suitData.appearanceList or {}

	if isPreview then
		for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
			entity:cancelCustomShowPreview(partId, true)
		end

		for _, clothesId in ipairs(appearanceList) do
			entity:setCustomShowPreview(clothesId, true)
		end
	else
		for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
			entity:cancelCustomShowPreview(partId)
			entity:cancelCustomShow(partId, true)
		end

		for _, clothesId in ipairs(appearanceList) do
			entity:setCustomShow(clothesId, true)
		end
	end

	self:refreshClothes(isPreview)

	if not isPreview and suitData.form then
		local suitWear = self.ctrl.suitWearComponent
		local selection = suitWear:buildSelection(suitId)

		if selection and not selection.isPreview and not selection.accessoryOverflow and suitWear:isEquipped(selection, false) and suitWear:isEquipped(selection, true) then
			local restored = appearanceCustomizationComponent.persistence:restorePreview(suitId)

			if not restored then
				pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
			end
		end
	end

	self:refreshSlotList()
	self:refreshOptionList()
	self.avatarScene:playShowAnimation(self.presetKey, self:getSuitShowAnimKey(suitId))

	if onComplete then
		onComplete()
	end

	self:focusAppearanceCamera()
end

function PlayerClothesComponent:isSuit(slotItem)
	return slotItem.part == "Suit"
end

function PlayerClothesComponent:postRenderOptionList(button, index, data)
	if not data or not button then
		return
	end

	local objectReference = button:GetComponent("ObjectReference")
	local rootUComponent = objectReference and objectReference:GetRefValue("rootUComponent")

	if not rootUComponent then
		return
	end

	if data.claimed then
		rootUComponent:TryChangePage("Conflict", data.occupyConflict and 1 or 0)
	else
		rootUComponent:TryChangePage("Conflict", 0)
	end
end

function PlayerClothesComponent:resolvePresetSelection()
	local slotData = self.slotOptionComponent.slotUList.selectedItem
	local detail = self.presetDetailSelection

	if not slotData or not detail or slotData.part ~= detail.part or slotData.slotId ~= detail.slotId then
		return
	end

	local rightInfo = self.ctrl.ctrl.rightInfoComponent

	if rightInfo and rightInfo.itemId ~= detail.itemId then
		return
	end

	local optionList = self.slotOptionComponent.optionUList

	for index = 0, optionList.itemCount - 1 do
		local optionData = optionList:GetData(index)

		if optionData and optionData.itemId == detail.itemId then
			local itemId = self:isSuit(slotData) and optionData.suitId or optionData.clothesId

			if itemId then
				return slotData, optionData
			end
		end
	end
end

function PlayerClothesComponent:onEnterPreset(selectPartId)
	local slotData, optionData = self:resolvePresetSelection()

	if not optionData then
		self:refreshPageUnEquip()

		return false
	end

	if self:isSuit(slotData) then
		self.rootUComponent:TryChangePage("HavePart", "HavePart")
		self:refreshPresetPartList(optionData.suitId, selectPartId)
	else
		self.rootUComponent:TryChangePage("HavePart", "NoPart")
		self.presetPartUList:DeselectAll()
		self:refreshPresetList(optionData.clothesId)
	end

	self:focusAppearanceCamera(slotData.slotId, optionData and optionData.clothesId)
	self.avatarScene:setCameraRotationOffset(1.5)
	self.view.topbarUWidget:SetActiveFastest(false)
end

function PlayerClothesComponent:onLeavePreset()
	self.avatarScene:setCameraRotationOffset(0)
	self.view.topbarUWidget:SetActiveFastest(true)
end

function PlayerClothesComponent:refreshPresetList(clothesId)
	if clothesId then
		self.presetClothesId = clothesId
	else
		clothesId = self.presetClothesId
	end

	ClientTextUtils.setText(self.presetTitleUBaseText, pg.getGameString("APPEARANCE_PRESET"))

	local usedNum, unlockNum, allNum = AvatarUtils.getClothesPresetNumInfo(clothesId)
	local presetList = AvatarUtils.getClothesPresetList(clothesId, true)

	ClientTextUtils.setText(self.presetNumUBaseText, usedNum, "/", unlockNum)
	self.presetUList:SetList(presetList)
end

function PlayerClothesComponent:refreshPresetPartList(suitId, selectSlotId)
	local partList = {}

	for _, slotId in ipairs(AvatarUtils.CLOTHES_SLOT_ORDER) do
		local suitData = AppearanceSuitData[suitId] or {}
		local clotheList = suitData.appearanceList or {}

		for _, clothesId in ipairs(clotheList) do
			if AppearanceData[clothesId].partId == slotId then
				local itemData = ItemData[clothesId] or {}

				table.insert(partList, {
					slotId = slotId,
					clothesId = clothesId,
					icon = itemData.icon,
					state = LuaUIUtils.SLOT_STATE.HAVE,
					quality = itemData.quality
				})

				break
			end
		end
	end

	self.presetPartUList:SetList(partList)

	local selectIndex = 0

	if selectSlotId then
		for index, info in ipairs(partList) do
			if info.slotId == selectSlotId then
				selectIndex = index - 1

				break
			end
		end
	end

	local partData = partList[selectIndex + 1]

	if not partData then
		return
	end

	self.presetPartUList:SelectItem(selectIndex)
	self:refreshPresetList(partData.clothesId)
end

function PlayerClothesComponent:onPresetPartSelectedChanged(data)
	self:refreshPresetList(data.clothesId)
end

function PlayerClothesComponent:onPresetClicked(data)
	if not AppearanceOwnershipUIUtils.checkCanCustomize(pg.me, data.clothesId or self.presetClothesId) then
		return
	end

	if data.state == AvatarUtils.PRESET_STATE.EMPTY then
		if not CommonSwitch.APPEARANCE_CLOTH_STAIN then
			pg.global.showBubbleMessageRaw(pg.getGameString("CLOTH_STAIN_NOT_VALID_YET"), 3)

			return
		end

		if not pg.me:checkFunctionUnlock(FunctionEnum.APPEARANCE_COSTUME_CUSTOM) then
			pg.global.showBubbleMessageRaw(LuaUIUtils.getFunctionUnlockDesc(FunctionEnum.APPEARANCE_COSTUME_CUSTOM, true), 3)

			return
		end

		local slotData, optionData = self:resolvePresetSelection()
		local partSlotData = self.presetPartUList.selectedItem

		if not optionData or self:isSuit(slotData) and not partSlotData then
			return
		end

		local slotId = self:isSuit(slotData) and partSlotData.slotId or slotData.slotId
		local clothesId = self:isSuit(slotData) and partSlotData.clothesId or optionData.clothesId
		local entity = self.avatarScene:getCurEntity()
		local checkInitState = AvatarUtils.applyClothesPreset(entity, slotId, clothesId)

		if checkInitState then
			pg.global.ui:open(UIConst.UI_ID_WORKSHOP_COSTUME_STAIN, {
				mode = 1,
				clothId = clothesId,
				slotId = slotId
			}, function()
				self:onLeavePreset()
			end, function()
				self:onEnterPreset(slotId)
			end)
		else
			pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_CLOTH_INIT_FAIL"), 3)
		end
	elseif data.state == AvatarUtils.PRESET_STATE.NORMAL then
		pg.global.showConfirmMsgRaw(pg.getGameString("APPEARANCE_PRESET"), pg.getGameString("APPEARANCE_PRESET_USE"), function()
			if data.id < 0 then
				pg.me:serverMsg("RPC_CS_ApplyClothesDesign", data.points[1], data.clothesId, 0, function(res)
					if not res then
						return
					end

					pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_PRESET_SUCCESS"), 3)

					local ent = self.avatarScene:getCurEntity()

					ent.eModel.modelShaderView:ApplyPreset(data.points[1])
				end)
			else
				pg.me:serverMsg("RPC_CS_ApplyClothesDesign", data.points[1], data.clothesId, data.id, function(res)
					if not res then
						return
					end

					pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_PRESET_SUCCESS"), 3)

					local ent = self.avatarScene:getCurEntity()

					ent:applyPlayerClothStain()
				end)
			end
		end)
	elseif data.state == AvatarUtils.PRESET_STATE.LOCKED then
		local clothesId = self.presetClothesId

		if not clothesId then
			return
		end

		local costText = LuaUIUtils.getItemCountConsumeShowText(data.costItemId, data.costNum, true)

		pg.global.ui.commonUseConfirm:open({
			type = 4,
			title = pg.getGameString("UNLOCK_TITLE"),
			tipTop = string.format(pg.getGameString("HOME_BUY_DESC"), costText),
			data = {
				{
					data.costItemId,
					data.costNum
				}
			},
			confirmCb = function()
				pg.me:serverMsg("RPC_CS_UnlockClothesDesignInfo", clothesId, CallbackHandler(self, "unlockPresetCallback", {
					clothesId = clothesId
				}))
			end
		})
	end
end

function PlayerClothesComponent:unlockPresetCallback(param)
	self:refreshPresetList(param.clothesId)
end

function PlayerClothesComponent:onVisibleChange(visible)
	if not self.avatarScene then
		return
	end

	if self.curComponent ~= self then
		return
	end

	local curEntity = self.avatarScene:getCurEntity()

	if not curEntity.cancelCustomShowPreview then
		return
	end

	if visible then
		self:refreshSlotList()
		self:refreshOptionList()
	end
end

function PlayerClothesComponent:passToRightInfoComponent(originCmp, extra)
	return self.ctrl:passToRightInfoComponent(originCmp, extra)
end

return PlayerClothesComponent
