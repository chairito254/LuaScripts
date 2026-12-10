-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasonsReview\\GrabEggsPastSeasonsReviewCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local TimerManager = require("Core.Timer.TimerManager")
local HistoryUtils = require("Guis.Utils.GrabEggsSeasonHistoryUtils")
local ClickEventListener = CS.XGUI.EventSystems.ClickEventListener
local GrabEggsPastSeasonsReviewCtrl = Class.LightClass("GrabEggsPastSeasonsReviewCtrl", UICtrl)
local PET_DETAIL_PANEL_WIDTH = 1084
local VIEW_PET_HINT_STATE = "GrabEggsPastSeasonsReview_CanViewPet"

GrabEggsPastSeasonsReviewCtrl.messages = {
	[MessageName.GRAB_EGG_SEASON_CHANGED] = {
		"onHistoryChanged",
		true
	},
	[MessageName.GRAB_EGG_SEASON_HISTORY_CHANGED] = {
		"onHistoryChanged",
		true
	}
}

local function setText(component, text)
	if component then
		ClientTextUtils.setText(component, text or "")
	end
end

function GrabEggsPastSeasonsReviewCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.petButtons = {}
	self.buttonPetIds = {}
end

function GrabEggsPastSeasonsReviewCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	self:bindCloseButton(self.view.btnBackUButton)

	self.backgroundClickListener = ClickEventListener.Get(self.view.widget.gameObject)

	function self.backgroundClickListener.onClick()
		self:tryCloseDetail()
	end

	function self.view.infoUList.luaRenderItem(button, _, data)
		self:renderInfoRow(button, data)
	end

	function self.view.infoUList.luaClick()
		self:tryCloseDetail()
	end

	self.view.petUList.cancelSupport = false

	function self.view.petUList.luaRenderItem(button, index, data)
		self:renderPetCard(button, index, data)
	end

	function self.view.petUList.luaClick(button, data)
		self:onPetClick(button, data)
	end

	function self.view.petUList.luaSelectedChanged(list, selected)
		local data = selected ~= false and list.selectedItem

		if data and not IsNil(data) and self.petCardsById and self.petCardsById[data.petId] then
			self:onPetSelected(data.petId)
		end
	end

	self:bindGamepadScrollUList(self.view.petUList, 200, false)
end

function GrabEggsPastSeasonsReviewCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self.model:setOpenInfo(info)
end

function GrabEggsPastSeasonsReviewCtrl:onShow()
	UICtrl.onShow(self)
	self:refresh()
end

function GrabEggsPastSeasonsReviewCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	if isReOpen then
		self:refresh()
	end
end

function GrabEggsPastSeasonsReviewCtrl:refresh()
	local view = self.view
	local list = view.petUList

	if not view.petCardWidth then
		local template = list:GetTemplateItem(0)
		local portrait = template.transform:Find("ReviewCard")
		local infoBg = template.transform:Find("InfoBg")
		local cardWidth = portrait.anchoredPosition.x + portrait.rect.xMax
		local detailRightEdge = infoBg.anchoredPosition.x + PET_DETAIL_PANEL_WIDTH * (1 - infoBg.pivot.x)

		list.colSpacing = math.max(0, math.floor(list.colSpacing + template:GetTargetWidth() - cardWidth + 0.5))
		view.petCardWidth = cardWidth
		view.expandedPetCardWidth = math.max(cardWidth, detailRightEdge)
	end

	self:clearPetSelection()

	local season = self.model:getSeasonCard()

	self.season = season

	local logoUrl = season and season.logoUrl or ""

	self.view.seasonTimeUWidget:SetActive(season ~= nil)
	self.view.seasonIconUImage:SetActive(logoUrl ~= "")

	self.view.seasonIconUImage.url = logoUrl

	setText(self.view.titleUSDFText, pg.getGameString("GRAB_EGG_SEASON_HISTORY_REVIEW_TITLE"))
	setText(self.view.seasonNameUSDFText, season and season.name)
	setText(self.view.seasonTimeUSDFText, season and season.timeText)
	setText(self.view.noDataUSDFText, pg.getGameString("GRAB_EGG_SEASON_HISTORY_DATA_UNAVAILABLE"))
	HistoryUtils.renderRank(self.view.objectReference, season)
	self.view.infoUList:SetList(self.model:getSummary(season))

	self.petCards = self.model:getPetCards(season)

	self.view.widget:TryChangePage("InfoState", #self.petCards > 0 and 1 or 0)

	self.petCardsById = {}
	self.petButtons = {}
	self.buttonPetIds = {}

	for _, card in ipairs(self.petCards) do
		self.petCardsById[card.petId] = card
	end

	list:SetList(self.petCards)

	for index, card in ipairs(self.petCards) do
		local found, button = list:TryGetChildAt(index - 1)

		if found and not IsNil(button) then
			button.adaptiveWidth = false

			button:SetSizeX(self.expandedPetId == card.petId and view.expandedPetCardWidth or view.petCardWidth)
		end
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(list)
	self:updateViewPetHint()
end

function GrabEggsPastSeasonsReviewCtrl:renderInfoRow(button, data)
	local refs = button:GetComponent("ObjectReference")

	if not refs or IsNil(refs) then
		return
	end

	setText(refs:GetRefValue("nameUSDFText"), data and data.name)

	local valueText = refs:GetRefValue("valueUSDFText")

	if valueText then
		valueText.supportRichText = true
	end

	setText(valueText, data and data.value)
end

function GrabEggsPastSeasonsReviewCtrl:bindPetInfoList(list, rows)
	function list.luaRenderItem(button, index, data)
		self:renderInfoRow(button, data)
		button:TryChangePage("BgState", (index + 1) % 2)
	end

	list:SetList(rows)
end

function GrabEggsPastSeasonsReviewCtrl:updatePetCardState(button, isExpanded)
	button:TryChangePage("State", isExpanded and 1 or 0)
	button:SetSizeX(isExpanded and self.view.expandedPetCardWidth or self.view.petCardWidth)
end

function GrabEggsPastSeasonsReviewCtrl:renderPetCard(button, index, data)
	local refs = button:GetComponent("ObjectReference")

	if not refs or IsNil(refs) then
		return
	end

	local oldId = self.buttonPetIds[button]

	if oldId and self.petButtons[oldId] == button then
		self.petButtons[oldId] = nil
	end

	self.buttonPetIds[button] = data.petId
	self.petButtons[data.petId] = button
	button.adaptiveWidth = false

	self:updatePetCardState(button, self.expandedPetId == data.petId)

	button.enabledDraggingClick = false

	local icon = refs:GetRefValue("petIconUImage")

	icon.url = data.iconUrl or ""

	icon:SetActive(data.iconUrl ~= nil and data.iconUrl ~= "")
	setText(refs:GetRefValue("petNameUSDFText"), data.name)
	setText(refs:GetRefValue("topNumUSDFText"), data.topText)

	local elements = refs:GetRefValue("elementUList")

	function elements.luaRenderItem(elementButton, _, element)
		LuaUIUtils.setElementButtonNew(elementButton, element.element)
	end

	elements:SetList(data.elements)
	setText(refs:GetRefValue("pveTitleUSDFText"), pg.getGameString("GRAB_EGG_MODE_NAME_SINGLE"))
	setText(refs:GetRefValue("pvpTitleUSDFText"), pg.getGameString("GRAB_EGG_MODE_NAME_MULTIPLE"))
	self:bindPetInfoList(refs:GetRefValue("pveInfoUList"), data.pveInfo)
	self:bindPetInfoList(refs:GetRefValue("pvpInfoUList"), data.pvpInfo)

	local innerButton = refs:GetRefValue("petCardUButton")

	innerButton.enabledDraggingClick = false

	function innerButton.luaClick(isFromNavigation)
		if not isFromNavigation then
			self:onPetClick(button, data, index)
		end
	end

	function button.luaNavFocused()
		self:updateViewPetHint()
	end

	function button.luaNavUnfocused()
		self:updateViewPetHint()
	end
end

function GrabEggsPastSeasonsReviewCtrl:updateViewPetHint()
	local navMgr = pg.global.navMgr
	local button = navMgr.CurrentFocusedUContent
	local petId = not IsNil(button) and button.isNavFocused and self.buttonPetIds and self.buttonPetIds[button]

	navMgr:SetConsoleBarState(VIEW_PET_HINT_STATE, not not petId and petId ~= self.expandedPetId)
end

function GrabEggsPastSeasonsReviewCtrl:onPetSelected(petId)
	self:setExpandedPet(petId)

	local selection = {
		petId = petId
	}

	self.selectionGuard = selection

	TimerManager.addNextFrameCb(function()
		if self.selectionGuard == selection then
			self.selectionGuard = nil
		end
	end)
end

function GrabEggsPastSeasonsReviewCtrl:onPetClick(button, data, index)
	if not self.petCardsById or not self.petCardsById[data.petId] then
		return
	end

	if self.activationGuard and self.activationGuard.petId == data.petId then
		return
	end

	local activation = {
		petId = data.petId
	}

	self.activationGuard = activation

	TimerManager.addNextFrameCb(function()
		if self.activationGuard == activation then
			self.activationGuard = nil
		end
	end)

	if index ~= nil and self.view.petUList.selectedIndex ~= index then
		self.view.petUList:SelectItem(index)
	end

	if self.selectionGuard and self.selectionGuard.petId == data.petId then
		self.selectionGuard = nil

		self:setExpandedPet(data.petId)
	elseif self.expandedPetId == data.petId then
		self:setExpandedPet(nil)
	else
		self:setExpandedPet(data.petId)
	end
end

function GrabEggsPastSeasonsReviewCtrl:setExpandedPet(petId)
	local previousPetId = self.expandedPetId

	self.expandedPetId = petId

	local list = self.view.petUList

	if petId == nil then
		list:DeselectAll(false)
	end

	if previousPetId == petId then
		return
	end

	for id, button in pairs(self.petButtons or {}) do
		if not IsNil(button) then
			self:updatePetCardState(button, id == petId)
		end
	end

	local expandedButton = petId and self.petButtons and self.petButtons[petId]
	local expandedIndex = -1

	if expandedButton and not IsNil(expandedButton) then
		local refs = expandedButton:GetComponent("ObjectReference")

		refs:GetRefValue("pveInfoUList"):RefreshList()
		refs:GetRefValue("pvpInfoUList"):RefreshList()

		expandedIndex = list:GetChildIndex(expandedButton)
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(list)

	if expandedIndex >= 0 then
		list:GoToIndexMinCost(expandedIndex, false, true)
	end

	self:updateViewPetHint()
end

function GrabEggsPastSeasonsReviewCtrl:tryCloseDetail()
	if self.detailCloseGuard then
		return true
	end

	if self.expandedPetId == nil then
		return false
	end

	self.detailCloseGuard = true

	self:setExpandedPet(nil)
	TimerManager.addNextFrameCb(function()
		self.detailCloseGuard = false
	end)

	return true
end

function GrabEggsPastSeasonsReviewCtrl:clearPetSelection()
	self:setExpandedPet(nil)

	self.selectionGuard = nil
	self.activationGuard = nil
	self.detailCloseGuard = false
end

function GrabEggsPastSeasonsReviewCtrl:onHistoryChanged()
	if not self:checkUIShow() then
		return
	end

	local season = self.model:getSeasonCard()
	local previous = self.season

	if season == nil and previous == nil then
		return
	end

	if season and previous and season.seasonId == previous.seasonId and season.record == previous.record and season.state == previous.state and season.name == previous.name and season.timeText == previous.timeText and season.logoUrl == previous.logoUrl then
		return
	end

	self:refresh()
end

function GrabEggsPastSeasonsReviewCtrl:onHide()
	self:clearPetSelection()
	pg.global.navMgr:SetConsoleBarState(VIEW_PET_HINT_STATE, false)

	if self.ScrollGamepadTimer then
		self:killTimer(self.ScrollGamepadTimer)

		self.ScrollGamepadTimer = nil
	end

	self.ScrollGamepadDelta = nil

	UICtrl.onHide(self)
end

function GrabEggsPastSeasonsReviewCtrl:onDestroy()
	if self.ScrollGamepadTimer then
		self:killTimer(self.ScrollGamepadTimer)

		self.ScrollGamepadTimer = nil
	end

	if self.backgroundClickListener and not IsNil(self.backgroundClickListener) then
		self.backgroundClickListener.onClick = nil
	end

	self.expandedPetId = nil
	self.selectionGuard = nil
	self.activationGuard = nil
	self.petCards = nil
	self.petCardsById = nil
	self.petButtons = nil
	self.buttonPetIds = nil

	UICtrl.onDestroy(self)
end

return GrabEggsPastSeasonsReviewCtrl
