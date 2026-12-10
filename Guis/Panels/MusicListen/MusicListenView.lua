-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicListen\\MusicListenView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local MusicListenView = Class.LightClass("MusicListenView", UIView)

function MusicListenView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.root = objectReference:GetRefValue("root")
	self.item1ObjectReference = objectReference:GetRefValue("item1ObjectReference")
	self.item2ObjectReference = objectReference:GetRefValue("item2ObjectReference")
	self.item3ObjectReference = objectReference:GetRefValue("item3ObjectReference")
	self.listTabUList = objectReference:GetRefValue("listTabUList")
	self.playlistUList = objectReference:GetRefValue("playlistUList")
	self.titleUSDFText = objectReference:GetRefValue("titleUSDFText")
	self.btnCloseMinUButton = objectReference:GetRefValue("btnCloseMinUButton")

	local item1Reference = self.item1ObjectReference:GetComponent("ObjectReference")

	self.sliderUSlider = item1Reference:GetRefValue("sliderUSlider")
	self.textUSDFText = item1Reference:GetRefValue("textUSDFText")

	local item2Reference = self.item2ObjectReference:GetComponent("ObjectReference")

	self.txtAccompanimentUSDFText = item2Reference:GetRefValue("txtNameUSDFText")
	self.btnAccompanimentUButton = item2Reference:GetRefValue("btnSwitchUButton")

	local item3Reference = self.item3ObjectReference:GetComponent("ObjectReference")

	self.txtMuteAllUSDFText = item3Reference:GetRefValue("txtNameUSDFText")
	self.btnMuteAllUButton = item3Reference:GetRefValue("btnSwitchUButton")
end

return MusicListenView
