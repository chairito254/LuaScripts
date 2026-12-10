-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SkillBreakable.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local SkillBreakable = Class.LightClass("SkillBreakable", LevelItem)

function SkillBreakable:onHit()
	if (self.syncInfo.breakHitCount or 0) >= (self.syncInfo.maxHitCount or 3) then
		return
	end

	self:serverMsg("RPC_CS_OnSkillHit")
end

return SkillBreakable
