-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotoLogo\\PhotoLogoCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("PhotoLogoCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientConst = require("Const.ClientConst")
local Utils = require("Common.Utils.Utils")
local PhotoLogoCtrl = Class.LightClass("PhotoLogoCtrl", UICtrl)

PhotoLogoCtrl.messages = {}

function PhotoLogoCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function PhotoLogoCtrl:showLogo(onReady, isPortraitMode)
	self.view.widget:TryChangePage("SceneState", isPortraitMode and 1 or 0)

	if isPortraitMode then
		Utils.updatePhotoPortraitArea(self.view.portraitAreaRectTransform)
	end

	self.view.zhUWidget:SetActiveQuickly(true)

	local logoUImage = self.view.zhLogoUImage

	if onReady then
		logoUImage:SetUrlWithCallback(logoUImage.defaultImageUrl, function()
			onReady(true)
		end, function()
			onReady(false)
		end)
	end
end

function PhotoLogoCtrl:hideLogo()
	self.view.zhUWidget:SetActiveQuickly(false)
	self.view.enUWidget:SetActiveQuickly(false)
	self.view.widget:TryChangePage("SceneState", 0)
end

function PhotoLogoCtrl:addListener()
	return
end

function PhotoLogoCtrl:onDestroy()
	UICtrl.onDestroy(self)
end

function PhotoLogoCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self.view.zhUWidget:SetActive(true)
	self.view.enUWidget:SetActive(true)
	self:hideLogo()

	local portraitLogo = self.view.portraitLogoUImage

	portraitLogo:SetUrlWithCallback(portraitLogo.defaultImageUrl, nil)
end

function PhotoLogoCtrl:onShow()
	return
end

function PhotoLogoCtrl:onHide()
	return
end

return PhotoLogoCtrl
