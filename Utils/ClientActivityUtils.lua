-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\ClientActivityUtils.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("ClientActivityUtils")
local CoreConst = require("Core.Common.Const")
local ElementPropData = require("Data.element_prop_data")
local PuppetData = require("Data.puppet_data")
local PetData = require("Data.pet_data")
local ExploreAbilityData = require("Data.explore_ability_data")
local ActivityConst = require("Common.Const.ActivityConst")
local FishingCaptureConst = require("Common.Const.FishingCaptureConst")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ItemUtils = require("Common.Utils.ItemUtils")
local MapBlockConfigData = require("Data.map_block_config_data")
local MapAreaConfigData = require("Data.map_area_config_data")
local lume = require("Core.Common.lume")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local ClientUtils = require("Utils.ClientUtils")
local PetConfigData = require("Data.pet_config_data")
local RedDotConst = require("Const.RedDotConst")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local CustomTriggerData = require("Data.custom_trigger_data")
local SysEventData = require("Data.sys_event_data")
local GameEventData = require("Data.game_event_data")
local ItemSourceData = require("Data.item_source_data")
local EventHolidayData = require("Data.event_holiday_data")
local FishingCaptureActivityData = require("Data.fishing_capture_activity_data")
local GameEventTypeData = require("Data.game_event_type_data")
local GameEventTypePostData = require("Data.game_event_type_post_data")
local EventCommonGuideData = require("Data.event_common_guide_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local SysConfigData = require("Data.sys_config_data")
local SocialPartyData = require("Data.social_party_data")
local PetSaveManualData = require("Data.event_petsave_manual_data")
local PetSaveManualSubactData = require("Data.event_petsave_manual_subact_data")
local EnergyMatchThemeData = require("Data.energy_match_theme_data")
local ActivityPetVoteData = require("Data.activity_pet_vote_data")
local EcoTraceActivityData = require("Data.ecotrace_activity_data")
local EcoTraceSearchData = require("Data.ecotrace_search_data")
local EventTaskData = require("Data.event_task_data")
local EventTaskMapMarkData = require("Data.event_task_map_mark_data")
local DropData = require("Data.drop_data")
local EventDispatchData = require("Data.event_pet_dispacth_data")
local EventAreaActivityData = require("Data.event_area_activity_data")
local EventSignNewbieData = require("Data.event_sign_newbie_data")
local EventSignVersionData = require("Data.event_sign_version_data")
local MonthCardUtils = require("GameApp.MonthCard.MonthCardUtils")
local TriggerConst = require("Common.Const.TriggerConst")
local TriggerUtils = require("Common.Utils.TriggerUtils")
local AttributeConst = require("Common.Const.AttributeConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetTalentRandomGroupData = require("Data.pet_talent_random_group_data")
local EventLeylineTreeUpData = require("Data.event_leylineTree_up_data")
local EventGrowthGiftData = require("Data.event_growth_gitf_data")
local EventGrowthGiftVideoData = require("Data.event_growth_gift_video_data")
local ActivateTasksData = require("Data.activate_tasks_data")
local EventReturnConfigData = require("Data.event_return_data")
local EventGlobalProgressData = require("Data.event_global_progress_data")
local EventGlobalProgressAlgorithmData = require("Data.event_global_progress_algorithm_data")
local EventLittleFirePersonData = require("Data.event_littleFirePerson_data")
local EventStarWishData = require("Data.event_starwish_data")
local ItemConst = require("Common.Const.ItemConst")
local DungeonConst = require("Common.Const.DungeonConst")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local BuffConfigData = require("Data.buff_config_data")
local NoticeDef = require("Common.NoticeDef")
local EventWorldRacingData = require("Data.event_world_racing_data")
local WorldRacingTrackData = require("Data.world_racing_track_data")
local ShopCommodityData = require("Data.shop_commodity_data")
local ShopClassifyData = require("Data.shop_classify_data")
local ItemData = require("Data.item_data")
local ShopCommonHelper = require("Utils.ShopCommonHelper")
local LevelData = require("Data.level_data")
local MatchData = require("Data.match_data")
local EventRainbowPhotoData = require("Data.event_rainbow_photo_data")
local EventWeeklyCatchData = require("Data.event_weekly_catch_data")
local EventWeeklyCatchAreaData = require("Data.event_weekly_catch_area_data")
local ClientActivityUtils = {}

function ClientActivityUtils.canShowEventTaskMarksInSpace(player)
	local space = player and player.space

	return space ~= nil and (not space:isMultiPlayerEnv() or player:isSpaceOwner())
end

function ClientActivityUtils.getEventTaskMarkVisible(mapMarkId)
	if not mapMarkId or mapMarkId == 0 then
		return nil
	end

	local taskIds = EventTaskMapMarkData[mapMarkId]

	if not taskIds then
		return nil
	end

	local player = pg.me

	if not player then
		return false
	end

	for _, taskId in ipairs(taskIds) do
		local task = EventTaskData[taskId]

		if task and ActivityUtils.getActTaskState(player, taskId) == ActivityConst.TaskState.UnFinished then
			local event = GameEventData[task.activityId]
			local currentId, currentPhase

			if event and event.eventType == ActivityConst.EventType.ArkCarn then
				currentId, currentPhase = player.arkcarnCurActId, player.arkcarnCurPhaseId
			elseif event and event.eventType == ActivityConst.EventType.AreaActivity then
				currentId, currentPhase = player.areaActCurActId, player.areaActCurPhaseId
			elseif event then
				local activity = ActivityUtils.getActivityData(player, event.eventType)
				local base = activity and activity.activityBase

				if base then
					currentId, currentPhase = base.activityId, base.activityPhase
				end
			end

			if event and currentId == task.activityId and (not event.phase or currentPhase == event.phase) and ClientActivityUtils.isEventOpen(currentId) then
				return true
			end
		end
	end

	return false
end

function ClientActivityUtils.getRainbowPhotoTargetConfig()
	local isOpen, eventId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.RainbowPhoto, pg.me)

	if not isOpen or not ClientActivityUtils.isEventOpen(eventId) or not ActivityUtils.getOprActivityUnlockCond(eventId, pg.me) then
		return
	end

	local phase = GameEventData[eventId].phase
	local config = EventRainbowPhotoData[phase]
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.RainbowPhoto)
	local base = activity and activity.activityBase

	if not config or not base or base.activityId ~= eventId or base.activityPhase ~= phase or pg.me:isRainbowPhotoFinished(eventId) then
		return
	end

	return eventId, config.petId, phase
end

ClientActivityUtils.REUNION_TRAINING_TASK_TYPE = {
	normal = 5003,
	final = 5002,
	row = 5000
}

function ClientActivityUtils.getEventRule(eventId)
	local eventData = GameEventData[eventId] or {}
	local serverAreaNo = Utils.getServerArea()

	if serverAreaNo == Const.SERVER_AREANO.CN then
		return eventData.rule
	elseif serverAreaNo == Const.SERVER_AREANO.EN then
		return eventData.euRule
	elseif serverAreaNo == Const.SERVER_AREANO.US then
		return eventData.naRule
	elseif serverAreaNo == Const.SERVER_AREANO.AP then
		return eventData.apRule
	end

	return eventData.rule
end

function ClientActivityUtils.getEventTitle(eventId)
	local eventData = GameEventData[eventId] or {}

	if eventData then
		return pg.getLocalizationText(eventData.name)
	end

	return ""
end

function ClientActivityUtils.getEventDesc(eventId)
	local eventData = GameEventData[eventId] or {}

	if eventData then
		return pg.getLocalizationText(eventData.eventDesc)
	end

	return ""
end

function ClientActivityUtils.isEventTabHidden(eventId)
	local eventData = GameEventData[eventId]

	return eventData ~= nil and eventData.hideTab == 1
end

function ClientActivityUtils.isEventTabOpen(id)
	if GameEventData[id] then
		return ClientActivityUtils.isGameEventTabOpen(id)
	end

	return false
end

function ClientActivityUtils.getEventIdByEventType(eventType)
	for eventId in pairs(GameEventTypePostData[eventType] or EMPTY_TABLE) do
		if ClientActivityUtils.isEventIdOpen(eventId) then
			return eventId
		end
	end
end

function ClientActivityUtils.isEventIdOpen(eventId)
	local eventData = GameEventData[eventId]

	if not eventData then
		return false
	end

	local forceStageMap = pg.me and pg.me.forceOprActivityStage
	local forceStage = forceStageMap and forceStageMap[eventId]

	if forceStage ~= nil then
		return forceStage ~= 0
	end

	if not ClientActivityUtils.isGameEventTabOpen(eventId) then
		return false
	end

	return ActivityUtils.getOprActivityUnlockCond(eventId) or eventData.alwaysShow == 1
end

function ClientActivityUtils.isGameEventTabOpen(eventId)
	if not eventId then
		return false
	end

	local eventData = GameEventData[eventId]

	if not eventData then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("@ClientActivityUtils.isGameEventTabOpen missing GameEventData, eventId=%s", eventId)
		end

		return false
	end

	local forceOpen = ActivityUtils.getForceOprActivityOpen(eventId)

	if forceOpen ~= nil then
		return forceOpen
	end

	local isTabOpen = ActivityUtils.isOprActivityTabOpen(eventId, pg.me, true)
	local noShowConditionId = eventData.noshow or 0

	if isTabOpen and noShowConditionId ~= 0 and pg.me and pg.me.triggerMap and pg.me.triggerMap:isCompleteOrMeetCondition(noShowConditionId) then
		return false
	end

	if isTabOpen and eventData then
		local tabEndTime = Utils.getConfigTimeOfArea(eventData, "tabEndDayTime")

		if tabEndTime and tabEndTime <= Time.secondCache then
			isTabOpen = false
		end
	end

	local eventTypeKey = eventData.component or ClientActivityUtils._getGameEventTypeKey(eventData.eventType)

	if eventTypeKey then
		local extraCheckFunc = "checkGameEvent_" .. eventTypeKey .. "Open"

		if ClientActivityUtils[extraCheckFunc] then
			isTabOpen = isTabOpen and ClientActivityUtils[extraCheckFunc]()
		end
	end

	return isTabOpen
end

function ClientActivityUtils.checkGameEvent_FractureOpen()
	local dungeonData

	for _, info in ipairs(pg.me.activityDatas) do
		if info.activityType == Const.ActivityType.BOSS_DUNGEON then
			dungeonData = info

			break
		end
	end

	return dungeonData ~= nil
end

function ClientActivityUtils.checkGameEvent_CatchRogueOpen()
	if not pg.me then
		return
	end

	return pg.me:getCatchRogueCurGameId() ~= nil and pg.me:getCatchRogueCurGameId() ~= 0
end

function ClientActivityUtils.checkGameEvent_TeaPartyOpen()
	local isOpen, eventId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.TeaParty, pg.me)

	if not isOpen or not eventId then
		return false
	end

	return ClientActivityUtils.isTeaPartyOpenNow(eventId)
end

function ClientActivityUtils.checkGameEvent_SteamBindEmailOpen()
	local sdkManager = pg.global and pg.global.sdkManager

	return sdkManager ~= nil and sdkManager:canSteamBindEmail()
end

function ClientActivityUtils.isEventOpen(id)
	if not id then
		return false
	end

	local eventData = GameEventData[id]

	if not eventData then
		return false
	end

	local forceOpen = ActivityUtils.getForceOprActivityOpen(id)

	if forceOpen ~= nil then
		return forceOpen
	end

	local isOpen = ActivityUtils.isOprActivityOpen(id)

	if isOpen then
		local tabEndTime = Utils.getConfigTimeOfArea(eventData, "tabEndDayTime")

		if tabEndTime and tabEndTime <= Time.secondCache then
			return false
		end
	end

	return isOpen
end

function ClientActivityUtils.checkMonthCardSelfie()
	local sceneId = pg.me and pg.me.space and pg.me.space.sceneId

	return pg.game.monthCard.dailyPopupPending and MonthCardUtils.isActivated() and not MonthCardUtils.isDailyRewardPopupBlockedScene(sceneId)
end

function ClientActivityUtils.checkSeasonActivity(eventId)
	if not pg.me or not LuaUIUtils.checkFuncCanOpen(Const.FUNCTION_IDS.SEASON) then
		return false
	end

	if not ClientActivityUtils.isGameEventTabOpen(eventId) then
		return false
	end

	if pg.me.isInRiftMode then
		return not pg.me:isInRiftMode()
	end

	return true
end

function ClientActivityUtils.checkReturnActivity(eventId)
	if not pg.me or not ClientActivityUtils.isGameEventTabOpen(eventId) then
		return false
	end

	local data = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)

	return data ~= nil and data.activityBase.activityId == eventId and data.lastOpenTm > 0
end

function ClientActivityUtils.getEventRedDotStyle(tabType, id)
	return ClientActivityUtils._getGameEventRedDotStyle(tabType, id)
end

function ClientActivityUtils._getGameEventTypeKey(eventType)
	for k, t in pairs(ActivityConst.EventType) do
		if k ~= "MinType" and k ~= "MaxType" and eventType == t then
			return k
		end
	end
end

function ClientActivityUtils._getGameEventRedDotStyle(tabType, eventId)
	if eventId then
		if GameEventData[eventId] then
			local eventType = GameEventData[eventId].eventType
			local eventTypeKey = ClientActivityUtils._getGameEventTypeKey(eventType)

			if eventTypeKey and ClientActivityUtils.isEventOpen(eventId) and ActivityUtils.getOprActivityUnlockCond(eventId) then
				local getFuncName = "_get" .. eventTypeKey .. "RedDotStyle"
				local redDotStyle = RedDotConst.RedDotStyle.NONE

				if ClientActivityUtils[getFuncName] then
					redDotStyle = ClientActivityUtils[getFuncName](eventId, true) or RedDotConst.RedDotStyle.NONE
				end

				local hasNew = ClientActivityUtils._getGameEventRedDotNew(eventId)

				if hasNew and RedDotConst.RedDotStylePriority[RedDotConst.RedDotStyle.NEW] > RedDotConst.RedDotStylePriority[redDotStyle] then
					redDotStyle = RedDotConst.RedDotStyle.NEW
				end

				return redDotStyle
			end

			return RedDotConst.RedDotStyle.NONE
		else
			return RedDotConst.RedDotStyle.NONE
		end
	end

	local res = RedDotConst.RedDotStyle.NONE
	local curPri = 0

	for id, _ in pairs(GameEventData) do
		local eventType = GameEventData[id].eventType
		local curTabType = GameEventTypeData[eventType] and GameEventTypeData[eventType].tabType
		local eventTypeKey = ClientActivityUtils._getGameEventTypeKey(eventType)

		if not ClientActivityUtils.isEventTabHidden(id) and curTabType and curTabType < UIConst.EVENT_TAB_TYPE.SCHOOL_GUIDE and eventTypeKey and ClientActivityUtils.isEventOpen(id) and ClientActivityUtils.isEventTabOpen(id) and (not tabType or tabType == curTabType) then
			local getFuncName = "_get" .. eventTypeKey .. "RedDotStyle"
			local redDotStyle = RedDotConst.RedDotStyle.NONE

			if ClientActivityUtils[getFuncName] then
				redDotStyle = ClientActivityUtils[getFuncName](id, tabType ~= nil) or RedDotConst.RedDotStyle.NONE
			end

			local hasNew = ClientActivityUtils._getGameEventRedDotNew(id)

			if hasNew and RedDotConst.RedDotStylePriority[RedDotConst.RedDotStyle.NEW] > RedDotConst.RedDotStylePriority[redDotStyle] then
				redDotStyle = RedDotConst.RedDotStyle.NEW
			end

			if curPri < RedDotConst.RedDotStylePriority[redDotStyle] then
				curPri = RedDotConst.RedDotStylePriority[redDotStyle]
				res = redDotStyle
			end
		end
	end

	return res
end

function ClientActivityUtils._getGameEventRedDotNew(eventId)
	if not eventId then
		return
	end

	local treePath = string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId)
	local eventType = GameEventData[eventId].eventType
	local showRedDot

	if eventType == ActivityConst.EventType.PetDispatch then
		local key = ClientActivityUtils.getDispatchRedDotNewKey(eventId)

		if key then
			showRedDot = pg.me:getRedDotRecord(Const.CLIENT_KEY.PET_DISPATCH_EVENT_TABLE, key, true)
		end
	else
		showRedDot = (eventType ~= ActivityConst.EventType.TeaParty and eventType ~= ActivityConst.EventType.MysteriousMerchant or false) and pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, treePath, true)
	end

	return showRedDot
end

function ClientActivityUtils._getMockBattleRedDotStyle()
	local RogueUtils = require("Utils.RogueUtils")

	return RogueUtils.getRedDotSeasonWeeklyRewardState()
end

function ClientActivityUtils.refreshMockBattleRedDot()
	if not pg.global or not pg.global.refreshRedDotState then
		return
	end

	for eventId, eventData in pairs(GameEventData) do
		if eventData.eventType == ActivityConst.EventType.MockBattle then
			local treePath = string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId)

			pg.global.refreshRedDotState(treePath)
		end
	end

	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
end

function ClientActivityUtils.getDispatchRedDotNewKey(eventId)
	local eventConfig = GameEventData[eventId]

	if not eventConfig then
		return
	end

	local eventPhase = eventConfig.phase
	local phaseData = EventDispatchData[eventPhase]
	local taskIds = phaseData and phaseData.mapBlockDispatchTaskId

	if not taskIds then
		return
	end

	local taskMap = ActivityUtils.getActTaskMap(pg.me, ActivityConst.EventType.PetDispatch)

	if not taskMap then
		return
	end

	local activeTaskId

	for _, taskId in ipairs(taskIds) do
		if taskMap[taskId] then
			activeTaskId = taskId
		end
	end

	if not activeTaskId then
		return
	end

	return eventPhase .. "_" .. activeTaskId
end

local function getTeaPartyRangeByDay(partyTimeCfgList, dayBegin)
	local targetStartTime, targetEndTime

	for _, cfg in pairs(partyTimeCfgList) do
		local startSeconds = cfg ~= nil and Utils.getConfigTimeOfArea(cfg, "startTime") or nil
		local endSeconds = cfg ~= nil and Utils.getConfigTimeOfArea(cfg, "endTime") or nil

		if startSeconds ~= nil and endSeconds ~= nil then
			local startTime = dayBegin + startSeconds
			local endTime = dayBegin + endSeconds

			if cfg.isTomorrow == true or cfg.isTomorrow == 1 or cfg.istomorrow == true or cfg.istomorrow == 1 then
				startTime = startTime + Const.SECONDS_ONE_DAY
				endTime = endTime + Const.SECONDS_ONE_DAY
			end

			if targetStartTime == nil or startTime < targetStartTime then
				targetStartTime = startTime
			end

			if targetEndTime == nil or targetEndTime < endTime then
				targetEndTime = endTime
			end
		end
	end

	return targetStartTime, targetEndTime
end

function ClientActivityUtils.getTeaPartyOpenTimeRange(dailyStartTime)
	local partyTimeCfgList = SocialPartyData[dailyStartTime] or SocialPartyData[tonumber(dailyStartTime)]

	if not Utils.isTable(partyTimeCfgList) then
		return nil, nil
	end

	local dayBegin = TimeUtils.getAreaDayBegin(Time.secondCache)
	local now = Time.secondCache

	for _, rangeDayBegin in ipairs({
		dayBegin - Const.SECONDS_ONE_DAY,
		dayBegin
	}) do
		local startTime, endTime = getTeaPartyRangeByDay(partyTimeCfgList, rangeDayBegin)

		if startTime ~= nil and endTime ~= nil and startTime <= now and now < endTime then
			return startTime, endTime
		end
	end

	return getTeaPartyRangeByDay(partyTimeCfgList, dayBegin)
end

function ClientActivityUtils.isTeaPartyOpenNow(eventId)
	local gameEventCfg = GameEventData[eventId]

	if gameEventCfg == nil then
		return true
	end

	local guideId = gameEventCfg.guideId

	if guideId == nil then
		return true
	end

	local guideCfg = EventCommonGuideData[guideId]

	if guideCfg == nil then
		return true
	end

	local dailyStartTime = guideCfg.dailyStartTime

	if dailyStartTime == nil then
		return true
	end

	local startTime, endTime = ClientActivityUtils.getTeaPartyOpenTimeRange(dailyStartTime)

	if startTime == nil or endTime == nil then
		return true
	end

	local now = Time.secondCache

	return startTime <= now and now < endTime
end

function ClientActivityUtils.getTeaPartyDailyRedDotKey(eventId)
	local dayBegin = TimeUtils.getAreaDayBegin(Time.secondCache)

	return string.format("TeaParty_%d_%d", eventId, dayBegin)
end

function ClientActivityUtils.getMysteriousMerchantDailyRedDotKey(eventId)
	local dayBegin = TimeUtils.getAreaDayBegin(Time.secondCache)

	return string.format("MysteriousMerchant_%d_%d", eventId, dayBegin)
end

function ClientActivityUtils.getMysteriousMerchantRedDotStyle(eventId)
	if not pg.me or not eventId or not ClientActivityUtils.isEventOpen(eventId) or not ActivityUtils.getOprActivityUnlockCond(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	local dailyKey = ClientActivityUtils.getMysteriousMerchantDailyRedDotKey(eventId)
	local notRead = pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, dailyKey, true)

	return notRead == true and RedDotConst.RedDotStyle.NEW or RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getMysteriousMerchantRedDotStyle(eventId)
	return ClientActivityUtils.getMysteriousMerchantRedDotStyle(eventId)
end

function ClientActivityUtils.refreshMysteriousMerchantRedDots(eventId)
	if not pg.global or not pg.global.refreshRedDotState then
		return
	end

	if not eventId then
		local isOpen, activeEventId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.MysteriousMerchant, pg.me)

		eventId = isOpen and activeEventId or nil
	end

	if eventId then
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_MYSTERIOUS_MERCHANT_GOTO, eventId))
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	end

	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
end

function ClientActivityUtils.markMysteriousMerchantRead(eventId)
	if not pg.me then
		return false
	end

	if eventId then
		local eventData = GameEventData[eventId]

		if not eventData or eventData.eventType ~= ActivityConst.EventType.MysteriousMerchant then
			return false
		end
	else
		local isOpen, activeEventId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.MysteriousMerchant, pg.me)

		if not isOpen or not activeEventId then
			return false
		end

		eventId = activeEventId
	end

	local dailyKey = ClientActivityUtils.getMysteriousMerchantDailyRedDotKey(eventId)

	pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, dailyKey, false)
	pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId), false)
	ClientActivityUtils.refreshMysteriousMerchantRedDots(eventId)

	return true
end

function ClientActivityUtils._isTeaPartyDailyRewardFull()
	local cfg = SysConfigData.SOCIAL_PARTY_DAILY_MAX_ITEM_NUM

	if not Utils.isTable(cfg) then
		return false
	end

	local acquired = {}

	if pg.me ~= nil and pg.me.cafeGatheringDailyAcquired ~= nil then
		acquired = pg.me.cafeGatheringDailyAcquired
	end

	for _, item in ipairs(cfg) do
		local itemId, maxNum = ItemUtils.getConditionConvertedItemId(pg.me, item[1]), item[2]

		if itemId ~= nil and maxNum ~= nil and maxNum > (acquired[itemId] or 0) then
			return false
		end
	end

	return true
end

function ClientActivityUtils._getTeaPartyRedDotStyle(eventId)
	if not ClientActivityUtils.isTeaPartyOpenNow(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	if ClientActivityUtils._isTeaPartyDailyRewardFull() then
		return RedDotConst.RedDotStyle.NONE
	end

	if pg.me == nil then
		return RedDotConst.RedDotStyle.NONE
	end

	local dailyKey = ClientActivityUtils.getTeaPartyDailyRedDotKey(eventId)
	local notRead = pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, dailyKey, true)

	if notRead == true then
		return RedDotConst.RedDotStyle.POINT
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getPetSaveRedDotStyle(eventId)
	if ClientActivityUtils.checkPetSavePoint(eventId) then
		return RedDotConst.RedDotStyle.POINT
	end

	if ClientActivityUtils.checkPetSaveRewardPoint() then
		return RedDotConst.RedDotStyle.REWARD
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getWeekWishRedDotStyle(eventId)
	if not eventId then
		return RedDotConst.RedDotStyle.NONE
	end

	local curActivityId = GameEventData[eventId].phase
	local hasGetReward = pg.me.activityVotePetSucc and pg.me.activityVotePetSucc[curActivityId] ~= nil
	local votePet = pg.me.activityVotePet and pg.me.activityVotePet[curActivityId]
	local activityData = ActivityPetVoteData[curActivityId]

	if not activityData then
		return RedDotConst.RedDotStyle.NONE
	end

	local now = Time.getSecond()
	local eventEndDayTime = Utils.getConfigTimeOfArea(activityData, "eventEndDayTime")
	local eventStartDayTime = Utils.getConfigTimeOfArea(activityData, "eventStartDayTime")
	local voteStartDayTime = Utils.getConfigTimeOfArea(activityData, "voteStartDayTime")
	local voteEndDayTime = Utils.getConfigTimeOfArea(activityData, "voteEndDayTime")

	if voteStartDayTime <= now and now < voteEndDayTime and not hasGetReward and not votePet then
		return RedDotConst.RedDotStyle.POINT
	end

	if eventStartDayTime <= now and now < eventEndDayTime and not hasGetReward and votePet then
		return RedDotConst.RedDotStyle.POINT
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getPuppetCatchRedDotStyle(eventId)
	local canGetRewardList = ActivityUtils.getLuckyPetCanRewardList(pg.me)

	for i = 1, #canGetRewardList do
		local canGet = canGetRewardList[i]
		local hasGet = pg.me.luckyPetDayRewarded[i]

		if canGet and not hasGet then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	local petSubmit = pg.me.luckyPetIdSubmit
	local petCatch = pg.me.luckyPetIdFinish

	if petSubmit and petCatch then
		for index, _ in ipairs(petCatch) do
			if petSubmit[index] ~= true and petCatch[index] == true then
				return RedDotConst.RedDotStyle.POINT
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getEnergyMatchRedDotStyle()
	local phase = ActivityUtils.getNewEnergyTheme(pg.me)
	local themeId = ActivityUtils.getEnergyThemeId(pg.me)
	local themeData = EnergyMatchThemeData[phase][themeId]
	local isJoinRedDotNew = pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_VITALITY_JOIN_RED_DOT, tostring(phase), true)

	if isJoinRedDotNew then
		return RedDotConst.RedDotStyle.POINT
	end

	local rewardDatas = themeData.award or {}

	for index = 1, #rewardDatas do
		if ClientActivityUtils.redDotReward_CheckVitalityRewardItem(phase, themeId, index) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getArkCarnRedDotStyle(eventId)
	for id, taskData in pairs(pg.me.arkCarnTasks) do
		if taskData.state == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	if pg.me.arkCarnStageState[3] and pg.me.arkCarnStageState[3] == 1 then
		local key = pg.me.uid .. "ArkCarn_GoTo"
		local gotoValue = pg.global.prefsCacheUtils:getInt(key, 0)

		if gotoValue == 0 then
			return RedDotConst.RedDotStyle.POINT
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getPuppetPhotoRedDotStyle(eventId)
	if pg.me.formResearchFinish == true and pg.me.formResearchRewarded ~= true then
		return RedDotConst.RedDotStyle.REWARD
	end

	if pg.me.formResearchObRewardFin == true and pg.me.formResearchObRewardRew ~= true then
		return RedDotConst.RedDotStyle.REWARD
	end

	local canGetRewardList = ActivityUtils.getFormResearchCanRewardList(pg.me)

	for i = 1, #canGetRewardList do
		local canGet = canGetRewardList[i]
		local hasGet = pg.me.formResearchStageRewarded[i]

		if canGet and not hasGet then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getRainbowPhotoRedDotStyle(eventId)
	if pg.me then
		local taskGroups = ActivityUtils.getForeverTaskGroupIds(eventId) or {}

		for _, taskGroupId in ipairs(taskGroups) do
			if ClientActivityUtils.getCanGetRewardByTaskGroupId(taskGroupId) then
				return RedDotConst.RedDotStyle.REWARD
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getCollaborateRedDotStyle(eventId)
	local taskGroups = ActivityUtils.getForeverTaskGroupIds(eventId)

	for _, groupId in ipairs(taskGroups or EMPTY_TABLE) do
		if ClientActivityUtils.getCanGetRewardByTaskGroupId(groupId) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getOfficialGroupRedDotStyle(eventId)
	return
end

function ClientActivityUtils._getRedBookRedDotStyle(eventId)
	local activityCfg = ActivateTasksData[eventId]
	local taskGroups = activityCfg and activityCfg.foreverTaskGroup

	if not taskGroups then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, groupId in ipairs(taskGroups) do
		local taskIdsCanReceive = ActivityUtils.getActTaskCanReceiveByGroupId(nil, groupId)

		if next(taskIdsCanReceive) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getEcologyTraceRedDotStyle(eventId, checkSearchPoint)
	if ClientActivityUtils.checkEcologyQusetPoint() then
		return RedDotConst.RedDotStyle.REWARD
	end

	if checkSearchPoint and ClientActivityUtils.checkEcologySearchPoint() then
		return RedDotConst.RedDotStyle.POINT
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getJourneyTrialRedDotStyle(eventId)
	local groups = ClientActivityUtils.REUNION_TRAINING_TASK_TYPE

	for _, taskGroupId in pairs(groups) do
		local taskIdsCanReceive = ActivityUtils.getActTaskCanReceiveByGroupId(nil, taskGroupId)

		if next(taskIdsCanReceive) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getAreaActivityRedDotStyle(eventId)
	if ActivityUtils.getOprActivityUnlockCond(eventId) == false then
		return RedDotConst.RedDotStyle.NONE
	end

	local eventData = GameEventData[eventId]
	local areaEventData = EventAreaActivityData[eventData.phase]

	if ClientActivityUtils.getCanGetRewardByTaskGroupId(areaEventData.relatedTaskGroupId) then
		return RedDotConst.RedDotStyle.REWARD
	end

	if ClientActivityUtils.getCanGetRewardByTaskGroupId(areaEventData.islandTaskGroupId) then
		return RedDotConst.RedDotStyle.POINT
	end

	for _, groupId in ipairs(areaEventData.petResearchTaskGroupId or EMPTY_TABLE) do
		if ClientActivityUtils.getCanGetRewardByTaskGroupId(groupId) then
			return RedDotConst.RedDotStyle.POINT
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getSignCfg(eventId)
	local eventData = GameEventData[eventId]

	if not eventData then
		return nil
	end

	if eventData.eventType == ActivityConst.EventType.SignNewbie then
		return EventSignNewbieData[eventData.phase]
	elseif eventData.eventType == ActivityConst.EventType.SignVersion or eventData.eventType == ActivityConst.EventType.LongTermSign then
		return EventSignVersionData[eventData.phase]
	end

	return nil
end

function ClientActivityUtils.getSignTaskGroupIds(eventId)
	local eventData = GameEventData[eventId]

	if eventData and eventData.eventType == ActivityConst.EventType.LongTermSign then
		return ActivityUtils.getForeverTaskGroupIds(eventId) or EMPTY_TABLE
	end

	local signCfg = ClientActivityUtils.getSignCfg(eventId)

	return signCfg and signCfg.taskGroupId and {
		signCfg.taskGroupId
	} or EMPTY_TABLE
end

function ClientActivityUtils.getSignRedDot(eventId)
	local taskGroupIds = ClientActivityUtils.getSignTaskGroupIds(eventId)

	for _, taskGroupId in ipairs(taskGroupIds) do
		local taskIdsCanReceive = ActivityUtils.getActTaskCanReceiveByGroupId(nil, taskGroupId)

		if next(taskIdsCanReceive) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getSignNewbieRedDotStyle(eventId)
	return ClientActivityUtils.getSignRedDot(eventId)
end

function ClientActivityUtils._getSignVersionRedDotStyle(eventId)
	return ClientActivityUtils.getSignRedDot(eventId)
end

function ClientActivityUtils._getLongTermSignRedDotStyle(eventId)
	return ClientActivityUtils.getSignRedDot(eventId)
end

function ClientActivityUtils.getLittleFirePersonProgressRedDotStyle(isPersonal)
	local taskType = isPersonal and ActivityConst.ActivityTaskType.LittleFire_PersonReward or ActivityConst.ActivityTaskType.LittleFire_GlobalReward
	local taskInfos = ClientActivityUtils.getTaskInfoByTaskType(ActivityConst.EventType.LittleFirePerson, taskType)

	for _, taskInfo in ipairs(taskInfos) do
		if taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getLittleFirePersonManualTaskRedDotStyle(eventId)
	local activityData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.LittleFirePerson)
	local base = activityData and activityData.activityBase

	if not base or not base:isGoing() or base.activityId ~= eventId then
		return RedDotConst.RedDotStyle.NONE
	end

	local maxProgress = ClientActivityUtils.getCommonMaxProgress(eventId, true)

	if maxProgress > 0 and maxProgress <= (activityData.notesPerson or 0) then
		return RedDotConst.RedDotStyle.NONE
	end

	local taskTypes = {
		ActivityConst.ActivityTaskType.Active_DailyTask,
		ActivityConst.ActivityTaskType.Active_WeeklyTask,
		ActivityConst.ActivityTaskType.Active_AchievementTask
	}

	for _, taskType in ipairs(taskTypes) do
		local taskInfos = ClientActivityUtils.getTaskInfoByTaskType(ActivityConst.EventType.LittleFirePerson, taskType)

		for _, taskInfo in ipairs(taskInfos) do
			if taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
				return RedDotConst.RedDotStyle.POINT
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getLittleFirePersonRedDotStyle(eventId)
	local personalStyle = ClientActivityUtils.getLittleFirePersonProgressRedDotStyle(true)

	if personalStyle == RedDotConst.RedDotStyle.REWARD then
		return personalStyle
	end

	local globalStyle = ClientActivityUtils.getLittleFirePersonProgressRedDotStyle(false)

	if globalStyle == RedDotConst.RedDotStyle.REWARD then
		return globalStyle
	end

	return ClientActivityUtils.getLittleFirePersonManualTaskRedDotStyle(eventId)
end

function ClientActivityUtils._compareLittleFirePersonRank(a, b)
	if a.sparkDays ~= b.sparkDays then
		return a.sparkDays > b.sparkDays
	end

	return a.friendOrder < b.friendOrder
end

function ClientActivityUtils.getLittleFirePersonRankList(eventId)
	local rankList = {}
	local chatSystem = pg.game and pg.game.chat

	if not chatSystem or not pg.me then
		return rankList
	end

	local sparkStreakDaysMap = pg.me.sparkStreakDaysMap or {}
	local sparkLastLightDayMap = pg.me.sparkLastLightDayMap or {}

	for friendOrder, friendInfo in ipairs(chatSystem:getFriendList() or EMPTY_TABLE) do
		local playerId = friendInfo.playerId or friendInfo.uid
		local uid = tostring(playerId or "")

		if uid ~= "" then
			local sparkDays = sparkStreakDaysMap[uid] or 0
			local lastLightDay = sparkLastLightDayMap[uid] or 0

			rankList[#rankList + 1] = {
				uid = uid,
				playerInfo = chatSystem:getPlayerInfo(playerId) or chatSystem:getPlayerInfo(uid),
				sparkDays = sparkDays,
				lastLightDay = lastLightDay,
				sparkedToday = lastLightDay == pg.me.lastDayUpdateTs,
				friendOrder = friendOrder
			}
		end
	end

	table.sort(rankList, ClientActivityUtils._compareLittleFirePersonRank)

	return rankList
end

function ClientActivityUtils.getLittleFireProgress(eventId, isPersonal)
	local activityData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.LittleFirePerson)

	if not activityData then
		return 0
	end

	if isPersonal then
		return activityData.notesPerson or 0
	end

	return activityData.notesGlobal or 0
end

function ClientActivityUtils._getLittleFireRewardItemCounts(activityBase, groupIds, taskType)
	local receivedCount, totalCount = 0, 0

	for _, groupId in ipairs(groupIds or EMPTY_TABLE) do
		local taskIds = ActivityUtils.getActTaskIdsByGroupType(groupId, taskType)

		for _, taskId in ipairs(taskIds) do
			local config = EventTaskData[taskId]
			local drop = config and DropData[config.award]
			local itemCount = 0

			for _, item in ipairs(drop and drop.fixedDrop or EMPTY_TABLE) do
				if item[1] == 990098 then
					itemCount = itemCount + item[2]
				end
			end

			totalCount = totalCount + itemCount

			local task = activityBase:getTaskInfoById(taskId)

			if task and (task.state == ActivityConst.TaskState.Received or task.state == ActivityConst.TaskState.Received_SendMail) then
				receivedCount = receivedCount + itemCount
			end
		end
	end

	return receivedCount, totalCount
end

function ClientActivityUtils.getLittleFireFestivalRewardCounts()
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.LittleFirePerson)
	local activityBase = activity and activity.activityBase

	if not activityBase or not activityBase:isGoing() then
		return 0, 0
	end

	local groups = ActivityUtils.getActivityTaskGroups(activityBase.activityId)

	if not groups then
		return 0, 0
	end

	local areaGroups = groups.areaForeverTaskGroup and groups.areaForeverTaskGroup[Utils.getServerArea()]
	local personalReceived, personalTotal = ClientActivityUtils._getLittleFireRewardItemCounts(activityBase, groups.foreverTaskGroup, ActivityConst.ActivityTaskType.LittleFire_PersonReward)
	local globalReceived, globalTotal = ClientActivityUtils._getLittleFireRewardItemCounts(activityBase, areaGroups, ActivityConst.ActivityTaskType.LittleFire_GlobalReward)

	return personalReceived + globalReceived, personalTotal + globalTotal
end

function ClientActivityUtils._getLittleFirePersonActivityAndPhaseData()
	local activityData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.LittleFirePerson)
	local activityPhase = activityData and activityData.activityBase and activityData.activityBase.activityPhase

	return activityData, activityPhase and EventLittleFirePersonData[activityPhase]
end

function ClientActivityUtils._getLittleFireCountItemId(eventId)
	local config = EventGlobalProgressData[eventId]

	return config and config.countItemId or ItemConst.ITEM_SPECIAL_MONEY_ACTLITFIRE_NOTE
end

function ClientActivityUtils.getLittleFireSparkDailyProgress()
	local activityData, phaseData = ClientActivityUtils._getLittleFirePersonActivityAndPhaseData()

	if not activityData or not phaseData then
		return 0, 0
	end

	local sparkPrize = phaseData.sparkPrize or {}
	local countItemId = ClientActivityUtils._getLittleFireCountItemId(activityData.activityBase.activityId)
	local noteNumPerSpark = sparkPrize[countItemId] or 0
	local currentTimes = activityData.noteGetTimesDailyBySpark or 0
	local totalTimes = phaseData.sparkDailyTimes or 0

	return currentTimes * noteNumPerSpark, totalTimes * noteNumPerSpark
end

function ClientActivityUtils.getLittleFireDailyTaskRewardProgress(eventId)
	local config = ActivateTasksData[eventId]
	local countItemId = ClientActivityUtils._getLittleFireCountItemId(eventId)
	local received, total = 0, 0

	for _, task in ipairs(ClientActivityUtils.getTaskInfoList(config and config.dailyTaskGroup, true)) do
		local hasReceived = task.taskState == ActivityConst.TaskState.Received or task.taskState == ActivityConst.TaskState.Received_SendMail
		local drop = DropData[task.taskAward]

		for _, item in ipairs(drop and drop.fixedDrop or EMPTY_TABLE) do
			if item[1] == countItemId then
				total = total + item[2]

				if hasReceived then
					received = received + item[2]
				end
			end
		end
	end

	return received, total
end

function ClientActivityUtils.getLittleFireStatueInteractDailyProgress()
	local activityData, phaseData = ClientActivityUtils._getLittleFirePersonActivityAndPhaseData()

	if not activityData or not phaseData then
		return 0, 0, false
	end

	local currentTimes = activityData.litFireManInteractDailyTimes or 0
	local totalTimes = phaseData.dailyStatueInteractTime or 0

	return currentTimes, totalTimes, totalTimes > 0 and currentTimes < totalTimes
end

function ClientActivityUtils._getLittleFirePersonRedDotStyle(eventId)
	return ClientActivityUtils.getLittleFirePersonRedDotStyle(eventId)
end

function ClientActivityUtils._getStarPlanGuideItemRedDotStyle(index)
	if index == 2 then
		return pg.global.ui.SpecialTrainNew.model:redDot_GetSpecialTrainState() or RedDotConst.RedDotStyle.NONE
	elseif index == 3 then
		return LuaUIUtils.SchoolGuide_getDailyActiveRedDotStyle() or RedDotConst.RedDotStyle.NONE
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.checkPetResearchPoint()
	return
end

function ClientActivityUtils.checkPetResearchReward(subType)
	if subType == 2 then
		if pg.me.formResearchFinish == true and pg.me.formResearchRewarded ~= true then
			return true
		end

		if pg.me.formResearchObRewardFin == true and pg.me.formResearchObRewardRew ~= true then
			return true
		end

		local canGetRewardList = ActivityUtils.getFormResearchCanRewardList(pg.me)

		for i = 1, #canGetRewardList do
			local canGet = canGetRewardList[i]
			local hasGet = pg.me.formResearchStageRewarded[i]

			if canGet and not hasGet then
				return true
			end
		end
	elseif subType == 1 then
		local canGetRewardList = ActivityUtils.getLuckyPetCanRewardList(pg.me)

		for i = 1, #canGetRewardList do
			local canGet = canGetRewardList[i]
			local hasGet = pg.me.luckyPetDayRewarded[i]

			if canGet and not hasGet then
				return true
			end
		end
	end

	return false
end

function ClientActivityUtils.redDotPoint_CheckPetResearchCatchItem(index)
	if not pg.me or not pg.me.luckyPetDayRewarded then
		return false
	end

	local canGetRewardList = ActivityUtils.getLuckyPetCanRewardList(pg.me)

	return canGetRewardList[index] == true and not pg.me.luckyPetDayRewarded[index]
end

function ClientActivityUtils.redDotPoint_CheckPetResearchPhotoItem(index)
	if not pg.me or not pg.me.formResearchStageRewarded then
		return false
	end

	local canGetRewardList = ActivityUtils.getFormResearchCanRewardList(pg.me)

	return canGetRewardList[index] == true and not pg.me.formResearchStageRewarded[index]
end

function ClientActivityUtils.redDotPoint_CheckDailyActiveRewardItem(taskId)
	if not pg.me or not ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.DailyActive) then
		return false
	end

	return ActivityUtils.getActTaskState(pg.me, taskId) == ActivityConst.TaskState.Finihed_CanRecv
end

function ClientActivityUtils.checkPetSaveFinish()
	return pg.me.activityPetSaveData and pg.me.activityPetSaveData.savePetInfo and pg.me.activityPetSaveData.savePetInfo.entityId and pg.me.activityPetSaveData.savePetInfo.entityId ~= ""
end

function ClientActivityUtils.checkPetSaveCurWeek()
	local typeData = PetSaveManualData[pg.me.activityPetSaveData and pg.me.activityPetSaveData.pshase or 1]
	local maxIndex = 0
	local saveType = 1

	if not typeData or not next(typeData) then
		return maxIndex
	end

	for type, weekData in ipairs(typeData) do
		for i, weekCfg in pairs(weekData) do
			local time = Utils.getConfigTimeOfArea(weekCfg, "startTime")

			if time <= Time.secondCache and maxIndex < i then
				maxIndex = i
				saveType = type
			end
		end
	end

	return maxIndex
end

function ClientActivityUtils.checkPetSaveChangeLimit()
	return (pg.me.activityPetSaveData and pg.me.activityPetSaveData.saveTimes or 0) < SysConfigData.PETSAVE_CHANGE_TIME
end

function ClientActivityUtils.checkPetSaveFirstWeek(weekIndex)
	local typeData = PetSaveManualData[pg.me.activityPetSaveData and pg.me.activityPetSaveData.pshase or 1]
	local firstStartTime, minIndex

	if not typeData or not next(typeData) then
		return nil
	end

	for type, weekData in ipairs(typeData) do
		for i, weekCfg in pairs(weekData) do
			local time = Utils.getConfigTimeOfArea(weekCfg, "startTime")

			if not firstStartTime or time < firstStartTime then
				firstStartTime = time
				minIndex = i
			end
		end
	end

	return weekIndex == minIndex
end

function ClientActivityUtils.checkIsPetSaveType(weekIndex)
	return PetSaveManualSubactData[weekIndex] and PetSaveManualSubactData[weekIndex].typeId == 2
end

function ClientActivityUtils.checkPetSave(eventId)
	local curWeek = ClientActivityUtils.checkPetSaveCurWeek()

	return ClientActivityUtils.checkIsPetSaveType(curWeek) and not ClientActivityUtils.checkPetSaveFinish()
end

function ClientActivityUtils.getPetSaveVideoName(weekIndex)
	local weekCfg = PetSaveManualSubactData[weekIndex]
	local videoName = weekCfg and weekCfg.videoName

	if string.isNilOrEmpty(videoName) then
		return nil
	end

	return videoName
end

function ClientActivityUtils.checkPetSavePoint(eventId)
	local isOpen = ClientActivityUtils.isEventOpen(eventId)
	local eventData = GameEventData[eventId]

	if not eventData then
		return false
	end

	local isShow = false
	local eventTimeCfg = Utils.getEventTimeConfig(eventId)

	if eventTimeCfg.tabEndDayTime then
		isShow = Time.secondCache >= eventTimeCfg.tabEndDayTime - 72000 and Time.secondCache <= eventTimeCfg.tabEndDayTime
	end

	if isOpen and not ClientActivityUtils.checkPetSaveFinish() and isShow then
		return true
	end

	return false
end

function ClientActivityUtils.checkPetSaveRewardPoint()
	if not pg.me.activityPetSaveData or pg.me.activityPetSaveData.pshase == 0 then
		return false
	end

	local typeData = PetSaveManualData[pg.me.activityPetSaveData.pshase or 1]

	if typeData and pg.me.activityPetSaveData and next(pg.me.activityPetSaveData) then
		for i, weekCfg in pairs(typeData[1]) do
			local time = Utils.getConfigTimeOfArea(weekCfg, "endTime")

			if time <= Time.secondCache and (pg.me.activityPetSaveData[i] and pg.me.activityPetSaveData[i].received == 0 or not pg.me.activityPetSaveData[i]) then
				return true
			end
		end
	end

	return false
end

function ClientActivityUtils.getEcoTraceActivityData()
	return ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.EcologyTrace)
end

function ClientActivityUtils.getEcoTraceActivityPhase()
	local activityData = ClientActivityUtils.getEcoTraceActivityData()

	return activityData and activityData.activityBase and activityData.activityBase.activityPhase or 0
end

function ClientActivityUtils.checkEcologySearchPoint()
	local activityData = ClientActivityUtils.getEcoTraceActivityData()

	return ClientActivityUtils.getEcoTracePetId() and activityData and activityData.ecoTraceSearchCnt > 0 and activityData.ecoTraceSearchMarkId == 0 or false
end

function ClientActivityUtils.checkEcologyQusetPoint()
	local taskUI = pg.global.ui.eventEcoTraceTask
	local model = taskUI and taskUI.model

	return ClientActivityUtils.getEcoTracePetId() and model and model:hasRewardCanGet() or false
end

function ClientActivityUtils.checkEcologyCenterPoint()
	local activityData = ClientActivityUtils.getEcoTraceActivityData()
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()
	local projectBoost = ecoCfgs and ecoCfgs.projectBoost and ecoCfgs.projectBoost[Const.ECO_TRACE_PROJECT.Shiny]
	local needCount = math.max(tonumber(projectBoost and projectBoost[1]) or 0, 0)
	local curStage = tonumber(activityData and activityData.ecoTraceSearchProjStage) or 0
	local compTaskNum = math.max(tonumber(activityData and activityData.ecoTraceSearchProjCompTaskNum) or 0, 0)

	return curStage == Const.ECO_TRACE_PROJECT.Shiny and needCount > 0 and needCount <= compTaskNum
end

function ClientActivityUtils.checkEcoTraceSearchNearEnd(eventId)
	local petId = ClientActivityUtils.getEcoTracePetId()
	local ecoTraceCfg = EcoTraceSearchData[petId]

	if not ecoTraceCfg or not next(ecoTraceCfg) then
		return false
	end

	local eventTimeCfg = Utils.getEventTimeConfig(eventId)

	return eventTimeCfg.tabEndDayTime and ecoTraceCfg.durtime and eventTimeCfg.tabEndDayTime - Time.getSecond() <= ecoTraceCfg.durtime
end

function ClientActivityUtils.getEcoTracePetId()
	local activityData = ClientActivityUtils.getEcoTraceActivityData()

	if not activityData or activityData.ecoTracePetId == 0 then
		return nil
	end

	return activityData.ecoTracePetId
end

function ClientActivityUtils.getEcoTraceMarkRadius()
	local petId = ClientActivityUtils.getEcoTracePetId()
	local ecoTraceCfg = EcoTraceSearchData[petId]

	if not ecoTraceCfg or not next(ecoTraceCfg) then
		return 0
	end

	return ecoTraceCfg.radius or 0
end

function ClientActivityUtils.getEcoTraceActivityCfg()
	local phase = ClientActivityUtils.getEcoTraceActivityPhase()

	return EcoTraceActivityData[phase] or nil
end

function ClientActivityUtils.getNextEcoTraceSearchTime()
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()

	if not ecoCfgs then
		return 0
	end

	local nextStartTime = 0

	if ecoCfgs.periodStartTimes then
		local curTime = Time.secondCache

		for i, _ in ipairs(ecoCfgs.periodStartTimes) do
			local startTime = Utils.getConfigTimeOfArea(ecoCfgs.periodStartTimes, i)

			if startTime and curTime <= startTime and (nextStartTime == 0 or startTime < nextStartTime) then
				nextStartTime = startTime
			end
		end
	end

	return nextStartTime
end

function ClientActivityUtils.getEcoTraceProInfo(stage)
	local proInfoList = {}
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()

	if not ecoCfgs then
		return {}
	end

	local curPro = ClientActivityUtils.getEcoStagePro(stage)
	local boosts = ecoCfgs.projectBoost and ecoCfgs.projectBoost[stage]

	for i = 1, boosts[1] do
		local proNum = ClientActivityUtils.getEcoStageProNum(stage, i)

		proInfoList[i] = {
			pro = proNum,
			state = curPro == i and "CurrentEffect" or i < curPro and "completed" or "incomplete"
		}
	end

	return proInfoList
end

local function isEcoStageFinished(stage, ecoCfgs)
	local activityData = ClientActivityUtils.getEcoTraceActivityData()
	local curStage = tonumber(activityData and activityData.ecoTraceSearchProjStage) or 0

	if curStage <= 0 then
		return false
	end

	if stage < curStage then
		return true
	end

	if curStage ~= stage then
		return false
	end

	if stage ~= Const.ECO_TRACE_PROJECT.Shiny then
		return false
	end

	local projectBoost = ecoCfgs and ecoCfgs.projectBoost and ecoCfgs.projectBoost[stage]
	local needCount = math.max(tonumber(projectBoost and projectBoost[1]) or 0, 0)
	local compTaskNum = math.max(tonumber(activityData and activityData.ecoTraceSearchProjCompTaskNum) or 0, 0)

	return needCount > 0 and needCount <= compTaskNum
end

function ClientActivityUtils.getEcoStageInfo(isSearchInfo)
	local activityData = ClientActivityUtils.getEcoTraceActivityData()
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()
	local stageInfo = {}
	local curStage = math.min(math.max(tonumber(activityData and activityData.ecoTraceSearchProjStage) or 1, Const.ECO_TRACE_PROJECT.Maturity), Const.ECO_TRACE_PROJECT.Shiny)

	for stage = Const.ECO_TRACE_PROJECT.Maturity, Const.ECO_TRACE_PROJECT.Shiny do
		local state = UIConst.EventEcoTraceState.UnLock

		if isEcoStageFinished(stage, ecoCfgs) then
			state = UIConst.EventEcoTraceState.Active
		elseif stage == curStage then
			state = UIConst.EventEcoTraceState.Researching
		end

		if isSearchInfo then
			if stage <= (activityData and activityData.ecoTraceSearchStageRecord or 1) then
				table.insert(stageInfo, {
					stage = stage,
					state = state
				})
			end
		else
			stageInfo[stage] = {
				state = state
			}
		end
	end

	return stageInfo, curStage
end

function ClientActivityUtils.getEcoStagePro(stage)
	local activityData = ClientActivityUtils.getEcoTraceActivityData()
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()

	if not ecoCfgs then
		return 0, 0
	end

	local boosts = ecoCfgs.projectBoost and ecoCfgs.projectBoost[stage]
	local maxPro = math.max(tonumber(boosts and boosts[1]) or 0, 0)
	local curStage = tonumber(activityData and activityData.ecoTraceSearchProjStage) or 0
	local curStagePro = math.max(tonumber(activityData and activityData.ecoTraceSearchProjCompTaskNum) or 0, 0)

	if maxPro <= 0 then
		return 0, 0
	end

	if stage == curStage then
		return curStagePro, maxPro
	end

	if curStage > 0 and stage < curStage then
		return maxPro, maxPro
	end

	return 0, maxPro
end

function ClientActivityUtils.getEcoStageProNum(stage, setPro)
	local ecoCfgs = ClientActivityUtils.getEcoTraceActivityCfg()

	if not ecoCfgs then
		return 0, 0
	end

	local chosePetId = ClientActivityUtils.getEcoTracePetId()
	local ecoSearchCfg = chosePetId and EcoTraceSearchData[chosePetId] or nil
	local curPro, maxPro = ClientActivityUtils.getEcoStagePro(stage)
	local projectBoost = ecoCfgs.projectBoost and ecoCfgs.projectBoost[stage]
	local boostNeedCount = math.max(tonumber(projectBoost and projectBoost[1]) or 0, 0)
	local boostMaxAdd = math.max(tonumber(projectBoost and projectBoost[2]) or 0, 0)

	curPro = setPro or curPro

	local safeCurPro = math.max(tonumber(curPro) or 0, 0)
	local addNum, maxNum = 0, 1

	if stage == Const.ECO_TRACE_PROJECT.Maturity then
		local weights = ecoSearchCfg and ecoSearchCfg.puppetWeights or nil
		local leftWeight = math.max(tonumber(weights and weights[1]) or 0, 0)
		local rightWeight = math.max(tonumber(weights and weights[2]) or 0, 0)
		local totalWeight = leftWeight + rightWeight
		local addWeight = curPro / maxPro * boostMaxAdd

		if totalWeight <= 0 or rightWeight <= 0 or boostMaxAdd <= 0 then
			return 0, 100
		end

		local baseRate = rightWeight / totalWeight
		local curRate = (rightWeight + addWeight) / (totalWeight + addWeight)
		local maxRate = (rightWeight + boostMaxAdd) / (totalWeight + boostMaxAdd)

		addNum = math.max((curRate - baseRate) / baseRate, 0)
		maxNum = math.max((maxRate - baseRate) / baseRate, 0)
	elseif stage == Const.ECO_TRACE_PROJECT.Shiny then
		local baseRate = ecoSearchCfg.shinyRate or 1
		local targetPro = safeCurPro / boostNeedCount * boostMaxAdd

		if targetPro <= 0 then
			return 0, 100
		end

		addNum = math.min(targetPro, boostMaxAdd) / baseRate
		maxNum = 1
	else
		local addMulti = ecoSearchCfg.param[safeCurPro]
		local maxMulti = ecoSearchCfg.param[maxPro]
		local baseRates = PetTalentRandomGroupData[1].value[2]
		local totalNum = 0
		local totalNumMax = 0
		local baseRate = baseRates[4] / 1

		for i, v in ipairs(baseRates) do
			local addRate = addMulti and v * addMulti[i] or 0
			local addRateMax = v * maxMulti[i]

			totalNum = totalNum + addRate
			totalNumMax = totalNum + addRateMax

			if i == #baseRates then
				addNum = addRate / totalNum / baseRate
				maxNum = addRateMax / totalNumMax / baseRate
			end
		end
	end

	return math.ceil(addNum * 100), math.ceil(maxNum * 100)
end

function ClientActivityUtils.redDotReward_CheckVitalityRewardItem(phase, themeId, rewardIndex)
	local themeData = EnergyMatchThemeData[phase][themeId]
	local curScore = pg.me.energyMatchJoinSum[themeId]
	local getIndex = pg.me.energyMatchAwardFlag[themeId] or 0

	if not curScore then
		return false
	end

	local rewardItem = themeData.award[rewardIndex]

	if rewardItem and curScore >= rewardItem[1] and getIndex < rewardIndex then
		return true
	end

	return false
end

function ClientActivityUtils._isInLeylineTreeUpTime(cfg)
	if not cfg then
		local attrName = ActivityConst.NewFrameEventAttriName[ActivityConst.EventType.LeylineTreeUp]
		local actData = attrName and pg.me[attrName]
		local phase = actData and actData.activityBase and actData.activityBase.activityPhase

		cfg = EventLeylineTreeUpData[phase]
	end

	local upStartTime = cfg and Utils.getConfigTimeOfArea(cfg, "upStartTime")
	local upEndTime = cfg and Utils.getConfigTimeOfArea(cfg, "upEndTime")
	local now = Time.secondCache

	return upStartTime and upEndTime and upStartTime <= now and now < upEndTime or false
end

function ClientActivityUtils._getLeylineTreeUpRedDotStyle(eventId)
	local eventCfg = GameEventData[eventId]

	if not eventCfg or eventCfg.eventType ~= ActivityConst.EventType.LeylineTreeUp then
		return RedDotConst.RedDotStyle.NONE
	end

	if not ClientActivityUtils._isInLeylineTreeUpTime() then
		return RedDotConst.RedDotStyle.NONE
	end

	local taskMap = ActivityUtils.getActTaskMap(pg.me, eventCfg.eventType)

	if not taskMap then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, taskInfo in pairs(taskMap) do
		if taskInfo.state == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

ClientActivityUtils.ReturnTaskGroup = {
	Daily = 2,
	Sign = 1,
	Progress = 4,
	Achievement = 3
}

function ClientActivityUtils.getReturnRedDotState(eventId)
	local style = RedDotConst.RedDotStyle
	local state = {
		sign = style.NONE,
		daily = style.NONE,
		achievement = style.NONE,
		progress = style.NONE,
		petSelect = style.NONE,
		petReward = style.NONE,
		task = style.NONE,
		activity = style.NONE
	}
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)

	if not actData or actData.activityBase.activityId ~= eventId then
		return state
	end

	local eventCfg = GameEventData[eventId]
	local taskMap = eventCfg and ActivityUtils.getActTaskMap(pg.me, eventCfg.eventType)

	if taskMap then
		local groups = {
			sign = ClientActivityUtils.ReturnTaskGroup.Sign,
			daily = ClientActivityUtils.ReturnTaskGroup.Daily,
			achievement = ClientActivityUtils.ReturnTaskGroup.Achievement,
			progress = ClientActivityUtils.ReturnTaskGroup.Progress
		}

		for name, groupType in pairs(groups) do
			for _, groupId in ipairs(ClientActivityUtils.getReturnTaskGroups(eventId, groupType)) do
				for _, taskId in ipairs(ActivityUtils.getActTaskIdsByGroupId(groupId)) do
					local task = taskMap[taskId]

					if task and task.state == ActivityConst.TaskState.Finihed_CanRecv then
						state[name] = style.REWARD

						break
					end
				end
			end
		end
	end

	if actData.receivedPetFlag ~= 1 then
		if (actData.selectedPetId or 0) == 0 then
			state.petSelect = style.POINT
		elseif ClientActivityUtils.isReturnReceiveCondMeet(eventId) then
			state.petReward = style.REWARD
		end
	end

	if state.progress == style.REWARD or state.petReward == style.REWARD then
		state.task = style.REWARD
	elseif state.daily ~= style.NONE or state.achievement ~= style.NONE or state.petSelect ~= style.NONE then
		state.task = style.POINT
	end

	state.activity = state.sign == style.REWARD and style.REWARD or state.task

	return state
end

function ClientActivityUtils._getReturnRedDotStyle(eventId)
	return ClientActivityUtils.getReturnRedDotState(eventId).activity
end

function ClientActivityUtils.getReturnActivityConfig(eventId)
	local cfg = GameEventData[eventId]

	return cfg and EventReturnConfigData[cfg.phase]
end

function ClientActivityUtils.getReturnTaskGroups(eventId, groupType)
	if groupType == ClientActivityUtils.ReturnTaskGroup.Daily then
		return {
			ActivityUtils.getDailyTaskGroupId(eventId)
		}
	end

	local groupIndex

	if groupType == ClientActivityUtils.ReturnTaskGroup.Sign then
		groupIndex = 1
	elseif groupType == ClientActivityUtils.ReturnTaskGroup.Achievement then
		groupIndex = 2
	elseif groupType == ClientActivityUtils.ReturnTaskGroup.Progress then
		groupIndex = 3
	end

	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)
	local taskConfig = ActivateTasksData[eventId]
	local customGroups = taskConfig and taskConfig.customForeverTaskGroup
	local groupIds = actData and customGroups and customGroups[actData.returnDays]
	local groupId = groupIds and groupIndex and groupIds[groupIndex]

	return groupId and {
		groupId
	} or {}
end

function ClientActivityUtils.isReturnReceiveCondMeet(eventId)
	local actCfg = ClientActivityUtils.getReturnActivityConfig(eventId)

	if not actCfg then
		return false
	end

	local condId = actCfg.canReceiveCond or 0

	if condId == 0 then
		return true
	end

	return pg.me and pg.me.triggerMap and pg.me.triggerMap:isCompleteOrMeetCondition(condId) or false
end

function ClientActivityUtils._getGrowthGiftRedDotStyle(eventId)
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.GrowthGift)

	if not actData then
		return RedDotConst.RedDotStyle.NONE
	end

	if actData.receivedPetFlag == 1 then
		local videoStyle = ClientActivityUtils.getGrowthGiftVideosRedDotStyle(eventId)

		if videoStyle == RedDotConst.RedDotStyle.REWARD then
			return videoStyle
		end

		local activateTaskCfg = ActivateTasksData[eventId]
		local taskGroupId = activateTaskCfg and activateTaskCfg.foreverTaskGroup and activateTaskCfg.foreverTaskGroup[1]

		for _, taskInfo in ipairs(ClientActivityUtils.getTaskInfoList(taskGroupId, true)) do
			if taskInfo.taskState == ActivityConst.TaskState.Finihed_CanRecv then
				return RedDotConst.RedDotStyle.REWARD
			end
		end

		return videoStyle
	end

	if (actData.selectedPetId or 0) == 0 then
		return RedDotConst.RedDotStyle.POINT
	end

	local eventCfg = GameEventData[eventId]
	local actCfg = eventCfg and EventGrowthGiftData[eventCfg.phase]
	local condId = actCfg and actCfg.canReceiveCond or 0

	if condId == 0 then
		return RedDotConst.RedDotStyle.REWARD
	end

	if pg.me and pg.me.triggerMap and pg.me.triggerMap:isCompleteOrMeetCondition(condId) then
		return RedDotConst.RedDotStyle.REWARD
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getGrowthGiftVideosRedDotStyle(eventId)
	local result = RedDotConst.RedDotStyle.NONE

	for videoId in pairs(EventGrowthGiftVideoData) do
		local style = ClientActivityUtils.getGrowthGiftVideoRedDotStyle(eventId, videoId)

		if style == RedDotConst.RedDotStyle.REWARD then
			return style
		end

		if style == RedDotConst.RedDotStyle.POINT then
			result = style
		end
	end

	return result
end

function ClientActivityUtils.getGrowthGiftVideoRedDotStyle(eventId, videoId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.GrowthGift)

	if not activity or activity.activityBase.activityId ~= eventId or activity.receivedPetFlag ~= 1 or not ActivityUtils.isOprActivityOpen(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	local eventCfg = GameEventData[eventId]
	local cfg = eventCfg and EventGrowthGiftData[eventCfg.phase]
	local rewardId = cfg and cfg.viewReward and cfg.viewReward[videoId]

	if not EventGrowthGiftVideoData[videoId] or not cfg or not cfg.viewTime or not cfg.viewTime[videoId] or not rewardId or rewardId <= 0 then
		return RedDotConst.RedDotStyle.NONE
	end

	local videoStates = activity.growthGiftVideoState
	local state = videoStates and videoStates[videoId] or ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED

	if state == ClientConst.GROWTH_GIFT_VIDEO_STATE.CLAIMED then
		return RedDotConst.RedDotStyle.NONE
	end

	if state == ClientConst.GROWTH_GIFT_VIDEO_STATE.READY_TO_CLAIM then
		return RedDotConst.RedDotStyle.REWARD
	end

	local path = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ITEM, eventId, videoId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, path, true) then
		return RedDotConst.RedDotStyle.POINT
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.refreshGrowthGiftVideoRedDots(eventId)
	for videoId in pairs(EventGrowthGiftVideoData) do
		local path = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ITEM, eventId, videoId)
		local style = ClientActivityUtils.getGrowthGiftVideoRedDotStyle(eventId, videoId)

		pg.global.setRedDot(path, nil, style ~= RedDotConst.RedDotStyle.NONE, style)
	end

	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ENTRY, eventId))
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
end

function ClientActivityUtils.markGrowthGiftVideoOpened(eventId, videoId)
	local path = string.format(RedDotConst.RedDotPath.EVENT_GROW_GIFT_VIDEO_ITEM, eventId, videoId)

	if not pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, path, true) then
		return
	end

	pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, path, false)
	ClientActivityUtils.refreshGrowthGiftVideoRedDots(eventId)
end

function ClientActivityUtils.getFirstTopupRedDotStyle()
	local taskList = ClientActivityUtils.getTaskInfoByTaskType(ActivityConst.EventType.FirstTopup, ActivityConst.ActivityTaskType.Active_AchievementTask)

	for _, taskData in ipairs(taskList) do
		if taskData.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getFirstTopupRedDotStyle()
	return ClientActivityUtils.getFirstTopupRedDotStyle()
end

function ClientActivityUtils._getCrossPlatformRedDotStyle()
	local taskList = ClientActivityUtils.getTaskInfoByActType(ActivityConst.EventType.CrossPlatform)

	for _, taskData in ipairs(taskList) do
		if taskData.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getLeylineTreeUpMapBlocks(cfg)
	local blocks = cfg and cfg.mapBlockIds or EMPTY_TABLE

	if not blocks[1] or Utils.isTable(blocks[1]) then
		return blocks
	end

	local result = {}

	for _, blockId in ipairs(blocks) do
		local blockCfg = MapBlockConfigData[blockId]
		local areaCfg = blockCfg and MapAreaConfigData[blockCfg.mapAreaId]
		local mapId = areaCfg and areaCfg.Mapid

		if mapId then
			result[mapId] = result[mapId] or {}

			table.insert(result[mapId], blockId)
		end
	end

	return result
end

function ClientActivityUtils.isLeylineTreeUpMapUnlocked(cfg, mapId)
	local conditionId = cfg and cfg.mapUnlockId and cfg.mapUnlockId[mapId]

	return not conditionId or conditionId == 0 or pg.me.triggerMap:isCompleteOrMeetCondition(conditionId)
end

function ClientActivityUtils.getLeylineTreeUpCounts(cfg, actData, mapId, blockId)
	local upCounts = cfg and cfg.upCounts or EMPTY_TABLE
	local group

	for _, entry in ipairs(upCounts) do
		if Utils.isTable(entry) then
			for i = 1, #entry - 1 do
				if entry[i] == blockId then
					group = entry

					break
				end
			end
		end

		if group then
			break
		end
	end

	local counts = actData and actData.blcokUpTimesDailys or EMPTY_TABLE

	if not group then
		local mapCounts = counts[mapId] or EMPTY_TABLE

		return upCounts[blockId] or 0, mapCounts[blockId] or 0
	end

	local used = 0

	for sceneId, blocks in pairs(ClientActivityUtils.getLeylineTreeUpMapBlocks(cfg)) do
		local mapCounts = counts[sceneId] or EMPTY_TABLE

		for i = 1, #group - 1 do
			for _, id in ipairs(blocks) do
				if id == group[i] then
					used = used + (mapCounts[id] or 0)

					break
				end
			end
		end
	end

	return group[#group], used
end

function ClientActivityUtils.isLeylineTreeUp(blockId)
	local result, activityId = ActivityUtils.isOprActivityUpOpenByType(ActivityConst.EventType.LeylineTreeUp)
	local isOpen, isNew = false, false

	if result then
		local attrName = ActivityConst.NewFrameEventAttriName[ActivityConst.EventType.LeylineTreeUp]
		local actData = attrName and pg.me[attrName]
		local phase = actData and actData.activityBase and actData.activityBase.activityPhase
		local cfg = EventLeylineTreeUpData[phase]
		local isInUpTime = ClientActivityUtils._isInLeylineTreeUpTime(cfg)
		local hasRemainTimes = false

		if isInUpTime then
			for mapId, blocks in pairs(ClientActivityUtils.getLeylineTreeUpMapBlocks(cfg)) do
				if ClientActivityUtils.isLeylineTreeUpMapUnlocked(cfg, mapId) then
					for _, mapBlockId in ipairs(blocks) do
						local total, used = ClientActivityUtils.getLeylineTreeUpCounts(cfg, actData, mapId, mapBlockId)

						if (not blockId or blockId == mapBlockId) and used < total then
							hasRemainTimes = true

							break
						end
					end
				end

				if hasRemainTimes then
					break
				end
			end
		end

		if hasRemainTimes then
			isOpen = true

			local key = ClientConst.PrefKey.EventIconUpNew .. activityId .. pg.me.uid

			isNew = pg.global.prefsCacheUtils:getBool(key, true)
		end
	end

	return isOpen, isNew, activityId
end

function ClientActivityUtils.setLeylineTreeUpWidget(container, active, overrideTxt)
	if not container then
		return
	end

	container:SetActive(active)

	if active then
		local txt = overrideTxt or pg.getGameString("UP_EVENT_TIP")

		if container:CheckURLLoaded() then
			local objectRef = container.content:GetComponent("ObjectReference")
			local upTxt = objectRef and objectRef:GetRefValue("txtNameUBaseText")

			if upTxt then
				ClientTextUtils.setText(upTxt, txt)
			end
		else
			container:LoadDefaultUrlManually(function(content)
				local objectRef = content:GetComponent("ObjectReference")
				local upTxt = objectRef and objectRef:GetRefValue("txtNameUBaseText")

				if upTxt then
					ClientTextUtils.setText(upTxt, txt)
				end
			end)
		end
	end
end

function ClientActivityUtils.isRogueRewardUp()
	local result, activityId = ActivityUtils.isOprActivityUpOpenByType(ActivityConst.EventType.MockBattle)
	local isOpen, isNew = false, false

	if result then
		isOpen = true

		local key = ClientConst.PrefKey.EventIconUpNew .. activityId .. pg.me.uid

		isNew = pg.global.prefsCacheUtils:getBool(key, true)
	end

	return isOpen, isNew, activityId
end

function ClientActivityUtils.getRogueRewardUpConfig()
	local isOpen, isNew, activityId = ClientActivityUtils.isRogueRewardUp()
	local remainCnt, totalCnt, curPlayCnt = 0, 0, 0

	if isOpen then
		local curCnt = pg.me and pg.me.upRogueExchangeCount or 0

		totalCnt = SysConfigData.mockBattle_UpLimit
		remainCnt = totalCnt - curCnt
		curPlayCnt = pg.me and pg.me.curUpRogueExchangeCount or 0
	end

	return remainCnt, totalCnt, curPlayCnt
end

function ClientActivityUtils.isRogueRewardUpWithRemainTimes()
	local isOpen, isNew, activityId = ClientActivityUtils.isRogueRewardUp()

	if not isOpen then
		return false, isNew, activityId
	end

	local remainCnt = ClientActivityUtils.getRogueRewardUpConfig()

	return remainCnt > 0, isNew, activityId
end

function ClientActivityUtils.initRogueRewardUpWidget(rootWidget, timesTxt)
	if not rootWidget then
		return
	end

	local isRewardUp = ClientActivityUtils.isRogueRewardUpWithRemainTimes()

	rootWidget:SetActive(isRewardUp)

	if isRewardUp then
		local remainCnt, totalCnt, curCostCnt = ClientActivityUtils.getRogueRewardUpConfig()
		local objectRef = rootWidget:GetComponent("ObjectReference")
		local timesUBaseText, curCostTxt

		if objectRef then
			timesUBaseText = objectRef:GetRefValue("timesUBaseText")
			curCostTxt = objectRef:GetRefValue("curCostTxt")
		end

		if timesTxt then
			timesUBaseText = timesTxt
		end

		if timesUBaseText then
			ClientTextUtils.setText(timesUBaseText, string.format("%s/%s", remainCnt, totalCnt))
		end

		if curCostTxt then
			ClientTextUtils.setText(curCostTxt, pg.getFormatText(pg.getGameString("MOCKBATTLE_UP_CONSUME"), curCostCnt))
		end
	end
end

function ClientActivityUtils.getPuppetPhotoClueAllText(templateId)
	local pData = PetData[templateId]

	if not pData then
		return {}
	end

	local res = {}
	local elementInfo = ElementPropData[pData.mainElementType] or {}
	local elementName = elementInfo.name_ch or "None"

	res[ActivityConst.PuppetPhotoClueType.Attr] = {
		pg.getGameString("PETSHAPE_ELEMENT"),
		pg.getLocalizationText(elementName)
	}

	local formName = LuaUIUtils.getPetFormName(templateId)

	res[ActivityConst.PuppetPhotoClueType.Form] = {
		pg.getGameString("PET_APPEARANCE"),
		formName
	}
	res[ActivityConst.PuppetPhotoClueType.Stage] = {
		pg.getGameString("PET_STAGE"),
		pg.getGameString("PET_STAGE_TXT_" .. pData.stage)
	}

	local career = pData.functionId or ""

	res[ActivityConst.PuppetPhotoClueType.Career] = {
		pg.getGameString("FILTER_ROLE"),
		pg.getLocalizationText(PetConfigData[string.format("petFunctionText%s", career)]) or ""
	}

	local exploreKeys = {}

	for key, data in pairs(ExploreAbilityData) do
		local num = pData[key] ~= nil and pData[key] or -1

		if type(num) == "boolean" and num or type(num) == "number" and num > 0 then
			table.insert(exploreKeys, key)
		end
	end

	local exploreStr = ""
	local exploreNameSet = {}

	for i = 1, #exploreKeys do
		local str = type(exploreKeys[i]) == "string" and pg.getLocalizationText(ExploreAbilityData[exploreKeys[i]].name) or pg.getLocalizationText(exploreKeys[i])

		if not exploreNameSet[str] then
			exploreNameSet[str] = true

			if exploreStr ~= "" then
				exploreStr = string.format("%s,%s", exploreStr, str)
			else
				exploreStr = str
			end
		end
	end

	res[ActivityConst.PuppetPhotoClueType.Explore] = {
		pg.getGameString("SC_EXPLOREABILITY"),
		exploreStr ~= "" and exploreStr or pg.getGameString("PETSHAPE_NOEXPLORE")
	}

	return res
end

function ClientActivityUtils.getAreaActivitySubTaskPrefCache(eventId, subTaskIndex, isFinish)
	if not eventId or not subTaskIndex then
		return 1
	end

	local prefix = isFinish and ClientConst.PrefKey.EventAreaActivityFinish or ClientConst.PrefKey.EventAreaActivityAppear

	return pg.global.prefsCacheUtils:getInt(prefix .. eventId .. subTaskIndex .. pg.me.uid, 0)
end

function ClientActivityUtils.onRenderRewardProgressItem(button, index, data, isProgressManaged)
	local itemComs = {}
	local objectReference = button.transform:GetComponent("ObjectReference")

	itemComs.button = button
	itemComs.progressNum = objectReference:GetRefValue("progressNum")
	itemComs.progress = objectReference:GetRefValue("progress")
	itemComs.rewardItemAnim = objectReference:GetRefValue("rewardItemAnim")
	itemComs.rewardItem = objectReference:GetRefValue("rewardItem")
	itemComs.progressItemObj = objectReference:GetRefValue("progressItemObj")
	itemComs.progressAnimation = objectReference:GetRefValue("progressAnimation")
	itemComs.specialRewardUButton = objectReference:GetRefValue("specialRewardUButton")
	itemComs.specialRewardUImage = objectReference:GetRefValue("specialRewardUImage")

	ClientTextUtils.setText(itemComs.progressNum, data.targetNum)

	if not isProgressManaged then
		itemComs.progress.value = data.progress or 0
	end

	local subData = {}
	local temp = LuaUIUtils.getRewardItemByDropId(data.dropId)

	if temp ~= nil and #temp > 0 then
		subData = temp[1]
	end

	table.merge(subData, data)

	subData.hasGet = data.state == ClientConst.RewardState.Claimed
	subData.canGet = data.state == ClientConst.RewardState.ReadyToClaim
	subData.hierarchyMode = 1
	subData.sortingOrder = 3

	LuaUIUtils.renderRewards(itemComs.rewardItem, nil, subData)

	if data.isSpecial then
		if itemComs.specialRewardUButton then
			itemComs.button:TryChangePage("Special", 1)

			function itemComs.specialRewardUButton.luaClick()
				LuaUIUtils.onRewardItemClick(itemComs.specialRewardUButton, subData)
			end
		end

		if itemComs.specialRewardUImage then
			itemComs.specialRewardUImage.url = LuaUIUtils.getIconByItemId(subData.id)
		end
	elseif itemComs.specialRewardUButton then
		itemComs.button:TryChangePage("Special", 0)

		itemComs.specialRewardUButton.luaClick = nil
	end

	return itemComs
end

function ClientActivityUtils._getEventTaskDataWithWarn(taskId, source)
	local taskData = EventTaskData and EventTaskData[taskId]

	if not taskData and LoggerManager.checkLogger(LoggerConst.ERROR) then
		logger:error("@ClientActivityUtils missing EventTaskData, source=%s, taskId=%s", tostring(source), tostring(taskId))
	end

	return taskData
end

function ClientActivityUtils.getTaskInfoList(taskGroupId, dontStateSort)
	local res = {}

	if not taskGroupId then
		return res
	end

	local taskIds = ActivityUtils.getActTaskIdsByGroupId(taskGroupId)

	for index, taskId in ipairs(taskIds) do
		local taskData = ClientActivityUtils._getEventTaskDataWithWarn(taskId, "getTaskInfoList")

		if taskData then
			res[#res + 1] = {
				taskId = taskId,
				taskTitle = taskData.eventTitle,
				taskDes = taskData.taskDes,
				taskCondition = taskData.taskCondition,
				taskAward = taskData.award,
				taskState = ActivityUtils.getActTaskState(pg.me, taskId) or 1,
				taskEvent = taskData.event,
				sourceId = taskData.sourceId,
				eventIcon = taskData.eventIcon,
				taskType = taskData.actTaskType,
				showIndex = taskData.sort or 1
			}
		end
	end

	local function sortFunc(a, b)
		local aState = a.taskState
		local bState = b.taskState

		if aState == bState or dontStateSort then
			local aSort = a.showIndex
			local bSort = b.showIndex

			if aSort == bSort then
				return a.taskId < b.taskId
			else
				return aSort < bSort
			end
		else
			local aPri = ActivityConst.TaskSortPri[aState]
			local bPri = ActivityConst.TaskSortPri[bState]

			return bPri < aPri
		end
	end

	table.sort(res, sortFunc)

	return res
end

function ClientActivityUtils.getTaskInfoByActType(actType)
	local res = {}

	if not actType or not pg.me then
		return res
	end

	local taskMap = ActivityUtils.getActTaskMap(pg.me, actType)

	if not taskMap then
		return res
	end

	local triggerMap = pg.me and pg.me.triggerMap

	for taskId, taskInfo in pairs(taskMap) do
		local taskData = ClientActivityUtils._getEventTaskDataWithWarn(taskId, "getTaskInfoByActType")

		if taskData then
			local progress = taskData.taskCondition and triggerMap:getConditionFinishCount(taskData.taskCondition, 1) or 0
			local target = taskData.taskCondition and triggerMap:getConditionTargetCount(taskData.taskCondition, 1) or 0

			res[#res + 1] = {
				taskId = taskId,
				taskTitle = taskData.eventTitle,
				taskDes = taskData.taskDes,
				taskCondition = taskData.taskCondition,
				taskAward = taskData.award,
				taskState = taskInfo.state or 1,
				taskEvent = taskData.event,
				sourceId = taskData.sourceId,
				eventIcon = taskData.eventIcon,
				taskType = taskData.actTaskType,
				taskGroupId = taskData.groupId,
				sort = taskData.sort,
				sparam = taskInfo.sparam,
				progress = taskInfo.state == ActivityConst.TaskState.UnFinished and progress or target,
				target = target
			}
		end
	end

	return res
end

function ClientActivityUtils.getTaskInfoByTaskId(actType, aTaskId)
	if not actType or not pg.me then
		return {}
	end

	local taskInfoList = ClientActivityUtils.getTaskInfoByActType(actType)

	if taskInfoList then
		for _, taskInfo in ipairs(taskInfoList) do
			if taskInfo.taskId == aTaskId then
				return taskInfo
			end
		end
	end
end

function ClientActivityUtils.getTaskInfoByTaskType(actType, taskType)
	local res = {}

	if not actType or not pg.me then
		return res
	end

	local taskInfoList = ClientActivityUtils.getTaskInfoByActType(actType)

	if taskInfoList then
		for _, taskInfo in ipairs(taskInfoList) do
			if taskInfo.taskType == taskType then
				res[#res + 1] = taskInfo
			end
		end
	end

	return res
end

function ClientActivityUtils._getPetDispatchRedDotStyle(eventId)
	local allTaskData = ClientActivityUtils.getTaskInfoByActType(ActivityConst.EventType.PetDispatch)

	for k, data in ipairs(allTaskData) do
		if data.taskState == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getPetDisPatchInfo(actType, taskId)
	local disPatchInfo
	local taskData = ClientActivityUtils.getTaskInfoByTaskId(ActivityConst.EventType.PetDispatch, taskId)

	if not taskData then
		return
	end

	if taskData.sparam then
		disPatchInfo = lume.deserialize(taskData.sparam)
	end

	return disPatchInfo
end

function ClientActivityUtils.getCanGetRewardByTaskGroupId(taskGroupId)
	local res = false
	local taskIds = ActivityUtils.getActTaskIdsByGroupId(taskGroupId)

	for _, taskId in ipairs(taskIds) do
		if ClientActivityUtils.getCanGetRewardByTaskId(taskId) then
			res = true

			break
		end
	end

	return res
end

function ClientActivityUtils.getCanGetRewardByTaskId(taskId)
	local taskData = ActivityUtils.getActTaskData(pg.me, taskId)

	if taskData and taskData.state == ActivityConst.TaskState.Finihed_CanRecv then
		return true
	end

	return false
end

function ClientActivityUtils.isPetHatchActivityOpen()
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.PetHatch)

	if activity then
		return activity.activityBase:isGoing()
	end

	return false
end

function ClientActivityUtils.getPetHatchActivityUpTimeRata()
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.PetHatch)

	if not activity or not activity.activityBase:isGoing() then
		return 0
	end

	local speedTimeRate = activity:getSpeedUpTimeRate() or 0

	return math.floor(speedTimeRate / 10)
end

function ClientActivityUtils.getMonthCardSpeedupHatchTime()
	local accelMinutes = MonthCardUtils.getPrivilegeReduceHatchTime()

	return accelMinutes
end

function ClientActivityUtils.checkPreHeatDone(activityId)
	if not ActivityUtils.checkActSwitchByActId(activityId) then
		return false
	end

	if not ActivityUtils.isOprActivityTabOpen(activityId, pg.me) then
		return false
	end

	local actType = GameEventData[activityId] and GameEventData[activityId].eventType or nil
	local preHeatsMap = pg.me.activityMapGuidePreheat

	if preHeatsMap and actType then
		return preHeatsMap[actType] and preHeatsMap[actType].preheated == 1
	end

	return false
end

function ClientActivityUtils.getCommonMaxProgress(eventId, isPersonal)
	local cfg = EventGlobalProgressData[eventId]

	if not cfg then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("@ClientActivityUtils missing EventGlobalProgressData, eventId=%s", tostring(eventId))
		end

		return 0
	end

	if isPersonal then
		return cfg.personalProgressMax or 0
	end

	local worldProgressMax = cfg.worldProgressMax

	if not Utils.isTable(worldProgressMax) then
		return 0
	end

	return worldProgressMax[Utils.getServerArea()] or 0
end

ClientActivityUtils.CHRISTMAS_EMAIL_MODULE_ID = 7

function ClientActivityUtils.getChristmasEntryEventId(eventId, entryKey)
	local modules = EventHolidayData[eventId]
	local entry = modules and modules[entryKey]
	local source = entry and ItemSourceData[entry.sourceId]
	local param = source and source.param
	local args = param and param[1] == "openUI" and param[2]
	local info = type(args) == "table" and args[2]

	return type(info) == "table" and info.id or nil
end

function ClientActivityUtils.getChristmasStarWishEventId(eventId)
	return ClientActivityUtils.getChristmasEntryEventId(eventId, 2)
end

function ClientActivityUtils.getChristmasLittleFireRedDotStyle(eventId)
	local childId = ClientActivityUtils.getChristmasEntryEventId(eventId, 1)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.LittleFirePerson)
	local base = activity and activity.activityBase

	if childId and base and base.activityId == childId and ClientActivityUtils.isEventOpen(childId) and ActivityUtils.getOprActivityUnlockCond(childId) then
		return ClientActivityUtils.getLittleFirePersonRedDotStyle(childId)
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getOpenStarWishBase(eventId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.StarWish)
	local base = activity and activity.activityBase

	if base and base.activityId == eventId and ClientActivityUtils.isEventOpen(eventId) and ActivityUtils.getOprActivityUnlockCond(eventId) then
		return base
	end
end

function ClientActivityUtils.getStarWishRewardRedDotStyle(eventId, subType)
	local base = ClientActivityUtils.getOpenStarWishBase(eventId)

	if not base or not base.activityTasks then
		return RedDotConst.RedDotStyle.NONE
	end

	local groups = ActivateTasksData[eventId]
	local types = ActivityConst.ActivityTaskSubType

	for _, groupId in ipairs(groups and groups.foreverTaskGroup or EMPTY_TABLE) do
		for _, taskId in ipairs(ActivityUtils.getActTaskIdsByGroupId(groupId)) do
			local task = base.activityTasks[taskId]

			if task and task.state == ActivityConst.TaskState.Finihed_CanRecv then
				local config = EventTaskData[taskId]
				local kind = config and config.actSubTaskType

				if (kind == types.ItemProgress or kind == types.CompendProgress) and (not subType or kind == subType) then
					return RedDotConst.RedDotStyle.REWARD
				end
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getStarWishDestinationMark(base)
	local event = base and GameEventData[base.activityId]
	local config = event and EventStarWishData[event.phase]
	local markId = config and config.mapMarkList and config.mapMarkList[base.todayRandomSandboxId]
	local mark = markId and base.todayRandomSandboxScene > 0 and pg.game.map:getSceneMarkInfoByMarkId(base.todayRandomSandboxScene, markId)

	if mark and mark.markType then
		return markId, mark
	end
end

function ClientActivityUtils.getStarWishGoRedDotKey(eventId)
	return string.format("StarWishGo_%d_%d", eventId, TimeUtils.getServerDayBegin())
end

function ClientActivityUtils.getStarWishGoRedDotStyle(eventId)
	local base = ClientActivityUtils.getOpenStarWishBase(eventId)

	if not base then
		return RedDotConst.RedDotStyle.NONE
	end

	local key = ClientActivityUtils.getStarWishGoRedDotKey(eventId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, true) and ClientActivityUtils.getStarWishDestinationMark(base) then
		return RedDotConst.RedDotStyle.POINT
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getChristmasStarWishRedDotStyle(eventId)
	local starWishId = ClientActivityUtils.getChristmasStarWishEventId(eventId)
	local style = ClientActivityUtils.getStarWishRewardRedDotStyle(starWishId)

	if style == RedDotConst.RedDotStyle.REWARD then
		return style
	end

	return ClientActivityUtils.getStarWishGoRedDotStyle(starWishId)
end

function ClientActivityUtils.markStarWishGoRead(eventId)
	local key = ClientActivityUtils.getStarWishGoRedDotKey(eventId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, true) then
		pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, false)
		ClientActivityUtils.refreshChristmasRedDots()
	end
end

ClientActivityUtils.ChristmasRedDotGetters = {
	ClientActivityUtils.getChristmasLittleFireRedDotStyle,
	ClientActivityUtils.getChristmasStarWishRedDotStyle
}

function ClientActivityUtils.getChristmasEntryUnlockState(config, moduleId)
	if not config then
		return false
	end

	local unlockTime = Utils.getConfigTimeOfArea(config, "unlockTime")

	if config.unlockTime or moduleId == ClientActivityUtils.CHRISTMAS_EMAIL_MODULE_ID then
		return unlockTime ~= nil and unlockTime <= Time.getSecond(), unlockTime
	end

	local conditionId = config.conditionId

	if conditionId and conditionId > 0 then
		return CustomTriggerData[conditionId] ~= nil and ClientUtils.checkCondition(conditionId) == true
	end

	return true
end

function ClientActivityUtils.isChristmasEventAvailable(eventId)
	local config = GameEventData[eventId]

	return config ~= nil and config.eventType == ActivityConst.EventType.Christmas and ClientActivityUtils.isEventOpen(eventId) and ActivityUtils.getOprActivityUnlockCond(eventId) == true
end

function ClientActivityUtils.getChristmasEntryRedDotPath(eventId, entryKey)
	return string.format(RedDotConst.RedDotPath.EVENT_CHRISTMAS_ENTRY, eventId, entryKey)
end

function ClientActivityUtils.getChristmasAvailableEntryRedDotStyle(eventId, entryKey)
	local getter = ClientActivityUtils.ChristmasRedDotGetters[entryKey]

	if not getter then
		return RedDotConst.RedDotStyle.NONE
	end

	if entryKey ~= "petGet" then
		local modules = EventHolidayData[eventId]
		local config = modules and modules[entryKey]

		if not ClientActivityUtils.getChristmasEntryUnlockState(config, entryKey) or not config.sourceId or not ItemSourceData[config.sourceId] then
			return RedDotConst.RedDotStyle.NONE
		end
	end

	local style = getter(eventId)

	return RedDotConst.RedDotStylePriority[style] and style or RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getChristmasEntryRedDotStyle(eventId, entryKey)
	if not ClientActivityUtils.isChristmasEventAvailable(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	return ClientActivityUtils.getChristmasAvailableEntryRedDotStyle(eventId, entryKey)
end

function ClientActivityUtils.getChristmasPageRedDotStyle(eventId)
	if not ClientActivityUtils.isChristmasEventAvailable(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	local result = RedDotConst.RedDotStyle.NONE
	local priority = 0

	for entryKey in pairs(ClientActivityUtils.ChristmasRedDotGetters) do
		local style = ClientActivityUtils.getChristmasAvailableEntryRedDotStyle(eventId, entryKey)
		local entryPriority = RedDotConst.RedDotStylePriority[style]

		if priority < entryPriority then
			result, priority = style, entryPriority
		end
	end

	return result
end

function ClientActivityUtils.refreshChristmasRedDots(eventId)
	eventId = eventId or ClientActivityUtils.getEventIdByEventType(ActivityConst.EventType.Christmas)

	if not eventId then
		return
	end

	for entryKey in pairs(ClientActivityUtils.ChristmasRedDotGetters) do
		pg.global.refreshRedDotState(ClientActivityUtils.getChristmasEntryRedDotPath(eventId, entryKey))
	end

	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_CHRISTMAS_PAGE, eventId))
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
	facade:sendMsgToUI(MessageName.EVENT_REFRESH_REDDOT)
end

function ClientActivityUtils._getChristmasRedDotStyle(eventId)
	return ClientActivityUtils.getChristmasPageRedDotStyle(eventId)
end

function ClientActivityUtils._getHalloweenRedDotStyle(eventId, includePageRedDot)
	local ctrl = pg.global and pg.global.ui and pg.global.ui.EventHalloween
	local model = ctrl and ctrl.model

	if not model then
		return RedDotConst.RedDotStyle.NONE
	end

	return model:getPageRedDotStyle(eventId, includePageRedDot)
end

function ClientActivityUtils.getFishingCaptureUIPhase(info)
	if info and info.returnPhase then
		return info.returnPhase
	end

	local eventData = info and info.eventId and GameEventData[info.eventId]

	if eventData then
		return eventData.phase
	end

	local space = pg.me and pg.me.space

	if space and Utils.isSpaceFishingCaptureDungeon(space.spaceType) then
		local phase = space.activityPhase

		if phase and phase > 0 then
			return phase
		end
	end

	local activityData = pg.me and ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture)
	local phase = activityData and activityData:getCurPhase()

	return phase and phase > 0 and phase or 1
end

function ClientActivityUtils.getFishingCapturePrefabResId(prefix, phase)
	return prefix .. (phase == 1 and "" or "_" .. phase) .. ".prefab"
end

function ClientActivityUtils.shouldOpenFishingCaptureFinalEntrance(activityConfig)
	local condition = activityConfig and activityConfig.areacondition

	return condition ~= nil and condition ~= 0 and not pg.me.triggerMap:isCompleteOrMeetCondition(condition)
end

function ClientActivityUtils.getFishingCaptureReturnConfig(phase)
	local config = phase and FishingCaptureActivityData[phase]

	return config and config.isBack == 1 and config or nil
end

function ClientActivityUtils.getFishingCaptureReturnActionDots(config, progress)
	if not progress or progress.contractCompleted then
		return false, false
	end

	if progress.craftedCount > 0 then
		return false, true
	end

	local canBuild = (config.coincubenum or 0) > 0 and (config.coincube or 0) > 0 and pg.me:getItemCountById(config.petalItemId) >= config.coincube

	return canBuild, false
end

function ClientActivityUtils._getFishingCaptureReturnRedDotStyle(eventId)
	for phase, config in pairs(FishingCaptureActivityData) do
		if config.isBack == 1 then
			local progress = pg.me:getFishingCaptureReturnProgress(eventId, phase)
			local canBuild, canSeek = ClientActivityUtils.getFishingCaptureReturnActionDots(config, progress)

			if canBuild or canSeek then
				return RedDotConst.RedDotStyle.POINT
			end
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getFishingCaptureCubeExchangeCount(cubeType)
	local fishingData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture)
	local exchangeCountMap = fishingData and fishingData.cubeExchangeCountMap

	return tonumber(exchangeCountMap and exchangeCountMap[cubeType]) or 0
end

function ClientActivityUtils.getFishingCaptureIrisRewardReceived()
	local fishingData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture)

	return fishingData ~= nil and fishingData.irisRewardReceived == true
end

ClientActivityUtils.FishingCaptureRedDotName = {
	WeeklyItem = "WeeklyItem",
	Weekly = "Weekly",
	ShopUnlock = "ShopUnlock",
	WindkissStage = "WindkissStage",
	IrisStage = "IrisStage"
}

function ClientActivityUtils.getFishingCaptureWeeklyRedDotMarker(now)
	local nextResetTime = TimeUtils.getAreaCurOrNextWeekResetTime(now or Time.secondCache, Utils.getWeekRefreshDayOfWeek(), Utils.getDayRefreshTime(), 0, 0)

	return TimeUtils.getAreaWeekBegin(nextResetTime - Const.SECONDS_ONE_WEEK)
end

function ClientActivityUtils.getFishingCaptureRedDotRecordKey(eventId, redDotName, marker)
	return string.format("FishingCapture_%s_%s_%s", tostring(eventId), tostring(redDotName), tostring(marker or 0))
end

function ClientActivityUtils._getFishingCaptureNewState(eventId, redDotName, marker)
	if not pg.me or not pg.me.getRedDotRecord then
		return false
	end

	local recordKey = ClientActivityUtils.getFishingCaptureRedDotRecordKey(eventId, redDotName, marker)

	return pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, recordKey, true) == true
end

function ClientActivityUtils.getFishingCaptureRedDotState(eventId)
	local RedDotStyle = RedDotConst.RedDotStyle
	local RedDotName = ClientActivityUtils.FishingCaptureRedDotName
	local state = {
		canSeek = false,
		weeklyNew = false,
		shopUnlockNew = false,
		windkissStageNew = false,
		irisStageNew = false,
		canExchange = false,
		rewardTaskIds = {},
		style = RedDotStyle.NONE
	}
	local eventData = GameEventData[eventId]
	local activityConfig = eventData and FishingCaptureActivityData[eventData.phase]
	local activityData = ActivateTasksData[eventId]
	local taskGroupId = activityData and activityData.foreverTaskGroup and activityData.foreverTaskGroup[1]

	if taskGroupId then
		for _, taskId in ipairs(ActivityUtils.getActTaskIdsByGroupId(taskGroupId)) do
			if ClientActivityUtils.getCanGetRewardByTaskId(taskId) then
				state.rewardTaskIds[#state.rewardTaskIds + 1] = taskId
			end
		end
	end

	local fishingData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture)
	local irisCubeExchanged = ClientActivityUtils.getFishingCaptureCubeExchangeCount(FishingCaptureConst.CubeType.LEGEND) > 0
	local irisRewardReceived = fishingData and fishingData.irisRewardReceived == true
	local displayStage = ClientActivityUtils.getFishingCaptureDisplayStage(eventId)
	local Stage = FishingCaptureConst.ActivityStage
	local irisStageUnlocked = displayStage >= Stage.IrisCompanion
	local windkissStageUnlocked = displayStage >= Stage.WindkissCompanion
	local petalItemId = activityConfig and activityConfig.petalItemId
	local petalCount = petalItemId and pg.me and pg.me.getItemCountById and pg.me:getItemCountById(petalItemId) or 0
	local ticketExchangeCost = tonumber(activityConfig and activityConfig.coincube) or 0

	state.canExchange = irisStageUnlocked and not irisCubeExchanged and ticketExchangeCost > 0 and ticketExchangeCost <= petalCount
	state.canSeek = irisStageUnlocked and irisCubeExchanged and not irisRewardReceived

	if irisStageUnlocked then
		state.irisStageNew = ClientActivityUtils._getFishingCaptureNewState(eventId, RedDotName.IrisStage)
		state.shopUnlockNew = ClientActivityUtils._getFishingCaptureNewState(eventId, RedDotName.ShopUnlock)

		local weekBegin = ClientActivityUtils.getFishingCaptureWeeklyRedDotMarker()

		state.weeklyNew = ClientActivityUtils._getFishingCaptureNewState(eventId, RedDotName.Weekly, weekBegin)
	end

	if windkissStageUnlocked then
		state.windkissStageNew = ClientActivityUtils._getFishingCaptureNewState(eventId, RedDotName.WindkissStage)
	end

	if #state.rewardTaskIds > 0 then
		state.style = RedDotStyle.REWARD
	elseif state.canExchange or state.canSeek then
		state.style = RedDotStyle.POINT
	elseif state.irisStageNew or state.windkissStageNew or state.shopUnlockNew or state.weeklyNew then
		state.style = RedDotStyle.NEW
	end

	return state
end

function ClientActivityUtils.clearFishingCaptureRedDot(eventId, redDotName, marker)
	if not pg.me or not pg.me.setRedDotRecord then
		return false
	end

	if not ClientActivityUtils._getFishingCaptureNewState(eventId, redDotName, marker) then
		return false
	end

	local recordKey = ClientActivityUtils.getFishingCaptureRedDotRecordKey(eventId, redDotName, marker)
	local success = pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, recordKey, false)

	if success and pg.global and pg.global.refreshRedDotState then
		if redDotName == ClientActivityUtils.FishingCaptureRedDotName.Weekly then
			pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_WEEKLY_TAB)
			pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_PETAL_SOURCE)
		elseif redDotName == ClientActivityUtils.FishingCaptureRedDotName.IrisStage then
			pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_STAGE, FishingCaptureConst.ActivityStage.IrisCompanion))
		elseif redDotName == ClientActivityUtils.FishingCaptureRedDotName.WindkissStage then
			pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_STAGE, FishingCaptureConst.ActivityStage.WindkissCompanion))
		elseif redDotName == ClientActivityUtils.FishingCaptureRedDotName.ShopUnlock then
			pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_FISHING_CAPTURE_SHOP)
		end

		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
		pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
		pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
		pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
	end

	return success
end

function ClientActivityUtils._getFishingCaptureRedDotStyle(eventId)
	return ClientActivityUtils.getFishingCaptureRedDotState(eventId).style
end

function ClientActivityUtils.resolveFishingCaptureStage(irisCubeExchanged, now, stageTwoStartTime, activityEndTime)
	local Stage = FishingCaptureConst.ActivityStage

	if irisCubeExchanged then
		return Stage.WindkissCompanion
	end

	if stageTwoStartTime and activityEndTime and stageTwoStartTime <= now and now < activityEndTime then
		return Stage.IrisCompanion
	end

	return Stage.FlowerGathering
end

function ClientActivityUtils.getFishingCaptureDisplayStage(eventId)
	local now = Time.secondCache
	local Stage = FishingCaptureConst.ActivityStage
	local eventData = GameEventData[eventId]
	local activityData = eventData and FishingCaptureActivityData[eventData.phase]
	local stageTwoStartTime = Utils.getConfigTimeOfArea(activityData, "spDayTime1")
	local activityEndTime = Utils.getConfigTimeOfArea(eventData, "tabEndDayTime")
	local irisCubeExchanged = ClientActivityUtils.getFishingCaptureCubeExchangeCount(FishingCaptureConst.CubeType.LEGEND) > 0
	local displayStage = ClientActivityUtils.resolveFishingCaptureStage(irisCubeExchanged, now, stageTwoStartTime, activityEndTime)

	return displayStage, stageTwoStartTime
end

function ClientActivityUtils.buildFishingCaptureStageTabs(displayStage, previousStage, selectedStage, stageTwoStartTime)
	local Stage = FishingCaptureConst.ActivityStage
	local TabState = FishingCaptureConst.ActivityTabState
	local tabs = {
		{
			stage = Stage.FlowerGathering,
			state = TabState.Unlocked
		}
	}

	if displayStage == Stage.FlowerGathering then
		tabs[#tabs + 1] = {
			stage = Stage.IrisCompanion,
			state = TabState.CountdownLocked,
			unlockTime = stageTwoStartTime
		}
		selectedStage = Stage.FlowerGathering
	else
		tabs[#tabs + 1] = {
			stage = Stage.IrisCompanion,
			state = TabState.Unlocked
		}
		tabs[#tabs + 1] = {
			stage = Stage.WindkissCompanion,
			state = displayStage == Stage.WindkissCompanion and TabState.Unlocked or TabState.ConditionLocked
		}

		if displayStage == Stage.IrisCompanion and previousStage ~= Stage.IrisCompanion then
			selectedStage = Stage.IrisCompanion
		elseif selectedStage ~= Stage.FlowerGathering and selectedStage ~= Stage.IrisCompanion and (selectedStage ~= Stage.WindkissCompanion or displayStage ~= Stage.WindkissCompanion) then
			selectedStage = Stage.IrisCompanion
		end
	end

	return tabs, selectedStage
end

function ClientActivityUtils.getFishingCaptureTabIcon(activityConfig, displayStage, fallbackIcon)
	local Stage = FishingCaptureConst.ActivityStage
	local icon

	if activityConfig then
		icon = displayStage == Stage.FlowerGathering and activityConfig.tabIconResId1 or activityConfig.tabIconResId2
	end

	return icon or fallbackIcon
end

function ClientActivityUtils.getFishingCaptureTaskTarget(taskConfig)
	if not pg.me or not taskConfig then
		return 0
	end

	local triggerMap = pg.me.triggerMap

	return triggerMap:getConditionTargetCount(taskConfig.taskCondition, 1)
end

ClientActivityUtils.FishingCaptureProgressMaximum = 100

function ClientActivityUtils.resolveFishingCaptureProgress(petalCount, progressTasks)
	petalCount = math.max(0, tonumber(petalCount) or 0)

	local maximum = ClientActivityUtils.FishingCaptureProgressMaximum
	local completedTarget = 0
	local renderedProgressTasks = {}

	for index, progressTask in ipairs(progressTasks or {}) do
		local target = math.max(0, ClientActivityUtils.getFishingCaptureTaskTarget(progressTask))
		local completed = progressTask.taskState and progressTask.taskState >= ActivityConst.TaskState.Finihed_CanRecv

		if completed then
			completedTarget = math.max(completedTarget, target)
		end

		local rendered = {}

		for key, value in pairs(progressTask) do
			rendered[key] = value
		end

		rendered.progress = completed and target or math.min(petalCount, target)
		rendered.target = target
		renderedProgressTasks[index] = rendered
	end

	local current = math.min(math.max(petalCount, completedTarget), maximum)

	return current, maximum, renderedProgressTasks
end

function ClientActivityUtils.getFishingCapturePetalTotalCnt()
	local fishingData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture)
	local totalIrisNum = fishingData and fishingData:getTotalIrisNum()

	if totalIrisNum and totalIrisNum ~= 0 then
		return totalIrisNum
	end

	local rewardStatistics = fishingData and fishingData.rewardStatistics
	local statisticsTotal = rewardStatistics and rewardStatistics[-1]

	if statisticsTotal and statisticsTotal ~= 0 then
		return statisticsTotal
	end

	local result = 0

	if rewardStatistics then
		for logType, cnt in pairs(rewardStatistics) do
			result = result + cnt
		end
	end

	return result
end

function ClientActivityUtils.getFishingCaptureDayHourText(targetTime, formatKey)
	local remainTime = math.max(targetTime - Time.secondCache, 0)
	local days = math.floor(remainTime / 86400)
	local hours = math.floor(remainTime % 86400 / 3600)
	local formatText

	if formatKey then
		formatText = pg.getGameString(formatKey)
	else
		formatText = string.format("{0}%s{1}%s", pg.getGameString("DAY"), pg.getGameString("HOUR"))
	end

	return pg.getFormatText(formatText, days, hours)
end

ClientActivityUtils.WORLD_RACE_RATING_PAGE = {
	S = 0,
	Node = 3,
	B = 2,
	A = 1
}
ClientActivityUtils.WORLD_RACE_RESULT_PAGE = {
	End = 2,
	Fail = 1,
	Win = 0
}
ClientActivityUtils.WORLD_RACE_RATING_DESCRIPTION_KEY = {
	S = "RACE_EVALUATE_S_KEEP_2",
	Node = "RACE_EVALUATE_DEMOTE",
	B = "RACE_EVALUATE_DEMOTE",
	A = "RACE_EVALUATE_S_KEEP_1"
}

function ClientActivityUtils.formatWorldRaceTime(seconds)
	local totalMilliseconds = math.max(0, math.floor((tonumber(seconds) or 0) * 1000 + 0.5))
	local minutes = math.floor(totalMilliseconds / 60000)
	local remainingSeconds = math.floor(totalMilliseconds / 1000) % 60
	local centiseconds = math.floor(totalMilliseconds / 10) % 100

	return string.format("%02d:%02d.%02d", minutes, remainingSeconds, centiseconds)
end

function ClientActivityUtils.getWorldRaceRatingPageByGrade(grade)
	return ClientActivityUtils.WORLD_RACE_RATING_PAGE[grade] or ClientActivityUtils.WORLD_RACE_RATING_PAGE.Node
end

function ClientActivityUtils.getWorldRaceRatingDescriptionByGrade(grade)
	local textKey = ClientActivityUtils.WORLD_RACE_RATING_DESCRIPTION_KEY[grade] or ClientActivityUtils.WORLD_RACE_RATING_DESCRIPTION_KEY.Node

	return ClientTextUtils.getGameString(textKey)
end

function ClientActivityUtils.getWorldRaceRatingPageByValue(rating)
	if rating == WorldRaceDungeonConst.SINGLE_RATING.S then
		return ClientActivityUtils.WORLD_RACE_RATING_PAGE.S
	end

	if rating == WorldRaceDungeonConst.SINGLE_RATING.A then
		return ClientActivityUtils.WORLD_RACE_RATING_PAGE.A
	end

	if rating == WorldRaceDungeonConst.SINGLE_RATING.B then
		return ClientActivityUtils.WORLD_RACE_RATING_PAGE.B
	end

	return ClientActivityUtils.WORLD_RACE_RATING_PAGE.Node
end

function ClientActivityUtils.getWorldRaceResultPage(result)
	if result == DungeonConst.PLAYER_RESULT.SUCCESS then
		return ClientActivityUtils.WORLD_RACE_RESULT_PAGE.Win
	end

	if result == DungeonConst.PLAYER_RESULT.FAILED then
		return ClientActivityUtils.WORLD_RACE_RESULT_PAGE.Fail
	end

	return ClientActivityUtils.WORLD_RACE_RESULT_PAGE.End
end

function ClientActivityUtils.getWorldRaceSelectedBuffId(trackId)
	return pg.me.racingSelectedBuffIds and pg.me.racingSelectedBuffIds[trackId] or 0
end

function ClientActivityUtils.getWorldRaceBuffConfig(buffId)
	local config = BuffConfigData[buffId]

	if not config or config.buffName == nil or config.buffDesc == nil or config.icon == nil or config.icon == "" then
		logger:error("buff_config_data: invalid racing buff presentation, buffId=%s; buffName, buffDesc and icon are required", tostring(buffId))

		return nil
	end

	return config
end

function ClientActivityUtils.getWorldRaceBuffList(activityConfig)
	local buffIds = activityConfig.originalBuffIds

	if not buffIds or #buffIds == 0 then
		logger:error("event_world_racing_data.originalBuffIds: racing buff list is empty")

		return nil
	end

	local entries, seen = {}, {}

	for _, buffId in ipairs(buffIds) do
		if seen[buffId] then
			logger:error("event_world_racing_data.originalBuffIds: duplicate buffId=%s", tostring(buffId))

			return nil
		end

		local config = ClientActivityUtils.getWorldRaceBuffConfig(buffId)

		if not config then
			return nil
		end

		seen[buffId] = true
		entries[#entries + 1] = {
			buffId = buffId,
			config = config
		}
	end

	return entries
end

ClientActivityUtils.WORLD_RACE_TRACK_LOCK = {
	NONE = 0,
	ACTIVITY_CONDITION = 6,
	EXPLORE_NOT_FULL = 5,
	BATTLE_NOT_FULL = 4,
	NO_BUFF = 3,
	MULTI_DAILY_CLOSED = 2,
	ACTIVITY_CLOSED = 1
}

local WORLD_RACE_DEFAULT_TEAM_MEMBER_MAX = 4
local WORLD_RACE_TRACK_LOCK_TEXT_KEY = {
	[ClientActivityUtils.WORLD_RACE_TRACK_LOCK.ACTIVITY_CLOSED] = "NOT_OPEN",
	[ClientActivityUtils.WORLD_RACE_TRACK_LOCK.NO_BUFF] = "OPEN_WORLD_RACING_BUFF_SELECT",
	[ClientActivityUtils.WORLD_RACE_TRACK_LOCK.BATTLE_NOT_FULL] = "OPEN_WORLD_RACING_EMPTY_TEAM",
	[ClientActivityUtils.WORLD_RACE_TRACK_LOCK.EXPLORE_NOT_FULL] = "OPEN_WORLD_RACING_MISSING_EXPLORE_PET"
}

local function isWorldRacePetListFull(petList, requiredCount)
	if not petList or #petList ~= requiredCount then
		return false
	end

	for index = 1, requiredCount do
		if not string.notNilOrEmpty(petList[index]) then
			return false
		end
	end

	return true
end

function ClientActivityUtils.getWorldRaceActivity()
	return pg.me and pg.me.activityOpenWorldRacing
end

ClientActivityUtils.WORLD_RACE_REWARD_TAB = {
	ACHIEVEMENT = 2,
	WEEKLY = 1
}
ClientActivityUtils.WORLD_RACE_TASK_MODES = {
	[ActivityConst.ActivityTaskSubType.WordRacingTask_Single] = WorldRaceDungeonConst.MODE.SINGLE,
	[ActivityConst.ActivityTaskSubType.WordRacingTask_Multi] = WorldRaceDungeonConst.MODE.MULTI
}

function ClientActivityUtils.getWorldRaceRewardTaskGroups(eventId)
	local config = ActivateTasksData[eventId]
	local weeklyTaskGroupId = config and config.weeklyTaskGroup
	local foreverTaskGroupIds = config and config.foreverTaskGroup

	if type(weeklyTaskGroupId) ~= "number" or weeklyTaskGroupId <= 0 or weeklyTaskGroupId % 1 ~= 0 then
		logger:error("activate_tasks_data: id=%s, field=weeklyTaskGroup, positive task group id is required", tostring(eventId))

		return nil
	end

	if not foreverTaskGroupIds or #foreverTaskGroupIds == 0 then
		logger:error("activate_tasks_data: id=%s, field=foreverTaskGroup, achievement task groups are required", tostring(eventId))

		return nil
	end

	local groups = {
		{
			taskGroupId = weeklyTaskGroupId,
			taskType = ActivityConst.ActivityTaskType.Active_WeeklyTask,
			tab = ClientActivityUtils.WORLD_RACE_REWARD_TAB.WEEKLY
		}
	}

	for index, taskGroupId in ipairs(foreverTaskGroupIds) do
		if type(taskGroupId) ~= "number" or taskGroupId <= 0 or taskGroupId % 1 ~= 0 then
			logger:error("activate_tasks_data: id=%s, field=foreverTaskGroup[%s], positive task group id is required", tostring(eventId), tostring(index))

			return nil
		end

		groups[#groups + 1] = {
			taskGroupId = taskGroupId,
			taskType = ActivityConst.ActivityTaskType.Active_AchievementTask,
			tab = ClientActivityUtils.WORLD_RACE_REWARD_TAB.ACHIEVEMENT
		}
	end

	return groups
end

function ClientActivityUtils.getWorldRaceRewardTaskMode(taskId, taskConfig, taskType)
	if not taskConfig then
		logger:error("event_task_data: id=%s, field=config, task config is missing", tostring(taskId))

		return nil
	end

	local subType = taskConfig.actSubTaskType

	if subType == ActivityConst.ActivityTaskSubType.WordRacingTask_SingleProgess or subType == ActivityConst.ActivityTaskSubType.WordRacingTask_MultiProgess then
		return false
	end

	if taskConfig.actTaskType ~= taskType then
		logger:error("event_task_data: id=%s, field=actTaskType, task type=%s does not match group type=%s", tostring(taskId), tostring(taskConfig.actTaskType), tostring(taskType))

		return nil
	end

	if taskType == ActivityConst.ActivityTaskType.Active_WeeklyTask then
		return 0
	end

	local mode = ClientActivityUtils.WORLD_RACE_TASK_MODES[subType]

	if not mode then
		logger:error("event_task_data: id=%s, field=actSubTaskType, invalid world racing task subtype=%s", tostring(taskId), tostring(subType))
	end

	return mode
end

function ClientActivityUtils.getWorldRaceNextWeeklyResetTime()
	return TimeUtils.getAreaCurOrNextWeekResetTime(Time.secondCache, Utils.getWeekRefreshDayOfWeek(), Utils.getDayRefreshTime(), 0, 0)
end

function ClientActivityUtils.getWorldRaceWeeklyRedDotRecordKey(eventId)
	return string.format("WorldRacingWeekly_%s_%s", tostring(eventId), tostring(ClientActivityUtils.getWorldRaceNextWeeklyResetTime()))
end

function ClientActivityUtils.refreshWorldRaceRewardRedDotState(eventId)
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_REWARD_TAB, eventId, ClientActivityUtils.WORLD_RACE_REWARD_TAB.WEEKLY))
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_REWARD, eventId))
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
end

function ClientActivityUtils.clearWorldRaceWeeklyNew(eventId)
	local recordKey = ClientActivityUtils.getWorldRaceWeeklyRedDotRecordKey(eventId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, recordKey, true) ~= true then
		return false
	end

	local success = pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, recordKey, false)

	if success then
		ClientActivityUtils.refreshWorldRaceRewardRedDotState(eventId)
	end

	return success
end

function ClientActivityUtils.getWorldRaceRewardRedDotStyle(eventId, mode, rewardTab)
	local activity = ClientActivityUtils.getWorldRaceActivity()
	local activityBase = activity and activity.activityBase

	if not activityBase or activityBase.activityId ~= eventId or not ClientActivityUtils.isEventOpen(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	local taskGroups = ClientActivityUtils.getWorldRaceRewardTaskGroups(eventId)

	if not taskGroups then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, taskGroup in ipairs(taskGroups) do
		local taskIds = ActivityUtils.getActTaskIdsByGroupId(taskGroup.taskGroupId)

		if #taskIds == 0 then
			logger:error("event_task_map_group_data: id=%s, field=taskIds, world racing task group is empty, eventId=%s", tostring(taskGroup.taskGroupId), tostring(eventId))

			return RedDotConst.RedDotStyle.NONE
		end

		for _, taskId in ipairs(taskIds) do
			local taskCfg = ClientActivityUtils._getEventTaskDataWithWarn(taskId, "getWorldRaceRewardRedDotStyle")
			local taskMode = ClientActivityUtils.getWorldRaceRewardTaskMode(taskId, taskCfg, taskGroup.taskType)

			if taskMode == nil then
				return RedDotConst.RedDotStyle.NONE
			end

			if taskMode ~= false and (not rewardTab or taskGroup.tab == rewardTab) and (not mode or taskMode == mode) and ClientActivityUtils.getCanGetRewardByTaskId(taskId) then
				return RedDotConst.RedDotStyle.REWARD
			end
		end
	end

	if not mode and (not rewardTab or rewardTab == ClientActivityUtils.WORLD_RACE_REWARD_TAB.WEEKLY) then
		local recordKey = ClientActivityUtils.getWorldRaceWeeklyRedDotRecordKey(eventId)

		if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, recordKey, true) == true then
			return RedDotConst.RedDotStyle.NEW
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getOpenWorldRacingRedDotStyle(eventId)
	return pg.global.calculateRedDotPriority({
		ClientActivityUtils.getWorldRaceRewardRedDotStyle(eventId),
		ClientActivityUtils.getWorldRaceTrackNewRedDotStyle(eventId),
		ClientActivityUtils.getWorldRaceShopNewRedDotStyle(eventId)
	})
end

function ClientActivityUtils.getWorldRaceActivityConfig(activity)
	activity = activity or ClientActivityUtils.getWorldRaceActivity()

	local activityBase = activity and activity.activityBase

	if activityBase and activityBase:isGoing() then
		return EventWorldRacingData[activityBase.activityPhase], activityBase.activityId
	end

	local _, activityId = ActivityUtils.isOprActivityTabOpenByType(ActivityConst.EventType.OpenWorldRacing, pg.me)
	local eventData = activityId and GameEventData[activityId]

	return eventData and EventWorldRacingData[eventData.phase], activityId
end

function ClientActivityUtils.isWorldRaceShopCommodityNew(shopItemId, shopItemConfig)
	if not pg.me or not pg.global or not pg.global.prefsCacheUtils or not shopItemConfig or shopItemConfig.new ~= 1 or shopItemConfig.onSale ~= 1 then
		return false
	end

	if shopItemConfig.condition and shopItemConfig.condition ~= 0 and (not pg.me.triggerMap or not pg.me.triggerMap:isCompleteOrMeetCondition(shopItemConfig.condition)) then
		return false
	end

	if not ShopCommonHelper.isConfigAvailableInArea(shopItemConfig) then
		return false
	end

	local itemConfig = ItemData[shopItemConfig.itemId]

	if not itemConfig or not ShopCommonHelper.isConfigAvailableInArea(itemConfig) then
		return false
	end

	local startTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.startTime, shopItemConfig.startTimeRefId)
	local endTime = Utils.getConfigTimeOfAreaByData(shopItemConfig.endTime, shopItemConfig.endTimeRefId)

	if shopItemConfig.startTimeRefId and shopItemConfig.startTimeRefId ~= 0 and startTime == nil or shopItemConfig.endTimeRefId and shopItemConfig.endTimeRefId ~= 0 and endTime == nil or (startTime ~= nil or endTime ~= nil) and not TimeUtils.isInRangeTimestamp(startTime, endTime) then
		return false
	end

	if shopItemConfig.dailyCloseSec and shopItemConfig.dailyOpenSec and not TimeUtils.isInDailyOpenTime(shopItemConfig.dailyOpenSec, shopItemConfig.dailyCloseSec) then
		return false
	end

	local checked = pg.global.prefsCacheUtils:getInt(string.format(ClientConst.PrefKey.ShopCheckNewPropTag, shopItemId), 0)

	return checked == 0
end

function ClientActivityUtils.getWorldRaceShopNewRedDotStyle(eventId)
	if not eventId or not ClientActivityUtils.isEventOpen(eventId) or not ActivityUtils.getOprActivityOpenCond(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	local activityConfig, activityId = ClientActivityUtils.getWorldRaceActivityConfig()

	if activityId ~= eventId or not activityConfig then
		return RedDotConst.RedDotStyle.NONE
	end

	local shopClassifyConfig = ShopClassifyData[activityConfig.shopID]
	local shopTags = shopClassifyConfig and shopClassifyConfig.classify

	if not Utils.isTable(shopTags) then
		return RedDotConst.RedDotStyle.NONE
	end

	for shopItemId, shopItemConfig in pairs(ShopCommodityData) do
		if table.contains(shopTags, shopItemConfig.tag) and ClientActivityUtils.isWorldRaceShopCommodityNew(shopItemId, shopItemConfig) then
			return RedDotConst.RedDotStyle.NEW
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.refreshWorldRaceShopNewRedDotState(shopItemId)
	local activityConfig, eventId = ClientActivityUtils.getWorldRaceActivityConfig()

	if not activityConfig or not eventId or not pg.global or not pg.global.refreshRedDotState then
		return
	end

	if shopItemId then
		local shopItemConfig = ShopCommodityData[shopItemId]
		local shopClassifyConfig = ShopClassifyData[activityConfig.shopID]
		local shopTags = shopClassifyConfig and shopClassifyConfig.classify

		if not shopItemConfig or not Utils.isTable(shopTags) or not table.contains(shopTags, shopItemConfig.tag) then
			return
		end
	end

	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_WORLD_RACING_SHOP, eventId))
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
	facade:sendMsgToUI(MessageName.EVENT_REFRESH_REDDOT)
end

function ClientActivityUtils.getWorldRaceTrackNewEntries(eventId)
	local activity = ClientActivityUtils.getWorldRaceActivity()
	local base = activity and activity.activityBase

	if not base or base.activityId ~= eventId then
		return nil
	end

	local eventConfig = GameEventData[eventId]
	local phase = eventConfig and eventConfig.phase
	local config = phase and EventWorldRacingData[phase]

	if not config or not config.TrackIds then
		logger:error("event_world_racing_data: id=%s, field=TrackIds, track groups are missing, eventId=%s", tostring(phase), tostring(eventId))

		return nil
	end

	local timeRange, dailyOpenTime = ClientActivityUtils.getWorldRaceMultiDailyTimeRange(config)

	if not timeRange then
		return nil
	end

	local multiOpenOffset = dailyOpenTime - TimeUtils.getAreaDayBegin(Time.secondCache)
	local forceOpen = ActivityUtils.getForceOprActivityOpen(eventId) == true
	local entries = {}
	local seen = {}

	for mode = WorldRaceDungeonConst.MODE.SINGLE, WorldRaceDungeonConst.MODE.MULTI do
		local trackIds = config.TrackIds[mode]

		if not trackIds or #trackIds == 0 then
			logger:error("event_world_racing_data: id=%s, field=TrackIds[%s], track group is missing or empty", tostring(phase), tostring(mode))

			return nil
		end

		for index, trackId in ipairs(trackIds) do
			local trackConfig = WorldRacingTrackData[trackId]

			if not trackConfig or trackConfig.trackType ~= mode or seen[trackId] then
				logger:error("event_world_racing_data: id=%s, field=TrackIds[%s][%s], " .. "world_racing_track_data[%s] is missing, duplicated or has a different trackType", tostring(phase), tostring(mode), tostring(index), tostring(trackId))

				return nil
			end

			local openTime = Utils.getConfigTimeOfArea(trackConfig, "trackStartTime")

			if not openTime or openTime <= 0 then
				logger:error("world_racing_track_data: id=%s, field=trackStartTime, area opening time is missing or invalid", tostring(trackId))

				return nil
			end

			local newTime = openTime

			if mode == WorldRaceDungeonConst.MODE.MULTI then
				newTime = math.max(openTime, TimeUtils.getAreaDayBegin(openTime) + multiOpenOffset)
			end

			entries[#entries + 1] = {
				mode = mode,
				trackId = trackId,
				newTime = forceOpen and 0 or newTime,
				recordKey = string.format("WorldRacingTrackNew_%s_%s_%s_%s", eventId, phase, mode, trackId)
			}
			seen[trackId] = true
		end
	end

	return entries
end

function ClientActivityUtils.getWorldRaceTrackNewRedDotStyle(eventId, mode, trackId)
	local entries = ClientActivityUtils.getWorldRaceTrackNewEntries(eventId)

	if not entries or not ClientActivityUtils.isEventOpen(eventId) or not ActivityUtils.getOprActivityOpenCond(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, entry in ipairs(entries) do
		if (not mode or entry.mode == mode) and (not trackId or entry.trackId == trackId) and Time.secondCache >= entry.newTime and pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, entry.recordKey .. "_track", true) == true then
			return RedDotConst.RedDotStyle.NEW
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.refreshWorldRaceTrackNewRedDotState(eventId)
	pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
	facade:sendMsgToUI(MessageName.EVENT_REFRESH_REDDOT)
end

function ClientActivityUtils.clearWorldRaceTrackNew(eventId, mode, trackId)
	if not mode or not trackId then
		logger:error("clearWorldRaceTrackNew: eventId=%s, mode=%s, trackId=%s, a specific track is required", tostring(eventId), tostring(mode), tostring(trackId))

		return false
	end

	local entries = ClientActivityUtils.getWorldRaceTrackNewEntries(eventId)

	if not entries or not ClientActivityUtils.isEventOpen(eventId) or not ActivityUtils.getOprActivityOpenCond(eventId) then
		return false
	end

	local changed = false

	for _, entry in ipairs(entries) do
		if entry.mode == mode and entry.trackId == trackId and Time.secondCache >= entry.newTime then
			local key = entry.recordKey .. "_track"

			if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, true) == true then
				if not pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, false) then
					return false
				end

				changed = true
			end
		end
	end

	if changed then
		ClientActivityUtils.refreshWorldRaceTrackNewRedDotState(eventId)
	end

	return changed
end

function ClientActivityUtils.getWorldRaceNextTrackNewTime(eventId)
	local entries = ClientActivityUtils.getWorldRaceTrackNewEntries(eventId)
	local nextTime

	for _, entry in ipairs(entries or EMPTY_TABLE) do
		if entry.newTime > Time.secondCache and (not nextTime or nextTime > entry.newTime) then
			nextTime = entry.newTime
		end
	end

	return nextTime
end

function ClientActivityUtils.getWorldRaceOpenConditionText(conditionId)
	local conditionConfig = CustomTriggerData[conditionId]
	local conditions = conditionConfig and conditionConfig.condition

	if not conditions or not conditions[1] then
		logger:error("custom_trigger_data: id=%s, field=condition[1], world racing open condition is required", tostring(conditionId))

		return nil
	end

	for index, condition in ipairs(conditions) do
		if TriggerUtils.getTriggerType(condition) == TriggerConst.TRIGGER_TARGET_PLAYER_LEVEL then
			local targetLevel = condition[TriggerConst.CUSTOM_TRIGGER_NUM_POS]

			if type(targetLevel) ~= "number" or targetLevel <= 0 or targetLevel % 1 ~= 0 then
				logger:error("custom_trigger_data: id=%s, field=condition[%s][%s], world racing open level must be a positive integer", tostring(conditionId), tostring(index), tostring(TriggerConst.CUSTOM_TRIGGER_NUM_POS))

				return nil
			end

			return pg.getFormatText(pg.getGameString("NEED_PLAYER_FORMATTER_LEVEL"), targetLevel)
		end
	end

	logger:error("custom_trigger_data: id=%s, field=condition, world racing PLAYER_LEVEL open condition is required", tostring(conditionId))

	return nil
end

function ClientActivityUtils.getWorldRaceMultiDailyTimeRange(activityConfig)
	local timeRange = activityConfig and activityConfig.multiDailyStartTime
	local errorReason = not timeRange and "time range is missing"
	local openTimestamp, closeTimestamp

	if timeRange then
		for index = 1, 2 do
			local timeText = timeRange[index]
			local hour, minute, second

			if type(timeText) == "string" then
				hour, minute, second = timeText:match("^(%d%d):(%d%d):(%d%d)$")
			end

			if not hour or tonumber(hour) > 24 or tonumber(minute) > 59 or tonumber(second) > 59 or tonumber(hour) == 24 and (tonumber(minute) ~= 0 or tonumber(second) ~= 0) then
				errorReason = "expected a valid HH:MM:SS at index " .. index

				break
			end
		end

		if not errorReason then
			openTimestamp = TimeUtils.stringToAreaTimestamp(timeRange[1])
			closeTimestamp = TimeUtils.stringToAreaTimestamp(timeRange[2])

			if closeTimestamp < openTimestamp then
				errorReason = "cross-midnight time ranges are not supported"
			end
		end
	end

	if errorReason then
		local _, activityId = ClientActivityUtils.getWorldRaceActivityConfig()
		local eventConfig = activityId and GameEventData[activityId]

		logger:error("event_world_racing_data: phase=%s, field=multiDailyStartTime, %s, start=%s end=%s", tostring(eventConfig and eventConfig.phase), errorReason, tostring(timeRange and timeRange[1]), tostring(timeRange and timeRange[2]))

		return nil
	end

	return timeRange, openTimestamp, closeTimestamp
end

function ClientActivityUtils.isWorldRaceMultiDailyOpen(activityConfig)
	local _, activityId = ClientActivityUtils.getWorldRaceActivityConfig()

	if ActivityUtils.getForceOprActivityOpen(activityId) == true then
		return true
	end

	local timeRange, openTimestamp, closeTimestamp = ClientActivityUtils.getWorldRaceMultiDailyTimeRange(activityConfig)

	return timeRange ~= nil and TimeUtils.isInRangeTimestamp(openTimestamp, closeTimestamp)
end

function ClientActivityUtils.getWorldRaceMultiDailyTimeTexts(activityConfig)
	local timeRange = ClientActivityUtils.getWorldRaceMultiDailyTimeRange(activityConfig)

	if not timeRange then
		return nil
	end

	local startTimeText = TimeUtils.timeStringToHM(timeRange[1])
	local endTimeText = timeRange[2] == "23:59:59" and "00:00" or TimeUtils.timeStringToHM(timeRange[2])

	startTimeText = startTimeText == "24:00" and "00:00" or startTimeText
	endTimeText = endTimeText == "24:00" and "00:00" or endTimeText

	return LuaUIUtils.convertTimeAutoChangeText(string.format("<timeAutoChangeServer>%s</timeAutoChangeServer>", startTimeText)), LuaUIUtils.convertTimeAutoChangeText(string.format("<timeAutoChangeServer>%s</timeAutoChangeServer>", endTimeText))
end

function ClientActivityUtils.getWorldRaceMultiDailyOpenTimeTip(activityConfig)
	local startTimeText, endTimeText = ClientActivityUtils.getWorldRaceMultiDailyTimeTexts(activityConfig)

	if not startTimeText then
		return nil
	end

	return pg.getFormatText(pg.getGameString("OPEN_WORLD_RACING_TRACK_TIME_LIMIT_TIP"), startTimeText, endTimeText)
end

function ClientActivityUtils.getWorldRaceTrackLockReason(trackId, dungeonSceneId, checkPreparation)
	local LOCK = ClientActivityUtils.WORLD_RACE_TRACK_LOCK
	local trackConfig = trackId and WorldRacingTrackData[trackId]

	if not trackConfig then
		logger:error("getWorldRaceTrackLockReason: racing track config not found, trackId=%s, dungeonSceneId=%s; " .. "组队玩法表的难度ID列必须填赛道id", tostring(trackId), tostring(dungeonSceneId))

		return LOCK.ACTIVITY_CLOSED
	end

	local activity = ClientActivityUtils.getWorldRaceActivity()

	if not activity then
		return LOCK.ACTIVITY_CLOSED
	end

	local activityConfig, activityId = ClientActivityUtils.getWorldRaceActivityConfig(activity)

	if not activityConfig or not activityId then
		return LOCK.ACTIVITY_CLOSED
	end

	local conditionOpen, conditionId = ActivityUtils.getOprActivityOpenCond(activityId, pg.me)

	if not conditionId then
		return LOCK.ACTIVITY_CLOSED
	end

	if not conditionOpen then
		return LOCK.ACTIVITY_CONDITION
	end

	if ActivityUtils.worldRacingCheckTrackId(pg.me, trackId, dungeonSceneId) ~= NoticeDef.SUCCESS then
		return LOCK.ACTIVITY_CLOSED
	end

	if trackConfig.trackType == WorldRaceDungeonConst.MODE.MULTI and not ClientActivityUtils.isWorldRaceMultiDailyOpen(activityConfig) then
		return LOCK.MULTI_DAILY_CLOSED
	end

	if checkPreparation == false then
		return LOCK.NONE
	end

	return ClientActivityUtils.getWorldRacePlayerPrepareLockReason(trackId)
end

function ClientActivityUtils.getWorldRacePlayerPrepareLockReason(trackId)
	local LOCK = ClientActivityUtils.WORLD_RACE_TRACK_LOCK

	if ClientActivityUtils.getWorldRaceSelectedBuffId(trackId) == 0 then
		return LOCK.NO_BUFF
	end

	local prepareList, exploreList = pg.me:getWorldRaceTrackPetLists(trackId)

	if not isWorldRacePetListFull(prepareList, Const.PET_PREPARE_NUM_LIMIT) then
		return LOCK.BATTLE_NOT_FULL
	end

	if not isWorldRacePetListFull(exploreList, Const.PET_EXPLORE_PREPARE_NUM_LIMIT) then
		return LOCK.EXPLORE_NOT_FULL
	end

	return LOCK.NONE
end

function ClientActivityUtils.isWorldRaceTeamReady(trackId)
	local player = pg.me

	if not player then
		return false
	end

	if not player:isInTeam() then
		return true
	end

	local activity = ClientActivityUtils.getWorldRaceActivity()
	local base = activity and activity.activityBase
	local teamInfo = player.teamInfo
	local membersInfo = teamInfo and teamInfo.membersInfo

	if not base or not base.activityId or base.activityId == 0 or not base.activityPhase or base.activityPhase == 0 or not membersInfo or not membersInfo[player.uid] then
		return false
	end

	local trackKey = tostring(trackId)
	local notReadyCount = 0

	for uid, memberInfo in pairs(membersInfo) do
		if uid ~= player.uid then
			local state = memberInfo.racingPrepareState

			if memberInfo.online ~= true or not state or state.activityId ~= base.activityId or state.activityPhase ~= base.activityPhase then
				return false
			end

			if state.openConditionResult == NoticeDef.ERROR_RACING_TEAMER_NOTCOND then
				return false, pg.getGameString("MATCHING_LEVELRESTRICTION")
			end

			if state.openConditionResult ~= NoticeDef.SUCCESS or not state.trackResults or state.trackResults[trackKey] == nil then
				return false
			end

			local result = state.trackResults[trackKey]

			if result ~= NoticeDef.SUCCESS then
				notReadyCount = notReadyCount + 1
			end
		end
	end

	if notReadyCount == 0 then
		return true
	end

	return false, pg.getFormatText(pg.getGameString("OPEN_WORLD_RACING_MEMBER_NOT_READY"), notReadyCount)
end

function ClientActivityUtils.getWorldRaceTeamMemberMax(dungeonSceneId)
	local dungeonConfig = dungeonSceneId and LevelData[dungeonSceneId]
	local matchConfig = dungeonConfig and dungeonConfig.matchId and MatchData[dungeonConfig.matchId]
	local membersCount = matchConfig and matchConfig.membersCount

	return membersCount and membersCount[2] or WORLD_RACE_DEFAULT_TEAM_MEMBER_MAX
end

function ClientActivityUtils.getWorldRaceTrackOpenTimeTip(trackId)
	local _, activityId = ClientActivityUtils.getWorldRaceActivityConfig()

	if ActivityUtils.getForceOprActivityOpen(activityId) == true then
		return nil
	end

	local trackConfig = trackId and WorldRacingTrackData[trackId]
	local openTime = trackConfig and Utils.getConfigTimeOfArea(trackConfig, "trackStartTime")

	if not openTime or openTime <= Time.secondCache then
		return nil
	end

	local areaOffset = Const.TIME_AREA_OFFSET_UTCO[Utils.getServerArea()]
	local date = os.date("!*t", openTime + areaOffset)

	return pg.getFormatText(pg.getGameString("OPEN_WORLD_RACING_TRACK_OPEN_TIME"), date.month, date.day)
end

function ClientActivityUtils.isWorldRaceTrackTimeLock(lockReason)
	local LOCK = ClientActivityUtils.WORLD_RACE_TRACK_LOCK

	return lockReason == LOCK.ACTIVITY_CLOSED or lockReason == LOCK.MULTI_DAILY_CLOSED
end

function ClientActivityUtils.getWorldRaceTrackLockTip(lockReason, trackId)
	if lockReason == nil or lockReason == ClientActivityUtils.WORLD_RACE_TRACK_LOCK.NONE then
		return ""
	end

	if lockReason == ClientActivityUtils.WORLD_RACE_TRACK_LOCK.ACTIVITY_CONDITION then
		local _, activityId = ClientActivityUtils.getWorldRaceActivityConfig()
		local conditionId = activityId and ActivityUtils.getWorldRacingOpenConditionId(activityId)

		return conditionId and ClientActivityUtils.getWorldRaceOpenConditionText(conditionId)
	end

	if lockReason == ClientActivityUtils.WORLD_RACE_TRACK_LOCK.MULTI_DAILY_CLOSED then
		return ClientActivityUtils.getWorldRaceMultiDailyOpenTimeTip(ClientActivityUtils.getWorldRaceActivityConfig())
	end

	if lockReason == ClientActivityUtils.WORLD_RACE_TRACK_LOCK.ACTIVITY_CLOSED then
		local openTimeTip = ClientActivityUtils.getWorldRaceTrackOpenTimeTip(trackId)

		if openTimeTip then
			return openTimeTip
		end
	end

	return ClientTextUtils.getGameString(WORLD_RACE_TRACK_LOCK_TEXT_KEY[lockReason] or "NOT_OPEN")
end

function ClientActivityUtils.isBlackFridayEntryOpen()
	local startTime = LuaUIUtils.getAreaTimeTimestamp(SysConfigData.BLACK_FRIDAY_SPEN_TIME)
	local remaining = startTime > 0 and startTime - Time.getSecond() or nil

	return remaining ~= nil and remaining <= 0, remaining
end

function ClientActivityUtils._getBlackFridayGroupTask(taskIds)
	local receivedTaskId

	for _, taskId in ipairs(taskIds) do
		local state = ActivityUtils.getActTaskState(pg.me, taskId)

		if state == ActivityConst.TaskState.Finihed_CanRecv then
			return taskId, false
		elseif state == ActivityConst.TaskState.Received or state == ActivityConst.TaskState.Received_SendMail then
			receivedTaskId = receivedTaskId or taskId
		end
	end

	return receivedTaskId, receivedTaskId ~= nil
end

function ClientActivityUtils.getBlackFridayCurrentTask(eventId, isOpen)
	local config = ActivateTasksData[eventId]

	if not config then
		return nil, false, false
	end

	local groups = config.foreverTaskGroup
	local couponIds = ActivityUtils.getActTaskIdsByGroupType(groups and groups[1], ActivityConst.ActivityTaskType.Active_AchievementTask)
	local couponId, couponReceived = ClientActivityUtils._getBlackFridayGroupTask(couponIds)

	if couponIds[1] and not couponReceived then
		if not couponId then
			return couponIds[1], false, false
		end

		if isOpen == nil then
			isOpen = ClientActivityUtils.isBlackFridayEntryOpen()
		end

		return couponId, false, isOpen
	end

	local dailyIds = ActivityUtils.getActTaskIdsByGroupType(config.dailyTaskGroup, ActivityConst.ActivityTaskType.Active_DailyTask)
	local dailyId, dailyReceived = ClientActivityUtils._getBlackFridayGroupTask(dailyIds)

	if dailyId then
		return dailyId, dailyReceived, not dailyReceived
	end

	return couponId, couponReceived, false
end

function ClientActivityUtils._getBlackFridayRedDotStyle(eventId, includePageRedDot)
	local _, _, canReceive = ClientActivityUtils.getBlackFridayCurrentTask(eventId)

	if canReceive then
		return RedDotConst.RedDotStyle.REWARD
	end

	if includePageRedDot then
		local spentEventId = ClientActivityUtils.getEventIdByEventType(ActivityConst.EventType.TotalSpent)

		if spentEventId then
			return ClientActivityUtils._getTotalSpentRedDotStyle(spentEventId)
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils._getTotalSpentRedDotStyle(eventId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.TotalSpent)

	if not activity or activity.activityBase.activityId ~= eventId then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, task in pairs(activity.activityBase.activityTasks) do
		if task.state == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function ClientActivityUtils.getTotalSpentInfo()
	if not pg.me then
		return
	end

	local isOpen, eventId = ActivityUtils.isOprActivityOpenByType(ActivityConst.EventType.TotalSpent, pg.me)

	if not isOpen then
		return
	end

	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.TotalSpent)
	local isActive = activity ~= nil and activity.activityBase.activityId == eventId
	local info = {
		completedCount = 0,
		totalSpent = 0,
		eventId = eventId,
		isActive = isActive,
		tasks = {}
	}

	for _, groupId in ipairs(ActivityUtils.getForeverTaskGroupIds(eventId)) do
		for _, task in ipairs(ClientActivityUtils.getTaskInfoList(groupId, true)) do
			if not isActive then
				task.taskState = ActivityConst.TaskState.UnFinished
			end

			task.rewards = LuaUIUtils.getRewardItemByDropId(task.taskAward)

			if task.taskType == ActivityConst.ActivityTaskSubType.LoginSign then
				info.freeTask = task
			else
				task.target = pg.me.triggerMap:getConditionTargetCount(task.taskCondition, 1)
				task.costItemId = CustomTriggerData[task.taskCondition].condition[1][TriggerConst.CUSTOM_TRIGGER_TARGET_POS]

				local progress = isActive and pg.me.triggerMap:getConditionFinishCount(task.taskCondition, 1) or 0

				if task.taskState ~= ActivityConst.TaskState.UnFinished then
					info.completedCount = info.completedCount + 1
					progress = math.max(progress, task.target)
				end

				info.totalSpent = math.max(info.totalSpent, progress)
				info.tasks[#info.tasks + 1] = task
			end
		end
	end

	table.sort(info.tasks, function(a, b)
		if a.target ~= b.target then
			return a.target < b.target
		end

		return a.taskId < b.taskId
	end)

	local previousTarget = 0

	for _, task in ipairs(info.tasks) do
		if task.target > info.totalSpent then
			info.stageSpent = info.totalSpent - previousTarget
			info.stageTarget = task.target - previousTarget
			info.costItemId = task.costItemId
			info.nextTarget = task.target
			info.nextRewards = task.rewards

			break
		end

		previousTarget = task.target
	end

	return info
end

function ClientActivityUtils.getStarWishDailyProgress()
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.StarWish)
	local base = activity and activity.activityBase
	local config = base and EventStarWishData[base.activityPhase]

	if not config then
		return 0, 0
	end

	local catchReward = config.catchRewad and LuaUIUtils.getRewardFixedItemsByDropId(config.catchRewad)[1]
	local eggReward = config.eggGetRewad and LuaUIUtils.getRewardFixedItemsByDropId(config.eggGetRewad)[1]
	local catchAmount = catchReward and catchReward.num or 0
	local eggAmount = eggReward and eggReward.num or 0
	local catchLimit = math.max(config.catchLimit or 0, 0)
	local catchCount = math.min(math.max(activity.dailyCatchNpcCount or 0, 0), catchLimit)
	local eggCount = math.min(math.max(activity.dailyPickEggCount or 0, 0), 1)

	return catchCount * catchAmount + eggCount * eggAmount, catchLimit * catchAmount + eggAmount
end

function ClientActivityUtils.getWeekCatchActivity(eventId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.WeekCatch)
	local base = activity and activity.activityBase

	if not base or base.activityId == 0 or eventId and base.activityId ~= eventId then
		return nil
	end

	return activity
end

function ClientActivityUtils.getWeekCatchConfig(eventId)
	local eventConfig = GameEventData[eventId]

	if not eventConfig or eventConfig.eventType ~= ActivityConst.EventType.WeekCatch then
		return nil
	end

	return EventWeeklyCatchData[eventConfig.phase]
end

function ClientActivityUtils.getWeekCatchTaskGroups(eventId, sceneId)
	local config = ActivateTasksData[eventId]
	local groups = config and config.selectableTaskGroup

	return groups and groups[sceneId] or EMPTY_TABLE
end

function ClientActivityUtils.getWeekCatchAreaConfig(sceneId)
	return EventWeeklyCatchAreaData[sceneId]
end

function ClientActivityUtils.isWeekCatchAreaUnlocked(sceneId)
	local config = EventWeeklyCatchAreaData[sceneId]

	if not config then
		return false
	end

	local conditionId = config.conditionId

	return not conditionId or conditionId == 0 or (pg.me and pg.me.triggerMap and pg.me.triggerMap:isCompleteOrMeetCondition(conditionId)) == true
end

function ClientActivityUtils.canAcceptWeekCatchArea(eventId, sceneId)
	local activity = ClientActivityUtils.getWeekCatchActivity(eventId)
	local config = ClientActivityUtils.getWeekCatchConfig(eventId)

	if not activity or activity.selectedSceneId ~= 0 or not config or not ClientActivityUtils.isEventOpen(eventId) or not ClientActivityUtils.isWeekCatchAreaUnlocked(sceneId) then
		return false
	end

	local inConfig = false

	for _, id in ipairs(config.sceneIdList or EMPTY_TABLE) do
		if id == sceneId then
			inConfig = true

			break
		end
	end

	return inConfig and #ClientActivityUtils.getWeekCatchTaskGroups(eventId, sceneId) > 0
end

function ClientActivityUtils.getWeekCatchTaskSlots(eventId)
	local slots = {}
	local activity = ClientActivityUtils.getWeekCatchActivity(eventId)

	if not activity or activity.selectedSceneId == 0 then
		return slots
	end

	local tasks = activity.activityBase.activityTasks or EMPTY_TABLE
	local groups = ClientActivityUtils.getWeekCatchTaskGroups(eventId, activity.selectedSceneId)

	for index, groupId in ipairs(groups) do
		local slot = {
			groupId = groupId,
			sceneId = activity.selectedSceneId,
			index = index
		}

		for taskId, task in pairs(tasks) do
			local config = EventTaskData[taskId]

			if config and config.activityId == eventId and config.groupId == groupId and (not slot.taskId or (config.sort or taskId) < (slot.config.sort or slot.taskId) or (config.sort or taskId) == (slot.config.sort or slot.taskId) and taskId < slot.taskId) then
				slot.taskId = taskId
				slot.state = task.state
				slot.config = config
			end
		end

		slots[#slots + 1] = slot
	end

	return slots
end

function ClientActivityUtils.getWeekCatchNextResetTime()
	return TimeUtils.getAreaCurOrNextWeekResetTime(Time.secondCache, Utils.getWeekRefreshDayOfWeek(), Utils.getDayRefreshTime(), 0, 0)
end

function ClientActivityUtils.getWeekCatchTaskSandboxId(taskId)
	local config = EventTaskData[taskId]
	local sandboxId = config and config.randSandboxList

	if Utils.isPositiveInteger(sandboxId) then
		return sandboxId
	end

	return nil
end

function ClientActivityUtils.getWeekCatchEliteTargets(eventId)
	local targets = {}
	local config = ClientActivityUtils.getWeekCatchConfig(eventId)

	if not config or string.isNilOrEmpty(config.effectKey) then
		return targets
	end

	local task = ClientActivityUtils.getWeekCatchTaskSlots(eventId)[1]

	if task and task.taskId and task.state == ActivityConst.TaskState.UnFinished then
		local sandboxId = ClientActivityUtils.getWeekCatchTaskSandboxId(task.taskId)

		if sandboxId then
			targets[task.taskId] = {
				sceneId = task.sceneId,
				sandboxId = sandboxId,
				effectKey = config.effectKey
			}
		end
	end

	return targets
end

function ClientActivityUtils.getWeekCatchNewRecordKey(eventId)
	return string.format("WeekCatchWeekly_%s_%s", tostring(eventId), tostring(ClientActivityUtils.getWeekCatchNextResetTime()))
end

function ClientActivityUtils.refreshWeekCatchRedDot(eventId)
	if eventId then
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.EVENT_TAB_LIST_ITEM, eventId))
	end

	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB1)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.EVENT_TAB2)
	pg.global.refreshRedDotState(RedDotConst.RedDotPath.FUNC_MENU_EVENT)
end

function ClientActivityUtils.clearWeekCatchNew(eventId)
	if not pg.me or not ClientActivityUtils.getWeekCatchActivity(eventId) then
		return
	end

	local key = ClientActivityUtils.getWeekCatchNewRecordKey(eventId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, true) == true then
		pg.me:setRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, false)
		ClientActivityUtils.refreshWeekCatchRedDot(eventId)
	end
end

function ClientActivityUtils._getWeekCatchRedDotStyle(eventId)
	local activity = ClientActivityUtils.getWeekCatchActivity(eventId)

	if not activity or not ClientActivityUtils.isEventOpen(eventId) then
		return RedDotConst.RedDotStyle.NONE
	end

	for _, task in pairs(activity.activityBase.activityTasks or EMPTY_TABLE) do
		if task.state == ActivityConst.TaskState.Finihed_CanRecv then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	local key = ClientActivityUtils.getWeekCatchNewRecordKey(eventId)

	if pg.me:getRedDotRecord(Const.CLIENT_KEY.EVENT_RED_DOT, key, true) == true then
		return RedDotConst.RedDotStyle.NEW
	end

	return RedDotConst.RedDotStyle.NONE
end

return ClientActivityUtils
