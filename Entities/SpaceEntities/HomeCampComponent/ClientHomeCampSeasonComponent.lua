-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\HomeCampComponent\\ClientHomeCampSeasonComponent.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local MessageName = require("Const.MessageName")
local ClientUtils = require("Utils.ClientUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local Utils = require("Common.Utils.Utils")
local VirtualEntUtils = require("Common.Utils.VirtualEntUtils")
local HomeCampData = require("Data.home_camp_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonPumpkinPosData = require("Data.home_season_pumpkin_pos_data")
local DECORATION_MODULE_ID = Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_DECORATION
local ClientHomeCampSeasonComponent = Class.Component("ClientHomeCampSeasonComponent")

function ClientHomeCampSeasonComponent:start()
	self:refreshHomeSeasonStationScene()
end

function ClientHomeCampSeasonComponent:destroy()
	self:destroyHomeSeasonStationNpc()
	self:setHomeSeasonStationBuildingVisible(true)
end

function ClientHomeCampSeasonComponent:refreshHomeSeasonGiftNames()
	for staticId in pairs(HomeSeasonPumpkinPosData) do
		local npc = self:getEntityByStaticId(staticId)

		if npc and npc.giftConfig then
			npc:refreshCampGiftName()
		end
	end
end

function ClientHomeCampSeasonComponent:setHomeSeasonStationBuildingVisible(visible)
	local campConfig = HomeCampData[self.staticId]
	local jungleGymSpawnerId = campConfig and campConfig.jungleGymNpcid

	if not jungleGymSpawnerId then
		return
	end

	local spawnerData = SceneUtils.getSceneSpawnerData(self.sceneId, self.id)
	local spawnerConfig = spawnerData and spawnerData[jungleGymSpawnerId]

	if not spawnerConfig then
		return
	end

	for _, group in ipairs(spawnerConfig.spawnGroups or {}) do
		for _, staticId in ipairs(group.spawnIds or {}) do
			self:setClientEntVisible(staticId, visible, visible)
		end
	end
end

function ClientHomeCampSeasonComponent:destroyHomeSeasonStationNpc()
	if self.homeSeasonStationNpc then
		ClientUtils.safeDestroy(self.homeSeasonStationNpc)

		self.homeSeasonStationNpc = nil
	end
end

function ClientHomeCampSeasonComponent:getHomeSeasonStationCenterTransform(campConfig)
	local centerCoordinate = campConfig and campConfig.centerCoordinate

	if Utils.isTable(centerCoordinate) then
		local positionData = centerCoordinate.position or centerCoordinate.Position
		local rotationData = centerCoordinate.rotation or centerCoordinate.Rotation

		if Utils.isTable(positionData) and #positionData >= 3 and Utils.isTable(rotationData) and #rotationData >= 3 then
			return Vector3.New(positionData[1], positionData[2], positionData[3]), Quaternion.Euler(rotationData[1], rotationData[2], rotationData[3])
		end
	end

	if campConfig and campConfig.pumpkinPosition then
		return SceneUtils.getCommonBasicsPosition(self.sceneId, campConfig.pumpkinPosition, self.id)
	end
end

function ClientHomeCampSeasonComponent:getStationPumpkinNpcData(seasonId, stageId)
	if not HomeSeasonUtils.isHomeSeasonStationBuildStage(seasonId, stageId) then
		return
	end

	local state = self.homeSeasonConstructionState
	local stateSeasonId = state and tonumber(state.seasonId) or 0

	if stateSeasonId ~= 0 and stateSeasonId ~= seasonId then
		return
	end

	local constructionState = stateSeasonId == seasonId and state or nil
	local config = HomeSeasonUtils.getHomeSeasonConstructionStage(constructionState, stageId)

	if config then
		return "ClientHomeSeasonStationPumpkinNpc", {
			templateId = config.centerNpcId
		}
	end
end

function ClientHomeCampSeasonComponent:getStationChristmasTreeNpcData(seasonId)
	if not HomeSeasonUtils.isModuleOpen(seasonId, DECORATION_MODULE_ID) then
		return
	end

	local buildingId = self.homeSeasonVoteResultMap[Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_VOTE]

	if not buildingId then
		return
	end

	return "ClientHomeSeasonStationChristmasTreeNpc", {
		templateId = HomeSeasonConfigData.homeSeasonChristmasTreeNpcTemplateId,
		buildingId = buildingId,
		slots = self.seasonBuildingDecorationMap[buildingId]
	}
end

function ClientHomeCampSeasonComponent:refreshHomeSeasonStationScene()
	local player = pg.me
	local npcClass, npcData

	if player and player.homeSeasonUnlockTs > 0 then
		local seasonId = player.homeSeasonId

		if seasonId == 2 then
			npcClass, npcData = self:getStationPumpkinNpcData(seasonId, player.homeSeasonStageId)
		elseif seasonId == 3 then
			npcClass, npcData = self:getStationChristmasTreeNpcData(seasonId)
		end
	end

	local npcTemplateId = npcData and npcData.templateId
	local campConfig = HomeCampData[self.staticId]
	local position, rotation

	if npcTemplateId and npcTemplateId > 0 and campConfig then
		position, rotation = self:getHomeSeasonStationCenterTransform(campConfig)
	end

	if not position or not rotation then
		self:destroyHomeSeasonStationNpc()
		self:setHomeSeasonStationBuildingVisible(true)

		return
	end

	if self.homeSeasonStationNpc and not self.homeSeasonStationNpc.destroyed and self.homeSeasonStationNpc.templateId == npcTemplateId and self.homeSeasonStationNpc.buildingId == npcData.buildingId and self.homeSeasonStationNpc.seasonId == player.homeSeasonId and self.homeSeasonStationNpc.stationId == self.staticId then
		self.homeSeasonStationNpc:refreshInteractTrigger()
		self:setHomeSeasonStationBuildingVisible(false)

		return
	end

	self:destroyHomeSeasonStationNpc()

	npcData.position = position
	npcData.rotation = rotation
	npcData.seasonId = player.homeSeasonId
	npcData.stationId = self.staticId
	self.homeSeasonStationNpc = ClientUtils.createClientEntity(npcClass, VirtualEntUtils.getNewVirtualEntityId(), npcData)

	if not self.homeSeasonStationNpc then
		self:setHomeSeasonStationBuildingVisible(true)

		return
	end

	self:setHomeSeasonStationBuildingVisible(false)
end

function ClientHomeCampSeasonComponent:on_homeSeasonConstructionState_changed(ov, nv)
	self:refreshHomeSeasonStationScene()

	local payload = {
		oldV = ov,
		newV = nv
	}

	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_BUILD_CHANGED, payload)
	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_TASK_CHANGED, payload)
end

function ClientHomeCampSeasonComponent:on_homeSeasonMemberConstructionMap_changed(ov, nv)
	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_BUILD_CHANGED, {
		oldV = ov,
		newV = nv
	})
end

function ClientHomeCampSeasonComponent:onSeasonBuildingDecorationsChanged()
	local npc = self.homeSeasonStationNpc

	if npc and not npc.destroyed and npc.buildingId and npc.refreshDecorations then
		npc:refreshDecorations(self.seasonBuildingDecorationMap[npc.buildingId])
	end

	facade:sendMsgToUI(MessageName.HOME_SEASON_BUILDING_DECORATIONS_CHANGED)
end

return ClientHomeCampSeasonComponent
