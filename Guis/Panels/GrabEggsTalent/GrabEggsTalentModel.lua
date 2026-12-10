-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsTalent\\GrabEggsTalentModel.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local TalentTreeData = require("Data.rob_egg_talent_new_data")
local ItemConst = require("Common.Const.ItemConst")
local ItemUtils = require("Common.Utils.ItemUtils")
local GROUP_COUNT = 2
local SLOTS_PER_GROUP = 5
local GrabEggsTalentModel = Class.LightClass("GrabEggsTalentModel", UIModel)
local configs

function GrabEggsTalentModel:ctor()
	UIModel.ctor(self)

	if not configs then
		configs = self:_buildTalentConfigs()
	end
end

function GrabEggsTalentModel:_buildTalentConfigs()
	local result = {}

	for id, levels in pairs(TalentTreeData) do
		local base = levels[1]
		local inherited = {
			__index = base
		}

		result[id] = {
			base
		}

		for level, cfg in pairs(levels) do
			if level > 1 then
				local merged = {}

				for key, value in pairs(cfg) do
					merged[key] = value
				end

				result[id][level] = setmetatable(merged, inherited)
			end
		end
	end

	return result
end

function GrabEggsTalentModel.getLevel(id)
	if not pg.me:getTalentIsUnlockByTalentId(id) then
		return 0
	end

	return pg.me.eggUnlockTalentLev[id] or 0
end

function GrabEggsTalentModel.getNodeState(id, level)
	local levels = configs[id]

	if level >= levels[1].maxLevel then
		return "max"
	end

	if level == 0 and pg.me:getTalentIsUnlockByTalentId(id) then
		return "locked"
	end

	local cfg = levels[level + 1]

	if not cfg then
		return "locked"
	end

	for _, preId in ipairs(cfg.prerequisite or EMPTY_TABLE) do
		if not pg.me:getTalentIsUnlockByTalentId(preId) then
			return "locked"
		end
	end

	if cfg.unlockNeedUseNum then
		local count = 0

		for _, unlocked in pairs(pg.me.eggUnlockTalent) do
			if unlocked then
				count = count + 1
			end
		end

		if count < cfg.unlockNeedUseNum then
			return "locked", "count", count
		end
	end

	local rank = cfg.ranklevel

	if rank and (pg.me.eggLv < rank[1] or pg.me.eggLv == rank[1] and pg.me.secEggLv < rank[2]) then
		return "locked", "rank"
	end

	return level == 0 and "unlockable" or "upgradeable"
end

function GrabEggsTalentModel.canAdvance(id)
	local level = GrabEggsTalentModel.getLevel(id)
	local state = GrabEggsTalentModel.getNodeState(id, level)

	if state ~= "unlockable" and state ~= "upgradeable" then
		return false, "state"
	end

	local cfg = configs[id][level + 1]

	if (cfg.baseCost or 0) > pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG) then
		return false, "coin"
	end

	for _, pair in ipairs(cfg.itemCost or EMPTY_TABLE) do
		if ItemUtils.getItemCountByIdCanUse(pg.me, pair[1]) < pair[2] then
			return false, "item"
		end
	end

	return true
end

function GrabEggsTalentModel:hasAvailableTalent()
	for id in pairs(configs) do
		if self.canAdvance(id) then
			return true
		end
	end

	return false
end

function GrabEggsTalentModel:tryAdvance(id, shownLevel)
	if self.getLevel(id) ~= shownLevel then
		return false, "state"
	end

	local ok, reason = self.canAdvance(id)

	if not ok then
		return false, reason
	end

	local rpc = shownLevel == 0 and "RPC_CS_UnlockRobEggTalent" or "RPC_CS_UpdateRobEggTalent"

	pg.me:serverMsg(rpc, id)

	return true
end

function GrabEggsTalentModel:getRowIndexByTalentId(id)
	local levels = configs[id]

	if not levels then
		return
	end

	local cfg = levels[1]
	local col, row = cfg.position[1], cfg.position[2]

	return (row - 1) * GROUP_COUNT + cfg.type, col - (cfg.type - 1) * SLOTS_PER_GROUP
end

function GrabEggsTalentModel:getRows()
	local rows = {}
	local maxRow = 0

	for _, levels in pairs(configs) do
		maxRow = math.max(maxRow, levels[1].position[2])
	end

	for index = 1, maxRow * GROUP_COUNT do
		local slots = {}

		for col = 1, SLOTS_PER_GROUP do
			slots[col] = {
				empty = true,
				tIndex = 0
			}
		end

		rows[index] = {
			slots = slots,
			lines = {}
		}
	end

	for id, levels in pairs(configs) do
		local index, col = self:getRowIndexByTalentId(id)
		local level = self.getLevel(id)
		local maxLevel = levels[1].maxLevel
		local state, condition, learnedCount = self.getNodeState(id, level)

		rows[index].slots[col] = {
			id = id,
			level = level,
			maxLevel = maxLevel,
			tIndex = levels[1].Rarity,
			config = levels[math.min(level + 1, maxLevel)] or levels[1],
			state = state,
			condition = condition,
			learnedCount = learnedCount
		}
	end

	for id, levels in pairs(configs) do
		local index, col = self:getRowIndexByTalentId(id)

		for _, preId in ipairs(levels[1].prerequisite or EMPTY_TABLE) do
			local preIndex, preCol = self:getRowIndexByTalentId(preId)
			local lit = pg.me:getTalentIsUnlockByTalentId(preId)
			local throughCol = col

			for mid = preIndex + GROUP_COUNT, index - GROUP_COUNT, GROUP_COUNT do
				if not rows[mid].slots[col].empty then
					throughCol = preCol
				end
			end

			for i = preIndex, index - GROUP_COUNT, GROUP_COUNT do
				local from = i == preIndex and preCol or throughCol
				local to = i == index - GROUP_COUNT and col or throughCol
				local key = (from - 1) * SLOTS_PER_GROUP + to
				local lines = rows[i].lines

				if not lines[key] then
					lines[key] = {
						from = from,
						to = to
					}
				end

				lines[key].lit = lines[key].lit or lit

				if preIndex < i then
					local slot = rows[i].slots[from]

					if slot.empty then
						slot.showThroughLine = true
						slot.throughLineLit = slot.throughLineLit or lit
					else
						local bridge = lines[-from] or {
							through = true,
							from = from,
							to = from
						}

						bridge.lit = bridge.lit or lit
						lines[-from] = bridge
					end
				end
			end
		end
	end

	return rows
end

function GrabEggsTalentModel:getLineProgress(lineId)
	local learned, total = 0, 0

	for id, levels in pairs(configs) do
		if levels[1].type == lineId then
			total = total + levels[1].maxLevel
			learned = learned + self.getLevel(id)
		end
	end

	return learned, total
end

return GrabEggsTalentModel
