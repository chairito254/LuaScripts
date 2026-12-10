-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SandboxAssetLoader.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local SandboxAssetLoader = Class.LightClass("SandboxAssetLoader", LevelItem)

function SandboxAssetLoader:onInit()
	self.majorCompId = self.spawnInfo.majorCompId
	self.destroying = false
end

function SandboxAssetLoader:getAssetLoaderComponent()
	if not self.destroying and NotNil(self.shell) then
		return self.shell:GetComponentById(self.majorCompId)
	end
end

function SandboxAssetLoader:destroy()
	if self.destroying then
		return
	end

	self.destroying = true

	SandboxAssetLoader.super.destroy(self)
end

return SandboxAssetLoader
