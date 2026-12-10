-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\PlayerFaceComponent.lua

local Class = require("Core.Framework.Class")
local logger = require("Core.Log.LoggerManager").getLogger("Appearance")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarModel = require("Guis.Panels.Avatar.AvatarModel")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local AppearanceFacePresetService = require("Guis.Utils.AppearanceFacePresetService")
local AppearanceFacePresetPhotoService = require("Guis.Utils.AppearanceFacePresetPhotoService")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local ClientUtils = require("Utils.ClientUtils")
local UIConst = require("Const.UIConst")
local ItemData = require("Data.item_data")
local AppearanceData = require("Data.appearance_data")
local AppearanceCustomData = require("Data.appearance_custom_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local PlayerFaceComponent = Class.LightClass("PlayerFaceComponent", UIComponent)

PlayerFaceComponent.TEXT_KEY = AppearanceFacePresetService.TEXT_KEY
PlayerFaceComponent.OPTION_STATE = {
	EMPTY = 0,
	ITEM_LOCKED = 3,
	LOCKED = 2,
	NORMAL = 1
}
PlayerFaceComponent.TEMP_VALUE = {
	enableTestData = false
}
PlayerFaceComponent.TEMP_TEST_PRESETS = {
	face = {
		{
			claimed = true,
			quality = 3,
			icon = "$UI_Img_Avatar_PinchFace_Preset_110007.png",
			name = "测试捏脸·清爽"
		},
		{
			claimed = false,
			quality = 5,
			icon = "$UI_Img_Avatar_PinchFace_Preset_110008.png",
			name = "测试捏脸·温柔"
		}
	},
	makeupCustom = {
		{
			claimed = true,
			quality = 4,
			icon = "$UI_Makeup_Preset_840002.png",
			name = "测试自定义·日常"
		},
		{
			claimed = false,
			quality = 5,
			icon = "$ui_item_840003.png",
			name = "测试自定义·舞台"
		}
	}
}

function PlayerFaceComponent:findObjects()
	local objectReference = self.ctrl.slotOptionTransform:GetComponent("ObjectReference")

	self.slotOptionRootUComponent = objectReference:GetRefValue("rootUComponent")
	self.faceSlotList = objectReference:GetRefValue("listFaceUList")
	self.faceOptionList = objectReference:GetRefValue("faceListUList")
end

function PlayerFaceComponent:initView()
	self.slotOptionComponent = self.ctrl.slotOptionComponent
	self.avatarModel = AvatarModel.new()
	self.faceSlotData = {
		{
			selected = true,
			id = "face",
			icon = 0,
			text = self.TEXT_KEY.SCULPT_TAB
		},
		{
			selected = false,
			id = "makeup",
			icon = 1,
			text = self.TEXT_KEY.MAKEUP_TAB,
			children = {
				{
					selected = true,
					id = "suit",
					icon = 0,
					text = self.TEXT_KEY.MAKEUP_SUIT_TAB
				},
				{
					selected = false,
					id = "custom",
					icon = 1,
					text = self.TEXT_KEY.MAKEUP_CUSTOM_TAB
				}
			}
		}
	}
	self.faceChildLists = {}
end

function PlayerFaceComponent:onEnterPage()
	self.isActive = true

	self:addListener()
	self:resetOptionFilters()
	self:refreshPage()
	self:focusFace()
end

function PlayerFaceComponent:addListener()
	function self.faceOptionList.luaRenderItem(button, index, data)
		self:renderFaceOption(button, data)
	end

	function self.faceOptionList.luaSelectedChanged(uList)
		self:onFaceOptionSelectedChanged(uList.selectedItem)
	end

	function self.faceOptionList.luaClick(button, data)
		self:onFaceOptionClicked(data)
	end

	function self.faceSlotList.luaRenderItem(button, index, data)
		self:renderFaceSlot(button, index, data)
	end

	function self.faceSlotList.luaClick(button, data)
		if data.children then
			self:scheduleClearParentSlotSelectedVisual()
		end

		if not self.isActive or data.selected then
			return
		end

		if not self:restoreMakeupSuitPreview() then
			return
		end

		for _, slotData in ipairs(self.faceSlotData) do
			slotData.selected = slotData.id == data.id
		end

		self.faceSlotList:RefreshList()
		self:refreshOptionList()
		self:focusFace()
	end
end

function PlayerFaceComponent:clearParentSlotSelectedVisual(button)
	if not button then
		return
	end

	button:SetSelected(false)
	button:TryChangePage("button", 0)
end

function PlayerFaceComponent:clearParentSlotSelectedVisuals()
	if not self.isActive or not self.faceSlotList then
		return
	end

	for index, slotData in ipairs(self.faceSlotData) do
		if slotData.children then
			local ok, button = self.faceSlotList:TryGetChildAt(index - 1)

			if ok and button then
				self:clearParentSlotSelectedVisual(button)
			end
		end
	end
end

function PlayerFaceComponent:scheduleClearParentSlotSelectedVisual()
	if self.clearParentSlotVisualFrame then
		return
	end

	self.clearParentSlotVisualFrame = self:startFrameTimer(function()
		self.clearParentSlotVisualFrame = nil

		self:clearParentSlotSelectedVisuals()
	end, 1)
end

function PlayerFaceComponent:renderFaceSlot(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local childList = objectReference:GetRefValue("listUList")

	self.faceChildLists[index] = childList

	ClientTextUtils.setText(txtNameUSDFText, pg.getGameString(data.text))
	button:TryChangePage("ItemIcon", data.icon)
	button:TryChangePage("Quantity", not data.selected and 1 or 0)
	button:TryChangePage("HiddedState", data.selected and data.children and 1 or 0)

	if data.children then
		self:clearParentSlotSelectedVisual(button)
	end

	function childList.luaRenderItem(childButton, childIndex, childData)
		local childObjectReference = childButton:GetComponent("ObjectReference")
		local childText = childObjectReference:GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(childText, pg.getGameString(childData.text))
		childButton:TryChangePage("ItemIcon", childData.icon)
		childButton:TryChangePage("Quantity", not childData.selected and 1 or 0)
	end

	function childList.luaClick(childButton, childData)
		if not self.isActive or not data.selected or childData.selected then
			return
		end

		if not self:restoreMakeupSuitPreview() then
			return
		end

		for _, option in ipairs(data.children) do
			option.selected = option.id == childData.id
		end

		childList:RefreshList()
		self:refreshOptionList()
		self:focusFace()
	end

	childList:SetList(data.children or {})
end

function PlayerFaceComponent:refreshPage()
	self.slotOptionRootUComponent:TryChangePage("TabListState", 1)
	self.slotOptionRootUComponent:TryChangePage("ListState", 1)
	self.ctrl.rightTransform.gameObject:SetActiveEx(false)
	self.faceSlotList:SetList(self.faceSlotData)
	self:refreshOptionList()
end

function PlayerFaceComponent:getOptionCategory()
	for _, slotData in ipairs(self.faceSlotData) do
		if slotData.selected then
			if slotData.id == "face" then
				return "face"
			end

			for _, childData in ipairs(slotData.children) do
				if childData.selected then
					return childData.id == "suit" and "makeupSuit" or "makeupCustom"
				end
			end
		end
	end

	return "face"
end

function PlayerFaceComponent:buildMakeupSuitList()
	local presetData = pg.game.avatar:getAvatarPresetData(self.ctrl.curPresetKey) or {}
	local list = self.avatarModel:getMakeupSuitList(presetData.body)

	for _, data in ipairs(list) do
		local itemInfo = ItemData[data.id] or {}

		data.itemId = data.id
		data.category = "makeupSuit"
		data.name = itemInfo.itemName
		data.quality = itemInfo.quality
		data.fashion = 0

		for _, makeupId in ipairs(data.makeupList or {}) do
			local makeupInfo = AppearanceData[makeupId] or {}

			data.fashion = data.fashion + (makeupInfo.fashion or 0)
		end

		data.claimed = data.owned
		data.selected = false
		data.state = data.claimed and self.OPTION_STATE.NORMAL or self.OPTION_STATE.ITEM_LOCKED
		data.setIcon = 1
	end

	return list
end

function PlayerFaceComponent:buildOptionList()
	local category = self:getOptionCategory()

	if category == "makeupSuit" then
		return self:buildMakeupSuitList()
	end

	local isFace = category == "face"
	local costTypeName = isFace and "faceCostType" or "makeUpCostType"
	local costNumName = isFace and "faceCostNum" or "makeUpCostNum"
	local custom = pg.me[isFace and "avatarConfigCustom" or "makeUpCustom"] or {}
	local presets = self.TEMP_VALUE.enableTestData and self.TEMP_TEST_PRESETS[category] or {}
	local list = {}

	for slotId, slotConfig in ipairs(AppearanceCustomData) do
		local costItemId = slotConfig[costTypeName]
		local costNum = slotConfig[costNumName]

		if costItemId and costNum then
			local unlocked = custom[slotId] ~= nil or costNum == 0
			local preset

			if unlocked then
				if self.TEMP_VALUE.enableTestData then
					preset = presets[slotId]
				else
					local saved = AppearanceFacePresetService.getPresetDisplayData(pg.me, category, slotId)

					preset = saved and saved.hasContent and saved or nil
				end
			end

			local state = self.OPTION_STATE.EMPTY

			if not unlocked then
				state = self.OPTION_STATE.LOCKED
			elseif preset then
				state = preset.available == false and self.OPTION_STATE.ITEM_LOCKED or self.OPTION_STATE.NORMAL
			end

			list[#list + 1] = {
				selected = false,
				id = slotId,
				slotId = slotId,
				category = category,
				name = preset and preset.name or AppearanceFacePresetService.getPresetName(nil, slotId, category),
				icon = preset and preset.icon or nil,
				photoId = preset and not self.TEMP_VALUE.enableTestData and AppearanceFacePresetPhotoService.getPhotoId(pg.me, category, slotId) or nil,
				quality = preset and preset.quality or nil,
				claimed = preset ~= nil and preset.available ~= false and (not self.TEMP_VALUE.enableTestData or preset.claimed == true),
				unlocked = unlocked,
				state = state,
				setIcon = isFace and 0 or 1,
				costItemId = not unlocked and costItemId or nil,
				costNum = not unlocked and costNum or nil
			}

			if not unlocked then
				break
			end
		end
	end

	return list
end

function PlayerFaceComponent:onFaceOptionSelectedChanged(data)
	if not self.ctrl or not self.isActive or self.isRefreshingOptionList then
		return
	end

	if data and (data.category ~= self:getOptionCategory() or data.state == self.OPTION_STATE.LOCKED) then
		data = nil

		self.faceOptionList:DeselectAll(false)
	end

	if data then
		local isMakeupSuit = data.category == "makeupSuit"
		local typeTextKey = self.TEXT_KEY.SCULPT_TAB

		if isMakeupSuit then
			typeTextKey = self.TEXT_KEY.MAKEUP_SUIT_TAB
		elseif data.category == "makeupCustom" then
			typeTextKey = self.TEXT_KEY.MAKEUP_CUSTOM_TAB
		end

		local itemInfo = isMakeupSuit and ItemData[data.itemId] or {}
		local descriptionKey = data.category == "face" and self.TEXT_KEY.SCULPT_PRESET_DESC or self.TEXT_KEY.MAKEUP_PRESET_DESC
		local extra = {
			faceOption = data,
			openFaceEditor = function()
				self:openFaceEditor(data)
			end,
			deleteFacePreset = function()
				self:deleteFacePreset(data)
			end,
			renameFacePreset = function()
				self:renameFacePreset(data)
			end,
			name = isMakeupSuit and pg.getLocalizationText(itemInfo.itemName or "") or data.name,
			desc = isMakeupSuit and pg.getLocalizationText(itemInfo.itemDes or "") or pg.getGameString(descriptionKey),
			fashion = data.fashion,
			typeName = pg.getGameString(typeTextKey)
		}

		self.ctrl.rootUComponent:TryChangePage("State", "Detail")
		self.ctrl:passToRightInfoComponent(self.ctrl.rootUComponent, extra)
	else
		self.ctrl.rootUComponent:TryChangePage("State", "Normal")
		self.ctrl:passToRightInfoComponent(self.ctrl.rootUComponent)
		self.ctrl.rightTransform.gameObject:SetActiveEx(false)
	end
end

function PlayerFaceComponent:openFaceEditor(data)
	if not self.ctrl or not self.isActive or self.isOpeningFaceEditor or self.isApplyingFacePreset or self.isManagingFacePreset or self.facePresetDialog or not data or data.category ~= "face" and data.category ~= "makeupCustom" or data.category ~= self:getOptionCategory() or not data.unlocked then
		return
	end

	local current

	for _, option in ipairs(self:buildOptionList()) do
		if option.slotId == data.slotId then
			current = option

			break
		end
	end

	if not current or not current.unlocked or AppearanceFacePresetService.isMakeupSuitSavePending(pg.me) then
		return
	end

	local owner = self.ctrl
	local avatarScene = owner.avatarScene

	if owner.curComponent ~= self or not avatarScene or avatarScene.expire or not avatarScene:getCurEntity() then
		return
	end

	if not self:restoreMakeupSuitPreview() then
		return
	end

	local initialAvatarConfig, captureError = AppearanceFacePresetService.capture(owner, 1)

	if not initialAvatarConfig then
		logger:warn("Appearance face editor baseline failed: %s", tostring(captureError))
		pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 3)

		return
	end

	local session = {
		owner = owner,
		category = data.category,
		slotId = data.slotId
	}

	self.appearancePresetSession = session
	self.isOpeningFaceEditor = true

	local function isCurrent()
		return self.ctrl == owner and self.isActive and self.appearancePresetSession == session and owner.curComponent == self and owner.avatarScene == avatarScene and not avatarScene.expire
	end

	pg.global.ui:open(UIConst.UI_ID_AVATAR, {
		isDesignMode = true,
		avatarType = AvatarUtils.AVATAR_TYPE.FACE,
		presetKey = owner.curPresetKey,
		appearancePresetContext = {
			source = AppearanceFacePresetService.SOURCE,
			category = data.category,
			slotId = data.slotId,
			initialAvatarConfig = initialAvatarConfig
		},
		onAppearancePresetSaved = function(savedInfo)
			if not isCurrent() then
				return
			end

			self:onAppearancePresetSaved(savedInfo, session)
		end
	}, nil, function()
		if not isCurrent() then
			return
		end

		self.isOpeningFaceEditor = false

		local selection = session.savedSelection or session

		self:refreshOptionList(selection)
		self:focusFace()
	end)
end

function PlayerFaceComponent:selectPresetCategory(category, slotId)
	if not self.isActive then
		return
	end

	if category ~= "face" and category ~= "makeupCustom" then
		category = "face"
	end

	for _, slotData in ipairs(self.faceSlotData) do
		slotData.selected = slotData.id == (category == "face" and "face" or "makeup")

		if slotData.children and slotData.selected then
			for _, childData in ipairs(slotData.children) do
				childData.selected = childData.id == "custom"
			end
		end
	end

	self:resetOptionFilters()
	self.faceSlotList:RefreshList()
	self:refreshOptionList(slotId and {
		category = category,
		slotId = slotId
	} or nil)
end

function PlayerFaceComponent:onAppearancePresetSaved(savedInfo, session)
	savedInfo = savedInfo or {}

	local category = savedInfo.category or session.category
	local slotId = savedInfo.slotId or session.slotId

	if category ~= "face" and category ~= "makeupCustom" then
		return
	end

	session.savedSelection = {
		category = category,
		slotId = slotId
	}

	self:selectPresetCategory(category, slotId)
end

function PlayerFaceComponent:applyFacePreset(data)
	if AppearanceFacePresetService.isMakeupSuitSavePending(pg.me) then
		return
	end

	if self.isApplyingFacePreset or self.isOpeningFaceEditor or self.isManagingFacePreset or self.facePresetDialog or not data.unlocked or data.category ~= "face" and data.category ~= "makeupCustom" then
		return
	end

	local current

	for _, option in ipairs(self:buildOptionList()) do
		if option.slotId == data.slotId then
			current = option

			break
		end
	end

	if not current or current.state ~= self.OPTION_STATE.NORMAL then
		return
	end

	local owner = self.ctrl
	local request = {}

	self.isApplyingFacePreset = request

	local started = AppearanceFacePresetService.applyPreset(pg.me, data.category, data.slotId, function(success)
		if self.isApplyingFacePreset ~= request then
			return
		end

		self.isApplyingFacePreset = nil

		if not success or self.ctrl ~= owner or not self.isActive or owner.curComponent ~= self then
			return
		end

		local textKey = data.category == "face" and self.TEXT_KEY.SCULPT_PRESET_APPLIED or self.TEXT_KEY.MAKEUP_PRESET_APPLIED

		pg.global.showBubbleMessageRaw(string.format(pg.getGameString(textKey), current.name), 3)

		local selected = self.faceOptionList.selectedItem

		if selected and selected.category == data.category and selected.slotId == data.slotId then
			self:refreshOptionList(selected)
			self:focusFace()
		end
	end)

	if not started and self.isApplyingFacePreset == request then
		self.isApplyingFacePreset = nil
	end
end

function PlayerFaceComponent:getManageableFacePreset(data)
	if not self.ctrl or not self.isActive or self.isOpeningFaceEditor or self.isApplyingFacePreset or self.isManagingFacePreset or not data or not data.unlocked or data.category ~= "face" and data.category ~= "makeupCustom" or data.category ~= self:getOptionCategory() or AppearanceFacePresetService.isMakeupSuitSavePending(pg.me) then
		return nil
	end

	for _, option in ipairs(self:buildOptionList()) do
		if option.category == data.category and option.slotId == data.slotId and option.unlocked and (option.state == self.OPTION_STATE.NORMAL or option.state == self.OPTION_STATE.ITEM_LOCKED) then
			return option
		end
	end
end

function PlayerFaceComponent:manageFacePreset(data, name)
	local current = self:getManageableFacePreset(data)

	if not current then
		return false
	end

	local owner, player = self.ctrl, pg.me
	local request = {}

	self.isManagingFacePreset = request

	local function completed(success, err)
		if self.isManagingFacePreset ~= request then
			return
		end

		self.isManagingFacePreset = nil

		if self.ctrl ~= owner or not self.isActive or pg.me ~= player then
			return
		end

		if not success then
			logger:warn("Appearance face preset management failed: %s", tostring(err))
			pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 3)

			return
		end

		local selected = self.faceOptionList.selectedItem

		if selected and selected.category == data.category and selected.slotId == data.slotId then
			self:resetOptionFilters()
		end

		self:refreshOptionList(selected)
	end

	local started, err

	if name == nil then
		started, err = AppearanceFacePresetService.deletePreset(player, data.category, data.slotId, completed)
	else
		started, err = AppearanceFacePresetService.renamePreset(player, data.category, data.slotId, name, completed)
	end

	if not started then
		completed(false, err)
	end

	return started
end

function PlayerFaceComponent:deleteFacePreset(data)
	if self.facePresetDialog then
		return
	end

	local current = self:getManageableFacePreset(data)

	if not current then
		return
	end

	local dialog = {
		owner = self.ctrl,
		player = pg.me
	}

	self.facePresetDialog = dialog

	local function cancel()
		if self.facePresetDialog == dialog then
			self.facePresetDialog = nil
		end
	end

	pg.global.showConfirmMsgRaw(pg.getGameString("WARNING"), pg.getGameString("HOMELAND_PLAN_DELETE_CONFIRM"), function()
		if self.facePresetDialog ~= dialog then
			return
		end

		local selected = self.faceOptionList.selectedItem

		cancel()

		if self.ctrl ~= dialog.owner or not self.isActive or pg.me ~= dialog.player or not selected or selected.category ~= current.category or selected.slotId ~= current.slotId then
			return
		end

		self:manageFacePreset(current)
	end, false, cancel, nil, nil, {
		onSupersededCb = cancel
	})
end

function PlayerFaceComponent:renameFacePreset(data)
	if self.facePresetDialog then
		return
	end

	local current = self:getManageableFacePreset(data)

	if not current then
		return
	end

	local dialog = {
		owner = self.ctrl,
		player = pg.me
	}

	self.facePresetDialog = dialog

	pg.global.ui.tips:showCommonInput(pg.getGameString("EDIT"), function(newName)
		if self.facePresetDialog ~= dialog then
			return
		end

		local selected = self.faceOptionList.selectedItem

		if self.ctrl ~= dialog.owner or not self.isActive or pg.me ~= dialog.player or not selected or selected.category ~= data.category or selected.slotId ~= data.slotId then
			self.facePresetDialog = nil

			return
		end

		if type(newName) ~= "string" or newName == "" or newName:match("^%s*$") then
			pg.global.showBubbleMessageRaw(pg.getGameString("NAME_NOT_VALID"))

			return true
		end

		self.facePresetDialog = nil

		if newName ~= current.name then
			self:manageFacePreset(data, newName)
		end
	end, function()
		if self.facePresetDialog == dialog then
			self.facePresetDialog = nil
		end
	end, {
		plainTextOnly = true,
		characterLimit = 14,
		text = current.name or ""
	})
end

function PlayerFaceComponent:restoreMakeupSuitPreview()
	if self.facePresetDialog and self.facePresetDialog.kind == "makeupSuit" then
		self.facePresetDialog = nil
	end

	local hadPreview = self.ctrl and self.ctrl._makeupSuitPreview ~= nil
	local restored, err = AppearanceFacePresetService.restoreMakeupSuitPreview(self.ctrl)

	if not restored then
		logger:warn("Appearance makeup suit restore failed: %s", tostring(err))
		pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 3)

		return false
	end

	if hadPreview then
		self.makeupSuitPreviewGeneration = (self.makeupSuitPreviewGeneration or 0) + 1
	end

	return true
end

function PlayerFaceComponent:onMakeupSuitClicked(data)
	if self.facePresetDialog or self.isOpeningFaceEditor then
		return
	end

	local owner, player = self.ctrl, pg.me
	local scene, presetKey = owner.avatarScene, owner.curPresetKey
	local entity = scene and scene:getCurEntity()
	local MakeupComponent = require("Guis.Panels.Avatar.Component.MakeupComponent")
	local ok, needsConfirm, err = pcall(MakeupComponent.shouldConfirmMakeupSuit, scene, presetKey, self.avatarModel)

	if not ok or needsConfirm == nil then
		logger:warn("Appearance makeup suit confirmation failed: %s", tostring(ok and err or needsConfirm))
		pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 3)

		return
	end

	if not needsConfirm then
		self:applyMakeupSuit(data)

		return
	end

	local dialog = {
		kind = "makeupSuit"
	}

	self.facePresetDialog = dialog

	local function isCurrent()
		local selected = self.faceOptionList.selectedItem

		return self.ctrl == owner and self.isActive and pg.me == player and owner.curComponent == self and owner.avatarScene == scene and not scene.expire and scene:getCurEntity() == entity and owner.curPresetKey == presetKey and self:getOptionCategory() == "makeupSuit" and selected and selected.category == data.category and selected.id == data.id
	end

	local function cancel()
		if self.facePresetDialog ~= dialog then
			return
		end

		self.facePresetDialog = nil

		if isCurrent() then
			self:refreshOptionList()
		end
	end

	pg.global.showConfirmMsgRaw(pg.getGameString("MAKEUP_SUIT_CONFIRM_TITLE"), pg.getGameString("MAKEUP_SUIT_CONFIRM_DESC"), function()
		if self.facePresetDialog ~= dialog then
			return
		end

		self.facePresetDialog = nil

		if not isCurrent() then
			return
		end

		self:applyMakeupSuit(data)
	end, false, cancel, nil, nil, {
		onSupersededCb = cancel
	})
end

function PlayerFaceComponent:applyMakeupSuit(data)
	if self.isOpeningFaceEditor then
		return
	end

	local current

	for _, suit in ipairs(self:buildMakeupSuitList()) do
		if suit.id == data.id then
			current = suit

			break
		end
	end

	if not current then
		return
	end

	local owner, player = self.ctrl, pg.me
	local scene = owner.avatarScene
	local entity = scene and scene:getCurEntity()

	local function report(err)
		logger:warn("Appearance makeup suit failed: %s", tostring(err))
		pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 3)
	end

	local snapshot, err = AppearanceFacePresetService.previewMakeupSuit(owner, self.avatarModel, current)

	if not snapshot then
		report(err)

		return
	end

	self.makeupSuitPreviewGeneration = (self.makeupSuitPreviewGeneration or 0) + 1

	local generation = self.makeupSuitPreviewGeneration

	self:focusFace()

	if not current.owned then
		return
	end

	local reported = false

	local function completed(success, saveError)
		if reported then
			return
		end

		reported = true

		if self.ctrl ~= owner or not self.isActive or pg.me ~= player or scene.expire or scene:getCurEntity() ~= entity or owner.curComponent ~= self then
			return
		end

		if saveError == "superseded" then
			return
		end

		if not success then
			report(saveError)

			return
		end

		if self.makeupSuitPreviewGeneration == generation then
			scene:recordInitialAvatarFaceConfig()
		end
	end

	local accepted, saveError = AppearanceFacePresetService.saveMakeupSuit(player, snapshot, current.id, completed)

	if not accepted then
		completed(false, saveError)
	end
end

function PlayerFaceComponent:onFaceOptionClicked(data)
	if not self.ctrl or not self.isActive or self.isUnlockingPreset or self.isApplyingFacePreset or self.isManagingFacePreset or self.facePresetDialog or not data or data.category ~= self:getOptionCategory() then
		return
	end

	if data.category ~= "makeupSuit" and not self:restoreMakeupSuitPreview() then
		return
	end

	if data.category == "makeupSuit" then
		self:onMakeupSuitClicked(data)

		return
	end

	if data.state == self.OPTION_STATE.NORMAL then
		self:applyFacePreset(data)

		return
	end

	if data.state ~= self.OPTION_STATE.LOCKED then
		return
	end

	self.faceOptionList:DeselectAll(false)

	local costText = LuaUIUtils.getItemCountConsumeShowText(data.costItemId, data.costNum, true)

	pg.global.ui.commonUseConfirm:open({
		type = 4,
		title = pg.getGameString(self.TEXT_KEY.UNLOCK_TITLE),
		tipTop = string.format(pg.getGameString(self.TEXT_KEY.UNLOCK_DESC), costText),
		data = {
			{
				data.costItemId,
				data.costNum
			}
		},
		confirmCb = function()
			self:unlockPreset(data)
		end
	})
end

function PlayerFaceComponent:unlockPreset(data)
	if not self.ctrl or not self.isActive or self.isUnlockingPreset or data.category ~= self:getOptionCategory() then
		return
	end

	local current

	for _, option in ipairs(self:buildOptionList()) do
		if option.slotId == data.slotId then
			current = option

			break
		end
	end

	if not current or current.state ~= self.OPTION_STATE.LOCKED or current.costItemId ~= data.costItemId or current.costNum ~= data.costNum then
		self:refreshOptionList()

		return
	end

	local rpc = data.category == "face" and "RPC_CS_UnlockAvatarConfigCustom" or "RPC_CS_UnlockMakeUpCustom"

	self.isUnlockingPreset = true

	local requestId = pg.me:serverMsg(rpc, function(success)
		self.isUnlockingPreset = false

		if success and self.ctrl and self.isActive and self:getOptionCategory() == data.category then
			self:refreshOptionList()
		end
	end)

	if not requestId then
		self.isUnlockingPreset = false
	end
end

function PlayerFaceComponent:renderFaceOption(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local nameUText = objectReference:GetRefValue("nameUText")
	local suitUImage = objectReference:GetRefValue("suitUImage")
	local costUImage = objectReference:GetRefValue("costUImage")
	local costUText = objectReference:GetRefValue("costUText")

	button:TryChangePage("State", data.state)
	button:TryChangePage("SetIcon", data.setIcon)
	ClientTextUtils.setText(nameUText, self:getOptionName(data))

	local hasPreset = data.state == self.OPTION_STATE.NORMAL or data.state == self.OPTION_STATE.ITEM_LOCKED
	local cached = hasPreset and data.photoId and self:getCachedFacePhoto(data.photoId)

	if cached and suitUImage.sprite == cached.sprite then
		self:trackFacePhotoImage(suitUImage)
	elseif cached then
		suitUImage.url = nil
		suitUImage.sprite = cached.sprite

		self:trackFacePhotoImage(suitUImage)
	else
		suitUImage.sprite = nil
		suitUImage.url = hasPreset and (data.icon or AppearanceFacePresetService.getPresetDefaultIcon(data.category, data.slotId, true)) or nil
	end

	if hasPreset and data.photoId then
		self:loadFacePhoto(button, data, suitUImage)
	end

	costUImage.url = data.costItemId and LuaUIUtils.getIconByItemId(data.costItemId) or nil

	ClientTextUtils.setText(costUText, data.costNum or "")
end

function PlayerFaceComponent:getCachedFacePhoto(photoId)
	local cached = self.facePhotoById and self.facePhotoById[photoId]

	if cached and NotNil(cached.sprite) then
		return cached
	end
end

function PlayerFaceComponent:trackFacePhotoImage(image)
	self.facePhotoImages = self.facePhotoImages or {}
	self.facePhotoImages[#self.facePhotoImages + 1] = image
end

function PlayerFaceComponent:rememberFacePhoto(photoId, value, sprite)
	self.facePhotoById = self.facePhotoById or {}

	local previous = self.facePhotoById[photoId]

	self.facePhotoById[photoId] = {
		value = value,
		sprite = sprite
	}

	if previous and previous.sprite ~= sprite and NotNil(previous.sprite) then
		return previous.sprite
	end
end

function PlayerFaceComponent:invalidateFacePhotos()
	self.facePhotoGeneration = (self.facePhotoGeneration or 0) + 1
	self.facePhotoImages = {}
end

function PlayerFaceComponent:clearFacePhotos()
	local images = self.facePhotoImages

	self:invalidateFacePhotos()

	for _, image in ipairs(images or {}) do
		if NotNil(image) then
			image.sprite = nil
		end
	end

	for _, sprite in ipairs(self.facePhotoSprites or {}) do
		if NotNil(sprite) then
			pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
		end
	end

	for _, cached in pairs(self.facePhotoById or {}) do
		if cached and NotNil(cached.sprite) then
			pg.global.mobileCameraMgr:DestroySpriteTexture(cached.sprite)
		end
	end

	self.facePhotoImages = {}
	self.facePhotoSprites = {}
	self.facePhotoById = {}
end

function PlayerFaceComponent:loadFacePhoto(button, data, image)
	local generation = self.facePhotoGeneration

	data.photoRequestId = (data.photoRequestId or 0) + 1

	local requestId = data.photoRequestId

	local function isCurrent()
		return self.ctrl and self.isActive and self.facePhotoGeneration == generation and data.photoRequestId == requestId and NotNil(image) and NotNil(button) and self.faceOptionList:GetData(button) == data
	end

	ServiceUtils.kvServiceFind(data.photoId, function(status, response)
		if not isCurrent() or not status or not status.status or not response or not response.value or response.value == "" then
			return
		end

		local cached = self:getCachedFacePhoto(data.photoId)

		if cached and cached.value == response.value then
			image.url = nil
			image.sprite = cached.sprite

			self:trackFacePhotoImage(image)

			return
		end

		ClientUtils.pullPicture(response.value, function(_, sprite)
			if not NotNil(sprite) then
				return
			end

			if not isCurrent() then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)

				return
			end

			local stale = self:rememberFacePhoto(data.photoId, response.value, sprite)

			self:trackFacePhotoImage(image)

			image.url = nil
			image.sprite = sprite

			if stale then
				pg.global.mobileCameraMgr:DestroySpriteTexture(stale)
			end
		end)
	end)
end

function PlayerFaceComponent:resetOptionFilters()
	self.isResettingOptionFilters = true

	local shared = self.slotOptionComponent

	shared.filterClaim = false
	shared.filterBy = -1

	shared:setFilterRule()
	shared:reset()

	self.isResettingOptionFilters = false
end

function PlayerFaceComponent:getOptionName(data)
	return data.category == "makeupSuit" and pg.getLocalizationText(data.name) or data.name or ""
end

function PlayerFaceComponent:setFilterControlsVisible(visible)
	local shared = self.slotOptionComponent

	for _, widget in ipairs({
		shared.searchUButton,
		shared.filterUButton,
		shared.selectorUSelector
	}) do
		widget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, not visible)
	end

	if not visible and self.filterControlsVisible ~= false then
		self:resetOptionFilters()
	end

	self.filterControlsVisible = visible

	self.slotOptionRootUComponent:TryChangePage("FilterState", not visible and 1 or 0)
end

function PlayerFaceComponent:refreshOptionList(preferredSelection)
	if not self.isActive or self.isResettingOptionFilters then
		return
	end

	self:setFilterControlsVisible(true)

	local shared = self.slotOptionComponent
	local searchText = shared.searchUInputField.text or ""
	local list = {}

	for _, data in ipairs(self:buildOptionList()) do
		local matchQuality = not shared.filterBy or shared.filterBy == -1 or data[shared.filterName] == shared.filterBy
		local matchClaimed = not shared.filterClaim or data.claimed
		local matchName = searchText == "" or string.find(self:getOptionName(data), searchText, 1, true) ~= nil

		if matchQuality and matchClaimed and matchName then
			list[#list + 1] = data
		end
	end

	self.isRefreshingOptionList = true

	self:invalidateFacePhotos()
	self.faceOptionList:SetList(list)
	self.faceOptionList:DeselectAll(false)

	local selected

	if preferredSelection then
		local selectionId = preferredSelection.slotId or preferredSelection.id

		for index, data in ipairs(list) do
			if data.category == preferredSelection.category and (data.slotId or data.id) == selectionId and data.state ~= self.OPTION_STATE.LOCKED then
				self.faceOptionList:SelectItem(index - 1, false)

				selected = data

				break
			end
		end
	end

	self.isRefreshingOptionList = false

	self:onFaceOptionSelectedChanged(selected)
end

function PlayerFaceComponent:onBuyItems(data)
	if self.isActive and self:getOptionCategory() == "makeupSuit" then
		self:refreshOptionList()
	end
end

function PlayerFaceComponent:onFilterSelectedChanged(slotData, filterFunc)
	self:refreshOptionList()
end

function PlayerFaceComponent:onFilterClicked(slotData, filterFunc)
	self:refreshOptionList()
end

function PlayerFaceComponent:onSearchChanged(slotData, filterFunc)
	self:refreshOptionList()
end

function PlayerFaceComponent:focusFace()
	local avatarScene = self.ctrl.avatarScene

	if not self.isActive or not avatarScene or not avatarScene.curCameraMode or not avatarScene.curCameraMode.cameraMode then
		return
	end

	local presetId = self:getOptionCategory() == "face" and AppearanceVariableData.FACE_CAMERA_PRESET_ID or AppearanceVariableData.MAKEUP_CAMERA_PRESET_ID

	if not avatarScene:applyAppearanceCamera(nil, nil, presetId) then
		avatarScene:setAvatarCameraModeFar()
	end
end

function PlayerFaceComponent:removeListener()
	if not self.isActive then
		return
	end

	self:restoreMakeupSuitPreview()
	self:onFaceOptionSelectedChanged(nil)

	self.isActive = false
	self.appearancePresetSession = nil
	self.facePresetDialog = nil
	self.isManagingFacePreset = nil
	self.makeupSuitPreviewGeneration = (self.makeupSuitPreviewGeneration or 0) + 1
	self.isOpeningFaceEditor = false
	self.isApplyingFacePreset = nil

	self:clearFacePhotos()

	self.faceOptionList.luaRenderItem = nil
	self.faceOptionList.luaSelectedChanged = nil
	self.faceOptionList.luaClick = nil
	self.slotOptionComponent.filterClaim = false
	self.slotOptionComponent.filterBy = -1
	self.faceSlotList.luaRenderItem = nil
	self.faceSlotList.luaClick = nil

	for _, childList in pairs(self.faceChildLists) do
		childList.luaRenderItem = nil
		childList.luaClick = nil
	end

	self.faceChildLists = {}

	self.slotOptionRootUComponent:TryChangePage("TabListState", 0)
	self.slotOptionRootUComponent:TryChangePage("ListState", 0)
	self:setFilterControlsVisible(true)
	self.ctrl.rightTransform.gameObject:SetActiveEx(true)
end

function PlayerFaceComponent:onDestroy()
	if self.ctrl then
		self.ctrl._makeupSuitPreview = nil
	end

	self.isActive = false
	self.appearancePresetSession = nil
	self.facePresetDialog = nil
	self.isManagingFacePreset = nil
	self.makeupSuitPreviewGeneration = (self.makeupSuitPreviewGeneration or 0) + 1
	self.isApplyingFacePreset = nil

	self:clearFacePhotos()
end

function PlayerFaceComponent:onVisibleChange(visible)
	if visible and self.isActive then
		self:focusFace()
		self:refreshOptionList(self.faceOptionList.selectedItem)
	end
end

return PlayerFaceComponent
