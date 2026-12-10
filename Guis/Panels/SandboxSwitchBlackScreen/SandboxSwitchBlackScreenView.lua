-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\SandboxSwitchBlackScreen\\SandboxSwitchBlackScreenView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local SandboxSwitchBlackScreenView = Class.LightClass("SandboxSwitchBlackScreenView", UIView)

function SandboxSwitchBlackScreenView:findObjects()
	self.rootWidget = self.widget
	self.timeTravelAnimation = self.transform:GetComponent("Animation")

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.text = objectReference:GetRefValue("textUSDFText")
	self.btnNextUButton = objectReference:GetRefValue("btnNextUButton")
end

function SandboxSwitchBlackScreenView:registerObjects()
	return
end

function SandboxSwitchBlackScreenView:initView()
	return
end

return SandboxSwitchBlackScreenView
