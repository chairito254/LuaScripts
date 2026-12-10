-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\InfoPlayerShareDetail\\InfoPlayerShareDetailView.lua

local Class = require("Core.Framework.Class")
local PhotoDownloadTemplateView = require("Guis.Panels.PhotoDownloadTemplate.PhotoDownloadTemplateView")
local InfoPlayerShareDetailView = Class.LightClass("InfoPlayerShareDetailView", PhotoDownloadTemplateView)

function InfoPlayerShareDetailView:findObjects()
	PhotoDownloadTemplateView.findObjects(self)

	self.btnDownloadUButton = self.btnSaveUButton
end

function InfoPlayerShareDetailView:initView()
	PhotoDownloadTemplateView.initView(self)
	self:hideTemplateDetails()
	self.btnDownloadUButton:SetActive(true)

	self.btnDownloadUButton.interactable = true
end

function InfoPlayerShareDetailView:hideTemplateDetails()
	self.textNameUBaseText:SetActive(false)
	self.textDescUBaseText:SetActive(false)
	self.textPosUBaseText:SetActive(false)
	self.textPhotoCodeUBaseText:SetActive(false)
	self.qRImgBgUWidget:SetActive(false)
	self.qRImgURawImage.gameObject:SetActiveEx(false)
	self.btnCopyUButton:SetActive(false)
	self.btnCopy1UButton:SetActive(false)
end

return InfoPlayerShareDetailView
