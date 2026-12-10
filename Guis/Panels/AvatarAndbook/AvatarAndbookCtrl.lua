-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarAndbook\\AvatarAndbookCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local MessageName = require("Const.MessageName")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarAndbookCtrl = Class.LightClass("AvatarAndbookCtrl", UICtrl)

AvatarAndbookCtrl.messages = {
	[MessageName.ON_AVATAR_FASHION_SCORE_CHANGED] = {
		"refreshView",
		true
	},
	[MessageName.ON_AVATAR_FASHION_COLLECTION_CHANGED] = {
		"refreshRewards",
		true
	}
}

function AvatarAndbookCtrl:addListener()
	function self.view.closeUButton.luaClick()
		self:dismiss()
	end

	function self.view.scheduleUList.luaRenderItem(button, index, data)
		local rewardButton = self.view:renderLevelItem(button, data)

		rewardButton.luaClick = nil

		if data.hasReward then
			function rewardButton.luaClick(isFromNavigation)
				local tipOwner = isFromNavigation and button or rewardButton

				self:onClickReward(data.level, tipOwner, data.reward, isFromNavigation)
			end
		end

		button.luaClick = rewardButton.luaClick

		if index == self._defaultFocusIndex then
			self:startFrameTimer(function()
				self:refreshGamepadDefaultFocus()
			end, 2)
		end
	end
end

function AvatarAndbookCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local data = self:refreshView(true)

	if #data.levels > 0 then
		self:startFrameTimer(function()
			if self.view and self:checkUIVisible() then
				self.view:locateLevel(data.initialIndex)
			end
		end, 1)
	end
end

function AvatarAndbookCtrl:refreshGamepadDefaultFocus()
	local index = self._defaultFocusIndex

	if index == nil or not self.view or not self:checkUIVisible() then
		return
	end

	local list = self.view.scheduleUList
	local exists, button = list:TryGetChildAt(index)

	if not exists or IsNil(button) then
		return
	end

	list:SetNavGroupDefaultItem(button)

	list.navGroupForceNonInteractable = false

	if pg.game.input:isUsingGamepad() then
		local mgr = pg.global.navMgr

		if not mgr then
			return
		end

		list:SetNavGroupBlockNavItemDrivenScroll(true)

		local focused = mgr:FocusItem(button)

		list:SetNavGroupBlockNavItemDrivenScroll(false)

		if not focused then
			return
		end

		self:refreshConsoleBarState()
	end

	self._defaultFocusIndex = nil
end

function AvatarAndbookCtrl:onShow()
	UICtrl.onShow(self)
	self:addNavFocusListener(function()
		self:refreshConsoleBarState()
	end, "AvatarAndbookCtrl")
	self:refreshConsoleBarState()
end

function AvatarAndbookCtrl:onHide()
	self._defaultFocusIndex = nil
	self.view.scheduleUList.navGroupForceNonInteractable = false

	self:removeAllNavListeners()
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Avatar_Andbook_Item_Tips", false)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Avatar_Andbook_Item_Get", false)
	UICtrl.onHide(self)
end

function AvatarAndbookCtrl:refreshConsoleBarState()
	local showTips = false
	local canReceive = false
	local mgr = pg.global.navMgr
	local focusedItem = mgr and mgr.CurrentFocusedUContent

	if self.view and NotNil(focusedItem) then
		local list = self.view.scheduleUList

		for index = 0, list.itemCount - 1 do
			local exists, button = list:TryGetChildAt(index)

			if exists and NotNil(button) then
				local objectReference = button:GetComponent("ObjectReference")
				local rewardButton = objectReference:GetRefValue("propItemUButton")

				if focusedItem == button or focusedItem == rewardButton then
					local data = button.dataFromUList

					if data and data.hasReward then
						canReceive = self.model:canReceiveLevel(data.level)
						showTips = not canReceive
					end

					break
				end
			end
		end
	end

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Avatar_Andbook_Item_Tips", showTips)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("Avatar_Andbook_Item_Get", canReceive)
end

function AvatarAndbookCtrl:refreshView(needDefaultFocus)
	local data = self.model:getViewData()

	if needDefaultFocus == true then
		self._defaultFocusIndex = #data.levels > 0 and data.initialIndex or nil
		self.view.scheduleUList.navGroupForceNonInteractable = self._defaultFocusIndex ~= nil
	end

	self.view:refreshView(data)
	self:refreshConsoleBarState()

	return data
end

function AvatarAndbookCtrl:refreshRewards()
	local data = self.model:getViewData()

	self.view:refreshRewards(data.levels)
	self:refreshConsoleBarState()
end

function AvatarAndbookCtrl:onClickReward(level, rewardButton, reward, isFromNavigation)
	if self.model:canReceiveLevel(level) then
		pg.me:reqActivateFashionCollectionLevels()
	elseif reward then
		LuaUIUtils.onRewardItemClick(rewardButton, reward.tipData, nil, isFromNavigation)
	end
end

return AvatarAndbookCtrl
