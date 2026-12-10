-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SandboxTerrainSwitch.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local SandboxTerrainSwitch = Class.LightClass("SandboxTerrainSwitch", LevelItem)

function SandboxTerrainSwitch:onInit()
	self.majorCompId = self.spawnInfo.majorCompId
	self.shellReady = false
	self.destroying = false
end

function SandboxTerrainSwitch:onSandboxReady()
	if self.destroying then
		return
	end

	self.shellReady = true

	local space = self.sandbox and self.sandbox.space
	local process = space and space.sandboxAssetSwitchProcess

	if process and process.onTerrainComponentReady then
		process:onTerrainComponentReady(self.id)
	end
end

function SandboxTerrainSwitch:getTerrainComponent()
	if not self.destroying and self.shellReady and NotNil(self.shell) then
		return self.shell:GetComponentById(self.majorCompId)
	end
end

function SandboxTerrainSwitch:destroy()
	if self.destroying then
		return
	end

	self.destroying = true
	self.shellReady = false

	SandboxTerrainSwitch.super.destroy(self)
end

return SandboxTerrainSwitch
