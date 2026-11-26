-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotoDownloadTemplate\\PhotoDownloadTemplateView.lua

local logger = require("Core.Log.LoggerManager").getLogger("PhotoDownloadTemplateView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PhotoDownloadTemplateView = Class.LightClass("PhotoDownloadTemplateView", UIView)

function PhotoDownloadTemplateView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.photoUImage = objectReference:GetRefValue("photoUImage")
	self.adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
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
end

function PhotoDownloadTemplateView:registerObjects()
	return
end

function PhotoDownloadTemplateView:initView()
	self.bgCaptureScreenUWidget.renderOpacity = 0
	self.photoMaskRectTransform = self.adaptationBoxUXAdaptionRect.rectTransform.parent
	self.photoFrameSizeDelta = self.widgetRectTransform.sizeDelta
	self.photoFrameAnchorSpan = self.widgetRectTransform.anchorMax - self.widgetRectTransform.anchorMin
	self.photoContentSizeDelta = self.photoMaskRectTransform.parent.sizeDelta + self.photoMaskRectTransform.sizeDelta
end

return PhotoDownloadTemplateView
