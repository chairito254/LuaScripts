-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceRightInfoPresentationComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ItemData = require("Data.item_data")
local ItemConst = require("Common.Const.ItemConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AppearancePointData = require("Data.appearance_point_data")
local ItemTypeShowData = require("Data.item_type_show_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AppearanceRightInfoConfig = require("Guis.Panels.AppearanceV2.Component.Common.AppearanceRightInfoConfig")
local AppearanceRightInfoPresentationComponent = Class.LightClass("AppearanceRightInfoPresentationComponent", UIComponent)

AppearanceRightInfoPresentationComponent.BUTTON_GROUP_PAGE = {
	none = 5
}
AppearanceRightInfoPresentationComponent.THUMBNAIL_SCROLL_INSETS = {
	bottom = 220,
	contentTop = 12
}

function AppearanceRightInfoPresentationComponent:onCtor(rightInfo)
	self._visible = true
	self.rightInfo = rightInfo
	self.expanded = false
	self.disposed = false
end

function AppearanceRightInfoPresentationComponent:bind(wardrobe)
	if self.wardrobe == wardrobe then
		return true
	end

	self:clearView()

	return self:bindWardrobe(wardrobe)
end

function AppearanceRightInfoPresentationComponent:setExpanded(expanded)
	if self.disposed then
		return
	end

	self.expanded = expanded == true

	if not self.expanded then
		self.rightInfo:resetPrivilegePreview()
	end

	if not self.expanded and NotNil(self.wardrobe) then
		self.rightInfo.selectedPage = self.rightInfo.TAB_PAGE_INDEX.info

		self.rightInfo:selectSingleTab(self.wardrobe)
	end

	self:refresh(self.wardrobe)
end

function AppearanceRightInfoPresentationComponent:getSuitAction(selection, equipped)
	if equipped then
		return "unequipExtras"
	end

	return selection and selection.isPreview and "previewSuit" or "wearSuit"
end

function AppearanceRightInfoPresentationComponent:refreshSuitButton(show)
	self.suitButton.gameObject:SetActiveEx(show)

	if not show then
		return
	end

	local player = self.rightInfo.ctrl.components.player

	if not player.suitWearComponent:hasExtraParts(self.rightInfo.itemId) then
		self.suitButton.gameObject:SetActiveEx(false)

		return
	end

	local selection = player.suitWearComponent:buildSelection(self.rightInfo.itemId)

	if not selection then
		self.suitButton.gameObject:SetActiveEx(false)

		return
	end

	local equipped = player.suitWearComponent:isFullSuitDisplayed(self.rightInfo.itemId)
	local text = self.rightInfo.view:getWardrobeRefs().suitButtonText
	local action = self:getSuitAction(selection, equipped)

	ClientTextUtils.setText(text, AppearanceRightInfoConfig.getText(action))
	self.suitButton:TryChangePage("IconSwitch", action == "unequipExtras" and 0 or 1)

	local icon = self.rightInfo.view:getWardrobeRefs().suitIconUImage

	icon.url = action == "unequipExtras" and "$UI_AllCreation_Popup_Works_Uninstall.png" or "$UI_AllCreation_Popup_Works_Suit3.png"
end

local function setGlassLabelText(content)
	local text = content:GetComponent("ObjectReference"):GetRefValue("textUSDFText")

	ClientTextUtils.setText(text, pg.getGameString("LOTTERY_REWARD_RARITY_6"))
end

function AppearanceRightInfoPresentationComponent:refreshThumbnailGlass(container, visible)
	container:SetActive(visible)

	if not visible then
		return
	end

	if NotNil(container.content) then
		setGlassLabelText(container.content)
	elseif self.loadingGlassContainer ~= container then
		self.loadingGlassContainer = container

		container:LoadDefaultUrlManually(function(content)
			if self.loadingGlassContainer ~= container then
				return
			end

			self.loadingGlassContainer = nil

			if NotNil(content) then
				setGlassLabelText(content)
			else
				container:SetActive(false)
			end
		end)
	end
end

function AppearanceRightInfoPresentationComponent:refreshHeader()
	local refs = self.rightInfo.view:getWardrobeRefs()

	ClientTextUtils.setText(refs.tab01TextUSDFText, AppearanceRightInfoConfig.getText("detailsTab"))
	ClientTextUtils.setText(refs.tab02TextUSDFText, AppearanceRightInfoConfig.getText("cropTab"))

	local extra = self.rightInfo.extra or {}
	local item = ItemData[self.rightInfo.itemId] or {}
	local displayType = ItemTypeShowData[item.displayType]
	local suit = AppearanceSuitData[self.rightInfo.itemId]
	local logo = suit and suit.logo
	local hasLogo = self.rightInfo.isClothesSuit == true and type(logo) == "string" and logo ~= ""

	if hasLogo then
		self.thumbnailLogo.url = logo
	end

	local showLogo = self.showThumbnail and hasLogo

	self.thumbnailLogoGroup.gameObject:SetActiveEx(showLogo)
	self.wardrobe:TryChangePage("Quality", item.quality or 0)
	self:refreshThumbnailGlass(refs.labelGlassUContainer, showLogo and item.quality == ItemConst.ITEM_QUALITY.RAINBOW)
	ClientTextUtils.setText(self.details:GetRefValue("textNameUSDFText"), extra.name or "")

	local partId = LuaUIUtils.getClothesPrimarySlot(self.rightInfo.itemId)
	local part = partId and AppearancePointData[partId]
	local typeText = self.rightInfo.isClothesSuit and pg.getGameString("APPEARANCE_SUIT") or part and part.text and pg.getLocalizationText(part.text) or displayType and pg.getLocalizationText(displayType.type) or ""

	ClientTextUtils.setText(self.details:GetRefValue("type"), typeText)
	ClientTextUtils.setText(self.details:GetRefValue("fashionValue"), extra.fashion or "")
	self.details:GetRefValue("fashionUImage").gameObject:SetActiveEx(extra.fashion ~= nil)
	self.details:GetRefValue("fashionValue").gameObject:SetActiveEx(extra.fashion ~= nil)
	self.detailFashionButton.gameObject:SetActiveEx(extra.fashion ~= nil)

	self.detailFashionButton.enabledTooltip = extra.fashion ~= nil
	self.detailFashionButton.tooltipMode = 1

	if extra.fashion ~= nil then
		function self.detailFashionButton.luaRenderTooltip(_, tooltip)
			self.rightInfo.view:renderFashionTips(tooltip, extra.fashion)
		end
	else
		self.detailFashionButton.luaRenderTooltip = nil
	end
end

function AppearanceRightInfoPresentationComponent:refresh(wardrobe)
	if self.disposed or not NotNil(wardrobe) then
		return
	end

	if not self:bind(wardrobe) then
		return
	end

	self:refreshWardrobe()
end

function AppearanceRightInfoPresentationComponent:update(wardrobe)
	self.buttonGroupPage = self.rightInfo.view.wardrobeButtonGroup

	self:refresh(wardrobe)
end

function AppearanceRightInfoPresentationComponent:onSuitClicked()
	if self.disposed or not self.rightInfo.isClothesSuit then
		return
	end

	local player = self.rightInfo.ctrl.components.player
	local itemId = self.rightInfo.itemId

	if not player.suitWearComponent:hasExtraParts(itemId) then
		return
	end

	local selection = player.suitWearComponent:buildSelection(itemId)

	if not selection then
		return
	end

	local function onComplete()
		if self.disposed or self.rightInfo.itemId ~= itemId then
			return
		end

		self.rightInfo:refreshAfterSuitEdit()
		self:refresh(self.wardrobe)
	end

	if player.suitWearComponent:isFullSuitDisplayed(itemId) then
		player:unequipSuitExtras(itemId, onComplete)
	else
		player:requestSuitWear(itemId, onComplete)
	end
end

function AppearanceRightInfoPresentationComponent:clearView()
	self:clearWardrobe()

	self.loadingGlassContainer = nil

	if NotNil(self.thumbnailLayout) then
		self.thumbnailLayout.gameObject:SetActiveEx(false)
	end

	if NotNil(self.wardrobe) then
		local refs = self.rightInfo.view:getWardrobeRefs()

		refs.labelGlassUContainer:SetActive(false)
		refs.itemDesc:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, false)
		refs.sourceListUList:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, false)
	end

	for _, field in ipairs({
		"collapseButton",
		"suitButton",
		"detailFashionButton"
	}) do
		local button = self[field]

		if NotNil(button) then
			button.luaClick = nil
			button.luaRenderTooltip = nil

			button.gameObject:SetActiveEx(false)
		end

		self[field] = nil
	end

	self.details = nil
	self.thumbnailLayout = nil
	self.thumbnailTitle = nil
	self.thumbnailLogo = nil
	self.thumbnailLogoGroup = nil
	self.infoLayout = nil
	self.showThumbnail = nil
	self.wardrobe = nil
end

function AppearanceRightInfoPresentationComponent:captureNativeLayout(widget)
	local rect = widget.rectTransform

	return {
		parent = rect.parent,
		sibling = rect:GetSiblingIndex(),
		sizing = {
			adaptiveHeight = widget.adaptiveHeight,
			minHeight = widget.minHeight,
			maxHeight = widget.maxHeight
		},
		rect = {
			anchorMin = rect.anchorMin,
			anchorMax = rect.anchorMax,
			pivot = rect.pivot,
			anchoredPosition = rect.anchoredPosition,
			sizeDelta = rect.sizeDelta,
			localScale = rect.localScale,
			localRotation = rect.localRotation
		}
	}
end

function AppearanceRightInfoPresentationComponent:restoreNativeLayout(widget, state)
	if not NotNil(widget) or not state or not NotNil(state.parent) then
		return
	end

	local rect = widget.rectTransform

	rect:SetParent(state.parent, false)
	rect:SetSiblingIndex(state.sibling)

	for key, value in pairs(state.rect) do
		rect[key] = value
	end

	for key, value in pairs(state.sizing) do
		widget[key] = value
	end
end

function AppearanceRightInfoPresentationComponent:bindWardrobe(wardrobe)
	local refs = self.rightInfo.view:getWardrobeRefs()

	self.wardrobe = wardrobe
	self.suitButton = refs.btnSuitUButton
	self.details = refs.productDetailsObjectReference
	self.collapseButton = self.details:GetRefValue("btnTriangleUButton")
	self.headerArrow = refs.headerArrowUImage
	self.headerArrowFlip = self.headerArrow.flipType
	self.thumbnailLayout = refs.thumbnailLayoutULayoutBox
	self.thumbnailTitle = refs.thumbnailTitleULayoutBox
	self.thumbnailLogo = refs.thumbnailLogoUImage
	self.thumbnailLogoGroup = refs.thumbnailLogoGroupUWidget
	self.detailFashionButton = refs.btnDetailFashionUButton
	self.infoLayout = refs.infoLayoutULayoutBox
	self.nativeScroll = refs.nativeScroll
	self.nativeInfoTitle = self.nativeScroll.transform.parent
	self.nativeInfoContainer = self.nativeInfoTitle.parent.gameObject
	self.nativeInfoButtons = refs.nativeInfoButtonsRectTransform

	assert(NotNil(self.nativeInfoButtons), "[WardrobeNew] Missing Information/VBBtn")

	self.nativeInfoActive = self.nativeInfoContainer.activeSelf
	self.nativeContent = refs.detailContent
	self.nativeButtons = refs.buttonLayout
	self.nativeTitle = refs.titleContainer
	self.nativeFooter = refs.footerLayoutULayoutBox
	self.nativeSourceList = refs.listUList
	self.nativeHeader = self.details:GetComponent("UWidget")
	self.nativeHeaderLeftStates = {}

	for _, key in ipairs({
		"headerQualityRectTransform",
		"headerTypeRectTransform"
	}) do
		local child = refs[key]

		if NotNil(child) then
			self.nativeHeaderLeftStates[#self.nativeHeaderLeftStates + 1] = {
				rect = child,
				position = child.anchoredPosition
			}
		end
	end

	self.nativeLayoutState = {}
	self.thumbnailRowSpacing = self.thumbnailLayout.rowSpacing

	for _, field in ipairs({
		"thumbnailLayout",
		"thumbnailTitle",
		"infoLayout",
		"nativeButtons",
		"nativeScroll",
		"nativeTitle",
		"nativeContent",
		"nativeHeader"
	}) do
		self.nativeLayoutState[field] = self:captureNativeLayout(self[field])
	end

	self.nativeSourceState = {
		maxHeight = self.nativeSourceList.maxHeight,
		ScrollType = self.nativeSourceList.ScrollType,
		EnableDrag = self.nativeSourceList.EnableDrag
	}

	local buyButton = refs.btnBuyUButton

	self.nativePrice = buyButton and buyButton:GetComponent("ObjectReference"):GetRefValue("listUList")

	if NotNil(self.nativePrice) then
		self.nativeLayoutState.nativePrice = self:captureNativeLayout(self.nativePrice)
		self.nativePriceActive = self.nativePrice.gameObject.activeSelf
		self.nativeBuyGroup = buyButton.transform.parent
	end

	function self.collapseButton.luaClick()
		self:setExpanded(not self.expanded)
	end

	function self.suitButton.luaClick()
		self:onSuitClicked()
	end

	return true
end

function AppearanceRightInfoPresentationComponent:restoreWardrobeLayout()
	if not self.nativeLayoutState then
		return
	end

	for _, field in ipairs({
		"thumbnailLayout",
		"thumbnailTitle",
		"infoLayout",
		"nativeButtons",
		"nativeTitle",
		"nativeScroll",
		"nativeContent",
		"nativeHeader"
	}) do
		self:restoreNativeLayout(self[field], self.nativeLayoutState[field])
	end

	self.thumbnailLayout.rowSpacing = self.thumbnailRowSpacing

	self:setSourceListMask(false)

	for _, state in ipairs(self.nativeHeaderLeftStates or {}) do
		state.rect.anchoredPosition = state.position
	end

	if NotNil(self.nativeSourceList) then
		for key, value in pairs(self.nativeSourceState) do
			self.nativeSourceList[key] = value
		end
	end

	if NotNil(self.nativePrice) then
		self:restoreNativeLayout(self.nativePrice, self.nativeLayoutState.nativePrice)
		self.nativePrice.gameObject:SetActiveEx(self.nativePriceActive)
	end

	if NotNil(self.nativeTitle) then
		self.nativeTitle.gameObject:SetActiveEx(true)
	end

	if NotNil(self.nativeInfoContainer) then
		self.nativeInfoContainer:SetActiveEx(self.nativeInfoActive)
	end
end

function AppearanceRightInfoPresentationComponent:fitThumbnailSpacing()
	self.thumbnailTitle.adaptiveHeight = true
	self.thumbnailTitle.minHeight, self.thumbnailTitle.maxHeight = 0, 0
	self.thumbnailLayout.rowSpacing = 0
end

function AppearanceRightInfoPresentationComponent:refreshHeaderArrow()
	self.headerArrow.flipType = self.showThumbnail and 0 or 2
end

function AppearanceRightInfoPresentationComponent:setSourceListMask(thumbnail)
	if thumbnail and not NotNil(self.sourceListMask) then
		local view = self.nativeSourceList.content.transform.parent
		local mask = view:GetComponent("RectMask2D")

		if NotNil(mask) then
			self.sourceListMask, self.sourceListMaskEnabled = mask, mask.enabled
		end
	end

	if NotNil(self.sourceListMask) then
		if thumbnail then
			self.sourceListMask.enabled = false
		else
			self.sourceListMask.enabled = self.sourceListMaskEnabled
		end
	end
end

function AppearanceRightInfoPresentationComponent:fitThumbnailHeader()
	local width = self.nativeScroll.rectTransform.rect.width

	self.infoLayout:SetSizeX(width)

	local originalWidth = self.nativeLayoutState.nativeHeader.rect.sizeDelta.x
	local headerWidth = math.min(originalWidth, width)

	self.nativeHeader:SetSizeX(headerWidth)

	for _, state in ipairs(self.nativeHeaderLeftStates) do
		state.rect.anchoredPosition = CS.UnityEngine.Vector2(state.position.x + (originalWidth - headerWidth) / 2, state.position.y)
	end
end

function AppearanceRightInfoPresentationComponent:getThumbnailMinHeight()
	local insets = self.THUMBNAIL_SCROLL_INSETS

	return math.max(0, self.nativeScroll.rectTransform.rect.height - insets.contentTop - insets.bottom)
end

function AppearanceRightInfoPresentationComponent:layoutWardrobe(showThumbnail)
	local changed = self.showThumbnail ~= showThumbnail

	if changed then
		self:restoreWardrobeLayout()

		if not showThumbnail then
			self.nativeTitle.transform:SetParent(self.nativeInfoTitle, false)
			self.nativeTitle.transform:SetSiblingIndex(0)
			self.nativeButtons.transform:SetParent(self.nativeInfoButtons, false)
			self.nativeButtons.transform:SetSiblingIndex(0)
		end
	end

	self.showThumbnail = showThumbnail

	self.thumbnailLayout.gameObject:SetActiveEx(showThumbnail)
	self.nativeTitle.gameObject:SetActiveEx(true)
	self.nativeInfoContainer:SetActiveEx(not showThumbnail)
	self.nativeScroll.gameObject:SetActiveEx(not showThumbnail)

	self.nativeContent.adaptiveHeight = true
	self.nativeContent.minHeight, self.nativeContent.maxHeight = 0, 0

	self.nativeContent:SetSizeX(self.nativeScroll.rectTransform.rect.width)

	return changed
end

function AppearanceRightInfoPresentationComponent:enableWardrobeScrolling()
	if not self:isWardrobeLayoutReady() then
		return
	end

	local tool = self.nativeScroll.scrollTool

	if tool.scrollType ~= CS.XGUI.EScrollType.Vertical then
		tool.scrollType = CS.XGUI.EScrollType.Vertical
	end

	tool.enableDrag = true

	tool:SetScrollable(true)
	tool:SetClamped()
	self.nativeScroll:SetDragEventEnabled(true)
end

function AppearanceRightInfoPresentationComponent:releaseNestedScrollInput()
	local lists = self.nativeContent:GetComponentsInChildren(typeof(CS.XGUI.UList), true)

	for index = 0, lists.Length - 1 do
		local list = lists[index]

		if list.ScrollType == CS.XGUI.EScrollType.None then
			CS.XGUI.EventSystems.DragEventListener.Remove(list.gameObject)
			CS.XGUI.EventSystems.ScrollEventListener.Remove(list.gameObject)

			if NotNil(list.content) then
				local mask = list.content.transform.parent:GetComponent("RectMask2D")

				if NotNil(mask) then
					mask.enabled = false
				end
			end
		end
	end
end

function AppearanceRightInfoPresentationComponent:rebuildWardrobeLayout()
	self:enableWardrobeScrolling()
	self:setSourceListMask(self.showThumbnail)

	if self.showThumbnail then
		self.thumbnailLayout.minHeight = self:getThumbnailMinHeight()
	end

	if not self.showThumbnail then
		CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(self.nativeTitle)

		local footer = self.nativeButtons.transform.parent:GetComponent("ULayoutBox")

		CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(NotNil(footer) and footer or self.nativeButtons)

		local rect = self.nativeScroll.rectTransform
		local parent = rect.parent
		local titleRect = self.nativeTitle.rectTransform
		local buttonRect = self.nativeButtons.rectTransform
		local top = parent:InverseTransformPoint(titleRect:TransformPoint(CS.UnityEngine.Vector3(titleRect.rect.xMin, titleRect.rect.yMin, 0)))
		local bottom = parent:InverseTransformPoint(buttonRect:TransformPoint(CS.UnityEngine.Vector3(buttonRect.rect.xMin, buttonRect.rect.yMax, 0)))

		rect.anchorMin = CS.UnityEngine.Vector2(0, 0)
		rect.anchorMax = rect.anchorMin
		rect.pivot = rect.anchorMin
		rect.anchoredPosition = CS.UnityEngine.Vector2(top.x - parent.rect.xMin, bottom.y - parent.rect.yMin)

		self.nativeScroll:SetSizeY(math.max(1, top.y - bottom.y))
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(self.nativeContent)

	if self.rightInfo.refreshContentListWidthIfNeeded and self.rightInfo:refreshContentListWidthIfNeeded() then
		CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(self.nativeContent)
	end

	local preferredHeight = self.nativeContent:GetPreferredHeight(self.nativeScroll.rectTransform.rect.width)
	local bottomInset = self.THUMBNAIL_SCROLL_INSETS.bottom

	self.nativeContent.minHeight = math.max(1, preferredHeight + bottomInset)

	self.nativeContent:SetSizeY(self.nativeContent.minHeight)
	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(self.nativeScroll)
	self:releaseNestedScrollInput()
end

function AppearanceRightInfoPresentationComponent:isWardrobeLayoutReady()
	if not self.nativeScroll.gameObject.activeInHierarchy then
		return false
	end

	local scale = self.nativeScroll.rectTransform.lossyScale

	return scale.x ~= 0 and scale.y ~= 0 and scale.z ~= 0
end

function AppearanceRightInfoPresentationComponent:onShow()
	self:scheduleWardrobeLayout(false)
end

function AppearanceRightInfoPresentationComponent:onHide()
	self:cancelWardrobeLayout(true)
end

function AppearanceRightInfoPresentationComponent:onVisibleChange(visible)
	if visible then
		self:onShow()
	else
		self:onHide()
	end
end

function AppearanceRightInfoPresentationComponent:getWardrobeLayoutSize()
	local rect = self.nativeScroll.rectTransform.rect

	return {
		rect.width,
		rect.height,
		self.nativeContent.rectTransform.rect.height,
		self.nativeContent:GetPreferredHeight(rect.width)
	}
end

function AppearanceRightInfoPresentationComponent:scheduleWardrobeLayout(resetScroll, verifyingLayout)
	if self.disposed or not NotNil(self.wardrobe) then
		return
	end

	self.nativeLayoutResetScroll = self.nativeLayoutResetScroll or resetScroll

	if not verifyingLayout then
		self.nativeLayoutSize = nil
	end

	if self.nativeLayoutFrameId then
		return
	end

	local wardrobe = self.wardrobe
	local scheduledFrame = CS.UnityEngine.Time.frameCount
	local frameId

	frameId = require("Core.Timer.TimerManager").addNextFrameCb(function()
		if self.nativeLayoutFrameId ~= frameId or self.disposed or self.wardrobe ~= wardrobe then
			return
		end

		self.nativeLayoutFrameId = nil

		if not self:isWardrobeLayoutReady() then
			return
		end

		if CS.UnityEngine.Time.frameCount <= scheduledFrame then
			self:scheduleWardrobeLayout(false, true)

			return
		end

		local size = self:getWardrobeLayoutSize()
		local stable = self.nativeLayoutSize ~= nil

		for index, value in ipairs(size) do
			if not stable or math.abs(value - self.nativeLayoutSize[index]) > 0.1 then
				stable = false

				break
			end
		end

		if stable then
			if self.nativeLayoutResetScroll then
				self.nativeScroll:SetNormalizedScrollPositionEx(0, self.showThumbnail and 0 or 1)
			end

			self.nativeLayoutResetScroll, self.nativeLayoutSize = nil

			return
		end

		self:rebuildWardrobeLayout()

		self.nativeLayoutSize = self:getWardrobeLayoutSize()

		self:scheduleWardrobeLayout(false, true)
	end)
	self.nativeLayoutFrameId = frameId
end

function AppearanceRightInfoPresentationComponent:cancelWardrobeLayout(keepReset)
	if self.nativeLayoutFrameId then
		require("Core.Timer.TimerManager").delFrameCb(self.nativeLayoutFrameId)
	end

	self.nativeLayoutFrameId = nil
	self.nativeLayoutSize = nil

	if not keepReset then
		self.nativeLayoutResetScroll = nil
	end
end

function AppearanceRightInfoPresentationComponent:refreshTabSelection()
	for page, tab in pairs(self.rightInfo.tabGroup or {}) do
		local selected = self.expanded == true and page == self.rightInfo.selectedPage

		tab.isSelected = selected

		tab:TryChangePage("button", tab.targetState, true)

		local refs = self.rightInfo.view:getWardrobeRefs()
		local background = refs["tab0" .. page .. "SelectedBackgroundUWidget"]

		if NotNil(background) then
			local widget = background

			widget:SetForceActive(CS.XGUI.ForceActiveSource.Business, selected)
			widget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not selected)
		end
	end
end

function AppearanceRightInfoPresentationComponent:refreshWardrobe()
	local refs = self.rightInfo.view:getWardrobeRefs()
	local info = self.rightInfo.selectedPage == self.rightInfo.TAB_PAGE_INDEX.info
	local showDetails = self.expanded and info
	local isPetAccessory = self.rightInfo.extra and self.rightInfo.extra.accessoryId ~= nil
	local hasSuit = not isPetAccessory and self.rightInfo.contentComponent:resolveSuitId(self.rightInfo.itemId, self.rightInfo:getCurrentBody()) ~= nil
	local changed = self:layoutWardrobe(not self.expanded and info)

	self:refreshHeader()
	self.collapseButton.gameObject:SetActiveEx(true)
	self:refreshHeaderArrow()
	self:refreshTabSelection()
	refs.itemDesc:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not showDetails)

	local list = refs.sourceListUList

	list:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not showDetails or not hasSuit)
	list.gameObject:SetActiveEx(showDetails and hasSuit)

	if self.rightInfo:isAccessoryInfo() then
		self.rightInfo:setupAccessoryActions(self.showThumbnail)
	else
		self.rightInfo.view:setWardrobeButtonGroup(self.buttonGroupPage or self.BUTTON_GROUP_PAGE.none)
	end

	self:refreshSuitButton(info and self.rightInfo.isClothesSuit)
	self.rightInfo.view:refreshWardrobeDivider()

	local resetScroll = changed or self.nativeItemId ~= self.rightInfo.itemId or self.nativePage ~= self.rightInfo.selectedPage

	if self:isWardrobeLayoutReady() then
		self:rebuildWardrobeLayout()

		if resetScroll then
			self.nativeScroll:SetNormalizedScrollPositionEx(0, self.showThumbnail and 0 or 1)
		end
	end

	self:scheduleWardrobeLayout(resetScroll)

	self.nativeItemId, self.nativePage = self.rightInfo.itemId, self.rightInfo.selectedPage
end

function AppearanceRightInfoPresentationComponent:clearWardrobe()
	self:cancelWardrobeLayout()

	if not self.nativeLayoutState then
		return
	end

	self:restoreWardrobeLayout()

	if NotNil(self.headerArrow) then
		self.headerArrow.flipType = self.headerArrowFlip
	end

	for _, key in ipairs({
		"nativeLayoutState",
		"nativeSourceState",
		"nativeScroll",
		"nativeContent",
		"nativeButtons",
		"nativeTitle",
		"nativeFooter",
		"nativeSourceList",
		"nativeItemId",
		"nativePage",
		"nativePrice",
		"nativeInfoContainer",
		"nativeInfoActive",
		"nativeInfoTitle",
		"nativeInfoButtons",
		"nativePriceActive",
		"nativeBuyGroup",
		"nativeHeader",
		"nativeHeaderLeftStates",
		"thumbnailRowSpacing",
		"headerArrow",
		"headerArrowFlip",
		"sourceListMask",
		"sourceListMaskEnabled"
	}) do
		self[key] = nil
	end
end

function AppearanceRightInfoPresentationComponent:onDestroy()
	self.disposed = true

	self:clearView()

	self.rightInfo = nil
end

return AppearanceRightInfoPresentationComponent
