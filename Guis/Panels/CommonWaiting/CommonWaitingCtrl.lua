-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CommonWaiting\\CommonWaitingCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local CommonWaitingCtrl = Class.LightClass("CommonWaitingCtrl", UICtrl)

function CommonWaitingCtrl:onOpen(info)
	self._waitingReady = false

	UICtrl.onOpen(self, info)

	local widget = self.view.widget

	if not IsNil(widget) then
		if self._waitingContentOpacity == nil then
			self._waitingContentOpacity = widget.renderOpacity
		end

		widget.renderOpacity = 0
	end

	local progress = self.view.progressUProgress

	if not IsNil(progress) then
		local totalCount = info and info.totalCount
		local visible = totalCount ~= nil and totalCount > 0

		if visible then
			progress.normalizedValue = 0
		end

		progress:SetActive(visible)
	end

	if IsNil(self.view.textLoadingUBaseText) then
		return
	end

	ClientTextUtils.setText(self.view.textLoadingUBaseText, info and info.text or "")
end

function CommonWaitingCtrl:showWaitingContent()
	local opacity = self._waitingContentOpacity

	self._waitingContentOpacity = nil

	if opacity ~= nil and self.view and not IsNil(self.view.widget) then
		self.view.widget.renderOpacity = opacity
	end
end

function CommonWaitingCtrl:setProgress(processedCount, totalCount)
	local progress = self.view.progressUProgress

	if not IsNil(progress) then
		progress.normalizedValue = processedCount / totalCount
	end
end

function CommonWaitingCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	if IsNil(self.view.textLoadingUBaseText) then
		return
	end

	pg.global.ui:refreshModelWidget()

	self._waitingReady = true
end

function CommonWaitingCtrl:isWaitingReady()
	return self._waitingReady == true and self:checkUIAssetReady() and self:checkUIVisible() == true and not IsNil(self.view.widget) and not self.view.widget.isClosing
end

function CommonWaitingCtrl:isWaitingOwner(token)
	return token ~= nil and self:checkUIOpen() and self._openInfo ~= nil and self._openInfo.waitingToken == token
end

function CommonWaitingCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function CommonWaitingCtrl:onDestroy()
	self._waitingReady = false

	if self.view then
		self.view:setViewVisible(false)
		self:showWaitingContent()
	end

	UICtrl.onDestroy(self)
	pg.global.ui:refreshModelWidget()
end

return CommonWaitingCtrl
