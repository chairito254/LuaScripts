-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\SoundGameQte\\SoundGameQteView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local vehicleSeatSkillData = require("Data.vehicle_seat_skill_data")
local JUMP_BUTTON_STYLE = 5
local EXIT_BUTTON_STYLE = 6
local SoundGameQteView = Class.LightClass("SoundGameQteView", UIView)

function SoundGameQteView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootComponent = objectReference:GetRefValue("rootComponent")
	self.btnQTEClickUButton = objectReference:GetRefValue("btnQTEClickUButton")
	self.btnQTEClickKeyBindingPro = objectReference:GetRefValue("btnQTEClickKeyBindingPro")
	self.iconSkillUImage = objectReference:GetRefValue("iconSkillUImage")
	self.uIPrefabQteBtnAnimationPlayExtend = objectReference:GetRefValue("uIPrefabQteBtnAnimationPlayExtend")
	self.rootUWidget = objectReference:GetRefValue("rootUWidget")
	self.jumpBtnUButton = objectReference:GetRefValue("jumpBtnUButton")
	self.exitBtnUButton = objectReference:GetRefValue("exitBtnUButton")
end

function SoundGameQteView:registerObjects()
	return
end

function SoundGameQteView:initGamePad()
	return
end

function SoundGameQteView:initView()
	return
end

function SoundGameQteView:setSkillInfo(button, styleId)
	return
end

function SoundGameQteView:perfect()
	return
end

function SoundGameQteView:miss()
	return
end

return SoundGameQteView
