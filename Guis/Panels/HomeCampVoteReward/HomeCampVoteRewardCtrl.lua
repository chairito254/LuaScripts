-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeCampVoteReward\\HomeCampVoteRewardCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeCampVoteRewardCtrl = Class.LightClass("HomeCampVoteRewardCtrl", UICtrl)

HomeCampVoteRewardCtrl.messages = {
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"focusDefaultReward",
		true
	}
}

function HomeCampVoteRewardCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:close()
	end

	function self.view.closeIconUButton.luaClick()
		self:close()
	end

	function self.view.rewardList.luaRenderItem(button, index, data)
		self:renderReward(button, data)
	end

	function self.view.rewardList.luaFinishLayout()
		self:focusDefaultReward()
	end
end

function HomeCampVoteRewardCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.voteModel = info.model

	self:refreshUI()
end

function HomeCampVoteRewardCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	self.focusFirstReward = true

	self:focusDefaultReward()
end

function HomeCampVoteRewardCtrl:focusDefaultReward()
	if not self.focusFirstReward or not self:checkUIVisible() or not pg.game.input:isUsingGamepad() then
		return
	end

	if self.adapter:getTopFirstPanel() ~= self.uid then
		return
	end

	local found, button = self.view.rewardList:TryGetChildAt(0)

	if found then
		self.focusFirstReward = false

		self.view.rewardList:SetNavGroupDefaultItem(button)
		pg.global.navMgr:FocusItem(button)
	end
end

function HomeCampVoteRewardCtrl:refreshUI()
	ClientTextUtils.setText(self.view.titleText, pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_REWARD_TITLE"))

	local rows = {}

	for _, reward in ipairs(self.voteModel:getRewards()) do
		for _, item in ipairs(LuaUIUtils.getRewardItemByDropId(reward.rewardId, reward.claimed, false)) do
			rows[#rows + 1] = {
				tIndex = 1,
				reward = reward,
				item = item
			}
		end
	end

	self.view.rewardList:SetList(rows)
end

function HomeCampVoteRewardCtrl:renderReward(button, data)
	local refs = button:GetComponent("ObjectReference")
	local pointItem = refs:GetRefValue("pointItem")

	pointItem:SetActive(true)

	pointItem.enabledTooltip = false
	pointItem:GetComponent("ObjectReference"):GetRefValue("itemIconUImage").url = "$UI_Img_Home_Season_Christmas_Vote_Ticket.png"

	ClientTextUtils.setText(refs:GetRefValue("progressText"), pg.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_VOTE_REWARD_PROGRESS"), self.voteModel:getPersonalVotes(), data.reward.needVotes))

	local rewardButton = refs:GetRefValue("rewardItem"):GetComponent("UButton")

	LuaUIUtils.renderRewards(rewardButton, 0, data.item, true)

	rewardButton.enabledTooltip = false

	rewardButton:ClearRedDot()
end

return HomeCampVoteRewardCtrl
