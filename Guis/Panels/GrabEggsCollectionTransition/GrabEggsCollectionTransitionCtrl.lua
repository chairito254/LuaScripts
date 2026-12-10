-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsCollectionTransition\\GrabEggsCollectionTransitionCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local Time = require("Core.Common.Time")
local logger = require("Core.Log.LoggerManager").getLogger("GrabEggsCollectionTransitionCtrl")
local GrabEggsCollectionTransitionCtrl = Class.LightClass("GrabEggsCollectionTransitionCtrl", UICtrl)
local MIN_DISPLAY_TIME = 1

function GrabEggsCollectionTransitionCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local request = {}

	self.transitionRequest = request
	self.transitionFinishing = false

	self:startTimer(function()
		if self.transitionRequest == request then
			logger:error("Collection transition timed out")
			self:closeImmediately()
		end
	end, 15)
	self.view.blackUContainer:LoadDefaultUrlManually(function(widget)
		if self.transitionRequest ~= request or self:checkUIClosing() then
			return
		end

		if IsNil(widget) then
			logger:error("Collection transition loading widget failed")
			self:closeImmediately()

			return
		end

		self.transitionWidget = widget

		self.view.blackUContainer.gameObject:SetActiveEx(true)
		widget.gameObject:SetActiveEx(true)

		self.transitionShownAt = Time.getTickSecond()

		ClientCashShopUtils.playLotteryLoadingAnimation(widget, true, function()
			if self.transitionRequest == request and not self:checkUIClosing() then
				info.onCovered(self)
			end
		end)
	end)
end

function GrabEggsCollectionTransitionCtrl:finish()
	if self.transitionFinishing or not self.transitionRequest or self:checkUIClosing() then
		return
	end

	self.transitionFinishing = true

	local request = self.transitionRequest
	local remaining = math.max(0, MIN_DISPLAY_TIME - (Time.getTickSecond() - self.transitionShownAt))

	self:startTimer(function()
		if self.transitionRequest ~= request or self:checkUIClosing() then
			return
		end

		ClientCashShopUtils.playLotteryLoadingAnimation(self.transitionWidget, false, function()
			if self.transitionRequest == request then
				self:closeImmediately()
			end
		end)
	end, remaining)
end

function GrabEggsCollectionTransitionCtrl:onDestroy()
	self.transitionRequest = nil
	self.transitionWidget = nil

	UICtrl.onDestroy(self)
end

return GrabEggsCollectionTransitionCtrl
