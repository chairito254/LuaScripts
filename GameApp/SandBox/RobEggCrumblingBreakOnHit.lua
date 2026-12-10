-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\RobEggCrumblingBreakOnHit.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local RobEggCrumblingBreakOnHit = Class.LightClass("RobEggCrumblingBreakOnHit", LevelItem)

function RobEggCrumblingBreakOnHit:ctor(sandbox, spawnInfo, syncInfo)
	RobEggCrumblingBreakOnHit.super.ctor(self, sandbox, spawnInfo, syncInfo)
end

function RobEggCrumblingBreakOnHit:requestBreak(hitType)
	self:serverMsg("RPC_CS_OnHit", hitType)
end

function RobEggCrumblingBreakOnHit:destroy()
	RobEggCrumblingBreakOnHit.super.destroy(self)
end

return RobEggCrumblingBreakOnHit
