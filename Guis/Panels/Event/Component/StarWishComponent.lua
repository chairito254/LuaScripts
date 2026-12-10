-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\StarWishComponent.lua

local Class = require("Core.Framework.Class")
local ActivityConst = require("Common.Const.ActivityConst")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local EventStarWishCollectionModel = require("Guis.Panels.EventStarWishCollection.EventStarWishCollectionModel")
local StarWishRewardList = require("Guis.Panels.EventStarWishCollection.StarWishRewardList")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local StarWishComponent = Class.LightClass("StarWishComponent", EventContainerComponent)

StarWishComponent.pageBgm = "BGM_Christmas_Event"
StarWishComponent.messages = {
	[MessageName.EVENT_STAR_WISH_CHANGED] = {
		"onActivityChanged"
	}
}

function StarWishComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local reference = self.refUContainer.content:GetComponent("ObjectReference")

	self.listRewardUList = reference:GetRefValue("listRewardUList")
	self.petEggNumUSDFText = reference:GetRefValue("petEggNumUSDFText")
	self.txtPlaceUSDFText = reference:GetRefValue("txtPlaceUSDFText")
	self.currPetIconUImage = reference:GetRefValue("currPetIconUImage")
	self.txtUpdateTimeUSDFText = reference:GetRefValue("txtUpdateTimeUSDFText")
	self.listTaskUList = reference:GetRefValue("listTaskUList")
	self.btnGoUButton = reference:GetRefValue("btnGoUButton")
	self.txtPetCollUSDFText = reference:GetRefValue("txtPetCollUSDFText")
	self.btnBookUButton = reference:GetRefValue("btnBookUButton")
	self.petCollTitleUSDFText = reference:GetRefValue("petCollTitleUSDFText")
	self.petEggTitleUSDFText = reference:GetRefValue("petEggTitleUSDFText")
	self.txtPlaceTitleUSDFText = reference:GetRefValue("txtPlaceTitleUSDFText")

	local btnGoReference = self.btnGoUButton:GetComponent("ObjectReference")

	self.btnGoTitleUSDFText = btnGoReference:GetRefValue("txtNameUText")
end

function StarWishComponent:addListener()
	self.starWishModel = EventStarWishCollectionModel.new()
	self.rewardList = StarWishRewardList.new(self.listRewardUList, self.starWishModel, ActivityConst.ActivityTaskSubType.ItemProgress)

	function self.listTaskUList.luaRenderItem(button, index, data)
		local reference = button:GetComponent("ObjectReference")
		local description = reference:GetRefValue("taskDesUSDFText")
		local progress = reference:GetRefValue("taskProgressUSDFText")
		local rewardUButton = reference:GetRefValue("rewardUButton")
		local rewardReference = rewardUButton:GetComponent("ObjectReference")
		local iconUImage = rewardReference:GetRefValue("icon")
		local txtNumUSDFText = rewardReference:GetRefValue("txtNum")

		ClientTextUtils.setText(description, data.description)
		ClientTextUtils.setText(progress, data.progress)

		local reward = data.reward

		rewardUButton:SetActiveFastest(reward ~= nil)

		if reward then
			iconUImage.url = reward.icon or ""

			ClientTextUtils.setText(txtNumUSDFText, tostring(reward.num))
		end
	end

	function self.btnBookUButton.luaClick()
		if self.starWishModel:isOpen(self.eventId) then
			pg.global.ui:open(UIConst.UI_ID_EVENT_STARWISH_COLLECTION, {
				eventId = self.eventId
			})
		end
	end

	function self.btnGoUButton.luaClick()
		if self.starWishModel:isOpen(self.eventId) and pg.me and pg.me.space then
			if pg.me:isInLeaderWorld() then
				pg.global.showBubbleMessageRaw(pg.getGameString("XMAS_EVENT_WORLD_MULTIPLAYER_TIP"))

				return
			end

			local destination = self.starWishModel:getDestination(self.eventId)

			if destination then
				ClientActivityUtils.markStarWishGoRead(self.eventId)
				pg.global.refreshRedDotState(self.starWishModel:getRedDotPath(self.eventId) .. ".go")
				pg.game.map:openMapAndLocateMark(destination.sceneId, destination.markType, destination.markId, true, nil, nil, true)
			end
		end
	end
end

function StarWishComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	local data = self.starWishModel:getPageData(self.eventId)

	self:setEventTitle(nil, self.model:getEventTabEndTime(self.eventId))
	ClientTextUtils.setText(self.petEggNumUSDFText, tostring(data.eggs))
	ClientTextUtils.setText(self.txtPlaceUSDFText, data.place)

	local refreshTime = pg.getGameString("XMAS_EVENT_WORLD_REFRESH_TIME")

	ClientTextUtils.setText(self.txtUpdateTimeUSDFText, LuaUIUtils.convertTimeAutoChangeText(refreshTime))
	ClientTextUtils.setText(self.txtPlaceTitleUSDFText, pg.getGameString("XMAS_EVENT_WORLD_REFRESH_AREA"))
	ClientTextUtils.setText(self.petCollTitleUSDFText, pg.getGameString("XMAS_EVENT_WORLD_GALLERY"))
	ClientTextUtils.setText(self.petEggTitleUSDFText, pg.getGameString("XMAS_EVENT_WORLD_EGG_GET"))
	ClientTextUtils.setText(self.btnGoTitleUSDFText, pg.getGameString("BUTTON_NAME_1"))
	ClientTextUtils.setText(self.txtPetCollUSDFText, data.collection)

	local eventId = self.eventId

	pg.global.setPreViewRedDot(self.starWishModel:getRedDotPath(eventId) .. ".go", self.btnGoUButton, function()
		return ClientActivityUtils.getStarWishGoRedDotStyle(eventId)
	end)
	pg.global.setPreViewRedDot(data.collectionRedDotPath, self.btnBookUButton, function()
		return ClientActivityUtils.getStarWishRewardRedDotStyle(eventId, ActivityConst.ActivityTaskSubType.CompendProgress)
	end)
	self.currPetIconUImage:SetActiveFastest(data.icon ~= nil)

	if data.icon then
		self.currPetIconUImage.url = data.icon
	end

	self.btnGoUButton.interactable = data.canGo

	self.listTaskUList:SetList(data.tasks)

	self.rewardList.eventId = self.eventId

	self.listRewardUList:SetList(data.rewards)
end

function StarWishComponent:onActivityChanged()
	if self.enterStage == EventContainerComponent.EnterStage.Visible then
		self:refreshPage()
		self.ctrl:refreshConsoleBarState()
	end
end

function StarWishComponent:getFocusedReward()
	local nav = pg.global.navMgr
	local focused = nav.CurrentFocusedUContent

	if nav.CurrentFocusedGroupName ~= "ListReward" or IsNil(focused) or IsNil(self.listRewardUList) then
		return
	end

	return self.listRewardUList:GetData(focused) or self.listRewardUList:GetData(focused.transform.parent:GetComponent("UButton"))
end

function StarWishComponent:onTaskStageChanged(info)
	if self.rewardList then
		self.rewardList:onTaskResult(info)
	end

	self:refreshPage()
end

function StarWishComponent:onBeforeExitPage()
	if self.rewardList then
		self.rewardList.eventId = nil
	end

	self.ctrl:setCommonTitle(false)
end

return StarWishComponent
