-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\HomeCampComponent\\ClientHomeCampSeasonComponent.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local MessageName = require("Const.MessageName")
local ClientUtils = require("Utils.ClientUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local Utils = require("Common.Utils.Utils")
local VirtualEntUtils = require("Common.Utils.VirtualEntUtils")
local HomeCampData = require("Data.home_camp_data")
local ClientHomeCampSeasonComponent = Class.Component("ClientHomeCampSeasonComponent")

function ClientHomeCampSeasonComponent:start()
	self:refreshHomeSeasonStationScene()
end

function ClientHomeCampSeasonComponent:destroy()
	self:destroyHomeSeasonStationPumpkinNpc()
	self:setHomeSeasonStationBuildingVisible(true)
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

function ClientHomeCampSeasonComponent:destroyHomeSeasonStationPumpkinNpc()
	if self.homeSeasonStationPumpkinNpc then
		ClientUtils.safeDestroy(self.homeSeasonStationPumpkinNpc)

		self.homeSeasonStationPumpkinNpc = nil
	end
end

function ClientHomeCampSeasonComponent:getHomeSeasonStationPumpkinTransform(campConfig)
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

function ClientHomeCampSeasonComponent:refreshHomeSeasonStationScene()
	local player = pg.me
	local state = self.homeSeasonConstructionState
	local seasonId = player and player.homeSeasonId or 0
	local stageId = player and player.homeSeasonStageId or 0
	local stateSeasonId = state and tonumber(state.seasonId) or 0
	local constructionState = stateSeasonId == seasonId and state or nil
	local config = HomeSeasonUtils.isHomeSeasonStationBuildStage(seasonId, stageId) and (player.homeSeasonUnlockTs or 0) > 0 and (stateSeasonId == 0 or stateSeasonId == seasonId) and HomeSeasonUtils.getHomeSeasonConstructionStage(constructionState, stageId) or nil
	local npcTemplateId = config and config.centerNpcId
	local campConfig = HomeCampData[self.staticId]
	local position, rotation

	if npcTemplateId and npcTemplateId > 0 and campConfig then
		position, rotation = self:getHomeSeasonStationPumpkinTransform(campConfig)
	end

	if not position or not rotation then
		self:destroyHomeSeasonStationPumpkinNpc()
		self:setHomeSeasonStationBuildingVisible(true)

		return
	end

	if self.homeSeasonStationPumpkinNpc and not self.homeSeasonStationPumpkinNpc.destroyed and self.homeSeasonStationPumpkinNpc.templateId == npcTemplateId and self.homeSeasonStationPumpkinNpc.seasonId == seasonId and self.homeSeasonStationPumpkinNpc.stationId == self.staticId then
		self.homeSeasonStationPumpkinNpc:refreshInteractTrigger()
		self:setHomeSeasonStationBuildingVisible(false)

		return
	end

	self:destroyHomeSeasonStationPumpkinNpc()

	self.homeSeasonStationPumpkinNpc = ClientUtils.createClientEntity("ClientHomeSeasonStationPumpkinNpc", VirtualEntUtils.getNewVirtualEntityId(), {
		templateId = npcTemplateId,
		position = position,
		rotation = rotation,
		seasonId = seasonId,
		stationId = self.staticId
	})

	if not self.homeSeasonStationPumpkinNpc then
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

return ClientHomeCampSeasonComponent
