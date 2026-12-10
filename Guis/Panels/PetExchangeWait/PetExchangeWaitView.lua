-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetExchangeWait\\PetExchangeWaitView.lua

local logger = require("Core.Log.LoggerManager").getLogger("PetExchangeWaitView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PetExchangeWaitView = Class.LightClass("PetExchangeWaitView", UIView)

function PetExchangeWaitView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.objectReference = objectReference
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.listCurrencyUList = objectReference:GetRefValue("listCurrencyUList")
	self.costTimesUBaseText = objectReference:GetRefValue("costTimesUBaseText")
	self.imgPetLeftURawImage = objectReference:GetRefValue("imgPetLeftURawImage")
	self.imgPetRightURawImage = objectReference:GetRefValue("imgPetRightURawImage")
	self.leftBottomUWidget = objectReference:GetRefValue("leftBottomUWidget")
	self.rightBottomUWidget = objectReference:GetRefValue("rightBottomUWidget")
	self.btnDetailsUButton = objectReference:GetRefValue("btnDetailsUButton")
	self.petInfoLeftUComponent = objectReference:GetRefValue("petInfoLeftUComponent")
	self.petInfoRightUComponent = objectReference:GetRefValue("petInfoRightUComponent")
	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.centerUWidget = objectReference:GetRefValue("centerUWidget")
	self.bottomUWidget = objectReference:GetRefValue("bottomUWidget")
	self.topPanelUWidget = objectReference:GetRefValue("topPanelUWidget")
	self.switchAniAnimation = objectReference:GetRefValue("switchAniAnimation")
	self.vXMeshAnimation = objectReference:GetRefValue("vXMeshAnimation")
	self.confirmUComponent = objectReference:GetRefValue("confirmUComponent")
	self.btnConfirmUButton = objectReference:GetRefValue("btnConfirmUButton")
	self.consumeUBaseText = objectReference:GetRefValue("consumeUBaseText")
	self.btnRulesUButton = objectReference:GetRefValue("btnRulesUButton")
	self.iconPropUImage = objectReference:GetRefValue("iconPropUImage")
	self.listTagLUList = objectReference:GetRefValue("listTagLUList")
	self.listTagRUList = objectReference:GetRefValue("listTagRUList")
	self.txtTimesUSDFText = objectReference:GetRefValue("txtTimesUSDFText")
	self.btnTalentLeftUButton = objectReference:GetRefValue("btnTalentLeftUButton")
	self.btnTalentRightUButton = objectReference:GetRefValue("btnTalentRightUButton")
	self.consumeExtraUBaseText = objectReference:GetRefValue("consumeExtraUBaseText")
	self.consumeExtraUWidget = objectReference:GetRefValue("consumeExtraUWidget")
	self.panelChatUButton = objectReference:GetRefValue("panelChatUButton")
	self.btnOKUButton = objectReference:GetRefValue("btnOKUButton")
end

function PetExchangeWaitView:registerObjects()
	return
end

function PetExchangeWaitView:initView()
	return
end

return PetExchangeWaitView
