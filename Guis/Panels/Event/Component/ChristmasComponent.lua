-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\ChristmasComponent.lua

local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local Time = require("Core.Common.Time")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ChristmasComponent = Class.LightClass("ChristmasComponent", EventContainerComponent)

ChristmasComponent.pageBgm = "BGM_Christmas_Event"
ChristmasComponent.messages = {
	[MessageName.EVENT_STAR_WISH_CHANGED] = {
		"onStarWishChanged"
	}
}

function ChristmasComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local content = self.transform:GetChild(0)

	self.rootUWidget = content:GetComponent("UWidget")

	local objectReference = content:GetComponent("ObjectReference")

	self.btn1UButton = objectReference:GetRefValue("btn1UButton")
	self.btn1NameUSDFText = objectReference:GetRefValue("btn1NameUSDFText")
	self.btn1NumUSDFText = objectReference:GetRefValue("btn1NumUSDFText")
	self.btn2UButton = objectReference:GetRefValue("btn2UButton")
	self.btn2NameUSDFText = objectReference:GetRefValue("btn2NameUSDFText")
	self.btn2NumUSDFText = objectReference:GetRefValue("btn2NumUSDFText")
	self.btn3UButton = objectReference:GetRefValue("btn3UButton")
	self.btn3NameUSDFText = objectReference:GetRefValue("btn3NameUSDFText")
	self.btn3NumUSDFText = objectReference:GetRefValue("btn3NumUSDFText")
	self.btn3TimeUCountDown = objectReference:GetRefValue("btn3TimeUCountDown")
	self.btn3LockUSDFText = objectReference:GetRefValue("btn3LockUSDFText")
	self.btn4UButton = objectReference:GetRefValue("btn4UButton")
	self.btn4NameUSDFText = objectReference:GetRefValue("btn4NameUSDFText")
	self.btn4NumUSDFText = objectReference:GetRefValue("btn4NumUSDFText")
	self.btn4TimeUCountDown = objectReference:GetRefValue("btn4TimeUCountDown")
	self.btn4LockUSDFText = objectReference:GetRefValue("btn4LockUSDFText")
	self.btn5UButton = objectReference:GetRefValue("btn5UButton")
	self.btn5NameUSDFText = objectReference:GetRefValue("btn5NameUSDFText")
	self.btn5LockUSDFText = objectReference:GetRefValue("btn5LockUSDFText")
	self.btn6UButton = objectReference:GetRefValue("btn6UButton")
	self.btn6NameUSDFText = objectReference:GetRefValue("btn6NameUSDFText")
	self.btn6LockUSDFText = objectReference:GetRefValue("btn6LockUSDFText")
	self.petGetGoToUButton = objectReference:GetRefValue("petGetGoToUButton")
	self.petCheckUButton = objectReference:GetRefValue("petCheckUButton")
	self.petNameUSDFText = objectReference:GetRefValue("petNameUSDFText")
	self.petTitleUSDFText = objectReference:GetRefValue("petTitleUSDFText")
	self.btnEmailUButton = objectReference:GetRefValue("btnEmailUButton")
	self.btnEmailNameUSDFText = objectReference:GetRefValue("btnEmailNameUSDFText")
	self.btnShopUButton = objectReference:GetRefValue("btnShopUButton")
	self.btnShopMoneyUButton = objectReference:GetRefValue("btnShopMoneyUButton")
	self.btnShopMoneyNumUSDFText = objectReference:GetRefValue("btnShopMoneyNumUSDFText")
	self.btnShopNameUSDFText = objectReference:GetRefValue("btnShopNameUSDFText")
	self.entries = {
		{
			button = self.btn1UButton,
			name = self.btn1NameUSDFText,
			progress = self.btn1NumUSDFText
		},
		{
			button = self.btn2UButton,
			name = self.btn2NameUSDFText,
			progress = self.btn2NumUSDFText
		},
		{
			button = self.btn3UButton,
			name = self.btn3NameUSDFText,
			progress = self.btn3NumUSDFText,
			countdown = self.btn3TimeUCountDown,
			lock = self.btn3LockUSDFText
		},
		{
			button = self.btn4UButton,
			name = self.btn4NameUSDFText,
			progress = self.btn4NumUSDFText,
			countdown = self.btn4TimeUCountDown,
			lock = self.btn4LockUSDFText
		},
		{
			button = self.btn5UButton,
			name = self.btn5NameUSDFText,
			lock = self.btn5LockUSDFText
		},
		{
			button = self.btn6UButton,
			name = self.btn6NameUSDFText,
			lock = self.btn6LockUSDFText
		},
		[8] = {
			button = self.btnShopUButton,
			name = self.btnShopNameUSDFText
		}
	}
end

function ChristmasComponent:addListener()
	for moduleId, entry in pairs(self.entries) do
		function entry.button.luaClick()
			self:onEntryClick(moduleId)
		end

		if entry.countdown then
			self:bindCountdown(entry.countdown)
		end
	end

	function self.btnEmailUButton.luaClick()
		self:onEmailClick()
	end

	function self.petCheckUButton.luaClick()
		self:onPetClick()
	end

	function self.petGetGoToUButton.luaClick()
		self:onPetGetClick()
	end

	function self.btnShopMoneyUButton.luaClick()
		self:onCurrencyClick()
	end
end

function ChristmasComponent:bindCountdown(countdown)
	local dayText = pg.getGameString("DAY")
	local hourText = pg.getGameString("HOUR")
	local cachedHours, cachedText

	countdown.useGameTime = false
	countdown.positiveTiming = false

	function countdown.onGetBaseText()
		local seconds = countdown.currentSecond
		local hours = math.ceil(math.max(0, seconds) / 3600)

		if hours ~= cachedHours then
			cachedText = self.model:getChristmasCountdownText(seconds, dayText, hourText)
			cachedHours = hours
		end

		return cachedText
	end

	function countdown.luaFinished()
		countdown:SetActive(false)
	end
end

function ChristmasComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	self:setEventTitle(nil, self.model:getEventTabEndTime(self.eventId))
	self:scheduleUnlockRefresh()

	for moduleId, entry in pairs(self.entries) do
		self:renderEntry(entry, self.model:getChristmasEntryData(self.eventId, moduleId))
	end

	self:refreshEmail()
	self:refreshPet()
	self:refreshCurrency()
	self:refreshRedDotState()
end

function ChristmasComponent:onStarWishChanged()
	if self.enterStage == EventContainerComponent.EnterStage.Visible then
		self:renderEntry(self.entries[2], self.model:getChristmasEntryData(self.eventId, 2))
	end
end

function ChristmasComponent:refreshRedDotState()
	if not self:checkContentLoaded() then
		return
	end

	for moduleId, entry in pairs(self.entries) do
		self:bindEntryRedDot(entry.button, moduleId)
	end

	self:bindEntryRedDot(self.btnEmailUButton, ClientActivityUtils.CHRISTMAS_EMAIL_MODULE_ID)
	self:bindEntryRedDot(self.petGetGoToUButton, "petGet")
end

function ChristmasComponent:bindEntryRedDot(button, entryKey)
	local model, eventId = self.model, self.eventId
	local path = model:getChristmasEntryRedDotPath(eventId, entryKey)

	if not path then
		return
	end

	pg.global.setPreViewRedDot(path, button, function()
		return model:getChristmasEntryRedDotStyle(eventId, entryKey)
	end)
end

function ChristmasComponent:scheduleUnlockRefresh()
	self:stopUnlockTimer()

	local unlockTime = self.model:getChristmasNextUnlockTime(self.eventId)

	if unlockTime then
		self.unlockTimer = self:startTimer(function()
			self:refreshPage()
			self:refreshCommonNodeRedDot()
		end, math.max(0, unlockTime - Time.getSecond()))
	end
end

function ChristmasComponent:stopUnlockTimer()
	if self.unlockTimer then
		self:killTimer(self.unlockTimer)

		self.unlockTimer = nil
	end
end

function ChristmasComponent:renderEntry(entry, data)
	entry.button:SetActive(data ~= nil)
	ClientTextUtils.setText(entry.name, data and data.name or "")
	entry.button:TryChangePage("State", data and not data.unlocked and 1 or 0)

	entry.button.interactable = data ~= nil and (not data.unlocked or data.sourceData ~= nil)

	if entry.lock then
		local showLock = data ~= nil and not data.unlocked

		ClientTextUtils.setText(entry.lock, showLock and data.lockText or "")
		entry.lock:SetActive(showLock)
	end

	if entry.progress then
		local text = data and data.unlocked and data.progressText or ""

		ClientTextUtils.setText(entry.progress, text)
		entry.progress:SetActive(text ~= "")
	end

	if entry.countdown then
		self:refreshCountdown(entry.countdown, data and data.unlocked and data.endTime or nil)
	end
end

function ChristmasComponent:refreshCountdown(countdown, endTime)
	countdown:Stop()

	local remaining = endTime and endTime - Time.getSecond() or 0

	countdown:SetActive(remaining > 0)

	if remaining > 0 then
		countdown:Play(remaining)
	end
end

function ChristmasComponent:refreshEmail()
	local data = self.model:getChristmasEntryData(self.eventId, ClientActivityUtils.CHRISTMAS_EMAIL_MODULE_ID)

	self.btnEmailUButton:SetActive(data ~= nil)
	ClientTextUtils.setText(self.btnEmailNameUSDFText, data and data.name or "")

	self.btnEmailUButton.interactable = data ~= nil and data.sourceData ~= nil
end

function ChristmasComponent:refreshPet()
	local hasPet = self.model:getChristmasPetId(self.eventId) ~= nil

	self.petCheckUButton:SetActive(hasPet)
	self.petGetGoToUButton:SetActive(hasPet)
	ClientTextUtils.setText(self.petNameUSDFText, self.model:getChristmasPetName(self.eventId))

	local title = self.model:getChristmasPetTitle(self.eventId)

	ClientTextUtils.setText(self.petTitleUSDFText, title)
	self.petTitleUSDFText:SetActive(title ~= "")
end

function ChristmasComponent:refreshCurrency()
	local data = self.model:getChristmasCurrencyData(self.eventId)

	self.btnShopMoneyUButton:SetActive(data ~= nil)
	self.btnShopMoneyNumUSDFText:SetActive(data ~= nil)
	ClientTextUtils.setText(self.btnShopMoneyNumUSDFText, data and tostring(data.count) or "")
end

function ChristmasComponent:onMoneyChanged()
	if self:checkContentLoaded() then
		self:refreshCurrency()
	end
end

function ChristmasComponent:onEntryClick(moduleId)
	if not ClientActivityUtils.isEventOpen(self.eventId) then
		return
	end

	local data = self.model:getChristmasEntryData(self.eventId, moduleId)

	if not data then
		return
	end

	if not data.unlocked then
		if data.lockText ~= "" then
			pg.global.showBubbleMessageRaw(data.lockText)
		end

		return
	end

	if data.sourceData then
		LuaUIUtils.clueSeek(data.sourceData, nil, nil, data.sourceId)
	end
end

function ChristmasComponent:onEmailClick()
	if not ClientActivityUtils.isEventOpen(self.eventId) then
		return
	end

	local data = self.model:getChristmasEntryData(self.eventId, ClientActivityUtils.CHRISTMAS_EMAIL_MODULE_ID)

	if data and data.sourceData then
		LuaUIUtils.clueSeek(data.sourceData, nil, nil, data.sourceId)
	end
end

function ChristmasComponent:onPetClick()
	local petId = self.model:getChristmasPetId(self.eventId)

	if ClientActivityUtils.isEventOpen(self.eventId) and petId then
		pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
			templateId = petId
		})
	end
end

function ChristmasComponent:onPetGetClick()
	if not ClientActivityUtils.isEventOpen(self.eventId) then
		return
	end

	local source, sourceId = self.model:getChristmasPetGetSource(self.eventId)

	if source then
		LuaUIUtils.clueSeek(source, nil, nil, sourceId)
	end
end

function ChristmasComponent:onCurrencyClick()
	local data = self.model:getChristmasCurrencyData(self.eventId)

	if ClientActivityUtils.isEventOpen(self.eventId) and data then
		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			id = data.id,
			targetRect = self.btnShopMoneyUButton,
			originData = {
				hideCount = true
			}
		})
	end
end

function ChristmasComponent:stopCountdowns(clearCallbacks)
	for _, entry in pairs(self.entries or {}) do
		if entry.countdown then
			entry.countdown:Stop()

			if clearCallbacks then
				entry.countdown.onGetBaseText = nil
				entry.countdown.luaFinished = nil
			end
		end
	end
end

function ChristmasComponent:onBeforeContentChange()
	self:stopUnlockTimer()
	self:stopCountdowns(true)
end

function ChristmasComponent:onBeforeExitPage()
	EventContainerComponent.onBeforeExitPage(self)
	self:stopUnlockTimer()
	self:stopCountdowns(false)
	self.ctrl:setCommonTitle(false)
end

function ChristmasComponent:onDestroy()
	self:stopUnlockTimer()
	self:stopCountdowns(true)
	EventContainerComponent.onDestroy(self)
end

return ChristmasComponent
