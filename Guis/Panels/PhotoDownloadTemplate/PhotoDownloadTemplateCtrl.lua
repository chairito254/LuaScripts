-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotoDownloadTemplate\\PhotoDownloadTemplateCtrl.lua

local Time = require("Core.Common.Time")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local NoticeDef = require("Common.NoticeDef")
local PhotoDownloadTemplateCtrl = Class.LightClass("PhotoDownloadTemplateCtrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientSettingUtils = require("Utils.ClientSettingUtils")
local Utils = require("Common.Utils.Utils")
local UIConst = require("Const.UIConst")
local MessageName = require("Const.MessageName")
local SocialMediaShareListComponent = require("Guis.Helper.SocialMediaShareListComponent")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local AppearanceVariableData = require("Data.appearance_variable_data")
local GlobalData = require("Core.Client.GlobalData")
local ClientConst = require("Const.ClientConst")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local STUDIO_DEFAULT_COVER_URL = AppearanceVariableData.STUDIO_DEFAULT_IMAGE

PhotoDownloadTemplateCtrl.messages = {
	[MessageName.SCREEN_RESOLUTION_UPDATE] = {
		"onScreenResolutionUpdate",
		true
	}
}

function PhotoDownloadTemplateCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.templateInfo = info.templateInfo
	self.avatarShareInfo = info.avatarShareInfo
	self.isPhotographyStudioShare = info.isPhotographyStudioShare or false
	self.codeStr = nil
	self.presetImgKey = nil
end

function PhotoDownloadTemplateCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:close()
	end

	function self.view.btnCopyUButton.luaClick()
		UIUtils.ClipboardWriter(self.codeStr)
		pg.global.showBubbleMessageRaw(pg.getGameString(self.avatarShareInfo and "AVATAR_COPY" or "PHOTO_COPY_SUCCESS"))
	end

	local copy1ObjectReference = self.view.btnCopy1UButton:GetComponent("ObjectReference")
	local copy1NameUText = copy1ObjectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(copy1NameUText, pg.getGameString("PHOTO_STUDIO_COPY_CODE"))

	function self.view.btnCopy1UButton.luaClick()
		UIUtils.ClipboardWriter(self.codeStr)
		pg.global.showBubbleMessageRaw(pg.getGameString("PHOTO_STUDIO_COPY_SUCCESS"))
	end

	function self.view.btnSaveUButton.luaClick()
		self:captureScreen()
	end

	local function requestImagePath(callback)
		self:getTemplateImagePath(callback)
	end

	self.shareListComponent = SocialMediaShareListComponent.new(self, self.view.listBtnUList, requestImagePath)
end

function PhotoDownloadTemplateCtrl:captureScreen()
	local imageSaved

	imageSaved = (not ClientSettingUtils.isCloudGame() or false) and pg.global.mobileCameraMgr:IsPresetImageExist(tostring(self.codeStr))

	if imageSaved then
		pg.global.showBubbleMessageRaw(pg.getGameString("SAVED_LOCAL"))

		return
	end

	local function onImageSaved(path)
		if ClientSettingUtils.isCloudGame() then
			if string.isNilOrEmpty(path) then
				pg.global.showBubbleMessage(NoticeDef.SAVE_PHOTOGRAPH_FAILED_DISC_FULL)

				return
			end

			pg.global.showBubbleMessageRaw(ClientSettingUtils.getPhotoSyncingToPhoneText(), 3)
		else
			local msg = string.format(pg.getGameString("AVATAR_SAVE"), path)

			pg.global.showBubbleMessageRaw(msg, 3)
		end
	end

	local function onTemplateCaptured(success)
		if not success then
			return
		end

		pg.global.mobileCameraMgr:SaveImageToAlbum(nil, onImageSaved)
	end

	self:captureTemplate(onTemplateCaptured)
end

function PhotoDownloadTemplateCtrl:captureTemplate(callback)
	if self.restoreTemplateCapture or self.avatarShareInfo and not NotNil(self.avatarScreenShot) then
		callback(false)

		return
	end

	self:updateAdaptation()

	local captureView = self.view
	local bgCaptureScreenUWidget = captureView.bgCaptureScreenUWidget
	local frame = captureView.photoBgRectTransform
	local rect = frame.rect
	local bottomLeft = UIUtils.WorldToScreenPoint(frame:TransformPoint(rect.xMin, rect.yMin, 0))
	local topRight = UIUtils.WorldToScreenPoint(frame:TransformPoint(rect.xMax, rect.yMax, 0))
	local left = math.ceil(bottomLeft.x)
	local bottom = math.ceil(bottomLeft.y)
	local right = math.floor(topRight.x)
	local top = math.floor(topRight.y)
	local position = Vector2(left, bottom)
	local width = right - left
	local height = top - bottom
	local photoMaskUMask = captureView.photoMaskUMask
	local maskSprite = photoMaskUMask.maskSprite

	local function restoreCapture()
		if self.restoreTemplateCapture ~= restoreCapture then
			return
		end

		self.restoreTemplateCapture = nil
		photoMaskUMask.maskSprite = maskSprite
		bgCaptureScreenUWidget.renderOpacity = 0

		pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO)
	end

	self.restoreTemplateCapture = restoreCapture
	photoMaskUMask.maskSprite = nil
	bgCaptureScreenUWidget.renderOpacity = 1

	local captureWhiteList = {
		[UIConst.UI_ID_PHOTO_DOWNLOAD_TEMPLATE] = true
	}

	pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO, captureWhiteList, 5)

	local function onPhotoCaptured(sprite)
		restoreCapture()

		if self.view ~= captureView then
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		if not NotNil(sprite) then
			callback(false)

			return
		end

		if NotNil(self.capturedTemplateSprite) and self.capturedTemplateSprite ~= sprite then
			pg.global.mobileCameraMgr:DestroySpriteTexture(self.capturedTemplateSprite)
		end

		self.capturedTemplateSprite = sprite

		callback(true)
	end

	pg.global.mobileCameraMgr:CaptureScreenDelaySave(onPhotoCaptured, position, Vector2(width, height), 1, false)
end

function PhotoDownloadTemplateCtrl:getTemplateImagePath(callback)
	if not string.isNilOrEmpty(self.templateImagePath) then
		callback(self.templateImagePath)

		return
	end

	local function onTemplateCaptured(success)
		if not success then
			callback("")

			return
		end

		self.templateImagePath = pg.global.mobileCameraMgr:SaveCapturedImageToCache(self.templateShareKey)

		callback(self.templateImagePath)
	end

	self:captureTemplate(onTemplateCaptured)
end

function PhotoDownloadTemplateCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if self.restorePreviewCapture then
		self.restorePreviewCapture()
	end

	if self.avatarShareInfo ~= info.avatarShareInfo then
		self:clearAvatarShareImages()
	end

	self.templateInfo = info.templateInfo
	self.avatarShareInfo = info.avatarShareInfo
	self.isPhotographyStudioShare = info.isPhotographyStudioShare or false
	self.view.widget.renderOpacity = self.avatarShareInfo and not NotNil(self.avatarScreenShot) and 0 or 1
	self.templateShareKey = string.format("%.0f_%d", Time.getMillisecond(), Time.frameCount)
	self.templateImagePath = nil

	self:refreshUI()
	self.shareListComponent:refresh()
end

function PhotoDownloadTemplateCtrl:refreshUI()
	local photoModel = pg.global.ui.photo and pg.global.ui.photo.model

	if self.presetImgKey and photoModel then
		photoModel:releasePresetImg(self.presetImgKey)

		self.presetImgKey = nil
	end

	self.view.photoUImage.url = nil
	self.view.photoUImage.sprite = nil

	pg.global.navMgr:SetConsoleBarState("StudioMode", self.isPhotographyStudioShare)
	pg.global.navMgr:SetConsoleBarState("PhotoMode", not self.isPhotographyStudioShare and not self.avatarShareInfo)
	self.view.widget:TryChangePage("CopyBtn", self.isPhotographyStudioShare and 1 or 0)

	if self.avatarShareInfo then
		self:refreshAvatarShareUI()

		return
	end

	self.view.textPosUBaseText:SetActive(not self.isPhotographyStudioShare)

	local preset = self.templateInfo.preset

	if not self.isPhotographyStudioShare then
		local pos = preset.playerPos
		local sceneId = preset.sceneId
		local pointName = self.model:getPointNameByPos(sceneId, {
			pos.x,
			pos.y,
			pos.z
		})
		local posTxt = string.format("%s(%s,%s)", pointName, self.model:formatNumber(pos.x), self.model:formatNumber(pos.z))

		ClientTextUtils.setText(self.view.textPosUBaseText, posTxt)
	end

	if self.isPhotographyStudioShare then
		self.codeStr = PhotographyStudioUtils.getPhotographyStudioShareCode(self.templateInfo.id)

		self.view.textPhotoCodeUBaseText:SetActive(true)
		self.view.qRImgBgUWidget:SetActive(true)
		self.view.textUidUBaseText:SetActive(true)
		self.view.btnSaveUButton:SetActive(true)
		ClientTextUtils.setText(self.view.textPhotoCodeUBaseText, string.format(pg.getGameString("PHOTO_STUDIO_PRESET_CODE"), self.codeStr))
		ClientTextUtils.setText(self.view.textUidUBaseText, string.format(pg.getGameString("PHOTO_UID"), self.templateInfo.uid))

		local presetStr = Utils.encodeToStr(self.templateInfo.id) or ""

		pg.game.camera.photoCameraMode.cameraMode:SetQRCode(self.view.qRImgURawImage, presetStr)

		self.view.btnSaveUButton.interactable = not pg.global.mobileCameraMgr:IsPresetImageExist(tostring(self.codeStr))

		ClientTextUtils.setText(self.view.textNameUBaseText, self.templateInfo.title or "")
		self.view.textDescUBaseText:SetActive(false)
		ClientTextUtils.setText(self.view.textCreatorUBaseText, pg.me.playerName or "")
		self:refreshPhotographyStudioCover()

		return
	end

	local isOfficial, codeStr = Utils.parsePhotoPresetUniqueId(self.templateInfo.id)

	isOfficial = isOfficial and true or false
	self.codeStr = codeStr

	self.view.textPhotoCodeUBaseText:SetActive(not isOfficial)
	self.view.qRImgBgUWidget:SetActive(not isOfficial)
	self.view.textUidUBaseText:SetActive(not isOfficial)
	self.view.btnCopyUButton:SetActive(not isOfficial)
	self.view.btnSaveUButton:SetActive(not isOfficial)

	if not isOfficial then
		ClientTextUtils.setText(self.view.textPhotoCodeUBaseText, string.format(pg.getGameString("PHOTO_PRESET_CODE"), codeStr))
		ClientTextUtils.setText(self.view.textUidUBaseText, string.format(pg.getGameString("PHOTO_UID"), self.templateInfo.uid))

		local presetStr = Utils.encodeToStr(self.templateInfo.id) or ""

		pg.game.camera.photoCameraMode.cameraMode:SetQRCode(self.view.qRImgURawImage, presetStr)

		self.presetImgKey = self.templateInfo.imgKey

		photoModel:queryPresetImg(self.templateInfo.imgKey, function(sprite, id)
			if self:checkUIOpen() and id == self.templateInfo.id then
				self.view.photoUImage.sprite = sprite

				self:updateAdaptation()
			end
		end, self.templateInfo.id, photoModel.PRESET_IMG_CACHE_POLICY.TRANSIENT)

		self.view.btnSaveUButton.interactable = not pg.global.mobileCameraMgr:IsPresetImageExist(tostring(self.codeStr))
	else
		local templateInfo = self.templateInfo

		self.view.photoUImage:SetUrlWithCallback(preset.icon or templateInfo.picUrl, function()
			if self:checkUIOpen() and self.templateInfo == templateInfo then
				self:updateAdaptation()
			end
		end)
	end

	local title = isOfficial and pg.getLocalizationText(self.templateInfo.title) or self.templateInfo.title or ""
	local desc = isOfficial and pg.getLocalizationText(self.templateInfo.desc) or self.templateInfo.desc or ""
	local userName = isOfficial and pg.getLocalizationText(self.templateInfo.userName) or self.templateInfo.userName or ""

	ClientTextUtils.setText(self.view.textNameUBaseText, title)

	if string.isNilOrEmpty(desc) then
		self.view.textDescUBaseText:SetActive(false)
	else
		self.view.textDescUBaseText:SetActive(true)
		ClientTextUtils.setText(self.view.textDescUBaseText, desc)
	end

	ClientTextUtils.setText(self.view.textCreatorUBaseText, userName)
end

function PhotoDownloadTemplateCtrl:refreshAvatarShareUI()
	local avatarType = self.avatarShareInfo.avatarType
	local titleKey = "CREATE_PLAYER_FACE"

	if avatarType == AvatarUtils.AVATAR_TYPE.HAIR then
		titleKey = "CREATE_PLAYER_HAIR"
	elseif avatarType == AvatarUtils.AVATAR_TYPE.CLOTHES then
		titleKey = "APPEARANCE_CLOTHES"
	end

	local partName = pg.getGameString(titleKey)
	local playerName = pg.me and pg.me.playerName or GlobalData.PlayerName or ""

	self.codeStr = self.avatarShareInfo.id

	ClientTextUtils.setText(self.view.textNameUBaseText, partName)
	ClientTextUtils.setText(self.view.textCreatorUBaseText, playerName)
	ClientTextUtils.setText(self.view.textPhotoCodeUBaseText, self.codeStr)
	self.view.textPhotoCodeUBaseText:SetActive(true)
	self.view.textDescUBaseText:SetActive(false)
	self.view.textPosUBaseText:SetActive(false)
	self.view.textUidUBaseText:SetActive(pg.me ~= nil)

	if pg.me then
		ClientTextUtils.setText(self.view.textUidUBaseText, string.format(pg.getGameString("PHOTO_UID"), pg.me.uid))
	end

	self.view.qRImgBgUWidget:SetActive(true)
	self.view.btnCopyUButton:SetActive(true)
	self.view.btnSaveUButton:SetActive(not UNITY_PS5)

	self.view.btnSaveUButton.interactable = NotNil(self.avatarScreenShot)

	if NotNil(self.avatarQRCodeTexture) then
		CS.UnityEngine.Object.Destroy(self.avatarQRCodeTexture)
	end

	self.avatarQRCodeTexture = pg.global.qrCodeMgr:DrawQRCode(self.view.qRImgURawImage, self.codeStr)
	self.view.photoUImage.sprite = self.avatarScreenShot

	self:updateAdaptation()
end

function PhotoDownloadTemplateCtrl:capturePreview(onCaptured)
	local ownsLogo = not pg.global.ui:checkUIOpen(UIConst.UI_ID_PHOTO_LOGO)

	local function restoreCapture()
		if self.restorePreviewCapture ~= restoreCapture then
			return
		end

		self.restorePreviewCapture = nil

		pg.game.input:setEnabledViewCtrl(true, ClientConst.ViewControl.SHARE_SNAPSHOT)
		pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO)

		if ownsLogo then
			pg.global.ui:close(UIConst.UI_ID_PHOTO_LOGO)
		else
			pg.global.ui.photoLogo:hideLogo()
		end
	end

	self.restorePreviewCapture = restoreCapture

	local function onLogoReady()
		if self.restorePreviewCapture ~= restoreCapture then
			return
		end

		pg.global.ui.photoLogo:showLogo(function(success)
			if self.restorePreviewCapture ~= restoreCapture then
				return
			end

			if not success then
				restoreCapture()
				onCaptured(nil)

				return
			end

			pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO, {
				[UIConst.UI_ID_PHOTO_LOGO] = true
			}, 5)
			Utils.capturePhoto(function(sprite)
				restoreCapture()
				onCaptured(sprite)
			end)
		end)
	end

	if ownsLogo then
		pg.global.ui:open(UIConst.UI_ID_PHOTO_LOGO, nil, onLogoReady)
	else
		onLogoReady()
	end
end

function PhotoDownloadTemplateCtrl:setScreenShot(screenShot)
	if not self:checkUIOpen() or not NotNil(screenShot) then
		return false
	end

	self.view.photoUImage.sprite = nil

	if NotNil(self.avatarScreenShot) and self.avatarScreenShot ~= screenShot then
		pg.global.mobileCameraMgr:DestroySpriteTexture(self.avatarScreenShot)
	end

	self.avatarScreenShot = screenShot
	self.view.photoUImage.sprite = screenShot
	self.view.btnSaveUButton.interactable = true

	self:updateAdaptation()

	self.view.widget.renderOpacity = 1

	return true
end

function PhotoDownloadTemplateCtrl:refreshPhotographyStudioCover()
	local studioUid = self.templateInfo.id
	local coverVersion = self.templateInfo.coverVersion

	self.view.photoUImage:SetUrlWithCallback(STUDIO_DEFAULT_COVER_URL, function()
		if self:checkUIOpen() and self.templateInfo.id == studioUid and self.view.photoUImage.url == STUDIO_DEFAULT_COVER_URL then
			self:updateAdaptation()
		end
	end, nil, true)
	PhotographyStudioUtils.loadPhotographyStudioCover(studioUid, coverVersion, function(sprite, success)
		if not self:checkUIOpen() or not success or self.templateInfo.id ~= studioUid then
			return
		end

		self.view.photoUImage.url = nil
		self.view.photoUImage.sprite = sprite

		self:updateAdaptation()
	end)
end

function PhotoDownloadTemplateCtrl:updateAdaptation()
	local photo = self.view.photoUImage

	if not NotNil(photo.sprite) then
		return
	end

	local photoSize = photo:GetSpriteSize()

	if photoSize.x <= 0 or photoSize.y <= 0 then
		return
	end

	local frame = self.view.widgetRectTransform
	local parentSize = frame.parent.rect.size
	local anchorSpan = self.view.photoFrameAnchorSpan
	local anchorWidth = parentSize.x * anchorSpan.x
	local anchorHeight = parentSize.y * anchorSpan.y
	local frameSizeDelta = self.view.photoFrameSizeDelta
	local contentSizeDelta = self.view.photoContentSizeDelta
	local maxWidth = anchorWidth + frameSizeDelta.x + contentSizeDelta.x
	local maxHeight = anchorHeight + frameSizeDelta.y + contentSizeDelta.y

	if maxWidth <= 0 or maxHeight <= 0 then
		return
	end

	local photoRatio = photoSize.x / photoSize.y

	self.isPortraitPhoto = photoSize.x < photoSize.y

	self.view.widget:TryChangePage("SceneState", self.isPortraitPhoto and 1 or 0)

	local adaptation = self.view.adaptationBoxUXAdaptionRect

	adaptation.useCustomResolution = true

	adaptation:SetCustomResolutionEx(photoSize.x, photoSize.y)

	local mask = self.view.maskRectTransform
	local maskSizeDelta = self.view.photoMaskSizeDelta

	if self.isPortraitPhoto then
		frame:SetSizeDeltaEx(frameSizeDelta.x, frameSizeDelta.y)

		local maskAnchorWidth = mask.parent.rect.width * (mask.anchorMax.x - mask.anchorMin.x)

		mask:SetSizeDeltaEx(mask.rect.height * photoRatio - maskAnchorWidth, maskSizeDelta.y)
	else
		mask:SetSizeDeltaEx(maskSizeDelta.x, maskSizeDelta.y)

		local scale = math.min(maxWidth / photoSize.x, maxHeight / photoSize.y)

		frame:SetSizeDeltaEx(photoSize.x * scale - contentSizeDelta.x - anchorWidth, photoSize.y * scale - contentSizeDelta.y - anchorHeight)
	end

	adaptation.rectTransform:SetAnchorMinEx(0.5, 0.5)
	adaptation.rectTransform:SetAnchorMaxEx(0.5, 0.5)
	adaptation.rectTransform:SetPivotEx(0.5, 0.5)
	adaptation.rectTransform:SetAnchoredPositionEx(0, 0)
	adaptation:UpdateAdaptation()

	self.templateImagePath = nil
end

function PhotoDownloadTemplateCtrl:onScreenResolutionUpdate()
	self:startFrameTimer(function()
		if self:checkUIOpen() then
			self:updateAdaptation()
		end
	end, 2)
end

function PhotoDownloadTemplateCtrl:onShow()
	self:updateAdaptation()
end

function PhotoDownloadTemplateCtrl:clearAvatarShareImages()
	if NotNil(self.avatarScreenShot) then
		self.view.photoUImage.sprite = nil

		pg.global.mobileCameraMgr:DestroySpriteTexture(self.avatarScreenShot)

		self.avatarScreenShot = nil
	end

	if NotNil(self.avatarQRCodeTexture) then
		self.view.qRImgURawImage.texture = nil

		CS.UnityEngine.Object.Destroy(self.avatarQRCodeTexture)

		self.avatarQRCodeTexture = nil
	end
end

function PhotoDownloadTemplateCtrl:onDestroy()
	local photoModel = pg.global.ui.photo and pg.global.ui.photo.model

	if self.presetImgKey and photoModel then
		photoModel:releasePresetImg(self.presetImgKey)

		self.presetImgKey = nil
	end

	if self.restorePreviewCapture then
		self.restorePreviewCapture()
	end

	if self.restoreTemplateCapture then
		self.restoreTemplateCapture()
	end

	if NotNil(self.capturedTemplateSprite) then
		pg.global.mobileCameraMgr:DestroySpriteTexture(self.capturedTemplateSprite)

		self.capturedTemplateSprite = nil
	end

	self:clearAvatarShareImages()

	self.templateShareKey = nil
	self.templateImagePath = nil

	UICtrl.onDestroy(self)
end

function PhotoDownloadTemplateCtrl:checkUIShowVirtualMouseCursor()
	return false
end

return PhotoDownloadTemplateCtrl
