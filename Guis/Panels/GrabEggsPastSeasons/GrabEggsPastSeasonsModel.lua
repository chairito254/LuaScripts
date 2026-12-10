-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasons\\GrabEggsPastSeasonsModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local HistoryData = require("Utils.RobEggSeasonHistoryData")
local HistoryUtils = require("Guis.Utils.GrabEggsSeasonHistoryUtils")
local GrabEggsPastSeasonsModel = Class.LightClass("GrabEggsPastSeasonsModel", UIModel)

function GrabEggsPastSeasonsModel:getLatestSnapshot()
	return HistoryData.getSnapshot()
end

function GrabEggsPastSeasonsModel:requestPastSeasons()
	HistoryData.requestPastSeasons()
end

function GrabEggsPastSeasonsModel:refresh(snapshot)
	self.snapshot = snapshot or self:getLatestSnapshot()
	self.cards = HistoryUtils.getSeasonCards(self.snapshot)

	return self.cards
end

function GrabEggsPastSeasonsModel:getCards()
	return self.cards or EMPTY_TABLE
end

function GrabEggsPastSeasonsModel:getCard(seasonId)
	for _, card in ipairs(self:getCards()) do
		if card.seasonId == seasonId then
			return card
		end
	end
end

function GrabEggsPastSeasonsModel:getDefaultSeasonId()
	return HistoryUtils.getDefaultSeasonId(self:getCards())
end

return GrabEggsPastSeasonsModel
