-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Areas\\BTipArea.lua

local Class = require("Core.Framework.Class")
local BaseTipArea = require("Guis.Panels.Tips.BaseTipArea")
local BTipArea = Class.LightClass("BTipArea", BaseTipArea)

function BTipArea:onCtor(info)
	self.adaptiveBox = self.oc:GetRefValue("adaptiveBox")

	self:setDialogueVisible(false)
end

function BTipArea:setDialogueVisible(visible)
	visible = visible == true

	if self.dialogueVisible == visible then
		return
	end

	self.dialogueVisible = visible

	self.adaptiveBox:SetActive(visible)
end

function BTipArea:onHide()
	self:setDialogueVisible(false)
	self:clearRunItems()
end

function BTipArea:onDestroy()
	self:setDialogueVisible(false)
end

return BTipArea
