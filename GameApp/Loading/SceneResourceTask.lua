-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Loading\\SceneResourceTask.lua

local Class = require("Core.Framework.Class")
local ClientUtils = require("Utils.ClientUtils")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("SceneResourceTask")
local SceneResourceTask = Class.LightClass("SceneResourceTask")

function SceneResourceTask:ctor(sceneId, mode, pos, requireEnvRefresh)
	self.sceneId = sceneId
	self.mode = mode
	self.pos = pos
	self.requireEnvRefresh = requireEnvRefresh
end

function SceneResourceTask:start(completed)
	if self.started or self.cancelled then
		return
	end

	self.started = true

	local levelName = ClientUtils.getSceneName(self.sceneId)

	if self.mode ~= "offline" then
		if self.mode ~= "reload" and pg.me then
			pg.me:forceSetPos(pg.me:getPosition(), true)
		end

		pg.game.voxel:loadNearbyRegions()
	end

	if self.mode == "reload" then
		self.request = pg.global.resMgr:StreamReloadLevel(levelName, self.pos, self.requireEnvRefresh)
	elseif ClientUtils.isStreamScene(self.sceneId) then
		self.request = pg.global.resMgr:StreamLoadLevel(levelName)
	else
		self.request = pg.global.resMgr:LoadLevel(self.sceneId, levelName, false)
	end

	local function onLoaded(success)
		if self.cancelled or self.finished then
			return
		end

		self.finished = true
		self.success = success

		if not success then
			logger:error("Failed to load level", levelName)
		end

		if not success and self.onFailed then
			self.onFailed()

			return
		end

		completed()
	end

	if not self.request then
		onLoaded(false)

		return
	end

	self.request.loadedCallback = onLoaded
end

function SceneResourceTask:getProgress()
	return self.request and tonumber(self.request.progress) or 0
end

function SceneResourceTask:cancel()
	self.cancelled = true
	self.request = nil
end

return SceneResourceTask
