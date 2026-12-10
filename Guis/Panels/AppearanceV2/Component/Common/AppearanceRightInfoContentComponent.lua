-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceRightInfoContentComponent.lua

local Class = require("Core.Framework.Class")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AppearanceData = require("Data.appearance_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local AppearanceActionData = require("Data.appearance_action_data")
local AppearanceMakeupPresetData = require("Data.appearance_makeup_preset_data")
local Utils = require("Common.Utils.Utils")
local AppearanceRightInfoContentComponent = Class.LightClass("AppearanceRightInfoContentComponent")

function AppearanceRightInfoContentComponent:contains(items, itemId)
	if not Utils.isTable(items) then
		return false
	end

	for _, id in ipairs(items) do
		if id == itemId then
			return true
		end
	end

	return false
end

function AppearanceRightInfoContentComponent:resolveSuitId(itemId, body)
	if AppearanceSuitData[itemId] then
		return itemId
	end

	local appearance = AppearanceData[itemId]
	local candidate

	local function consider(suitId, suit)
		if not suit or body and Utils.isTable(suit.body) and not self:contains(suit.body, body) or self:contains(suit.shopHideJewelryList, itemId) then
			return false
		end

		if not body and candidate and candidate ~= suitId then
			candidate = nil

			return true
		end

		candidate = suitId

		return body ~= nil
	end

	if appearance and appearance.suit then
		local suitIds = Utils.isTable(appearance.suit) and appearance.suit or {
			appearance.suit
		}

		for _, suitId in ipairs(suitIds) do
			if consider(suitId, AppearanceSuitData[suitId]) then
				break
			end
		end

		return candidate
	end

	local hairId = AvatarHairSuitData[itemId] and itemId or appearance and appearance.hairId

	for suitId, suit in pairs(AppearanceSuitData) do
		local matches = hairId and suit.hair == hairId or self:contains(suit.appearanceList, itemId) or self:contains(suit.jewelryList, itemId) or self:contains(suit.kit, itemId)

		if matches and consider(suitId, suit) then
			break
		end
	end

	return candidate
end

function AppearanceRightInfoContentComponent:appendItem(items, itemId, kind)
	if not itemId or itemId == 0 then
		return
	end

	for _, item in ipairs(items) do
		if item.itemId == itemId then
			return
		end
	end

	local appearance = AppearanceData[itemId]

	items[#items + 1] = {
		itemId = itemId,
		kind = kind,
		resId = appearance and appearance.res
	}
end

function AppearanceRightInfoContentComponent:appendItems(items, itemIds, kind, excluded)
	if not Utils.isTable(itemIds) then
		return
	end

	for _, itemId in ipairs(itemIds) do
		if not self:contains(excluded, itemId) then
			self:appendItem(items, itemId, kind)
		end
	end
end

function AppearanceRightInfoContentComponent:buildSuitItems(suitId)
	local suit = AppearanceSuitData[suitId]
	local items = {}

	if not suit then
		return items
	end

	self:appendItems(items, suit.appearanceList, "clothes")
	self:appendItem(items, suit.hair, "hairSuit")
	self:appendItems(items, suit.jewelryList, "accessory", suit.shopHideJewelryList)
	self:appendItems(items, suit.kit, "peripheral")

	return items
end

function AppearanceRightInfoContentComponent:buildPeripheralItems(suitId)
	local suit = AppearanceSuitData[suitId]
	local items = {}

	if not suit then
		return items
	end

	if not Utils.isTable(suit.merch) then
		return items
	end

	local seen = {}

	for _, id in ipairs(suit.merch) do
		if type(id) == "number" and id > 0 and not seen[id] then
			seen[id] = true

			local action = AppearanceActionData[id]

			if action then
				items[#items + 1] = {
					kind = "action",
					itemId = action.itemid or id,
					actionId = id,
					icon = action.icon,
					name = action.name
				}
			else
				local appearance = AppearanceData[id]
				local kind = AppearanceMakeupPresetData[id] and "makeup" or AvatarHairSuitData[id] and "hairSuit" or appearance and appearance.type == 1 and "accessory" or "peripheral"

				self:appendItem(items, id, kind)
			end
		end
	end

	return items
end

AppearanceRightInfoContentComponent.SECTION_KIND = {
	suit = "suit",
	peripheral = "peripheral"
}
AppearanceRightInfoContentComponent.CONTENT_COLUMNS = 4
AppearanceRightInfoContentComponent.CONTENT_ITEM_SIZE = 164
AppearanceRightInfoContentComponent.CONTENT_COLUMN_SPACING = 16

function AppearanceRightInfoContentComponent:buildSection(itemId, kind, items, allowCollapse, columns)
	if self.sectionItemId ~= itemId then
		self.sectionItemId = itemId
		self.expandedSections = {}
	end

	columns = math.max(1, columns or self.CONTENT_COLUMNS)

	local collapsible = allowCollapse and #items > columns * 2
	local expanded = collapsible and self.expandedSections[kind] == true
	local visibleItems = {}
	local count = collapsible and not expanded and columns or #items

	for index = 1, count do
		visibleItems[index] = items[index]
	end

	return {
		kind = kind,
		data = visibleItems,
		allItems = items,
		allowCollapse = allowCollapse,
		collapsible = collapsible,
		expanded = expanded
	}
end

function AppearanceRightInfoContentComponent:toggleSection(itemId, kind)
	if self.sectionItemId ~= itemId then
		return
	end

	self.expandedSections[kind] = not self.expandedSections[kind]
end

return AppearanceRightInfoContentComponent
