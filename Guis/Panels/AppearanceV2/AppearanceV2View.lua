-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\AppearanceV2View.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AppearanceV2View = Class.LightClass("AppearanceV2View", UIView)

local function setWardrobeWidgetVisible(widget, value)
	widget.gameObject:SetActiveEx(value)
end

local BUTTON_NAMES = {
	"Preset",
	"Design",
	"Colorful",
	"Adjust",
	"Buy",
	"Face",
	"Delet",
	"Set"
}
local BUTTON_LAYOUT_PAGES = {
	[0] = 0,
	1,
	2,
	3,
	3,
	0,
	0
}
local BUTTON_PAGES = {
	[0] = {
		Design = true,
		Preset = true
	},
	{
		Adjust = true,
		Colorful = true
	},
	{
		Adjust = true
	},
	{
		Buy = true
	},
	{
		Adjust = true,
		Buy = true
	},
	{},
	{
		Set = true,
		Delet = true,
		Face = true
	}
}

function AppearanceV2View:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.rootUComponent = self.objectReference:GetRefValue("rootUComponent")
	self.titleTabUList = self.objectReference:GetRefValue("titleTabUList")
	self.backUButton = self.objectReference:GetRefValue("backUButton")
	self.playerTransform = self.objectReference:GetRefValue("playerTransform")

	local playerObjectReference = self.playerTransform:GetComponent("ObjectReference")

	self.btnFashionValueIcon2UButton = playerObjectReference:GetRefValue("btnFashionValueIcon2UButton")
	self.workShopTransform = self.objectReference:GetRefValue("workShopTransform")
	self.maskRayBoxTransform = self.objectReference:GetRefValue("maskRayBoxTransform")
	self.currencyUList = self.objectReference:GetRefValue("currencyUList")
	self.titleShadowUSDFText = self.objectReference:GetRefValue("titleShadowUSDFText")
	self.topbarUWidget = self.objectReference:GetRefValue("topbarUWidget")
	self.backgroundSelectorUSelector = self.objectReference:GetRefValue("backgroundSelectorUSelector")
	self.barUWidget = self.objectReference:GetRefValue("barUWidget")
	self.fashionNumUSDFText = self.objectReference:GetRefValue("fashionNumUSDFText")
	self.leftLayoutBoxUWidget = self.objectReference:GetRefValue("leftLayoutBoxUWidget")
	self.photographRoomTransform = self.objectReference:GetRefValue("photographRoomTransform")
	self.wardrobeUContainer = self.objectReference:GetRefValue("wardrobeUContainer")
	self.btnHairTieUButton = self.objectReference:GetRefValue("btnHairTieUButton")
	self.infoRightUComponent = self.objectReference:GetRefValue("infoRightUComponent")
end

function AppearanceV2View:registerObjects()
	return
end

function AppearanceV2View:initView()
	return
end

function AppearanceV2View:bindWardrobeContent(native)
	self.wardrobe = native
	self.wardrobeClones = {}
	self.wardrobeButtonStates = {}
	self.wardrobeButtonGroup = nil
	self.wardrobeSourceVisible = false
	self.wardrobeFormVisible = false
	self.wardrobeTabsVisible = false
	self.wardrobeAccessoryAdjustVisible = false

	self:prepareWardrobeThumbnailLayout()
	self:bindWardrobeReferences()
end

function AppearanceV2View:getWardrobe()
	return self.wardrobe
end

function AppearanceV2View:getWardrobeRefs()
	return self.wardrobeRefs
end

function AppearanceV2View:onDestroy()
	self:clearWardrobeClones()

	if self.wardrobeRefs and NotNil(self.wardrobeRefs.accessoryAdjustDivider) then
		CS.UnityEngine.Object.Destroy(self.wardrobeRefs.accessoryAdjustDivider.gameObject)
	end

	self.wardrobe = nil
	self.wardrobeRefs = nil
	self.wardrobeButtonStates = nil
	self.wardrobeSourceVisible = nil
	self.wardrobeBuyLayout = nil
	self.wardrobeScroll = nil
end

function AppearanceV2View:renderFashionTips(prop, fashion)
	local objectReference = prop:GetComponent("ObjectReference")
	local txtTitle = objectReference:GetRefValue("txtTitle")
	local txtDesc = objectReference:GetRefValue("txtDesc")

	ClientTextUtils.setText(txtTitle, pg.getGameString("AVATAR_FASHION_TIP_2"))
	ClientTextUtils.setText(txtDesc, string.format(pg.getGameString("AVATAR_FASHION_TIP_3"), fashion))
end

function AppearanceV2View:applyWardrobeButtonState(button)
	local state = self.wardrobeButtonStates[button]

	button:SetForceActive(CS.XGUI.ForceActiveSource.Business, state.allowed)
	button:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not state.allowed or state.blocked or state.designBlocked)
end

function AppearanceV2View:bindWardrobeButton(button)
	self.wardrobeButtonStates[button] = {
		blocked = false,
		allowed = false
	}

	self:applyWardrobeButtonState(button)
end

function AppearanceV2View:setWardrobeButtonBlocked(button, blocked)
	local state = self.wardrobeButtonStates[button]

	assert(state, "[WardrobeNew] Button is not managed by this View")

	state.blocked = blocked

	self:applyWardrobeButtonState(button)
	self:layoutWardrobeBuyButton()
	self:refreshWardrobeDivider()
end

function AppearanceV2View:cloneWardrobeButton(template, parent, name)
	local object = CS.UnityEngine.Object.Instantiate(template.gameObject, parent, false)

	object.name = name

	local button = object:GetComponent("UButton")

	button:TryInit()

	button.luaClick = nil
	self.wardrobeClones[#self.wardrobeClones + 1] = button

	return button
end

function AppearanceV2View:createWardrobeOverlay(template, parent, name)
	local button = self:cloneWardrobeButton(template, parent, name)
	local rect = button.rectTransform

	for i = 0, rect.childCount - 1 do
		local child = rect:GetChild(i)

		if IsNil(child:GetComponent("URayBox")) then
			child.gameObject:SetActiveEx(false)
		else
			child.anchorMin = CS.UnityEngine.Vector2.zero
			child.anchorMax = CS.UnityEngine.Vector2.one
			child.offsetMin = CS.UnityEngine.Vector2.zero
			child.offsetMax = CS.UnityEngine.Vector2.zero
		end
	end

	rect.anchorMin = CS.UnityEngine.Vector2.zero
	rect.anchorMax = CS.UnityEngine.Vector2.one
	rect.offsetMin = CS.UnityEngine.Vector2.zero
	rect.offsetMax = CS.UnityEngine.Vector2.zero
	button.ignoreLayout = true

	return button
end

function AppearanceV2View:prepareWardrobeThumbnailLayout()
	local objectReference = self.wardrobe:GetComponent("ObjectReference")
	local layout = objectReference:GetRefValue("thumbnailLayoutULayoutBox").transform
	local title2 = objectReference:GetRefValue("thumbnailTitleULayoutBox").transform

	if title2.parent ~= layout then
		title2:SetParent(layout, false)
		title2:SetSiblingIndex(1)
	end

	local title = objectReference:GetRefValue("titleContainer").transform

	if title.parent ~= title2 then
		title:SetParent(title2, false)
		title:SetSiblingIndex(0)
	end

	local buttonLayout = objectReference:GetRefValue("buttonLayout").transform
	local footerLayout = objectReference:GetRefValue("footerLayoutULayoutBox").transform

	if buttonLayout.parent ~= footerLayout then
		buttonLayout:SetParent(footerLayout, false)
		buttonLayout:SetSiblingIndex(0)
	end
end

function AppearanceV2View:bindWardrobeReferences()
	local original = self.wardrobe:GetComponent("ObjectReference")
	local values = {}

	self.wardrobeScroll = original:GetRefValue("wardrobeScrollUScrollRect")

	local content = self.wardrobeScroll.content

	assert(NotNil(content), "[WardrobeNew] ScrollItem content is not initialized")

	local templateDesc = original:GetRefValue("itemDesc")

	if NotNil(templateDesc) and templateDesc.transform.parent ~= content.transform then
		local templateWidget = templateDesc.transform.parent:GetComponent("UWidget")

		if NotNil(templateWidget) then
			templateWidget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, true)
		end

		templateDesc.transform.parent.gameObject:SetActiveEx(false)
	end

	local contentObjectReference = content:GetComponent("ObjectReference")

	values.itemDesc = contentObjectReference:GetRefValue("itemDesc")
	values.sourceListUList = contentObjectReference:GetRefValue("sourceListUList")
	values.formListUList = contentObjectReference:GetRefValue("formListUList")

	values.itemDesc.transform:SetAsLastSibling()

	for _, list in ipairs({
		values.sourceListUList,
		values.formListUList
	}) do
		list.adaptiveHeight = true
		list.minHeight, list.maxHeight = 0, 0
		list.ScrollType = CS.XGUI.EScrollType.None
		list.EnableDrag = false
	end

	values.detailContent = content
	values.nativeScroll = self.wardrobeScroll
	values.suitIconUImage = original:GetRefValue("suitIconUImage")
	values.headerArrowUImage = original:GetRefValue("headerArrowUImage")
	values.nativeInfoButtonsRectTransform = original:GetRefValue("nativeInfoButtonsRectTransform")
	values.headerQualityRectTransform = original:GetRefValue("headerQualityRectTransform")
	values.headerTypeRectTransform = original:GetRefValue("headerTypeRectTransform")
	values.tab01SelectedBackgroundUWidget = original:GetRefValue("tab01SelectedBackgroundUWidget")
	values.tab02SelectedBackgroundUWidget = original:GetRefValue("tab02SelectedBackgroundUWidget")
	values.productDetailsObjectReference = original:GetRefValue("productDetailsObjectReference")
	values.countDownIfonUWidget = original:GetRefValue("countDownIfonUWidget")
	values.countDownUCountDown = original:GetRefValue("countDownUCountDown")

	for _, key in ipairs({
		"listUList",
		"tab01UButton",
		"tab02UButton",
		"tab03UButton",
		"discountBtnUButton"
	}) do
		values[key] = original:GetRefValue(key)

		assert(NotNil(values[key]), "[WardrobeNew] Missing reference: " .. key)
	end

	for _, name in ipairs({
		"Preset",
		"Design",
		"Colorful",
		"Adjust",
		"Buy"
	}) do
		values["btn" .. name .. "UButton"] = original:GetRefValue("btn" .. name .. "UButton")

		self:bindWardrobeButton(values["btn" .. name .. "UButton"])
	end

	local details = values.productDetailsObjectReference

	values.itemName = details:GetRefValue("textNameUSDFText")
	values.fashionValue = details:GetRefValue("fashionValue")
	values.thumbnailLayoutULayoutBox = original:GetRefValue("thumbnailLayoutULayoutBox")
	values.thumbnailTitleULayoutBox = original:GetRefValue("thumbnailTitleULayoutBox")
	values.footerLayoutULayoutBox = original:GetRefValue("footerLayoutULayoutBox")
	values.thumbnailLogoGroupUWidget = original:GetRefValue("thumbnailLogoGroupUWidget")
	values.thumbnailLogoUImage = original:GetRefValue("thumbnailLogoUImage")
	values.labelGlassUContainer = original:GetRefValue("labelGlassUContainer")
	values.infoLayoutULayoutBox = original:GetRefValue("infoLayoutULayoutBox")
	values.titleContainer = original:GetRefValue("titleContainer")
	values.buttonLayout = original:GetRefValue("buttonLayout")
	values.buttonGroup = original:GetRefValue("buttonGroup")

	for _, index in ipairs({
		"01",
		"02"
	}) do
		values["tab" .. index .. "TextUSDFText"] = original:GetRefValue("tab" .. index .. "TextUSDFText")

		assert(NotNil(values["tab" .. index .. "TextUSDFText"]), "[WardrobeNew] Missing tab text")
	end

	values.btnSuitUButton = original:GetRefValue("btnSuitUButton")

	for _, key in ipairs({
		"headerDivider",
		"suitDivider"
	}) do
		values[key] = original:GetRefValue(key)

		assert(NotNil(values[key]), "[WardrobeNew] Missing reference: " .. key)
	end

	values.suitButtonText = original:GetRefValue("suitButtonText")
	values.btnDetailFashionUButton = original:GetRefValue("fashionBtnUButton")

	local fashionButton = values.btnDetailFashionUButton

	fashionButton.enabledTooltip = true
	fashionButton.tooltipMode = 1

	fashionButton:SetPopupDirection(CS.XGUI.EPopupDirection.AutoVertical)
	fashionButton:SetHorizontalAlignment(CS.XGUI.EHorizontalAlignment.Right)

	for _, name in ipairs({
		"Face",
		"Delet",
		"Set"
	}) do
		local button = original:GetRefValue("btn" .. name .. "UButton")

		assert(NotNil(button), "[WardrobeNew] Missing face button: " .. name)

		values["btn" .. name .. "UButton"] = button

		self:bindWardrobeButton(button)
	end

	local buy = values.btnBuyUButton
	local adjust = values.btnAdjustUButton

	self.wardrobeBuyLayout = {
		width = buy.rectTransform.rect.width,
		position = buy.rectTransform.anchoredPosition,
		adjustWidth = adjust.rectTransform.rect.width
	}
	self.wardrobeRefs = values
end

function AppearanceV2View:setWardrobeAccessoryAdjust(callback)
	local refs = self.wardrobeRefs

	if not NotNil(refs.accessoryAdjustButton) then
		local objectReference = self.wardrobe:GetComponent("ObjectReference")
		local button = objectReference:GetRefValue("accessoryAdjustButton")

		button:TryInit()

		local text = objectReference:GetRefValue("accessoryAdjustTextUSDFText")
		local icon = objectReference:GetRefValue("accessoryAdjustIconUImage")

		ClientTextUtils.setText(text, pg.getGameString("ACCESSORY_ADJUST"))

		icon.url = "$UI_AllCreation_Popup_Works_Adjust.png"
		refs.accessoryAdjustButton = button
	end

	local button = refs.accessoryAdjustButton
	local show = callback ~= nil

	self.wardrobeAccessoryAdjustVisible = show
	button.luaClick = callback

	button:SetForceActive(CS.XGUI.ForceActiveSource.Business, show)
	button:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not show)
	button.gameObject:SetActiveEx(show)
	self:refreshWardrobeDivider()
end

function AppearanceV2View:refreshWardrobeContentVisibility()
	local form = self.wardrobeFormVisible
	local face = self.wardrobeButtonGroup == 6

	local function set(widget, show)
		widget:SetForceActive(CS.XGUI.ForceActiveSource.Business, show)
		widget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not show)
	end

	set(self.wardrobeRefs.formListUList, form and not face)
	set(self.wardrobeRefs.sourceListUList, not form and not face)
	set(self.wardrobeRefs.itemDesc, not form)
end

function AppearanceV2View:layoutWardrobeBuyButton()
	local buy = self.wardrobeRefs.btnBuyUButton
	local adjustState = self.wardrobeButtonStates[self.wardrobeRefs.btnAdjustUButton]
	local state = self.wardrobeBuyLayout
	local paired = self.wardrobeButtonGroup == 4 and adjustState.allowed and not adjustState.blocked
	local gap = math.max(0, state.width - state.adjustWidth * 2)
	local width = paired and math.max(1, state.width - state.adjustWidth - gap) or state.width
	local offset = paired and state.adjustWidth + gap or 0

	buy:SetSizeX(width)

	buy.rectTransform.anchoredPosition = CS.UnityEngine.Vector2(state.position.x - offset, state.position.y)
end

function AppearanceV2View:refreshWardrobeDivider()
	local refs = self.wardrobeRefs

	if not refs or not NotNil(refs.suitDivider) then
		return
	end

	if refs.originalButtonRowSpacing == nil then
		refs.originalButtonRowSpacing = refs.buttonLayout.rowSpacing
	end

	local hasButtons = false

	for _, name in ipairs(BUTTON_NAMES) do
		local state = self.wardrobeButtonStates[refs["btn" .. name .. "UButton"]]

		if state and state.allowed and not state.blocked and not state.designBlocked then
			hasButtons = true

			break
		end
	end

	setWardrobeWidgetVisible(refs.buttonGroup, hasButtons)

	local suitActionVisible = refs.btnSuitUButton.gameObject.activeSelf
	local hasSuitAction = suitActionVisible or self.wardrobeAccessoryAdjustVisible == true
	local buyState = self.wardrobeButtonStates[refs.btnBuyUButton]
	local hasBuyAction = buyState and buyState.allowed and not buyState.blocked and not buyState.designBlocked
	local hasLowerActions = self.wardrobeSourceVisible == true or suitActionVisible and hasBuyAction or not suitActionVisible and hasButtons
	local showDivider = hasSuitAction and hasLowerActions or false
	local compactSpacing = self.wardrobeSourceVisible == true or suitActionVisible and showDivider and hasBuyAction

	refs.buttonLayout.rowSpacing = compactSpacing and math.min(refs.originalButtonRowSpacing, 32) or refs.originalButtonRowSpacing

	local function setDivider(widget, show)
		widget:SetForceActive(CS.XGUI.ForceActiveSource.Business, show)
		widget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not show)
		widget.gameObject:SetActiveEx(show)
	end

	setDivider(refs.headerDivider, not suitActionVisible and self.wardrobeTabsVisible == true and (hasSuitAction or hasLowerActions))
	setDivider(refs.suitDivider, showDivider)

	if NotNil(refs.accessoryAdjustDivider) then
		setDivider(refs.accessoryAdjustDivider, false)
	end
end

function AppearanceV2View:setWardrobeButtonGroup(page)
	local previous = self.wardrobeButtonGroup

	self.wardrobeButtonGroup = page

	self.wardrobe:TryChangePage("BtnSwitch", BUTTON_LAYOUT_PAGES[page] or 0)

	local refs = self.wardrobeRefs
	local shown = BUTTON_PAGES[page] or {}

	setWardrobeWidgetVisible(refs.buttonGroup, next(shown) ~= nil)

	for _, name in ipairs(BUTTON_NAMES) do
		local button = refs["btn" .. name .. "UButton"]

		self.wardrobeButtonStates[button].allowed = shown[name] == true

		self:applyWardrobeButtonState(button)
	end

	self:layoutWardrobeBuyButton()
	self:refreshWardrobeDivider()

	if page == 6 or previous == 6 then
		self:refreshWardrobeContentVisibility()
	end
end

function AppearanceV2View:setWardrobeSourceVisible(show)
	self.wardrobeSourceVisible = show == true

	setWardrobeWidgetVisible(self.wardrobeRefs.listUList, show)
	self:refreshWardrobeDivider()
end

function AppearanceV2View:setWardrobeTabsVisible(show)
	self.wardrobeTabsVisible = show == true

	local group = self.wardrobeRefs.tab02UButton.transform.parent:GetComponent("UWidget")

	group:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not show)
	self:refreshWardrobeDivider()
end

function AppearanceV2View:setWardrobeFormVisible(show)
	self.wardrobeFormVisible = show

	self:refreshWardrobeContentVisibility()
end

function AppearanceV2View:clearWardrobeClones()
	for _, widget in ipairs(self.wardrobeClones or {}) do
		if NotNil(widget) then
			widget.luaClick = nil
			widget.luaRenderTooltip = nil

			CS.UnityEngine.Object.Destroy(widget.gameObject)
		end
	end

	self.wardrobeClones = {}
end

return AppearanceV2View
