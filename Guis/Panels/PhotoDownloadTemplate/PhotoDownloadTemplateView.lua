-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotoDownloadTemplate\\PhotoDownloadTemplateView.lua

local logger = require("Core.Log.LoggerManager").getLogger("PhotoDownloadTemplateView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PhotoDownloadTemplateView = Class.LightClass("PhotoDownloadTemplateView", UIView)

function PhotoDownloadTemplateView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.photoUImage = objectReference:GetRefValue("photoUImage")
	self.adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
	self.maskRectTransform = objectReference:GetRefValue("maskRectTransform")
	self.photoMaskUMask = objectReference:GetRefValue("photoMaskUMask")
	self.textNameUBaseText = objectReference:GetRefValue("textNameUBaseText")
	self.textDescUBaseText = objectReference:GetRefValue("textDescUBaseText")
	self.textUidUBaseText = objectReference:GetRefValue("textUidUBaseText")
	self.textCreatorUBaseText = objectReference:GetRefValue("textCreatorUBaseText")
	self.qRImgURawImage = objectReference:GetRefValue("qRImgURawImage")
	self.widgetRectTransform = objectReference:GetRefValue("widgetRectTransform")
	self.textPosUBaseText = objectReference:GetRefValue("textPosUBaseText")
	self.textPhotoCodeUBaseText = objectReference:GetRefValue("textPhotoCodeUBaseText")
	self.btnCopyUButton = objectReference:GetRefValue("btnCopyUButton")
	self.btnCopy1UButton = objectReference:GetRefValue("btnCopy1UButton")
	self.btnSaveUButton = objectReference:GetRefValue("btnSaveUButton")
	self.listBtnUList = objectReference:GetRefValue("listBtnUList")
	self.qRImgBgUWidget = objectReference:GetRefValue("qRImgBgUWidget")
	self.bgCaptureScreenUWidget = objectReference:GetRefValue("bgCaptureScreenUWidget")
	self.photoBgRectTransform = objectReference:GetRefValue("photoBgRectTransform")
end

function PhotoDownloadTemplateView:registerObjects()
	return
end

function PhotoDownloadTemplateView:initView()
	self.bgCaptureScreenUWidget.renderOpacity = 0
	self.photoFrameSizeDelta = self.widgetRectTransform.sizeDelta
	self.photoFrameAnchorSpan = self.widgetRectTransform.anchorMax - self.widgetRectTransform.anchorMin
	self.photoMaskSizeDelta = self.maskRectTransform.sizeDelta
	self.photoContentSizeDelta = self.maskRectTransform.parent.sizeDelta + self.photoMaskSizeDelta
end

return PhotoDownloadTemplateView
