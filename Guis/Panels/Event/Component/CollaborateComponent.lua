-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\CollaborateComponent.lua

local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local RedDotConst = require("Const.RedDotConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetData = require("Data.pet_data")
local ItemSourceData = require("Data.item_source_data")
local AddressDataConst = require("Const.AddressDataConst")
local CollaborateComponent = Class.LightClass("CollaborateComponent", EventContainerComponent)

function CollaborateComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local objectReference = self.refUContainer.content:GetComponent("ObjectReference")

	self.btnCheckUButton = objectReference:GetRefValue("btnCheckUButton")
	self.btnBookUButton = objectReference:GetRefValue("btnBookUButton")
	self.petNameTxt = objectReference:GetRefValue("petNameTxt")
	self.elementIcon = objectReference:GetRefValue("elementIcon")
	self.btnBookTxt = objectReference:GetRefValue("btnBookTxt")
	self.btnTaskUButton = objectReference:GetRefValue("btnTaskUButton")
	self.btnTaskTxt = objectReference:GetRefValue("btnTaskTxt")
	self.btnTaskNumTxt = objectReference:GetRefValue("btnTaskNumTxt")
	self.btnGoUButton = objectReference:GetRefValue("btnGoUButton")
	self.btnShopUButton = objectReference:GetRefValue("btnShopUButton")
	self.btnGoTxt = self.btnGoUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.btnShopTxt = self.btnShopUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.backgroundUImage = objectReference:GetRefValue("backgroundUImage")
	self.defaultBackgroundUrl = self.backgroundUImage.defaultImageUrl
end

function CollaborateComponent:addListener()
	function self.btnTaskUButton.luaClick()
		self:onTaskClick()
	end

	function self.btnBookUButton.luaClick()
		self:onCardClick()
	end

	function self.btnCheckUButton.luaClick()
		self:onPetClick()
	end

	function self.btnShopUButton.luaClick()
		self:onShopClick()
	end

	function self.btnGoUButton.luaClick()
		self:onSearchClick()
	end
end

function CollaborateComponent:onEnterPage(eventId)
	if self.isDestroyed then
		return
	end

	if self.showNewEntry == nil or self.enterStage == EventContainerComponent.EnterStage.Exited or eventId and eventId ~= self.eventId then
		self.showNewEntry = ClientActivityUtils._getGameEventRedDotNew(eventId or self.eventId) == true
	end

	EventContainerComponent.onEnterPage(self, eventId)
end

function CollaborateComponent:onEnterPlayEvent()
	if self.playedEnterSerial == self.prepareEnterSerial then
		return
	end

	self.playedEnterSerial = self.prepareEnterSerial

	EventContainerComponent.onEnterPlayEvent(self)
	self:playEnterAnimation(self.showNewEntry)
end

function CollaborateComponent:playEnterAnimation(showNewEntry)
	return
end

function CollaborateComponent:onBeforeExitPage()
	self.ctrl:setCommonTitle(false)

	self.showNewEntry = nil
	self.playedEnterSerial = nil
end

function CollaborateComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	local timeConfig = Utils.getEventTimeConfig(self.eventId)

	self:setEventTitle(nil, timeConfig and timeConfig.tabEndDayTime)
	self:renderPage(self.model:getCollaborateTaskPageData(self.eventId))
end

function CollaborateComponent:renderPage(page)
	ClientTextUtils.setText(self.btnBookTxt, pg.getGameString("CO_CREATE_SOURCE_COPY"))
	ClientTextUtils.setText(self.btnTaskTxt, pg.getGameString("CO_CREATE_TASK"))
	ClientTextUtils.setText(self.btnShopTxt, pg.getGameString("CO_CREATE_SHOP"))
	ClientTextUtils.setText(self.btnGoTxt, pg.getGameString("CO_CREATE_GO"))

	local config = self.model:getCollaborateActivityConfig(self.eventId)
	local petId = config and config.petId
	local pet = petId and PetData[petId]

	ClientTextUtils.setText(self.petNameTxt, pet and LuaUIUtils.getPetNameWithIdOrTmpId(petId) or "")

	local elementIcon = pet and pet.mainElementType and AddressDataConst["FILTER_ELEMENT_" .. pet.mainElementType]

	self.elementIcon:SetActive(elementIcon ~= nil)

	if elementIcon then
		self.elementIcon.url = elementIcon
	end

	self.btnCheckUButton.interactable = pet ~= nil
	self.backgroundUImage.url = config and config.petPic or self.defaultBackgroundUrl
	self.btnShopUButton.interactable = config ~= nil and config.shopSourceId ~= nil and ItemSourceData[config.shopSourceId] ~= nil
	self.btnGoUButton.interactable = config ~= nil and config.sourceId ~= nil and ItemSourceData[config.sourceId] ~= nil

	ClientTextUtils.setText(self.btnTaskNumTxt, page.ready and string.format("%s/%s", page.completedCount, page.totalCount) or "")

	local hasReward = page.totalReward and page.totalReward.canReceive or false

	for _, task in ipairs(page.taskList) do
		hasReward = hasReward or task.canReceive
	end

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_COLLABORATE_TASK, self.eventId), self.btnTaskUButton, hasReward, RedDotConst.RedDotStyle.REWARD)
end

function CollaborateComponent:onTaskClick()
	if ClientActivityUtils.isEventOpen(self.eventId) then
		pg.global.ui:open(UIConst.UI_ID_EVENT_COLLABORATE_TASK, {
			eventId = self.eventId
		})
	end
end

function CollaborateComponent:onCardClick()
	if ClientActivityUtils.isEventOpen(self.eventId) then
		pg.global.ui:open(UIConst.UI_ID_EVENT_COLLABORATE_CARD, {
			eventId = self.eventId
		})
	end
end

function CollaborateComponent:onPetClick()
	local config = self.model:getCollaborateActivityConfig(self.eventId)
	local petId = config and config.petId

	if ClientActivityUtils.isEventOpen(self.eventId) and petId and PetData[petId] then
		pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
			templateId = petId
		})
	end
end

function CollaborateComponent:onShopClick()
	local config = self.model:getCollaborateActivityConfig(self.eventId)
	local sourceId = config and config.shopSourceId
	local source = sourceId and ItemSourceData[sourceId]

	if ClientActivityUtils.isEventOpen(self.eventId) and source then
		LuaUIUtils.clueSeek(source, nil, nil, sourceId)
	end
end

function CollaborateComponent:onSearchClick()
	local config = self.model:getCollaborateActivityConfig(self.eventId)
	local sourceId = config and config.sourceId
	local source = sourceId and ItemSourceData[sourceId]

	if ClientActivityUtils.isEventOpen(self.eventId) and source then
		LuaUIUtils.clueSeek(source, nil, nil, sourceId)
	end
end

return CollaborateComponent
