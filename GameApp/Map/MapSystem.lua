-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Map\\MapSystem.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local SceneData = require("Data.scene_data")
local SceneSeamlessData = require("Data.scene_seamless_data")
local MapAreaConfigData = require("Data.map_area_config_data")
local MapLevelConfigData = require("Data.map_level_config_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Const = require("Common.Const.Const")
local Lume = require("Core.Common.lume")
local MapUtils = require("Guis.Utils.MapUtils")
local SceneUtils = require("Common.Utils.SceneUtils")
local AiConst = require("Common.Const.AiConst")
local EventConst = require("Common.Const.EventConst")
local QuestConst = require("Common.Const.QuestConst")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local NavMeshServiceUtils = require("Common.Utils.NavMeshServiceUtils")
local LuaCSharpArr = require("Utils.LuaCSharpArr")
local ClientRepo = require("Core.Client.ClientRepo")
local MapBlockConfigData = require("Data.map_block_config_data")
local SystemBase = require("GameApp.Core.SystemBase")
local DefaultMapMarkData = require("Data.default_map_mark_data")
local ClientConst = require("Const.ClientConst")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local MapSmallAreaIdToIndex = require("Data.map_small_area_id_to_index")
local MapFiltrateConfigData = require("Data.map_filtrate_config_data")
local RedDotConst = require("Const.RedDotConst")
local CommonSwitch = require("Common.CommonSwitch")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("MapSystem")
local SceneValidMapData = require("Data.scene_valid_map_data")
local AreaNavTransitData = require("Data.area_nav_transit_data")
local TriggerConst = require("Common.Const.TriggerConst")
local HomeCampCarData = require("Data.home_camp_car_data")
local HomeCampData = require("Data.home_camp_data")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local NoticeDef = require("Common.NoticeDef")
local HomelandConfigData = require("Data.homeland_config_data")
local ClientUtils = require("Utils.ClientUtils")
local MarkUnlockerComponent = require("GameApp.Map.Component.MarkUnlockerComponent")
local MapHelper = require("GameApp.Map.MapHelper")
local TriggerUtils = require("Common.Utils.TriggerUtils")
local MapMarkStatusMap = require("CustomTypes.MapMarkStatusMap")
local ItemSourceData = require("Data.item_source_data")
local Time = require("Core.Common.Time")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local mapFogManager = CS.FunPlus.WorldX.GameApp.UIMap.MapFogManager
local csSDKManager = CS.FunPlus.WorldX.SDK.SDKManager
local MapSystem = Class.LightClass("MapSystem", SystemBase)
local _mapMarkBindMessageInfo = {}
local _mapMarkUnbindMessageInfo = {}

MapSystem.FUNCTION_TYPE = {
	MISTY_AREA = 1
}
MapSystem.TRANSMIT_SEARCH_DISTANCE = 500
MapSystem.DIRECT_NAV_DISTANCE = 30
MapSystem.TRACK_ARRIVE_DISTANCE = 6
MapSystem.TRACK_ARRIVE_SQR_DISTANCE = MapSystem.TRACK_ARRIVE_DISTANCE * MapSystem.TRACK_ARRIVE_DISTANCE

function MapSystem:onCtor()
	SystemBase.onCtor(self)

	function self.specialStateUpdateListener(staticId)
		self:onSpecialStateUpdate(staticId)
	end

	pg.global.eventEmitter:addEventListener(EventConst.NPC_SPECIAL_STATE_UPDATE, self.specialStateUpdateListener)

	function self.operationTaskMarksDirtyListener(info)
		self:onOperationTaskMarksDirty(info)
	end

	pg.global.eventEmitter:addEventListener(EventConst.ON_EVENT_TASK_MAP_MARK_DIRTY, self.operationTaskMarksDirtyListener)
end

function MapSystem:EVENT_PostReload()
	MapMarkStatusMap.clearAllStatusCache()
end

function MapSystem:onInit()
	SystemBase.onInit(self)
	self:onClear()

	self.tempFogData = LuaCSharpArr.New(0, 0)
end

local _validSceneMap = {}
local _specialMarkMap = {
	[Const.MAP_MARK_ALLY] = true,
	[Const.MAP_MARK_ENEMY] = true,
	[Const.MAP_MARK_QUEST] = true,
	[Const.MAP_MARK_CUSTOM] = true,
	[Const.MAP_MARK_SHARE] = true,
	[Const.MAP_MARK_ZONE] = true,
	[Const.MAP_MARK_TRACE] = true,
	[Const.MAP_MARK_CLUE] = true,
	[Const.MAP_MARK_GOLD_MONSTER] = true
}

function MapSystem:onClear()
	self.operationTaskMarkStatusById = {}

	MapHelper.clearSceneDataCache()
	SceneUtils.clearCache()

	self.fogGeneratorRegistry = {}
	self.miniMapComponentMapReloadedFlag = nil
	self.cacheAllSceneMarkPointData = {}
	self.sceneMarkPointData = {}
	self.sceneMarkPointConfigCountData = {}
	self.sceneMarkPointChunkData = {}
	self.curBlockId = 0

	if pg.me then
		pg.me.curBlockId = 0
	end

	self.curPriorityBlockId = nil
	self.sceneId = nil
	self.mainSceneId = nil
	self.cacheSceneId = -1
	self.cacheSpaceId = -1
	self.cacheInLeaderWorld = nil
	self.blockInfo = {}
	self.curFunctionType = nil
	self.curFunctionTypeBlockInfo = {}
	self.tempMarkPointData = {}
	self.extraSharedInfoByMarkId = {}
	self.trackMarksRecord = {}
	self.trackMarksSceneIndex = {}
	self.trackSelectStart = nil
	self.trackMarkRecipe = {}
	self.trackStartMarks = {}
	self.trackPathStartByOwner = {}
	self._trackFilterDirty = nil

	if self._trackFilterDirtyTimer then
		self:killTimer(self._trackFilterDirtyTimer)

		self._trackFilterDirtyTimer = nil
	end

	self.curTraceMark = {}
	self.entityStaticIdInitRecord = {}
	self.puppetStaticIdInitRecord = {}
	self.markFilterPreferences = nil
	self.mapHudOnceTable = {}
	self.sceneMarkQuestPointData = {}
	self.sceneMarkQuestOverlapPoint = {}
	self._questAssocSpawner2Mark = nil
	self._questAssocSpawner2MarkDirty = true
	self.sceneMarkPointDataOverlap = {}
	self.bindMap = {}
	self.dynamicTempMarkIds = {}
	self.desiredCleanSmallArea = {}
	self.desiredWarningSmallArea = {}
	self.mapNodeDisplayStatus = {}

	for sceneId, _ in pairs(SceneValidMapData) do
		_validSceneMap[sceneId] = true
	end

	self.teamMarkPointData = {}
	self.teamFixedMarkTrackMap = {}
	self.sceneBlocks = {}
	self.whiteListTempMarkIds = {}

	if self.markUnlocker then
		self.markUnlocker:destroy()

		self.markUnlocker = nil
	end
end

function MapSystem:onDestroy()
	if self.markUnlocker then
		self.markUnlocker:destroy()

		self.markUnlocker = nil
	end

	pg.global.eventEmitter:removeEventListener(EventConst.NPC_SPECIAL_STATE_UPDATE, self.specialStateUpdateListener)

	self.specialStateUpdateListener = nil

	pg.global.eventEmitter:removeEventListener(EventConst.ON_EVENT_TASK_MAP_MARK_DIRTY, self.operationTaskMarksDirtyListener)

	if self.homelandTimer then
		self:killTimer(self.homelandTimer)

		self.homelandTimer = nil
	end

	if self.homeCampTimer then
		self:killTimer(self.homeCampTimer)

		self.homeCampTimer = nil
	end

	if self.homeCarTimer then
		self:killTimer(self.homeCarTimer)

		self.homeCarTimer = nil
	end

	if self.clueSeekArriveTimer then
		self:killTimer(self.clueSeekArriveTimer)

		self.clueSeekArriveTimer = nil
	end

	self:clearPendingHomeCampTrace()
	MapHelper.clearSceneDataCache()
end

function MapSystem:clearPendingHomeCampTrace()
	self.pendingHomeCampTrace = nil
	self.traceCampInfo = nil
	self.curTraceCampCarId = nil
end

function MapSystem:_isInSelfHomeCamp()
	local player = pg.me
	local space = pg.space

	if not player or not space or not space.isHomeCamp or not space:isHomeCamp() then
		return false
	end

	if space.isSelfHomeCamp and space:isSelfHomeCamp(player) then
		return true
	end

	local selfCampKey = Utils.getSelfHomeCampKey(player)

	if not selfCampKey or selfCampKey == "" then
		return false
	end

	if space.spaceKey and space.spaceKey == selfCampKey then
		return true
	end

	local playerSpace = player.space

	return playerSpace ~= nil and playerSpace.spaceKey == selfCampKey
end

function MapSystem:_isHomeCampPumpkinSeasonReady()
	return HomeSeasonUtils.isSeasonAvailable(pg.me)
end

function MapSystem:_setupHomeCampTraceInfo(posType, markIcon, data, cb)
	self.traceCampInfo = {
		posType = posType,
		markIcon = markIcon,
		buttonTxt = data.buttonTxt,
		showTrace = data.showTrace,
		cb = cb
	}
	self.curTraceCampCarId = nil
end

function MapSystem:onSceneLoaded(sceneId, sceneName)
	self:ClearFriendTrack(sceneId)
	self:clearClueTrackMarksInOtherPlayerSpace()
	self:setSceneId(sceneId)

	if pg.space.spaceType == Const.SPACE_TYPE_ROBEGG_UNDERGROUND then
		self:onPlayerPositionReset()
	end

	pg.game.leylineTree:refreshRings()

	if pg.space:isHomeland() then
		self:dealWithHomelandSceneLoaded()
	end

	if self.pendingHomeCampTrace then
		local arrivedCamp = pg.space and pg.space.isHomeCamp and pg.space:isHomeCamp()

		if arrivedCamp then
			local posType = self.traceCampInfo and self.traceCampInfo.posType

			if posType == 5 and not self:_isHomeCampPumpkinSeasonReady() then
				self:clearPendingHomeCampTrace()
			elseif self:updateHomeCampMark(nil, true) then
				self.pendingHomeCampTrace = nil
			end
		else
			self:clearPendingHomeCampTrace()
		end
	end

	self:dealWithClueSeekTeleportTrace()

	if self.markUnlocker then
		self.markUnlocker:destroy()
	end

	self.markUnlocker = MarkUnlockerComponent.new()

	if self.curPriorityBlockId then
		pg.me:serverMsg("RPC_CS_SyncMapBlockId", pg.me.space.sceneId, self.curPriorityBlockId)
	end
end

function MapSystem:setSceneId(sceneId)
	if self.sceneId ~= sceneId then
		self.curBlockId = 0

		if pg.me then
			pg.me.curBlockId = 0
		end

		self.curPriorityBlockId = 0

		clientLevelUtils.notifyEcsWeather()
	end

	self.tempMarkPointData = {}
	self.dynamicTempMarkIds = {}

	for k, _ in ipairs(self.tempFogData) do
		self.tempFogData[k] = nil
	end

	self.chunkGroup = nil
	self.sceneId = sceneId
	self.mainSceneId = SceneUtils.getMainSceneId(sceneId)

	TriggerUtils.ClientOnSceneLoad(sceneId)
	self:_cacheBlockInfo(sceneId)
end

function MapSystem:ClearFriendTrack(sceneId)
	local player = pg.me

	if not player then
		return
	end

	local newInLeaderWorld = player.inLeaderWorld or false

	if self.cacheInLeaderWorld ~= newInLeaderWorld then
		self.cacheInLeaderWorld = newInLeaderWorld

		local mapMarkStatusMap = player:getSpaceOwnerMapMarkStatusMap() or player.mapMarkStatusMap

		if mapMarkStatusMap then
			local markIdList = {}

			for markId, markInfo in pairs(self.trackMarksRecord) do
				local status = mapMarkStatusMap:getStatus(sceneId, markInfo.markType, markId)

				if status >= Const.MAP_MARK_STATUS_LOCKED then
					markIdList[#markIdList + 1] = markId
				end
			end

			for i = 1, #markIdList do
				self:unStoreTrackMarks(markIdList[i])
			end
		end
	end
end

function MapSystem:onSceneUnloaded(sceneId, sceneName)
	self.entityStaticIdInitRecord = {}
	self.puppetStaticIdInitRecord = {}
	self.sceneId = nil
	self.mainSceneId = nil
end

function MapSystem:GetMiniMapUI()
	if pg.global.ui:checkUIOpen(UIConst.UI_DEATH_SPECTATE) then
		local spectateCtrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_DEATH_SPECTATE)
		local miniMap = spectateCtrl and spectateCtrl.minMapComponent and spectateCtrl.minMapComponent.miniMapComponent

		if miniMap then
			return miniMap
		end
	end

	local hudV2 = pg.global.ui.hudV2

	return hudV2 and hudV2.LU and hudV2.LU.minimapV2
end

function MapSystem:refreshAllyMarks()
	local minimap = self:GetMiniMapUI()

	if minimap and minimap.loadMovingTargetMark then
		minimap:loadMovingTargetMark()
	end
end

function MapSystem:getMessageBindMap()
	return {
		[MessageName.QUEST_ON_STATE_CHANGE] = "onQuestStateChanged",
		[MessageName.ON_PLAYER_POSITION_RESET] = "onPlayerPositionReset",
		[MessageName.DRAW_NAV_EFF_LINE] = "onDrawNavEffLine",
		[MessageName.QUEST_ON_CLUE_STATE_CHANGE] = "onClueQuestStateChanged"
	}
end

function MapSystem:onTick()
	self:flushTrackFilterDirty()

	if not self:checkValidScene(self.mainSceneId) then
		return
	end

	local curBlockId, curPriorityBlockId = self:queryCurBlockAreaId()

	if curBlockId and self.curBlockId ~= curBlockId then
		self:setCurBlockId(curBlockId)
		pg.me:tryClientTriggerAll(TriggerConst.TRIGGER_IN_TIME_WEATHER_BLOCK)
	end

	if curPriorityBlockId and self.curPriorityBlockId ~= curPriorityBlockId then
		self:setCurPriorityBlockId(curPriorityBlockId)
	end
end

function MapSystem:convertPos(x, yOrz, sceneId, toMap)
	sceneId = self:convertSceneId(sceneId)

	return MapHelper.convertPos(x, yOrz, sceneId, toMap)
end

function MapSystem:_cacheBlockInfo(inputSceneId)
	local mainSceneId = self:convertSceneId(inputSceneId)
	local spaceId = pg.space and pg.space.id

	if self.cacheSceneId == mainSceneId and self.cacheSpaceId == spaceId then
		return
	end

	self.cacheSceneId = mainSceneId
	self.cacheSpaceId = spaceId

	local sceneMarkPointData = MapHelper.combineAllSeamlessSceneData(mainSceneId, spaceId)

	self.sceneMarkPointData = sceneMarkPointData
	self.sceneMarkPointChunkData = self:generateChunkSceneMarkPointData(sceneMarkPointData)
	self.blockInfo = MapHelper.GetMainSceneBlockInfo(mainSceneId, spaceId)
end

function MapSystem:calculateMarkNumsByConfigId(sceneId, sceneMarkPointData, tempMarkPointData, mapMarkStatusMap)
	if not mapMarkStatusMap then
		return
	end

	local configs = {}
	local unlocked = {}

	self.sceneMarkPointConfigCountData[sceneId] = configs

	for markId, markTable in pairs(sceneMarkPointData) do
		if not configs[markTable.markConfigId] then
			configs[markTable.markConfigId] = {
				total = 0,
				active = 0
			}
		end

		configs[markTable.markConfigId].total = configs[markTable.markConfigId].total + 1

		local markStatusOverride = Const.MAP_MARK_OPERATION_TASK_CONFIG_IDS[markTable.markConfigId] and self:getOperationTaskMarkStatus(markId, markTable.markConfigId)
		local markStatus = markStatusOverride or mapMarkStatusMap:getStatus(sceneId, markTable.markType, markId)

		if markStatus >= Const.MAP_MARK_STATUS_UNLOCKED then
			unlocked[markId] = true
			configs[markTable.markConfigId].active = configs[markTable.markConfigId].active + 1
		end
	end

	for _, markTable in pairs(tempMarkPointData) do
		if not configs[markTable.markConfigId] then
			configs[markTable.markConfigId] = {
				total = 0
			}
		end

		configs[markTable.markConfigId].total = configs[markTable.markConfigId].total + 1
	end

	return unlocked
end

function MapSystem:manualCalculateTempMarkNums(sceneId, markConfigId, isAdd)
	sceneId = MapHelper.getRootScene(sceneId)

	local configs = self.sceneMarkPointConfigCountData[sceneId]

	if not configs then
		return
	end

	if isAdd then
		if not configs[markConfigId] then
			configs[markConfigId] = {
				total = 0
			}
		end

		configs[markConfigId].total = configs[markConfigId].total + 1
	else
		local config = configs[markConfigId]

		if config and config.total > 0 then
			config.total = config.total - 1

			if config.total <= 0 then
				configs[markConfigId] = nil
			end
		end
	end
end

function MapSystem:getBlockInfo(inputSceneId)
	if inputSceneId ~= self.cacheSceneId then
		self:_cacheBlockInfo(inputSceneId)
	end

	return self.blockInfo
end

local _empty = {}

function MapSystem:getBlockIds(inputSceneId)
	local mainSceneId = self:convertSceneId(inputSceneId)

	return MapHelper.GetMainSceneBlockIdList(mainSceneId)
end

function MapSystem:getCurBlockAreaId()
	return self.curBlockId, self.curPriorityBlockId
end

function MapSystem:queryCurBlockAreaId()
	if not pg.me or not pg.me.space then
		return
	end

	if not self:checkValidScene(self.mainSceneId) then
		return
	end

	local pos = pg.me:getPosition()

	if not pos or not pos.x or not pos.z then
		return
	end

	local blockList = MapHelper.GetMainSceneBlockList(self.mainSceneId)

	return MapHelper.queryMinPriorityBlock(self.mainSceneId, pos, blockList)
end

function MapSystem:getCurBlockAreaIds(blockList)
	table.clear(blockList)

	if not pg.me or not pg.me.space then
		return
	end

	if not self:checkValidScene(self.mainSceneId) then
		return
	end

	if not pg.me:getPosition() then
		return
	end

	return self:inWhichBlocks(self.mainSceneId, false, pg.me:getPosition(), blockList)
end

function MapSystem:getBlockQuerySceneId(sceneId, mainSceneId)
	local sceneData = SceneData[sceneId]

	if sceneData and sceneData.type == Const.SPACE_TYPE_HOMECAMP then
		return mainSceneId
	end

	return sceneId
end

function MapSystem:inWhichBlock(inputSceneId, isMapPosition, positionTable, muteOffset)
	local mainSceneId = self:convertSceneId(inputSceneId)
	local blockList = MapHelper.GetMainSceneBlockList(mainSceneId)
	local querySceneId = self:getBlockQuerySceneId(inputSceneId, mainSceneId)

	return MapHelper.inWhichBlock(querySceneId, isMapPosition, positionTable, blockList, muteOffset)
end

function MapSystem:inWhichBlocks(inputSceneId, isMapPosition, positionTable, blockList)
	local mainSceneId = SceneUtils.getMainSceneId(inputSceneId)
	local blocks = MapHelper.GetMainSceneBlockList(mainSceneId)
	local querySceneId = self:getBlockQuerySceneId(inputSceneId, mainSceneId)

	return MapHelper.inWhichBlocks(querySceneId, isMapPosition, positionTable, blockList, blocks)
end

function MapSystem:getMaxPriorityMainAreaId(blockList)
	if not pg.me or not pg.me.space then
		return
	end

	if not self:checkValidScene(self.mainSceneId) then
		return
	end

	local tempT = self:getBlockInfo(self.sceneId)

	return MapHelper.getMaxPriorityMainAreaId(blockList, tempT, MapSmallAreaIdToIndex)
end

function MapSystem:findHighestNavMeshPoint(sceneId, x, z, callback)
	local tempPoint = Vector3(x, 0, z)
	local started = NavMeshServiceUtils.findHighestNavMeshPoint(sceneId, tempPoint, function(state, highestPoint)
		callback(state == AiConst.AUTO_PATH_REQ_STATE.Success and highestPoint or nil)
	end, true)

	if not started then
		callback(nil)
	end
end

function MapSystem:getDefaultMapPos(sceneId)
	return MapHelper.getDefaultMapPos(sceneId)
end

function MapSystem:getDefaultMapScaleRatio(sceneId)
	return MapHelper.getDefaultMapScaleRatio(sceneId)
end

function MapSystem:getSpawnerIdByMarkPointId(sceneId, markPointId)
	return MapHelper.getSpawnerIdByMarkPointId(sceneId, markPointId)
end

function MapSystem:getSandBoxIdBySpawnerId(sceneId, spawnerId)
	return MapHelper.getSandBoxIdBySpawnerId(sceneId, spawnerId)
end

function MapSystem:isPOIPopupBelongsToFightType(sceneId, markPointId)
	return MapHelper.isPOIPopupBelongsToFightType(sceneId, markPointId, self.puppetStaticIdInitRecord)
end

function MapSystem:getRewardTableByMarkPointId(sceneId, markPointId)
	return MapHelper.getRewardTableByMarkPointId(sceneId, markPointId)
end

function MapSystem:getLeylineTreePlentyInfo(sceneId, markPointId, createId)
	return MapHelper.getLeylineTreePlentyInfo(sceneId, markPointId, createId)
end

function MapSystem:calRadius(sceneId, radius)
	sceneId = self:convertSceneId(sceneId)

	return MapHelper.calRadius(sceneId, radius)
end

function MapSystem:addOrUpdateTempMark(sceneId, x, y, z, markId, markConfigId, extraParam, independentTable, forceUpdatemark, trackInfo)
	if not sceneId then
		return
	end

	local id = markId
	local defaultMapMarkSpecificData = DefaultMapMarkData[markConfigId]
	local pos = {
		x,
		y,
		z
	}

	if not x or not y or not z then
		pos = nil

		if LoggerManager.checkLogger(LoggerConst.DEBUG) then
			logger:debug("mapSystem empty pos detected!", markId)
		end
	end

	local t = {
		addQuestTagId = 0,
		yaw = 0,
		randomRange = 0,
		mapAreaId = 0,
		hideToplogoMark = false,
		circleRadius = 0,
		arriveType = 1,
		type = defaultMapMarkSpecificData.showType,
		UsableState = defaultMapMarkSpecificData.UsableState,
		ShoworNot = defaultMapMarkSpecificData.ShoworNot,
		isPortal = defaultMapMarkSpecificData.isPortal,
		typeName = defaultMapMarkSpecificData.typeName,
		icon = defaultMapMarkSpecificData.icon,
		infoPage = defaultMapMarkSpecificData.infoPage,
		infoAvatar = defaultMapMarkSpecificData.infoAvatar,
		infoTitleNot = defaultMapMarkSpecificData.infoTitleNot,
		infoImageNot = defaultMapMarkSpecificData.infoImageNot,
		infoTextNot = defaultMapMarkSpecificData.infoTextNot,
		infoTitle = defaultMapMarkSpecificData.infoTitle,
		infoImage = defaultMapMarkSpecificData.infoImage,
		infoText = defaultMapMarkSpecificData.infoText,
		POIIcon = defaultMapMarkSpecificData.POIIcon,
		POIMusic = defaultMapMarkSpecificData.POIMusic,
		POIOrNot = defaultMapMarkSpecificData.POIOrNot,
		POIShowType = defaultMapMarkSpecificData.POIShowType,
		POIDesc = defaultMapMarkSpecificData.POIDesc,
		POIPriority = defaultMapMarkSpecificData.POIPriority,
		initState = defaultMapMarkSpecificData.initState,
		openMapState = defaultMapMarkSpecificData.openMapState,
		activeState = defaultMapMarkSpecificData.activeState,
		activeDistance = defaultMapMarkSpecificData.activeDistance,
		activeDisplayType = defaultMapMarkSpecificData.activeDisplayType,
		multiplayerPoiType = defaultMapMarkSpecificData.multiplayerPoiType,
		OnlyShowInMinimapResizeArea = defaultMapMarkSpecificData.OnlyShowInMinimapResizeArea,
		scale1 = defaultMapMarkSpecificData.scale1,
		scale2 = defaultMapMarkSpecificData.scale2,
		scale3 = defaultMapMarkSpecificData.scale3,
		scale4 = defaultMapMarkSpecificData.scale4,
		enableHudShow = defaultMapMarkSpecificData.enableHudShow,
		hudShow = defaultMapMarkSpecificData.hudShow,
		hudShowDistance = defaultMapMarkSpecificData.hudShowDistance,
		compassShowDistance = defaultMapMarkSpecificData.compassShowDistance,
		CompassShow = defaultMapMarkSpecificData.CompassShow,
		compassTxt = defaultMapMarkSpecificData.compassTxt,
		compassinactiveTxt = defaultMapMarkSpecificData.compassinactiveTxt,
		timeLimit = defaultMapMarkSpecificData.timeLimit,
		reward = defaultMapMarkSpecificData.reward,
		chest = defaultMapMarkSpecificData.chest,
		showOntrail = defaultMapMarkSpecificData.showOntrail,
		globalBubble = defaultMapMarkSpecificData.globalBubble,
		ClickorNot = defaultMapMarkSpecificData.ClickorNot,
		showInLevelDesigner = defaultMapMarkSpecificData.showInLevelDesigner,
		editorIcon = defaultMapMarkSpecificData.editorIcon,
		activeHigh = {
			0.5,
			-0.5
		},
		activeShapes = {},
		arriveParam = {},
		markConfigId = markConfigId,
		markPosition = pos,
		markType = defaultMapMarkSpecificData.funcType,
		realSceneId = sceneId,
		belongAreaId = self:pointInWhichArea(sceneId, pos)
	}

	if independentTable then
		independentTable[id] = t
	else
		self.tempMarkPointData[id] = t
	end

	self:applyTempMarkTrackInfo(id, t, trackInfo, independentTable)
	self:_additionInsert(id, markConfigId, extraParam, independentTable)

	if markConfigId == Const.MAP_MARK_QUEST then
		self.sceneMarkQuestPointData[id] = t

		self:addSceneMarkQuestOverlap(t)

		self._questAssocSpawner2MarkDirty = true
	end

	if not independentTable or forceUpdatemark then
		pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_UPDATED, {
			type = "addOrUpdate",
			id = id
		})
	end

	return id
end

function MapSystem:applyTempMarkTrackInfo(markId, markData, trackInfo, independentTable)
	if independentTable then
		return
	end

	self.dynamicTempMarkIds[markId] = nil

	if not trackInfo or trackInfo.trackType ~= Const.MAP_MARK_TRACK_TYPE.DYNAMIC or trackInfo.entityStaticId == nil or trackInfo.entityStaticId == 0 then
		return
	end

	markData.trackType = Const.MAP_MARK_TRACK_TYPE.DYNAMIC
	markData.dynamicTrack = {
		nextResolveTime = 0,
		entityStaticId = trackInfo.entityStaticId
	}
	self.dynamicTempMarkIds[markId] = true
end

function MapSystem:removeTempMark(sceneId, id, independentTable)
	if independentTable then
		if independentTable[id] == nil then
			return
		end

		independentTable[id] = nil
	else
		if not id then
			return
		end

		if self.dynamicTempMarkIds then
			self.dynamicTempMarkIds[id] = nil
		end

		if self.tempMarkPointData[id] == nil then
			return
		end

		pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_UPDATED, {
			type = "delete",
			id = id
		})
		self:manualUnTraceQuestMark(id)

		self.tempMarkPointData[id] = nil

		local removedQuestMark = self.sceneMarkQuestPointData[id]

		self.sceneMarkQuestPointData[id] = nil

		if removedQuestMark then
			self:removeSceneMarkQuestOverlap(removedQuestMark.questId, removedQuestMark.objId)

			self._questAssocSpawner2MarkDirty = true
		end
	end
end

function MapSystem:updateMovingTargetPosAndRot()
	if not self.tempMarkPointData then
		return
	end

	for entityId, markInfo in pairs(self.tempMarkPointData) do
		if MapHelper.IsPlayerRelationMark(markInfo.markType) then
			local entPos = MapHelper.GetEntityPos(entityId)

			if entPos then
				markInfo.markPosition = entPos
			end
		end
	end
end

function MapSystem:_additionInsert(id, markConfigId, extraParam, independentTable)
	if markConfigId == Const.MAP_MARK_QUEST and extraParam then
		local cfg = QuestUtils.getQuestConfig(extraParam.arg2)
		local markData = independentTable and independentTable[id] or self.tempMarkPointData[id]

		markData.delegateIndex = extraParam.arg1
		markData.questId = extraParam.arg2
		markData.questState = extraParam.arg3
		markData.circleRadius = extraParam.arg5
		markData.sceneId = self:convertSceneId(extraParam.arg6)
		markData.objId = extraParam.arg7
		markData.type = Const.MAP_CONST.TYPE.QUEST
		markData.infoImage = "$UI_Img_Map_Preview_Storymissions.png"
		markData.infoText = cfg and cfg.desc or ""
		markData.delegateName = cfg and cfg.title or ""
		markData.questType = cfg and cfg.questType or QuestConst.QUEST_TYPE.SIDE
		markData.activeHigh = {
			0.5,
			-0.5
		}
		markData.questMarkInfo = QuestUtils.getQuestMarkInfo(extraParam.arg2, extraParam.arg7)
		markData.siblingIndex = QuestUtils.getQuestMarkPriority(markData.questType)
	elseif markConfigId == Const.MAP_MARK_CUSTOM and extraParam then
		local markData = independentTable and independentTable[id] or self.tempMarkPointData[id]

		markData.markIconIndex = extraParam.markIconIndex
	elseif markConfigId == Const.MAP_MARK_CLUE and extraParam then
		local cfg = QuestUtils.getQuestConfig(extraParam.arg2)
		local markData = independentTable and independentTable[id] or self.tempMarkPointData[id]

		markData.delegateIndex = extraParam.arg1
		markData.questId = extraParam.arg2
		markData.sceneId = self:convertSceneId(extraParam.arg6)
		markData.objId = extraParam.arg7
		markData.type = Const.MAP_CONST.TYPE.NORMAL
		markData.infoImage = "$UI_Img_Map_Preview_Storymissions.png"
		markData.infoText = cfg and cfg.desc or ""
		markData.delegateName = cfg and cfg.title or ""
		markData.questType = cfg and cfg.questType or QuestConst.QUEST_TYPE.CLUE
		markData.activeHigh = {
			0.5,
			-0.5
		}
		markData.questMarkInfo = QuestUtils.getQuestMarkInfo(extraParam.arg2, extraParam.arg7)
	end

	if extraParam then
		local markData = independentTable and independentTable[id] or self.tempMarkPointData[id]

		if extraParam.replaceIcon then
			markData.replaceIcon = extraParam.replaceIcon
		end

		if extraParam.infoTitle then
			markData.infoTitle = extraParam.infoTitle
		end

		if extraParam.infoText then
			markData.infoText = extraParam.infoText
		end

		if extraParam.infoImage then
			markData.infoImage = extraParam.infoImage
		end

		if extraParam.photoData then
			markData.photoData = extraParam.photoData
		end

		if extraParam.markIconIndex then
			markData.markIconIndex = extraParam.markIconIndex
		end

		if extraParam.creatorUid then
			markData.creatorUid = extraParam.creatorUid
		end

		if extraParam.trackUids then
			markData.trackUids = extraParam.trackUids
		end

		if extraParam.relationStyle then
			markData.relationStyle = extraParam.relationStyle
		end

		if extraParam.name then
			markData.name = extraParam.name
		end
	end
end

function MapSystem:manualTraceQuestMark(markType, questId, showPath)
	if not questId then
		return
	end

	facade:sendMsgToUI(MessageName.UI_MAP_SYSTEM_TRACE_QUEST_MARK, {
		markType = markType,
		questId = questId,
		showPath = showPath
	})

	local minimap = pg.game.map:GetMiniMapUI()

	if minimap then
		minimap:manualTrackMark(markType, questId, showPath)
	end
end

function MapSystem:manualUnTraceQuestMark(questId)
	if not questId then
		return
	end

	facade:sendMsgToUI(MessageName.UI_MAP_SYSTEM_UNTRACE_QUEST_MARK, {
		questId = questId
	})

	local minimap = pg.game.map:GetMiniMapUI()

	if minimap then
		minimap:deleteTrackMark(questId)
	end
end

function MapSystem:checkTrackMarkExists(questId)
	return self.trackMarksRecord[questId] ~= nil
end

function MapSystem:onQuestStateChanged(info)
	if QuestUtils.isQuestOfClueQuestType(info.questId) then
		return
	end

	if info.questId == Const.INTERACT_GESTURE_QUEST_ID and info.state == QuestConst.QUEST_STATE.COMPLETED and pg.global.ui.hudV2 then
		pg.global.ui.hudV2:refreshInteractGestureBtnState()
	end

	if info.state >= QuestConst.QUEST_STATE.COMPLETED then
		self:clearSpecialTrainGoToTrack(info.questId)
	end

	local config = QuestUtils.getQuestConfig(info.questId)

	if not config.objectivesIDs then
		return
	end

	for _, objId in pairs(config.objectivesIDs) do
		local combineId = QuestUtils.getCombinedId(info.questId, objId)

		if info.state == QuestConst.QUEST_STATE.COMPLETED then
			pg.game.navEffect:unPath(combineId)
		end

		if info.state > QuestConst.QUEST_STATE.COMPLETED then
			self:removeTempMark(nil, combineId)
		elseif self.tempMarkPointData[combineId] then
			self.tempMarkPointData[combineId].questState = info.state

			pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_UPDATED, {
				type = "addOrUpdate",
				id = combineId
			})
		end
	end
end

function MapSystem:clearSpecialTrainGoToTrack(questId)
	local specialTrainConfig = QuestUtils.getSpecialTrainConfig(questId)

	if not specialTrainConfig then
		return
	end

	self:clearClueSeekTrackByGoTo(specialTrainConfig.goTo)
	self:clearClueSeekTrackByGoTo(specialTrainConfig.preGoTo)
end

function MapSystem:clearClueSeekTrackByGoTo(goTo)
	if not goTo or goTo[1] ~= 1 or not goTo[2] then
		return
	end

	local sourceData = ItemSourceData[goTo[2]]

	if not sourceData then
		return
	end

	local markId

	if sourceData.type == LuaUIUtils.ITEM_SOURCE_TYPE_MAP_POS and sourceData.buttonTxt then
		markId = math.abs(sourceData.buttonTxt)

		self:removeTempMark(nil, markId)
	elseif sourceData.type == LuaUIUtils.ITEM_SOURCE_TYPE_MAP_MARK and sourceData.sourceMarkPoint then
		markId = sourceData.sourceMarkPoint[1]
	end

	if not markId then
		return
	end

	if self:checkTrackMarkExists(markId) then
		self:manualUnTraceQuestMark(markId)
	end

	if pg.game and pg.game.navEffect then
		pg.game.navEffect:unPath(markId)
	end
end

function MapSystem:onClueQuestStateChanged(info)
	if self.tempMarkPointData[info.questId] then
		pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_UPDATED, {
			type = "addOrUpdate",
			id = info.questId
		})
	end
end

function MapSystem:generateChunkSceneMarkPointData(sceneMarkPointData)
	if self.chunkGroup then
		return self.chunkGroup
	end

	self.chunkGroup = {}

	for markId, markSpawner in pairs(sceneMarkPointData) do
		if markSpawner.markPosition then
			local xKey, zKey = MapHelper.calXAndZKey(markSpawner.markPosition[1], markSpawner.markPosition[3], self:convertSceneId(markSpawner.realSceneId))

			if not self.chunkGroup[xKey] then
				self.chunkGroup[xKey] = {}
			end

			if not self.chunkGroup[xKey][zKey] then
				self.chunkGroup[xKey][zKey] = {}
			end

			self.chunkGroup[xKey][zKey][#self.chunkGroup[xKey][zKey] + 1] = markId
		end
	end

	return self.chunkGroup
end

function MapSystem:storeExtraSharedInfoToMarkId(markId, paramKey, paramValue)
	if not self.extraSharedInfoByMarkId[markId] then
		self.extraSharedInfoByMarkId[markId] = {}
	end

	self.extraSharedInfoByMarkId[markId][paramKey] = paramValue
end

function MapSystem:getChunkByMark(markData)
	local xKey, zKey = MapHelper.calXAndZKey(markData.markPosition[1], markData.markPosition[3], self.mainSceneId)
	local xChunk = self.sceneMarkPointChunkData[xKey]

	if not xChunk then
		return
	end

	return xChunk[zKey]
end

function MapSystem:getChunkByPos(markPosition)
	local xKey, zKey = MapHelper.calXAndZKey(markPosition[1], markPosition[3], self.mainSceneId)
	local xChunk = self.sceneMarkPointChunkData[xKey]

	if not xChunk then
		return
	end

	return xChunk[zKey]
end

function MapSystem:isSpecialMark(markType)
	return _specialMarkMap[markType]
end

function MapSystem:getMarkInfo(spawnerId)
	if self.sceneMarkPointData[spawnerId] then
		return self.sceneMarkPointData[spawnerId]
	elseif self.tempMarkPointData[spawnerId] then
		return self.tempMarkPointData[spawnerId]
	elseif self.teamMarkPointData[spawnerId] then
		return self.teamMarkPointData[spawnerId]
	end
end

function MapSystem:isMarkInCurMainScene(markData)
	if not markData then
		return true
	end

	local markSceneId = markData.sceneId or markData.realSceneId

	if not markSceneId then
		return true
	end

	return self:convertSceneId(markSceneId) == self.mainSceneId
end

function MapSystem:checkAtLeastOneTrackingMarkQuestExcept()
	for _, v in pairs(self.trackMarksRecord) do
		if v.markType ~= Const.MAP_MARK_QUEST then
			return true
		end
	end

	return false
end

function MapSystem:keepTrackMarkRecipe(markId, sceneId, pos, markConfigId, extraParam)
	if not markId or not pos then
		return
	end

	local extra

	if extraParam then
		extra = {}

		for key, value in pairs(extraParam) do
			extra[key] = value
		end
	end

	self.trackMarkRecipe[markId] = {
		sceneId = sceneId,
		pos = {
			pos[1],
			pos[2],
			pos[3]
		},
		markConfigId = markConfigId or Const.MAP_MARK_COUSTOM_TRACE,
		extraParam = extra
	}
end

function MapSystem:storeTrackMarks(spawnerId, sceneId, markType, pos, replaceIcon)
	local keptRecipe = self.trackMarkRecipe and self.trackMarkRecipe[spawnerId]

	for id, t in pairs(self.trackMarksRecord) do
		if id == spawnerId or t.sceneId == sceneId then
			self:unStoreTrackMarks(id)
		end
	end

	if keptRecipe then
		self.trackMarkRecipe[spawnerId] = keptRecipe
	end

	self.trackMarksRecord[spawnerId] = {
		sceneId = sceneId,
		markType = markType,
		pos = pos,
		replaceIcon = replaceIcon
	}

	if not self.trackMarksSceneIndex[sceneId] then
		self.trackMarksSceneIndex[sceneId] = {}
	end

	self.trackMarksSceneIndex[sceneId][spawnerId] = true

	if markType == Const.MAP_MARK_CLUE then
		facade:SendMessageCommand(MessageName.QUEST_ON_CLUE_STATE_CHANGE, {
			questId = spawnerId
		})
	end
end

function MapSystem:unStoreTrackMarks(spawnerId)
	local isClueMark = self.trackMarksRecord[spawnerId] and self.trackMarksRecord[spawnerId].markType == Const.MAP_MARK_CLUE
	local sceneId = self.trackMarksRecord[spawnerId] and self.trackMarksRecord[spawnerId].sceneId or nil

	if sceneId and self.trackMarksSceneIndex[sceneId] then
		self.trackMarksSceneIndex[sceneId][spawnerId] = nil
	end

	self.trackMarksRecord[spawnerId] = nil

	if self.trackMarkRecipe then
		self.trackMarkRecipe[spawnerId] = nil
	end

	self:setTrackPathStart(spawnerId, nil, sceneId)
	self:markTrackFilterDirty(sceneId, spawnerId)

	if isClueMark and spawnerId and QuestUtils.isQuestOfClueQuestType(spawnerId) then
		facade:SendMessageCommand(MessageName.QUEST_ON_CLUE_STATE_CHANGE, {
			questId = spawnerId
		})
	end
end

function MapSystem:unStoreAllSceneRelatedTrackMarks(sceneId)
	if not sceneId or not self.trackMarksSceneIndex[sceneId] then
		return
	end

	for spawnerId, _ in pairs(self.trackMarksSceneIndex[sceneId]) do
		self:unStoreTrackMarks(spawnerId)
	end

	self.trackMarksSceneIndex[sceneId] = nil
end

function MapSystem:clearClueTrackMarksInOtherPlayerSpace()
	if not QuestUtils.isInOtherPlayerSpace() then
		return
	end

	local clueMarkIds

	for spawnerId, t in pairs(self.trackMarksRecord) do
		if t.markType == Const.MAP_MARK_CLUE then
			clueMarkIds = clueMarkIds or {}
			clueMarkIds[#clueMarkIds + 1] = spawnerId
		end
	end

	if not clueMarkIds then
		return
	end

	for i = 1, #clueMarkIds do
		self:unStoreTrackMarks(clueMarkIds[i])
	end
end

function MapSystem:addTraceTypeMark(spawnerId, cb)
	self.curTraceMark[spawnerId] = true

	if cb then
		cb()
	end
end

function MapSystem:removeTraceTypeMark(spawnerId, cb)
	if not self.curTraceMark[spawnerId] then
		return
	end

	self.curTraceMark[spawnerId] = nil

	if cb then
		cb()
	end
end

function MapSystem:removeAllTraceTypeMark()
	for spawnerId in pairs(self.curTraceMark) do
		self:markTrackFilterDirty(nil, spawnerId)
	end

	self.curTraceMark = {}
end

function MapSystem:getSceneMarkInfoByMarkId(sceneId, markId, spaceId)
	if not self.cacheAllSceneMarkPointData[sceneId] then
		self.cacheAllSceneMarkPointData[sceneId] = SceneUtils.getSceneMarkPointData(sceneId, spaceId)
	end

	if not markId then
		return
	end

	return self.cacheAllSceneMarkPointData[sceneId][markId]
end

function MapSystem:getMarkInfoFromAllCacheData(markId)
	for _, sceneMarkPointData in pairs(self.cacheAllSceneMarkPointData) do
		if sceneMarkPointData[markId] then
			return sceneMarkPointData[markId]
		end
	end

	return nil
end

function MapSystem:getBitMask(blockIndex, sceneId)
	local width = 0
	local height = 0
	local ret = 0

	ret, width, height = mapFogManager.QueryBitMaskWidthAndHeight(sceneId, blockIndex, width, height)

	local tempFogData = self.tempFogData

	if ret == 1 then
		for i = 1, width * height + 2 do
			tempFogData[i] = 0
		end

		local access = tempFogData:GetCSharpAccess()

		ret = mapFogManager.GetBitMask(access, sceneId, blockIndex)

		tempFogData:DestroyCSharpAccess()

		if ret == 1 then
			return {
				fogLighter = tempFogData
			}
		end
	end

	return nil
end

function MapSystem:setBitMask(blockIndex, content, mapFogGenerator, sceneId)
	if content == nil or type(content.fogLighter) == "string" or content.fogLighter == nil then
		return
	end

	if #content.fogLighter <= 2 then
		return
	end

	if mapFogGenerator then
		local data = LuaCSharpArr.NewByTable(content.fogLighter)
		local access = data:GetCSharpAccess()

		mapFogManager.SetBitMask(mapFogGenerator, access, sceneId, blockIndex)
		data:DestroyCSharpAccess()
	end
end

function MapSystem:setBitMaskAll(contentTable, mapFogGenerator, sceneId)
	if contentTable == nil then
		return
	end

	mapFogManager.InitBitMask(mapFogGenerator, sceneId)

	for blockIndex, content in pairs(contentTable) do
		self:setBitMask(blockIndex, ClientRepo.protoCodec:decode(content), mapFogGenerator, sceneId)
	end
end

function MapSystem:getFogRegistryKey(sceneId)
	return MapHelper.getRootScene(self:convertSceneId(sceneId))
end

function MapSystem:registerFogGenerator(sceneId, generator)
	if generator == nil then
		return
	end

	local key = self:getFogRegistryKey(sceneId)
	local generators = self.fogGeneratorRegistry[key]

	if generators == nil then
		generators = {}
		self.fogGeneratorRegistry[key] = generators
	end

	generators[generator] = sceneId
	generator.localExploreEnabled = not Utils.isServerDrivenDungeonFog(key)
end

function MapSystem:unregisterFogGenerator(generator)
	if generator == nil then
		return
	end

	for key, generators in pairs(self.fogGeneratorRegistry) do
		if generators[generator] ~= nil then
			generators[generator] = nil

			if next(generators) == nil then
				self.fogGeneratorRegistry[key] = nil
			end
		end
	end
end

function MapSystem:applyServerFogPush(sceneId, contentTable)
	if contentTable == nil then
		return
	end

	local key = self:getFogRegistryKey(sceneId)
	local generators = self.fogGeneratorRegistry[key]

	if generators == nil then
		return
	end

	for generator, registeredSceneId in pairs(generators) do
		for blockIndex, content in pairs(contentTable) do
			self:setBitMask(blockIndex, ClientRepo.protoCodec:decode(content), generator, registeredSceneId)
		end
	end
end

local function calcDist(p1, p2)
	local dx = p1[1] - p2[1]
	local dy = p1[2] - p2[2]
	local dz = p1[3] - p2[3]

	return dx * dx + dy * dy + dz * dz
end

function MapSystem:generateBatchMarks(sceneMarkPointData)
	local t2, t1, t0 = {}, {}, {}
	local notInteractPoints = {}
	local playerPos = pg.me:getPosition()

	for markId, v in pairs(sceneMarkPointData) do
		local targetList

		if not v.ClickorNot or v.ClickorNot == 0 or v.markType == Const.MAP_MARK_ZONE or v.markType == Const.MAP_MARK_ALLY or v.markType == Const.MAP_MARK_ENEMY then
			if v.scale4 == 1 or v.scale3 == 1 or v.scale2 == 1 then
				targetList = t2
			elseif v.scale1 == 1 then
				targetList = t1
			else
				targetList = t0
			end
		else
			targetList = notInteractPoints
		end

		local d = calcDist(v.markPosition, playerPos)

		targetList[#targetList + 1] = {
			id = markId,
			dist = d
		}
	end

	local function sortByDist(t)
		table.sort(t, function(a, b)
			return a.dist < b.dist
		end)
	end

	sortByDist(t2)
	sortByDist(t1)
	sortByDist(t0)
	sortByDist(notInteractPoints)

	local function extractIdList(t)
		local r = {}

		for _, v in ipairs(t) do
			r[#r + 1] = v.id
		end

		return r
	end

	t2 = extractIdList(t2)
	t1 = extractIdList(t1)
	t0 = extractIdList(t0)
	notInteractPoints = extractIdList(notInteractPoints)

	LuaUIUtils.appendTable(t2, t1)
	LuaUIUtils.appendTable(t2, t0)

	return t2, notInteractPoints
end

function MapSystem:loadMarkFilterPreferences(sceneId)
	if self.markFilterPreferences then
		return
	end

	local cache = pg.global.prefsCacheUtils
	local user = ClientConst.CACHE_TYPE_FLAG.USER
	local prefs = {
		showFinished = false,
		types = {},
		disabledGroups = {}
	}
	local enabledTypes = cache:getString("enabledMarkType", "empty", user)

	if enabledTypes ~= "empty" then
		for key in enabledTypes:gmatch("[^,]+") do
			prefs.types[key] = true
		end

		for key in cache:getString("disabledMarkType", "", user):gmatch("[^,]+") do
			prefs.types[key] = false
		end

		for key in cache:getString("totalDisabledType", "", user):gmatch("[^,]+") do
			prefs.disabledGroups[key] = true
		end

		prefs.showFinished = cache:getBool("enabledFinishedMarkType", false, user)
		self.markFilterPreferences = prefs

		return
	end

	local firstScene = self.mainSceneId or sceneId
	local scenes = table.keys(SceneValidMapData)

	Lume.removeFromArr(scenes, firstScene)
	table.sort(scenes)
	table.insert(scenes, 1, firstScene)

	for index = #scenes, 1, -1 do
		local id = scenes[index]
		local groups = cache:getString("totalDisabledType" .. id, "empty", user)

		if groups ~= "empty" then
			prefs.disabledGroups = {}

			for key in groups:gmatch("[^,]+") do
				prefs.disabledGroups[key] = true
			end
		end

		local types = cache:getString("disabledMarkType" .. id, "empty", user)

		if types ~= "empty" then
			prefs.showFinished = cache:getBool("enabledFinishedMarkType" .. id, false, user)

			local disabled = string.split(types, ",")

			for _, group in pairs(MapFiltrateConfigData) do
				for _, configId in ipairs(group.categories) do
					local key = tostring(configId)
					local enabled = not LuaUIUtils.tableContains(disabled, key)
					local defaultEnabled = not LuaUIUtils.tableContains(SceneData[id].mapFiltrateNotTick, configId)

					if enabled ~= defaultEnabled then
						prefs.types[key] = enabled
					end
				end
			end
		end
	end

	self.markFilterPreferences = prefs

	self:saveEnabledMarkTypes()
end

function MapSystem:isMarkTypeEnabled(sceneId, configId)
	local enabled = self.markFilterPreferences.types[tostring(configId)]

	if enabled ~= nil then
		return enabled
	end

	return not LuaUIUtils.tableContains(SceneData[sceneId].mapFiltrateNotTick, configId)
end

function MapSystem:checkDisabledTypeContains(sceneId)
	local counts = self.sceneMarkPointConfigCountData[sceneId]

	if not counts then
		return false
	end

	for key, enabled in pairs(self.markFilterPreferences.types) do
		local configId = tonumber(key)
		local count = counts[configId]
		local defaultEnabled = not LuaUIUtils.tableContains(SceneData[sceneId].mapFiltrateNotTick, configId)

		if count and count.active and count.active > 0 and enabled ~= defaultEnabled then
			return true
		end
	end

	return false
end

function MapSystem:saveEnabledMarkTypes()
	local cache = pg.global.prefsCacheUtils
	local user = ClientConst.CACHE_TYPE_FLAG.USER
	local prefs = self.markFilterPreferences
	local enabledTypes, disabledTypes = {}, {}

	for key, enabled in pairs(prefs.types) do
		local list = enabled and enabledTypes or disabledTypes

		list[#list + 1] = key
	end

	cache:setString("disabledMarkType", table.concat(disabledTypes, ","), user)
	cache:setString("totalDisabledType", table.concat(table.keys(prefs.disabledGroups), ","), user)
	cache:setBool("enabledFinishedMarkType", prefs.showFinished, user)
	cache:setString("enabledMarkType", table.concat(enabledTypes, ","), user)
	cache:save()
end

function MapSystem:isSpawnerTracked(spawnerId)
	if not spawnerId then
		return false
	end

	if self.curTraceMark and self.curTraceMark[spawnerId] then
		return true
	end

	if self.trackMarksRecord and self.trackMarksRecord[spawnerId] then
		return true
	end

	local minimap = self:GetMiniMapUI()

	if minimap and minimap.checkTrackMarkExists and minimap:checkTrackMarkExists(spawnerId) then
		return true
	end

	return false
end

function MapSystem:isTrackPathStartSpawner(spawnerId)
	return spawnerId ~= nil and (self.trackStartMarks[spawnerId] or 0) > 0
end

function MapSystem:shouldForceVisibleMark(spawnerId)
	return self:isSpawnerTracked(spawnerId) or self:isTrackPathStartSpawner(spawnerId)
end

function MapSystem:setTrackPathStart(owner, startSpawnerId, sceneId)
	if not owner then
		return
	end

	local old = self.trackPathStartByOwner[owner]

	if old == startSpawnerId then
		return
	end

	if old then
		local rest = (self.trackStartMarks[old] or 1) - 1

		self.trackStartMarks[old] = rest > 0 and rest or nil

		self:markTrackFilterDirty(sceneId, old)
	end

	self.trackPathStartByOwner[owner] = startSpawnerId

	if startSpawnerId then
		self.trackStartMarks[startSpawnerId] = (self.trackStartMarks[startSpawnerId] or 0) + 1

		self:markTrackFilterDirty(sceneId, startSpawnerId)
	end
end

function MapSystem:markTrackFilterDirty(sceneId, spawnerId)
	local dirty = self._trackFilterDirty

	if not dirty then
		dirty = {
			ids = {}
		}
		self._trackFilterDirty = dirty
		self._trackFilterDirtyTimer = self:startTimer(function()
			self._trackFilterDirtyTimer = nil

			self:flushTrackFilterDirty()
		end, 0)
	end

	dirty.sceneId = sceneId or dirty.sceneId

	if spawnerId then
		dirty.ids[spawnerId] = true
	end
end

function MapSystem:flushTrackFilterDirty()
	local dirty = self._trackFilterDirty

	if not dirty then
		return
	end

	self._trackFilterDirty = nil

	if self._trackFilterDirtyTimer then
		self:killTimer(self._trackFilterDirtyTimer)

		self._trackFilterDirtyTimer = nil
	end

	self:refreshMapFilterOnTrackChange(dirty.sceneId, dirty.ids)
end

function MapSystem:refreshMapFilterOnTrackChange(sceneId, spawnerIds)
	sceneId = sceneId or self.mainSceneId

	if not sceneId then
		return
	end

	local minimap = self:GetMiniMapUI()

	if minimap and minimap.updateMapFilter then
		minimap:updateMapFilter(minimap.sceneId)
	end

	local mapCtrl = pg.global.ui.map

	if not mapCtrl then
		return
	end

	if mapCtrl.mapMarkFilterComponent and mapCtrl.sceneId == sceneId then
		mapCtrl.mapMarkFilterComponent:doFilter()
	end

	if not spawnerIds then
		return
	end

	if type(spawnerIds) ~= "table" then
		spawnerIds = {
			[spawnerIds] = true
		}
	end

	for id in pairs(spawnerIds) do
		mapCtrl:refreshMarkVisibility(id)
	end
end

function MapSystem:isEnabledByFilter(sceneId, markConfigId, markStatus, markId, extraInfo)
	if markId and self:shouldForceVisibleMark(markId) then
		return true
	end

	if not self.markFilterPreferences then
		return true
	end

	if not self:isMarkTypeEnabled(sceneId, markConfigId) then
		return false
	end

	local finishStateAlwaysShow = extraInfo and extraInfo.finishStateAlwaysShow or nil

	if markStatus and markStatus >= Const.MAP_MARK_STATUS_CLOSED and not finishStateAlwaysShow then
		return self.markFilterPreferences.showFinished
	else
		return true
	end
end

function MapSystem:isEnabledByTotalFilter(sceneId, markConfigId)
	if not self.markFilterPreferences then
		return true
	end

	for key in pairs(self.markFilterPreferences.disabledGroups) do
		local group = MapFiltrateConfigData[tonumber(key)]

		if group and LuaUIUtils.tableContains(group.categories, markConfigId) then
			return false
		end
	end

	return true
end

function MapSystem:getLeylineTreeIdByMarkId(markId)
	return MapHelper.getLeylineTreeIdByMarkId(markId)
end

function MapSystem:getMarkPriorityByConfigId(markConfigId)
	return MapHelper.getMarkPriorityByConfigId(markConfigId)
end

function MapSystem:getMarkTraceTypeByConfigId(markConfigId)
	return MapHelper.getMarkTraceTypeByConfigId(markConfigId)
end

function MapSystem:checkTrackTargetArrived(targetPos, fromPos)
	if not targetPos then
		return false
	end

	local playerPos = fromPos or pg.me and pg.me:getPosition()

	if not playerPos then
		return false
	end

	return Vector3.SqrDistance(playerPos, targetPos) < MapSystem.TRACK_ARRIVE_SQR_DISTANCE
end

function MapSystem:openMapAndLocateTempMark(sceneId, x, y, z, markPointType, id, cb, showPath, extraParam, respectTrackRule)
	pg.global.ui:closeAllNormalPanel()

	local markType = markPointType or Const.MAP_MARK_COUSTOM_TRACE
	local replaceIcon = MapUtils.getMarkDefaultResIcon(markType)

	extraParam = extraParam or {}
	extraParam.replaceIcon = extraParam.replaceIcon or replaceIcon

	local isCurrentScene = self:convertSceneId(sceneId) == self.mainSceneId

	if respectTrackRule and isCurrentScene and self:checkTrackTargetArrived({
		x,
		y,
		z
	}) then
		pg.global.showBubbleMessageById(2124)

		if cb then
			cb()
		end

		return
	end

	if isCurrentScene then
		self:addOrUpdateTempMark(sceneId, x, y, z, id, markType, extraParam)
		self:manualTraceQuestMark(markType, id, showPath)
	else
		self.diffSceneTempMarkData = {}

		self:addOrUpdateTempMark(sceneId, x, y, z, id, markType, extraParam, self.diffSceneTempMarkData)
		self:storeTrackMarks(id, sceneId, markType, self.diffSceneTempMarkData[id].markPosition, replaceIcon)
	end

	if extraParam.navPath then
		local targetPos = Vector3(x, y, z)

		pg.game.navEffect:path(sceneId, targetPos, id)
	end

	if respectTrackRule and isCurrentScene and showPath and not extraParam.dontOpenMap then
		self:_locateSourceTrack(sceneId, id, cb, function()
			self:_openTempMarkOnBigMap(sceneId, id, cb, markType)
		end)

		return
	end

	if not extraParam.dontOpenMap then
		self:_openTempMarkOnBigMap(sceneId, id, cb, markType)
	elseif cb then
		cb()
	end
end

function MapSystem:_openTempMarkOnBigMap(sceneId, id, cb, markType)
	markType = markType or Const.MAP_MARK_COUSTOM_TRACE

	local defaultData = DefaultMapMarkData[markType]
	local funcType = defaultData and defaultData.funcType or markType

	pg.global.ui:open(UIConst.UI_ID_MAP, {
		forceSceneId = sceneId
	}, function()
		pg.global.ui.map:focusMark({
			string.format("mark_%s_%s", funcType, id),
			nil,
			true,
			function()
				if cb then
					cb()
				end

				local mapView = pg.global.ui.map.view

				if not mapView then
					return
				end

				self:_clickLocationTrackBtn(mapView)
			end
		})
	end)
end

function MapSystem:_clickLocationTrackBtn(mapView)
	local locationInfo = mapView and mapView:getLocationInfoContentIfLoaded()

	if not locationInfo then
		return
	end

	local objectReference = locationInfo:GetComponent("ObjectReference")

	if not objectReference then
		return
	end

	local locationTrackBtn = objectReference:GetRefValue("locationTrackBtn")

	if locationTrackBtn and locationTrackBtn.luaClick then
		locationTrackBtn.luaClick()

		return
	end

	local pinTrackBtn = objectReference:GetRefValue("pinTrackBtn")

	if pinTrackBtn and pinTrackBtn.luaClick then
		pinTrackBtn.luaClick()
	end
end

function MapSystem:_locateSourceTrack(sceneId, spawnerId, cb, openTarget)
	local markInfo = pg.game.map:getMarkInfo(spawnerId)

	if not markInfo or not markInfo.markPosition then
		openTarget()

		return
	end

	local pos = markInfo.markPosition
	local entPos = pg.game.map:GetCurrentBindMapMarkPosOriginal(spawnerId)

	if entPos then
		pos = entPos
	end

	local isDiffArea, isolatedIslandLinkPos, oriEndPos, isolatedIslandLinkPosAlter = self:calDestinationPosition(pos)

	self:compareDistanceAtPlayerPos(isDiffArea, oriEndPos, isolatedIslandLinkPos, markInfo.realSceneId, function(ret)
		if Const.MAP_MARK_OPERATION_TASK_CONFIG_IDS[markInfo.markConfigId] and self:getOperationTaskMarkStatus(spawnerId, markInfo.markConfigId) == Const.MAP_MARK_STATUS_HIDE then
			return
		end

		if ret.startSpawnerId then
			local startId, startType = self:getTrackSelectStart(sceneId, spawnerId)

			startId = startId or ret.startSpawnerId
			startType = startType or ret.startSpawnerType

			self:setTrackCameraLock(startId, startType, sceneId)
			self:_openMarkOnBigMap(sceneId, startType, startId, false, nil, cb)
		elseif ret.hasCompletePlayerPath then
			if cb then
				cb()
			end
		else
			self:clearTrackCameraLock()
			openTarget()
		end
	end, isolatedIslandLinkPosAlter)
end

function MapSystem:setTrackCameraLock(spawnerId, spawnerType, sceneId)
	self.trackLockSpawnerId = spawnerId
	self.trackLockSpawnerType = spawnerType
	self.trackLockSceneId = sceneId
end

function MapSystem:clearTrackCameraLock()
	self.trackLockSpawnerId = nil
	self.trackLockSpawnerType = nil
	self.trackLockSceneId = nil
end

function MapSystem:getTrackCameraLock(sceneId)
	local lockId = self.trackLockSpawnerId

	if not lockId or not self.trackLockSpawnerType then
		return nil
	end

	if sceneId and self:convertSceneId(self.trackLockSceneId) ~= self:convertSceneId(sceneId) then
		return nil
	end

	return lockId, self.trackLockSpawnerType
end

function MapSystem:setTrackSelectStart(markId, startSpawnerId, startSpawnerType, sceneId)
	if not markId or not startSpawnerId or not startSpawnerType then
		return
	end

	self.trackSelectStart = {
		markId = markId,
		startSpawnerId = startSpawnerId,
		startSpawnerType = startSpawnerType,
		sceneId = sceneId
	}
end

function MapSystem:clearTrackSelectStart(markId)
	if not self.trackSelectStart then
		return
	end

	if markId and self.trackSelectStart.markId ~= markId then
		return
	end

	self.trackSelectStart = nil
end

function MapSystem:getTrackSelectStart(sceneId, markId)
	local saved = self.trackSelectStart

	if not saved or saved.markId ~= markId or not saved.startSpawnerId or not saved.startSpawnerType then
		return nil
	end

	if sceneId and saved.sceneId and self:convertSceneId(saved.sceneId) ~= self:convertSceneId(sceneId) then
		return nil
	end

	return saved.startSpawnerId, saved.startSpawnerType
end

function MapSystem:isSourceTrackUnlockedTeleport(sceneId, markId)
	local sceneMarkPointData = SceneUtils.getSceneMarkPointData(sceneId)
	local markInfo = sceneMarkPointData and sceneMarkPointData[markId] or self:getMarkInfo(markId)

	if not markInfo or not markInfo.markType then
		return false
	end

	local defaultData = markInfo.markConfigId and DefaultMapMarkData[markInfo.markConfigId]

	if markInfo.infoPage ~= 2 and (not defaultData or defaultData.infoPage ~= 2) then
		return false
	end

	local statusSceneId = markInfo.realSceneId or sceneId

	if not statusSceneId then
		return false
	end

	return self:getMarkStatus(markId, markInfo.markType, self:convertSceneId(statusSceneId)) > Const.MAP_MARK_STATUS_LOCKED
end

function MapSystem:openMapAndLocateMark(sceneId, markType, markId, trace, stage, cb, showPath, respectTrackRule)
	local configId = Utils.getMarkConfigId(markId)
	local markStatusOverride

	if Const.MAP_MARK_OPERATION_TASK_CONFIG_IDS[configId] and DefaultMapMarkData[configId].funcType == markType then
		markStatusOverride = self:getOperationTaskMarkStatus(markId, configId)

		if markStatusOverride == Const.MAP_MARK_STATUS_HIDE then
			return
		end
	end

	if not self._keepingTrackCameraLock then
		self:clearTrackCameraLock()
	end

	pg.global.ui:closeAllNormalPanel()

	if markStatusOverride == nil then
		self:addTempMarkToWhiteList(markId, sceneId, markType)
	end

	local isCurrentScene = self:convertSceneId(sceneId) == self.mainSceneId

	if respectTrackRule and isCurrentScene and trace then
		local arriveMarkInfo = self:getMarkInfo(markId)

		if self:checkTrackTargetArrived(arriveMarkInfo and arriveMarkInfo.markPosition) then
			pg.global.showBubbleMessageById(2124)

			if cb then
				cb()
			end

			return
		end
	end

	if respectTrackRule and self:isSourceTrackUnlockedTeleport(sceneId, markId) then
		self:_openMarkOnBigMap(sceneId, markType, markId, false, stage, cb)

		return
	end

	if isCurrentScene then
		if trace then
			self:manualTraceQuestMark(markType, markId, showPath)
		end
	elseif markType ~= Const.MAP_MARK_QUEST then
		local markInfo = SceneUtils.getSceneMarkPointData(sceneId)[markId]
		local pos = markInfo and markInfo.markPosition or nil
		local replaceIcon = markInfo and markInfo.replaceIcon or nil

		self:storeTrackMarks(markId, sceneId, markType, pos, replaceIcon)
	end

	if respectTrackRule and isCurrentScene and trace and showPath then
		self:_locateSourceTrack(sceneId, markId, cb, function()
			self:_openMarkOnBigMap(sceneId, markType, markId, trace, stage, cb)
		end)

		return
	end

	self:_openMarkOnBigMap(sceneId, markType, markId, trace, stage, cb)
end

function MapSystem:_openMarkOnBigMap(sceneId, markType, markId, trace, stage, cb)
	pg.global.ui:open(UIConst.UI_ID_MAP, {
		forceSceneId = sceneId
	}, function()
		local focusType, focusId, doTrace = markType, markId, trace
		local lockId, lockType = self:getTrackCameraLock(sceneId)

		if lockId and lockId ~= markId then
			focusType = lockType
			focusId = lockId
			doTrace = false
		end

		if not pg.global.ui.map then
			return
		end

		pg.global.ui.map:focusMark({
			string.format("mark_%s_%s", focusType, focusId),
			stage,
			true,
			function()
				if cb then
					cb()
				end

				if not doTrace then
					return
				end

				local mapView = pg.global.ui.map.view

				if not mapView then
					return
				end

				self:_clickLocationTrackBtn(mapView)
			end
		})
	end)
end

function MapSystem:openMapWithFilter(tempFilter)
	pg.global.ui:open(UIConst.UI_ID_MAP, {
		forceSceneId = tempFilter.sceneId,
		tempFilter = tempFilter
	}, function()
		pg.global.ui.map:showFilter(false)
		pg.global.ui.map:scaleFromOutside(tempFilter.stage)
	end)
end

function MapSystem:setMapLayerData(layerId, layerLevel, layerArea, areaId)
	if layerId == 0 then
		areaId = 0
	end

	local mapLayerData = {
		self:convertSceneId(pg.space.sceneId),
		layerId,
		layerLevel,
		layerArea,
		areaId
	}

	pg.me:setMapLayerData(mapLayerData)
	pg.me:setMapLayerUnlockData(mapLayerData)
end

function MapSystem:getMapLayerData(sceneId)
	return pg.me:getMapLayerData(sceneId)
end

function MapSystem:getLayerAreaIndexes(sceneId, layerId, layerLevel, fallbackArea)
	local t = {}

	if layerId == 0 then
		return t
	end

	local sceneCfg = MapLevelConfigData[sceneId]
	local layerCfg = sceneCfg and sceneCfg[layerId]
	local areaData = layerCfg and layerCfg[layerLevel]

	if not areaData then
		t[#t + 1] = fallbackArea or 0

		return t
	end

	local unlockData = pg.me:getMapLayerUnlockData()

	for k, _ in pairs(areaData) do
		if unlockData[sceneId] and unlockData[sceneId][layerId] and unlockData[sceneId][layerId][layerLevel] and unlockData[sceneId][layerId][layerLevel][k] then
			t[#t + 1] = k
		end
	end

	return t
end

function MapSystem:convertSceneId(sceneId)
	return SceneUtils.getMainSceneId(sceneId)
end

function MapSystem:pointInWhichArea(sceneId, markPos, spaceId)
	sceneId = self:convertSceneId(sceneId)

	return MapHelper.pointInWhichArea(sceneId, markPos, spaceId)
end

function MapSystem:onPlayerPositionReset(info)
	if not pg.me or not pg.space then
		return
	end

	local sceneId = pg.space.sceneId
	local areaId, mapLayerEvent = self:pointInWhichArea(sceneId, pg.me:getPosition(), pg.space.id)

	if not mapLayerEvent then
		areaId = 0
		mapLayerEvent = {
			"changeMapLayerData",
			{
				0,
				0,
				0
			}
		}
	end

	pg.me:doEventByData(mapLayerEvent, {
		areaId = areaId
	})
end

function MapSystem:checkShowSceneAreaPoiTip(blockId)
	if not self.sceneId then
		return false
	end

	local sceneData = SceneData[self.sceneId]

	if sceneData.hideSceneBlockPoiTip then
		return false
	end

	return true
end

function MapSystem:setCurBlockId(blockId)
	self.curBlockId = blockId
	pg.me.curBlockId = blockId

	pg.me:serverMsg("RPC_CS_SyncMapFormalBlockId", self.sceneId, self.curBlockId)
	clientLevelUtils.notifyEcsWeather()

	if not self:checkShowSceneAreaPoiTip(blockId) then
		return
	end

	pg.global.gameMgr:UpdateAreaId(self.curBlockId)
	csSDKManager.SetTrackingServiceInfo({
		area_id = tostring(self.curBlockId),
		game_version = tostring(ClientFullVersion or "")
	})

	if pg.me and MapBlockConfigData[blockId].POIOrNot == 1 then
		local minLv, maxLv = MapHelper.getAreaRecommandLevel(blockId)
		local msg = {
			state = 1,
			isFirst = not Utils.isRobEggSceneId(self.sceneId) and not pg.me:getAreaFirstInData(blockId),
			priority = 9999 - MapBlockConfigData[blockId].priority,
			uniqueId = blockId,
			minLv = minLv,
			maxLv = maxLv,
			args = {
				POIShowType = {
					3,
					1
				},
				POIIcon = MapBlockConfigData[blockId].poiIcon,
				title = MapBlockConfigData[blockId].areaName,
				subTitle = MapBlockConfigData[blockId].extraDescription,
				warningColor = MapBlockConfigData[blockId].warningColor
			}
		}

		pg.global.ui.tips:showPoiArea(msg)
	end
end

function MapSystem:setCurPriorityBlockId(blockId)
	self.curPriorityBlockId = blockId

	pg.me:serverMsg("RPC_CS_SyncMapBlockId", self.sceneId, self.curPriorityBlockId)
end

function MapSystem:getCurLargeBlockId()
	if not self.curBlockId then
		return nil
	end

	if not MapBlockConfigData[self.curBlockId] then
		return nil
	end

	return MapBlockConfigData[self.curBlockId].mapAreaId
end

function MapSystem:redDot_GetMapState()
	if not pg.me:checkFunctionUnlock(Const.FUNCTION_NAME.MAP) or not CommonSwitch[Const.FUNCTION_NAME.MAP] then
		return RedDotConst.RedDotStyle.NONE
	end

	if not Utils.isSceneWorld() then
		return RedDotConst.RedDotStyle.NONE
	end

	if Lume.getMapLen(self:getPetAreaRewardsState()) > 0 then
		return RedDotConst.RedDotStyle.REWARD
	end

	if pg.game.leylineTree:getLeylineTreeTotalRewardState() then
		return RedDotConst.RedDotStyle.REWARD
	end

	return RedDotConst.RedDotStyle.NONE
end

function MapSystem:redDot_GetMapAreaState()
	if not pg.me:checkFunctionUnlock(Const.FUNCTION_NAME.MAP) or not CommonSwitch[Const.FUNCTION_NAME.MAP] then
		return RedDotConst.RedDotStyle.NONE
	end

	if not Utils.isSceneWorld() then
		return RedDotConst.RedDotStyle.NONE
	end

	if Lume.getMapLen(self:getPetAreaRewardsState()) > 0 then
		return RedDotConst.RedDotStyle.REWARD
	end

	return RedDotConst.RedDotStyle.NONE
end

function MapSystem:getPetAreaRewardsState()
	local res = {}

	for smallAreaId, _ in pairs(MapSmallAreaIdToIndex) do
		local redDot1, redDot2, redDot3 = self:getPetAreaRewardStateById(smallAreaId)

		if redDot1 or redDot2 or redDot3 then
			res[#res + 1] = {
				smallAreaId = smallAreaId,
				rewardState = {
					redDot1,
					redDot2,
					redDot3
				}
			}
		end
	end

	table.sort(res, function(a, b)
		return a.smallAreaId < b.smallAreaId
	end)

	return res
end

function MapSystem:isPetAreaRewardUnlocked(smallAreaId)
	if not MapSmallAreaIdToIndex[smallAreaId] then
		return false
	end

	local smallAreaCfg = MapBlockConfigData[smallAreaId]

	if not smallAreaCfg or not smallAreaCfg.mapAreaId then
		return false
	end

	return self:checkBlockLeylineTreeUnlocked(smallAreaCfg.mapAreaId) and pg.me:getAreaFirstInData(smallAreaId)
end

function MapSystem:getPetAreaRewardStateById(smallAreaId)
	if not self:isPetAreaRewardUnlocked(smallAreaId) then
		return false, false, false
	end

	local smallAreaCfg = MapBlockConfigData[smallAreaId]
	local serverUnlockInfo = pg.me.badgeUnlockInfoMap
	local hasGet1 = false
	local hasGet2 = false
	local hasGet3 = false
	local badgeId1 = smallAreaCfg.badge1
	local badgeId2 = smallAreaCfg.badge2
	local badgeId3 = smallAreaCfg.badge3
	local canGet1 = serverUnlockInfo[badgeId1] ~= nil
	local canGet2 = serverUnlockInfo[badgeId2] ~= nil
	local canGet3 = serverUnlockInfo[badgeId3] ~= nil

	if pg.me.blockCatchRewardStatus and pg.me.blockCatchRewardStatus[smallAreaId] then
		hasGet1 = pg.me.blockCatchRewardStatus[smallAreaId][1]
		hasGet2 = pg.me.blockCatchRewardStatus[smallAreaId][2]
		hasGet3 = pg.me.blockCatchRewardStatus[smallAreaId][3]
	end

	local redDot1 = not hasGet1 and canGet1
	local redDot2 = not hasGet2 and canGet2
	local redDot3 = not hasGet3 and canGet3

	return redDot1, redDot2, redDot3
end

function MapSystem:checkBlockLeylineTreeUnlocked(areaId)
	return MapHelper.checkBlockLeylineTreeUnlocked(areaId, pg.me.leylineTreeInfoMap)
end

function MapSystem:checkValidScene(sceneId)
	return sceneId and _validSceneMap[sceneId]
end

function MapSystem:isCurrentSceneValid()
	return self:checkValidScene(self.sceneId)
end

function MapSystem:getNPCSpecialState(staticId)
	return MapHelper.getNPCSpecialState(staticId, pg.me and pg.me.specialContentDict)
end

function MapSystem:onSpecialStateUpdate(staticId)
	facade:sendMsgToUI(MessageName.UI_MAP_SYSTEM_ON_SPECIAL_STATE_UPDATE, {
		staticId = staticId
	})

	local miniMap = self:GetMiniMapUI()

	if miniMap and miniMap.refreshNPCIconBySpecialState then
		miniMap:refreshNPCIconBySpecialState(staticId)
	end
end

function MapSystem:getSceneName(sceneId)
	return MapHelper.getSceneName(sceneId)
end

function MapSystem:getMarkStatus(spawnerId, markType, sceneId)
	return MapHelper.getMarkStatus(spawnerId, markType, sceneId)
end

function MapSystem:getOperationTaskMarkStatus(spawnerId, markConfigId)
	markConfigId = markConfigId or Utils.getMarkConfigId(spawnerId)

	if not Const.MAP_MARK_OPERATION_TASK_CONFIG_IDS[markConfigId] then
		return nil
	end

	local markStatusOverride = self.operationTaskMarkStatusById[spawnerId]

	if markStatusOverride == nil then
		local visible = ClientActivityUtils.getEventTaskMarkVisible(spawnerId)

		if visible == nil then
			return nil
		end

		markStatusOverride = visible and Const.MAP_MARK_STATUS_UNLOCKED or Const.MAP_MARK_STATUS_HIDE
		self.operationTaskMarkStatusById[spawnerId] = markStatusOverride
	end

	if markStatusOverride == Const.MAP_MARK_STATUS_UNLOCKED and not ToBool(DefaultMapMarkData[markConfigId].multiplayerPoiType) and pg.me:isUsingSpaceOwnerMap() then
		return Const.MAP_MARK_STATUS_HIDE
	end

	return markStatusOverride
end

function MapSystem:cancelHiddenOperationTaskMarkTrack(markId)
	local record = self.trackMarksRecord[markId]
	local sceneId = record and record.sceneId or self.mainSceneId
	local teamTracking = pg.me and sceneId and LuaUIUtils.useTeamMapMark() and (record or self:isMarkTeamTrack(sceneId, markId, false))
	local navTarget = pg.game.navEffect.guidingLineData
	local hasPath = navTarget and navTarget.id == markId

	if not record and not teamTracking and not hasPath and not self.curTraceMark[markId] then
		return
	end

	if record then
		self:unStoreTrackMarks(markId)
	end

	self:removeTraceTypeMark(markId)

	if teamTracking then
		pg.me:unTrackTeamMapMark(sceneId, 0, markId)
	end

	if hasPath then
		pg.game.navEffect:unPath(markId)
	end

	pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_TRACE_REMOVE, markId)
end

function MapSystem:onOperationTaskMarksDirty(info)
	for _, markId in ipairs(info.markIds) do
		self.operationTaskMarkStatusById[markId] = nil
	end

	for _, markId in ipairs(info.markIds) do
		local markStatusOverride = self:getOperationTaskMarkStatus(markId)

		if markStatusOverride ~= nil then
			self:removeTempMarkFromWhiteList(markId)

			local hidden = markStatusOverride == Const.MAP_MARK_STATUS_HIDE

			if hidden then
				self:cancelHiddenOperationTaskMarkTrack(markId)
			end

			pg.global.eventEmitter:emit(EventConst.ON_MAP_MARK_UPDATED, {
				type = hidden and "delete" or "addOrUpdate",
				id = markId
			})
		end
	end
end

function MapSystem:compareDistanceAtPlayerPos(isDiffArea, oriEndPos, isolatedIslandLinkPos, destinationRealSceneId, cb, isolatedIslandLinkPosAlter)
	local realSceneId = pg.me.space.sceneId
	local ret = {}
	local playerPos = Vector3(0, 0, 0)

	playerPos:Copy(pg.me:getPosition())

	local aroundTeleportMarkIds = {}

	self:getSceneMarkInfoByMarkId(destinationRealSceneId)

	local playerToDestinationDist = math.maxInt
	local mainSceneId = self:convertSceneId(destinationRealSceneId)
	local infos = MapHelper.combineAllSeamlessSceneData(mainSceneId)
	local baseOffX, baseOffZ = MapHelper.GetSceneOffset(mainSceneId)

	for markId, markInfo in pairs(infos) do
		local defaultData = markInfo.markConfigId and DefaultMapMarkData[markInfo.markConfigId]

		if (markInfo.infoPage == 2 or defaultData and defaultData.infoPage == 2) and markInfo.ShoworNot == 1 and self:getMarkStatus(markId, markInfo.markType, self:convertSceneId(markInfo.realSceneId)) > Const.MAP_MARK_STATUS_LOCKED then
			local candOffX, candOffZ = MapHelper.GetSceneOffset(self:convertSceneId(markInfo.realSceneId))
			local normX = markInfo.markPosition[1] + candOffX - baseOffX
			local normZ = markInfo.markPosition[3] + candOffZ - baseOffZ
			local dist = Vector3.Distance(oriEndPos, {
				normX,
				markInfo.markPosition[2],
				normZ
			})

			if dist <= MapSystem.TRANSMIT_SEARCH_DISTANCE then
				aroundTeleportMarkIds[#aroundTeleportMarkIds + 1] = {
					markId = markId,
					markInfo = markInfo
				}
			end
		end
	end

	local function repeatCall()
		local first = MapHelper.popFirstElement(aroundTeleportMarkIds)

		if first then
			local startPos = {
				first.markInfo.markPosition[1],
				first.markInfo.markPosition[2],
				first.markInfo.markPosition[3]
			}
			local sceneId = self:convertSceneId(first.markInfo.realSceneId)

			NavMeshServiceUtils.findPath(sceneId, startPos, {
				{
					oriEndPos[1],
					oriEndPos[2],
					oriEndPos[3]
				}
			}, function(aiConstReqState, path)
				if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState) and path then
					NavMeshServiceUtils.findPath(sceneId, playerPos, {
						{
							startPos[1],
							startPos[2],
							startPos[3]
						}
					}, function(aiConstReqState1, path1)
						local toTeleportRealDist = self:calPathDistance(path1)

						if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState1) and path1 and toTeleportRealDist < MapSystem.DIRECT_NAV_DISTANCE then
							ret.startPos = {
								playerPos[1],
								playerPos[2],
								playerPos[3]
							}
							ret.endPos = {
								oriEndPos[1],
								oriEndPos[2],
								oriEndPos[3]
							}

							if cb then
								cb(ret)
							end
						elseif playerToDestinationDist < self:calPathDistance(path) then
							repeatCall()
						else
							ret.startPos = startPos
							ret.endPos = {
								oriEndPos[1],
								oriEndPos[2],
								oriEndPos[3]
							}
							ret.startSpawnerId = first.markId
							ret.startSpawnerType = first.markInfo.markType

							if cb then
								cb(ret)
							end
						end
					end)
				else
					repeatCall()
				end
			end)
		else
			ret.startPos = {
				playerPos[1],
				playerPos[2],
				playerPos[3]
			}

			if not isDiffArea then
				ret.endPos = {
					oriEndPos[1],
					oriEndPos[2],
					oriEndPos[3]
				}
			else
				ret.endPos = {
					isolatedIslandLinkPos[1],
					isolatedIslandLinkPos[2],
					isolatedIslandLinkPos[3]
				}
			end

			if cb then
				cb(ret)
			end
		end
	end

	local function mainCall()
		NavMeshServiceUtils.findPath(self:convertSceneId(realSceneId), playerPos, {
			{
				oriEndPos[1],
				oriEndPos[2],
				oriEndPos[3]
			}
		}, function(aiConstReqState, path)
			ret.hasCompletePlayerPath = not isDiffArea and aiConstReqState == AiConst.AUTO_PATH_REQ_STATE.Success and path ~= nil and #path >= 2

			if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState) and path and not isDiffArea and self:calPathDistance(path) < MapSystem.DIRECT_NAV_DISTANCE then
				ret.startPos = {
					playerPos[1],
					playerPos[2],
					playerPos[3]
				}
				ret.endPos = {
					oriEndPos[1],
					oriEndPos[2],
					oriEndPos[3]
				}

				if cb then
					cb(ret)
				end
			elseif not next(aroundTeleportMarkIds) then
				ret.startPos = {
					playerPos[1],
					playerPos[2],
					playerPos[3]
				}

				if not isDiffArea then
					ret.endPos = {
						oriEndPos[1],
						oriEndPos[2],
						oriEndPos[3]
					}
				else
					ret.endPos = {
						isolatedIslandLinkPos[1],
						isolatedIslandLinkPos[2],
						isolatedIslandLinkPos[3]
					}
				end

				if cb then
					cb(ret)
				end
			else
				local callCount = 0

				for i = 1, #aroundTeleportMarkIds do
					NavMeshServiceUtils.findPath(self:convertSceneId(destinationRealSceneId), {
						aroundTeleportMarkIds[i].markInfo.markPosition[1],
						aroundTeleportMarkIds[i].markInfo.markPosition[2],
						aroundTeleportMarkIds[i].markInfo.markPosition[3]
					}, {
						{
							oriEndPos[1],
							oriEndPos[2],
							oriEndPos[3]
						}
					}, function(aiConstReqState1, path1)
						if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState1) and path1 then
							aroundTeleportMarkIds[i].realDist = self:calPathDistance(path1)
						else
							aroundTeleportMarkIds[i].realDist = math.maxInt
						end

						callCount = callCount + 1

						if callCount >= #aroundTeleportMarkIds then
							table.sort(aroundTeleportMarkIds, function(a, b)
								return a.realDist < b.realDist
							end)

							if isDiffArea then
								NavMeshServiceUtils.findPath(self:convertSceneId(realSceneId), playerPos, {
									{
										isolatedIslandLinkPos[1],
										isolatedIslandLinkPos[2],
										isolatedIslandLinkPos[3]
									}
								}, function(aiConstReqState2, path2)
									if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState2) and path2 then
										playerToDestinationDist = self:calPathDistance(path2)

										NavMeshServiceUtils.findPath(self:convertSceneId(destinationRealSceneId), {
											isolatedIslandLinkPosAlter[1],
											isolatedIslandLinkPosAlter[2],
											isolatedIslandLinkPosAlter[3]
										}, {
											{
												oriEndPos[1],
												oriEndPos[2],
												oriEndPos[3]
											}
										}, function(aiConstReqState3, path3)
											if NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState3) and path3 then
												playerToDestinationDist = playerToDestinationDist + self:calPathDistance(path3)
											end

											repeatCall()
										end)
									else
										repeatCall()
									end
								end)
							else
								playerToDestinationDist = self:calPathDistance(path)

								repeatCall()
							end
						end
					end)
				end
			end
		end)
	end

	mainCall()
end

function MapSystem:onDrawNavEffLine(info)
	self:setTrackPathStart("nav", info and info.path and info.overrideStartPosInfo and info.overrideStartPosInfo.startSpawnerId or nil, info and info.sceneId)

	if not info or not info.path then
		self:clearTrackSelectStart()
		self:clearTrackCameraLock()
		pg.global.ui.map:drawNavEffLine(info)

		return
	end

	if info.isInner then
		return
	end

	local startInfo = info.overrideStartPosInfo

	if startInfo and startInfo.startSpawnerId and startInfo.startSpawnerType and info.trackId then
		self:setTrackSelectStart(info.trackId, startInfo.startSpawnerId, startInfo.startSpawnerType, info.sceneId)
	else
		self:clearTrackSelectStart(info.trackId)
	end

	if info.duplicateCall then
		return
	end

	if not startInfo or not startInfo.startSpawnerId then
		self:clearTrackCameraLock()

		if pg.global.ui:checkUIVisible(UIConst.UI_ID_MAP) then
			pg.global.ui.map:centralizeMark("BtnMine")
			pg.global.ui.map:drawNavEffLine(info)

			return
		end
	else
		self:setTrackCameraLock(startInfo.startSpawnerId, startInfo.startSpawnerType, info.sceneId)

		if pg.global.ui:checkUIVisible(UIConst.UI_ID_MAP) then
			if not pg.global.ui.map.markCaches then
				return
			end

			local mark = pg.global.ui.map.markCaches[startInfo.startSpawnerId]

			pg.global.ui.map:focusMark({
				string.format("mark_%s_%s", startInfo.startSpawnerType, startInfo.startSpawnerId),
				nil,
				true,
				function()
					pg.global.ui.map:drawNavEffLine(info, mark and mark.button)
				end
			})

			return
		end

		self._keepingTrackCameraLock = true

		self:openMapAndLocateMark(info.sceneId, startInfo.startSpawnerType, startInfo.startSpawnerId, nil, nil, function()
			return
		end)

		self._keepingTrackCameraLock = false
	end
end

function MapSystem:calDestinationPosition(oriEndPos)
	local sceneId = pg.me.space.sceneId
	local playerInIsolatedIsland = Utils.checkInSpecificAreaRange(sceneId, pg.me:getPosition())
	local endInIsolatedIsland = Utils.checkInSpecificAreaRange(sceneId, oriEndPos)

	if playerInIsolatedIsland then
		if endInIsolatedIsland then
			return false, nil, oriEndPos, nil
		else
			local mark = AreaNavTransitData[playerInIsolatedIsland].exit
			local markAlter = AreaNavTransitData[playerInIsolatedIsland].entry[SceneUtils.getMainSceneId(sceneId)]

			return true, self.sceneMarkPointData[mark].markPosition, oriEndPos, self.sceneMarkPointData[markAlter].markPosition
		end
	elseif endInIsolatedIsland then
		local mark = AreaNavTransitData[endInIsolatedIsland].entry[SceneUtils.getMainSceneId(sceneId)]
		local markAlter = AreaNavTransitData[endInIsolatedIsland].exit

		return true, self.sceneMarkPointData[mark].markPosition, oriEndPos, self.sceneMarkPointData[markAlter].markPosition
	else
		return false, nil, oriEndPos, nil
	end
end

function MapSystem:calPathDistance(path)
	return MapHelper.calPathDistance(path)
end

function MapSystem:trackDiffSceneMark(sceneId, spawnerId, markInfo, cb)
	local pos = markInfo and markInfo.markPosition or nil
	local replaceIcon = markInfo and markInfo.replaceIcon or nil
	local trackSceneId = self:convertSceneId(markInfo.sceneId or markInfo.realSceneId or sceneId)

	self:storeTrackMarks(spawnerId, trackSceneId, markInfo.markType, pos, replaceIcon)

	local ret = {}
	local aroundTeleportMarkIds = {}
	local sceneIds = {}

	sceneIds[#sceneIds + 1] = markInfo.realSceneId

	local mainSceneId = SceneUtils.getMainSceneId(markInfo.realSceneId)

	if SceneSeamlessData[mainSceneId] and SceneSeamlessData[mainSceneId].seamlessGroup then
		for seamlessId, _ in pairs(SceneSeamlessData[mainSceneId].seamlessGroup) do
			sceneIds[#sceneIds + 1] = seamlessId
		end
	end

	for _, seamlessId in pairs(sceneIds) do
		self:getSceneMarkInfoByMarkId(seamlessId)
	end

	for _, seamlessId in pairs(sceneIds) do
		self:getSceneMarkInfoByMarkId(seamlessId)

		for markId, markInfo1 in pairs(self.cacheAllSceneMarkPointData[seamlessId]) do
			local defaultData = markInfo1.markConfigId and DefaultMapMarkData[markInfo1.markConfigId]

			if (markInfo1.infoPage == 2 or defaultData and defaultData.infoPage == 2) and markInfo1.ShoworNot == 1 and self:getMarkStatus(markId, markInfo1.markType, markInfo1.realSceneId) > Const.MAP_MARK_STATUS_LOCKED then
				local dist = Vector3.Distance(pos, markInfo1.markPosition)

				if dist <= MapSystem.TRANSMIT_SEARCH_DISTANCE then
					local startInIsolatedIsland = Utils.checkInSpecificAreaRange(sceneId, markInfo1.markPosition)
					local endInIsolatedIsland = Utils.checkInSpecificAreaRange(sceneId, pos)
					local areaInfo = {}

					if startInIsolatedIsland then
						if endInIsolatedIsland then
							areaInfo = {
								inDiffArea = false,
								oriEndPos = pos
							}
						else
							local mark = AreaNavTransitData[startInIsolatedIsland].exit
							local markAlter = AreaNavTransitData[startInIsolatedIsland].entry[SceneUtils.getMainSceneId(sceneId)]

							areaInfo = {
								inDiffArea = true,
								isolatedIslandLinkPos = self:getMarkInfoFromAllCacheData(mark).markPosition,
								oriEndPos = pos,
								isolatedIslandLinkPosAlter = self:getMarkInfoFromAllCacheData(markAlter).markPosition
							}
						end
					elseif endInIsolatedIsland then
						local mark = AreaNavTransitData[endInIsolatedIsland].entry[SceneUtils.getMainSceneId(sceneId)]
						local markAlter = AreaNavTransitData[endInIsolatedIsland].exit

						areaInfo = {
							inDiffArea = true,
							isolatedIslandLinkPos = self:getMarkInfoFromAllCacheData(mark).markPosition,
							oriEndPos = pos,
							isolatedIslandLinkPosAlter = self:getMarkInfoFromAllCacheData(markAlter).markPosition
						}
					else
						areaInfo = {
							inDiffArea = false,
							oriEndPos = pos
						}
					end

					aroundTeleportMarkIds[#aroundTeleportMarkIds + 1] = {
						markId = markId,
						markInfo = markInfo1,
						areaInfo = areaInfo
					}
				end
			end
		end
	end

	local function repeatCall()
		local first = MapHelper.popFirstElement(aroundTeleportMarkIds)

		if first then
			local startPos = {
				first.markInfo.markPosition[1],
				first.markInfo.markPosition[2],
				first.markInfo.markPosition[3]
			}

			if not first.endPos then
				if cb then
					cb(false)
				end
			else
				NavMeshServiceUtils.findPath(self:convertSceneId(markInfo.realSceneId), startPos, {
					{
						first.endPos[1],
						first.endPos[2],
						first.endPos[3]
					}
				}, function(aiConstReqState, path)
					if (NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState) or aiConstReqState == AiConst.AUTO_PATH_REQ_STATE.SceneIdNotMatch) and path then
						ret.sceneId = sceneId
						ret.path = path
						ret.startSpawnerId = first.markId

						self:setTrackPathStart(spawnerId, first.markId, sceneId)

						if first.markInfo and first.markInfo.markType then
							self:setTrackCameraLock(first.markId, first.markInfo.markType, sceneId)
						end

						if cb then
							cb(ret)
						end
					else
						repeatCall()
					end
				end)
			end
		elseif cb then
			cb(false)
		end
	end

	if not next(aroundTeleportMarkIds) then
		if cb then
			cb(false)
		end
	else
		local callCount = 0

		for i = 1, #aroundTeleportMarkIds do
			NavMeshServiceUtils.findPath(self:convertSceneId(markInfo.realSceneId), {
				aroundTeleportMarkIds[i].markInfo.markPosition[1],
				aroundTeleportMarkIds[i].markInfo.markPosition[2],
				aroundTeleportMarkIds[i].markInfo.markPosition[3]
			}, {
				{
					pos[1],
					pos[2],
					pos[3]
				}
			}, function(aiConstReqState1, path1)
				if not aroundTeleportMarkIds[i].areaInfo.inDiffArea and (NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState1) or aiConstReqState1 == AiConst.AUTO_PATH_REQ_STATE.SceneIdNotMatch) and path1 then
					aroundTeleportMarkIds[i].realDist = self:calPathDistance(path1)
					aroundTeleportMarkIds[i].endPos = pos
					callCount = callCount + 1

					if callCount >= #aroundTeleportMarkIds then
						table.sort(aroundTeleportMarkIds, function(a, b)
							return a.realDist < b.realDist
						end)
						repeatCall()
					end
				elseif not aroundTeleportMarkIds[i].areaInfo.inDiffArea then
					aroundTeleportMarkIds[i].realDist = math.maxInt
					callCount = callCount + 1

					if callCount >= #aroundTeleportMarkIds then
						table.sort(aroundTeleportMarkIds, function(a, b)
							return a.realDist < b.realDist
						end)
						repeatCall()
					end
				else
					NavMeshServiceUtils.findPath(self:convertSceneId(markInfo.realSceneId), {
						aroundTeleportMarkIds[i].markInfo.markPosition[1],
						aroundTeleportMarkIds[i].markInfo.markPosition[2],
						aroundTeleportMarkIds[i].markInfo.markPosition[3]
					}, {
						{
							aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPos[1],
							aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPos[2],
							aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPos[3]
						}
					}, function(aiConstReqState2, path2)
						if (NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState2) or aiConstReqState2 == AiConst.AUTO_PATH_REQ_STATE.SceneIdNotMatch) and path2 then
							aroundTeleportMarkIds[i].realDist = self:calPathDistance(path2)
							aroundTeleportMarkIds[i].endPos = aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPos

							NavMeshServiceUtils.findPath(self:convertSceneId(markInfo.realSceneId), {
								aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPosAlter[1],
								aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPosAlter[2],
								aroundTeleportMarkIds[i].areaInfo.isolatedIslandLinkPosAlter[3]
							}, {
								{
									pos[1],
									pos[2],
									pos[3]
								}
							}, function(aiConstReqState3, path3)
								if (NavMeshServiceUtils.isResponseStateSuccess(aiConstReqState3) or aiConstReqState3 == AiConst.AUTO_PATH_REQ_STATE.SceneIdNotMatch) and path3 then
									aroundTeleportMarkIds[i].realDist = aroundTeleportMarkIds[i].realDist + self:calPathDistance(path3)
								else
									aroundTeleportMarkIds[i].realDist = math.maxInt
								end

								callCount = callCount + 1

								if callCount >= #aroundTeleportMarkIds then
									table.sort(aroundTeleportMarkIds, function(a, b)
										return a.realDist < b.realDist
									end)
									repeatCall()
								end
							end)
						else
							aroundTeleportMarkIds[i].realDist = math.maxInt
							callCount = callCount + 1

							if callCount >= #aroundTeleportMarkIds then
								table.sort(aroundTeleportMarkIds, function(a, b)
									return a.realDist < b.realDist
								end)
								repeatCall()
							end
						end
					end)
				end
			end)
		end
	end
end

function MapSystem:isContainShowQuestTagMarkId(questId, spawnerId)
	for i, v in pairs(self.sceneMarkQuestOverlapPoint) do
		if questId == i then
			for j, k in pairs(v) do
				if k.spawnerId == spawnerId then
					return true
				end
			end
		end
	end

	return false
end

function MapSystem:_getQuestAssocSpawner2Mark()
	if self._questAssocSpawner2MarkDirty or self._questAssocSpawner2Mark == nil then
		local map = {}
		local questMarkById = {}

		if self.sceneMarkQuestPointData then
			for _, questMark in pairs(self.sceneMarkQuestPointData) do
				local id = QuestUtils.getCombinedId(questMark.questId, questMark.objId)

				questMarkById[id] = questMark
			end
		end

		if self.sceneMarkPointDataOverlap then
			for spawnerId, owner in pairs(self.sceneMarkPointDataOverlap) do
				local id = QuestUtils.getCombinedId(owner.questId, owner.objId)

				map[spawnerId] = questMarkById[id]
			end
		end

		self._questAssocSpawner2Mark = map
		self._questAssocSpawner2MarkDirty = false
	end

	return self._questAssocSpawner2Mark
end

function MapSystem:getValidQuestAssociationMarkData(spawnerId, questMark)
	local markData = self.sceneMarkPointData and self.sceneMarkPointData[spawnerId]

	if markData == nil or markData.markType == Const.MAP_MARK_CLUE or questMark == nil then
		return nil
	end

	if markData.ShoworNot ~= 1 and markData.OnlyShowInMinimapResizeArea ~= 1 then
		return nil
	end

	local source = QuestUtils.getQuestAssociationSpawnerSource(questMark.questId, questMark.objId, spawnerId)

	if source == QuestUtils.QUEST_POI_ASSOCIATION_SOURCE.NONE then
		return nil
	end

	if source == QuestUtils.QUEST_POI_ASSOCIATION_SOURCE.TARGET_ENTITY then
		local ownerInfo = markData.ownerInfo

		if ownerInfo == nil or ownerInfo[1] ~= "entity" or tonumber(ownerInfo[2]) ~= spawnerId then
			return nil
		end
	end

	return markData
end

function MapSystem:getQuestMarkByAssocSpawnerId(spawnerId)
	local map = self:_getQuestAssocSpawner2Mark()

	return map and map[spawnerId] or nil
end

function MapSystem:_insertSceneMarkOverlapEntry(spawnerId, markPointData, questMark)
	if self.sceneMarkQuestOverlapPoint[questMark.questId] == nil then
		self.sceneMarkQuestOverlapPoint[questMark.questId] = {}
	end

	local temp = {}

	temp.spawnerId = spawnerId
	temp.addQuestTagId = questMark.questId
	temp.objId = questMark.objId
	temp.addQuestTagShow = false

	if self:isEnabledByFilter(self.mainSceneId, markPointData.markConfigId, markPointData.markStatus, spawnerId, {
		finishStateAlwaysShow = markPointData.finishStateAlwaysShow
	}) then
		temp.addQuestTagShow = true
	end

	table.insert(self.sceneMarkQuestOverlapPoint[questMark.questId], temp)

	if not self.sceneMarkPointDataOverlap[spawnerId] then
		self.sceneMarkPointDataOverlap[spawnerId] = {
			questId = questMark.questId,
			objId = questMark.objId,
			markType = markPointData.markType
		}
		self._questAssocSpawner2MarkDirty = true
	end
end

function MapSystem:addSceneMarkQuestOverlap(questMark)
	if not questMark or not questMark.questId then
		return
	end

	if not self.sceneMarkPointData then
		return
	end

	self.sceneMarkQuestOverlapPoint = self.sceneMarkQuestOverlapPoint or {}
	self.sceneMarkPointDataOverlap = self.sceneMarkPointDataOverlap or {}

	local overlapList = self.sceneMarkQuestOverlapPoint[questMark.questId]

	if overlapList then
		for _, entry in pairs(overlapList) do
			if entry.objId == questMark.objId then
				return
			end
		end
	end

	local candidateIds = QuestUtils.getQuestAssociationSpawnerIds(questMark.questId, questMark.objId)

	for i = 1, #candidateIds do
		local spawnerId = candidateIds[i]
		local markPointData = self:getValidQuestAssociationMarkData(spawnerId, questMark)

		if markPointData and not self.sceneMarkPointDataOverlap[spawnerId] then
			self:_insertSceneMarkOverlapEntry(spawnerId, markPointData, questMark)
		end
	end
end

function MapSystem:removeSceneMarkQuestOverlap(questId, objId)
	if not questId then
		return
	end

	if not self.sceneMarkQuestOverlapPoint or not self.sceneMarkPointDataOverlap then
		return
	end

	local overlapList = self.sceneMarkQuestOverlapPoint[questId]

	if overlapList == nil then
		return
	end

	local freedSpawners = {}

	for i = #overlapList, 1, -1 do
		local entry = overlapList[i]

		if objId == nil or entry.objId == objId then
			local sid = entry.spawnerId

			freedSpawners[sid] = true

			local owner = self.sceneMarkPointDataOverlap[sid]

			if owner and owner.questId == questId and (objId == nil or owner.objId == objId) then
				self.sceneMarkPointDataOverlap[sid] = nil
				self._questAssocSpawner2MarkDirty = true
			end

			table.remove(overlapList, i)
		end
	end

	if #overlapList == 0 then
		self.sceneMarkQuestOverlapPoint[questId] = nil
	end

	if self.sceneMarkPointData and self.sceneMarkQuestPointData then
		for sid in pairs(freedSpawners) do
			if not self.sceneMarkPointDataOverlap[sid] then
				for _, qm in pairs(self.sceneMarkQuestPointData) do
					local markPointData = self:getValidQuestAssociationMarkData(sid, qm)

					if markPointData then
						self:_insertSceneMarkOverlapEntry(sid, markPointData, qm)

						break
					end
				end
			end
		end
	end
end

function MapSystem:populateSceneMarkPointOverlap()
	if not self.sceneMarkPointData or not self.sceneMarkQuestPointData then
		return
	end

	self.sceneMarkQuestOverlapPoint = {}
	self.sceneMarkPointDataOverlap = {}
	self._questAssocSpawner2MarkDirty = true

	for _, questMark in pairs(self.sceneMarkQuestPointData) do
		self:addSceneMarkQuestOverlap(questMark)
	end
end

function MapSystem:isContainMarkSpawnerId(questId, objId)
	for i, v in pairs(self.sceneMarkPointDataOverlap) do
		if questId == v.questId and (objId == nil or objId == v.objId) then
			return i, true, v
		end
	end

	return nil, false, nil
end

function MapSystem:getContainMarkSpawnerId(spawnerId)
	return self.sceneMarkPointDataOverlap and self.sceneMarkPointDataOverlap[spawnerId]
end

function MapSystem:getQuestTagRelateMarkPosition(questId, objId)
	local spawnerId, isSpawnerId = self:isContainMarkSpawnerId(questId, objId)

	if not isSpawnerId or not spawnerId then
		return nil
	end

	local markInfo = self:getMarkInfo(spawnerId)

	if markInfo and markInfo.markPosition then
		return markInfo.markPosition
	end

	return nil
end

function MapSystem:isShowQuestTagMark(questId, objId)
	local num = 0

	for i, v in pairs(self.sceneMarkQuestOverlapPoint) do
		if questId == i then
			for j, k in pairs(v) do
				if (objId == nil or objId == k.objId) and k.addQuestTagShow then
					num = num + 1
				end
			end
		end
	end

	return num > 0
end

function MapSystem:setSceneMarkQuestPointDataFiler(pointData, flag)
	for i, v in pairs(self.sceneMarkQuestOverlapPoint) do
		if pointData then
			for j, k in pairs(v) do
				if pointData.spawnerId and k.spawnerId == pointData.spawnerId then
					self.sceneMarkQuestOverlapPoint[k.addQuestTagId][j].addQuestTagShow = flag
				end
			end
		end
	end
end

function MapSystem:grabEggSettlementOpen(sceneId, path, cb)
	pg.global.ui:open(UIConst.UI_ID_MAP, nil, function()
		pg.global.ui.map:grabEggSettlementOpen(sceneId, path, cb)
	end)
end

function MapSystem:grabEggSettlementClose()
	if pg.global.ui:checkUIVisible(UIConst.UI_ID_MAP) then
		pg.global.ui.map:grabEggSettlementClose()
	end
end

function MapSystem:getCountryAreaUnlockDict()
	return MapHelper.getCountryAreaUnlockDict()
end

local function getMapAreaFilterKey(mainType)
	local key = ClientConst.PrefKey.MapAreaFilterFlagKey .. tostring(pg.me.uid)

	if mainType ~= nil then
		key = key .. "_QuestTab_" .. tostring(mainType)
	end

	return key
end

local function getMapAreaFilterInitializedKey(mainType)
	return getMapAreaFilterKey(mainType) .. "_Initialized"
end

function MapSystem:saveMapAreaSelectedSetting(selecedAreaIds, mainType)
	local prefs = pg.global.prefsCacheUtils
	local flagStr = MapHelper.serializeMapAreaSetting(selecedAreaIds)

	prefs:setString(getMapAreaFilterKey(mainType), flagStr)

	if mainType ~= nil then
		prefs:setString(getMapAreaFilterInitializedKey(mainType), "1")
	end
end

function MapSystem:getMapAreaSelectedSetting(mainType)
	local prefs = pg.global.prefsCacheUtils
	local key = getMapAreaFilterKey(mainType)
	local flagStr = prefs:getString(key, "")

	if mainType ~= nil then
		local initializedKey = getMapAreaFilterInitializedKey(mainType)
		local initialized = prefs:getString(initializedKey, "")

		if initialized ~= "1" then
			flagStr = prefs:getString(getMapAreaFilterKey(nil), "")

			prefs:setString(key, flagStr)
			prefs:setString(initializedKey, "1")
		end
	end

	return MapHelper.deserializeMapAreaSetting(flagStr)
end

function MapSystem:forceShowHudMarkTraceIfCurrentSceneNoMapRes(markPosition, markIcon, id, show)
	if pg.me == nil or pg.me.space == nil then
		return
	end

	if pg.game.map:checkValidScene(pg.game.map:convertSceneId(pg.me.space.sceneId)) then
		return
	end

	local mapMarkTipComponent = pg.global.ui.hatredArrowTip.mapMarkTipComponent

	if not mapMarkTipComponent then
		return
	end

	mapMarkTipComponent:forceShowHudMark(markPosition, markIcon, id, show)
end

function MapSystem:openMapAndTraceToHomelandPortal(facilityId, markIcon, cb)
	if not pg.space:isHomeland() then
		if not self:checkValidScene(self:convertSceneId(pg.me.space.sceneId)) then
			pg.global.showBubbleMessageById(2126)

			return
		end

		if not pg.me or not pg.me.curCampStaticId or pg.me.curCampStaticId == 0 then
			return
		end

		self:openMapAndLocateMark(3000, Const.MAP_MARK_HOME_CAMP, pg.me.curCampStaticId, true, nil, cb, true)

		self.homelandHUDMarkTraceFlag = {
			facilityId = facilityId,
			markIcon = markIcon
		}
	else
		self:homelandHUDMarkTrace(facilityId, markIcon)
	end
end

function MapSystem:getClosestHomelandFacilityPosition(facilityId)
	if not pg.space or not pg.space.ornament or not pg.game.home then
		return nil
	end

	local closestDistance = math.maxFloat
	local targetPos
	local playerPos = pg.me:getPosition()

	for _, ornamentInfo in pairs(pg.space.ornament) do
		if ornamentInfo.homeId == facilityId then
			local facilityPos = pg.game.home:getWorldPosition(ornamentInfo.areaId, ornamentInfo:getPosition())
			local distance = Vector3.Distance(playerPos, facilityPos)

			if distance < closestDistance then
				closestDistance = distance
				targetPos = facilityPos
			end
		end
	end

	return targetPos
end

function MapSystem:homelandHUDMarkTrace(facilityId, markIcon)
	if not pg.space:isHomeland() then
		return
	end

	local targetPos = self:getClosestHomelandFacilityPosition(facilityId)

	if not targetPos then
		return
	end

	self:forceShowHudMarkTraceIfCurrentSceneNoMapRes(targetPos, markIcon, facilityId, true)
	pg.game.navEffect:path(pg.space.sceneId, targetPos, facilityId)

	if self.homelandTimer then
		self:killTimer(self.homelandTimer)

		self.homelandTimer = nil
	end

	self.homelandTimer = self:startTimer(function()
		local playerPos1 = pg.me:getPosition()
		local dis = Vector3.Distance(playerPos1, targetPos)

		if dis < 5 then
			self:forceShowHudMarkTraceIfCurrentSceneNoMapRes(nil, nil, facilityId, false)
			pg.game.navEffect:unPath(facilityId)
			pg.global.showBubbleMessageById(2124)

			if self.homelandTimer then
				self:killTimer(self.homelandTimer)

				self.homelandTimer = nil
			end
		end
	end, 1, true)
end

function MapSystem:traceSelfHomeCar(posType, markIcon, data, cb)
	if not pg.me.isHomeCampUnlocked then
		pg.global.showBubbleMessageById(NoticeDef.HOME_CAR_CAMP_NOT_UNLOCKED)

		return
	end

	if posType == 5 and not self:_isHomeCampPumpkinSeasonReady() then
		pg.global.showBubbleMessageById(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)

		return
	end

	local needTeleport = data and data.teleportDirect == 1

	if not self:_isInSelfHomeCamp() then
		if not needTeleport then
			return
		end

		local function beginTeleport()
			self:_setupHomeCampTraceInfo(posType, markIcon, data, cb)

			self.pendingHomeCampTrace = true

			self:_teleportToSelfHomeCampForTrace()
		end

		if data.confirmTitle and data.confirmTxt then
			ClientUtils.showConfirmRaw(pg.getGameString(data.confirmTitle), pg.getGameString(data.confirmTxt), beginTeleport)
		else
			beginTeleport()
		end

		return
	end

	self:_setupHomeCampTraceInfo(posType, markIcon, data, cb)
	self:updateHomeCampMark(cb)
end

function MapSystem:_teleportToSelfHomeCampForTrace()
	if pg.space and pg.space:isHomeland() and pg.me:isInSelfHomeland() then
		ClientUtils.playTeleportDissolveEffectAndTeleportByFunc(function()
			pg.me:serverMsg("RPC_CS_ReqEnterSelfHomeCamp")
		end)

		return
	end

	if pg.space and pg.space:isHomeCamp() then
		pg.me:serverMsg("RPC_CS_ReqEnterSelfHomeCamp")

		return
	end

	local uid = pg.me.uid

	pg.me:queryHomeBasicInfo(uid, function(homeUnlocked, syncInfo, homelandKey, homeCampKey)
		if not homeCampKey or homeCampKey == "" then
			self:clearPendingHomeCampTrace()
			pg.global.showBubbleMessage(NoticeDef.HOME_CAR_CANNOT_TELEPORT)

			return
		end

		ClientUtils.playTeleportDissolveEffectAndTeleportByFunc(function()
			pg.me:enterHomeCamp(homeCampKey, uid)
		end)
	end)
end

function MapSystem:_trackHomeCampGroundLine(sceneId, targetPos, traceId)
	if not sceneId or not targetPos or not traceId or not pg.game or not pg.game.navEffect then
		return
	end

	local dynamic = self:isMarkTrackDynamic(traceId)
	local isDiffArea, isolatedIslandLinkPos, oriEndPos, isolatedIslandLinkPosAlter = self:calDestinationPosition(targetPos)

	self:compareDistanceAtPlayerPos(isDiffArea, oriEndPos, isolatedIslandLinkPos, sceneId, function(overrideStartPosInfo)
		if not pg.game or not pg.game.navEffect or not overrideStartPosInfo then
			return
		end

		pg.game.navEffect:trackPath({
			sceneId = sceneId,
			trackId = traceId,
			fallbackEndPos = overrideStartPosInfo.endPos,
			trackType = dynamic and Const.MAP_MARK_TRACK_TYPE.DYNAMIC or Const.MAP_MARK_TRACK_TYPE.STATIC,
			overrideStartPosInfo = overrideStartPosInfo,
			isolatedIslandLinkPos = isolatedIslandLinkPos
		})
	end, isolatedIslandLinkPosAlter)
end

function MapSystem:updateHomeCampMark(cb, traceByQuestNav)
	if not pg.me or not pg.me.space or not self.traceCampInfo then
		return
	end

	cb = cb or self.traceCampInfo.cb

	local posType = self.traceCampInfo.posType

	if posType == 5 and not self:_isHomeCampPumpkinSeasonReady() then
		self:clearPendingHomeCampTrace()

		return
	end

	local campStaticId = pg.me.curCampStaticId
	local curCampCarId = pg.me:getSelfHomeCampPlaceId()

	if posType ~= 5 and (not curCampCarId or curCampCarId == 0) then
		return
	end

	local buttonTxt = self.traceCampInfo.buttonTxt
	local traceId = math.abs(tonumber(buttonTxt) or 1)
	local skipKey = posType == 5 and (campStaticId or 0) or curCampCarId

	if self.curTraceCampCarId == skipKey and self.tempMarkPointData and self.tempMarkPointData[traceId] then
		return
	end

	local posId

	if posType == 5 then
		local hcdd = campStaticId and HomeCampData[campStaticId]

		posId = hcdd and hcdd.pumpkinPosition
	else
		local campCarData = HomeCampCarData[curCampCarId]

		if not campCarData then
			return
		end

		if posType == 1 then
			posId = campCarData.boardPosition
		elseif posType == 2 then
			posId = campCarData.ornamentCenter
		elseif posType == 3 then
			posId = campCarData.carPosition
		elseif posType == 4 then
			posId = campCarData.carPosition
		end
	end

	if not posId then
		return
	end

	local sceneId = campStaticId and HomeLandUtils.getHomeCampMainSceneId(campStaticId) or SceneUtils.getMainSceneId(pg.me.space.sceneId)
	local dstPos, dstRot = SceneUtils.getCommonBasicsPosition(sceneId, posId)

	if not dstPos then
		self.curTraceCampCarId = nil

		return
	end

	if posType == 4 then
		local offsetPos = HomelandConfigData.carInteractOffset or Const.HOME_CAMP_CAR_INTERACT_OFFSET

		dstPos = dstPos + dstRot:MulVec3(Vector3(offsetPos[1], offsetPos[2], offsetPos[3]))
	end

	local extraParam = {
		dontOpenMap = true,
		navPath = true
	}

	self.curTraceCampCarId = skipKey

	local targetPos = {
		dstPos[1],
		dstPos[2] + 0.2,
		dstPos[3]
	}
	local showTrace = self.traceCampInfo.showTrace and self.traceCampInfo.showTrace == 1

	if traceByQuestNav then
		self:openMapAndLocateTempMark(sceneId, targetPos[1], targetPos[2], targetPos[3], nil, traceId, nil, showTrace, {
			dontOpenMap = true
		})

		local markInfo = self:getMarkInfo(traceId)

		self:unStoreTrackMarks(traceId)
		self:storeTrackMarks(traceId, self.mainSceneId, Const.MAP_MARK_COUSTOM_TRACE, markInfo and markInfo.markPosition or targetPos, markInfo and markInfo.replaceIcon)
		self:_trackHomeCampGroundLine(sceneId, targetPos, traceId)
		self:startClueSeekArriveCheck(traceId, targetPos)

		if cb then
			cb()
		end

		return true
	end

	self:openMapAndLocateTempMark(sceneId, targetPos[1], targetPos[2], targetPos[3], nil, traceId, cb, self.traceCampInfo.showTrace and self.traceCampInfo.showTrace == 1, extraParam)

	return true
end

function MapSystem:dealWithHomelandSceneLoaded()
	if self.homelandTimer then
		self:killTimer(self.homelandTimer)

		self.homelandTimer = nil
	end

	if self.homelandHUDMarkTraceFlag then
		self:homelandHUDMarkTrace(self.homelandHUDMarkTraceFlag.facilityId, self.homelandHUDMarkTraceFlag.markIcon)

		self.homelandHUDMarkTraceFlag = nil
	end
end

function MapSystem:setClueSeekTeleportTrace(dstScene, data)
	self.clueSeekTeleportTraceFlag = {
		dstScene = dstScene,
		data = data
	}
end

function MapSystem:getClueSeekTargetPos(data)
	if data.type == LuaUIUtils.ITEM_SOURCE_TYPE_MAP_POS then
		return data.sourcePosition
	elseif data.type == LuaUIUtils.ITEM_SOURCE_TYPE_MAP_MARK and data.sourceMarkPoint then
		local markInfos = SceneUtils.getSceneTargetPositionData(self.sceneId)
		local markInfo = markInfos and markInfos[data.sourceMarkPoint[1]]
		local markPos = markInfo and markInfo.position

		return markPos and {
			markPos[1],
			markPos[2],
			markPos[3]
		}
	elseif data.type == LuaUIUtils.ITEM_SOURCE_HOMELAND_FACILITIES and data.sourceFacilities then
		local facilityId = data.sourceFacilities[1]
		local targetPos = self:getClosestHomelandFacilityPosition(facilityId)

		return targetPos and {
			targetPos.x,
			targetPos.y,
			targetPos.z
		}
	end

	return nil
end

function MapSystem:dealWithClueSeekTeleportTrace()
	local flag = self.clueSeekTeleportTraceFlag

	if not flag then
		return
	end

	self.clueSeekTeleportTraceFlag = nil

	if self:convertSceneId(self.sceneId) ~= flag.dstScene then
		return
	end

	local data = flag.data
	local targetPos = self:getClueSeekTargetPos(data)

	if not targetPos then
		return
	end

	local markId = math.abs(data.buttonTxt or 1)

	QuestUtils.navigateToTarget({
		scene = self.sceneId,
		position = targetPos
	}, markId)
	self:startClueSeekArriveCheck(markId, targetPos)
end

function MapSystem:startClueSeekArriveCheck(markId, targetPos)
	if self.clueSeekArriveTimer then
		self:killTimer(self.clueSeekArriveTimer)

		self.clueSeekArriveTimer = nil
	end

	self.clueSeekArriveTimer = self:startTimer(function()
		local dis = Vector3.Distance(pg.me:getPosition(), targetPos)

		if dis < 5 then
			pg.game.navEffect:unPath(markId)

			if self.clueSeekArriveTimer then
				self:killTimer(self.clueSeekArriveTimer)

				self.clueSeekArriveTimer = nil
			end
		end
	end, 1, true)
end

function MapSystem:checkAtLeastOneLeylineTreeUnlocked()
	for largeBlockId, _ in pairs(MapAreaConfigData) do
		local leylineTreeData = self:checkBlockLeylineTreeUnlocked(largeBlockId)

		if leylineTreeData then
			return true
		end
	end

	return false
end

function MapSystem:tryBindEntityPosToMapMark(markId, entityId)
	if self.bindMap[markId] then
		return
	end

	self:bindEntityPosToMapMark(markId, entityId)
end

function MapSystem:bindEntityPosToMapMark(markId, entityId)
	local markInfo = self:getMarkInfo(markId)

	if not markInfo then
		return
	end

	self.bindMap[markId] = entityId

	local info = _mapMarkBindMessageInfo

	info.markId = markId
	info.entityId = entityId

	facade:SendMessageCommand(MessageName.ON_MAP_MARK_BIND_ENTITY, info)
end

function MapSystem:unbindEntityPosFromMapMark(markId, entityId)
	local boundEntityId = self.bindMap[markId]

	if not boundEntityId then
		return
	end

	if entityId ~= nil and boundEntityId ~= entityId then
		return
	end

	self.bindMap[markId] = nil

	local info = _mapMarkUnbindMessageInfo

	info.markId = markId
	info.entityId = boundEntityId

	facade:SendMessageCommand(MessageName.ON_MAP_MARK_UNBIND_ENTITY, info)
end

function MapSystem:GetCurrentBindMapMarkPos(markId)
	local pos = self:GetCurrentBindMapMarkPosOriginal(markId)

	if pos then
		local x, y = self:convertPos(pos[1], pos[3], self.mainSceneId, true)

		return x, y
	end
end

function MapSystem:GetCurrentBindMapMarkPosOriginal(markId)
	local bindMap = self.bindMap
	local entityId = bindMap[markId]

	return MapHelper.GetEntityPos(entityId)
end

function MapSystem:resolveDynamicMarkPosition(markData)
	local dynamicTrack = markData and markData.dynamicTrack

	if not dynamicTrack or not pg.me or not pg.me.space then
		return
	end

	if dynamicTrack.sourceSceneId ~= markData.realSceneId then
		dynamicTrack.sourceSceneId = markData.realSceneId
		dynamicTrack.targetMainSceneId = markData.realSceneId and self:convertSceneId(markData.realSceneId)
	end

	local targetMainSceneId = dynamicTrack.targetMainSceneId

	if targetMainSceneId and targetMainSceneId ~= self.mainSceneId then
		return
	end

	local frame = Time.luaFrameCount or 0

	if dynamicTrack.resolvedFrame == frame then
		return dynamicTrack.cachedPosition
	end

	dynamicTrack.resolvedFrame = frame

	local entity = dynamicTrack.runtimeEntityId and pg.getEntity(dynamicTrack.runtimeEntityId)

	if not entity then
		dynamicTrack.runtimeEntityId = nil

		local now = Time.realSecondCache or 0

		if now < dynamicTrack.nextResolveTime then
			dynamicTrack.cachedPosition = nil

			return
		end

		dynamicTrack.nextResolveTime = now + 1

		local entityId = pg.me.space:getEntityIdByStaticId(dynamicTrack.entityStaticId)

		if entityId then
			dynamicTrack.runtimeEntityId = entityId
			entity = pg.getEntity(entityId)
		end
	end

	dynamicTrack.cachedPosition = entity and MapHelper.GetEntityPos(dynamicTrack.runtimeEntityId, entity) or nil

	return dynamicTrack.cachedPosition
end

function MapSystem:isMarkTrackDynamic(markId)
	local markData = self:getMarkInfo(markId)

	return markData ~= nil and markData.trackType == Const.MAP_MARK_TRACK_TYPE.DYNAMIC
end

function MapSystem:getEffectiveMarkPos(markId, fallbackPos, markData)
	markData = markData or self:getMarkInfo(markId)

	local pos = self:resolveDynamicMarkPosition(markData)

	if pos then
		return pos
	end

	pos = self:GetCurrentBindMapMarkPosOriginal(markId)

	if pos then
		return pos
	end

	return markData and markData.markPosition or fallbackPos
end

function MapSystem:getDynamicTempMarkMapPos(markId, sceneId, fallbackPos, markData)
	local pos = self:getEffectiveMarkPos(markId, fallbackPos, markData)

	if not pos then
		return
	end

	markData = markData or self.tempMarkPointData[markId]

	local dynamicTrack = markData and markData.dynamicTrack
	local worldX, worldZ = pos[1], pos[3]

	if not dynamicTrack then
		return self:convertPos(worldX, worldZ, sceneId, true)
	end

	if dynamicTrack.mapPosWorldX == worldX and dynamicTrack.mapPosWorldZ == worldZ and dynamicTrack.mapPosSceneId == sceneId then
		return dynamicTrack.mapPosX, dynamicTrack.mapPosY
	end

	local x, y = self:convertPos(worldX, worldZ, sceneId, true)

	dynamicTrack.mapPosWorldX = worldX
	dynamicTrack.mapPosWorldZ = worldZ
	dynamicTrack.mapPosSceneId = sceneId
	dynamicTrack.mapPosX = x
	dynamicTrack.mapPosY = y

	return x, y
end

function MapSystem:dynamicTempMarkForeach(func, that)
	local markIds = self.dynamicTempMarkIds

	if not markIds or not next(markIds) then
		return
	end

	for markId in pairs(markIds) do
		func(that, markId)
	end
end

function MapSystem:BindMapForeach(func, that)
	local bindMap = self.bindMap

	if not next(bindMap) then
		return
	end

	for markId, entityId in pairs(bindMap) do
		func(that, markId, entityId)
	end
end

function MapSystem:setMapFogMaskStatus(sceneId, desiredCleanSmallArea)
	self.desiredCleanSmallArea[sceneId] = {}

	for _, smallAreaId in pairs(desiredCleanSmallArea) do
		table.insert(self.desiredCleanSmallArea[sceneId], smallAreaId)
	end
end

function MapSystem:clearMapFogMaskStatus(sceneId)
	self.desiredCleanSmallArea[sceneId] = nil
end

function MapSystem:setMapWarningAreaStatus(sceneId, desiredWarningSmallArea)
	self.desiredWarningSmallArea[sceneId] = {}

	for _, smallAreaId in pairs(desiredWarningSmallArea) do
		table.insert(self.desiredWarningSmallArea[sceneId], smallAreaId)
	end
end

function MapSystem:clearMapWarningAreaStatus(sceneId)
	self.desiredWarningSmallArea[sceneId] = nil
end

function MapSystem:displayMapNode(refKey, display)
	if not display then
		self.mapNodeDisplayStatus[refKey] = nil
	else
		self.mapNodeDisplayStatus[refKey] = true
	end

	if not pg.global.ui:checkUIVisible(UIConst.UI_ID_MAP) then
		return
	end

	local mapView = pg.global.ui.map.view

	if not mapView then
		return
	end

	mapView:displayUINode(refKey, display)
end

function MapSystem:teamMarkTrackUidsEqual(lhs, rhs)
	if lhs == rhs then
		return true
	end

	lhs = lhs or {}
	rhs = rhs or {}

	if #lhs ~= #rhs then
		return false
	end

	for i = 1, #lhs do
		if lhs[i] ~= rhs[i] then
			return false
		end
	end

	return true
end

function MapSystem:teamMarkPointDataEqual(currentMarkData, sceneId, markType, latestMarkData)
	if not currentMarkData then
		return false
	end

	local currentPos = currentMarkData.markPosition
	local latestPos = latestMarkData.pos

	if not currentPos or not latestPos then
		return false
	end

	return currentMarkData.realSceneId == sceneId and currentMarkData.markConfigId == markType and currentMarkData.markType == markType and currentMarkData.markIconIndex == latestMarkData.markIconIndex and currentPos[1] == latestPos[1] and currentPos[2] == latestPos[2] and currentPos[3] == latestPos[3] and currentMarkData.creatorUid == latestMarkData.creatorUid and currentMarkData.name == latestMarkData.name
end

function MapSystem:teamFixedMarkTrackMapEqual(lhs, rhs)
	if lhs == rhs then
		return true
	end

	lhs = lhs or {}
	rhs = rhs or {}

	for sceneId, lhsSceneMap in pairs(lhs) do
		local rhsSceneMap = rhs[sceneId]

		if not rhsSceneMap then
			return false
		end

		for dividingId, lhsTrackUids in pairs(lhsSceneMap) do
			if not self:teamMarkTrackUidsEqual(lhsTrackUids, rhsSceneMap[dividingId]) then
				return false
			end
		end

		for dividingId, _ in pairs(rhsSceneMap) do
			if lhsSceneMap[dividingId] == nil then
				return false
			end
		end
	end

	for sceneId, _ in pairs(rhs) do
		if lhs[sceneId] == nil then
			return false
		end
	end

	return true
end

function MapSystem:refreshTeamMarkPointData()
	local markChanged = false
	local selfTrackedMarkRemoved = false
	local teamInfo = pg.me:getShowTeamInfo()
	local teamMapMarkMap = teamInfo and teamInfo.teamMapMarkMap or {}
	local teamFixedMarkTrackMap = teamInfo and teamInfo.teamFixedMarkTrackMap or {}
	local allChildrenScenes = MapHelper.getAllChildrenScene(self.sceneId)
	local markType = Const.MAP_MARK_FAST_TARGET
	local latestTeamMarkMap = {}

	for _, sceneId in pairs(allChildrenScenes) do
		for genId, markData in pairs(teamMapMarkMap[sceneId] or EMPTY_TABLE) do
			latestTeamMarkMap[genId] = {
				sceneId = sceneId,
				markData = markData
			}
		end
	end

	for markId, currentMarkData in pairs(self.teamMarkPointData) do
		if not latestTeamMarkMap[markId] then
			local sceneTeamMarkMap = currentMarkData and teamMapMarkMap[currentMarkData.realSceneId]
			local markStillExists = sceneTeamMarkMap and sceneTeamMarkMap[markId]

			if teamInfo and pg.me:isInTeam() and not markStillExists and currentMarkData.creatorUid ~= pg.me.uid then
				local isSelfTrack = self:getTrackResultByUidList(currentMarkData.trackUids, pg.me.uid)

				if isSelfTrack then
					selfTrackedMarkRemoved = true
				end
			end

			self.teamMarkPointData[markId] = nil
			markChanged = true
		end
	end

	for markId, latestMarkInfo in pairs(latestTeamMarkMap) do
		local sceneId = latestMarkInfo.sceneId
		local markData = latestMarkInfo.markData
		local currentMarkData = self.teamMarkPointData[markId]
		local markBaseChanged = not self:teamMarkPointDataEqual(currentMarkData, sceneId, markType, markData)
		local trackChanged = currentMarkData and not self:teamMarkTrackUidsEqual(currentMarkData.trackUids, markData.trackUids)

		if markBaseChanged or trackChanged then
			self:addOrUpdateTempMark(sceneId, markData.pos[1], markData.pos[2], markData.pos[3], markId, markType, {
				markIconIndex = markData.markIconIndex,
				creatorUid = markData.creatorUid,
				trackUids = markData.trackUids,
				name = markData.name
			}, self.teamMarkPointData, true)

			if markBaseChanged then
				markChanged = true
			end
		end
	end

	if not self:teamFixedMarkTrackMapEqual(self.teamFixedMarkTrackMap, teamFixedMarkTrackMap) then
		self.teamFixedMarkTrackMap = Utils.deepCopyTable(teamFixedMarkTrackMap) or {}
	end

	if markChanged then
		facade:SendMessageCommand(MessageName.TEAM_MARK_CHANGE)
	end

	facade:SendMessageCommand(MessageName.TEAM_MARK_TRACK_CHANGE)

	if selfTrackedMarkRemoved then
		pg.global.showBubbleMessageById(NoticeDef.TEAM_TRACK_MARK_REMOVED)
	end
end

function MapSystem:getTrackResultByUidList(trackUids, selfUid)
	if not trackUids or not trackUids[1] then
		return false, nil
	end

	if selfUid == nil then
		return true, trackUids[1]
	end

	for _, uid in ipairs(trackUids) do
		if uid == selfUid then
			return true, trackUids[1]
		end
	end

	return false, nil
end

function MapSystem:isMarkTeamTrack(sceneId, spawnerId, anyMember)
	local teamInfo = pg.me:getShowTeamInfo()

	if not teamInfo then
		return false
	end

	local teamFixedMarkTrackMap = teamInfo.teamFixedMarkTrackMap

	if not teamFixedMarkTrackMap then
		return false
	end

	local selfUid

	if not anyMember then
		selfUid = pg.me.uid
	end

	local sceneFixedTrackMap = teamFixedMarkTrackMap[sceneId]
	local fixedTrackUids = sceneFixedTrackMap and sceneFixedTrackMap[spawnerId]
	local isTrack, firstTrackUid = self:getTrackResultByUidList(fixedTrackUids, selfUid)

	if isTrack then
		return true, firstTrackUid
	end

	local teamMapMarkMap = teamInfo.teamMapMarkMap

	if not teamMapMarkMap then
		return false
	end

	local markType = Const.MAP_MARK_FAST_TARGET
	local sceneTeamMarkMap = teamMapMarkMap[sceneId]

	if not sceneTeamMarkMap then
		return false, nil
	end

	for genId, markData in pairs(sceneTeamMarkMap) do
		local markId = tonumber(string.format("%s%s%s%s", sceneId, markType, markType, genId))

		if markId == spawnerId then
			return self:getTrackResultByUidList(markData.trackUids, selfUid)
		end
	end

	return false, nil
end

function MapSystem:getTrackInfo(sceneId, spawnerType, spawnerId)
	if spawnerType == Const.MAP_CONST.TYPE.FAST_TARGET then
		return false, nil
	end

	return self:isMarkTeamTrack(sceneId, spawnerId, true)
end

function MapSystem:clearAllMapNode()
	for refKey, _ in pairs(self.mapNodeDisplayStatus) do
		self.mapNodeDisplayStatus[refKey] = nil

		if pg.global.ui:checkUIVisible(UIConst.UI_ID_MAP) then
			local mapView = pg.global.ui.map.view

			if mapView then
				mapView:displayUINode(refKey, false)
			end
		end
	end
end

function MapSystem:showPetDistributionArea(petTemplateId, showTab, resetShowTab)
	if pg.me == nil or pg.me.space == nil then
		return
	end

	if not pg.game:checkModuleEnable(ClientConst.ModuleKey.Map) then
		return
	end

	self.activeDistributionPetTemplateId = petTemplateId

	local targetMap = self.mainSceneId

	if not self:checkValidScene(targetMap) then
		targetMap = ClientConst.SCENE_MAIN_SINGLE_WORLD
	end

	if pg.global.ui:checkUIShow(UIConst.UI_ID_MAP) then
		pg.global.ui.map:openDistributionMode(showTab, resetShowTab)
	else
		pg.global.ui:open(UIConst.UI_ID_MAP, {
			showDistribution = true,
			forceSceneId = targetMap,
			distributionShowTab = showTab,
			resetDistributionShowTab = resetShowTab
		})
	end
end

function MapSystem:addTempMarkToWhiteList(markId, sceneId, markType)
	local mapMarkStatusMap = pg.me:getSpaceOwnerMapMarkStatusMap() or pg.me.mapMarkStatusMap
	local markStatus = mapMarkStatusMap:getStatus(sceneId, markType, markId)

	if markStatus ~= Const.MAP_MARK_STATUS_HIDE then
		return
	end

	local _whiteListExcludeConfigIds = {
		[35] = true,
		[30] = true
	}

	if _whiteListExcludeConfigIds[Utils.getMarkConfigId(markId)] then
		return
	end

	if not self.whiteListTempMarkIds then
		self.whiteListTempMarkIds = {}
	end

	self.whiteListTempMarkIds[markId] = {
		sceneId = sceneId,
		markType = markType,
		tempStatus = Const.MAP_MARK_STATUS_LOCKED
	}

	pg.me:OnMapMarkStatusChange(sceneId, markType, markId, Const.MAP_MARK_STATUS_HIDE, Const.MAP_MARK_STATUS_LOCKED)
end

function MapSystem:removeTempMarkFromWhiteList(markId)
	if not self.whiteListTempMarkIds then
		return
	end

	if not self.whiteListTempMarkIds[markId] then
		return
	end

	self.whiteListTempMarkIds[markId] = nil
end

function MapSystem:getTempWhiteListMarkData(markId)
	if not self.whiteListTempMarkIds then
		return
	end

	return self.whiteListTempMarkIds[markId]
end

return MapSystem
