-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasonsReview\\GrabEggsPastSeasonsReviewModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local HistoryData = require("Utils.RobEggSeasonHistoryData")
local HistoryUtils = require("Guis.Utils.GrabEggsSeasonHistoryUtils")
local GrabEggsPastSeasonsReviewModel = Class.LightClass("GrabEggsPastSeasonsReviewModel", UIModel)

function GrabEggsPastSeasonsReviewModel:setOpenInfo(info)
	info = info or {}
	self.ownerUid = info.ownerUid
	self.ownerArea = info.ownerArea

	if self.ownerArea == nil then
		self.ownerArea = pg.me and pg.me.serverArea
	end

	self.seasonId = info.season and info.season.seasonId
end

function GrabEggsPastSeasonsReviewModel:getSeasonCard()
	local snapshot = HistoryData.getSnapshot()
	local player = pg.me

	if not player or self.ownerUid ~= player.uid or self.ownerArea ~= player.serverArea or snapshot.ownerUid ~= self.ownerUid or snapshot.ownerArea ~= self.ownerArea then
		return
	end

	for _, card in ipairs(HistoryUtils.getSeasonCards(snapshot)) do
		if card.seasonId == self.seasonId and not card.isCurrent then
			return card
		end
	end
end

function GrabEggsPastSeasonsReviewModel:getSummary(season)
	return HistoryUtils.getSummary(season and season.record)
end

function GrabEggsPastSeasonsReviewModel:getPetCards(season)
	return HistoryUtils.getPetCards(season and season.record)
end

return GrabEggsPastSeasonsReviewModel
