-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\ClientHomeSeasonStationChristmasTreeNpc.lua

local Class = require("Core.Framework.Class")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Const = require("Common.Const.Const")
local ClientOwnClientNpc = require("Entities.ClientOwnClientNpc")
local ClientModelEntity = require("Entities.ClientModelEntity")
local ClientModelUtils = require("Utils.ClientModelUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local HomeCampVoteData = require("Data.homecamp_vote_data")
local ClientHomeSeasonStationChristmasTreeNpc = Class.Class("ClientHomeSeasonStationChristmasTreeNpc", ClientOwnClientNpc)

function ClientHomeSeasonStationChristmasTreeNpc:init(dict)
	self.seasonId = dict.seasonId
	self.stationId = dict.stationId
	self.initPosition = dict.position
	self.initRotation = dict.rotation
	self.buildingId = dict.buildingId
	self.savedDecorations = HomeSeasonUtils.readChristmasTreeDecorations(dict.slots)

	return ClientHomeSeasonStationChristmasTreeNpc.super.init(self, dict)
end

function ClientHomeSeasonStationChristmasTreeNpc:initializeComponents()
	self:setPosition(self.initPosition)
	self:setRotation(self.initRotation)
	ClientHomeSeasonStationChristmasTreeNpc.super.initializeComponents(self)
end

function ClientHomeSeasonStationChristmasTreeNpc:refreshAppearance()
	if not self.eModel then
		return
	end

	ClientModelEntity.refreshAppearance(self)

	local modelView = self.eModel.modelModelView
	local config = self:getConfigData()
	local extra = ClientModelUtils.getModelExtraInfo(config, 0)

	extra.prefabResID = HomeCampVoteData[Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_VOTE][self.buildingId].treePrefabResId

	ClientModelUtils.applyModelAppearance(modelView.modelInfo, config, extra)
	HomeSeasonUtils.applyChristmasTreeDecorations(modelView, EMPTY_TABLE, self.savedDecorations)
	modelView:RefreshModels()
end

function ClientHomeSeasonStationChristmasTreeNpc:refreshDecorations(slots)
	local previous = self.savedDecorations

	self.savedDecorations = HomeSeasonUtils.readChristmasTreeDecorations(slots)

	if not self.eModel then
		return
	end

	local modelView = self.eModel.modelModelView

	if HomeSeasonUtils.applyChristmasTreeDecorations(modelView, previous, self.savedDecorations) then
		modelView:RefreshModels(-1, false)
	end
end

function ClientHomeSeasonStationChristmasTreeNpc:checkNpcCanInteract()
	return self.space and self.space:isSelfHomeCamp(pg.me)
end

function ClientHomeSeasonStationChristmasTreeNpc:getInteractName(interactUnits)
	return interactUnits[1]:getText()
end

return ClientHomeSeasonStationChristmasTreeNpc
