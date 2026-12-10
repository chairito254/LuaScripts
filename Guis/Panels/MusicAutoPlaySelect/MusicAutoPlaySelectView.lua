-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicAutoPlaySelect\\MusicAutoPlaySelectView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local MusicAutoPlaySelectView = Class.LightClass("MusicAutoPlaySelectView", UIView)

function MusicAutoPlaySelectView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.popupObjectReference = objectReference:GetRefValue("popupObjectReference")
	self.titleText = self.popupObjectReference:GetRefValue("titleText")
	self.propListUList = objectReference:GetRefValue("propListUList")
	self.list1UList = objectReference:GetRefValue("list1UList")
	self.list2UList = objectReference:GetRefValue("list2UList")
	self.btnComfirmUButton = objectReference:GetRefValue("btnComfirmUButton")
	self.btnComfirmText = self.btnComfirmUButton.transform:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.btnSaveUButton = objectReference:GetRefValue("btnSaveUButton")
	self.btnNewUButton = objectReference:GetRefValue("btnNewUButton")
	self.btnAutoUButton = objectReference:GetRefValue("btnAutoUButton")
	self.searchUTMPInputField = objectReference:GetRefValue("searchUTMPInputField")
	self.btnSortUButton = objectReference:GetRefValue("btnSortUButton")
	self.btnSortUSDFText = objectReference:GetRefValue("btnSortUSDFText")
end

return MusicAutoPlaySelectView
