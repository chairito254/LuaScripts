-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeCampVote\\HomeCampVoteModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ClientUtils = require("Utils.ClientUtils")
local ItemConst = require("Common.Const.ItemConst")
local HomeCampUtils = require("Common.Utils.HomeCampUtils")
local TimeUtils = require("Common.Utils.TimeUtils")
local ItemData = require("Data.item_data")
local VoteData = require("Data.homecamp_vote_data")
local VoteRewardData = require("Data.homecamp_vote_reward_data")
local HomeSeasonModuleData = require("Data.home_season_module_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeCampVoteModel = Class.LightClass("HomeCampVoteModel", UIModel)

function HomeCampVoteModel:init(moduleId)
	local styles = VoteData[moduleId]
	local rewards = VoteRewardData[moduleId]

	self.moduleId = moduleId
	self.requiredSubmitCount = self:getSubmitCountConfig(moduleId)
	self.dailyRewardId = HomeSeasonConfigData.homeSeasonVoteRewardId
	self.title = HomeSeasonModuleData[moduleId].name
	self.seasonId = HomeSeasonModuleData[moduleId].seasonId
	self.styles = {}
	self.ticketsByStyle = {}
	self.ticketById = {}
	self.tickets = {}
	self.selectedCounts = {}
	self.votes = {}
	self.otherVotes = {}
	self.personalVotes = 0
	self.voteEnded = false
	self.remainingCount = nil
	self.claimedRewards = {}

	for styleId, config in pairs(styles) do
		self.styles[#self.styles + 1] = {
			id = styleId,
			name = config.name,
			icon = config.icon
		}
	end

	table.sort(self.styles, function(a, b)
		return a.id < b.id
	end)

	for index, style in ipairs(self.styles) do
		local styleId = style.id

		style.pageIndex = index - 1
		self.votes[styleId] = 0
		self.ticketsByStyle[styleId] = {}
	end

	for id, config in pairs(rewards) do
		local item = ItemData[config.itemId]
		local ticket = {
			id = id,
			itemId = config.itemId,
			styleId = config.voteCategory,
			icon = item.icon,
			quality = item.quality,
			requiredNum = config.requiredNum,
			voteCount = config.voteCount
		}
		local tickets = self.ticketsByStyle[ticket.styleId]

		tickets[#tickets + 1] = ticket
		self.ticketById[id] = ticket
		self.tickets[#self.tickets + 1] = ticket
	end

	table.sort(self.tickets, function(a, b)
		if a.styleId ~= b.styleId then
			return a.styleId < b.styleId
		end

		if a.itemId ~= b.itemId then
			return a.itemId < b.itemId
		end

		return a.id < b.id
	end)

	self.rewardConfigs = self:getRewardConfigs(moduleId)

	table.sort(self.rewardConfigs, function(a, b)
		if a.needVotes ~= b.needVotes then
			return a.needVotes < b.needVotes
		end

		return a.index < b.index
	end)
end

function HomeCampVoteModel:getSubmitCountConfig(moduleId)
	return HomeSeasonConfigData.homeSeasonVoteSubmitCount
end

function HomeCampVoteModel:getRewardConfigs(moduleId)
	local rewards = {}

	for index, entry in ipairs(HomeSeasonConfigData.homeSeasonVoteTotalRewards) do
		rewards[#rewards + 1] = {
			index = index,
			needVotes = entry[1],
			rewardId = entry[2]
		}
	end

	return rewards
end

function HomeCampVoteModel:getStyles()
	return self.styles
end

function HomeCampVoteModel:getItemCount(itemId)
	local count = ClientUtils.getItemCountById(itemId)

	if pg.me:isInSelfHomeland() then
		count = count + ClientUtils.getHomelandItemCountById(itemId)
	end

	return count
end

function HomeCampVoteModel:getTickets(styleId)
	local tickets = self.ticketsByStyle[styleId]

	for _, ticket in ipairs(tickets) do
		ticket.ownedCount = self:getItemCount(ticket.itemId)
		ticket.availableCount = math.floor(ticket.ownedCount / ticket.requiredNum)
	end

	table.sort(tickets, function(a, b)
		if a.availableCount > 0 ~= (b.availableCount > 0) then
			return a.availableCount > 0
		end

		if a.quality ~= b.quality then
			return a.quality > b.quality
		end

		if a.voteCount ~= b.voteCount then
			return a.voteCount > b.voteCount
		end

		if a.itemId ~= b.itemId then
			return a.itemId < b.itemId
		end

		return a.id < b.id
	end)

	return tickets
end

function HomeCampVoteModel:getCurrencyItemIds()
	local itemIds = {}
	local added = {}

	for _, ticket in ipairs(self.tickets) do
		local itemId = ticket.itemId

		if ItemData[itemId].type == ItemConst.ITEM_TYPE.Currency and not added[itemId] then
			added[itemId] = true
			itemIds[#itemIds + 1] = itemId
		end
	end

	return itemIds
end

function HomeCampVoteModel:getSelectedCount(id)
	return self.selectedCounts[id] or 0
end

function HomeCampVoteModel:getTotalSelected()
	local count = 0

	for _, selected in pairs(self.selectedCounts) do
		count = count + selected
	end

	return count
end

function HomeCampVoteModel:getStyleSelectedCount(styleId)
	local count = 0

	for _, ticket in ipairs(self.ticketsByStyle[styleId]) do
		count = count + self:getSelectedCount(ticket.id)
	end

	return count
end

function HomeCampVoteModel:getPreviewVotes(styleId)
	local count = 0

	for _, ticket in ipairs(self.ticketsByStyle[styleId]) do
		count = count + ticket.voteCount * self:getSelectedCount(ticket.id)
	end

	return count
end

function HomeCampVoteModel:getStockLimit(id)
	local ticket = self.ticketById[id]

	if not ticket then
		return 0
	end

	local stock = self:getItemCount(ticket.itemId)

	for _, other in ipairs(self.tickets) do
		if other.id ~= id and other.itemId == ticket.itemId then
			stock = stock - self:getSelectedCount(other.id) * other.requiredNum
		end
	end

	return math.max(0, math.floor(stock / ticket.requiredNum))
end

function HomeCampVoteModel:getMaxSelectCount(id)
	local otherCount = self:getTotalSelected() - self:getSelectedCount(id)
	local count = math.min(self:getStockLimit(id), self.requiredSubmitCount - otherCount)

	if self.remainingCount ~= nil then
		count = math.min(count, self.remainingCount - otherCount)
	end

	return math.max(0, count)
end

function HomeCampVoteModel:setSelectedCount(id, count)
	if not self.ticketById[id] then
		return false, "itemLack"
	end

	count = math.max(0, math.floor(count))

	local total = self:getTotalSelected() - self:getSelectedCount(id) + count

	if total > self.requiredSubmitCount then
		return false, "limit"
	end

	if self.remainingCount ~= nil and total > self.remainingCount then
		return false, "dailyLimit"
	end

	if count > self:getStockLimit(id) then
		return false, "itemLack"
	end

	self.selectedCounts[id] = count > 0 and count or nil

	return true
end

function HomeCampVoteModel:reconcileSelection()
	local available = self.requiredSubmitCount

	if self.remainingCount ~= nil then
		available = math.min(available, self.remainingCount)
	end

	local stocks = {}

	for _, ticket in ipairs(self.tickets) do
		local itemId = ticket.itemId

		if stocks[itemId] == nil then
			stocks[itemId] = self:getItemCount(itemId)
		end

		local count = math.min(self:getSelectedCount(ticket.id), math.floor(stocks[itemId] / ticket.requiredNum), available)

		self.selectedCounts[ticket.id] = count > 0 and count or nil
		stocks[itemId] = stocks[itemId] - count * ticket.requiredNum
		available = available - count
	end
end

function HomeCampVoteModel:getTotalVotes()
	local total = 0

	for _, style in ipairs(self.styles) do
		total = total + self.votes[style.id]
	end

	return total
end

function HomeCampVoteModel:getPersonalVotes()
	return self.personalVotes
end

function HomeCampVoteModel:getRanking()
	local ranking = {}
	local total = self:getTotalVotes()

	for _, style in ipairs(self.styles) do
		local votes = self.votes[style.id]

		ranking[#ranking + 1] = {
			isLeading = false,
			id = style.id,
			name = style.name,
			icon = style.icon,
			pageIndex = style.pageIndex,
			votes = votes,
			proportion = string.format("%.1f%%", total > 0 and votes / total * 100 or 0)
		}
	end

	table.sort(ranking, function(a, b)
		if a.votes ~= b.votes then
			return a.votes > b.votes
		end

		return a.id < b.id
	end)

	for _, data in ipairs(ranking) do
		data.isLeading = total > 0 and data.votes == ranking[1].votes
	end

	return ranking
end

function HomeCampVoteModel:buildVoteItems()
	local items = {}

	for _, ticket in ipairs(self.tickets) do
		local count = self:getSelectedCount(ticket.id)

		if count > 0 then
			items[ticket.id] = count
		end
	end

	return items
end

function HomeCampVoteModel:getRewards()
	local rewards = {}

	for _, config in ipairs(self.rewardConfigs) do
		local claimed = self.claimedRewards[config.index] == true

		rewards[#rewards + 1] = {
			index = config.index,
			needVotes = config.needVotes,
			rewardId = config.rewardId,
			claimed = claimed,
			canReceive = not claimed and self:getPersonalVotes() >= config.needVotes
		}
	end

	return rewards
end

function HomeCampVoteModel:getNextReward()
	for _, reward in ipairs(self:getRewards()) do
		if not reward.claimed then
			return reward
		end
	end
end

function HomeCampVoteModel:refreshVoteData()
	local player = pg.me
	local votes = HomeCampUtils.getCampVoteCountMap(player, self.moduleId).categoryCountMap

	self.voteEnded = player.campVoteResultMap[self.moduleId] ~= nil

	local ownModules = player.campVoteMap[player.uid]
	local ownVotes = ownModules and ownModules[self.moduleId] or {}
	local otherVotesChanged = false

	for _, style in ipairs(self.styles) do
		local count = votes[style.id] or 0
		local otherCount = count - (ownVotes[style.id] or 0)

		if self.otherVotes[style.id] ~= nil and self.otherVotes[style.id] ~= otherCount then
			otherVotesChanged = true
		end

		self.otherVotes[style.id] = otherCount
		self.votes[style.id] = count
	end

	self.personalVotes = HomeCampUtils.getModuleVoteTotalCount(self.moduleId, player.homeSeasonVoteCountMap)
	self.claimedRewards = player.voteRewardMap[self.moduleId] or {}
	self.remainingCount = player.homeSeasonVoteSubmitDayKey == TimeUtils.getServerDayBegin() and 0 or self.requiredSubmitCount

	self:reconcileSelection()

	return otherVotesChanged
end

return HomeCampVoteModel
