-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\RobEggDoubleSwitchDoor.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local SandboxConst = require("Common.Const.SandboxConst")
local RobEggDoubleSwitchDoor = Class.LightClass("RobEggDoubleSwitchDoor", LevelItem)

function RobEggDoubleSwitchDoor:setSyncInfo(syncInfo, isInit)
	RobEggDoubleSwitchDoor.super.setSyncInfo(self, syncInfo, isInit)

	local state = 0

	if self.syncInfo.state == SandboxConst.LEVEL_ITEM_STATE.ACTIVE then
		state = 3
	elseif self.syncInfo.pressingPlayerId and self.syncInfo.pressingPlayerId ~= 0 then
		state = self.syncInfo.pressingDirection or 0
	end

	self.shareMem:set("doubleSwitchPerformState", state)
	self.shareMem:flush()
end

function RobEggDoubleSwitchDoor:canSubComponentInteract(subComp)
	local direction = subComp.info.interactPartId

	return (direction == 1 or direction == 2) and self.syncInfo.state == SandboxConst.LEVEL_ITEM_STATE.INIT and self.syncInfo.pressingPlayerId ~= pg.me.id and (self.syncInfo.pressingPlayerId == 0 or self.syncInfo.pressingDirection ~= direction)
end

return RobEggDoubleSwitchDoor
