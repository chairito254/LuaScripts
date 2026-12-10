-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestChapterNew\\QuestChapterNewView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local QuestChapterNewView = Class.LightClass("QuestChapterNewView", UIView)

function QuestChapterNewView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.textChapterUSDFText = objectReference:GetRefValue("textChapterUSDFText")
	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.textNameUSDFText = objectReference:GetRefValue("textNameUSDFText")
	self.btnTraceUButton = objectReference:GetRefValue("btnTraceUButton")
	self.btnTraceUComponent = objectReference:GetRefValue("btnTraceUComponent")
	self.iconUImage = objectReference:GetRefValue("iconUImage")
	self.txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	self.textTrackedUSDFText = objectReference:GetRefValue("textTrackedUSDFText")
	self.listRewardUList = objectReference:GetRefValue("listRewardUList")
end

function QuestChapterNewView:registerObjects()
	return
end

function QuestChapterNewView:initView()
	return
end

return QuestChapterNewView
