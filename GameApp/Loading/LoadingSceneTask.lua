-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Loading\\LoadingSceneTask.lua

local Class = require("Core.Framework.Class")
local ClientConst = require("Const.ClientConst")
local ClientUtils = require("Utils.ClientUtils")
local SceneData = require("Data.scene_data")
local AudioConst = require("Const.AudioConst")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("LoadingSceneTask")
local LoadingSceneTask = Class.LightClass("LoadingSceneTask")

function LoadingSceneTask:ctor(onLoaded)
	self.onLoaded = onLoaded
end

function LoadingSceneTask:start(completed)
	if self.started or self.cancelled then
		return
	end

	self.started = true

	local sceneId = ClientConst.SCENE_LOADING_ID

	self.request = pg.global.resMgr:LoadLevel(sceneId, ClientUtils.getSceneName(sceneId), false)

	if not self.request then
		self.onFailed()

		return
	end

	function self.request.loadedCallback(success)
		if self.cancelled or self.finished then
			return
		end

		if not success then
			logger:error("Failed to load loading scene", sceneId)
			self.onFailed()

			return
		end

		self.finished = true

		self:playAudio(sceneId)
		self.onLoaded(success)

		if not self.cancelled then
			completed()
		end
	end
end

function LoadingSceneTask:playAudio(sceneId)
	local data = SceneData[sceneId]

	if not data then
		return
	end

	if not string.isNilOrEmpty(data.bgm) then
		pg.game.audio:playBgm(data.bgm, AudioConst.BgmPriority.Scene)
	end

	if not string.isNilOrEmpty(data.amb) then
		pg.game.audio:playAmb(data.amb, AudioConst.BgmPriority.Scene)
	end
end

function LoadingSceneTask:getProgress()
	return self.request and tonumber(self.request.progress) or 0
end

function LoadingSceneTask:cancel()
	self.cancelled = true
	self.onLoaded = nil
	self.request = nil
end

return LoadingSceneTask
