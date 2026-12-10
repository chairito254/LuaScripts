-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\MusicMainView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local MusicMainView = Class.LightClass("MusicMainView", UIView)

function MusicMainView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.musicPlayerUContainer = objectReference:GetRefValue("musicPlayerUContainer")
	self.hudTopLeftUContainer = objectReference:GetRefValue("hudTopLeftUContainer")
	self.musicalInstrumentsUContainer = objectReference:GetRefValue("musicalInstrumentsUContainer")
	self.musicAuthorTopUContainer = objectReference:GetRefValue("musicAuthorTopUContainer")
	self.musicShowUContainer = objectReference:GetRefValue("musicShowUContainer")
	self.hudDownMobileUContainer = objectReference:GetRefValue("hudDownMobileUContainer")
	self.hudDownPcUContainer = objectReference:GetRefValue("hudDownPcUContainer")
	self.hudChatBubbleUContainer = objectReference:GetRefValue("hudChatBubbleUContainer")
	self.keyListConsoleBar = objectReference:GetRefValue("keyListConsoleBar")
	self.cameraTopUWidget = objectReference:GetRefValue("cameraTopUWidget")
	self.btnCameraUButton = objectReference:GetRefValue("btnCameraUButton")
	self.cameraTopHotKeyContent = objectReference:GetRefValue("cameraTopHotKeyContent")
	self.cameraCtrlUWidget = objectReference:GetRefValue("cameraCtrlUWidget")
end

return MusicMainView
