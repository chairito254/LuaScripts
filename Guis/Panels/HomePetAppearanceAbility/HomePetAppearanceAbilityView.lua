-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomePetAppearanceAbility\\HomePetAppearanceAbilityView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomePetAppearanceAbilityView = Class.LightClass("HomePetAppearanceAbilityView", UIView)

function HomePetAppearanceAbilityView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	self.txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	self.scrollRectUScrollRect = objectReference:GetRefValue("scrollRectUScrollRect")

	local contentObjectReference = self.scrollRectUScrollRect.content:GetComponent("ObjectReference")

	self.txtDetailsUSDFText = contentObjectReference:GetRefValue("txtDetailsUSDFText")
	self.listAppearanceUList = contentObjectReference:GetRefValue("listAppearanceUList")
end

function HomePetAppearanceAbilityView:registerObjects()
	return
end

function HomePetAppearanceAbilityView:initView()
	return
end

return HomePetAppearanceAbilityView
