-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Loading\\SceneDCTask.lua

local Class = require("Core.Framework.Class")
local ClientUtils = require("Utils.ClientUtils")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("SceneDCTask")
local SceneDCTask = Class.LightClass("SceneDCTask")

function SceneDCTask:ctor(resourceTask)
	self.resourceTask = resourceTask
end

function SceneDCTask:start(completed)
	if self.started or self.cancelled then
		return
	end

	self.started = true
	self.completed = completed

	local sceneId = self.resourceTask.sceneId

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[SceneDC] resourceLoaded sceneId/sceneSuccess", sceneId, self.resourceTask.success)
	end

	if not self.resourceTask.success then
		self:finish(true)

		return
	end

	local ok, err = pcall(function()
		pg.global.resMgr:WaitSceneDCLoaded(ClientUtils.getSceneName(sceneId), ClientUtils.isStreamScene(sceneId), 30000, function(success)
			self:finish(success)
		end)
	end)

	if not ok then
		logger:error("[SceneDC] WaitSceneDCLoaded exception", sceneId, err)
		self:finish(false)
	end
end

function SceneDCTask:finish(success)
	if self.cancelled or self.finished then
		return
	end

	self.finished = true

	if not success then
		logger:error("[SceneDC] load failed or timed out, continue entering scene", self.resourceTask.sceneId)
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[SceneDC] continue sceneId/dcSuccess", self.resourceTask.sceneId, success)
	end

	local completed = self.completed

	self.completed = nil

	completed()
end

function SceneDCTask:cancel()
	if self.started and not self.finished and not self.cancelled and LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[SceneDC] stopWaiting sceneId", self.resourceTask.sceneId)
	end

	self.cancelled = true
	self.completed = nil
end

return SceneDCTask
