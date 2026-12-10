-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceSuitWearComponent.lua

local Class = require("Core.Framework.Class")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AppearanceData = require("Data.appearance_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local Utils = require("Common.Utils.Utils")
local AppearanceSuitWearComponent = Class.LiteClass("AppearanceSuitWearComponent")

function AppearanceSuitWearComponent:ctor(owner)
	self.owner = owner
end

function AppearanceSuitWearComponent:dispose()
	self.owner = nil
end

function AppearanceSuitWearComponent:getEntity()
	local entity = self.owner and self.owner.avatarScene and self.owner.avatarScene:getCurEntity()

	if entity and type(entity.getAppearanceConfigId) == "function" then
		return entity
	end
end

function AppearanceSuitWearComponent:createSlots()
	local slots = {}

	for slotId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		slots[slotId] = 0
	end

	for slotId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		slots[slotId] = 0
	end

	for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		slots[slotId] = 0
	end

	for slotId = AppearancePointEnum.FootPrint, AppearancePointEnum.Effect do
		slots[slotId] = 0
	end

	return slots
end

function AppearanceSuitWearComponent:getJewelryIds(suitData)
	local excluded = {}

	for _, itemId in ipairs(suitData.shopHideJewelryList or {}) do
		excluded[itemId] = true
	end

	local jewelryIds = {}

	for _, itemId in ipairs(suitData.jewelryList or {}) do
		if not excluded[itemId] then
			jewelryIds[#jewelryIds + 1] = itemId
			excluded[itemId] = true
		end
	end

	return jewelryIds
end

function AppearanceSuitWearComponent:hasExtraParts(suitId)
	local suitData = AppearanceSuitData[suitId]

	if not suitData then
		return false
	end

	return suitData.hair ~= nil and suitData.hair ~= 0 or suitData.makeup ~= nil and suitData.makeup ~= 0 or #self:getJewelryIds(suitData) > 0 or #(suitData.kit or {}) > 0
end

function AppearanceSuitWearComponent:isOwned(suitData, jewelryIds)
	local player = pg.me

	if not player or not player.appearanceInfo then
		return false
	end

	for _, ids in ipairs({
		suitData.appearanceList or {},
		jewelryIds,
		suitData.kit or {}
	}) do
		for _, itemId in ipairs(ids) do
			if not player.appearanceInfo[itemId] then
				return false
			end
		end
	end

	return not suitData.hair or LuaUIUtils.isHairSuitClaimed(player, suitData.hair) == true
end

function AppearanceSuitWearComponent:isSlotAvailable(slotId, selection)
	if not slotId or slotId < AppearancePointEnum.Jewelry1 or slotId > AppearancePointEnum.Jewelry10 or selection.slots[slotId] ~= 0 then
		return false
	end

	if selection.isPreview then
		return true
	end

	local customShow = pg.me and pg.me.curShow and pg.me.curShow.customShow

	return customShow ~= nil and customShow[slotId] ~= nil
end

function AppearanceSuitWearComponent:getJewelrySlot(itemData, selection)
	if self:isSlotAvailable(itemData.partId, selection) then
		return itemData.partId
	end

	for _, slotId in ipairs(itemData.optionalPoints or {}) do
		if self:isSlotAvailable(slotId, selection) then
			return slotId
		end
	end

	for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		if self:isSlotAvailable(slotId, selection) then
			return slotId
		end
	end
end

function AppearanceSuitWearComponent:buildSelection(suitId)
	local entity = self:getEntity()
	local suitData = AppearanceSuitData[suitId]

	if not entity or not suitData or not Utils.isTable(suitData.appearanceList) or #suitData.appearanceList == 0 then
		return nil
	end

	local jewelryIds = self:getJewelryIds(suitData)
	local selection = {
		accessoryOverflow = false,
		suitId = suitId,
		entity = entity,
		slots = self:createSlots(),
		hairParts = {},
		hairId = suitData.hair,
		jewelryIds = jewelryIds,
		isPreview = not self:isOwned(suitData, jewelryIds)
	}

	for _, itemId in ipairs(suitData.appearanceList) do
		local itemData = AppearanceData[itemId]

		if not itemData or not Utils.isTable(itemData.points) then
			return nil
		end

		for _, slotId in ipairs(itemData.points) do
			if slotId >= AppearancePointEnum.Coat and slotId <= AppearancePointEnum.Cloak then
				selection.slots[slotId] = itemId
			end
		end
	end

	if not self:buildHairSelection(selection) then
		return nil
	end

	for _, itemId in ipairs(jewelryIds) do
		local itemData = AppearanceData[itemId]

		if not itemData then
			return nil
		end

		local slotId = self:getJewelrySlot(itemData, selection)

		if slotId then
			selection.slots[slotId] = itemId
		else
			selection.accessoryOverflow = true
		end
	end

	for _, itemId in ipairs(suitData.kit or {}) do
		local points = self:getPeripheralPoints(itemId)

		if not points then
			return nil
		end

		for _, slotId in ipairs(points) do
			local previousId = selection.slots[slotId]

			if previousId ~= 0 then
				for point = AppearancePointEnum.FootPrint, AppearancePointEnum.Effect do
					if selection.slots[point] == previousId then
						selection.slots[point] = 0
					end
				end
			end
		end

		for _, slotId in ipairs(points) do
			selection.slots[slotId] = itemId
		end
	end

	return selection
end

function AppearanceSuitWearComponent:getPeripheralPoints(itemId)
	local config = AppearanceData[itemId]

	if not config then
		return nil
	end

	local configured = config.points

	if not Utils.isTable(configured) or #configured == 0 then
		configured = {
			config.partId
		}
	end

	local points, seen = {}, {}

	for _, point in ipairs(configured) do
		if point >= AppearancePointEnum.FootPrint and point <= AppearancePointEnum.Effect and not seen[point] then
			points[#points + 1] = point
			seen[point] = true
		end
	end

	return #points > 0 and points or nil
end

function AppearanceSuitWearComponent:buildHairSelection(selection)
	if not selection.hairId then
		return true
	end

	local hairData = AvatarHairSuitData[selection.hairId]
	local entity = selection.entity
	local modelInfo = entity.eModel and entity.eModel.modelModelViewModelInfo

	if not hairData or not modelInfo then
		return false
	end

	local currentHairId = self.owner.avatarScene:getCurHairSuitId(self.owner.curPresetKey)
	local currentHairData = currentHairId and AvatarHairSuitData[currentHairId]

	selection.hairAssetId = hairData.assetId
	selection.hairParts = LuaUIUtils.getAllPartInSuit(selection.hairId, modelInfo:GetOriginHairAssetId(), currentHairData and currentHairData.assetId)

	for slotId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local itemId = selection.hairParts[slotId] or 0

		if itemId ~= 0 and not AppearanceData[itemId] then
			return false
		end

		selection.slots[slotId] = itemId
	end

	return true
end

function AppearanceSuitWearComponent:isEquipped(selection, applyPreview)
	local entity = self:getEntity()

	if not selection or selection.entity ~= entity or not entity then
		return false
	end

	if applyPreview == nil then
		applyPreview = true
	end

	local expectedJewelry, actualJewelry = {}, {}

	for slotId, itemId in pairs(selection.slots) do
		local currentId = entity:getAppearanceConfigId(slotId, applyPreview, true) or 0

		if slotId >= AppearancePointEnum.Jewelry1 and slotId <= AppearancePointEnum.Jewelry10 then
			if itemId ~= 0 then
				expectedJewelry[itemId] = (expectedJewelry[itemId] or 0) + 1
			end

			if currentId ~= 0 then
				actualJewelry[currentId] = (actualJewelry[currentId] or 0) + 1
			end
		elseif currentId ~= itemId then
			return false
		end
	end

	for itemId, count in pairs(expectedJewelry) do
		if actualJewelry[itemId] ~= count then
			return false
		end
	end

	for itemId, count in pairs(actualJewelry) do
		if expectedJewelry[itemId] ~= count then
			return false
		end
	end

	return true
end

function AppearanceSuitWearComponent:getEquippedSuitId()
	local entity = self:getEntity()

	if not entity then
		return nil
	end

	local suitId = LuaUIUtils.tryGetEquippedSuitId(entity)
	local selection = suitId and self:buildSelection(suitId)

	if selection and self:isEquipped(selection, false) then
		return suitId
	end
end

function AppearanceSuitWearComponent:collectShownClothes(entity)
	local clothes, seen = {}, {}
	local scene = self.owner and self.owner.avatarScene
	local presetKey = self.owner and self.owner.curPresetKey
	local partModelInfo = entity.eModel and entity.eModel.modelViewPartModelInfo

	for slotId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local clothesId = 0

		if partModelInfo and scene and scene.getCurClothesId and presetKey then
			clothesId = scene:getCurClothesId(presetKey, slotId) or 0
		elseif entity.getAppearanceConfigId then
			clothesId = entity:getAppearanceConfigId(slotId, true, true) or 0
		end

		if clothesId ~= 0 and not seen[clothesId] then
			seen[clothesId] = true
			clothes[#clothes + 1] = clothesId
		end
	end

	return clothes
end

function AppearanceSuitWearComponent:getDisplayedFullSuitId()
	local entity = self:getEntity()

	if not entity or type(entity.getAppearanceConfigId) ~= "function" then
		return nil
	end

	if entity.outfitPreviewScene then
		return nil
	end

	local clothes = self:collectShownClothes(entity)

	if #clothes == 0 then
		return nil
	end

	for suitId, suitData in pairs(AppearanceSuitData) do
		local appearanceList = suitData.appearanceList

		if Utils.isTable(appearanceList) and #appearanceList > 0 and LuaUIUtils.tablesHaveSameElements(appearanceList, clothes) then
			local selection = self:buildSelection(suitId)

			if selection and self:isEquipped(selection, true) then
				return suitId
			end
		end
	end
end

local function coversItemList(required, actual)
	local counts = {}

	for _, itemId in ipairs(actual) do
		counts[itemId] = (counts[itemId] or 0) + 1
	end

	for _, itemId in ipairs(required) do
		local count = counts[itemId]

		if not count or count < 1 then
			return false
		end

		counts[itemId] = count - 1
	end

	return true
end

local function addPieceCounts(counts, list)
	for _, itemId in ipairs(list or {}) do
		if itemId ~= 0 then
			counts[itemId] = (counts[itemId] or 0) + 1
		end
	end
end

local function countPieces(counts)
	local total = 0

	for _, count in pairs(counts) do
		total = total + count
	end

	return total
end

function AppearanceSuitWearComponent:coversDisplayedSuit(selection)
	local entity = self:getEntity()

	if not selection or selection.entity ~= entity or not entity then
		return false
	end

	local expectedJewelry, actualJewelry = {}, {}

	for slotId, itemId in pairs(selection.slots) do
		local currentId = entity:getAppearanceConfigId(slotId, true, true) or 0

		if slotId >= AppearancePointEnum.Jewelry1 and slotId <= AppearancePointEnum.Jewelry10 then
			if itemId ~= 0 then
				expectedJewelry[itemId] = (expectedJewelry[itemId] or 0) + 1
			end

			if currentId ~= 0 then
				actualJewelry[currentId] = (actualJewelry[currentId] or 0) + 1
			end
		elseif itemId ~= 0 and currentId ~= itemId then
			return false
		end
	end

	for itemId, count in pairs(expectedJewelry) do
		if count > (actualJewelry[itemId] or 0) then
			return false
		end
	end

	return true
end

function AppearanceSuitWearComponent:getShopPoseSuitId()
	local entity = self:getEntity()

	if not entity or type(entity.getAppearanceConfigId) ~= "function" then
		return nil
	end

	if entity.outfitPreviewScene then
		return nil
	end

	local clothes = self:collectShownClothes(entity)

	if #clothes == 0 then
		return nil
	end

	local bestId, bestScore

	for suitId, suitData in pairs(AppearanceSuitData) do
		local appearanceList = suitData.appearanceList

		if Utils.isTable(appearanceList) and #appearanceList > 0 and coversItemList(appearanceList, clothes) then
			local selection = self:buildSelection(suitId)

			if selection and self:coversDisplayedSuit(selection) then
				local counts = {}

				addPieceCounts(counts, appearanceList)
				addPieceCounts(counts, selection.jewelryIds)
				addPieceCounts(counts, suitData.kit)

				for _, itemId in pairs(selection.hairParts) do
					if itemId ~= 0 then
						counts[itemId] = (counts[itemId] or 0) + 1
					end
				end

				local score = countPieces(counts)

				if not bestScore or bestScore < score or score == bestScore and bestId < suitId then
					bestId, bestScore = suitId, score
				end
			end
		end
	end

	return bestId
end

function AppearanceSuitWearComponent:isFullSuitDisplayed(suitId)
	return suitId ~= nil and self:getDisplayedFullSuitId() == suitId
end

function AppearanceSuitWearComponent:isCustomOutfit()
	return self:getEntity() ~= nil and self:getEquippedSuitId() == nil
end

function AppearanceSuitWearComponent:writeSlot(selection, slotId, itemId)
	local entity = selection.entity

	if selection.isPreview then
		entity:cancelCustomShowPreview(slotId, true)

		if itemId ~= 0 then
			entity:setCustomShowPreview(itemId, true, slotId)
		end

		return
	end

	entity:cancelCustomShowPreview(slotId, true)

	if slotId >= AppearancePointEnum.Jewelry1 and slotId <= AppearancePointEnum.Jewelry10 and pg.me.curShow.customShow[slotId] == nil then
		return
	end

	entity:cancelCustomShow(slotId, true)

	if itemId ~= 0 then
		entity:setCustomShow(itemId, true, slotId)
	end
end

function AppearanceSuitWearComponent:writeRange(selection, firstSlot, lastSlot, clear)
	for slotId = firstSlot, lastSlot do
		self:writeSlot(selection, slotId, 0)
	end

	if clear then
		return
	end

	for slotId = firstSlot, lastSlot do
		self:setSlot(selection, slotId)
	end
end

function AppearanceSuitWearComponent:setSlot(selection, slotId)
	local itemId = selection.slots[slotId]

	if itemId == 0 then
		return
	end

	if selection.isPreview then
		selection.entity:setCustomShowPreview(itemId, true, slotId)
	else
		selection.entity:setCustomShow(itemId, true, slotId)
	end
end

function AppearanceSuitWearComponent:writePeripherals(selection, clear)
	self:writeRange(selection, AppearancePointEnum.FootPrint, AppearancePointEnum.Effect, true)

	if clear then
		return
	end

	self:setSlot(selection, AppearancePointEnum.Effect)
	self:setSlot(selection, AppearancePointEnum.FootPrint)
	self:setSlot(selection, AppearancePointEnum.HandHeld)
end

function AppearanceSuitWearComponent:apply(selection)
	if not selection or selection.entity ~= self:getEntity() then
		return false
	end

	local avatarManager = AvatarUtils.getAvatarManager(self.owner.avatarScene)

	if selection.hairAssetId and (not avatarManager or not avatarManager.avatarHair) then
		return false
	end

	self:writeRange(selection, AppearancePointEnum.Coat, AppearancePointEnum.Cloak)

	if selection.hairAssetId then
		avatarManager.avatarHair:OnHairSuitChanged(nil, selection.hairAssetId)
	end

	self:writeRange(selection, AppearancePointEnum.Fringe, AppearancePointEnum.Plait)
	self:writeRange(selection, AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10)
	self:writePeripherals(selection)

	return true
end

function AppearanceSuitWearComponent:unequipExtras(selection)
	if not selection or selection.entity ~= self:getEntity() then
		return false
	end

	if selection.isPreview then
		for slotId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			selection.entity:cancelCustomShowPreview(slotId)
		end

		for slotId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
			selection.entity:cancelCustomShowPreview(slotId)
		end

		for slotId = AppearancePointEnum.FootPrint, AppearancePointEnum.Effect do
			selection.entity:cancelCustomShowPreview(slotId)
		end

		return true
	end

	self:writeRange(selection, AppearancePointEnum.Fringe, AppearancePointEnum.Plait, true)
	self:writeRange(selection, AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10, true)
	self:writePeripherals(selection, true)

	return true
end

function AppearanceSuitWearComponent:cancelPreview(selection)
	if not selection or not selection.isPreview or selection.entity ~= self:getEntity() then
		return false
	end

	for slotId in pairs(selection.slots) do
		selection.entity:cancelCustomShowPreview(slotId)
	end

	return true
end

return AppearanceSuitWearComponent
