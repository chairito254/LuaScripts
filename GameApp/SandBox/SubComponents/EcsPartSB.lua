-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SubComponents\\EcsPartSB.lua

local Class = require("Core.Framework.Class")
local SubComponent = require("GameApp.Sandbox.SubComponents.SubComponent")
local EcsPartSB = Class.LightClass("EcsPartSB", SubComponent)

function EcsPartSB:ctor(id, levelItem, info)
	EcsPartSB.super.ctor(self, id, levelItem, info)
end

return EcsPartSB
