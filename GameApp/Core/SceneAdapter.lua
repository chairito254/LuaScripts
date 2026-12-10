-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Core\\SceneAdapter.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local ClientConst = require("Const.ClientConst")
local MessageName = require("Const.MessageName")
local ClientUtils = require("Utils.ClientUtils")
local SceneData = require("Data.scene_data")
local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local Const = require("Common.Const.Const")
local DungeonConst = require("Common.Const.DungeonConst")
local AddressDataConst = require("Const.AddressDataConst")
local logger = LoggerManager.getLogger("SceneAdapter")
local AudioConst = require("Const.AudioConst")
local Utils = require("Common.Utils.Utils")
local TimerManager = require("Core.Timer.TimerManager")
local CallbackHandler = require("Core.Common.CallbackHandler")
local SceneUtils = require("Common.Utils.SceneUtils")
local SysConfigData = require("Data.sys_config_data")
local CoreConst = require("Core.Common.Const")
local TeleportData = require("Data.teleport_data")
local LoadingSceneTask = require("GameApp.Loading.LoadingSceneTask")
local SceneResourceTask = require("GameApp.Loading.SceneResourceTask")
local SceneDCTask = require("GameApp.Loading.SceneDCTask")
local EModelUtils = require("Entities.Utils.EModelUtils")
local SandboxLoadingTask = require("GameApp.Loading.SandboxLoadingTask")
local SceneUIPreloadConst = require("Const.SceneUIPreloadConst")
local SceneAdapter = Class.OldLightClass("SceneAdapter", nil, true)

SceneAdapter.DEFAULT_LOADING_PANEL_ID = UIConst.UI_ID_LOADING
SceneAdapter.WAIT_ENTS_MAX_TIME = 60
SceneAdapter.EXIT_LOADING_GUARD_TIME = 5
SceneAdapter.SCENE_READY_GUARD_INTERVAL = 5
SceneAdapter.SCENE_REVEAL_FRAME_COUNT = 15

function SceneAdapter:ctor()
	self.curSpace = nil
	self.lastScene = nil
	self.curScene = nil
	self.voxelReady = true
	self.clzMap = {}
	self.additiveScene = {}
	self.waitEnts = {}
	self.isSceneReady = false
	self.blackScreenId = 0
	self.sceneReadyGuardTimer = nil
	self.sceneReadyGuardSceneId = nil
	self.sceneRevealFrameCb = nil
	self.deferSceneReveal = false
	self.loadingDeferredByScreen = false
	self.sceneUIPreloadToken = nil
	self.sceneUIPreloadConfig = nil
	self.sceneUIPreloadSpace = nil
end

function SceneAdapter:onSpaceCreated(space)
	self.curSpace = space

	pg.game:onSpaceCreated(space)
end

function SceneAdapter:onSpaceDestroy(space)
	local bagCtrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_GRAB_EGGS_BAG)

	if bagCtrl then
		bagCtrl:releaseSceneView(space)
	end

	if self.sceneUIPreloadSpace == space then
		self:releaseSceneUIResources()
	end

	local loadingInst = pg.game.loading.current

	if loadingInst and loadingInst.loadingSpace == space then
		self.waitLoadAddedSceneId = nil

		pg.game.loading:cancel()
	end

	pg.game:onSpaceDestroy(space)

	if space and space.forceReloadOnSwitch then
		self.pendingForceReload = true
	end

	if self.curSpace == space then
		self.curSpace = nil
	end
end

function SceneAdapter:isSameSceneFile(newSceneId)
	local sceneId = 0

	if self.curScene then
		sceneId = self.curScene.sceneId
	end

	local cData = SceneData[newSceneId]
	local sData = SceneData[sceneId]

	if sData and sData.file == cData.file then
		return true
	end

	return false
end

function SceneAdapter:isSameScene(newSceneId)
	return self.curScene ~= nil and newSceneId ~= nil and self.curScene.sceneId == newSceneId
end

function SceneAdapter:loadScene(newSceneId, portalPos)
	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[loading] SceneAdapter:loadScene", newSceneId)
	end

	self:prepareSceneUIResources(newSceneId)

	local newForce = pg.space and pg.space.forceReloadOnSwitch
	local oldForce = self.curSpace and self.curSpace.forceReloadOnSwitch
	local pendingForce = self.pendingForceReload
	local forceReload = newForce or oldForce or pendingForce

	self.pendingForceReload = false

	local requireEnvRefresh = not pg.space or pg.space.envRefreshOnEnter ~= false

	if not self:checkNeedSeamlessLoadNewScene(newSceneId, portalPos) then
		self:loadSeamlessScene(newSceneId, portalPos)

		return
	end

	if self:isSameSceneFile(newSceneId) then
		self:loadAddedScene(newSceneId, portalPos, forceReload, requireEnvRefresh)

		return
	end

	if newSceneId ~= ClientConst.SCENE_LOGIN_ID then
		self:showLoadingPanel(newSceneId)
	else
		self:hideLoadingPanel()
	end

	self:destroyCurrScene(true)

	local levelName = ClientUtils.getSceneName(newSceneId)

	pg.game:onStartLoadScene(newSceneId, levelName)

	self.isSceneReady = false
	self.voxelReady = false

	self:setVoxelReadyCallback()
	self:startEntWaitTimer()
	self:enterSingleLoading(newSceneId)
end

function SceneAdapter:beginSceneLoading(sceneId, loadingSpace, reloadSpace)
	local context = {
		sceneId = sceneId,
		loadingSpace = loadingSpace
	}
	local previous = pg.game.loading.current
	local task = previous and previous.sandboxTask
	local taskSpace = reloadSpace or loadingSpace

	if taskSpace and task and not task.started and not task.finished and task.space == taskSpace and previous.sceneId == sceneId then
		previous.sandboxTask = nil
		context.sandboxTask = task
	end

	function context.onCancel()
		if context.sandboxRegistrationTimer then
			TimerManager.removeTimer(context.sandboxRegistrationTimer)

			context.sandboxRegistrationTimer = nil
		end

		if context.sandboxTask then
			context.sandboxTask:stop()
		end

		context.sandboxCompleted = nil

		if context.resourcesPrepared then
			pg.game.loading:applyRuntimeLoadingBudgets()

			if context.unloadSuppressed then
				pg.global.resMgr:SetSceneLoadingUnloadSuppressed(false)
			end
		end

		if context.resourceTask then
			pg.game.audio:playBgm(nil, AudioConst.BgmPriority.Scene)
		end
	end

	pg.game.loading:begin(context)

	return context
end

function SceneAdapter:prepareSameSceneLoading(sceneId, space)
	local context = self:beginSceneLoading(sceneId, space)

	context.sameScenePrepared = true

	if context.sandboxTask then
		return context
	end

	context.sandboxRegistrationPending = true
	context.sandboxRegistrationTimer = TimerManager.addTimer(SandboxLoadingTask.TIMEOUT, function()
		if pg.game.loading.current ~= context or not context.sandboxRegistrationPending then
			return
		end

		context.sandboxRegistrationPending = false
		context.sandboxRegistrationTimer = nil

		logger:error("Sandbox registration timed out; continue scene loading", sceneId)
		self:tryStartSandboxLoading(context)
	end)

	return context
end

function SceneAdapter:addSandboxLoadingTask(space)
	local context = pg.game.loading.current

	if not context or context.offline or not context.blocking or context.waitingForUnload or context.sandboxSettled or context.sceneId ~= space.sceneId or context.loadingSpace and context.loadingSpace ~= space then
		return false
	end

	context.sandboxRegistrationPending = false

	if context.sandboxRegistrationTimer then
		TimerManager.removeTimer(context.sandboxRegistrationTimer)

		context.sandboxRegistrationTimer = nil
	end

	if not space.pendingInitialSandboxData or next(space.pendingInitialSandboxData) == nil then
		self:tryStartSandboxLoading(context)

		return false
	end

	if context.sandboxTask then
		return context.sandboxTask.space == space
	end

	context.sandboxTask = SandboxLoadingTask.new(space)

	self:tryStartSandboxLoading(context)

	return true
end

function SceneAdapter:tryStartSandboxLoading(context)
	if pg.game.loading.current ~= context or context.sandboxRegistrationPending or not context.sandboxCompleted then
		return
	end

	local completed = context.sandboxCompleted

	context.sandboxCompleted = nil

	local function finish()
		context.sandboxSettled = true

		completed()
	end

	if context.sandboxTask and not context.sandboxTask.finished then
		context.sandboxTask:start(finish)
	else
		finish()
	end
end

function SceneAdapter:createSandboxLoadingTask(context)
	return {
		weight = 0.1,
		start = function(_, completed)
			context.sandboxCompleted = completed

			self:tryStartSandboxLoading(context)
		end,
		getProgress = function()
			local progress = context.sandboxTask and context.sandboxTask:getProgress() or 0

			return context.resourceTask and progress or 0.9 + progress * 0.1
		end
	}
end

function SceneAdapter:finishSameSceneLoading(context, completed)
	pg.game.loading:start(context, {
		self:createSandboxLoadingTask(context)
	}, completed)
end

function SceneAdapter:createSceneUnloadTask(context)
	return {
		start = function(_, completed)
			context.waitingForUnload = true

			pg.game.loading:setBlocking(context, true)

			if pg.global.resMgr.FinishSceneLoadingUnload ~= nil then
				pg.global.resMgr:FinishSceneLoadingUnload(function()
					if pg.game.loading.current ~= context then
						return
					end

					context.unloadSuppressed = false

					completed()
				end)
			else
				pg.global.resMgr:SetSceneLoadingUnloadSuppressed(false)

				context.unloadSuppressed = false

				completed()
			end
		end
	}
end

function SceneAdapter:enterSingleLoading(sceneId, mode, pos, requireEnvRefresh)
	local context = pg.game.loading.current

	if mode ~= "reload" or not context or not context.sameScenePrepared or context.sceneId ~= sceneId or context.loadingSpace ~= pg.space then
		local reloadSpace = mode == "reload" and pg.space or nil

		context = self:beginSceneLoading(sceneId, nil, reloadSpace)
	end

	context.sameScenePrepared = false

	self:prepareSceneLoadingResources(context)

	local resourceTask = SceneResourceTask(sceneId, mode, pos, requireEnvRefresh)

	context.resourceTask = resourceTask

	local function failLoading()
		if pg.game.loading.current ~= context then
			return
		end

		pg.game.loading:cancel()
		self:onSceneLoaded(sceneId, false, mode == "reload")
		require("Utils.GmToolUtils").OnSceneLoadedDo()
	end

	resourceTask.onFailed = failLoading

	local tasks

	if mode == "reload" then
		resourceTask.weight = 0.9
		tasks = {
			resourceTask
		}
	else
		local loadingTask = LoadingSceneTask(function(success)
			self:onLoadingSceneLoaded(sceneId, success)
		end)
		local dcTask = SceneDCTask(resourceTask)

		context.loadingSceneTask = loadingTask
		loadingTask.onFailed = failLoading
		loadingTask.weight = 0.09
		resourceTask.weight = 0.801
		dcTask.weight = 0.009
		tasks = {
			loadingTask,
			resourceTask,
			dcTask
		}
	end

	tasks[#tasks + 1] = self:createSandboxLoadingTask(context)

	local pvpTask = pg.game.pvp:createLoadingTask(context)

	if pvpTask then
		tasks[#tasks + 1] = pvpTask
	end

	tasks[#tasks + 1] = self:createSceneUnloadTask(context)

	pg.game.loading:start(context, tasks, function()
		if pvpTask then
			self:onSceneLoaded(sceneId, true)
		else
			if not resourceTask.success then
				logger:error("failed to load scene", sceneId)
			end

			self:onSceneLoaded(sceneId, resourceTask.success, mode == "reload", resourceTask.success == true)
			require("Utils.GmToolUtils").OnSceneLoadedDo()
		end
	end)
end

function SceneAdapter:prepareSceneLoadingResources(context)
	local resMgr = pg.global.resMgr

	context.resourcesPrepared = true
	context.unloadSuppressed = true

	pg.game.loading:applySceneLoadingBudgets()
	resMgr:SetSceneLoadingUnloadSuppressed(true)
end

function SceneAdapter:positionOfflinePlayer(sceneId, player)
	local pos = Vector3(0, 0, 0)
	local portalData = SceneUtils.getScenePortalData(sceneId)
	local portal = portalData[SceneData[sceneId].bornTpId]
	local d = portal and portal.markPosition

	if d then
		pos.x, pos.y, pos.z = d[1], d[2], d[3]
	end

	EModelUtils.setAgentPosition(player, pos)
	player.eModel:ClearGravityMask(Const.COMPONENT_MOTION, ClientConst.GravityMask.GMMove)
end

function SceneAdapter:enterOfflineScene(sceneId, player, onSceneLoaded)
	local context = self:beginSceneLoading(sceneId)

	context.offline = true

	pg.game.loading:setBlocking(context, false)

	local resourceTask = SceneResourceTask(sceneId, "offline")
	local dcTask = SceneDCTask(resourceTask)

	context.resourceTask = resourceTask
	resourceTask.weight = 0.99
	dcTask.weight = 0.01

	pg.game.loading:start(context, {
		resourceTask,
		dcTask
	}, function()
		if not resourceTask.success then
			if onSceneLoaded then
				onSceneLoaded(false)
			end

			return
		end

		self:positionOfflinePlayer(sceneId, player)

		if onSceneLoaded then
			onSceneLoaded(resourceTask.success)
		end

		pg.me.offlineIsReady = true
	end)

	local whiteList = {}

	whiteList[UIConst.UI_ID_HUD_V2] = true
	whiteList[UIConst.UI_ID_FEED_GAME_ENTRY] = true
	whiteList[UIConst.UI_ID_CAPTURE_BALL] = true
	whiteList[UIConst.UI_ID_THROW_PANEL] = true
	whiteList[UIConst.UI_ID_TIPS] = true
	whiteList[UIConst.UI_ID_HUD_MOBILE_OPERATE] = true
	whiteList[UIConst.UI_ID_PET_FIRST_SHOW] = true
	whiteList[UIConst.UI_ID_COMMON_CONFIRM] = true

	pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.CLIENT_UTILS, whiteList)
end

function SceneAdapter:prepareSceneUIResources(sceneId)
	local sceneData = assert(SceneData[sceneId], "Unknown scene for UI preload: " .. tostring(sceneId))
	local config = SceneUIPreloadConst.BY_SCENE_ID[sceneId] or SceneUIPreloadConst.BY_SPACE_TYPE[sceneData.type]

	if config and self.sceneUIPreloadConfig == config then
		self.sceneUIPreloadSpace = pg.space

		return
	end

	self:releaseSceneUIResources()

	if not config then
		return
	end

	local resMgr = pg.global.resMgr

	if not resMgr.BeginPrefabPreloadScope or not resMgr.EndPrefabPreloadScope then
		return
	end

	local paths = SceneUIPreloadConst.getPrefabPaths(config)
	local token = resMgr:BeginPrefabPreloadScope(paths, config.module)

	if token ~= 0 then
		self.sceneUIPreloadToken = token
		self.sceneUIPreloadConfig = config
		self.sceneUIPreloadSpace = pg.space
	end
end

function SceneAdapter:releaseSceneUIResources()
	local token = self.sceneUIPreloadToken

	self.sceneUIPreloadToken = nil
	self.sceneUIPreloadConfig = nil
	self.sceneUIPreloadSpace = nil

	if token and pg.global.resMgr.EndPrefabPreloadScope then
		pg.global.resMgr:EndPrefabPreloadScope(token)
	end
end

function SceneAdapter:loadAddedScene(newSceneId, portalPos, force, requireEnvRefresh)
	local isWorldRace = Utils.isWorldRacingDungeonScene(newSceneId)
	local needShowLoading = isWorldRace or force and newSceneId ~= ClientConst.SCENE_LOGIN_ID

	if needShowLoading then
		self:showLoadingPanel(newSceneId)
	end

	local raceLoading

	if isWorldRace then
		raceLoading = self:prepareSameSceneLoading(newSceneId, pg.space)
	end

	self.waitLoadAddedSceneId = newSceneId

	TimerManager.addNextFrameCb(function()
		if raceLoading and pg.game.loading.current ~= raceLoading then
			return
		end

		self.waitLoadAddedSceneId = nil

		if self.curScene:isSameScript(newSceneId) then
			self.curScene:reset(newSceneId)
		else
			self.lastScene = self.curScene
			self.curScene = nil

			self:onLoadingSceneLoaded(newSceneId)

			if self.curScene then
				self.curScene:loaded()
			end
		end

		local triggeredReload = false

		if portalPos and #portalPos >= 3 then
			local pos = Vector3.New(portalPos[1] or 0, portalPos[2] or 0, portalPos[3] or 0)

			if force or appFacade.streamManager:CheckNeedLoad(pos) then
				triggeredReload = self:reloadCurrentScene(pos, requireEnvRefresh) == true
			end
		end

		if isWorldRace and not triggeredReload then
			self:finishSameSceneLoading(raceLoading, function()
				if self.curSpace ~= raceLoading.loadingSpace or not self.curScene or self.curScene.sceneId ~= newSceneId then
					return
				end

				pg.game:onSceneReset(self.curScene.sceneId, self.curScene.sceneName)

				local space = self.curSpace

				if self.isSceneReady and space and space.tryShowBlackScreenBeforeHideLoading and ClientUtils.shouldPlayWorldRaceTrackShowcase() and space:tryShowBlackScreenBeforeHideLoading(CallbackHandler(self, "hideLoadingPanel")) then
					return
				end

				self:hideLoadingPanel()
			end)

			return
		end

		if self.curScene and not triggeredReload then
			pg.game:onSceneReset(self.curScene.sceneId, self.curScene.sceneName)
		end

		if needShowLoading and not triggeredReload then
			self:hideLoadingPanel()
		end
	end)
end

function SceneAdapter:loadSeamlessScene(newSceneId, portalPos)
	self.waitLoadSeamlessSceneId = newSceneId

	pg.game.seamless:seam_sys_createChannelEntity(CoreConst.CreateClientEntityMode.Seamless)
	TimerManager.addNextFrameCb(function()
		self.waitLoadSeamlessSceneId = nil

		if self.curScene:isSameScript(newSceneId) then
			self.curScene:reset(newSceneId)
		else
			self.curScene:onDestroy()

			self.lastScene = self.curScene
			self.curScene = nil

			self:onLoadingSceneLoaded(newSceneId)

			if self.curScene then
				self.curScene:loaded()
			end
		end

		if self.curScene then
			local sceneId = self.curScene.sceneId

			pg.game:onSceneReset(self.curScene.sceneId, self.curScene.sceneName, {
				isSeamlessScene = true
			})
			pg.game.seamless:onSceneReset(sceneId)
		end

		if portalPos and #portalPos >= 3 then
			local pos = Vector3.New(portalPos[1] or 0, portalPos[2] or 0, portalPos[3] or 0)

			if appFacade.streamManager:CheckNeedLoad(pos) then
				self:reloadCurrentScene(pos)
			else
				self:hideLoadingPanel()
			end
		end
	end)
end

function SceneAdapter:checkDittoSceneLoad()
	if not self.lastScene then
		return
	end

	local lastSceneId = self.lastScene.sceneId
	local curSceneId = self.curScene.sceneId
	local lastData = SceneData[lastSceneId]
	local curData = SceneData[curSceneId]
	local waitLoadSceneData = self.waitLoadAddedSceneId and SceneData[self.waitLoadAddedSceneId]

	return lastData and lastData.type == Const.SPACE_TYPE_DITTO_DUNGEON or curData and curData.type == Const.SPACE_TYPE_DITTO_DUNGEON or waitLoadSceneData and waitLoadSceneData.type == Const.SPACE_TYPE_DITTO_DUNGEON
end

function SceneAdapter:checkNeedSeamlessLoadNewScene(newSceneId, portalPos)
	local cData = SceneData[newSceneId]

	if cData == nil then
		return false
	end

	if not pg.game.loading:isFinished() or not self.curScene then
		return true
	end

	local sData = SceneData[self.curScene.sceneId]

	if sData == nil then
		return true
	end

	if sData.file == cData.file and (SceneUtils.isSeamlessScene(self.curScene.sceneId) or SceneUtils.isSeamlessScene(newSceneId)) then
		local mainSceneId = SceneUtils.getMainSceneId(self.curScene.sceneId)
		local newMainSceneId = SceneUtils.getMainSceneId(newSceneId)

		if mainSceneId == newMainSceneId then
			if portalPos and #portalPos == 3 then
				local pos = Vector3.New(portalPos[1] or 0, portalPos[2] or 0, portalPos[3] or 0)

				if appFacade.streamManager:CheckNeedLoad(pos) then
					return true
				end
			end

			return false
		end
	end

	return true
end

function SceneAdapter:startEntWaitTimer()
	if self.entWaitTimer then
		TimerManager.removeTimer(self.entWaitTimer)

		self.entWaitTimer = nil
	end

	self.entWaitTimer = TimerManager.addTimer(SceneAdapter.WAIT_ENTS_MAX_TIME, function()
		self.entWaitTimer = nil
		self.waitEnts = {}

		if not self.isSceneReady and self:isSceneValid() then
			self:onSceneReady()
		end
	end)
end

function SceneAdapter:reloadCurrentScene(pos, requireEnvRefresh)
	if requireEnvRefresh == nil then
		requireEnvRefresh = true
	end

	local isPVPStarting = false

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_PVP_CHOSE) then
		isPVPStarting = true
	end

	if self.curScene then
		pg.game:onStartReloadScene(self.curScene.sceneId, self.curScene.sceneName)

		local newSceneId = self.curScene.sceneId

		if newSceneId ~= ClientConst.SCENE_LOGIN_ID and not isPVPStarting then
			self:showLoadingPanel(newSceneId)
		end

		self.voxelReady = false

		self:setVoxelReadyCallback()

		self.isSceneReady = false

		self:startEntWaitTimer()
		self:enterSingleLoading(newSceneId, "reload", pos, requireEnvRefresh)

		return true
	end

	return false
end

function SceneAdapter:setVoxelReadyCallback()
	pg.game.voxel:setRegionLoadedCallback(function()
		self.voxelReady = true

		self:onVoxelReady()
	end)
end

function SceneAdapter:cancelVoxelReadyCallback()
	pg.game.voxel:setRegionLoadedCallback(nil)
end

function SceneAdapter:destroyCurrScene(keepSceneUIResources)
	if not keepSceneUIResources then
		self:releaseSceneUIResources()
	end

	self:cancelVoxelReadyCallback()
	self:cancelSceneReadyGuard()

	if self.curScene then
		pg.game:onSceneUnloaded(self.curScene.sceneId, self.curScene.sceneName)
		self.curScene:onDestroy()

		self.lastScene = self.curScene
		self.curScene = nil
	end
end

function SceneAdapter:onLoadingSceneLoaded(sceneId)
	local sceneClz = self:getOrRegisterScript(sceneId)

	if sceneClz == nil then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("failed to find sceneClz", sceneId)
		end

		return
	end

	if sceneId == ClientConst.SCENE_PVP_Combat then
		self:hideLoadingPanel()
	end

	self.curScene = sceneClz.new(sceneId)

	self.curScene:start(self.lastScene)

	if sceneId == ClientConst.SCENE_LOGIN_ID then
		self.lastScene = nil
	end
end

function SceneAdapter:onSceneLoaded(sceneId, isSuccess, isReloading, deferSceneReveal)
	self.deferSceneReveal = deferSceneReveal == true

	if not self:onCheckSceneValid(sceneId, "SceneLoaded", isSuccess) then
		return
	end

	self:onSceneReady()

	if isReloading then
		pg.game:onEndReloadScene()
	end
end

function SceneAdapter:onVoxelReady()
	local sceneId = self.curScene and self.curScene.sceneId or self.targetSceneId

	if self:onCheckSceneValid(sceneId, "VoxelReady") then
		self:onSceneReady()
	end
end

function SceneAdapter:cancelSceneRevealFrameCb()
	if self.sceneRevealFrameCb then
		TimerManager.delFrameCb(self.sceneRevealFrameCb)

		self.sceneRevealFrameCb = nil
	end
end

local function resetWorldFogLightingHistory()
	local resetHistory = CS.XRender.Modules.AVolumetric.VolumetricManager.TryResetFogLightingHistory

	if type(resetHistory) == "function" and pg.global.cameraMgr then
		resetHistory(pg.global.cameraMgr.worldCameraInst)
	end
end

function SceneAdapter:prepareSceneReveal()
	self:cancelSceneRevealFrameCb()
	pg.global.ui:enableMainCamera(true)

	local sceneId = self.curScene and self.curScene.sceneId

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[@airfeng][loading] Scene reveal warmup started: sceneId=%s, frameCount=%d.", tostring(sceneId), SceneAdapter.SCENE_REVEAL_FRAME_COUNT)
	end

	local frameCbId

	frameCbId = TimerManager.addSpecificFrameCb(SceneAdapter.SCENE_REVEAL_FRAME_COUNT, false, function()
		if self.sceneRevealFrameCb ~= frameCbId then
			return
		end

		self.sceneRevealFrameCb = nil

		if not self.isSceneReady or not self.curScene or self.curScene.sceneId ~= sceneId then
			return
		end

		pcall(resetWorldFogLightingHistory)

		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("[@airfeng][loading] Scene reveal warmup finished: sceneId=%s, frameCount=%d.", tostring(sceneId), SceneAdapter.SCENE_REVEAL_FRAME_COUNT)
		end

		self:tryHideLoadingPanel()

		if pg.me and pg.me.tryTriggerPendingTeleportAppear then
			pg.me:tryTriggerPendingTeleportAppear()
		end
	end)
	self.sceneRevealFrameCb = frameCbId
end

function SceneAdapter:onSceneReady()
	if self.isSceneReady then
		return
	end

	local space = self.curSpace

	self:cancelSceneReadyGuard()

	self.isSceneReady = true

	local deferSceneReveal = self.deferSceneReveal == true

	if space and space.tryShowBlackScreenBeforeHideLoading and space:tryShowBlackScreenBeforeHideLoading(function()
		self:_finishSceneReady(deferSceneReveal)
	end) then
		return
	end

	self:_finishSceneReady(deferSceneReveal)
end

function SceneAdapter:_finishSceneReady(deferSceneReveal)
	if pg.me and pg.me.clientFirstCreateFlag == true then
		local GmToolUtils = require("Utils.GmToolUtils")

		if pg.me.clientFirstCreateFlag and GmToolUtils.getEnableDebugTrySkipNew() then
			if pg.me.space.sceneId ~= 3000 then
				pg.me:doGmCmd("teleportToScene", 3000, 0)
			end

			GmToolUtils.cmdSkipNew()
		end

		pg.me.clientFirstCreateFlag = false
	end

	if self.curScene then
		self.curScene:loaded()

		if not deferSceneReveal then
			self:tryHideLoadingPanel()
		end

		pg.global.ui.avatarLoading:close()
	end

	pg.game:onSceneLoaded(self.curScene.sceneId, self.curScene.sceneName)

	if deferSceneReveal then
		self:prepareSceneReveal()
	end

	self.deferSceneReveal = false
end

function SceneAdapter:onCheckSceneValid(sceneId, source, isSuccess)
	local sceneReady = self:isSceneValid()

	if not self:isSceneReadyGuardIgnored(sceneId) then
		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("[@airfeng][loading] OnCheckSceneValid: source=%s, sceneId=%s, isSuccess=%s, ready=%s.", tostring(source), tostring(sceneId), tostring(isSuccess), tostring(sceneReady == true))
		end

		if not sceneReady then
			self:startSceneReadyGuard(sceneId, source)
		end
	end

	return sceneReady
end

function SceneAdapter:startSceneReadyGuard(sceneId, source)
	local guardSceneId = self:getSceneReadyGuardSceneId(sceneId)

	if self:isSceneReadyGuardIgnored(guardSceneId) then
		return
	end

	if guardSceneId ~= nil then
		self.sceneReadyGuardSceneId = guardSceneId
	end

	if self.sceneReadyGuardTimer then
		return
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("[@airfeng][loading] SceneReady blocked guard begin: source=%s, sceneId=%s.", tostring(source), tostring(self.sceneReadyGuardSceneId))
	end

	self:dumpSceneReadyBlockers(self.sceneReadyGuardSceneId, source or "SceneReadyGuard")

	self.sceneReadyGuardTimer = TimerManager.addRepeatTimer(SceneAdapter.SCENE_READY_GUARD_INTERVAL, function()
		local tickSceneId = self:getSceneReadyGuardSceneId()

		if self:isSceneReadyGuardIgnored(tickSceneId) then
			self:cancelSceneReadyGuard("ignored_scene")

			return
		end

		if tickSceneId ~= nil then
			self.sceneReadyGuardSceneId = tickSceneId
		end

		self:dumpSceneReadyBlockers(self.sceneReadyGuardSceneId, "SceneReadyGuard")
	end)
end

function SceneAdapter:getSceneReadyGuardSceneId(sceneId)
	if sceneId ~= nil then
		return sceneId
	end

	if self.sceneReadyGuardSceneId ~= nil then
		return self.sceneReadyGuardSceneId
	end

	if self.targetSceneId ~= nil then
		return self.targetSceneId
	end

	return self.curScene and self.curScene.sceneId or nil
end

function SceneAdapter:isSceneReadyGuardIgnored(sceneId)
	local curSceneId = self.curScene and self.curScene.sceneId or nil

	return sceneId == ClientConst.SCENE_LOGIN_ID or curSceneId == ClientConst.SCENE_LOGIN_ID
end

function SceneAdapter:cancelSceneReadyGuard(reason)
	if self.sceneReadyGuardTimer then
		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("[@airfeng][loading] SceneReady blocked guard end: sceneId=%s, reason=%s.", tostring(self.sceneReadyGuardSceneId), tostring(reason))
		end

		TimerManager.removeTimer(self.sceneReadyGuardTimer)

		self.sceneReadyGuardTimer = nil
	end

	self.sceneReadyGuardSceneId = nil
end

function SceneAdapter:dumpSceneReadyBlockers(sceneId, source)
	if not LoggerManager.checkLogger(LoggerConst.WARN) then
		return
	end

	local waitEntsCount = 0
	local waitEntsPreview = {}

	for entId, isWaiting in pairs(self.waitEnts or EMPTY_TABLE) do
		if isWaiting then
			waitEntsCount = waitEntsCount + 1

			if #waitEntsPreview < 10 then
				waitEntsPreview[#waitEntsPreview + 1] = tostring(entId)
			end
		end
	end

	local loading = pg.game and pg.game.loading or nil
	local loadingFinished = loading and loading:isFinished()
	local loadingProgress = loading and loading:getProgress() or nil
	local context = loading and loading.current or nil
	local loadingSceneId = context and context.sceneId or nil
	local request = context and context.resourceTask and context.resourceTask.request or nil
	local loadingRequest = context and context.loadingSceneTask and context.loadingSceneTask.request or nil
	local requestProgress = request and request.progress or nil
	local loadingRequestProgress = loadingRequest and loadingRequest.progress or nil
	local requestDone

	if request then
		requestDone = request.isDone
	end

	local loadingRequestDone

	if loadingRequest then
		loadingRequestDone = loadingRequest.isDone
	end

	local curSpaceSceneId = self.curSpace and self.curSpace.sceneId or nil
	local curSceneId = self.curScene and self.curScene.sceneId or nil

	logger:warn("[@airfeng][loading] SceneReady blocked: source=%s, sceneId=%s, curSpace=%s, curSpaceSceneId=%s, curSceneId=%s, waitLoadAddedSceneId=%s, waitLoadSeamlessSceneId=%s, loadingFinished=%s, loadingProgress=%s, loadingSceneId=%s, requestProgress=%s, requestDone=%s, loadingRequestProgress=%s, loadingRequestDone=%s, voxelReady=%s, waitEntsCount=%d, waitEnts=%s.", tostring(source), tostring(sceneId), tostring(self.curSpace ~= nil), tostring(curSpaceSceneId), tostring(curSceneId), tostring(self.waitLoadAddedSceneId), tostring(self.waitLoadSeamlessSceneId), tostring(loadingFinished == true), tostring(loadingProgress), tostring(loadingSceneId), tostring(requestProgress), tostring(requestDone), tostring(loadingRequestProgress), tostring(loadingRequestDone), tostring(self.voxelReady == true), waitEntsCount, table.concat(waitEntsPreview, ","))
end

function SceneAdapter:isScreenPlaying()
	return pg.global.ui:checkUIOpen(UIConst.UI_ID_BLACK_SCREEN) or pg.global.ui:checkUIOpen(UIConst.UI_ID_WHITE_SCREEN)
end

SceneAdapter.LOADING_DEFER_SCENE = "scene"
SceneAdapter.LOADING_DEFER_GUARD = "guard"

function SceneAdapter:markLoadingDeferredByScreen(source)
	if source == nil then
		source = self.exitLoadingGuardTimer and SceneAdapter.LOADING_DEFER_GUARD or SceneAdapter.LOADING_DEFER_SCENE
	end

	self.loadingDeferredByScreen = source
end

function SceneAdapter:resumeLoadingPanelAfterScreen()
	local source = self.loadingDeferredByScreen

	if not source then
		return
	end

	self.loadingDeferredByScreen = false

	if self.isSceneReady then
		return
	end

	if source == SceneAdapter.LOADING_DEFER_GUARD then
		local panelId = self.curLoadingPanelId or SceneAdapter.DEFAULT_LOADING_PANEL_ID

		if pg.global.ui:checkUIOpen(panelId) then
			pg.global.ui:show(panelId)
		else
			pg.global.ui:open(panelId)
		end

		return
	end

	if pg.me == nil then
		return
	end

	local sceneId = self.targetSceneId or pg.me.sceneId

	if sceneId == nil then
		return
	end

	self:showLoadingPanel(sceneId)
end

function SceneAdapter:showLoadingPanel(sceneId)
	if self.curSpace and self.curSpace.cancelLoadingBlackScreen then
		self.curSpace:cancelLoadingBlackScreen()
	end

	self:cancelSceneRevealFrameCb()

	self.deferSceneReveal = false

	self:cancelExitLoadingGuard()

	if self.blackScreenId ~= 0 then
		return
	end

	if pg.me.clientFirstCreateFlag then
		return
	end

	if sceneId == ClientConst.SCENE_PVP_Combat then
		return
	end

	if self.lastScene ~= nil and Utils.getSpaceType(sceneId) == Const.SPACE_TYPE_NPC_DUEL then
		return
	end

	self.targetSceneId = sceneId

	local v = SceneData[sceneId] or {}
	local panelId = v.LoadingPanelId or SceneAdapter.DEFAULT_LOADING_PANEL_ID

	if self.curLoadingPanelId ~= panelId then
		self:hideLoadingPanel()

		self.curLoadingPanelId = panelId
	end

	if self:isScreenPlaying() then
		self:markLoadingDeferredByScreen()

		return
	end

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_TIPS) then
		pg.global.ui.tips:onStartOpenLoadingUI(panelId)
	end

	if pg.global.ui:checkUIOpen(panelId) then
		pg.global.ui:show(panelId)
	else
		pg.global.ui:open(panelId)
	end
end

function SceneAdapter:tryHideLoadingPanel()
	if not self.isSceneReady or self.deferSceneReveal or self.sceneRevealFrameCb or not pg.game.loading:isFinished() then
		return false
	end

	local space = self.curSpace

	if space and space:isPlayerDuel() and space:IsBeforeStatus(DungeonConst.STATUS.PLAYER_READY) then
		return false
	end

	self:hideLoadingPanel()

	return true
end

function SceneAdapter:hideLoadingPanel()
	self:cancelSceneRevealFrameCb()
	self:cancelExitLoadingGuard()

	self.loadingDeferredByScreen = false

	if self.blackScreenId ~= 0 then
		return
	end

	local panelId = self.curLoadingPanelId or SceneAdapter.DEFAULT_LOADING_PANEL_ID

	if panelId == SceneAdapter.DEFAULT_LOADING_PANEL_ID then
		pg.global.ui:hide(panelId)
	else
		pg.global.ui:close(panelId)
	end

	local space = self.curSpace

	if space then
		space:onHideLoadingPanel()
	end
end

function SceneAdapter:showExitLoadingGuard()
	if self.blackScreenId ~= 0 then
		return
	end

	if pg.me and pg.me.clientFirstCreateFlag then
		return
	end

	local panelId = SceneAdapter.DEFAULT_LOADING_PANEL_ID

	if self.curLoadingPanelId ~= panelId then
		self:hideLoadingPanel()

		self.curLoadingPanelId = panelId
	end

	if self:isScreenPlaying() then
		self:markLoadingDeferredByScreen(SceneAdapter.LOADING_DEFER_GUARD)
	elseif pg.global.ui:checkUIOpen(panelId) then
		pg.global.ui:show(panelId)
	else
		pg.global.ui:open(panelId)
	end

	self:cancelExitLoadingGuard()

	self.exitLoadingGuardTimer = TimerManager.addTimer(SceneAdapter.EXIT_LOADING_GUARD_TIME, function()
		self.exitLoadingGuardTimer = nil

		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("exit loading guard timeout, force hide loading panel")
		end

		self:hideLoadingPanel()
	end)
end

function SceneAdapter:cancelExitLoadingGuard()
	if self.exitLoadingGuardTimer then
		TimerManager.removeTimer(self.exitLoadingGuardTimer)

		self.exitLoadingGuardTimer = nil
	end
end

function SceneAdapter:getLoadingProgress()
	local context = pg.game.loading.current
	local request = context and context.resourceTask and context.resourceTask.request

	if request ~= nil then
		return request.progress
	end

	return 1
end

function SceneAdapter:registerScript(sceneId, clz)
	self.clzMap[sceneId] = clz
end

function SceneAdapter:isSceneValid()
	if FREE_WALK then
		return true
	end

	if not self.curSpace then
		return false
	end

	if self.waitLoadAddedSceneId ~= nil or self.waitLoadSeamlessSceneId ~= nil then
		return false
	end

	if not pg.game.loading:isFinished() then
		return false
	end

	if not self.voxelReady then
		return false
	end

	if not Utils.tableIsEmptyOrNil(self.waitEnts) then
		return false
	end

	return true
end

function SceneAdapter:markWaitEntity(id, isLoading)
	if not id then
		return
	end

	if isLoading then
		if self:isSceneValid() then
			return
		end

		self.waitEnts[id] = true
	elseif self.waitEnts[id] then
		self.waitEnts[id] = nil

		if not self.isSceneReady then
			local sceneId = self.curScene and self.curScene.sceneId or self.targetSceneId
			local sceneReady = self:isSceneValid()

			if not sceneReady then
				self:startSceneReadyGuard(sceneId, "WaitEntity")
			end

			if sceneReady then
				self:onSceneReady()
			end
		end
	end
end

function SceneAdapter:loadAdditiveScene(sceneId, callback)
	local levelName = ClientUtils.getSceneName(sceneId)
	local request = pg.global.resMgr:LoadLevel(sceneId, levelName, true)

	function request.loadedCallback(isSucc)
		if not isSucc then
			if LoggerManager.checkLogger(LoggerConst.ERROR) then
				logger:error("Failed to load level", levelName)
			end

			return
		end

		if callback then
			callback()
		end

		local params = self.additiveScene[sceneId]

		if params and params.finishedCb then
			params.finishedCb()
		end
	end

	self.additiveScene[sceneId] = {
		request = request
	}
end

function SceneAdapter:setAdditiveSceneLoadedCb(sceneId, callback)
	local params = self.additiveScene[sceneId]

	if params == nil then
		return false
	end

	params.finishedCb = callback
end

function SceneAdapter:checkAdditiveSceneLoaded(sceneId)
	local params = self.additiveScene[sceneId]

	if params == nil or params.request == nil then
		return false
	end

	return params.request.isDone
end

function SceneAdapter:unloadAdditiveScene(sceneId)
	self.additiveScene[sceneId] = nil
end

function SceneAdapter:getOrRegisterScript(sceneId)
	if not sceneId then
		return nil
	end

	local sceneClz = self.clzMap[sceneId]

	if sceneClz then
		return sceneClz
	end

	local v = SceneData[sceneId]

	if v == nil then
		return nil
	end

	local scenesPath = "GameApp.Scenes."
	local moduleName = v.script or "DefaultScene"
	local clz = require(scenesPath .. moduleName)

	self:registerScript(sceneId, clz)

	return clz
end

function SceneAdapter:checkHideRedDot()
	if self.curScene == nil then
		return false
	end

	return self.curScene:isHideRedDot()
end

function SceneAdapter:onStreamLoadCallback()
	return
end

function SceneAdapter:onStreamTeleCallback()
	return
end

return SceneAdapter
