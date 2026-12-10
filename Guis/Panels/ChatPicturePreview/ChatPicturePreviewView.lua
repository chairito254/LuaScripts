-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ChatPicturePreview\\ChatPicturePreviewView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ChatPicturePreviewView = Class.LightClass("ChatPicturePreviewView", UIView)

function ChatPicturePreviewView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnLeftUButton = objectReference:GetRefValue("btnLeftUButton")
	self.btnRightUButton = objectReference:GetRefValue("btnRightUButton")
	self.listDotUList = objectReference:GetRefValue("listDotUList")
	self.imageUImage = objectReference:GetRefValue("imageUImage")
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
end

function ChatPicturePreviewView:initView()
	self.imageUImage.preserveAspect = true
end

return ChatPicturePreviewView
