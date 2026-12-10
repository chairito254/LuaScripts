-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SequelElevator.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local SequelElevator = Class.LightClass("SequelElevator", LevelItem)
local ClientConst = require("Const.ClientConst")
local SandboxConst = require("Common.Const.SandboxConst")
local Time = require("Core.Common.Time")

function SequelElevator:ctor(sandbox, spawnInfo, syncInfo)
	SequelElevator.super.ctor(self, sandbox, spawnInfo, syncInfo)
end

function SequelElevator:onSandboxReady()
	self.sequelElevatorSB = self.shell.gameObject:GetComponent("SequelElevatorSB")
end

function SequelElevator:requestTrigger()
	self:serverMsg("RPC_CS_Trigger")
end

function SequelElevator:RPC_SC_Trigger()
	if self.sequelElevatorSB then
		self.sequelElevatorSB:TriggerFromAuthority()
	end
end

function SequelElevator:destroy()
	self.sequelElevatorSB = nil

	SequelElevator.super.destroy(self)
end

return SequelElevator
