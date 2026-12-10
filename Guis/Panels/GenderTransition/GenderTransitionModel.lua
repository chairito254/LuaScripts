-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GenderTransition\\GenderTransitionModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local AppearanceConvertData = require("Data.appearance_convert_data")
local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local ItemConst = require("Common.Const.ItemConst")
local ItemEffectData = require("Data.item_effect_data")
local ItemData = require("Data.item_data")
local Utils = require("Common.Utils.Utils")
local AppearanceData = require("Data.appearance_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local AppearanceMakeupPresetData = require("Data.appearance_makeup_preset_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local DescriptionInformationData = require("Data.description_information_data")
local AppearanceVariableData = require("Data.appearance_variable_data")
local GenderTransitionModel = Class.LightClass("GenderTransitionModel", UIModel)

GenderTransitionModel.TEXT_KEY = {
	other = "GENDER_TRANSITION_OTHER",
	makeup = "GENDER_TRANSITION_MAKEUP",
	jewelry = "GENDER_TRANSITION_JEWELRY",
	clothes = "GENDER_TRANSITION_CLOTHES",
	suits = "GENDER_TRANSITION_SUITS",
	GENDER_TRANSITION_ENSURE = "GENDER_TRANSITION_ENSURE",
	GENDER_TRANSITION_INVALID_DESC = "GENDER_TRANSITION_INVALID_DESC",
	GENDER_TRANSITION_INVALID_TAB = "GENDER_TRANSITION_INVALID_TAB",
	GENDER_TRANSITION_VALID_DESC = "GENDER_TRANSITION_VALID_DESC",
	GENDER_TRANSITION_VALID_TAB = "GENDER_TRANSITION_VALID_TAB",
	GENDER_TRANSITION_PREV = "GENDER_TRANSITION_PREV",
	GENDER_TRANSITION_NEXT = "GENDER_TRANSITION_NEXT",
	GENDER_TRANSITION_CHECK_TOGGLE = "GENDER_TRANSITION_CHECK_TOGGLE",
	GENDER_TRANSITION_TITLE = "GENDER_TRANSITION_TITLE",
	hairSuit = "GENDER_TRANSITION_HAIR_SUIT",
	peripheral = "GENDER_TRANSITION_KIT",
	makeupSuit = "GENDER_TRANSITION_MAKEUP_SUIT"
}
GenderTransitionModel.STAGE = {
	TOGGLE = 0,
	DETAIL = 1
}
GenderTransitionModel.TAB = {
	INVALID = 1,
	VALID = 0
}
GenderTransitionModel.TEXT_TYPE = {
	0,
	0,
	2,
	1
}

local DEFAULT_KIND_ORDER = {
	"suits",
	"clothes",
	"hairSuit",
	"jewelry",
	"peripheral",
	"makeupSuit",
	"makeup",
	"other"
}
local TARGET_BODY = {
	[21] = 11,
	[11] = 21
}

local function getKindOrder()
	local order = AppearanceVariableData.GENDER_TRANSITION_TIP_ORDER

	if Utils.isTable(order) and #order > 0 then
		return order
	end

	return DEFAULT_KIND_ORDER
end

local function sortGroupItems(group)
	table.sort(group.items, function(a, b)
		local aId, bId = a.sourceItem.id, b.sourceItem.id
		local aQuality, bQuality = ItemData[aId].quality or 0, ItemData[bId].quality or 0

		if aQuality ~= bQuality then
			return bQuality < aQuality
		end

		if aId ~= bId then
			return aId < bId
		end

		return (a.targetItem and a.targetItem.id or 0) < (b.targetItem and b.targetItem.id or 0)
	end)
end

local GENDER_TRANSITION_INFO_KEY = 53

local function areAllPartsShowStatusHidden(partList)
	if not partList or #partList == 0 then
		return false
	end

	for _, partId in ipairs(partList) do
		local showStatus = AppearanceData[partId] and AppearanceData[partId].showStatus or 1

		if showStatus ~= 2 then
			return false
		end
	end

	return true
end

function GenderTransitionModel:isHiddenByNotShow(itemId, kind)
	if kind == "suits" then
		local suit = AppearanceSuitData[itemId]

		return suit ~= nil and suit.notShow == 1
	end

	if kind == "hairSuit" then
		local suit = AvatarHairSuitData[itemId]

		return suit ~= nil and suit.notShow == 1
	end

	local notShow = AppearanceData[itemId] and AppearanceData[itemId].notShow or 0

	return notShow == 1
end

function GenderTransitionModel:isHiddenByShowStatus(itemId, kind)
	if kind == "suits" then
		local suit = AppearanceSuitData[itemId]

		return areAllPartsShowStatusHidden(suit and suit.appearanceList)
	end

	if kind == "hairSuit" then
		local suit = AvatarHairSuitData[itemId]

		return areAllPartsShowStatusHidden(suit and suit.appearanceList)
	end

	if kind == "makeupSuit" then
		local preset = AppearanceMakeupPresetData[itemId]
		local showStatus = preset and preset.showStatus or 1

		return showStatus == 2
	end

	local showStatus = AppearanceData[itemId] and AppearanceData[itemId].showStatus or 1

	return showStatus == 2
end

function GenderTransitionModel:getOwnedCount(player, itemId, kind)
	if kind == "suits" then
		return AppearanceOwnershipUtils.isRoleTransformSuitOwned(player, itemId) and 1 or 0
	end

	if kind ~= "other" then
		return AppearanceOwnershipUtils.isOwned(player, itemId) and 1 or 0
	end

	local effect = ItemEffectData[itemId]

	if effect and effect.sType == ItemConst.USEITEM_TYPE_PHOTO_STUDIO and effect.params and #effect.params > 0 then
		local unlocked = true

		for _, unlockId in ipairs(effect.params) do
			if not player:isPhotoUnlock(unlockId) then
				unlocked = false

				break
			end
		end

		if unlocked then
			return 1
		end
	end

	return ItemUtils.getItemCountByIdCanUse(player, itemId, true, false)
end

function GenderTransitionModel:getAppearanceGroups(tab)
	local player = pg.me

	if not player then
		return {}, 0
	end

	local preset = pg.game.avatar:getAvatarPresetData(pg.game.avatar:getPresetKey(player))
	local body = preset and preset.body
	local targetBody = TARGET_BODY[body]

	if not targetBody then
		return {}, 0
	end

	local groupsByKind, itemCount = {}, 0

	local function appendItem(kind, itemId, targetItemId, count)
		local group = groupsByKind[kind]

		if not group then
			group = {
				tIndex = 0,
				kind = kind,
				items = {}
			}
			groupsByKind[kind] = group
		end

		group.items[#group.items + 1] = {
			tIndex = targetItemId and 1 or 0,
			sourceItem = {
				skipConditionConvert = true,
				id = itemId,
				num = count
			},
			targetItem = targetItemId and {
				skipConditionConvert = true,
				id = targetItemId,
				num = count
			} or nil
		}
		itemCount = itemCount + 1
	end

	for itemId, config in pairs(AppearanceConvertData) do
		local targets = config.targets

		if ItemData[itemId] and targets and table.contains(targets[body], itemId) and not self:isHiddenByNotShow(itemId, config.kind) and not self:isHiddenByShowStatus(itemId, config.kind) then
			local targetItemIds = targets[targetBody]
			local hasTargets = targetItemIds and #targetItemIds > 0
			local itemTab = hasTargets and self.TAB.VALID or self.TAB.INVALID

			if itemTab == tab then
				local count = self:getOwnedCount(player, itemId, config.kind)

				if count > 0 then
					if hasTargets then
						for _, targetItemId in ipairs(targetItemIds) do
							if targetItemId ~= itemId and ItemData[targetItemId] then
								appendItem(config.kind, itemId, targetItemId, count)
							end
						end
					else
						appendItem(config.kind, itemId, nil, count)
					end
				end
			end
		end
	end

	local groups = {}
	local used = {}

	local function appendGroup(kind)
		if used[kind] then
			return
		end

		local group = groupsByKind[kind]

		if not group then
			return
		end

		used[kind] = true

		sortGroupItems(group)

		groups[#groups + 1] = group
	end

	for _, kind in ipairs(getKindOrder()) do
		appendGroup(kind)
	end

	local rest = {}

	for kind in pairs(groupsByKind) do
		if not used[kind] then
			rest[#rest + 1] = kind
		end
	end

	table.sort(rest)

	for _, kind in ipairs(rest) do
		appendGroup(kind)
	end

	return groups, itemCount
end

function GenderTransitionModel:getUserChecked()
	if self.checked == nil then
		self.checked = false
	end

	return self.checked
end

function GenderTransitionModel:setUserChecked(checked)
	self.checked = checked
end

function GenderTransitionModel:getToggleStageDesc()
	local info = DescriptionInformationData[GENDER_TRANSITION_INFO_KEY] or 53

	if not info then
		return {}
	end

	local ret = {}

	for idx, content in ipairs(info) do
		if idx ~= 1 then
			local newIdx = idx - 1

			ret[newIdx] = {
				tIndex = GenderTransitionModel.TEXT_TYPE[content.icon or 4],
				text = pg.getLocalizationText(content.txt)
			}
		end
	end

	return ret
end

function GenderTransitionModel:getTabDesc(tab, num)
	local ret = {}

	if tab == GenderTransitionModel.TAB.VALID then
		ret = {
			{
				tIndex = 2,
				text = string.format(pg.getGameString(GenderTransitionModel.TEXT_KEY.GENDER_TRANSITION_VALID_DESC), num)
			}
		}
	elseif tab == GenderTransitionModel.TAB.INVALID then
		ret = {
			{
				tIndex = 2,
				text = string.format(pg.getGameString(GenderTransitionModel.TEXT_KEY.GENDER_TRANSITION_INVALID_DESC), num)
			}
		}
	end

	return ret
end

return GenderTransitionModel
