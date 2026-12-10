-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceWardrobeScrollComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local AppearanceWardrobeScrollComponent = Class.LightClass("AppearanceWardrobeScrollComponent", UIComponent)
local TimerManager = require("Core.Timer.TimerManager")

function AppearanceWardrobeScrollComponent:onCtor()
	self._visible = true
	self.generation = 0
	self.disposed = false
end

function AppearanceWardrobeScrollComponent:clear()
	self.generation = self.generation + 1

	if self.frameId then
		TimerManager.delFrameCb(self.frameId)
	end

	self.frameId = nil
	self.list = nil
	self.wardrobe = nil
end

function AppearanceWardrobeScrollComponent:onHide()
	self:clear()
end

function AppearanceWardrobeScrollComponent:onDestroy()
	self.disposed = true

	self:clear()
end

function AppearanceWardrobeScrollComponent:fitNow(list, wardrobe)
	if not NotNil(list) or not NotNil(wardrobe) or not list.gameObject.activeInHierarchy then
		return
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(self.view:getWardrobeRefs().nativeScroll)
end

function AppearanceWardrobeScrollComponent:fit(list, wardrobe)
	if self.disposed or not NotNil(list) or not NotNil(wardrobe) then
		return
	end

	self.list, self.wardrobe = list, wardrobe

	self:fitNow(list, wardrobe)

	if self.frameId then
		return
	end

	local generation = self.generation

	self.frameId = TimerManager.addNextFrameCb(function()
		if self.disposed or generation ~= self.generation then
			return
		end

		self.frameId = nil

		self:fitNow(self.list, self.wardrobe)
	end)
end

return AppearanceWardrobeScrollComponent
