-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\AppearanceOwnershipUIUtils.lua

local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local AppearanceOwnershipUIUtils = {}

AppearanceOwnershipUIUtils.CHANGED = "APPEARANCE_OWNERSHIP_CHANGED"

local TEXT_FALLBACK = {
	APPEARANCE_TEMPORARY_TRIAL = "试用",
	APPEARANCE_EXPIRED_DEFAULT = "{0}已到期，自动更换成初始时装",
	APPEARANCE_TEMPORARY_EXPIRES = "{0}天{1}时{2}分后体验到期",
	APPEARANCE_TEMPORARY_DIY_FORBIDDEN = "限时外观不支持DIY"
}

function AppearanceOwnershipUIUtils.getText(key)
	local text = pg.getGameString(key)

	return (text == nil or text == "" or text == key) and TEXT_FALLBACK[key] or text
end

function AppearanceOwnershipUIUtils.getTemporaryOptionExpireTime(player, data, now)
	if not player or not data then
		return 0
	end

	if data.accessoryId and data.genId ~= nil then
		if data.genId <= 0 then
			return 0
		end

		local bag = player.petJewelryItemBag
		local item = bag and bag:get(data.genId)

		if item and item.id == data.accessoryId and item:canUse(now) then
			return item:getValidEndTime()
		end

		return 0
	end

	return AppearanceOwnershipUtils.getTemporaryExpireTime(player, data.itemId or data.id, now)
end

function AppearanceOwnershipUIUtils.isTemporaryOption(player, data)
	return AppearanceOwnershipUIUtils.getTemporaryOptionExpireTime(player, data) > 0
end

function AppearanceOwnershipUIUtils.checkNotTemporary(player, itemId)
	if not AppearanceOwnershipUtils.isTemporary(player, itemId) then
		return true
	end

	pg.global.showBubbleMessageRaw(AppearanceOwnershipUIUtils.getText("APPEARANCE_TEMPORARY_DIY_FORBIDDEN"), 3)

	return false
end

function AppearanceOwnershipUIUtils.checkCanCustomize(player, itemId)
	if AppearanceOwnershipUtils.canCustomize(player, itemId) then
		return true
	end

	AppearanceOwnershipUIUtils.checkNotTemporary(player, itemId)

	return false
end

function AppearanceOwnershipUIUtils.checkCanCustomizePet(player, data)
	if not data or not AppearanceOwnershipUIUtils.checkCanCustomize(player, data.accessoryId) then
		return false
	end

	local bag = player.petJewelryItemBag

	if bag and bag.items then
		for _, item in bag:items() do
			if item.genID == data.genId then
				if item:getValidEndTime() == 0 then
					return true
				end

				pg.global.showBubbleMessageRaw(AppearanceOwnershipUIUtils.getText("APPEARANCE_TEMPORARY_DIY_FORBIDDEN"), 3)

				return false
			end
		end
	end

	return false
end

return AppearanceOwnershipUIUtils
