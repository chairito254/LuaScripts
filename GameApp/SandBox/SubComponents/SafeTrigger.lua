-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SubComponents\\SafeTrigger.lua

local Class = require("Core.Framework.Class")
local SubComponent = require("GameApp.Sandbox.SubComponents.SubComponent")
local SafeTrigger = Class.LightClass("SafeTrigger", SubComponent)

function SafeTrigger:onTrigger()
	self:serverMsg("RPC_CS_SafeTrigger")
end

return SafeTrigger
