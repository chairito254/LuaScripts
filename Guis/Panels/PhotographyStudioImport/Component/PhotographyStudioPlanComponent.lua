-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioImport\\Component\\PhotographyStudioPlanComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotoStudioImportUtils = require("Utils.PhotographyStudioImportUtils")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local ClientUtils = require("Utils.ClientUtils")
local AppearanceVariableData = require("Data.appearance_variable_data")
local TimerManager = require("Core.Timer.TimerManager")
local PhotographyStudioPlanComponent = Class.LightClass("PhotographyStudioPlanComponent", UIComponent)
local STUDIO_DEFAULT_COVER_URL = AppearanceVariableData.STUDIO_DEFAULT_IMAGE

local function findSection(sections, target)
	for _, section in ipairs(sections) do
		if section.category == target.category and section.configId == target.configId and section.sourceSlotId == target.sourceSlotId then
			return section
		end
	end
end

function PhotographyStudioPlanComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.listUList = objectReference:GetRefValue("listUList")
end

function PhotographyStudioPlanComponent:onCtor(info)
	self.openInfo = info
	self.photoSprites = {}
	self.photoRequests = {}
end

function PhotographyStudioPlanComponent:initView()
	local objectReference = self.btnConfirmUButton:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString("PHOTOGRAPHY_STUDIO_PLAN_CONFIRM"))

	function self.listUList.luaRenderItem(button, _, data)
		self:renderSection(button, data)
	end

	function self.btnCloseUButton.luaClick()
		self.ctrl:close()
	end

	function self.btnConfirmUButton.luaClick()
		if self:canConfirm() and self.openInfo.onPlanConfirmed then
			self.openInfo.onPlanConfirmed(self.planSections)
		end
	end
end

function PhotographyStudioPlanComponent:renderSection(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local listUList = objectReference:GetRefValue("listUList")
	local btnExpandUButton = objectReference:GetRefValue("btnExpandUButton")

	btnExpandUButton.interactable = not self.saving

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(data.titleKey))
	button:TryChangePage("Dropdown", data.expanded and 0 or 1)

	function btnExpandUButton.luaClick()
		data.expanded = not data.expanded

		button:TryChangePage("Dropdown", data.expanded and 0 or 1)
	end

	function listUList.luaSelectedChanged(list, selected)
		if selected then
			data.selectedIndex = list.selectedIndex + 1

			self:refreshConfirmState()
		end
	end

	function listUList.luaCheckCanSelected(item)
		return item.unlocked and not self.saving and not self.unlocking
	end

	function listUList.luaClick(_, item)
		if not item.unlocked then
			self:confirmUnlockSlot(data, item)
		end
	end

	function listUList.luaRenderItem(itemButton, _, itemData)
		if data.category == "face" or data.category == "makeup" then
			self:renderFaceItem(itemButton, data, itemData)
		elseif data.category == "photo" then
			self:renderPhotoItem(itemButton, data, itemData)
		else
			self:renderIconItem(itemButton, data, itemData)
		end
	end

	listUList:SetList(data.items)
end

function PhotographyStudioPlanComponent:canConfirm()
	if self.saving or self.unlocking or not self.planSections then
		return false
	end

	for _, section in ipairs(self.planSections) do
		local selected = section.items[section.selectedIndex]

		if not selected or not selected.unlocked then
			return false
		end
	end

	return true
end

function PhotographyStudioPlanComponent:refreshConfirmState()
	self.btnConfirmUButton.interactable = self:canConfirm()
end

function PhotographyStudioPlanComponent:confirmUnlockSlot(section, item)
	if self.saving or self.unlocking or item.unlocked then
		return
	end

	local pending = {
		player = pg.me
	}

	self.unlocking = pending

	local confirmed = false
	local costText = LuaUIUtils.getItemCountConsumeShowText(item.costItemId, item.costNum, true)

	pg.global.ui.commonUseConfirm:open({
		type = 4,
		title = pg.getGameString("UNLOCK_TITLE"),
		tipTop = string.format(pg.getGameString("HOME_BUY_DESC"), costText),
		data = {
			{
				item.costItemId,
				item.costNum
			}
		},
		notEnoughCallback = function()
			pg.global.ui.tips:showTextTip(pg.getGameString("APPEARANCE_PAY_FAIL"))
		end,
		confirmCb = function()
			confirmed = true
		end
	}, nil, function()
		TimerManager.addNextFrameCb(function()
			if self.isDestroyed or self.unlocking ~= pending then
				return
			end

			if confirmed and pg.me == pending.player then
				self:unlockSlot(section, item, pending)
			else
				self.unlocking = nil

				self:refreshConfirmState()
			end
		end)
	end)
end

function PhotographyStudioPlanComponent:unlockSlot(section, item, pending)
	local currentSection = findSection(PhotoStudioImportUtils.buildPlanSections(self.content, self.ctrl.planCartItems), section)
	local current

	for _, option in ipairs(currentSection and currentSection.items or {}) do
		if option.slotId == item.slotId then
			current = option

			break
		end
	end

	if not current or current.unlocked or current.costItemId ~= item.costItemId or current.costNum ~= item.costNum then
		self.unlocking = nil

		self:refresh(self.content)

		return
	end

	local rpc, args

	if section.category == "photo" then
		rpc, args = "RPC_CS_ReqPhotographyStudioUnlock", {}
	elseif section.category == "clothes" then
		rpc, args = "RPC_CS_UnlockClothesDesignInfo", {
			section.configId
		}
	elseif section.category == "hair" then
		rpc, args = "RPC_CS_UnlockHairCustom", {
			section.configId
		}
	else
		rpc = section.category == "face" and "RPC_CS_UnlockAvatarConfigCustom" or "RPC_CS_UnlockMakeUpCustom"
		args = {}
	end

	args[#args + 1] = function(success)
		if self.isDestroyed or self.unlocking ~= pending or pg.me ~= pending.player then
			return
		end

		self.unlocking = nil

		self:refresh(self.content, success and section, item.slotId)
	end

	local requestId = pending.player:serverMsg(rpc, unpack(args))

	if not requestId then
		self.unlocking = nil

		self:refreshConfirmState()
	end
end

function PhotographyStudioPlanComponent:renderIconItem(button, section, data)
	local objectReference = button:GetComponent("ObjectReference")
	local itemIconUImage = objectReference:GetRefValue("itemIconUImage")
	local adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
	local boxCoinObjectReference = objectReference:GetRefValue("boxCoinObjectReference")
	local iconUImage = boxCoinObjectReference:GetRefValue("iconUImage")
	local countUText = boxCoinObjectReference:GetRefValue("countUText")

	button:TryChangePage("Status", not data.unlocked and 1 or data.hasContent and 0 or 2)

	if not data.unlocked then
		iconUImage.url = LuaUIUtils.getIconByItemId(data.costItemId)

		ClientTextUtils.setText(countUText, data.costNum)
	end

	self:renderPresetPhoto(button, itemIconUImage, data, adaptationBoxUXAdaptionRect)

	button.isSelected = data.selected == true
end

function PhotographyStudioPlanComponent:renderFaceItem(button, section, data)
	local objectReference = button:GetComponent("ObjectReference")
	local rootUComponent = objectReference:GetRefValue("rootUComponent")
	local nameUText = objectReference:GetRefValue("nameUText")
	local suitUImage = objectReference:GetRefValue("suitUImage")
	local adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
	local costUImage = objectReference:GetRefValue("costUImage")
	local costUText = objectReference:GetRefValue("costUText")
	local state = data.state

	rootUComponent:TryChangePage("State", state)
	rootUComponent:TryChangePage("SetIcon", section.category == "makeup" and 1 or 0)

	rootUComponent.isSelected = data.selected == true

	self:renderPresetPhoto(button, suitUImage, data, adaptationBoxUXAdaptionRect)

	costUImage.url = data.costItemId and LuaUIUtils.getIconByItemId(data.costItemId) or nil

	ClientTextUtils.setText(nameUText, data.name)
	ClientTextUtils.setText(costUText, data.costNum or "")
end

function PhotographyStudioPlanComponent:renderPhotoItem(button, section, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textNameUBaseText = objectReference:GetRefValue("textNameUBaseText")
	local imgPhotoUImage = objectReference:GetRefValue("imgPhotoUImage")
	local adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
	local boxCoinObjectReference = objectReference:GetRefValue("boxCoinObjectReference")
	local iconUImage = boxCoinObjectReference:GetRefValue("iconUImage")
	local countUText = boxCoinObjectReference:GetRefValue("countUText")
	local name = data.name

	if not name or name == "" then
		name = pg.getGameString("PHOTO_STUDIO_DEFAULT_NAME")
	end

	ClientTextUtils.setText(textNameUBaseText, name)

	button.isSelected = data.selected == true

	button:TryChangePage("StateStatus", not data.unlocked and 1 or data.hasContent and 0 or 2)

	if not data.unlocked then
		iconUImage.url = LuaUIUtils.getIconByItemId(data.costItemId)

		ClientTextUtils.setText(countUText, data.costNum)
	end

	imgPhotoUImage.sprite = nil
	imgPhotoUImage.url = nil

	if data.hasContent then
		imgPhotoUImage:SetUrlWithCallback(STUDIO_DEFAULT_COVER_URL, function()
			if self.isDestroyed or IsNil(button) or button.dataFromUList ~= data or imgPhotoUImage.url ~= STUDIO_DEFAULT_COVER_URL then
				return
			end

			local sprite = imgPhotoUImage.sprite

			if IsNil(sprite) or IsNil(sprite.texture) then
				return
			end

			local texture = sprite.texture

			adaptationBoxUXAdaptionRect.useCustomResolution = true
			adaptationBoxUXAdaptionRect.customResolution = Vector2(texture.width, texture.height)

			adaptationBoxUXAdaptionRect:UpdateAdaptation()
		end, nil, true)
	end

	if data.studioUid and data.coverVersion == nil and not data.coverLoading then
		data.coverLoading = true

		pg.me:fetchStudioContent(data.studioUid, function(content, success)
			data.coverLoading = nil

			if success then
				data.coverVersion = content and tonumber(content.coverVersion) or 0
			end

			if not self.isDestroyed and success and NotNil(button) and button.dataFromUList == data then
				self:renderPhotoItem(button, section, data)
			end
		end)
	end

	if data.studioUid and data.coverVersion and data.coverVersion > 0 then
		PhotographyStudioUtils.loadPhotographyStudioCover(data.studioUid, data.coverVersion, function(sprite, success)
			if not self.isDestroyed and success and NotNil(button) and button.dataFromUList == data then
				imgPhotoUImage.url = nil
				imgPhotoUImage.sprite = sprite

				local texture = sprite.texture

				adaptationBoxUXAdaptionRect.useCustomResolution = true
				adaptationBoxUXAdaptionRect.customResolution = Vector2(texture.width, texture.height)

				adaptationBoxUXAdaptionRect:UpdateAdaptation()
			end
		end)
	end
end

function PhotographyStudioPlanComponent:renderPresetPhoto(button, image, data, adaptationBoxUXAdaptionRect)
	local function updateAdaptation()
		if self.isDestroyed or IsNil(button) or button.dataFromUList ~= data then
			return
		end

		if IsNil(image.sprite) then
			return
		end

		adaptationBoxUXAdaptionRect.useCustomResolution = true
		adaptationBoxUXAdaptionRect.customResolution = image:GetSpriteSize()

		adaptationBoxUXAdaptionRect:UpdateAdaptation()
	end

	image.sprite = nil
	image.url = nil

	if data.icon then
		image:SetUrlWithCallback(data.icon, updateAdaptation, nil, true)
	end

	if not data.photoId then
		return
	end

	self:loadPresetPhoto(data.photoId, function(sprite)
		if self.isDestroyed or IsNil(button) or button.dataFromUList ~= data then
			return
		end

		image.url = nil
		image.sprite = sprite

		updateAdaptation()
	end)
end

function PhotographyStudioPlanComponent:loadPresetPhoto(photoId, callback)
	local sprite = self.photoSprites[photoId]

	if NotNil(sprite) then
		callback(sprite)

		return
	end

	local callbacks = self.photoRequests[photoId]

	if callbacks then
		callbacks[#callbacks + 1] = callback

		return
	end

	callbacks = {
		callback
	}
	self.photoRequests[photoId] = callbacks

	ServiceUtils.kvServiceFind(photoId, function(status, response)
		if self.isDestroyed or self.photoRequests[photoId] ~= callbacks then
			return
		end

		if not status.status or not response.value or response.value == "" then
			self.photoRequests[photoId] = nil

			return
		end

		ClientUtils.pullPicture(response.value, function(_, sprite)
			if IsNil(sprite) then
				if self.photoRequests[photoId] == callbacks then
					self.photoRequests[photoId] = nil
				end

				return
			end

			if self.isDestroyed or self.photoRequests[photoId] ~= callbacks then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)

				return
			end

			self.photoRequests[photoId] = nil
			self.photoSprites[photoId] = sprite

			for _, onLoaded in ipairs(callbacks) do
				onLoaded(sprite)
			end
		end)
	end)
end

function PhotographyStudioPlanComponent:onDestroy()
	self.isDestroyed = true
	self.unlocking = nil

	for _, sprite in pairs(self.photoSprites) do
		pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
	end
end

function PhotographyStudioPlanComponent:invalidatePresetPhotos(photoIds)
	for photoId in pairs(photoIds) do
		self.photoRequests[photoId] = nil

		local sprite = self.photoSprites[photoId]

		if NotNil(sprite) then
			pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
		end

		self.photoSprites[photoId] = nil
	end
end

function PhotographyStudioPlanComponent:setSaving(saving)
	self.saving = saving

	for _, section in ipairs(self.planSections) do
		for _, item in ipairs(section.items) do
			item.disabled = saving
		end
	end

	self.listUList:RefreshList()
	self:refreshConfirmState()
end

function PhotographyStudioPlanComponent:refresh(content, selectedSection, selectedSlotId)
	local previousSections = self.content == content and self.planSections or {}

	self.content = content
	self.planSections = PhotoStudioImportUtils.buildPlanSections(content, self.ctrl.planCartItems)

	local unlockedSection = selectedSection and findSection(self.planSections, selectedSection)
	local visibleSections = {}

	for _, section in ipairs(self.planSections) do
		local previous = findSection(previousSections, section)
		local selected = previous and previous.items[previous.selectedIndex]
		local slotId = selected and selected.slotId

		if section == unlockedSection then
			slotId = selectedSlotId
		end

		if previous then
			section.expanded = previous.expanded
		end

		if not section.reuseExisting then
			for index, item in ipairs(section.items) do
				if item.slotId == slotId and item.unlocked then
					section.selectedIndex = index
				end
			end
		end

		for index, item in ipairs(section.items) do
			item.selected = index == section.selectedIndex
			item.disabled = self.saving == true
		end

		if not section.reuseExisting then
			visibleSections[#visibleSections + 1] = section
		end
	end

	if #previousSections == 0 then
		function self.listUList.luaFinishLayout(list)
			local found, sectionButton = list:TryGetChildAt(0)

			if not found then
				return
			end

			local objectReference = sectionButton:GetComponent("ObjectReference")
			local listUList = objectReference:GetRefValue("listUList")
			local foundItem, itemButton = listUList:TryGetChildAt(0)

			if not foundItem then
				return
			end

			list.luaFinishLayout = nil

			list:SetNavGroupDefaultItemInThis(itemButton)

			if pg.game.input:isUsingGamepad() then
				pg.global.navMgr:FocusItemInThis(itemButton, CS.XGUI.Navigation.FocusEntryMode.Restore)
			end
		end
	end

	self.listUList:SetList(visibleSections)
	self:refreshConfirmState()
end

return PhotographyStudioPlanComponent
