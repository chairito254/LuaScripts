-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AccessoryPetBox\\AccessoryPetBoxView.lua

local Class = require("Core.Framework.Class")
local GameStringConfig = require("Data.gamestring_config_data")
local UIView = require("Guis.UIView")
local AccessoryPetBoxView = Class.LightClass("AccessoryPetBoxView", UIView)

function AccessoryPetBoxView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.btnBack = self.objectReference:GetRefValue("btnBack")
	self.currencyList = self.objectReference:GetRefValue("currencyList")
	self.btnWorkshop = self.objectReference:GetRefValue("btnWorkshop")
	self.listAccessories = self.objectReference:GetRefValue("listAccessories")
	self.btnConfirm = self.objectReference:GetRefValue("btnConfirm")

	self:applyPetInfoLayout()

	local titleReference = self.titleUComponent:GetComponent("ObjectReference")

	self.petName = titleReference:GetRefValue("petNameUText")
	self.nameNormal = titleReference:GetRefValue("name01USDFText")
	self.nameShine = titleReference:GetRefValue("nameShineUSDFText")
	self.element = titleReference:GetRefValue("petElementUList")
	self.numCP = titleReference:GetRefValue("numCPUText")
	self.btnFavorite = titleReference:GetRefValue("btnFavoriteUButton")
	self.numLevel = titleReference:GetRefValue("numLevelUText")
	self.expSlider = titleReference:GetRefValue("expSlider")
	self.petList = self.objectReference:GetRefValue("petList")
	self.rootComponent = self.transform:GetComponent("UComponent")
end

function AccessoryPetBoxView:applyPetInfoLayout()
	local titleTransform = self.objectReference:GetRefValue("petInfoBasic")

	self.titleUComponent = titleTransform:GetComponent("UComponent")

	self.titleUComponent.gameObject:SetActiveEx(false)

	local wearPanelTitle = self.objectReference:GetRefValue("wearTitle")

	wearPanelTitle.textId = tostring(GameStringConfig.APPEARANCE_CURRENT_SUIT.desc)
	self.listAccessories.layoutTool.horizontalAlignment = CS.XGUI.EHorizontalAlignment.Left
end

function AccessoryPetBoxView:registerObjects()
	return
end

function AccessoryPetBoxView:initView()
	return
end

return AccessoryPetBoxView
