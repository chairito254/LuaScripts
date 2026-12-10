-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\GrabEggsCollectionRedDotUtils.lua

local RedDotConst = require("Const.RedDotConst")
local GrabEggCollectionConst = require("Const.GrabEggCollectionConst")
local ItemConst = require("Common.Const.ItemConst")
local ItemUtils = require("Common.Utils.ItemUtils")
local CollectionData = require("Data.egg_book_Collection_data")
local GroupData = require("Data.egg_book_group_data")
local RewardData = require("Data.egg_book_reward_data")
local GrabEggsCollectionRedDotUtils = {}

function GrabEggsCollectionRedDotUtils.getCaseState(caseId)
	local player = pg.me

	if not player or not GroupData[caseId] then
		return RedDotConst.RedDotStyle.NONE
	end

	local showCase = player.showCases and player.showCases[caseId]

	if showCase then
		local rewards = RewardData[GroupData[caseId].reward] or {}
		local currentPoint = showCase.allPoint or 0
		local record = showCase.rewardRecord or {}

		for nodeId, reward in pairs(rewards) do
			if currentPoint >= (reward.nodePoint or 0) and (record[nodeId] or 0) <= 0 then
				return RedDotConst.RedDotStyle.REWARD
			end
		end
	end

	local warehouse = ItemUtils.getTypedBag(player, ItemConst.INV_TYPE_ROB_EGG_WAREHOUSE)

	if not warehouse then
		return RedDotConst.RedDotStyle.NONE
	end

	local bagItemIds = {}

	for _, item in warehouse:items() do
		if item and item.id then
			bagItemIds[item.id] = true
		end
	end

	for slotId, slot in pairs(CollectionData) do
		if slot.collectGroup == caseId then
			local item = showCase and showCase[slotId]

			if not item or not item.id or not (item.id > 0) then
				for _, itemId in ipairs(slot.itemId or {}) do
					if bagItemIds[itemId] then
						return RedDotConst.RedDotStyle.POINT
					end
				end
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function GrabEggsCollectionRedDotUtils.getState()
	local style = RedDotConst.RedDotStyle.NONE

	for _, season in pairs(GrabEggCollectionConst.SEASONS) do
		local caseStyle = GrabEggsCollectionRedDotUtils.getCaseState(season.caseId)

		if caseStyle == RedDotConst.RedDotStyle.REWARD then
			return caseStyle
		end

		if caseStyle == RedDotConst.RedDotStyle.POINT then
			style = caseStyle
		end
	end

	return style
end

return GrabEggsCollectionRedDotUtils
