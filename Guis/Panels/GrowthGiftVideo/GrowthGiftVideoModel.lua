-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrowthGiftVideo\\GrowthGiftVideoModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local ClientConst = require("Const.ClientConst")
local GameEventData = require("Data.game_event_data")
local EventGrowthGiftData = require("Data.event_growth_gitf_data")
local GrowthGiftVideoModel = Class.LightClass("GrowthGiftVideoModel", UIModel)

function GrowthGiftVideoModel:setContext(info)
	self.eventId = info.eventId
	self.videos = info.videos
	self.selectedVideoId = info.videoId
	self.config = EventGrowthGiftData[GameEventData[self.eventId].phase]
end

function GrowthGiftVideoModel:getVideoState(videoId)
	local activity = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.GrowthGift)

	if not activity or activity.activityBase.activityId ~= self.eventId then
		return ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED
	end

	local videoStates = activity.growthGiftVideoState

	return videoStates and videoStates[videoId] or ClientConst.GROWTH_GIFT_VIDEO_STATE.NOT_WATCHED
end

function GrowthGiftVideoModel:getWatchTime(videoId)
	return self.config.viewTime and self.config.viewTime[videoId]
end

function GrowthGiftVideoModel:getRewardId(videoId)
	return self.config.viewReward and self.config.viewReward[videoId]
end

return GrowthGiftVideoModel
