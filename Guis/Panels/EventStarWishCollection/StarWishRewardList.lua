-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventStarWishCollection\\StarWishRewardList.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local RedDotConst = require("Const.RedDotConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local StarWishRewardList = Class.LightClass("StarWishRewardList")

function StarWishRewardList:ctor(list, model, subType)
	self.model = model
	self.subType = subType
	self.pending = {}

	function list.luaRenderItem(button, index, data)
		self:renderItem(button, index, data)
	end

	function list.luaClick(button, data)
		if data.statePage == 2 then
			self:claimRewards(self.eventId)
		end
	end
end

function StarWishRewardList:renderItem(button, index, data)
	local reference = button:GetComponent("ObjectReference")
	local progress = reference:GetRefValue("progress")
	local progressNum = reference:GetRefValue("progressNum")
	local rewardItem = reference:GetRefValue("rewardItem")
	local first = index == 0

	button:TryChangePage("ProgressState", first and 1 or 0)
	button:TryChangePage("State", data.statePage)
	button:TryChangePage("ColorState", data.colorPage)
	progress:TryChangePage("ColorState", data.colorPage)

	progress.transform:Find("Bg"):GetComponent("URound").enabled = first
	progress.transform:Find("Fill/Pic"):GetComponent("URound").enabled = first
	progress.maxValue = data.maxValue
	progress.value = data.value

	ClientTextUtils.setText(progressNum, tostring(data.target))
	rewardItem:ClearRedDot()

	rewardItem.enabledTooltip = false
	rewardItem.luaClick = nil

	rewardItem:SetActiveFastest(data.reward ~= nil)

	if data.reward then
		data.reward.state = data.statePage
		data.reward.extraFunc = nil

		if data.statePage == 2 then
			local eventId = self.eventId

			function data.reward.extraFunc()
				self:claimRewards(eventId)
			end
		end

		LuaUIUtils.renderRewardItem(rewardItem, data.reward)
		pg.global.setRedDot(data.redDotPath, rewardItem, data.statePage == 2, RedDotConst.RedDotStyle.REWARD)
	end
end

function StarWishRewardList:claimRewards(eventId)
	if not pg.me or eventId ~= self.eventId or not self.model:isOpen(eventId) then
		return
	end

	for _, task in ipairs(self.model:getRewardTasks(eventId, self.subType)) do
		local taskId = task.taskId
		local canClaim = ActivityUtils.getActTaskState(pg.me, taskId) == ActivityConst.TaskState.Finihed_CanRecv

		if canClaim and (self.pending[taskId] or 0) <= Time.secondCache then
			self.pending[taskId] = Time.secondCache + 15

			if not pg.me:reqActReceiveTaskReward(taskId, eventId) then
				self.pending[taskId] = nil
			end
		end
	end
end

function StarWishRewardList:onTaskResult(info)
	if info and info.isTaskRewardResult and info.taskId and not info.success then
		self.pending[info.taskId] = nil
	end
end

return StarWishRewardList
