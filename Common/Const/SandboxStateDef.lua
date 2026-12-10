-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\SandboxStateDef.lua

local SandboxStateDef = {}

SandboxStateDef.Switch = {
	Off = 1,
	Default = 0,
	On = 2
}
SandboxStateDef.ChestShield = {
	OPENED = 2,
	UNLOCKED = 1,
	LOCK = 0
}
SandboxStateDef.ChestContainer = {
	UNLOCKED = 1,
	LOCK = 0
}
SandboxStateDef.DialoguePlayer = {
	FINISHED = 2,
	PLAYING = 1,
	IDLE = 0
}
SandboxStateDef.TimelineContainer = {
	FINISHED = 2,
	PLAYING = 1,
	IDLE = 0
}
SandboxStateDef.CondenseWaterStone = {
	Wet = 1,
	Dry = 0
}
SandboxStateDef.CondenseWaterBoundItem = {
	Phantom = 0,
	Active = 1
}
SandboxStateDef.WindShelterRock = {
	BlockingWind = 1,
	Calm = 0
}

return SandboxStateDef
