-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MultiChooseChest\\MultiChooseChestModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ItemData = require("Data.item_data")
local ItemEffectData = require("Data.item_effect_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local ItemConst = require("Common.Const.ItemConst")
local DropData = require("Data.drop_data")
local DropGroupData = require("Data.drop_group_data")
local Lume = require("Core.Common.lume")
local MultiChooseChestModel = Class.LightClass("MultiChooseChestModel", UIModel)

function MultiChooseChestModel:getChestEffect(itemId)
	local effect = ItemEffectData[itemId]

	if not effect or not effect.params or #effect.params < 2 then
		return
	end

	if effect.sType == ItemConst.USEITEM_TYPE_MULTI_CHOOSE_CHEST or effect.sType == ItemConst.USEITEM_TYPE_MULTI_CHOOSE_CHEST_CONDITION then
		return effect
	end
end

function MultiChooseChestModel:getAllRewards(effect)
	local ret = {}
	local conditions

	if effect.sType == ItemConst.USEITEM_TYPE_MULTI_CHOOSE_CHEST_CONDITION then
		conditions = effect.mulitBoxCondition

		if not conditions then
			return ret
		end
	end

	local dropD = DropData[effect.params[1]]

	if not dropD then
		return ret
	end

	if dropD.dropType == 1 then
		if dropD.fixedDrop and #dropD.fixedDrop > 0 then
			for i = 1, #dropD.fixedDrop do
				ret[i] = self:_setupItemInfo(dropD.fixedDrop[i][1], dropD.fixedDrop[i][2], conditions, i)
			end
		end
	elseif dropD.dropType == 2 and dropD.dropParam and #dropD.dropParam > 0 then
		for i = 1, #dropD.dropParam do
			local dropT = DropGroupData[dropD.dropParam[i]]

			if not conditions then
				dropT = Lume.clone(dropT)

				table.sort(dropT, function(a, b)
					return a.index < b.index
				end)
			end

			if #dropT > 0 then
				for ii = 1, #dropT do
					local index = #ret + 1

					ret[index] = self:_setupItemInfo(dropT[ii].itemId, dropT[ii].dropMinNum, conditions, index)
				end
			end
		end
	end

	return ret
end

function MultiChooseChestModel:_setupItemInfo(itemId, itemNum, conditions, index)
	local ret = {}

	ret.id = itemId
	ret.num = itemNum
	ret.itemName = "Error Item"

	local itemConfig = ItemData[itemId]

	if itemConfig then
		ret.itemName = pg.getLocalizationText(itemConfig.itemName)
	end

	ret.rewardIndex = index

	if conditions then
		local triggerMap = pg.me.triggerMap
		local conditionId = conditions[index]
		local config = triggerMap:getItemRewardConditionConfig(conditionId, itemId)

		ret.conditionLocked = not triggerMap:isCompleteOrMeetCondition(conditionId, true, config)
		ret.description = ""

		if config and config.note and config.condition[1] then
			local current, target = triggerMap:getConditionProgress(conditionId, 1, config.condition[1])

			ret.description = pg.getFormatText(pg.getLocalizationText(config.note), current, target)
		end
	else
		ret.description = string.format(pg.getGameString("ALREADY_OWNED"), ItemUtils.getItemCountById(pg.me, itemId))
	end

	return ret
end

return MultiChooseChestModel
