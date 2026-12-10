-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\MapModel.lua

local UIModel = require("Guis.UIModel")
local Const = require("Common.Const.Const")
local Class = require("Core.Framework.Class")
local LevelRewardLinkedData = require("Data.level_reward_linked_data")
local ChestData = require("Data.chest_data")
local DropData = require("Data.drop_data")
local PetData = require("Data.pet_data")
local GameplayTargetData = require("Data.gameplay_target_data")
local MapLevelConfigData = require("Data.map_level_config_data")
local MapLayerLevelData = require("Data.map_layer_level_data")
local MapLevelConfigLoadData = require("Data.map_level_config_load_data")
local SceneUtils = require("Common.Utils.SceneUtils")
local AddressDataConst = require("Const.AddressDataConst")
local MapFiltrateConfigData = require("Data.map_filtrate_config_data")
local DefaultMapMarkData = require("Data.default_map_mark_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ElementNameToId = require("Data.element_name_to_id")
local ClientUtils = require("Utils.ClientUtils")
local MapModel = Class.LightClass("MapModel", UIModel)
local Time = require("Core.Common.Time")
local MapOverlapScene = require("Data.map_overlap_scene")
local SceneData = require("Data.scene_data")
local NpcDuelData = require("Data.npc_duel_data")
local MapBlockConfigData = require("Data.map_block_config_data")
local SceneDistributeAreaData = require("Data.scene_distribute_area_data")
local MapUtils = require("Guis.Utils.MapUtils")
local MapAreaConfigData = require("Data.map_area_config_data")
local TeleportMarkEventData = require("Data.teleport_mark_event_data")
local MarkIdToNpcDuelIdData = require("Data.mark_id_to_npc_duel_id_data")
local UIConst = require("Const.UIConst")
local MapHelper = require("GameApp.Map.MapHelper")
local TimeUtils = require("Common.Utils.TimeUtils")
local PetResearchUtils = require("Guis.Utils.PetResearchUtils")
local NpcDuelSharedUtils = require("Common.Utils.NpcDuelSharedUtils")
local WeatherData = require("Data.weather_data")

MapModel.MAPS = {
	ARK = 501,
	IDYLL = 3000,
	IDYLL_WATER = 3003
}

local MARK_LAYER_STATE = UIConst.MAP_CONST.MARK_LAYER_STATE
local PET_SHOW_TAB = PetResearchUtils.PET_SHOW_TAB.FORM

function MapModel:refreshPetShowTab(curTab)
	PET_SHOW_TAB = curTab or PetResearchUtils.PET_SHOW_TAB.FORM
end

function MapModel:getPetShowTab()
	return PET_SHOW_TAB
end

function MapModel:getCurrencyDataList()
	local idList = {}

	if pg.me:checkFunctionUnlock("VITALITY") then
		table.insert(idList, Const.CommonEnergyType_Stamina)
	end

	local res = {}

	for i, id in ipairs(idList) do
		res[i] = {
			id = id,
			icon = LuaUIUtils.getIconByItemId(id),
			num = ClientUtils.getItemCountById(id, true)
		}
	end

	return res
end

function MapModel:getSpawnerIdByMarkName(markName)
	local arr = string.split(markName, "_")
	local spawnerId

	if #arr > 3 then
		spawnerId = arr[3]

		for i = 4, #arr do
			spawnerId = spawnerId .. "_" .. arr[i]
		end
	elseif MapHelper.IsPlayerRelationMark(tonumber(arr[2])) then
		spawnerId = arr[3]
	else
		spawnerId = tonumber(arr[3])
		spawnerId = spawnerId or arr[3]
	end

	return spawnerId
end

function MapModel:getCustomMarkName(id, sceneId)
	local customMarkGenId = MapHelper.getCustomMarkGenId(id, sceneId)

	if not customMarkGenId or not pg.me.customMapMarkMap[sceneId] then
		return pg.getGameString("CUSTOM_MARK")
	end

	local customMarkInfo = pg.me.customMapMarkMap[sceneId][customMarkGenId] or {}

	if string.isNilOrEmpty(customMarkInfo.name) then
		return pg.getGameString("CUSTOM_MARK")
	else
		return ClientTextUtils.removeRichText(pg.getLocalizationText(customMarkInfo.name))
	end
end

function MapModel:getLocationInfo(sceneId, markId, markConfigId)
	local rewardLinkedData = LevelRewardLinkedData[markId]

	if not rewardLinkedData then
		return {}
	end

	local helpID = rewardLinkedData.helpID
	local propertyOrNot = rewardLinkedData.PropertyOrNot
	local requirePet = rewardLinkedData.requirePet
	local requireSkill = rewardLinkedData.requireSkill
	local recommenSkill = rewardLinkedData.recommenSkill
	local recommendPet = rewardLinkedData.recommendPet
	local playerNum = rewardLinkedData.playerNum
	local cratesInfo
	local cratesInfoLink = rewardLinkedData.cratesInfoFromTarget

	if cratesInfoLink then
		local gameplayTargetData = GameplayTargetData[cratesInfoLink]

		if gameplayTargetData then
			cratesInfo = gameplayTargetData.chest
		end
	end

	local fightInfo = pg.game.map:isPOIPopupBelongsToFightType(sceneId, markId)
	local isFight, maxLevelRequire, propertyPrefer, entityId, idInType, extraProperties = fightInfo[1], fightInfo[2], fightInfo[3], fightInfo[4], fightInfo[5], fightInfo[6]
	local dungenLimit = 0

	if requirePet or requireSkill then
		dungenLimit = 1
		requirePet = {}

		for _, petTemplateId in pairs(rewardLinkedData.requirePet) do
			local pData = PetData[petTemplateId] or {}

			requirePet[#requirePet + 1] = {
				iconName = pData.iconName
			}
		end

		if requireSkill then
			requireSkill = {}

			for _, skillParamId in pairs(rewardLinkedData.requireSkill) do
				requireSkill[#requireSkill + 1] = {
					skillParamId = skillParamId
				}
			end
		end
	end

	if propertyOrNot == 1 and isFight and maxLevelRequire and propertyPrefer or recommenSkill then
		dungenLimit = 2

		if recommenSkill then
			recommenSkill = {}

			for _, skillParamId in pairs(rewardLinkedData.recommenSkill) do
				recommenSkill[#recommenSkill + 1] = {
					skillParamId = skillParamId
				}
			end
		end
	end

	if dungenLimit == 0 then
		return {
			helpID = helpID,
			dungenLimit = dungenLimit,
			playerNum = playerNum,
			cratesInfo = cratesInfo,
			entityId = entityId,
			idInType = idInType,
			markConfigId = markConfigId,
			recommendPet = recommendPet
		}
	elseif dungenLimit == 1 then
		return {
			helpID = helpID,
			dungenLimit = dungenLimit,
			playerNum = playerNum,
			cratesInfo = cratesInfo,
			requirePet = requirePet,
			requireSkill = requireSkill,
			entityId = entityId,
			idInType = idInType,
			markConfigId = markConfigId,
			recommendPet = recommendPet
		}
	else
		return {
			helpID = helpID,
			dungenLimit = dungenLimit,
			playerNum = playerNum,
			cratesInfo = cratesInfo,
			maxLevelRequire = maxLevelRequire,
			propertyPrefer = propertyPrefer,
			extraProperties = extraProperties,
			recommenSkill = recommenSkill,
			entityId = entityId,
			idInType = idInType,
			markConfigId = markConfigId,
			recommendPet = recommendPet
		}
	end
end

function MapModel:hasSpecialPetInArea(smallAreaId)
	local livingRainbowPets = MapHelper.getAreaRainbowPetTemplateList(smallAreaId)

	if livingRainbowPets and #livingRainbowPets > 0 then
		return true
	end

	local rainbowPets = MapHelper.getAreaRainbowPetTemplates(smallAreaId)

	if rainbowPets and next(rainbowPets) then
		return true
	end

	local areaWeatherInfo = MapHelper.getAreaWeatherForecast(smallAreaId)

	if areaWeatherInfo then
		local weatherInfo = areaWeatherInfo[1]

		if weatherInfo then
			local weatherData = WeatherData[weatherInfo.weatherId]
			local pets = MapBlockConfigData[smallAreaId][weatherData.configName]

			if pets ~= nil then
				return true
			end
		end
	end

	return false
end

function MapModel:getWeatherLocalDateTable(timestamp)
	local success, utcOffsetSeconds = pcall(function()
		return pgUtils.GetLocalUtcOffsetSeconds(timestamp)
	end)

	if success and tonumber(utcOffsetSeconds) then
		return os.date("!*t", timestamp + tonumber(utcOffsetSeconds))
	end

	return os.date("*t", timestamp)
end

function MapModel:getWeatherData(smallAreaId)
	local weatherData = {}
	local weatherInfoToday = {}
	local areaWeatherInfo = MapHelper.getAreaWeatherForecast(smallAreaId)

	weatherData[1] = {
		isToday = true,
		tIndex = 1,
		title = pg.getGameString("WEATHER_TODAY")
	}

	local dataIndex = 2
	local lastStartHour = -1
	local todayDate = self:getWeatherLocalDateTable(Time.secondCache)
	local todayDateKey = todayDate.year * 10000 + todayDate.month * 100 + todayDate.day
	local hasShowTomorrow = false
	local weatherState = 0

	for i = 1, #areaWeatherInfo do
		local weatherPets = {}
		local curWeatherInfo = {}
		local weatherInfo = areaWeatherInfo[i]
		local startDateTime = weatherInfo.startTime
		local endDateTime = weatherInfo.endTime - 1
		local startDate = self:getWeatherLocalDateTable(startDateTime)
		local endDate = self:getWeatherLocalDateTable(endDateTime)
		local startTime = string.format("%02d:%02d", startDate.hour, startDate.min)
		local endTime = string.format("%02d:%02d", endDate.hour, endDate.min)
		local hour = startDate.hour
		local startDateKey = startDate.year * 10000 + startDate.month * 100 + startDate.day

		if todayDateKey < startDateKey and not hasShowTomorrow then
			hasShowTomorrow = true

			local data = {}

			data.time = "Tomorrow"
			data.tIndex = 1
			data.smallAreaId = smallAreaId

			table.insert(weatherData, dataIndex, data)

			weatherData[dataIndex].title = pg.getGameString("WEATHER_TOMORROW")
			weatherData[dataIndex].tIndex = 1
			dataIndex = dataIndex + 1
		end

		lastStartHour = hour
		curWeatherInfo.time = startTime .. "-" .. endTime
		curWeatherInfo.weatherId = weatherInfo.weatherId

		local weatherTableData = WeatherData[weatherInfo.weatherId]
		local pets = MapBlockConfigData[smallAreaId][weatherTableData.configName]

		if pets ~= nil then
			for k, v in pairs(pets) do
				local petData = {}

				petData.smallAreaId = smallAreaId
				petData.petPrototypeId = v

				if LuaUIUtils.checkPetCatch(smallAreaId, v) then
					petData.state = LuaUIUtils.PetInfoState.Catch
				elseif LuaUIUtils.checkPetFind(smallAreaId, v) then
					petData.state = LuaUIUtils.PetInfoState.Find
				elseif LuaUIUtils.checkFriendCatch(smallAreaId, v) then
					petData.state = LuaUIUtils.PetInfoState.FriendCatch
					petData.friendId = LuaUIUtils.getLatestCatchFriendId(smallAreaId, v)
				else
					petData.state = LuaUIUtils.PetInfoState.None
				end

				table.insert(weatherPets, k, petData)
			end
		end

		curWeatherInfo.pets = weatherPets

		if i == 1 then
			weatherInfoToday.weatherInfo = curWeatherInfo

			if pets ~= nil then
				weatherState = #pets > 0 and 1 or 2
			end
		else
			local data = {}

			data.time = "Today"
			data.weatherInfo = curWeatherInfo
			data.tIndex = 0
			data.smallAreaId = smallAreaId
			data.index = #weatherData

			table.insert(weatherData, dataIndex, data)

			dataIndex = dataIndex + 1
		end

		if weatherState == 0 then
			weatherState = 2
		end
	end

	return weatherData, weatherInfoToday, weatherState
end

function MapModel:getLayerIconUrl(state)
	return state == MARK_LAYER_STATE.ACTIVE and AddressDataConst.UI_MARK_IMG_LAYER_ACTIVE or AddressDataConst.UI_MARK_IMG_LAYER_INACTIVE
end

function MapModel:getMarkLayerState(mark, preview)
	if not mark.belongAreaId or mark.type == Const.MAP_CONST.TYPE.AREA or mark.type == Const.MAP_CONST.TYPE.GRAB_EGG then
		return MARK_LAYER_STATE.NONE
	end

	local sceneId = pg.game.map:convertSceneId(mark.realSceneId)
	local areas = MapLevelConfigLoadData[sceneId]
	local area = areas and areas[mark.belongAreaId]

	if not area or area.isGround == 1 then
		return MARK_LAYER_STATE.NONE
	end

	if preview[1] ~= sceneId or preview[2] == 0 then
		return MARK_LAYER_STATE.INACTIVE
	end

	local current = areas[preview[5]]

	if mark.belongAreaId == preview[5] or current and LuaUIUtils.tableContains(current.relevantAreaIds, mark.belongAreaId) then
		return MARK_LAYER_STATE.ACTIVE
	end

	return MARK_LAYER_STATE.INACTIVE
end

function MapModel:getMarkLayerList(mark)
	local sceneId = pg.game.map:convertSceneId(mark.realSceneId)
	local ground = {
		sceneId,
		0,
		0,
		0,
		0
	}
	local areaId = mark.belongAreaId

	if not areaId then
		return {}, ground
	end

	local areas = MapLevelConfigLoadData[sceneId]
	local levels = MapLayerLevelData[sceneId]
	local indexed = levels and levels[areaId]
	local area = areas and areas[areaId]

	if not indexed and (not area or area.isGround == 1) then
		return {}, ground
	end

	local sceneAreas = SceneUtils.getSceneAreaData(sceneId)
	local event = MapHelper.getAreaMapLayerEvent(sceneAreas and sceneAreas[areaId])
	local layerId, level, slice

	if event then
		layerId, level, slice = unpack(event[2])
	else
		if not indexed then
			return {}, ground
		end

		layerId, level = indexed.layerId, indexed.layerLevel
	end

	local rows, unlockedLevels = self:getLayerData(sceneId, layerId)

	for _, row in ipairs(rows) do
		if row.layerData[2] == layerId and row.levelIndex == level and (not slice or unlockedLevels[level][slice]) then
			return rows, {
				sceneId,
				layerId,
				level,
				slice or row.layerData[4],
				areaId
			}
		end
	end

	return rows, ground
end

function MapModel:getLayerData(sceneId, layerId)
	local ret = {}

	if not MapLevelConfigData[sceneId] or not MapLevelConfigData[sceneId][layerId] then
		return ret
	end

	local areaData = MapLevelConfigData[sceneId][layerId]
	local unlockData = pg.me:getMapLayerUnlockData()
	local unlockedLevels = unlockData[sceneId] and unlockData[sceneId][layerId]

	for k, v in pairs(areaData) do
		local unlocked = unlockedLevels and unlockedLevels[k]
		local layerArea

		for index in pairs(v) do
			if unlocked and unlocked[index] and (not layerArea or index < layerArea) then
				layerArea = index
			end
		end

		if layerArea then
			local temp = v[0] or v[1]
			local t = {}

			t.levelIndex = k
			t.totalDesc = pg.getLocalizationText(temp.desc)
			t.icon = temp.selectedIcon
			t.deIcon = temp.unSelectedIcon
			t.layerData = {
				sceneId,
				layerId,
				k,
				layerArea,
				v[layerArea].areaId
			}
			ret[#ret + 1] = t
		end
	end

	local t = {}

	t.levelIndex = 0
	t.totalDesc = pg.getGameString("MAP_LAYER_GROUND")
	t.icon = "$UI_Img_MapLayerSys_GroundSelected.png"
	t.deIcon = "$UI_Img_MapLayerSys_GroundUnselected.png"
	t.layerData = {
		sceneId,
		0,
		0,
		0,
		0
	}
	ret[#ret + 1] = t

	table.sort(ret, function(a, b)
		return a.levelIndex > b.levelIndex
	end)

	return ret, unlockedLevels
end

function MapModel:getSortTagListData(sceneId)
	local result = {}
	local configCountData = pg.game.map.sceneMarkPointConfigCountData[sceneId]

	if not configCountData then
		return result
	end

	for k, v in pairs(MapFiltrateConfigData) do
		local contains = false

		for _, v1 in pairs(v.categories) do
			if configCountData[v1] then
				contains = true

				break
			end
		end

		if contains then
			local t = {}

			t.name = pg.getLocalizationText(v.name)
			t.categories = v.categories
			t.index = k
			result[#result + 1] = t
		end
	end

	table.sort(result, function(a, b)
		return a.index < b.index
	end)

	return result
end

function MapModel:getSortNormalListData(sceneId)
	local result = {}
	local configCountData = pg.game.map.sceneMarkPointConfigCountData[sceneId]

	if not configCountData then
		return result
	end

	for k, v in pairs(MapFiltrateConfigData) do
		local contains = false

		for _, v1 in pairs(v.categories) do
			if configCountData[v1] then
				contains = true

				break
			end
		end

		if contains then
			result[#result + 1] = {
				tIndex = 0,
				name = pg.getLocalizationText(v.name),
				sortIndex = k * 100
			}
			result[#result + 1] = {
				tIndex = 1,
				categories = v.categories,
				sortIndex = k * 100 + 1
			}
		end
	end

	table.sort(result, function(a, b)
		return a.sortIndex < b.sortIndex
	end)

	return result
end

function MapModel:getNameByMarkType(markConfigId)
	if not DefaultMapMarkData[markConfigId] then
		return " "
	end

	if not DefaultMapMarkData[markConfigId].typeName then
		return " "
	end

	return DefaultMapMarkData[markConfigId].typeName
end

function MapModel:getIconByMarkType(markConfigId)
	if not DefaultMapMarkData[markConfigId] then
		return nil
	end

	if not DefaultMapMarkData[markConfigId].icon then
		return nil
	end

	return DefaultMapMarkData[markConfigId].icon
end

function MapModel:getSearchListData(searchText, sceneId)
	local result = {}
	local configCountData = pg.game.map.sceneMarkPointConfigCountData[sceneId]

	if not configCountData then
		return result
	end

	for k, v in pairs(MapFiltrateConfigData) do
		local contains = 0
		local tempT = {}

		for _, v1 in pairs(v.categories) do
			local count = configCountData[v1]
			local defaultData = count and count.active and count.active > 0 and DefaultMapMarkData[v1]
			local typeName = defaultData and defaultData.typeName

			if typeName and string.find(pg.getLocalizationText(typeName), searchText) then
				contains = contains + 1
				tempT[#tempT + 1] = v1
			end
		end

		if contains > 0 then
			result[#result + 1] = {
				tIndex = 0,
				name = pg.getLocalizationText(v.name),
				sortIndex = k * 100
			}
			result[#result + 1] = {
				tIndex = 1,
				categories = tempT,
				sortIndex = k * 100 + 1
			}
		end
	end

	table.sort(result, function(a, b)
		return a.sortIndex < b.sortIndex
	end)

	return result
end

function MapModel:getPlayerLevelPeriodRewards(spawnerId)
	if not pg.me then
		return nil
	end

	local levelLinkedData = LevelRewardLinkedData[spawnerId]

	if not levelLinkedData then
		return nil
	end

	if not levelLinkedData.cost then
		return nil
	end

	local costItemIcon = LuaUIUtils.getIconByItemId(levelLinkedData.cost[1])
	local costItemNum = levelLinkedData.cost[2]
	local ret = {}

	ret.level = LuaUIUtils.getStarTitleName(pg.me.starTitle, true)

	if not ret.level then
		return nil
	end

	if not levelLinkedData.periodRewardId then
		return nil
	end

	if not levelLinkedData.periodRewardId[pg.me.starTitle] then
		return nil
	end

	ret.itemCountTable = LuaUIUtils.getRewardItemByDropId(levelLinkedData.periodRewardId[pg.me.starTitle])
	ret.costItemIcon = costItemIcon
	ret.costItemNum = costItemNum
	ret.costItemId = levelLinkedData.cost[1]

	return ret
end

function MapModel:getBossChallengeInfo(spawnerId)
	local useLimitMap = pg.me and pg.me.useLimitMap

	if not useLimitMap then
		return nil
	end

	local levelLinkedData = LevelRewardLinkedData[spawnerId]
	local chestId = levelLinkedData and levelLinkedData.chestId

	if not chestId or chestId == 0 then
		return nil
	end

	local chestData = ChestData[chestId]
	local rewardId = chestData and chestData.reward
	local needItem = chestData and chestData.needItem

	if not rewardId or rewardId == 0 or not needItem then
		return nil
	end

	local dropData = DropData[rewardId]
	local limitId = dropData and dropData.limitId
	local costItemId = needItem[1]
	local costItemNum = needItem[2]

	if not limitId or limitId == 0 or not costItemId or not costItemNum then
		return nil
	end

	local totalCount = useLimitMap:getTotalCount(limitId)

	if not totalCount or totalCount <= 0 then
		return nil
	end

	return {
		chestId = chestId,
		rewardId = rewardId,
		limitId = limitId,
		costItemId = costItemId,
		costItemNum = costItemNum,
		remainCount = useLimitMap:getRemainCount(limitId),
		totalCount = totalCount
	}
end

function MapModel:findPosMark(markCaches, x, z)
	for spawnerId, markCache in pairs(markCaches) do
		if spawnerId == 72037417 then
			local a
		end

		local uBtn = markCache.button

		if NotNil(uBtn) then
			local _, hideAllChildren = uBtn:TryGetCurrentPage("hideAllChildren")
			local _, mapFilterHide = uBtn:TryGetCurrentPage("MapFilterHide")
			local offset, newX, newZ

			if markCache.realSceneId and MapOverlapScene[markCache.realSceneId] and SceneData[markCache.realSceneId] then
				local markWholemapOffset = SceneData[markCache.realSceneId].wholemapOffset

				if markWholemapOffset and #markWholemapOffset == 3 then
					offset = markWholemapOffset
				end
			end

			if uBtn.gameObject.activeSelf == true and tostring(uBtn.visibility) == tostring(CS.XGUI.EVisibility.Visible) and hideAllChildren == 0 and mapFilterHide == 0 and markCache.markPos and markCache.ClickorNot == 0 then
				if offset then
					newX = x - offset[1]
					newZ = z - offset[3]
				else
					newX = x
					newZ = z
				end

				if math.abs(newX - markCache.markPos[1]) <= 1 and math.abs(newZ - markCache.markPos[3]) <= 1 then
					return uBtn.name
				end
			end
		end
	end
end

function MapModel:getQuickTeleportData(sceneId)
	local result = {}
	local sceneData = SceneData[sceneId]

	if not sceneData then
		return result
	end

	local quickTeleportList = sceneData.mapQuickTeleport

	if not quickTeleportList then
		return result
	end

	for scene, group in pairs(quickTeleportList) do
		local t = {}

		for order, data in pairs(group) do
			t.teleportToSceneId = scene
			t.name = SceneData[scene] and SceneData[scene].sceneName and pg.getLocalizationText(SceneData[scene].sceneName) or ""
			t.order = order

			if data[1] == 0 then
				t.markId = MapUtils.getPlayerRecordPosCampId(scene)
			else
				t.markId = data[1]
			end

			local info = pg.game.map:getSceneMarkInfoByMarkId(scene, t.markId)

			t.icon = data[2]

			local specificName = "nil"

			if info then
				if info.txt then
					specificName = info.txt
				elseif info.infoTitle then
					local titleDisplayInfo = MapHelper.getMapMarkTitleDisplayInfo(info, MapHelper.MapMarkTitleDisplayType.Combined)

					specificName = titleDisplayInfo.normal.displayText
				end
			end

			t.specificName = specificName

			if TeleportMarkEventData[t.markId] then
				t.eventType = TeleportMarkEventData[t.markId].eventType

				for k, v in pairs(TeleportMarkEventData[t.markId].eventParam) do
					if not t.eventParam then
						t.eventParam = {}
					end

					t.eventParam[k] = v
				end
			end

			if t.markId then
				result[#result + 1] = t
			end
		end
	end

	table.sort(result, function(a, b)
		return a.order < b.order
	end)

	return result
end

function MapModel:getAllSmallAreaInfo(sceneId)
	local rootSceneId = MapHelper.getRootScene(sceneId)
	local mapDisplayOverlayScenes = SceneData[rootSceneId] and SceneData[rootSceneId].mapDisplayOverlayScenes or {}
	local allScenes = {
		rootSceneId
	}

	for _, scene in pairs(mapDisplayOverlayScenes) do
		allScenes[#allScenes + 1] = scene
	end

	local result = {}

	for _, scene in pairs(allScenes) do
		local areaIds = SceneDistributeAreaData[scene]

		if areaIds then
			for _, areaId in pairs(areaIds) do
				local t = {}

				t.areaId = areaId
				t.order = areaId
				t.campId = MapAreaConfigData[areaId].Campid
				t.areaName = pg.getLocalizationText(MapAreaConfigData[areaId].areaName)
				result[#result + 1] = t
			end
		end
	end

	table.sort(result, function(a, b)
		return a.order < b.order
	end)

	return result
end

function MapModel:getDuelMarkInfo(markId)
	if not markId then
		return
	end

	local duelId = MarkIdToNpcDuelIdData[markId]

	if not duelId then
		return
	end

	local duelData = NpcDuelData[duelId]

	if not duelData then
		return
	end

	local ret = {}
	local variantId = MapUtils.getCurDuelVariantId(duelId)

	duelData = duelData[variantId]

	if not duelData then
		return
	end

	ret.helpID = duelData.helpId
	ret.dungenLimit = 2
	ret.maxLevelRequire = pg.game.npcDuel:getNpcDuelLevelByDuelId(duelId, variantId)

	local recommendedElements = duelData.recommendedElements or {}
	local elements = {}

	for index, elementName in pairs(recommendedElements) do
		local elementId = ElementNameToId[elementName]

		if elementId then
			elements[index] = {
				elementId = elementId
			}
		end
	end

	ret.propertyPrefer = elements

	local conditionInfo = NpcDuelSharedUtils:getCurrentVariantStartCondition(pg.me, duelId)

	if conditionInfo.startCondition and conditionInfo.startCondition > 0 then
		local conditionDesc = LuaUIUtils.getConditionUnlockDesc(conditionInfo.startCondition)

		ret.startCondition = conditionInfo.startCondition
		ret.startConditionMet = conditionInfo.result
		ret.startConditionDesc = pg.getFormatText(pg.getGameString("NPCDUEL_PET_LOCKED"), conditionDesc)
	end

	if not next(ret) then
		return
	end

	return ret
end

function MapModel:getDuelMarkRewards(markId)
	if not markId then
		return
	end

	local duelId = MarkIdToNpcDuelIdData[markId]

	if not duelId then
		return
	end

	local duelData = NpcDuelData[duelId]

	if not duelData then
		return
	end

	local ret = {}

	duelData = duelData[MapUtils.getCurDuelVariantId(duelId)]

	local duelStatus = MapUtils.getNpcDuelStatus(markId)

	if duelStatus > 2 then
		duelData = nil
	end

	if not duelData then
		return
	end

	ret.rewards = LuaUIUtils.getRewardItemByDropId(duelData.firstRewardId)
	ret.title = pg.getGameString("DUEL_REWARDS")

	return ret
end

return MapModel
