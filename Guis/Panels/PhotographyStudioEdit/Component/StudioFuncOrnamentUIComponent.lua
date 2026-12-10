-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioEdit\\Component\\StudioFuncOrnamentUIComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PhotoOrnamentData = require("Data.photo_ornament_data")
local ItemData = require("Data.item_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotographyAssetRedDotUtils = require("Utils.PhotographyAssetRedDotUtils")
local RedDotConst = require("Const.RedDotConst")
local StudioFuncOrnamentUIComponent = Class.LightClass("StudioFuncOrnamentUIComponent", UIComponent)

function StudioFuncOrnamentUIComponent:onCtor(info)
	self.avatarScene = self.ctrl:getAvatarScene()
	self.focusedOrnamentId = nil
	self.focusedOrnamentIndex = nil
end

function StudioFuncOrnamentUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listUList = objectReference:GetRefValue("listUList")
	self.limitUBaseText = objectReference:GetRefValue("limitUBaseText")
	self.limitUBaseText.supportRichText = true
end

function StudioFuncOrnamentUIComponent:initView()
	self.ornamentLimit = AppearanceVariableData.STUDIO_ORNAMENT_NUM or 0
	self.ornaments = {}
	self.allOrnaments = {}

	for ornamentId, configData in pairs(PhotoOrnamentData) do
		local itemConfig = ItemData[ornamentId]
		local icon = configData.icon

		if itemConfig and not string.isNilOrEmpty(itemConfig.icon) then
			icon = itemConfig.icon
		end

		icon = LuaUIUtils.getConditionConvertedImage(icon)
		self.allOrnaments[#self.allOrnaments + 1] = {
			id = ornamentId,
			name = configData.name,
			icon = icon,
			quality = itemConfig and itemConfig.quality or 0
		}
	end

	function self.listUList.luaRenderItem(button, _, data)
		local objectReference = button:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")

		iconUImage.url = data.icon or ""

		local isUnlocked = PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Ornament, data.id)
		local itemPath = PhotographyAssetRedDotUtils.getItemPath(PhotographyAssetRedDotUtils.AssetType.Ornament, nil, data.id)

		pg.global.setRedDot(itemPath, button, PhotographyAssetRedDotUtils.isAssetNew(PhotographyAssetRedDotUtils.AssetType.Ornament, data.id), RedDotConst.RedDotStyle.NEW)

		local isPlaced = self.avatarScene:getStudioOrnament(data.id) ~= nil

		button:TryChangePage("Lock", not isUnlocked and 1 or isPlaced and 2 or 0)
		button:TryChangePage("Quality", data.quality)

		button.skipInListSwitch = not isUnlocked
		button.isSelected = self.selectedOrnamentId == data.id

		function button.luaNavFocused()
			self:onFocusOrnament(data)
		end

		function button.luaClick()
			self:onClickOrnament(button, data)
		end
	end
end

function StudioFuncOrnamentUIComponent:refreshUI()
	self.ornaments = {}

	for _, data in ipairs(self.allOrnaments) do
		if PhotographyAssetRedDotUtils.isAssetVisible(PhotographyAssetRedDotUtils.AssetType.Ornament, data.id) then
			self.ornaments[#self.ornaments + 1] = data
		end
	end

	PhotographyAssetRedDotUtils.sortUnlockedFirst(self.ornaments, PhotographyAssetRedDotUtils.AssetType.Ornament)
	self.listUList:SetList(self.ornaments)
	self:refreshLimitText()
end

function StudioFuncOrnamentUIComponent:refreshAssetUnlockState()
	self:refreshUI()
end

function StudioFuncOrnamentUIComponent:getPlacedOrnamentCount()
	if not self.avatarScene then
		return 0
	end

	return #self.avatarScene:getStudioOrnaments()
end

function StudioFuncOrnamentUIComponent:refreshLimitText()
	local placedCount = self:getPlacedOrnamentCount()
	local text = string.format(pg.getGameString("PHOTO_STUDIO_ORNAMENT_LIMIT"), placedCount, self.ornamentLimit)

	if placedCount >= self.ornamentLimit then
		local countText = string.format("%s/%s", placedCount, self.ornamentLimit)

		text = string.gsub(text, countText, ClientTextUtils.applyTextColor(countText, "#F67574"), 1)
	end

	ClientTextUtils.setText(self.limitUBaseText, text)
end

function StudioFuncOrnamentUIComponent:getOrnamentIndex(ornamentId)
	for index, data in ipairs(self.ornaments) do
		if data.id == ornamentId then
			return index
		end
	end

	return nil
end

function StudioFuncOrnamentUIComponent:markOrnamentViewed(ornamentId)
	PhotographyAssetRedDotUtils.markAssetViewed(PhotographyAssetRedDotUtils.AssetType.Ornament, ornamentId)
	self.listUList:RefreshList()
	self.ctrl:onPhotoAssetViewed(PhotographyAssetRedDotUtils.AssetType.Ornament)
end

function StudioFuncOrnamentUIComponent:onFocusOrnament(data)
	if not pg.game.input:isUsingGamepad() or not self.avatarScene or self.ctrl:isOrnamentEditing() or self.isHandlingNavFocus then
		return
	end

	local isUnlocked = PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Ornament, data.id)

	self.isHandlingNavFocus = true
	self.focusedOrnamentId = data.id
	self.focusedOrnamentIndex = self:getOrnamentIndex(data.id)

	self.ctrl:selectStudioEntity(self.avatarScene:getStudioOrnament(data.id))
	self.ctrl:refreshOrnamentConsoleBarState()

	if isUnlocked then
		self:markOrnamentViewed(data.id)
	end

	self.isHandlingNavFocus = false
end

function StudioFuncOrnamentUIComponent:onClickOrnament(button, data)
	if not PhotographyAssetRedDotUtils.isAssetUnlocked(PhotographyAssetRedDotUtils.AssetType.Ornament, data.id) then
		PhotographyStudioUtils.showLockedAssetTip(data.id, button)

		return
	end

	if not self.avatarScene then
		return
	end

	self.focusedOrnamentId = data.id
	self.focusedOrnamentIndex = self:getOrnamentIndex(data.id)

	self:markOrnamentViewed(data.id)

	local entity = self.avatarScene:getStudioOrnament(data.id)

	if not entity then
		if self:getPlacedOrnamentCount() >= self.ornamentLimit then
			pg.global.showBubbleMessageRaw(pg.getGameString("PHOTO_STUDIO_ORNAMENT_QUOTA_FULL"))

			return
		end

		self.ctrl:selectStudioEntity(nil)

		entity = self.avatarScene:spawnStudioOrnament(data.id, nil, nil, pg.me.uid)

		if not entity then
			return
		end

		self.ctrl:placeStudioEntityAtScreenCenter(entity.studioOrnamentEntityId)
		self.ctrl:refreshPlaceHotspots()
		self.ctrl:recordHistoryStep("ornament_add")
	end

	self.ctrl:selectStudioEntity(entity)

	if pg.game.input:isUsingGamepad() then
		self:editFocusedOrnament()
	end

	self.ctrl:refreshOrnamentConsoleBarState()
end

function StudioFuncOrnamentUIComponent:setListNavigationLocked(locked)
	if IsNil(self.listUList) then
		return
	end

	if locked and pg.global.navMgr:IsFocusInNavGroupOf(self.listUList) then
		pg.global.navMgr:ClearFocus()
	end

	self.listUList.navGroupForceNonInteractable = locked
end

function StudioFuncOrnamentUIComponent:restoreFocusedItem()
	self:setListNavigationLocked(false)

	local index = self.focusedOrnamentIndex

	if not index then
		return
	end

	if self.pendingFocusTimer then
		self:killTimer(self.pendingFocusTimer)

		self.pendingFocusTimer = nil
	end

	local timerId

	timerId = self:startTimer(function()
		if self.pendingFocusTimer ~= timerId then
			return
		end

		self.pendingFocusTimer = nil

		local success, button = self.listUList:TryGetChildAt(index - 1)

		if success and NotNil(button) then
			pg.global.navMgr:FocusItem(button)
		end
	end, 0)
	self.pendingFocusTimer = timerId
end

function StudioFuncOrnamentUIComponent:onOrnamentEditExited(restoreFocus)
	self:setListNavigationLocked(false)

	if restoreFocus then
		self:restoreFocusedItem()
	end
end

function StudioFuncOrnamentUIComponent:isFocusedOrnamentPlaced()
	return self.focusedOrnamentId ~= nil and self.avatarScene and self.avatarScene:getStudioOrnament(self.focusedOrnamentId) ~= nil
end

function StudioFuncOrnamentUIComponent:isOrnamentItemFocused()
	return pg.game.input:isUsingGamepad() and NotNil(self.listUList) and pg.global.navMgr:IsFocusInNavGroupOf(self.listUList)
end

function StudioFuncOrnamentUIComponent:editFocusedOrnament()
	if not self:isFocusedOrnamentPlaced() then
		return false
	end

	local entity = self.avatarScene:getStudioOrnament(self.focusedOrnamentId)

	if not entity then
		return false
	end

	self.ctrl:enterOrnamentEdit(entity)
	self:setListNavigationLocked(true)

	return true
end

function StudioFuncOrnamentUIComponent:onOrnamentRemoved(ornamentId, restoreFocus)
	self.listUList:RefreshList()
	self:refreshLimitText()

	if restoreFocus then
		self.focusedOrnamentId = ornamentId
		self.focusedOrnamentIndex = self:getOrnamentIndex(ornamentId)

		self:restoreFocusedItem()
	end

	self.ctrl:refreshOrnamentConsoleBarState()
end

function StudioFuncOrnamentUIComponent:onNavFocusChange()
	if not pg.game.input:isUsingGamepad() or self.ctrl:isOrnamentEditing() or self.isHandlingNavFocus then
		return
	end

	if pg.global.navMgr:IsFocusInNavGroupOf(self.listUList) then
		return
	end

	self.focusedOrnamentId = nil
	self.focusedOrnamentIndex = nil

	local selected = self.ctrl:getSelectedStudioOrnament()

	if selected then
		self.ctrl:selectStudioEntity(nil)
	end
end

function StudioFuncOrnamentUIComponent:onStudioEntitySelected(entity)
	self.selectedOrnamentId = entity and entity.studioOrnamentId or nil

	if NotNil(self.listUList) then
		self.listUList:RefreshList()
	end

	self:refreshLimitText()
end

function StudioFuncOrnamentUIComponent:setFocusedOrnamentEntityFromGamepad(entity)
	if not entity or not entity.studioOrnamentId then
		return
	end

	self.focusedOrnamentId = entity.studioOrnamentId
	self.focusedOrnamentIndex = self:getOrnamentIndex(entity.studioOrnamentId)
end

function StudioFuncOrnamentUIComponent:saveToPreset(preset)
	local ornaments = {}

	if self.avatarScene then
		for _, entity in ipairs(self.avatarScene:getStudioOrnaments()) do
			local entityId = entity.studioOrnamentEntityId
			local pos = self.avatarScene:getStudioEntityLocalPos(entityId)

			if pos then
				ornaments[#ornaments + 1] = {
					ornamentId = entity.studioOrnamentId,
					pos = pos,
					rotY = self.avatarScene:getStudioEntityLocalRotY(entityId) or 0,
					scale = PhotographyStudioUtils.getStudioEntityScale(entity)
				}
			end
		end
	end

	table.sort(ornaments, function(left, right)
		return left.ornamentId < right.ornamentId
	end)

	preset.ornaments = ornaments
end

function StudioFuncOrnamentUIComponent:applyPreset(preset)
	if not self.avatarScene then
		return
	end

	self.avatarScene:syncStudioOrnaments(preset and preset.ornaments, self.ctrl:getStudioMasterUid())
	self.ctrl:refreshPlaceHotspots()
	self:refreshLimitText()
end

function StudioFuncOrnamentUIComponent:onDeselected()
	if self.pendingFocusTimer then
		self:killTimer(self.pendingFocusTimer)

		self.pendingFocusTimer = nil
	end

	self.ctrl:exitOrnamentEdit(false)
	self:setListNavigationLocked(false)

	self.focusedOrnamentId = nil
	self.focusedOrnamentIndex = nil

	local selected = self.ctrl:getSelectedStudioOrnament()

	if selected then
		self.ctrl:selectStudioEntity(nil)
	end
end

function StudioFuncOrnamentUIComponent:onInputDeviceChanged()
	if not pg.game.input:isUsingGamepad() then
		self:onDeselected()
	end
end

function StudioFuncOrnamentUIComponent:onDestroy()
	if self.pendingFocusTimer then
		self:killTimer(self.pendingFocusTimer)

		self.pendingFocusTimer = nil
	end

	UIComponent.onDestroy(self)
end

return StudioFuncOrnamentUIComponent
