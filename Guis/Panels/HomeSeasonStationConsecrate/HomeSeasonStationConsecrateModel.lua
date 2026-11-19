-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonStationConsecrate\\HomeSeasonStationConsecrateModel.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ItemData = require("Data.item_data")
local HomeSeasonConstructionSubmitData = require("Data.home_season_construction_submit_data")
local HomeSeasonStationConsecrateModel = Class.LightClass("HomeSeasonStationConsecrateModel", UIModel)

HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE = "available"
HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF = "claimedSelf"
HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_OTHER = "claimedOther"
HomeSeasonStationConsecrateModel.ORDER_STATE_COMPLETED = "completed"

function HomeSeasonStationConsecrateModel:clearData()
	self.constructionState = EMPTY_TABLE
	self.hasData = false
	self.campSubmitBlocked = false
end

function HomeSeasonStationConsecrateModel:setInfo(info)
	local player = pg.me
	local space = pg.space

	self.seasonId = info.seasonId or player.homeSeasonId
	self.stationId = info.stationId or player.curCampStaticId
	self.constructionState = space and space.homeSeasonConstructionState

	if not self.constructionState or self.constructionState.seasonId ~= self.seasonId or not space or space.staticId ~= self.stationId then
		self:clearData()

		return
	end

	self.hasData = true
	self.campSubmitBlocked = pg.me:isHomeSeasonCampSubmitBlocked()
end

function HomeSeasonStationConsecrateModel:getOrders()
	if not self.hasData then
		return EMPTY_TABLE
	end

	local result = {}

	for index, order in ipairs(self.constructionState.orders) do
		local orderConfig = HomeSeasonConstructionSubmitData[order.configId]
		local itemConfig = ItemData[order.itemId]
		local claimedByUid = order.claimedByUid or ""
		local state

		if order.submitted then
			state = HomeSeasonStationConsecrateModel.ORDER_STATE_COMPLETED
		elseif claimedByUid == "" then
			state = HomeSeasonStationConsecrateModel.ORDER_STATE_AVAILABLE
		elseif tostring(claimedByUid) == tostring(pg.me.uid) then
			state = HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_SELF
		else
			state = HomeSeasonStationConsecrateModel.ORDER_STATE_CLAIMED_OTHER
		end

		result[#result + 1] = {
			index = index,
			orderId = order.orderId,
			version = self.constructionState.version,
			quality = orderConfig.quality,
			itemId = order.itemId,
			icon = itemConfig.icon,
			needCount = order.itemNum,
			contribution = order.constructionValue,
			state = state,
			playerUid = claimedByUid ~= "" and claimedByUid or nil
		}
	end

	return result
end

return HomeSeasonStationConsecrateModel
