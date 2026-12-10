-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\RetrospectMovingPlatform.lua

local Class = require("Core.Framework.Class")
local LevelItem = require("GameApp.Sandbox.LevelItem")
local RetrospectMovingPlatform = Class.LightClass("RetrospectMovingPlatform", LevelItem)

function RetrospectMovingPlatform:ctor(sandbox, spawnInfo, syncInfo)
	RetrospectMovingPlatform.super.ctor(self, sandbox, spawnInfo, syncInfo)
end

function RetrospectMovingPlatform:onInit()
	self.majorCompId = self.spawnInfo.majorCompId
end

function RetrospectMovingPlatform:onSandboxReady()
	if self._destroyed or not self.shell or not self.majorCompId then
		return
	end

	local comp = self.shell:GetComponentById(self.majorCompId)

	if not comp then
		return
	end

	self.majorComp = comp

	comp:ApplySnapshot()
end

function RetrospectMovingPlatform:setSyncInfo(syncInfo, isInit)
	RetrospectMovingPlatform.super.setSyncInfo(self, syncInfo, isInit)

	if self.majorComp then
		self.majorComp:ApplySnapshot()
	end
end

function RetrospectMovingPlatform:destroy()
	self._destroyed = true
	self.majorComp = nil

	RetrospectMovingPlatform.super.destroy(self)
end

return RetrospectMovingPlatform
