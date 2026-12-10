-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\ClientHomeSeasonStationPumpkinNpc.lua

local Class = require("Core.Framework.Class")
local ClientOwnClientNpc = require("Entities.ClientOwnClientNpc")
local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")
local ClientUtils = require("Utils.ClientUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local InteractionConst = require("Common.Const.InteractionConst")
local InteractData = require("Data.interact_data")
local ClientHomeSeasonStationPumpkinNpc = Class.Class("ClientHomeSeasonStationPumpkinNpc", ClientOwnClientNpc)

function ClientHomeSeasonStationPumpkinNpc:init(dict)
	self.seasonId = dict.seasonId
	self.stationId = dict.stationId
	self.initPosition = dict.position
	self.initRotation = dict.rotation

	return ClientHomeSeasonStationPumpkinNpc.super.init(self, dict)
end

function ClientHomeSeasonStationPumpkinNpc:initializeComponents()
	self:setPosition(self.initPosition)
	self:setRotation(self.initRotation)
	ClientHomeSeasonStationPumpkinNpc.super.initializeComponents(self)
end

function ClientHomeSeasonStationPumpkinNpc:initInteraction()
	local interactId = InteractionConst.INTERACT_HOME_SEASON_STATION_PUMPKIN_ID
	local interactConfig = InteractData[interactId]

	self.interactionListData = {
		{
			globalId = self:getGlobalId(),
			actionPrototypeId = interactId,
			interactionType = InteractionConst.INTERACTION_TYPE_ENT_FUNC,
			interactiveDist = interactConfig.interactiveDist,
			interactiveIconDist = interactConfig.interactiveIconDist,
			canInteractiveFunc = function()
				return self:canInteract()
			end,
			interactFunc = function()
				self:npcFuncInteract(InteractionConst.DEFAULT_INTERACTION_CUSTOM_ID, 1)
			end
		}
	}

	function self.npcInteractFunc()
		self:openConsecratePage()
	end

	self:postComponentMethod("EVENT_InitInteractionList")
	self:refreshInteractTrigger()
end

function ClientHomeSeasonStationPumpkinNpc:getInteractionListData()
	return self.interactionListData
end

function ClientHomeSeasonStationPumpkinNpc:getInteractName(interactUnits)
	return interactUnits[1]:getActionName()
end

function ClientHomeSeasonStationPumpkinNpc:canInteract()
	local player = pg.me
	local space = self.space
	local seasonId = self.seasonId or 0
	local stationId = self.stationId or 0

	if not player or not space or not space:isHomeCamp() or seasonId == 0 or stationId == 0 or space.staticId ~= stationId or player.curCampStaticId ~= stationId or player.homeSeasonId ~= seasonId or not HomeSeasonUtils.isSeasonAvailable(player) then
		return false
	end

	if not HomeSeasonUtils.isHomeSeasonStationBuildStage(seasonId, player.homeSeasonStageId) then
		return false
	end

	local constructionState = space.homeSeasonConstructionState

	return constructionState and constructionState.seasonId == seasonId
end

function ClientHomeSeasonStationPumpkinNpc:openConsecratePage()
	if not self:canInteract() then
		return
	end

	pg.global.ui:open(UIConst.UI_ID_HOME_SEASON_STATION_CONSECRATE, {
		seasonId = self.seasonId,
		stationId = self.stationId
	})
end

function ClientHomeSeasonStationPumpkinNpc:getTopLogoFollowStrategy()
	return ClientUtils.getEntityTopLogoFollowStrategy(self)
end

function ClientHomeSeasonStationPumpkinNpc:getTopLogoHeight(strategy, entry)
	return ClientUtils.getEntityTopLogoHeight(self, strategy, entry)
end

return ClientHomeSeasonStationPumpkinNpc
