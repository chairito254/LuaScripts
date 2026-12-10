-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\ActivityPopUtils.lua

local ActivityUtils = require("Common.Utils.ActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityPopConst = require("Const.ActivityPopConst")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local LotteryUtils = require("Utils.LotteryUtils")
local MonthCardUtils = require("GameApp.MonthCard.MonthCardUtils")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local Utils = require("Common.Utils.Utils")
local FunctionEnum = require("Data.function_unlock_enum")
local GameEventData = require("Data.game_event_data")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("ActivityPopUtils")
local ActivityPopUtils = {}

function ActivityPopUtils.getActivityOverrides()
	local overrides = {}
	local player = pg and pg.me

	for _, record in ipairs(player and player._cdnPopConfigs or {}) do
		local params = record.params

		if params.Type == 1 and params.switch == true and ActivityPopUtils.matchesCdnLanguage(record.language) then
			local eventId = tonumber(params.moduleId)

			if eventId and eventId > 0 and eventId % 1 == 0 then
				local cooldown = params.displayType

				if cooldown ~= nil and not ActivityPopUtils.isValidCooldownType(cooldown) then
					logger:error("@ActivityPop 活动拍脸 displayType 无效 moduleId=%s displayType=%s", eventId, tostring(cooldown))

					cooldown = nil
				end

				local rank = params.weight

				if rank ~= nil and not ActivityPopUtils.isValidPopRank(rank) then
					logger:error("@ActivityPop 活动拍脸 weight 无效 moduleId=%s weight=%s", eventId, tostring(rank))

					rank = nil
				end

				overrides[eventId] = {
					rank = rank,
					cooldown = cooldown,
					startTime = params.startTime,
					endTime = params.endTime
				}
			else
				logger:error("@ActivityPop 活动拍脸 moduleId 无效 moduleId=%s", tostring(params.moduleId))
			end
		end
	end

	return overrides
end

function ActivityPopUtils.isValidCooldownType(value)
	for _, cooldown in pairs(ActivityPopConst.CooldownType) do
		if value == cooldown then
			return true
		end
	end

	return false
end

function ActivityPopUtils.isInCdnPopTime(config)
	if not config or config.startTime == nil and config.endTime == nil then
		return true
	end

	local now = Time.getSecond()
	local startTime, endTime = config.startTime, config.endTime

	return (startTime == nil or ActivityPopUtils.isValidPopRank(startTime) and startTime <= now) and (endTime == nil or ActivityPopUtils.isValidPopRank(endTime) and now < endTime)
end

function ActivityPopUtils.reportCommercialPop(eventName, config, drawId, drawCount)
	if not config or not pg or not pg.me then
		return
	end

	local fields = {
		pop_type = config.Type,
		module_id = config.moduleId,
		container_frame = config.containerFrame,
		button_jump = config.buttonJump,
		draw_id = drawId,
		draw_count = drawCount
	}
	local ok, err = pcall(LuaUIUtils.sendCustomLog, eventName, fields)

	if not ok then
		logger:error("@ActivityPop 拍脸埋点提交失败 event=%s reason=%s", eventName, tostring(err))
	end
end

function ActivityPopUtils.getCommercialJumpContext(config)
	if not config or config.Type ~= 2 or not pg or not pg.me then
		return nil
	end

	return {
		commercialPopSource = {
			Type = config.Type,
			moduleId = config.moduleId,
			containerFrame = config.containerFrame,
			buttonJump = config.buttonJump,
			playerUid = pg.me.uid
		}
	}
end

function ActivityPopUtils.hasAllCommercialCheckItems(checkItems)
	if not Utils.isTable(checkItems) or #checkItems == 0 then
		return false
	end

	local player = pg and pg.me

	if not player then
		return false
	end

	for _, value in ipairs(checkItems) do
		local itemId = tonumber(value)

		if not itemId or itemId <= 0 or itemId % 1 ~= 0 then
			return false
		end

		if (player:getItemCountById(itemId, true) or 0) <= 0 and not ClientCashShopUtils.hasOwnedCommodityAppearance(player, {
			itemId = itemId
		}) and not LotteryUtils.getHeadRewardOwned(player, itemId) then
			return false
		end
	end

	return true
end

function ActivityPopUtils.collectCommercialPops()
	local player = pg and pg.me

	if not player then
		return {}
	end

	local records = {}

	for _, record in ipairs(player._cdnPopConfigs or {}) do
		if record.params.Type ~= 1 and ActivityPopUtils.matchesCdnLanguage(record.language) and not ActivityPopUtils.isCommercialInCooldown(player, record.cdnKey, record.params.displayType, record.params.Type) then
			records[#records + 1] = record
		end
	end

	return ActivityPopUtils.buildCommercialPops(records)
end

function ActivityPopUtils.getReturnRoundStart(player)
	local data = ActivityUtils.getActivityData(player, ActivityConst.EventType.Return)

	return data and data.lastOpenTm and data.lastOpenTm > 0 and data.lastOpenTm or nil
end

function ActivityPopUtils.getCommercialPrefsKey(player, cdnKey, displayType)
	if not player or not player.uid or not cdnKey then
		return nil
	end

	local types = ActivityPopConst.CooldownType
	local storageType = displayType == types.Once and 3 or displayType
	local key = string.format(ActivityPopConst.CommercialPrefsKey, tostring(player.uid), storageType, cdnKey)

	if displayType == types.Phase then
		local now = Time.getSecond()
		local stage = Utils.getCurrentSeasonStage(now)

		if not stage or not stage.seasonId or not stage.stageId or not stage.startTime or not stage.endTime or now < stage.startTime or now >= stage.endTime then
			return nil
		end

		return string.format("%s_season_%s_stage_%s", key, stage.seasonId, stage.stageId)
	elseif displayType == types.ReturnRound then
		local roundStart = ActivityPopUtils.getReturnRoundStart(player)

		return roundStart and string.format("%s_round_%s", key, roundStart) or nil
	end

	return key
end

function ActivityPopUtils.getLoginPopRecords(player)
	local eventSystem = pg.game and pg.game.event

	if not eventSystem or not player or not player.uid then
		return nil
	end

	eventSystem.loginPopRecords = eventSystem.loginPopRecords or {}

	local uid = player.uid

	eventSystem.loginPopRecords[uid] = eventSystem.loginPopRecords[uid] or {}

	return eventSystem.loginPopRecords[uid]
end

function ActivityPopUtils.isCommercialInCooldown(player, cdnKey, displayType, popType)
	if not player or not cdnKey then
		return false
	end

	local types = ActivityPopConst.CooldownType

	if popType == 2 or popType == 3 or displayType == types.EveryLogin then
		local records = ActivityPopUtils.getLoginPopRecords(player)

		if not records or records[cdnKey] then
			return true
		end
	end

	if displayType == types.None or displayType == types.EveryLogin then
		return false
	end

	if not ActivityPopUtils.isValidCooldownType(displayType) then
		return false
	end

	local key = ActivityPopUtils.getCommercialPrefsKey(player, cdnKey, displayType)
	local prefs = pg and pg.global and pg.global.prefsCacheUtils

	if not key or not prefs then
		return true
	end

	if displayType == types.Daily then
		local currentDay = math.floor(TimeUtils.getAreaDayBegin(Time.getSecond()) / Const.SECONDS_ONE_DAY)

		return prefs:getInt(key, -1) == currentDay
	end

	return prefs:getInt(key, 0) == 1
end

function ActivityPopUtils.markCommercialPopped(player, config)
	if not player or not config or not config.cdnKey then
		return
	end

	local displayType = config.displayType

	if not ActivityPopUtils.isValidCooldownType(displayType) then
		return
	end

	local types = ActivityPopConst.CooldownType

	if config.Type == 2 or config.Type == 3 or displayType == types.EveryLogin then
		local records = ActivityPopUtils.getLoginPopRecords(player)

		if records then
			records[config.cdnKey] = true
		end
	end

	if displayType == types.None or displayType == types.EveryLogin then
		return
	end

	local key = ActivityPopUtils.getCommercialPrefsKey(player, config.cdnKey, displayType)
	local prefs = pg and pg.global and pg.global.prefsCacheUtils

	if not key or not prefs then
		return
	end

	local value = displayType == ActivityPopConst.CooldownType.Daily and math.floor(TimeUtils.getAreaDayBegin(Time.getSecond()) / Const.SECONDS_ONE_DAY) or 1

	prefs:setIntImmediately(key, value)
end

function ActivityPopUtils.getCdnLanguage()
	local language = ClientConst.LANGUAGE_TYPE_DESC_MAP[pg.languageType or 0] or "zh_CN"

	return language:lower():gsub("_", "-")
end

function ActivityPopUtils.matchesCdnLanguage(language)
	return language == "" or language == ActivityPopUtils.getCdnLanguage() or language == ClientConst.SDK_ANNOUNCEMENT_LANGUAGE_TYPE_DESC_MAP[pg.languageType or 0]
end

function ActivityPopUtils.getCdnBanner(banner)
	if banner == "" or Utils.isTable(banner) and #banner == 0 then
		return nil
	end

	return banner
end

function ActivityPopUtils.getCdnConfigKey(params, moduleId, language, index)
	local configType = tostring(tonumber(params.Type) or params.Type or "")

	moduleId = tostring(params.moduleId or moduleId or index)
	language = type(language) == "string" and language:lower():gsub("_", "-") or ""

	return string.format("%d:%s%d:%s%d:%s", #configType, configType, #moduleId, moduleId, #language, language)
end

function ActivityPopUtils.adaptCdnConfigs(configs)
	if not Utils.isTable(configs) then
		logger:error("@ActivityPop CDN 配置不是列表，保留上一份数据")

		return nil
	end

	local records = {}

	for index, config in ipairs(configs) do
		if Utils.isTable(config) then
			local params = Utils.isTable(config.params) and config.params or config
			local language = type(config.language) == "string" and config.language:lower():gsub("_", "-") or ""
			local cdnKey = ActivityPopUtils.getCdnConfigKey(params, config.moduleId, language, index)
			local buttonJump = params.buttonJump

			if buttonJump == "" then
				buttonJump = 0
			end

			records[#records + 1] = {
				cdnKey = cdnKey,
				language = language,
				params = {
					Type = tonumber(params.Type) or params.Type,
					moduleId = params.moduleId or config.moduleId,
					containerFrame = params.containerFrame,
					displayType = tonumber(params.displayType) or params.displayType,
					startTime = tonumber(params.startTime) or params.startTime,
					endTime = tonumber(params.endTime) or params.endTime,
					checkItems = params.checkItems,
					buttonJump = tonumber(buttonJump) or buttonJump,
					boybanner = ActivityPopUtils.getCdnBanner(params.boyBanner or params.boybanner),
					girlbanner = ActivityPopUtils.getCdnBanner(params.girlBanner or params.girlbanner),
					Avatarbanner = ActivityPopUtils.getCdnBanner(params.avatarBanner or params.Avatarbanner),
					weight = tonumber(params.weight) or params.weight,
					switch = params.switch,
					title = params.title,
					content = params.content
				}
			}
		else
			logger:error("@ActivityPop CDN 配置条目无效 index=%s", index)
		end
	end

	return records
end

function ActivityPopUtils.hasBanner(banner)
	return ActivityPopUtils.getFirstBannerUrl(banner) ~= nil
end

function ActivityPopUtils.getFirstBannerUrl(banner)
	if Utils.isTable(banner) then
		banner = banner[1]
	end

	if type(banner) ~= "string" then
		return nil
	end

	local value = banner:match("^%s*(.-)%s*$")

	value = value:match("^%[[^%]]*%]%((.-)%)$") or value

	if value:sub(1, 1) == "[" and value:sub(-1) == "]" then
		value = value:sub(2, -2)
	end

	value = (value:match("^([^,]*)") or ""):match("^%s*(.-)%s*$")
	value = value:match("^\"(.-)\"$") or value:match("^'(.-)'$") or value

	if value:match("^https?://[^%s]+$") then
		return value
	end

	if value == "" or value:find("%s") or value:find(":", 1, true) or value:sub(1, 1) == "/" then
		return nil
	end

	local cdnHost = Utils.isOverseas() and ClientConst.SERVER_LIST.GLOBAL_HOST or ClientConst.SERVER_LIST.CN_HOST
	local imagePath = IS_MOBILE and "/public/img/m/" or "/public/img/"

	return "https://" .. cdnHost .. imagePath .. value
end

function ActivityPopUtils.getCommercialBanner(config)
	if config.boyBanner and config.girlBanner then
		local body = pg.me and pg.me.body

		if body == Const.PLAYER_BODY_MALE then
			return config.boyBanner, "boyBanner"
		end

		if body == Const.PLAYER_BODY_FEMALE then
			return config.girlBanner, "girlBanner"
		end

		return nil
	end

	return config.avatarBanner, "avatarBanner"
end

function ActivityPopUtils.isValidJumpId(jump)
	return ActivityPopUtils.isValidPopRank(jump) and jump > 0 and jump == math.floor(jump)
end

function ActivityPopUtils.getCommercialEndTime(config)
	if config.Type ~= 1 and config.Type ~= 2 then
		return nil
	end

	local moduleId = config.moduleId

	if type(moduleId) ~= "number" and type(moduleId) ~= "string" then
		return nil
	end

	moduleId = tonumber(moduleId)

	if not moduleId or moduleId <= 0 or moduleId % 1 ~= 0 then
		return nil
	end

	local endTime

	if config.Type == 1 then
		local timeConfig = Utils.getEventTimeConfig(moduleId)

		endTime = timeConfig and timeConfig.tabEndDayTime
	elseif config.Type == 2 then
		local _, closeTime = LotteryUtils.getScheduleTimes(moduleId)

		endTime = closeTime
	end

	if ActivityPopUtils.isValidPopRank(endTime) and endTime > 0 then
		return endTime
	end

	return nil
end

function ActivityPopUtils.buildCommercialPops(records)
	local result = {}

	if not Utils.isTable(records) then
		logger:error("@ActivityPop 商业化拍脸需要数据列表")

		return result
	end

	for index, record in ipairs(records) do
		local params = Utils.isTable(record) and record.params

		if not Utils.isTable(params) then
			logger:error("@ActivityPop 商业化拍脸 params 无效 index=%s", index)
		elseif params.switch == true and ActivityPopUtils.isInCdnPopTime(params) and not ActivityPopUtils.hasAllCommercialCheckItems(params.checkItems) then
			local boyBanner = ActivityPopUtils.getFirstBannerUrl(params.boybanner)
			local girlBanner = ActivityPopUtils.getFirstBannerUrl(params.girlbanner)
			local avatarBanner = ActivityPopUtils.getFirstBannerUrl(params.Avatarbanner)
			local hasGenderBanner = params.boybanner ~= nil or params.girlbanner ~= nil

			if not ActivityPopUtils.isValidCooldownType(params.displayType) then
				logger:error("@ActivityPop 商业化拍脸 displayType 无效 index=%s Type=%s moduleId=%s displayType=%s valueType=%s", index, tostring(params.Type), tostring(params.moduleId), tostring(params.displayType), type(params.displayType))
			elseif not ActivityPopUtils.isValidPopRank(params.Type) or params.Type % 1 ~= 0 then
				logger:error("@ActivityPop 商业化拍脸 Type 需要有效整数 index=%s value=%s valueType=%s", index, tostring(params.Type), type(params.Type))
			elseif hasGenderBanner and (not boyBanner or not girlBanner) then
				logger:error("@ActivityPop boybanner 和 girlbanner 必须成对提供 index=%s", index)
			elseif not hasGenderBanner and params.Avatarbanner ~= nil and not avatarBanner then
				logger:error("@ActivityPop Avatarbanner 的首个 URL 无效 index=%s", index)
			elseif not ActivityPopUtils.isValidPopRank(params.weight) then
				logger:error("@ActivityPop 商业化拍脸 weight 无效 index=%s value=%s valueType=%s", index, tostring(params.weight), type(params.weight))
			elseif params.buttonJump ~= nil and params.buttonJump ~= 0 and not ActivityPopUtils.isValidJumpId(params.buttonJump) then
				logger:error("@ActivityPop 商业化拍脸 buttonJump 需要有效的来源表 ID index=%s value=%s valueType=%s", index, tostring(params.buttonJump), type(params.buttonJump))
			else
				result[#result + 1] = {
					cdnKey = record.cdnKey or ActivityPopUtils.getCdnConfigKey(params, record.moduleId, record.language, index),
					Type = params.Type,
					moduleId = params.moduleId,
					containerFrame = params.containerFrame,
					displayType = params.displayType,
					startTime = params.startTime,
					endTime = params.endTime,
					checkItems = params.checkItems,
					rank = params.weight,
					title = params.title,
					content = params.content,
					avatarBanner = avatarBanner,
					boyBanner = boyBanner,
					girlBanner = girlBanner,
					buttonJump = params.buttonJump ~= 0 and params.buttonJump or nil,
					params = params
				}
			end
		end
	end

	return result
end

function ActivityPopUtils.comparePopData(left, right)
	if left.rank ~= right.rank then
		return left.rank < right.rank
	end

	if left.eventId and right.eventId then
		return left.eventId < right.eventId
	end

	if left.eventId or right.eventId then
		return left.eventId ~= nil
	end

	return left.queueOrder < right.queueOrder
end

function ActivityPopUtils.getPopTarget(eventId)
	local eventData = GameEventData[eventId]

	return eventData and ActivityPopConst.PopTarget[eventData.eventType]
end

function ActivityPopUtils.isValidPopRank(rank)
	return type(rank) == "number" and rank == rank and rank > -math.huge and rank < math.huge
end

function ActivityPopUtils.getPopRank(eventId, overrides)
	overrides = overrides or ActivityPopUtils.getActivityOverrides()

	local override = overrides[eventId]

	if override and override.rank ~= nil then
		return override.rank
	end

	local eventData = GameEventData[eventId]

	return eventData and ActivityPopUtils.isValidPopRank(eventData.rank) and eventData.rank or math.huge
end

function ActivityPopUtils.canShowMonthCardOrCommercialPopInCurrentScene()
	local sceneId = pg and pg.me and pg.me.space and pg.me.space.sceneId

	return not MonthCardUtils.isDailyRewardPopupBlockedScene(sceneId)
end

function ActivityPopUtils.collectPopQueue(activityCandidates, pendingOnly, currentTarget)
	local result = {}
	local overrides = ActivityPopUtils.getActivityOverrides()

	for _, eventId in ipairs(ActivityPopUtils.collectPops(overrides, activityCandidates, pendingOnly)) do
		local override = overrides[eventId]

		result[#result + 1] = {
			eventId = eventId,
			rank = ActivityPopUtils.getPopRank(eventId, overrides),
			cooldown = override and override.cooldown,
			startTime = override and override.startTime,
			endTime = override and override.endTime,
			queueOrder = #result + 1
		}
	end

	for _, target in pairs(ActivityPopConst.PopTarget) do
		if target.uiId and currentTarget ~= target and ActivityPopUtils._checkBusinessCondition(nil, nil, target) then
			result[#result + 1] = {
				target = target,
				rank = target.rank,
				queueOrder = #result + 1
			}
		end
	end

	if ActivityPopUtils.canShowMonthCardOrCommercialPopInCurrentScene() then
		for _, config in ipairs(ActivityPopUtils.collectCommercialPops() or {}) do
			if Utils.isTable(config) and type(config.containerFrame) == "string" and not string.isNilOrEmpty(config.containerFrame) then
				local data = {}

				for key, value in pairs(config) do
					data[key] = value
				end

				data.eventId = nil
				data.rank = ActivityPopUtils.isValidPopRank(config.rank) and config.rank or math.huge
				data.queueOrder = #result + 1
				result[#result + 1] = data
			else
				logger:error("@ActivityPop 商业化拍脸缺少有效的 containerFrame")
			end
		end
	end

	table.sort(result, ActivityPopUtils.comparePopData)

	return result
end

function ActivityPopUtils._makePrefsKey(eventId, cooldownType, eventData)
	if cooldownType == ActivityPopConst.CooldownType.Once then
		return string.format(ClientConst.PrefKey.EventPopCooldownTypeOnce, eventId)
	elseif cooldownType == ActivityPopConst.CooldownType.Daily then
		return string.format(ClientConst.PrefKey.EventPopCooldownTypeDaily, eventId)
	elseif cooldownType == ActivityPopConst.CooldownType.Phase then
		return string.format(ClientConst.PrefKey.EventPopCooldownTypePhase, eventId, eventData.phase or 0)
	elseif cooldownType == ActivityPopConst.CooldownType.ReturnRound then
		local roundStart = ActivityPopUtils.getReturnRoundStart(pg.me)

		if roundStart then
			return string.format(ClientConst.PrefKey.EventPopCooldownTypeReturnRound, pg.me.uid, eventId, roundStart)
		end
	end

	return nil
end

function ActivityPopUtils.isInCooldown(eventId, cooldownType)
	cooldownType = cooldownType or ActivityPopConst.CooldownType.None

	if cooldownType == ActivityPopConst.CooldownType.None then
		return false
	end

	if cooldownType == ActivityPopConst.CooldownType.EveryLogin then
		local records = ActivityPopUtils.getLoginPopRecords(pg.me)

		return not records or records[eventId] == true
	end

	local eventData = GameEventData[eventId]

	if not eventData then
		return false
	end

	local key = ActivityPopUtils._makePrefsKey(eventId, cooldownType, eventData)

	if not key then
		if cooldownType == ActivityPopConst.CooldownType.ReturnRound then
			return true
		end

		logger:error("@ActivityPop activity popup cooldown type invalid eventId=%s type=%s", tostring(eventId), tostring(cooldownType))

		return false
	end

	local prefs = pg.global.prefsCacheUtils

	if cooldownType == ActivityPopConst.CooldownType.Daily then
		local currentDay = math.floor(TimeUtils.getAreaDayBegin(Time.secondCache) / Const.SECONDS_ONE_DAY)

		return prefs:getInt(key, -1) == currentDay
	end

	return prefs:getInt(key, 0) == 1
end

function ActivityPopUtils.markPopped(eventId, cooldownType)
	cooldownType = cooldownType or ActivityPopConst.CooldownType.None

	if cooldownType == ActivityPopConst.CooldownType.None then
		return
	end

	if cooldownType == ActivityPopConst.CooldownType.EveryLogin then
		local records = ActivityPopUtils.getLoginPopRecords(pg.me)

		if records then
			records[eventId] = true
		end

		return
	end

	local eventData = GameEventData[eventId]

	if not eventData then
		return
	end

	local key = ActivityPopUtils._makePrefsKey(eventId, cooldownType, eventData)

	if not key then
		logger:error("@ActivityPop activity popup cooldown type invalid eventId=%s type=%s", tostring(eventId), tostring(cooldownType))

		return
	end

	local prefs = pg.global.prefsCacheUtils

	if cooldownType == ActivityPopConst.CooldownType.Daily then
		local currentDay = math.floor(TimeUtils.getAreaDayBegin(Time.secondCache) / Const.SECONDS_ONE_DAY)

		prefs:setInt(key, currentDay)
	else
		prefs:setInt(key, 1)
	end
end

function ActivityPopUtils._isInPopTime(eventData)
	local startTime = Utils.getConfigTimeOfArea(eventData, "PopStartDayTime")
	local endTime = Utils.getConfigTimeOfArea(eventData, "PopEndDayTime")
	local now = Time.secondCache

	return (not startTime or startTime <= now) and (not endTime or now < endTime)
end

function ActivityPopUtils._isActivityCenterUnlocked()
	if pg.me == nil then
		return false
	end

	if pg.me:checkFunctionShielded(FunctionEnum.ACTIVITYCENTER) then
		return false
	end

	return pg.me:checkFunctionUnlock(FunctionEnum.ACTIVITYCENTER)
end

function ActivityPopUtils._checkBusinessCondition(eventId, eventData, target)
	target = target or ActivityPopConst.PopTarget[eventData.eventType]

	if not target or string.isNilOrEmpty(target.checker) then
		return true
	end

	local checker = ClientActivityUtils[target.checker]

	if type(checker) ~= "function" then
		logger:error("@ActivityPop activity popup checker missing eventId=%s checker=%s", tostring(eventId), tostring(target.checker))

		return false
	end

	return checker(eventId) == true
end

function ActivityPopUtils.collectPops(overrides, activityCandidates, pendingOnly)
	local result = {}

	if not ActivityPopUtils._isActivityCenterUnlocked() then
		return result
	end

	overrides = overrides or ActivityPopUtils.getActivityOverrides()

	for eventId, eventData in pairs(GameEventData) do
		if eventData.needPop == 1 and (not pendingOnly or activityCandidates[eventId]) then
			local target = ActivityPopUtils.getPopTarget(eventId)

			if target == nil then
				logger:error("@ActivityPop activity popup target not registered eventId=%s eventType=%s", tostring(eventId), tostring(eventData.eventType))
			else
				local override = overrides[eventId]
				local cooldown = override and override.cooldown or target.cooldown

				if ActivityPopUtils._isInPopTime(eventData) and ClientActivityUtils.isEventOpen(eventId) and ActivityPopUtils._checkBusinessCondition(eventId, eventData) and ActivityPopUtils:isPopSpaceScene(eventData.eventType) then
					if activityCandidates then
						activityCandidates[eventId] = true
					end

					if ActivityPopUtils.isInCdnPopTime(override) and not ActivityPopUtils.isInCooldown(eventId, cooldown) then
						result[#result + 1] = eventId
					end
				end
			end
		end
	end

	table.sort(result, function(leftId, rightId)
		local leftRank = ActivityPopUtils.getPopRank(leftId, overrides)
		local rightRank = ActivityPopUtils.getPopRank(rightId, overrides)

		if leftRank == rightRank then
			return leftId < rightId
		end

		return leftRank < rightRank
	end)

	return result
end

function ActivityPopUtils:isPopSpaceScene(eventType)
	if not pg or not pg.me or not pg.me.space or not pg.me.space.sceneId then
		return false
	end

	local spaceType = Utils.getSpaceType(pg.me.space.sceneId)

	if eventType == ActivityConst.EventType.Return and (spaceType == Const.SPACE_TYPE_HOMELAND or spaceType == Const.SPACE_TYPE_HOMECAMP) then
		return true
	end

	return spaceType == Const.SPACE_TYPE_TOWN or spaceType == Const.SPACE_TYPE_SINGLEWORLD
end

function ActivityPopUtils.hasPopByEventType(eventType, popQueue)
	popQueue = popQueue or ActivityPopUtils.collectPops()

	for _, eventId in ipairs(popQueue) do
		local eventData = GameEventData[eventId]

		if eventData and eventData.eventType == eventType then
			return true
		end
	end

	return false
end

return ActivityPopUtils
