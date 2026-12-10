-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\InfoPlayerShareDetail\\InfoPlayerShareDetailCtrl.lua

local Time = require("Core.Common.Time")
local Class = require("Core.Framework.Class")
local ClientTextUtils = require("Utils.ClientTextUtils")
local SocialMediaShareListComponent = require("Guis.Helper.SocialMediaShareListComponent")
local UICtrl = require("Guis.UICtrl")
local PhotoDownloadTemplateCtrl = require("Guis.Panels.PhotoDownloadTemplate.PhotoDownloadTemplateCtrl")
local InfoPlayerShareDetailCtrl = Class.LightClass("InfoPlayerShareDetailCtrl", UICtrl)

function InfoPlayerShareDetailCtrl:addListener()
	UICtrl.addListener(self)

	function self.view.btnCloseUButton.luaClick()
		self:close()
	end

	function self.view.btnDownloadUButton.luaClick()
		self:saveScreenshot()
	end

	local function requestImagePath(callback)
		callback(self:getScreenshotImagePath(), self.screenshotSprite)
	end

	self.shareListComponent = SocialMediaShareListComponent.new(self, self.view.listBtnUList, requestImagePath)
end

function InfoPlayerShareDetailCtrl:saveScreenshot()
	local hasScreenshot = NotNil(self.screenshotSprite)
	local hasCapturedImage = pg.global.mobileCameraMgr:HasCapturedImage()

	if not hasScreenshot or not hasCapturedImage then
		return
	end

	local function onScreenshotSaved(path)
		local message = string.format(pg.getGameString("AVATAR_SAVE"), path)

		pg.global.showBubbleMessageRaw(message, 3)
	end

	local function onImageChecked(canSave)
		if canSave ~= true then
			return
		end

		pg.global.mobileCameraMgr:SaveImageToAlbum(nil, onScreenshotSaved)
	end

	self.shareListComponent:checkImage(self.screenshotSprite, onImageChecked)
end

function InfoPlayerShareDetailCtrl:getScreenshotImagePath()
	if string.isNilOrEmpty(self.screenshotImagePath) then
		if not NotNil(self.screenshotSprite) then
			return ""
		end

		self.screenshotImagePath = pg.global.mobileCameraMgr:SaveCapturedImageToCache(self.screenshotShareKey)
	end

	return self.screenshotImagePath
end

function InfoPlayerShareDetailCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local screenshotSprite = info and info.sprite

	if NotNil(self.screenshotSprite) and self.screenshotSprite ~= screenshotSprite then
		self.view.photoUImage.sprite = nil

		pg.global.mobileCameraMgr:DestroySpriteTexture(self.screenshotSprite)
	end

	self.screenshotShareKey = string.format("%.0f_%d", Time.getMillisecond(), Time.frameCount)
	self.screenshotSprite = screenshotSprite
	self.screenshotImagePath = nil
	self.view.photoUImage.sprite = self.screenshotSprite

	self:refreshScreenshotView()
	self.shareListComponent:refresh()
	ClientTextUtils.setText(self.view.textUidUBaseText, string.format(pg.getGameString("PHOTO_UID"), pg.me.uid))
	ClientTextUtils.setText(self.view.textCreatorUBaseText, pg.me.playerName)
end

function InfoPlayerShareDetailCtrl:refreshScreenshotView()
	if not NotNil(self.screenshotSprite) then
		return
	end

	PhotoDownloadTemplateCtrl.updateAdaptation(self)
end

function InfoPlayerShareDetailCtrl:onDestroy()
	if self.view and self.view.photoUImage then
		self.view.photoUImage.sprite = nil
	end

	if NotNil(self.screenshotSprite) then
		pg.global.mobileCameraMgr:DestroySpriteTexture(self.screenshotSprite)
	end

	self.screenshotShareKey = nil
	self.screenshotSprite = nil
	self.screenshotImagePath = nil

	UICtrl.onDestroy(self)
end

return InfoPlayerShareDetailCtrl
