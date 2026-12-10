-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\ReturnBuffUIUtils.lua

local Utils = require("Common.Utils.Utils")
local BenefitBuffUIBase = require("Utils.BenefitBuffUIBase")
local GameEventData = require("Data.game_event_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local TimeUtils = require("Common.Utils.TimeUtils")
local CustomTriggerData = require("Data.custom_trigger_data")
local Const = require("Common.Const.Const")
local ReturnBuffUIUtils = {}

ReturnBuffUIUtils.INSTANCE_ID = "__return_buff__"

function ReturnBuffUIUtils.getActivityEndTime(activityId, activateTm)
	local actCfg = activityId and GameEventData[activityId]

	if not actCfg then
		return 0
	end

	local closeCfg = CustomTriggerData[actCfg.closeCondition]
	local condition = closeCfg and closeCfg.condition and closeCfg.condition[1]

	if condition and condition[1] == "ACTIVITY_OPEN_DAYS" and condition[2] == activityId and condition[5] then
		if not activateTm or activateTm <= 0 then
			return 0
		end

		return TimeUtils.getServerDayBegin(activateTm) + (condition[5] - 1) * Const.SECONDS_ONE_DAY
	end

	local timeControlRule = ActivityUtils.getActivityTimeControl(actCfg)

	if not timeControlRule then
		return 0
	end

	local timeFormat = timeControlRule % 10

	if timeFormat == ActivityConst.TimeFormat.Date then
		local eventTimeCfg = Utils.getEventTimeConfig(activityId)

		return eventTimeCfg.tabEndDayTime or 0
	end

	if timeFormat == ActivityConst.TimeFormat.OpenDays then
		local areaNo = Utils.getServerArea()
		local endOpenDays = areaNo and actCfg.LaunchDayEndTime and actCfg.LaunchDayEndTime[areaNo]

		if not endOpenDays then
			return 0
		end

		return TimeUtils.getAreaOpenDayEnd(endOpenDays) or 0
	end

	return 0
end

function ReturnBuffUIUtils.getBuffInfo(player)
	if not Utils.isReturnBuffEnabled(player) or not BenefitBuffUIBase.isBuffSceneEnabled(player) then
		return nil
	end

	local isSelfEnabled = Utils.isReturnBuffSelfEnabled(player)
	local activityBase = isSelfEnabled and player.activityReturn and player.activityReturn.activityBase or nil
	local info = BenefitBuffUIBase.getReturnDisplayInfo()

	info.isReturnBuff = true
	info.instanceId = ReturnBuffUIUtils.INSTANCE_ID
	info.templateId = 0
	info.duration = -1
	info.expiredTime = activityBase and ReturnBuffUIUtils.getActivityEndTime(activityBase.activityId, activityBase.activateTm) or 0
	info.hideCountDown = true
	info.showOrder = -math.huge
	info.sourceType = isSelfEnabled and 1 or 0
	info.sourceName = isSelfEnabled and player.playerName or ReturnBuffUIUtils.getSourceName(player.teamInfo)
	info.isDisplayed = true

	return info
end

function ReturnBuffUIUtils.getSourceName(teamInfo)
	if not teamInfo or not teamInfo.sortList or not teamInfo.membersInfo then
		return ""
	end

	local sourceNames = {}

	for _, uid in ipairs(teamInfo.sortList) do
		local member = teamInfo.membersInfo[uid]
		local activityId = member and member.returnBuffActivityId or 0

		if activityId > 0 and Utils.isReturnBuffActivityEnabled(activityId) then
			sourceNames[#sourceNames + 1] = member.playerName
		end
	end

	return table.concat(sourceNames, pg.getGameString("INTERVAL_SYMBOL"))
end

function ReturnBuffUIUtils.setBuffInfo(button, data)
	BenefitBuffUIBase.setBuffInfo(button, data)
end

function ReturnBuffUIUtils.appendBuff(buffList, maxCount, player)
	BenefitBuffUIBase.appendBuff(buffList, maxCount, ReturnBuffUIUtils.INSTANCE_ID, ReturnBuffUIUtils.getBuffInfo(player))
end

function ReturnBuffUIUtils.findBuffIndex(buffList)
	return BenefitBuffUIBase.findBuffIndex(buffList, ReturnBuffUIUtils.INSTANCE_ID)
end

function ReturnBuffUIUtils.isBuffSceneEnabled(player)
	return BenefitBuffUIBase.isBuffSceneEnabled(player)
end

function ReturnBuffUIUtils.watch(uiComp)
	BenefitBuffUIBase.watch(uiComp, "returnBuffInfo", "returnBuffRefreshTimer", ReturnBuffUIUtils.getBuffInfo)
end

function ReturnBuffUIUtils.isInfoChanged(oldInfo, newInfo)
	return BenefitBuffUIBase.isInfoChanged(oldInfo, newInfo)
end

function ReturnBuffUIUtils.isReturnBuffInfo(buffInfo)
	return buffInfo ~= nil and buffInfo.isReturnBuff == true
end

return ReturnBuffUIUtils
