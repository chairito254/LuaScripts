-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\FishingCaptureReturnComponent.lua

local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local FishingCaptureConst = require("Common.Const.FishingCaptureConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetData = require("Data.pet_data")
local GameEventData = require("Data.game_event_data")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local RedDotConst = require("Const.RedDotConst")
local logger = require("Core.Log.LoggerManager").getLogger("FishingCaptureReturnComponent")
local FishingCaptureReturnComponent = Class.LightClass("FishingCaptureReturnComponent", EventContainerComponent)

function FishingCaptureReturnComponent:onEnterPage(eventId)
	eventId = eventId or self.eventId
	self.phaseList = self.model:getFishingCaptureReturnPhaseList(eventId)

	local selected

	for _, row in ipairs(self.phaseList) do
		if self.eventId == eventId and (self.loadingPhase or self.selectedPhase) == row.phase then
			selected = row.phase
		end
	end

	local firstPhase = self.phaseList[1] and self.phaseList[1].phase

	if self.eventId == eventId and self.enterStage == EventContainerComponent.EnterStage.Visible then
		if self.revealTimer then
			return
		end

		self:_switchPhase(selected or firstPhase)

		return
	end

	self.revealPrefKey = string.format("%s_%s_%s", ClientConst.PrefKey.EventFishingCaptureReturnRevealed, eventId, GameEventData[eventId].phase or 0)
	self.mainShown = pg.global.prefsCacheUtils:getBool(self.revealPrefKey, false, ClientConst.CACHE_TYPE_FLAG.USER)
	self.selectedPhase = firstPhase

	EventContainerComponent.onEnterPage(self, eventId)
end

function FishingCaptureReturnComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local refs = self.refUContainer.content:GetComponent("ObjectReference")
	local first = refs:GetRefValue("mainUContainer")
	local second = refs:GetRefValue("boxS2UContainer")

	if self.mainUContainer ~= first and self.mainUContainer ~= second then
		self.mainUContainer, self.spareUContainer = first, second
	end

	self.phaseListUContainer = refs:GetRefValue("phaseListUContainer")
	self.entryUButton = refs:GetRefValue("entryUButton")
	self.entryNameText = self.entryUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.entryUWidget = refs:GetRefValue("entryUWidget")
	self.backgroundUImage = refs:GetRefValue("backgroundUImage")
	self.entryTip = refs:GetRefValue("txtTipsUBaseText")

	if self.phaseListUContainer:CheckURLLoaded() then
		self.tabs = self.phaseListUContainer.content:GetComponent("ObjectReference"):GetRefValue("phaseUList")
	end

	if not self.contentPhase or self.contentPhase ~= self.selectedPhase then
		return
	end

	local content = self.mainUContainer.content
	local refs = content:GetComponent("ObjectReference")

	self.root = content:GetComponent("UComponent")
	self.stageTabs = refs:GetRefValue("stageTabUList")
	self.background = refs:GetRefValue("stateBg2UContainer")
	self.build = refs:GetRefValue("btnCreateReadyUButton")
	self.buildLocked = refs:GetRefValue("btnCreateUButton")
	self.stageTip = refs:GetRefValue("step2TipTxt")
	self.seek = refs:GetRefValue("btnSeekReadyUButton")
	self.seekLocked = refs:GetRefValue("btnSeekUButton")
	self.cost = refs:GetRefValue("btnCreateCostTxt")
	self.shop = refs:GetRefValue("btnShopUButton")
	self.source = refs:GetRefValue("btnPetalSourceUButton")
	self.sourceText = self.source:GetComponent("ObjectReference"):GetRefValue("textTextPlus")
	self.buildNameText = refs:GetRefValue("btnCreateNameTxt")
	self.buildText = refs:GetRefValue("btnCreateTxt")
	self.seekText = refs:GetRefValue("btnSeekTxt")
	self.seekReadyText = refs:GetRefValue("btnSeekReadyTxt")
	self.shopText = self.shop:GetComponent("ObjectReference"):GetRefValue("textTextPlus")
end

function FishingCaptureReturnComponent:_refreshWhenReady(enterSerial)
	if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
		return
	end

	self.backgroundUImage:SetActive(not self.mainShown)
	self.mainUContainer:SetActive(self.mainShown == true and self.selectedPhase ~= nil)
	self.spareUContainer:SetActive(false)
	self.phaseListUContainer:SetActive(self.mainShown == true and self.selectedPhase ~= nil and #self.phaseList > 1)

	if not self.selectedPhase then
		EventContainerComponent._refreshWhenReady(self, enterSerial)

		return
	end

	local function onListLoaded(content)
		if self.isDestroyed or self.prepareEnterSerial ~= enterSerial or IsNil(content) then
			return
		end

		self:findObjects()
		self:addListener()

		local pendingCount = math.min(#self.phaseList, 2)
		local containers = {
			self.mainUContainer,
			self.spareUContainer
		}

		self.loadingPhase = self.selectedPhase

		for index = 1, pendingCount do
			local phase = self.phaseList[index].phase

			self:_loadPhaseResources(containers[index], phase, enterSerial, function(mainContent)
				if IsNil(mainContent) then
					self:_onPhaseLoadFailed(phase, enterSerial)

					return
				end

				pendingCount = pendingCount - 1

				if pendingCount == 0 then
					self.contentPhase, self.loadingPhase = self.selectedPhase

					self:findObjects()
					self:addListener()
					EventContainerComponent._refreshWhenReady(self, enterSerial)
					self.ctrl:refreshCurrency()
				end
			end)
		end
	end

	if self.phaseListUContainer:CheckURLLoaded() then
		onListLoaded(self.phaseListUContainer.content)
	else
		self.phaseListUContainer:LoadDefaultUrlManually(onListLoaded)
	end
end

function FishingCaptureReturnComponent:_switchPhase(phase)
	if phase and (self.loadingPhase == phase or not self.loadingPhase and self.contentPhase == phase) then
		self:refreshPage()

		return
	end

	self:_finishPhaseFrame(false)

	self.prepareEnterSerial = self.prepareEnterSerial + 1

	if not phase then
		self:_releasePhaseContents()
		self:refreshPage()
		self.ctrl:refreshCurrency()
	elseif self.contentPhase == phase then
		if self.loadingPhase then
			self.spareUContainer:DestroyContent()
		end

		self.loadingPhase = nil

		self:refreshPage()
	else
		self:_loadPhase(phase, self.prepareEnterSerial)
	end
end

function FishingCaptureReturnComponent:_loadPhase(phase, enterSerial)
	self.loadingPhase = phase

	self:refreshPage()

	local target = self.contentPhase and self.spareUContainer or self.mainUContainer

	self:_loadPhaseResources(target, phase, enterSerial, function(content)
		if IsNil(content) then
			self:_onPhaseLoadFailed(phase, enterSerial)

			return
		end

		local background = content:GetComponent("ObjectReference"):GetRefValue("stateBg2UContainer")

		local function onBackgroundLoaded(backgroundContent)
			if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
				return
			end

			if IsNil(backgroundContent) or not ClientActivityUtils.getFishingCaptureReturnConfig(phase) then
				self:_onPhaseLoadFailed(phase, enterSerial)

				return
			end

			self:_waitPhaseFrame(target, phase, enterSerial, function(ready)
				if not ready then
					self:_onPhaseLoadFailed(phase, enterSerial)

					return
				end

				if target ~= self.mainUContainer then
					self.mainUContainer, self.spareUContainer = target, self.mainUContainer
				end

				self.selectedPhase, self.contentPhase, self.loadingPhase = phase, phase

				self:findObjects()
				self:addListener()
				self:refreshPage()
				self.ctrl:refreshCurrency()
			end)
		end

		if background:CheckURLLoaded() then
			onBackgroundLoaded(background.content)
		else
			background:LoadDefaultUrlManually(onBackgroundLoaded)
		end
	end)
end

function FishingCaptureReturnComponent:_waitPhaseFrame(target, phase, enterSerial, onReady)
	local state = {
		target = target
	}

	self.phaseFrameWait = state

	UIUtils.ScaleVisible(target.gameObject, false)

	local progress = pg.me:getFishingCaptureReturnProgress(self.eventId, phase)

	target.content:GetComponent("UComponent"):TryChangePage("State2nd", progress and progress.contractCompleted and 2 or progress and progress.craftedCount > 0 and 1 or 0, true, false, false)
	target:SetActive(true)

	state.frameId = self:startFrameTimer(function()
		if self.phaseFrameWait ~= state then
			return
		end

		state.frameId = nil

		if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
			self:_finishPhaseFrame(false)

			return
		end

		local ready = ClientActivityUtils.getFishingCaptureReturnConfig(phase) ~= nil

		self:_finishPhaseFrame(ready)
		onReady(ready)
	end, 1)
end

function FishingCaptureReturnComponent:_finishPhaseFrame(show)
	local state = self.phaseFrameWait

	if not state then
		return
	end

	self.phaseFrameWait = nil

	if state.frameId then
		self:killFrameTimer(state.frameId)
	end

	if not show then
		state.target:SetActive(false)
	end

	UIUtils.ScaleVisible(state.target.gameObject, true)
end

function FishingCaptureReturnComponent:_loadPhaseResources(target, phase, enterSerial, onReady)
	if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
		return
	end

	target:SetActive(false)

	local url = ClientActivityUtils.getFishingCapturePrefabResId("$UI_Pb_Event_BossCatchPanel", phase)

	local function onMainLoaded(content)
		if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
			return
		end

		if IsNil(content) then
			onReady(nil)

			return
		end

		local refs = content:GetComponent("ObjectReference")

		content:GetComponent("UComponent"):TryChangePage("State", FishingCaptureConst.ActivityStage.IrisCompanion - 1, true, false, false)
		refs:GetRefValue("stageTabUList"):SetActive(false)
		refs:GetRefValue("stateBg2UContainer"):SetActive(true)
		onReady(content)
	end

	if target:CheckURLLoaded(url) then
		onMainLoaded(target.content)
	else
		target:SetUrlWithCallback(url, onMainLoaded)
	end
end

function FishingCaptureReturnComponent:_onPhaseLoadFailed(phase, enterSerial)
	if self.isDestroyed or self.prepareEnterSerial ~= enterSerial then
		return
	end

	logger:error("Return activity content load failed eventId=%s phase=%s", tostring(self.eventId), tostring(phase))

	self.loadingPhase = nil

	if self.enterStage == EventContainerComponent.EnterStage.Preparing then
		self.prepareEnterSerial = self.prepareEnterSerial + 1

		pg.global.showBubbleMessageRaw(pg.getGameString("EVENT_LOAD_FAILED_REOPEN"))
	else
		self:refreshPage()
	end
end

function FishingCaptureReturnComponent:_renderPhase(button, row)
	local config = ClientActivityUtils.getFishingCaptureReturnConfig(row.phase)
	local pet = PetData[config.keyPetType]

	button.icon.url = string.format("$UI_Icon_Event_BossCatch_Rerun_%02d.png", row.phase)

	button:TryChangePage("Got", row.completed and 1 or 0)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_RETURN_PHASE, row.phase), button, row.canBuild or row.canSeek, RedDotConst.RedDotStyle.POINT)

	local refs = button:GetComponent("ObjectReference")
	local _, elements = LuaUIUtils.getElementInfo(pet.elementType)

	if #elements > 1 then
		button:TryChangePage("DetailState", 1)
		LuaUIUtils.setElementButtonNew(refs:GetRefValue("doubleElement1"), elements[1].element, false)
		LuaUIUtils.setElementButtonNew(refs:GetRefValue("doubleElement2"), elements[2].element, false)
	else
		button:TryChangePage("DetailState", 0)
		LuaUIUtils.setElementButtonNew(refs:GetRefValue("singleElement"), elements[1].element, false)
	end

	function button.luaClick()
		if row.phase == self.selectedPhase or row.phase == self.loadingPhase then
			return
		end

		if ClientActivityUtils.getFishingCaptureReturnConfig(row.phase) then
			self:_switchPhase(row.phase)
		end
	end
end

function FishingCaptureReturnComponent:addListener()
	function self.entryUButton.luaClick()
		if self.mainShown or self.revealTimer or self.loadingPhase or not self.selectedPhase or self.contentPhase ~= self.selectedPhase then
			return
		end

		pg.global.prefsCacheUtils:setBool(self.revealPrefKey, true, ClientConst.CACHE_TYPE_FLAG.USER)
		self.entryUButton:SetActive(false)

		self.revealTimer = self:startTimer(function()
			self.revealTimer = nil
			self.mainShown = true

			self.backgroundUImage:SetActive(false)
			self:refreshPage()
			self.ctrl:refreshCurrency()
		end, 2)

		pg.game.audio:playEvent(FishingCaptureConst.SFX_RETURN_REVEAL)
		self.refUContainer.content:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end

	if self.tabs then
		function self.tabs.luaRenderItem(button, index, row)
			self:_renderPhase(button, row)
		end
	end

	if not self.contentPhase or self.contentPhase ~= self.selectedPhase then
		return
	end

	function self.build.luaClick()
		if not self.loadingPhase and self.contentPhase == self.selectedPhase and ClientActivityUtils.getFishingCaptureReturnConfig(self.selectedPhase) then
			pg.global.ui:open(UIConst.UI_ID_FISHING_CAPTURE_TICKET_EXCHANGE, {
				eventId = self.eventId,
				returnPhase = self.selectedPhase,
				cubeType = FishingCaptureConst.CubeType.LEGEND
			})
		end
	end

	function self.seek.luaClick()
		self:_seek()
	end

	function self.seekLocked.luaClick()
		self:_seek()
	end

	function self.buildLocked.luaClick()
		if self.loadingPhase then
			return
		end

		pg.global.showBubbleMessageRaw(pg.getGameString("IRISH_CUBE_DOWN_REMIND"))
	end

	function self.source.luaClick()
		if not self.loadingPhase and self.contentPhase == self.selectedPhase and ClientActivityUtils.getFishingCaptureReturnConfig(self.selectedPhase) then
			pg.global.ui:open(UIConst.UI_ID_FISHING_CAPTURE_PETAL_SOURCE, {
				eventId = self.eventId,
				returnPhase = self.selectedPhase
			})
		end
	end

	function self.shop.luaClick()
		if self.loadingPhase then
			return
		end

		local config = ClientActivityUtils.getFishingCaptureReturnConfig(self.selectedPhase)

		if config and config.shopId then
			pg.global.ui:open(UIConst.UI_ID_SHOP_MAIN, {
				shopTags = {
					config.shopId
				}
			})
		end
	end
end

function FishingCaptureReturnComponent:_seek()
	if self.loadingPhase or self.contentPhase ~= self.selectedPhase then
		return
	end

	local config = ClientActivityUtils.getFishingCaptureReturnConfig(self.selectedPhase)

	if not config then
		return
	end

	local progress = pg.me:getFishingCaptureReturnProgress(self.eventId, self.selectedPhase)

	if not progress then
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_NOT_OPEN"))
	elseif progress.contractCompleted then
		pg.global.showBubbleMessageRaw(pg.getGameString("FC_IRIS_LIMIT_TEXT"))
	elseif progress.craftedCount == 0 then
		pg.global.showBubbleMessageRaw(pg.getGameString("FC_IRIS_CUBE_CONDITION"))
	elseif config.event1 then
		pg.me:doEvent(config.event1)
	else
		pg.global.showBubbleMessageRaw(pg.getGameString("FUNCTION_NOT_OPEN"))
	end
end

function FishingCaptureReturnComponent:collectShowReadyContainers()
	if self.contentPhase then
		return {
			self.background
		}
	end
end

function FishingCaptureReturnComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	self.mainUContainer:SetActive(self.mainShown == true and self.selectedPhase ~= nil)

	if not self.phaseFrameWait then
		self.spareUContainer:SetActive(false)
	end

	self.phaseListUContainer:SetActive(self.mainShown == true and self.selectedPhase ~= nil and #self.phaseList > 1)
	self.entryUWidget:SetActive(not self.mainShown)
	self.entryUButton:SetActive(not self.mainShown and not self.revealTimer)

	self.entryUButton.interactable = not self.revealTimer and not self.loadingPhase and self.selectedPhase ~= nil and self.contentPhase == self.selectedPhase

	ClientTextUtils.setText(self.entryNameText, pg.getGameString("FC_BACK_BUTTON"))
	ClientTextUtils.setText(self.entryTip, pg.getGameString("FC_BACK_BUTTON_UP"))

	local config = ClientActivityUtils.getFishingCaptureReturnConfig(self.selectedPhase)

	if not self.mainShown or not config then
		self:setEventTitle(nil)

		return
	end

	local contentConfig = self.model:getFishingCaptureStageContentConfig(self.selectedPhase, FishingCaptureConst.ActivityStage.IrisCompanion)
	local title = pg.getLocalizationText(contentConfig.title)
	local rule = pg.getLocalizationText(contentConfig.rule)
	local desc = pg.getLocalizationText(contentConfig.desc)

	self:setEventTitle(nil, nil, title, nil, rule, desc)

	if self.contentPhase ~= self.selectedPhase then
		return
	end

	local buildText = pg.getGameString("FC_IRIS_CUBE_BUILD")
	local seekText = pg.getGameString("FC_GOFIND_TEXT")

	ClientTextUtils.setText(self.stageTip, pg.getGameString("FC_IRIS_CUBE_REMIND"))
	ClientTextUtils.setText(self.buildNameText, buildText)
	ClientTextUtils.setText(self.buildText, buildText)
	ClientTextUtils.setText(self.seekText, seekText)
	ClientTextUtils.setText(self.seekReadyText, seekText)
	ClientTextUtils.setText(self.shopText, pg.getGameString("FC_PAGE_SHOP"))

	local progress = pg.me:getFishingCaptureReturnProgress(self.eventId, self.selectedPhase)
	local completed = progress and progress.contractCompleted
	local crafted = progress and progress.craftedCount > 0

	self.root:TryChangePage("State2nd", completed and 2 or crafted and 1 or 0)
	self.tabs:SetList(self.phaseList)

	for index, row in ipairs(self.phaseList) do
		if row.phase == self.selectedPhase then
			self.tabs:SelectItem(index - 1, false)
			pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_RETURN_BUILD, row.phase), self.build, row.canBuild, RedDotConst.RedDotStyle.POINT)
			pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_RETURN_SEEK, row.phase), self.seek, row.canSeek, RedDotConst.RedDotStyle.POINT)

			break
		end
	end

	self.build.interactable = not self.loadingPhase and not completed
	self.buildLocked.interactable = not self.loadingPhase
	self.seek.interactable = not self.loadingPhase
	self.seekLocked.interactable = not self.loadingPhase
	self.shop.interactable = not self.loadingPhase and config.shopId ~= nil
	self.source.interactable = not self.loadingPhase

	if config.getcoin then
		ClientTextUtils.setText(self.sourceText, pg.getLocalizationText(config.getcoin))
	end

	local count = pg.me:getItemCountById(config.petalItemId)
	local icon = LuaUIUtils.getItemShowText(config.petalItemId)

	ClientTextUtils.setText(self.cost, string.format("%s%s/%s", icon, count, config.coincube))

	if self.background:CheckURLLoaded() then
		local refs = self.background.content:GetComponent("ObjectReference")

		ClientTextUtils.setText(refs:GetRefValue("petNameUBaseText"), LuaUIUtils.getPetNameWithIdOrTmpId(config.keyPetType))

		local _, elements = LuaUIUtils.getElementInfo(PetData[config.keyPetType].elementType)

		LuaUIUtils.setElementButtonNew(refs:GetRefValue("elementUButton"), elements[1].element)
		ClientTextUtils.setText(refs:GetRefValue("labelTxt"), pg.getGameString("PET_STAGE_TXT_4"))

		refs:GetRefValue("btnLabelUButton").luaClick = function()
			if self.loadingPhase then
				return
			end

			pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
				templateId = config.keyPetType
			})
		end
	end
end

function FishingCaptureReturnComponent:onMoneyChanged()
	if self:checkContentLoaded() then
		self.phaseList = self.model:getFishingCaptureReturnPhaseList(self.eventId)

		self:refreshPage()
	end
end

function FishingCaptureReturnComponent:getCurrencyItems()
	return self.mainShown and self.selectedPhase and self.model:getFishingCaptureCurrencyItems(self.selectedPhase) or {}
end

function FishingCaptureReturnComponent:onBeforeExitPage()
	self.mainShown = false

	self:_releasePhaseContents()
	self.ctrl:setCommonTitle(false)
end

function FishingCaptureReturnComponent:_releasePhaseContents()
	self:killTimer(self.revealTimer)

	self.revealTimer = nil

	self:_finishPhaseFrame(false)

	self.selectedPhase, self.contentPhase, self.loadingPhase = nil

	if self.mainUContainer then
		self.mainUContainer:SetActive(false)
		self.mainUContainer:DestroyContent()
		self.spareUContainer:SetActive(false)
		self.spareUContainer:DestroyContent()
	end
end

function FishingCaptureReturnComponent:onDestroy()
	EventContainerComponent.onDestroy(self)
	self:_releasePhaseContents()
end

return FishingCaptureReturnComponent
