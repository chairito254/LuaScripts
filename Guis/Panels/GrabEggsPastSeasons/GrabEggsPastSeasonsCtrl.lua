-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasons\\GrabEggsPastSeasonsCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local HistoryUtils = require("Guis.Utils.GrabEggsSeasonHistoryUtils")
local GrabEggsPastSeasonsCtrl = Class.LightClass("GrabEggsPastSeasonsCtrl", UICtrl)
local MAX_STATIC_SEASON_CARDS = 3

GrabEggsPastSeasonsCtrl.messages = {
	[MessageName.GRAB_EGG_SEASON_CHANGED] = {
		"onSeasonChanged",
		true
	},
	[MessageName.GRAB_EGG_SEASON_HISTORY_CHANGED] = {
		"onHistoryChanged",
		true
	},
	[MessageName.GRAB_EGG_RANK_CHANGED] = {
		"onHistoryChanged",
		true
	},
	[MessageName.GRAB_EGG_RANK_PROGRESS_CHANGED] = {
		"onHistoryChanged",
		true
	}
}

local function setText(component, text)
	if component then
		ClientTextUtils.setText(component, text or "")
	end
end

local function setImage(image, url)
	if image then
		image.url = url or ""
	end
end

function GrabEggsPastSeasonsCtrl:onCreate(info)
	self.listInitialized = false
	self.historyDirty = true
	self.refreshingList = false
	self.renderingSeasonCards = false
	self.selectedSeasonId = nil
	self.listOwnerUid = nil
	self.listOwnerArea = nil

	UICtrl.onCreate(self, info)
end

function GrabEggsPastSeasonsCtrl:addListener()
	if self.view.btnBackUButton then
		function self.view.btnBackUButton.luaClick()
			self:close()
		end

		self:bindCloseButton(self.view.btnBackUButton)
	end

	if self.view.pointUList then
		function self.view.pointUList.luaRenderItem(button, _, card)
			local state = card.isCurrent and 2 or card.isOpened and 1 or 0

			button:TryChangePage("State", state)
		end
	end

	local list = self.view.seasonUList

	if not list then
		return
	end

	function self.onSeasonListScroll()
		if not self.refreshingList then
			self.view:syncTimelineScroll()
		end
	end

	list:RegisterToScrollEvent(self.onSeasonListScroll)

	list.luaFinishLayout = self.onSeasonListScroll
	list.cancelSupport = false

	function list.luaRenderItem(button, _, card)
		self:renderSeasonCard(button, card)
	end

	function list.luaFinishRender()
		self.renderingSeasonCards = false

		if not self.refreshingList and self:checkUIShow() then
			self.view:syncTimelineScroll()
		end
	end

	function list.luaSelectedChanged(uList)
		if self.refreshingList or IsNil(uList.selectedItem) then
			return
		end

		self.selectedSeasonId = uList.selectedItem.seasonId

		local success, button = uList:TryGetChildAt(uList.selectedIndex)

		if success and not IsNil(button) then
			CS.XGUI.Navigation.NavManager.Instance:FocusItem(button, CS.XGUI.Navigation.FocusEntryMode.Restore)
		end
	end

	self:bindGamepadScrollUList(list, 200, false)
end

function GrabEggsPastSeasonsCtrl:onShow()
	UICtrl.onShow(self)
	setText(self.view.titleUSDFText, pg.getGameString("GRAB_EGG_SEASON_HISTORY_TITLE"))

	local snapshot = self.model:getLatestSnapshot()
	local player = pg.me

	if not self.listInitialized or self.listOwnerUid ~= snapshot.ownerUid or self.listOwnerArea ~= snapshot.ownerArea or self.historyDirty or self.model.snapshot ~= snapshot or self.metadataSeasonId ~= (player and player.curRobEggSeasonId) or self.metadataSeasonStage ~= (player and player.curRobEggSeasonStage) or self.metadataEggLv ~= (player and player.eggLv) or self.metadataSecEggLv ~= (player and player.secEggLv) or self.metadataEggStar ~= (player and player.eggStar) then
		self:refresh(snapshot)
	end

	self.model:requestPastSeasons()
end

function GrabEggsPastSeasonsCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	if isReOpen then
		self:onShow()
	end
end

function GrabEggsPastSeasonsCtrl:onHistoryChanged()
	self.historyDirty = true

	if self:checkUIShow() then
		self:refresh()
	end
end

function GrabEggsPastSeasonsCtrl:onSeasonChanged()
	self:onHistoryChanged()

	if self:checkUIShow() then
		self.model:requestPastSeasons()
	end
end

function GrabEggsPastSeasonsCtrl:refresh(snapshot)
	snapshot = snapshot or self.model:getLatestSnapshot()

	local list = self.view.seasonUList
	local previousCardCount = #self.model:getCards()
	local preservePosition = self.listInitialized and self.listOwnerUid == snapshot.ownerUid and self.listOwnerArea == snapshot.ownerArea
	local scrollPosition

	if preservePosition and list then
		local position = list.currentScrollPosition

		if position then
			scrollPosition = {
				x = position.x,
				y = position.y
			}
		end
	end

	self.listInitialized = false
	self.historyDirty = true

	local cards = self.model:refresh(snapshot)

	if not preservePosition or previousCardCount ~= #cards then
		self.selectedSeasonId = nil
	end

	local selectedSeasonId = self.selectedSeasonId or self.model:getDefaultSeasonId()
	local selectedIndex

	for index, card in ipairs(cards) do
		if card.seasonId == selectedSeasonId then
			selectedIndex = index - 1

			break
		end
	end

	if selectedIndex == nil and #cards > 0 then
		selectedIndex = 0
	end

	self.selectedSeasonId = selectedIndex ~= nil and cards[selectedIndex + 1].seasonId or nil

	if list then
		local scrollTypes = CS.XGUI.EScrollType
		local scrollType = #cards > MAX_STATIC_SEASON_CARDS and scrollTypes.Horizontal or scrollTypes.None

		self.refreshingList = true
		self.renderingSeasonCards = true

		local ok, err = xpcall(function()
			if list.ScrollType ~= scrollType then
				list:StopScroll()

				list.ScrollType = scrollType
			end

			list:SetList(cards)

			if selectedIndex ~= nil then
				list:SelectItem(selectedIndex, false)
			end
		end, debug.traceback)

		self.refreshingList = false

		if not ok then
			self.renderingSeasonCards = false

			error(err, 0)
		end

		if scrollPosition and list.needScrollable and previousCardCount == #cards then
			list:StopScroll()
			list:SetCurrentScrollPositionEx(scrollPosition.x, scrollPosition.y)
		elseif selectedIndex ~= nil then
			if scrollType == scrollTypes.Horizontal then
				list:GoToIndex(list.needScrollable and #cards - 1 or 0, true)
			end

			list:SelectItem(selectedIndex)
		end
	end

	self.view:refreshTimeline(cards)

	self.listOwnerUid = snapshot.ownerUid
	self.listOwnerArea = snapshot.ownerArea
	self.metadataSeasonId = pg.me and pg.me.curRobEggSeasonId
	self.metadataSeasonStage = pg.me and pg.me.curRobEggSeasonStage
	self.metadataEggLv = pg.me and pg.me.eggLv
	self.metadataSecEggLv = pg.me and pg.me.secEggLv
	self.metadataEggStar = pg.me and pg.me.eggStar
	self.historyDirty = false
	self.listInitialized = true
end

function GrabEggsPastSeasonsCtrl:onHide()
	if self.renderingSeasonCards then
		self.historyDirty = true
	end

	if self.ScrollGamepadTimer then
		self:killTimer(self.ScrollGamepadTimer)

		self.ScrollGamepadTimer = nil
	end

	self.ScrollGamepadDelta = nil

	UICtrl.onHide(self)
end

function GrabEggsPastSeasonsCtrl:onDestroy()
	local list = self.view and self.view.seasonUList

	if list and not IsNil(list) then
		list.luaFinishRender = nil
		list.luaFinishLayout = nil

		if self.onSeasonListScroll then
			list:UnRegisterToScrollEvent(self.onSeasonListScroll)
		end
	end

	self.onSeasonListScroll = nil
	self.listInitialized = false
	self.historyDirty = true
	self.refreshingList = false
	self.renderingSeasonCards = false

	UICtrl.onDestroy(self)
end

function GrabEggsPastSeasonsCtrl:renderSeasonCard(button, card)
	button:TryChangePage("State", card.state)

	button.luaClick = nil

	local objectReference = button:GetComponent("ObjectReference")

	if objectReference == nil or IsNil(objectReference) then
		return
	end

	setText(objectReference:GetRefValue("seasonNameUSDFText"), card.name)
	setText(objectReference:GetRefValue("seasonTimeUSDFText"), card.timeText)

	if card.state ~= 2 then
		setImage(objectReference:GetRefValue("seasonIconUImage"), card.logoUrl)
	end

	if card.state == 0 or card.state == 1 then
		setImage(objectReference:GetRefValue("seasonBgUImage"), card.backgroundUrl)
	end

	setText(objectReference:GetRefValue("seasonOngoingUSDFText"), pg.getGameString("GRAB_EGG_SEASON_HISTORY_CURRENT"))
	setText(objectReference:GetRefValue("seasonNotStartedUSDFText"), pg.getGameString("GRAB_EGG_SEASON_HISTORY_NOT_STARTED"))
	setText(objectReference:GetRefValue("noDataUSDFText"), card.state == 3 and card.detailText or pg.getGameString("GRAB_EGG_SEASON_HISTORY_DATA_UNAVAILABLE"))
	setText(objectReference:GetRefValue("detailUSDFText"), card.detailText)
	HistoryUtils.renderRank(objectReference, card)

	local canView = card.canView == true
	local onClick = canView and function()
		self:openSeasonReview(card.seasonId)
	end or nil

	button.luaClick = onClick

	if card.isCurrent then
		function button.luaClick()
			local message = pg.getGameString("GRAB_EGG_SEASON_HISTORY_CURRENT_UNAVAILABLE")

			pg.global.ui.tips:showTextTip(message)
		end
	end

	local detailButton = objectReference:GetRefValue("btnDetailUButton")

	if detailButton then
		detailButton.interactable = canView
		detailButton.luaClick = onClick
	end
end

function GrabEggsPastSeasonsCtrl:openSeasonReview(seasonId)
	if not self:checkUIShow() then
		return
	end

	local card = self.model:getCard(seasonId)

	if not card or card.canView ~= true then
		return
	end

	local snapshot = self.model.snapshot
	local latestSnapshot = self.model:getLatestSnapshot()

	if not snapshot or not pg.me or snapshot.ownerUid ~= pg.me.uid or snapshot.ownerUid ~= latestSnapshot.ownerUid or snapshot.ownerArea ~= latestSnapshot.ownerArea then
		self:onHistoryChanged()

		return
	end

	local currentSeasonId = HistoryUtils.getCurrentSeasonId()

	if currentSeasonId and currentSeasonId <= seasonId then
		return
	end

	self.selectedSeasonId = seasonId

	if self.view.seasonUList then
		for index, item in ipairs(self.model:getCards()) do
			if item.seasonId == seasonId then
				self.view.seasonUList:SelectItem(index - 1, false)

				break
			end
		end
	end

	pg.global.ui:open(UIConst.UI_ID_GRAB_EGGS_PAST_SEASONS_REVIEW, {
		season = card,
		ownerUid = snapshot.ownerUid,
		ownerArea = snapshot.ownerArea
	})
end

return GrabEggsPastSeasonsCtrl
