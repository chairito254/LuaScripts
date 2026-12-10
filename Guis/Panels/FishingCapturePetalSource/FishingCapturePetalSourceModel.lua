-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\FishingCapturePetalSource\\FishingCapturePetalSourceModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local Time = require("Core.Common.Time")
local Utils = require("Common.Utils.Utils")
local ClientUtils = require("Utils.ClientUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local FishingCaptureConst = require("Common.Const.FishingCaptureConst")
local GameEventData = require("Data.game_event_data")
local FishingCaptureActivityData = require("Data.fishing_capture_activity_data")
local FishingCaptureConfigData = require("Data.fishing_capture_config_data")
local FishingCapturePetalSourceData = require("Data.fishing_capture_petal_source_data")
local ItemData = require("Data.item_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local FishingCapturePetalSourceModel = Class.LightClass("FishingCapturePetalSourceModel", UIModel)

FishingCapturePetalSourceModel.GroupType = {
	Weekly = 1,
	Exploration = 2
}
FishingCapturePetalSourceModel.ChannelState = {
	Completed = 2,
	Locked = 1,
	Normal = 0
}
FishingCapturePetalSourceModel.Stage = FishingCaptureConst.ActivityStage
FishingCapturePetalSourceModel.ChannelCountdownType = {
	Open = 1,
	None = 0,
	Ended = 3,
	End = 2
}
FishingCapturePetalSourceModel.ChannelSortPriority = {
	[FishingCapturePetalSourceModel.ChannelState.Normal] = 1,
	[FishingCapturePetalSourceModel.ChannelState.Locked] = 2,
	[FishingCapturePetalSourceModel.ChannelState.Completed] = 3
}

function FishingCapturePetalSourceModel.resolveChannelState(conditionMet, now, startTime, endTime, current, target)
	if (tonumber(target) or 0) > 0 and (tonumber(current) or 0) >= tonumber(target) then
		return FishingCapturePetalSourceModel.ChannelState.Completed
	end

	if not conditionMet or startTime and now < startTime or endTime and endTime <= now then
		return FishingCapturePetalSourceModel.ChannelState.Locked
	end

	return FishingCapturePetalSourceModel.ChannelState.Normal
end

function FishingCapturePetalSourceModel.clampChannelCurrent(current, target)
	current = tonumber(current) or 0
	target = tonumber(target) or 0

	if target > 0 and target < current then
		return target
	end

	return current
end

function FishingCapturePetalSourceModel.resolveChannelCountdown(now, startTime, endTime)
	local Type = FishingCapturePetalSourceModel.ChannelCountdownType

	if startTime and now < startTime then
		return Type.Open, startTime
	end

	if endTime and endTime <= now then
		return Type.Ended, nil
	end

	if endTime then
		return Type.End, endTime
	end

	return Type.None, nil
end

function FishingCapturePetalSourceModel:ctor()
	self.info = {}
	self.fishingData = {}
	self.groups = self:buildGroups()
end

function FishingCapturePetalSourceModel.checkShowCondition(showCondition)
	if showCondition == nil or showCondition == 0 then
		return true
	end

	return ClientUtils.checkCondition(showCondition)
end

function FishingCapturePetalSourceModel._sortChannel(left, right)
	local leftPriority = FishingCapturePetalSourceModel.ChannelSortPriority[left.state] or math.huge
	local rightPriority = FishingCapturePetalSourceModel.ChannelSortPriority[right.state] or math.huge

	if leftPriority ~= rightPriority then
		return leftPriority < rightPriority
	end

	local leftSort = tonumber(left.sort) or 0
	local rightSort = tonumber(right.sort) or 0

	if leftSort ~= rightSort then
		return leftSort < rightSort
	end

	local leftId = tonumber(left.id)
	local rightId = tonumber(right.id)

	if leftId and rightId then
		return leftId < rightId
	end

	return tostring(left.id) < tostring(right.id)
end

function FishingCapturePetalSourceModel:buildGroups()
	local activityConfig = self.getActivityConfig(self.info.eventId, self.info.returnPhase)
	local groups = {
		{
			lockedTipKey = "FC_PHASE_CLOSE_TEXT",
			groupType = FishingCapturePetalSourceModel.GroupType.Weekly,
			channels = {},
			locked = self.displayStage == FishingCapturePetalSourceModel.Stage.FlowerGathering,
			unlockTime = self.stageTwoStartTime
		},
		{
			lockedTipKey = "FUNC_NOT_AVAILABLE",
			groupType = FishingCapturePetalSourceModel.GroupType.Exploration,
			channels = {},
			locked = not self.checkShowCondition(activityConfig and activityConfig.explorationTabCondition)
		}
	}
	local groupByType = {
		[FishingCapturePetalSourceModel.GroupType.Weekly] = groups[1],
		[FishingCapturePetalSourceModel.GroupType.Exploration] = groups[2]
	}
	local sourceEventId = self.info.eventId

	if self.info.returnPhase then
		if not self.fishingData or not activityConfig then
			return groups
		end

		sourceEventId = ActivityUtils.getActivityIdByTypeAndPhase(ActivityConst.EventType.FishingCapture, self.info.returnPhase)
	end

	local channelConfigs = sourceEventId and FishingCapturePetalSourceData[sourceEventId] or {}
	local rewardStatistics = self.fishingData.rewardStatistics or {}
	local now = Time.secondCache

	for _, channelConfigList in pairs(channelConfigs) do
		for configIndex, channelConfig in ipairs(channelConfigList) do
			if not self.info.returnPhase or channelConfig.isban ~= 1 then
				local groupType = channelConfig.tab
				local current = FishingCapturePetalSourceModel.clampChannelCurrent(rewardStatistics[channelConfig.logtype], channelConfig.logassign)
				local startTime = Utils.getConfigTimeOfArea(channelConfig, "tabStartDayTime")
				local endTime = Utils.getConfigTimeOfArea(channelConfig, "tabEndDayTime")
				local conditionMet = FishingCapturePetalSourceModel.checkShowCondition(channelConfig.showCondition)
				local state = FishingCapturePetalSourceModel.resolveChannelState(conditionMet, now, startTime, endTime, current, channelConfig.logassign)
				local countdownType, countdownTarget = FishingCapturePetalSourceModel.resolveChannelCountdown(now, startTime, endTime)
				local group = groupByType[groupType]

				group.channels[#group.channels + 1] = {
					id = channelConfig.logtype,
					groupType = groupType,
					nameId = channelConfig.name,
					icon = channelConfig.icon,
					generalItemId = channelConfig.showgeneral == 1 and FishingCaptureConfigData.FC_NEW_COIN or nil,
					current = current,
					target = channelConfig.logassign,
					state = state,
					sort = channelConfig.sort or channelConfig.logtype or configIndex,
					sourceId = channelConfig.configsource,
					conditionMet = conditionMet,
					conditionText = channelConfig.conditionText,
					logText = channelConfig.logtext,
					countdownType = countdownType,
					countdownTarget = countdownTarget,
					newRedDot = not self.info.returnPhase and groupType == self.GroupType.Weekly and tonumber(channelConfig.logtype) == 10 and state == self.ChannelState.Normal and ClientActivityUtils._getFishingCaptureNewState(self.info.eventId, ClientActivityUtils.FishingCaptureRedDotName.WeeklyItem, channelConfig.logtype) or false
				}
			end
		end
	end

	for _, group in ipairs(groups) do
		table.sort(group.channels, FishingCapturePetalSourceModel._sortChannel)
	end

	return groups
end

function FishingCapturePetalSourceModel.getActivityConfig(eventId, returnPhase)
	if returnPhase then
		return ClientActivityUtils.getFishingCaptureReturnConfig(returnPhase)
	end

	local event = eventId and GameEventData[eventId]

	return event and FishingCaptureActivityData[event.phase]
end

function FishingCapturePetalSourceModel.buildItemInfo(eventId, returnPhase, progress)
	local activityData = FishingCapturePetalSourceModel.getActivityConfig(eventId, returnPhase)
	local petalItemId = activityData and activityData.petalItemId
	local itemData = petalItemId and ItemData and ItemData[petalItemId] or {}
	local count

	if returnPhase then
		count = progress and progress.totalIrisNum or "--"
	else
		count = ClientActivityUtils.getFishingCapturePetalTotalCnt()
	end

	return {
		id = petalItemId,
		nameId = itemData.itemName,
		descId = itemData.itemDes or itemData.funcRep,
		icon = itemData.icon,
		count = count
	}
end

function FishingCapturePetalSourceModel:refreshData()
	local eventId = self.info.eventId
	local returnPhase = self.info.returnPhase

	if returnPhase then
		self.fishingData = pg.me:getFishingCaptureReturnProgress(eventId, returnPhase)
		self.displayStage, self.stageTwoStartTime = self.Stage.IrisCompanion
	else
		self.fishingData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.FishingCapture) or {}
		self.displayStage, self.stageTwoStartTime = ClientActivityUtils.getFishingCaptureDisplayStage(eventId)
	end

	self.groups = self:buildGroups()
	self.itemInfo = FishingCapturePetalSourceModel.buildItemInfo(eventId, returnPhase, self.fishingData)
end

function FishingCapturePetalSourceModel:setInfo(info)
	self.info = {}

	if info and info.eventId then
		self.info.eventId = info.eventId
		self.info.returnPhase = info.returnPhase
	end

	self:refreshData()
end

function FishingCapturePetalSourceModel:getVisibleGroups()
	local visibleGroups = {}

	for _, group in ipairs(self.groups) do
		if #group.channels > 0 then
			visibleGroups[#visibleGroups + 1] = group
		end
	end

	return visibleGroups
end

function FishingCapturePetalSourceModel:getItemInfo()
	return self.itemInfo
end

function FishingCapturePetalSourceModel:getInfo()
	return self.info
end

function FishingCapturePetalSourceModel:getGroups()
	return self.groups
end

function FishingCapturePetalSourceModel:getGroup(groupType)
	for _, group in ipairs(self.groups) do
		if group.groupType == groupType then
			return group
		end
	end

	return nil
end

return FishingCapturePetalSourceModel
