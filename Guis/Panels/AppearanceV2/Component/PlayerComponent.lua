-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\PlayerComponent.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local UIConst = require("Const.UIConst")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local UIComponent = require("Guis.Helper.UIComponent")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local PlayerAccessoryComponent = require("Guis.Panels.AppearanceV2.Component.PlayerAccessoryComponent")
local PlayerHandheldComponent = require("Guis.Panels.AppearanceV2.Component.PlayerHandheldComponent")
local PlayerClothesComponent = require("Guis.Panels.AppearanceV2.Component.PlayerClothesComponent")
local PlayerHairComponent = require("Guis.Panels.AppearanceV2.Component.PlayerHairComponent")
local PlayerFaceComponent = require("Guis.Panels.AppearanceV2.Component.PlayerFaceComponent")
local SlotOptionComponent = require("Guis.Panels.AppearanceV2.Component.Common.SlotOptionComponent")
local SliderBubbleComponent = require("Guis.Panels.AppearanceV2.Component.Common.SliderBubbleComponent")
local HotkeyConst = require("Const.HotkeyConst")
local PlayerComponent = Class.LightClass("PlayerComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local FuncMenuListData = require("Data.func_menu_list_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local CommonSwitch = require("Common.CommonSwitch")
local AppearanceSuitWearComponent = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceSuitWearComponent")
local AppearanceRightInfoConfig = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceRightInfoConfig")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AppearanceData = require("Data.appearance_data")
local ClientModelUtils = require("Utils.ClientModelUtils")
local HandheldAppearanceUtils = require("Utils.HandheldAppearanceUtils")
local AnimationUtils = require("Utils.AnimationUtils")

local function resolveShopAction(action)
	if action == nil or action == false or action == "" or action == 0 or action == "0" then
		return nil
	end

	local actionId = AnimationUtils.getID(action)

	if not actionId or actionId == 0 then
		return nil
	end

	return actionId
end

function PlayerComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.outfitUButton = self.objectReference:GetRefValue("outfitUButton")
	self.tabUList = self.objectReference:GetRefValue("tabUList")
	self.rootUComponent = self.objectReference:GetRefValue("rootUComponent")
	self.slotOptionTransform = self.objectReference:GetRefValue("slotOptionTransform")
	self.rightTransform = self.objectReference:GetRefValue("rightTransform")
	self.presetCloseUButton = self.objectReference:GetRefValue("presetCloseUButton")
	self.presetUButton = self.objectReference:GetRefValue("presetUButton")
	self.presetTitleUBaseText = self.objectReference:GetRefValue("presetTitleUBaseText")
	self.presetNumUBaseText = self.objectReference:GetRefValue("presetNumUBaseText")
	self.presetUList = self.objectReference:GetRefValue("presetUList")
	self.presetPartUList = self.objectReference:GetRefValue("presetPartUList")
	self.coverPresetUButton = self.objectReference:GetRefValue("coverPresetUButton")
	self.sourceUList = self.objectReference:GetRefValue("sourceUList")
	self.bubbleUComponent = self.objectReference:GetRefValue("bubbleUComponent")
	self.petBoxUButton = self.objectReference:GetRefValue("petBoxUButton")
	self.bottomTabUComponent = self.objectReference:GetRefValue("bottomTabUComponent")
	self.presetCloseUButtonConsole = self.objectReference:GetRefValue("presetCloseUButtonConsole")
	self.presetCloseShadowUSDFText = self.objectReference:GetRefValue("titleShadowUSDFTextConsole")
end

function PlayerComponent:initView()
	self.curPresetKey = self.ctrl.curPresetKey
	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)
	self.needDestroyDownloadSprite = {}

	self:initComponents()
	ClientTextUtils.setText(self.presetCloseShadowUSDFText, pg.getLocalizationText(FuncMenuListData[151].name))
end

function PlayerComponent:initComponents()
	self.suitWearComponent = AppearanceSuitWearComponent.new(self)
	self.slotOptionComponent = SlotOptionComponent.new(self, self.slotOptionTransform)
	self.components = {}
	self.components.clothes = PlayerClothesComponent.new(self, self.rightTransform)
	self.components.accessory = PlayerAccessoryComponent.new(self, self.rightTransform)
	self.components.hair = PlayerHairComponent.new(self, self.rightTransform)
	self.components.face = PlayerFaceComponent.new(self)
	self.components.handheld = PlayerHandheldComponent.new(self, self.rightTransform)
	self.bubbleComponent = SliderBubbleComponent.new(self, self.bubbleUComponent.transform, {
		type = 0
	})
end

function PlayerComponent:bindSuitShopPose()
	self.suitPoseBound = true

	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if self.suitPoseEntity and self.suitPoseEntity ~= entity then
		self.suitPoseEntity.onAppearanceEdited = nil
		self.suitPoseEntity.onAppearanceModelChanged = nil
	end

	self.suitPoseEntity = entity

	if not entity then
		return
	end

	local function refresh()
		self:requestSuitShopPoseRefresh()
	end

	entity.onAppearanceEdited = refresh
	entity.onAppearanceModelChanged = refresh
end

function PlayerComponent:requestSuitShopPoseRefresh()
	if not self.suitPoseBound or self.suitPoseRefreshTimer then
		return
	end

	self.suitPoseRefreshTimer = self:startTimer(function()
		self.suitPoseRefreshTimer = nil

		if self.suitPoseBound then
			self:refreshSuitShopPose()
		end
	end, 0)
end

function PlayerComponent:refreshSuitShopPose()
	if not self.suitPoseBound or not self.avatarScene or not self.suitWearComponent then
		return
	end

	local entity = self.avatarScene:getCurEntity()

	if not entity then
		return
	end

	local suitId = self.suitWearComponent:getDisplayedFullSuitId()
	local suitData = suitId and AppearanceSuitData[suitId]

	self.avatarScene:setAppearanceShopPose(entity, suitData and resolveShopAction(suitData.shopAction))
end

function PlayerComponent:clearSuitShopPose()
	self.suitPoseBound = false

	if self.suitPoseRefreshTimer then
		self:killTimer(self.suitPoseRefreshTimer)

		self.suitPoseRefreshTimer = nil
	end

	if self.suitPoseEntity then
		self.suitPoseEntity.onAppearanceEdited = nil
		self.suitPoseEntity.onAppearanceModelChanged = nil
		self.suitPoseEntity = nil
	end

	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if self.avatarScene then
		self.avatarScene:setAppearanceShopPose(entity, nil)
	end
end

function PlayerComponent:onEnterPage()
	self.ctrl:notifyUIPageContext("Player")
	self:bindSuitShopPose()
	self.slotOptionComponent:addListener()
	self.slotOptionComponent.hideUIUButton:SetActiveFastest(true)
	self.slotOptionComponent.roleHideUButton:SetActiveFastest(false)
	self:addListener()
	self.bottomTabUComponent:TryChangePage("Switch", "Role")
	self.avatarScene:showAvatar(self.curPresetKey, function()
		self:bindSuitShopPose()
		self.avatarScene:applyStudioPlayerPose(self.avatarScene:getCurEntityId(), nil)
		self:refreshSuitShopPose()

		if self.components and self.ctrl.curComponent == self and self.curComponent == self.components.face then
			self.components.face:focusFace()
		end
	end)

	self.avatarScene.waitLoadEntity = false
	self.avatarScene.waitFreezeEntity = false

	self.ctrl:delayRefreshDecal()
	self:refreshTabList()
end

function PlayerComponent:onLeavePage()
	self:clearSuitShopPose()
	self:clearSuitHairPreviewRestore()

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	self.components.face:removeListener()
	self.view.btnHairTieUButton.gameObject:SetActiveEx(false)
	self.slotOptionComponent:removeListener()
	self:removeListener()

	local accessory = self.components and self.components.accessory

	if accessory and accessory.enableTick then
		accessory:showLit(false)
	end

	local handheld = self.components and self.components.handheld

	if handheld then
		handheld:onPageClose()
	end

	self.avatarScene:hideEntityWithId(self.curPresetKey)

	if self.bubbleComponent then
		self.bubbleComponent:initHide()
	end
end

function PlayerComponent:prepareEnterPhotographyStudio()
	self:clearSuitShopPose()

	local entity = self.avatarScene and self.avatarScene:getCurEntity()

	if not PhotographyStudioUtils.clearUnownedAppearancePreview(entity) then
		return
	end

	self.avatarScene:beginStudioPlayerAppearanceRefresh(self.avatarScene:getCurEntityId())

	local clothesComponent = self.components and self.components.clothes

	if clothesComponent then
		clothesComponent:refreshClothes(false)
	end

	local hairComponent = self.components and self.components.hair

	if hairComponent then
		hairComponent:refreshHair(false)
	end

	local accessoryComponent = self.components and self.components.accessory

	if accessoryComponent then
		accessoryComponent:refreshAccessory()
	end

	if entity.refreshAppearanceFunction then
		entity:refreshAppearanceFunction()
	end
end

function PlayerComponent:addListener()
	function self.sourceUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local detailUText = objectReference:GetRefValue("detailUText")

		ClientTextUtils.setText(detailUText, pg.getLocalizationText(data.text))
	end

	function self.sourceUList.luaClick(button, data)
		if data.func then
			data.func()
		end
	end

	function self.outfitUButton.luaClick()
		if not CommonSwitch.APPEARANCE_OUTFIT then
			pg.global.showBubbleMessageRaw(pg.getGameString("OUTFIT_NOT_VALID"))

			return
		end

		local templateId = pg.game.avatar:getTemplateId(pg.me)

		pg.global.ui:open(UIConst.UI_ID_APPEARANCE_OUTFIT, {
			curPresetKey = self.curPresetKey,
			templateId = templateId
		})
	end

	function self.tabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local normalUText = objectReference:GetRefValue("normalUText")
		local selectedUText = objectReference:GetRefValue("selectedUText")
		local tabText = data.tabNameText or pg.getGameString(data.tabName)

		ClientTextUtils.setText(normalUText, tabText)
		ClientTextUtils.setText(selectedUText, tabText)

		local icon = button.transform:Find("ArkIcon"):GetComponent("UImage")

		icon.url = "$UI_AllCreation_Popup_Appearance_Language" .. index + 1 .. ".png"
	end

	function self.tabUList.luaClick(button, data)
		self.avatarScene:cancelAppearanceCameraTransition()

		self.curComponent = self.components[data.name]

		for name, component in pairs(self.components) do
			if name ~= data.name then
				component:removeListener()
			end
		end

		self.curComponent:onEnterPage()
	end

	local function onClickClose()
		self.rootUComponent:TryChangePage("State", "Detail")

		if self.curComponent.onLeavePreset then
			self.curComponent:onLeavePreset()
		end

		self.ctrl:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel, function()
			return true
		end, self.rootUComponent.gameObject, "appearancePlayerPresetEscBind")
		self:passToRightInfoComponent(self.rootUComponent)
	end

	function self.presetUButton.luaClick()
		self:onPresetEntranceClicked()
		self.ctrl:bindHotKeyPerform(HotkeyConst.INPUT_MAP_ACTION_KEY.Cancel, function()
			onClickClose()

			return false
		end, self.rootUComponent.gameObject, "appearancePlayerPresetEscBind")
	end

	self.presetCloseUButton.luaClick = onClickClose
	self.presetCloseUButtonConsole.luaClick = onClickClose

	function self.presetUList.luaRenderItem(button, index, data)
		AvatarUtils.renderPresetList(button, index, data, self.needDestroyDownloadSprite)
	end

	function self.presetUList.luaClick(button, data)
		if self.curComponent.onPresetClicked then
			self.curComponent:onPresetClicked(data)
		end
	end

	function self.presetPartUList.luaRenderItem(button, index, data)
		AvatarUtils.renderSlotList(button, index, data)
	end

	function self.presetPartUList.luaSelectedChanged(uList)
		if not uList.selectedItem then
			return
		end

		if self.curComponent.onPresetPartSelectedChanged then
			self.curComponent:onPresetPartSelectedChanged(uList.selectedItem)
		end
	end
end

function PlayerComponent:removeListener()
	self.sourceUList.luaRenderItem = nil
	self.sourceUList.luaClick = nil
	self.outfitUButton.luaClick = nil
	self.tabUList.luaRenderItem = nil
	self.tabUList.luaClick = nil
	self.presetUButton.luaClick = nil
	self.presetCloseUButton.luaClick = nil
	self.presetUList.luaRenderItem = nil
	self.presetUList.luaClick = nil
	self.presetPartUList.luaRenderItem = nil
	self.presetPartUList.luaSelectedChanged = nil
end

function PlayerComponent:onDestroy()
	self:clearSuitHairPreviewRestore()

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	if self.suitWearComponent then
		self.suitWearComponent:dispose()

		self.suitWearComponent = nil
	end

	for _, sprite in ipairs(self.needDestroyDownloadSprite) do
		pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
	end

	UIComponent.onDestroy(self)

	self.components = {}
end

function PlayerComponent:onShow()
	UIComponent.onShow(self)
end

function PlayerComponent:focusTab(tabName)
	self:refreshTabList(tabName)
end

function PlayerComponent:selectSuitOnOpen(suitInfo)
	if not suitInfo or not suitInfo.id then
		return
	end

	local suitId = suitInfo.id
	local suitType = suitInfo.type

	if not suitType then
		if AppearanceSuitData[suitId] then
			suitType = "clothes"
		elseif AvatarHairSuitData[suitId] then
			suitType = "hair"
		end
	end

	if suitType == "hair" then
		self:refreshTabList("APPEARANCE_HAIR")

		if self.components and self.components.hair and self.components.hair.selectSuitOnOpen then
			self.components.hair:selectSuitOnOpen(suitId)
		end
	elseif suitType == "clothes" then
		self:refreshTabList("APPEARANCE_CLOTHES")

		if self.components and self.components.clothes and self.components.clothes.selectSuitOnOpen then
			self.components.clothes:selectSuitOnOpen(suitId)
		end
	end
end

function PlayerComponent:refreshTabList(tabName)
	local tabList = {}

	table.insert(tabList, {
		tabName = "APPEARANCE_CLOTHES",
		name = "clothes"
	})
	table.insert(tabList, {
		tabName = "APPEARANCE_ACCESSORY",
		name = "accessory"
	})
	table.insert(tabList, {
		tabName = "APPEARANCE_HAIR",
		name = "hair"
	})

	if CommonSwitch.APPEARANCE_FACE then
		table.insert(tabList, {
			name = "face",
			tabName = PlayerFaceComponent.TEXT_KEY.FACE_TAB
		})
	end

	if CommonSwitch.APPEARANCE_KIT then
		table.insert(tabList, {
			tabName = "APPEARANCE_HANDHELD",
			name = "handheld",
			tabNameText = pg.getGameString("APPEARANCE_KIT")
		})
	elseif tabName == "APPEARANCE_HANDHELD" then
		tabName = "APPEARANCE_CLOTHES"
	end

	self.tabUList:SetList(tabList)

	tabName = tabName or "APPEARANCE_CLOTHES"

	for index, tabInfo in ipairs(tabList) do
		if tabInfo.tabName == tabName then
			local res, btn = self.tabUList:TryGetChildAt(index - 1)

			if res then
				btn:OnClickSimulate()
			end

			break
		end
	end
end

function PlayerComponent:onPresetEntranceClicked(component)
	self.rootUComponent:TryChangePage("State", "Preset")

	component = component or self.curComponent

	if component.onEnterPreset then
		component:onEnterPreset()
	end

	self.coverPresetUButton:SetActiveFastest(false)
	self:passToRightInfoComponent(self.rootUComponent)
end

function PlayerComponent:onSlotSelectedChanged(data)
	if self.curComponent.onSlotSelectedChanged then
		self.curComponent:onSlotSelectedChanged(data)
	end
end

function PlayerComponent:onSlotClicked(oldData, data)
	if self.curComponent.onSlotClicked then
		self.curComponent:onSlotClicked(oldData, data)
	end
end

function PlayerComponent:onOptionSelectedChanged(data)
	if self.curComponent.onOptionSelectedChanged then
		self.curComponent:onOptionSelectedChanged(data)
	end
end

function PlayerComponent:onOptionClicked(slotData, oldData, data, button)
	if self.curComponent.onOptionClicked then
		self.curComponent:onOptionClicked(slotData, oldData, data, button)
	end
end

function PlayerComponent:onFilterSelectedChanged(slotData, filterFunc)
	if self.curComponent.onFilterSelectedChanged then
		self.curComponent:onFilterSelectedChanged(slotData, filterFunc)
	end
end

function PlayerComponent:onFilterClicked(slotData, isSelected)
	if self.curComponent.onFilterClicked then
		self.curComponent:onFilterClicked(slotData, isSelected)
	end
end

function PlayerComponent:onSearchChanged(slotData, filterFunc)
	if self.curComponent.onSearchChanged then
		self.curComponent:onSearchChanged(slotData, filterFunc)
	end
end

function PlayerComponent:postRenderOptionList(button, index, data)
	if self.curComponent and self.curComponent.postRenderOptionList then
		self.curComponent:postRenderOptionList(button, index, data)
	end
end

function PlayerComponent:onPartModelLoaded()
	local clothesComponent = self.components and self.components.clothes

	if clothesComponent and clothesComponent.onPartModelLoaded then
		clothesComponent:onPartModelLoaded()
	end

	if self.suitPoseBound then
		self:requestSuitShopPoseRefresh()
	end
end

function PlayerComponent:refreshPreset(tabName)
	pg.global.showBubbleMessageRaw(pg.getGameString("APPEARANCE_SAVE_SUCCESS"), 3)

	for index = 0, self.tabUList.itemCount - 1 do
		local data = self.tabUList:GetData(index)

		if data.tabName == tabName then
			local res, btn = self.tabUList:TryGetChildAt(index)

			if res then
				btn:OnClickSimulate()
			end

			self:onPresetEntranceClicked(self.components[data.name])
		end
	end
end

function PlayerComponent:onBuyItems(data)
	if self.curComponent and self.curComponent.onBuyItems then
		self.curComponent:onBuyItems(data)
	end
end

function PlayerComponent:onAvatarFashionScoreChanged(info)
	if self.components then
		if self.components.accessory then
			self.components.accessory:onAvatarFashionScoreChanged(info)
		end

		if self.components.hair then
			self.components.hair:onAvatarFashionScoreChanged(info)
		end

		if self.components.clothes then
			self.components.clothes:onAvatarFashionScoreChanged(info)
		end
	end
end

function PlayerComponent:setFootprintEffectVisible(visible)
	local handheldComponent = self.components and self.components.handheld

	if handheldComponent then
		handheldComponent:setFootprintEffectVisible(visible)
	end
end

function PlayerComponent:onVisibleChange(visible)
	if not self.avatarScene then
		return
	end

	local curEntity = self.avatarScene:getCurEntity()

	if not curEntity or not curEntity.cancelCustomShowPreview then
		return
	end

	if self.components.clothes then
		self.components.clothes:onVisibleChange(visible)
	end
end

function PlayerComponent:passToRightInfoComponent(originCmp, extra)
	return self.ctrl:passToRightInfoComponent(originCmp, extra)
end

function PlayerComponent:refreshPage(ignoreSelectFirst, itemId)
	if not self.curComponent or not self.curComponent.refreshPage then
		return
	end

	self.curComponent:refreshPage(ignoreSelectFirst, itemId)
end

function PlayerComponent:isSuitWearRequestCurrent(entity, requestId, component)
	return self.ctrl and not self.ctrl.isClosingPanel and self.ctrl.curComponent == self and self.curComponent == component and self.suitWearRequestId == requestId and self.avatarScene and not self.avatarScene.expire and self.avatarScene:getCurEntity() == entity and self.suitWearComponent ~= nil
end

function PlayerComponent:requestSuitWear(suitId, onComplete, onCancel)
	local selection = self.suitWearComponent and self.suitWearComponent:buildSelection(suitId)

	if not selection then
		return false
	end

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	local requestId = self.suitWearRequestId
	local entity = self.avatarScene:getCurEntity()
	local component = self.curComponent

	local function apply()
		if not self:isSuitWearRequestCurrent(entity, requestId, component) then
			return
		end

		local current = self.suitWearComponent:buildSelection(suitId)

		if current and self:applySuitSelection(current) and onComplete then
			onComplete()
		end
	end

	if not selection.isPreview and self.suitWearComponent:isCustomOutfit() then
		pg.global.showConfirmMsgRaw(pg.getGameString("COMMON_CONFIRM"), AppearanceRightInfoConfig.getText("confirmSuitReplace"), apply, false, function()
			if self:isSuitWearRequestCurrent(entity, requestId, component) and onCancel then
				onCancel()
			end
		end)
	else
		apply()
	end

	return true
end

function PlayerComponent:clearSuitPeripheralPreview(entity)
	local handheld = self.components.handheld

	if handheld then
		handheld:stopPeripheralPreviewAnimation()

		handheld.previewPoints = {}

		handheld:setFootprintEffectVisible(true)
	end

	HandheldAppearanceUtils.clear(entity)
end

function PlayerComponent:refreshSuitModels(entity, isPreview)
	local customization = entity.appearanceCustomization

	customization.formModelComponent:prune(AppearanceData)

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Shoes do
		local itemId = entity:getAppearanceConfigId(partId, true, true)
		local config = AppearanceData[itemId]
		local resource = config and customization.formModelComponent:resolveResource(itemId, config)

		ClientModelUtils.applyAppearancePart(entity, partId, itemId, resource)
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local itemId = entity:getAppearanceConfigId(partId, true, true)
		local config = AppearanceData[itemId]

		ClientModelUtils.applyAppearancePart(entity, partId, itemId, config and config.res)
	end

	self.components.accessory:refreshAccessory(true)

	local restored = customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

	if not restored then
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))

		return false
	end

	ClientModelUtils.refreshModels(entity, entity.eModel.modelModelView)
	self.components.clothes:applyClothesStainForEntity(entity, isPreview)
	customization.tailorComponent:reapply(AppearanceData)

	return true
end

function PlayerComponent:applySuitSelection(selection)
	local entity = self.avatarScene:getCurEntity()
	local customization = entity and entity.appearanceCustomization

	if not customization or customization.disposed or not entity.eModel then
		return false
	end

	AvatarUtils.cancelHairTie()

	if not customization.suitFormComponent:beforeRebuild() then
		return false
	end

	if not self.suitWearComponent:apply(selection) then
		customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

		return false
	end

	self:clearSuitPeripheralPreview(entity)

	if not self:refreshSuitModels(entity, selection.isPreview) then
		return false
	end

	if not selection.isPreview then
		pg.me.delayRecordHairInfo = nil

		if selection.hairId then
			local requestId = self.suitWearRequestId

			AvatarUtils.applyHairPresetOrRuntimeDefault(selection.hairId, function()
				self:refreshSuitHairPreset(entity, selection, requestId)
			end, self.avatarScene, selection.hairParts)
		end
	end

	local restored = customization.persistence:restorePreview(selection.suitId)

	if not restored then
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
	end

	if selection.accessoryOverflow then
		local text = AppearanceRightInfoConfig.getText("accessorySlotsFull")

		if text ~= "" then
			pg.global.showBubbleMessageRaw(text)
		end
	end

	self.avatarScene:playShowAnimation(self.curPresetKey, self.components.clothes:getSuitShowAnimKey(selection.suitId))
	self.components.clothes:focusAppearanceCamera()

	return true
end

function PlayerComponent:unequipSuitExtras(suitId, onComplete)
	local selection = self.suitWearComponent and self.suitWearComponent:buildSelection(suitId)
	local entity = self.avatarScene:getCurEntity()
	local customization = entity and entity.appearanceCustomization

	if not selection or not customization or customization.disposed or not entity.eModel then
		return false
	end

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	local state = customization.suitFormComponent:getState()
	local formSuitId, formIndex = state and state.itemId, state and state.index

	AvatarUtils.cancelHairTie()

	if not customization.suitFormComponent:beforeRebuild() then
		return false
	end

	if not self.suitWearComponent:unequipExtras(selection) then
		customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

		return false
	end

	if selection.isPreview and not self:prepareSuitHairPreviewRestore(entity) then
		customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

		return false
	end

	self:clearSuitPeripheralPreview(entity)

	if not selection.isPreview then
		pg.me.delayRecordHairInfo = nil
	end

	if not self:refreshSuitModels(entity, selection.isPreview) then
		return false
	end

	self:restoreSuitFormAfterEdit(entity, formSuitId, formIndex)

	if onComplete then
		onComplete()
	end

	self.components.clothes:focusAppearanceCamera()

	return true
end

function PlayerComponent:restoreSuitFormAfterEdit(entity, suitId, index)
	if not suitId then
		return true
	end

	local customization = entity.appearanceCustomization

	if customization.formModelComponent:getSelectedIndex(suitId, AppearanceData, AppearanceSuitData) == index then
		return true
	end

	local restored = customization.formModelComponent:preview(suitId, index, AppearanceData, AppearanceSuitData)

	if not restored then
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
	end

	return restored
end

function PlayerComponent:refreshSuitHairPreset(entity, selection, requestId)
	if not self.ctrl or self.ctrl.isClosingPanel or self.suitWearRequestId ~= requestId or not self.avatarScene or self.avatarScene:getCurEntity() ~= entity or not self.suitWearComponent or not self.suitWearComponent:isEquipped(selection, false) or not self.suitWearComponent:isEquipped(selection, true) then
		return
	end

	local customization = entity.appearanceCustomization

	if not customization or customization.disposed then
		return
	end

	local state = customization.suitFormComponent:getState()
	local suitId, index = state and state.itemId, state and state.index

	if not customization.suitFormComponent:beforeRebuild() then
		return
	end

	AvatarUtils.refreshHairByCustom()
	customization.formModelComponent:prune(AppearanceData)

	local restored = customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

	if not restored then
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))

		return
	end

	self:restoreSuitFormAfterEdit(entity, suitId, index)
end

function PlayerComponent:toggleSuitItem(itemId, onComplete)
	local points = self.suitWearComponent:getPeripheralPoints(itemId)
	local pointId = points and points[1]
	local entity = self.avatarScene:getCurEntity()
	local customization = entity and entity.appearanceCustomization

	if not pointId or pointId < AppearancePointEnum.FootPrint or pointId > AppearancePointEnum.Effect or not customization or customization.disposed or not entity.eModel then
		return false
	end

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	local state = customization.suitFormComponent:getState()
	local suitId, index = state and state.itemId, state and state.index

	if not customization.suitFormComponent:beforeRebuild() then
		return false
	end

	local equipped = entity:getAppearanceConfigId(pointId, true, true) == itemId
	local isPreview = not pg.me.appearanceInfo[itemId]

	if isPreview then
		if equipped then
			for _, slotId in ipairs(points) do
				entity:cancelCustomShowPreview(slotId)
			end
		else
			entity:setCustomShowPreview(itemId, true)
		end
	else
		for _, slotId in ipairs(points) do
			entity:cancelCustomShowPreview(slotId, true)
		end

		entity:setCustomShow(itemId, not equipped)
	end

	self:clearSuitPeripheralPreview(entity)

	if not self:refreshSuitModels(entity, isPreview) then
		return false
	end

	self:restoreSuitFormAfterEdit(entity, suitId, index)

	if not equipped then
		local data = self.model:getPeripheralConfig(itemId)

		if data then
			self.components.handheld:playPointPreview(pointId, data, true)
		end
	end

	if onComplete then
		onComplete()
	end

	self.components.handheld:focusAppearanceCamera(pointId, not equipped and itemId or nil)

	return true
end

function PlayerComponent:cancelSuitPreview(selection, onComplete)
	local entity = self.avatarScene:getCurEntity()
	local customization = entity and entity.appearanceCustomization

	if not selection or not selection.isPreview or selection.entity ~= entity or not customization or customization.disposed or not entity.eModel then
		return false
	end

	local manager = AvatarUtils.getAvatarManager(self.avatarScene)

	if not manager or not manager.avatarHair then
		return false
	end

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	if not customization.suitFormComponent:beforeRebuild() then
		return false
	end

	if not self.suitWearComponent:cancelPreview(selection) then
		customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

		return false
	end

	if not self:prepareSuitHairPreviewRestore(entity) then
		customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

		return false
	end

	self:clearSuitPeripheralPreview(entity)

	if not self:refreshSuitModels(entity, false) then
		return false
	end

	local suitId = LuaUIUtils.tryGetEquippedSuitId(entity)

	if suitId and not customization.persistence:restorePreview(suitId) then
		pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
	end

	if onComplete then
		onComplete()
	end

	self.components.clothes:focusAppearanceCamera()

	return true
end

function PlayerComponent:toggleSuitHair(hairId, onComplete)
	local entity = self.avatarScene:getCurEntity()
	local customization = entity and entity.appearanceCustomization

	if not customization or customization.disposed or not entity.eModel then
		return false
	end

	local selection = {
		entity = entity,
		hairId = hairId,
		slots = {},
		hairParts = {},
		isPreview = not LuaUIUtils.isHairSuitClaimed(pg.me, hairId)
	}

	if not self.suitWearComponent:buildHairSelection(selection) then
		return false
	end

	local manager = AvatarUtils.getAvatarManager(self.avatarScene)

	if not manager or not manager.avatarHair then
		return false
	end

	self.suitWearRequestId = (self.suitWearRequestId or 0) + 1

	local equipped = self.suitWearComponent:isEquipped(selection, true)
	local state = customization.suitFormComponent:getState()
	local suitId, index = state and state.itemId, state and state.index

	AvatarUtils.cancelHairTie()

	if not customization.suitFormComponent:beforeRebuild() then
		return false
	end

	if equipped and selection.isPreview then
		self.suitWearComponent:cancelPreview(selection)

		if not self:prepareSuitHairPreviewRestore(entity) then
			customization.suitFormComponent:afterRebuild(AppearanceData, AppearanceSuitData)

			return false
		end
	else
		if not equipped and selection.hairAssetId then
			manager.avatarHair:OnHairSuitChanged(nil, selection.hairAssetId)
		end

		self.suitWearComponent:writeRange(selection, AppearancePointEnum.Fringe, AppearancePointEnum.Plait, equipped)
	end

	if not self:refreshSuitModels(entity, selection.isPreview) then
		return false
	end

	if not selection.isPreview then
		pg.me.delayRecordHairInfo = nil

		if not equipped then
			local requestId = self.suitWearRequestId

			AvatarUtils.applyHairPresetOrRuntimeDefault(hairId, function()
				self:refreshSuitHairPreset(entity, selection, requestId)
			end, self.avatarScene)
		end
	end

	self:restoreSuitFormAfterEdit(entity, suitId, index)

	if onComplete then
		onComplete()
	end

	self.components.hair:focusAppearanceCamera()

	return true
end

function PlayerComponent:clearSuitHairPreviewRestore()
	local restore = self.suitHairPreviewRestore

	self.suitHairPreviewRestore = nil

	if restore and restore.entity.modelPartModelAllLoaded == restore.callback then
		restore.entity.modelPartModelAllLoaded = restore.previous
	end

	if restore then
		restore.owner = nil
	end
end

function PlayerComponent:prepareSuitHairPreviewRestore(entity)
	self:clearSuitHairPreviewRestore()

	local manager = AvatarUtils.getAvatarManager(self.avatarScene)

	if not manager or not manager.avatarHair then
		return false
	end

	local hairData = {
		customShow = {},
		hairInfo = {}
	}

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		hairData.customShow[partId] = entity:getAppearanceConfigId(partId, false) or 0
	end

	local hairId = LuaUIUtils.tryGetHairSuitId(hairData.customShow)
	local hairConfig = hairId and AvatarHairSuitData[hairId]
	local pending = pg.me.delayRecordHairInfo
	local preset = hairId and pg.me.hairCustom and pg.me.hairCustom[hairId]
	local presetData = preset and preset.index ~= 0 and preset[preset.index]

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		if hairData.customShow[partId] ~= 0 then
			local saved = entity.curShow

			hairData.hairInfo[partId] = pending and pending.hairCustomData and pending.hairCustomData[partId] or saved and saved.customShow[partId] == hairData.customShow[partId] and saved.hairInfo and saved.hairInfo[partId] or presetData and presetData.hairInfo and presetData.hairInfo[partId]
		end
	end

	if hairConfig and hairConfig.assetId then
		manager.avatarHair:OnHairSuitChanged(nil, hairConfig.assetId)
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		ClientModelUtils.applyHairCustomData(entity, hairData, partId)
	end

	local restore = {
		owner = self,
		entity = entity,
		view = entity.eModel.modelModelView,
		hairData = hairData,
		requestId = self.suitWearRequestId,
		previous = entity.modelPartModelAllLoaded
	}

	function restore.callback()
		if restore.invoked then
			return
		end

		restore.invoked = true

		local owner = restore.owner

		if owner and owner.suitHairPreviewRestore == restore then
			owner:clearSuitHairPreviewRestore()
		else
			owner = nil
		end

		local previous = restore.previous

		restore.previous = nil

		if previous then
			previous()
		end

		if owner then
			owner:applySuitHairPreviewRestore(restore)
		end

		restore.entity, restore.view, restore.hairData = nil
	end

	self.suitHairPreviewRestore = restore
	entity.modelPartModelAllLoaded = restore.callback

	return true
end

function PlayerComponent:applySuitHairPreviewRestore(restore)
	local entity = restore.entity

	if self.suitWearRequestId ~= restore.requestId or not self.ctrl or self.ctrl.isClosingPanel or not self.avatarScene or self.avatarScene:getCurEntity() ~= entity or not entity.eModel or entity.eModel.modelModelView ~= restore.view then
		return
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		if (entity:getAppearanceConfigId(partId, true, true) or 0) ~= restore.hairData.customShow[partId] then
			return
		end
	end

	local parts = entity.eModel.modelModelViewPartModelInfo

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local config = AppearanceData[restore.hairData.customShow[partId]]

		if config and parts:GetPartResId(partId) == config.res then
			ClientModelUtils.applyHairCustomData(entity, restore.hairData, partId)
		end
	end
end

return PlayerComponent
