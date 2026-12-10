-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventStarWishCollection\\EventStarWishCollectionCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ActivityConst = require("Common.Const.ActivityConst")
local MessageName = require("Const.MessageName")
local StarWishRewardList = require("Guis.Panels.EventStarWishCollection.StarWishRewardList")
local EventStarWishCollectionCtrl = Class.LightClass("EventStarWishCollectionCtrl", UICtrl)

EventStarWishCollectionCtrl.messages = {
	[MessageName.EVENT_STAR_WISH_CHANGED] = {
		"refreshPage",
		true
	},
	[MessageName.EVENT_CUR_PAGE_REFRESH] = {
		"refreshPage",
		true
	},
	[MessageName.EVENT_REFRESH_TAB_LIST] = {
		"refreshPage",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"refreshPage",
		true
	},
	[MessageName.EVENT_TASK_STATE_CHANGE] = {
		"onTaskStageChanged",
		true
	}
}

function EventStarWishCollectionCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:dismiss()
	end

	self.rewardList = StarWishRewardList.new(self.view.listRewardUList, self.model, ActivityConst.ActivityTaskSubType.CompendProgress)
end

function EventStarWishCollectionCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.eventId = info and info.eventId
	self.rewardList.eventId = self.eventId

	self:refreshPage()
end

function EventStarWishCollectionCtrl:refreshPage()
	if self:checkUIClosing() then
		return
	end

	if not self.model:isOpen(self.eventId) then
		self:close()

		return
	end

	local badges, count = self.model:getCollection(self.eventId)
	local rewards = self.model:getRewardList(self.eventId, ActivityConst.ActivityTaskSubType.CompendProgress)

	self.view:showCollection(badges, count, rewards)
end

function EventStarWishCollectionCtrl:onTaskStageChanged(info)
	self.rewardList:onTaskResult(info)
	self:refreshPage()
end

return EventStarWishCollectionCtrl
