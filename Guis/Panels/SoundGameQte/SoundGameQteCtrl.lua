-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\SoundGameQte\\SoundGameQteCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local AbilityConst = require("Common.Const.AbilityConst")
local SoundGameQteCtrl = Class.LightClass("SoundGameQteCtrl", UICtrl)
local vehicleSeatSkillData = require("Data.vehicle_seat_skill_data")
local JUMP_BUTTON_STYLE = 5
local EXIT_BUTTON_STYLE = 6
local ClientTextUtils = require("Utils.ClientTextUtils")
local UIUtils = CS.FunPlus.WorldX.Utils.UIUtils

function SoundGameQteCtrl:ctor()
	UICtrl.ctor(self)
end

function SoundGameQteCtrl:onCreate(info)
	SoundGameQteCtrl.super.onCreate(self, info)
end

function SoundGameQteCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.soundGame = info.soundGame
	self.failScore = 0
	self.goodScore = 1
	self.perfectScore = 2
	self.missScore = 3

	if info.iconRes and info.iconRes ~= "" then
		self.view.iconSkillUImage.url = info.iconRes
	end

	local controllingPet = pg.me and pg.me:getControllingPet()
	local ultimateAbilityId = controllingPet and controllingPet:getSkillIdByType(AbilityConst.ULTIMATE_ABILITY) or 0
	local ultimateAbilityData = ultimateAbilityId ~= 0 and pg.global.abilityMgr:getAbilityParamData(ultimateAbilityId) or nil

	self.ultimateElementType = ultimateAbilityData and ultimateAbilityData.elementType or 0

	if self.ultimateElementType == 0 then
		self.view.rootComponent:TryChangePage("type", 13)
	elseif self.ultimateElementType == 1 then
		self.view.rootComponent:TryChangePage("type", 7)
	elseif self.ultimateElementType == 2 then
		self.view.rootComponent:TryChangePage("type", 5)
	elseif self.ultimateElementType == 3 then
		self.view.rootComponent:TryChangePage("type", 11)
	elseif self.ultimateElementType == 4 then
		self.view.rootComponent:TryChangePage("type", 1)
	elseif self.ultimateElementType == 5 then
		self.view.rootComponent:TryChangePage("type", 2)
	elseif self.ultimateElementType == 6 then
		self.view.rootComponent:TryChangePage("type", 3)
	elseif self.ultimateElementType == 7 then
		self.view.rootComponent:TryChangePage("type", 6)
	elseif self.ultimateElementType == 8 then
		self.view.rootComponent:TryChangePage("type", 10)
	elseif self.ultimateElementType == 9 then
		self.view.rootComponent:TryChangePage("type", 12)
	elseif self.ultimateElementType == 10 then
		self.view.rootComponent:TryChangePage("type", 8)
	elseif self.ultimateElementType == 11 then
		self.view.rootComponent:TryChangePage("type", 9)
	elseif self.ultimateElementType == 12 then
		self.view.rootComponent:TryChangePage("type", 0)
	elseif self.ultimateElementType == 13 then
		self.view.rootComponent:TryChangePage("type", 4)
	end

	self.view.rootComponent:TryChangePage("QteResult", 0)
	self.view.jumpBtnUButton.gameObject:SetActiveEx(true)
	self.view.exitBtnUButton.gameObject:SetActiveEx(true)
	self:setSkillInfo(self.view.jumpBtnUButton, JUMP_BUTTON_STYLE, info.hitText)
	self:setSkillInfo(self.view.exitBtnUButton, EXIT_BUTTON_STYLE)
end

function SoundGameQteCtrl:setSkillInfo(button, styleId, overrideHitText)
	local data = vehicleSeatSkillData[styleId]
	local objectReference = button:GetComponent("ObjectReference")
	local skillName = objectReference:GetRefValue("txtNameUText")
	local icon = objectReference:GetRefValue("iconUImage")

	if overrideHitText and overrideHitText ~= "" then
		ClientTextUtils.setText(skillName, pg.getGameString(overrideHitText))
	else
		ClientTextUtils.setText(skillName, pg.getLocalizationText(data.vehicleSkillName or ""))
	end

	icon.url = data.vehicleSkillIcon
end

function SoundGameQteCtrl:addListener()
	function self.view.jumpBtnUButton.luaClick()
		if self.soundGame then
			self.soundGame:hit()
		end
	end

	function self.view.exitBtnUButton.luaClick()
		self:close()
	end
end

function SoundGameQteCtrl:startHit(speed)
	UIUtils.PlayAnimation(self.view.rootUWidget, "VX_Prefab_Hud_QTE_Processing", nil, speed)
end

function SoundGameQteCtrl:getWhiteList()
	local whiteList = {}

	whiteList[UIConst.UI_ID_TOPLOGO] = true

	return whiteList
end

function SoundGameQteCtrl:miss()
	self:showResult(self.missScore)
end

function SoundGameQteCtrl:showResult(result)
	self.view.rootUWidget:Stop()
	self.view.rootComponent:TryChangePage("QteResult", 0)

	local targetVx = self.view.vXFailUWidget
	local targetImage = self.view.failureUWidget

	if result == self.perfectScore then
		self.view.rootComponent:TryChangePage("QteResult", 3)
	elseif result == self.goodScore then
		self.view.rootComponent:TryChangePage("QteResult", 2)
	elseif result == self.failScore then
		self.view.rootComponent:TryChangePage("QteResult", 1)
	elseif result == self.missScore then
		self.view.rootComponent:TryChangePage("QteResult", 4)
	end

	self:startTimer(function()
		self.view.rootComponent:TryChangePage("QteResult", 0)
	end, 0.5)
end

function SoundGameQteCtrl:onShow()
	SoundGameQteCtrl.super.onShow(self)
end

function SoundGameQteCtrl:checkUIShowVirtualMouseCursor()
	return false
end

function SoundGameQteCtrl:onDestroy()
	if self.soundGame then
		self.soundGame:stop()
	end

	self.lastResultVx = nil
	self.lastResultImage = nil

	SoundGameQteCtrl.super.onDestroy(self)
end

return SoundGameQteCtrl
