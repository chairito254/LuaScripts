-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\ClientRacingDungeonBase.lua

local Class = require("Core.Framework.Class")
local ClientDungeon = require("Entities.SpaceEntities.ClientDungeon")
local DungeonConst = require("Common.Const.DungeonConst")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local AudioConst = require("Const.AudioConst")
local DialogueConst = require("Const.DialogueConst")
local UIConst = require("Const.UIConst")
local WorldRacingTrackData = require("Data.world_racing_track_data")
local RaceConfigData = require("Data.racing_config_data")
local Const = require("Common.Const.Const")
local SceneUtils = require("Common.Utils.SceneUtils")
local TargetUtils = require("GameApp.Target.TargetUtils")
local MessageName = require("Const.MessageName")
local ClientRacingDungeonBase = Class.Class("ClientRacingDungeonBase", ClientDungeon)
local emptyTable = {}

function ClientRacingDungeonBase:ctor(entityId)
	ClientRacingDungeonBase.super.ctor(self, entityId)

	self._worldRaceClientReadyReported = false
	self.racingGroundReady = false
	self.waitGroundReadySet = {}
end

function ClientRacingDungeonBase:init(createInfo)
	if not EnableBotTest then
		appFacade.abilityMgr:SetContinuousTrapDetectionEnabled(true)
	end

	self:_prepareLoadingBlackScreenReconnect()

	self._worldRaceClientReadyReported = false
	self.racingGroundReady = EnableBotTest == true
	self.waitGroundReadySet = {}
	self.racingStartSandboxId = nil
	self._worldRaceTrackShowcasePending = false

	local result = ClientRacingDungeonBase.super.init(self, createInfo)

	if pg.me and pg.me.space == self and pg.me.racingReadyed == 1 then
		self._worldRaceClientReadyReported = true
	end

	if self.racingGroundReady and self.status >= DungeonConst.STATUS.PLAYING then
		return result
	end

	local trackConfig = WorldRacingTrackData[self.trackId]
	local sandboxId = trackConfig and trackConfig.startSandboxId

	if type(sandboxId) ~= "number" or sandboxId <= 0 or sandboxId % 1 ~= 0 then
		self.logger:error("world race invalid startSandboxId, trackId=%s startSandboxId=%s", tostring(self.trackId), tostring(sandboxId))
	else
		self.racingStartSandboxId = sandboxId

		self:racingDungeonOnSandboxReady(self.sandboxes[sandboxId])
	end

	return result
end

function ClientRacingDungeonBase:onBeforeSceneLoad(createInfo)
	self.racingGroundReady = EnableBotTest == true or self.status >= DungeonConst.STATUS.PLAYING
end

function ClientRacingDungeonBase:registerWaitGroundReady(entity)
	self.waitGroundReadySet[entity] = true
end

function ClientRacingDungeonBase:unregisterWaitGroundReady(entity)
	self.waitGroundReadySet[entity] = nil
end

function ClientRacingDungeonBase:racingDungeonOnSandboxReady(sandbox)
	if self.racingGroundReady or self.isDestroyed or not sandbox then
		return
	end

	if sandbox.id ~= self.racingStartSandboxId or self.sandboxes[sandbox.id] ~= sandbox then
		return
	end

	if not sandbox.enabled or sandbox.ready ~= true then
		return
	end

	self.racingGroundReady = true

	local waiting = self.waitGroundReadySet

	self.waitGroundReadySet = {}

	for entity, _ in pairs(waiting) do
		if not entity.isDestroyed and entity.space == self then
			entity:onRogueGroundReady()
		end
	end

	if self._worldRaceTrackShowcasePending then
		self:onWorldRaceTrackShowcaseFinished()
	end
end

function ClientRacingDungeonBase:racingDungeonGetMode()
	return WorldRaceDungeonConst.MODE.UNKNOWN
end

function ClientRacingDungeonBase:onWorldRaceCakePicked()
	if self.status == DungeonConst.STATUS.PLAYING and self._worldRaceCakeTipPending == nil then
		self._worldRaceCakeTipPending = true

		facade:sendMsgToUI(MessageName.WORLD_RACE_GOLD_COIN_PICKED)
	end
end

function ClientRacingDungeonBase:hasPendingWorldRaceCakeTip()
	return self._worldRaceCakeTipPending == true
end

function ClientRacingDungeonBase:markWorldRaceCakeTipShown()
	self._worldRaceCakeTipPending = false
end

function ClientRacingDungeonBase:refreshWorldRaceFinishMark(forceHide)
	local map = pg.game and pg.game.map

	if not map then
		return
	end

	local me = pg.me
	local isInRaceSpace = pg.space == self and me and me.space == self
	local show = not forceHide and isInRaceSpace and self.status == DungeonConst.STATUS.PLAYING

	if show and self.isWorldRacePlayerFinished then
		show = not self:isWorldRacePlayerFinished(me.id)
	end

	local markId = self._worldRaceFinishMarkId

	if markId then
		local mark = map.tempMarkPointData[markId]

		if not mark then
			map:unStoreTrackMarks(markId)
			map:removeTempMark(self.sceneId, markId)
		elseif mark == self._worldRaceFinishMark then
			if show then
				return
			end

			map:unStoreTrackMarks(markId)
			map:removeTempMark(self.sceneId, markId)
		end

		self._worldRaceFinishMarkId = nil
		self._worldRaceFinishMark = nil
	end

	if not show then
		return
	end

	local trackConfig = WorldRacingTrackData[self.trackId]

	if not trackConfig or not trackConfig.trackTarget then
		return
	end

	local routePoints = SceneUtils.getSceneWorldRaceRoutePointGroupData(self.sceneId, self.trackId) or emptyTable

	for _, point in pairs(routePoints) do
		if point.routePointRole == WorldRaceDungeonConst.ROUTE_POINT_ROLE.FINISH then
			local pos = point.position
			local icon = TargetUtils.getTargetIcon(trackConfig.trackTarget)

			markId = trackConfig.trackTarget
			self._worldRaceFinishMarkId = markId

			map:addOrUpdateTempMark(self.sceneId, pos[1], pos[2], pos[3], markId, Const.MAP_MARK_TRACE, {
				replaceIcon = icon
			})

			self._worldRaceFinishMark = map.tempMarkPointData[markId]

			map:storeTrackMarks(markId, self.sceneId, Const.MAP_MARK_TRACE, pos, icon)
			map:manualTraceQuestMark(Const.MAP_MARK_TRACE, markId, false)

			return
		end
	end
end

function ClientRacingDungeonBase:onStatusChange(old, new)
	ClientRacingDungeonBase.super.onStatusChange(self, old, new)
	self:refreshWorldRaceFinishMark()

	if pg.me and pg.me.space == self then
		pg.me:refreshWorldRaceTransformBgm()
	end
end

function ClientRacingDungeonBase:hasTrackShowcaseFinished()
	return self._worldRaceClientReadyReported == true or pg.me and pg.me.racingReadyed == 1
end

function ClientRacingDungeonBase:needShowBlackScreenBeforeHideLoading()
	if pg.me and self:isSingleRacingDungeon() and self.racingRetryUid == pg.me.uid then
		return false
	end

	return EnableBotTest ~= true and pg.space == self and pg.me ~= nil and pg.me.space == self and not self:hasTrackShowcaseFinished() and (self.status == DungeonConst.STATUS.INIT or self.status == DungeonConst.STATUS.PLAYER_READY)
end

function ClientRacingDungeonBase:_closeLoadingBlackScreenContext(context)
	local ui = pg.global and pg.global.ui
	local screen = ui and ui.blackScreen

	if not screen or not screen._openInfo or screen._openInfo.context ~= context then
		return
	end

	if screen.view then
		screen:startCloseScreen(0)
	else
		ui:closeImmediately(UIConst.UI_ID_BLACK_SCREEN)
	end
end

function ClientRacingDungeonBase:cancelLoadingBlackScreen()
	local context = self._loadingBlackScreenContext

	if not context then
		return
	end

	self._loadingBlackScreenContext = nil
	context.onReady = nil

	self:_closeLoadingBlackScreenContext(context)
end

function ClientRacingDungeonBase:_prepareLoadingBlackScreenReconnect()
	local context = self._loadingBlackScreenContext
	local sceneAdapter = pg.global and pg.global.scene

	if not self.firstCreate or not context or not context.onReady or not sceneAdapter or sceneAdapter.curSpace ~= self or sceneAdapter.curScene ~= context.scene or not sceneAdapter.isSceneReady then
		self:cancelLoadingBlackScreen()

		return
	end

	context.reconnecting = true

	self:_closeLoadingBlackScreenContext(context)
end

function ClientRacingDungeonBase:completeLoadingBlackScreenAfterReconnect()
	local context = self._loadingBlackScreenContext

	if not context or not context.reconnecting then
		return
	end

	if pg.space ~= self or not pg.me or pg.me.space ~= self then
		self:cancelLoadingBlackScreen()

		return
	end

	context.reconnecting = nil

	self:_completeLoadingBlackScreenWait(context, true)
end

function ClientRacingDungeonBase:_completeLoadingBlackScreenWait(context, closeScreen)
	if self._loadingBlackScreenContext ~= context or context.reconnecting then
		return
	end

	local onReady = context.onReady

	context.onReady = nil

	if closeScreen then
		self:cancelLoadingBlackScreen()
	end

	local sceneAdapter = pg.global and pg.global.scene

	if onReady and sceneAdapter and sceneAdapter.curSpace == self and sceneAdapter.curScene == context.scene and sceneAdapter.isSceneReady then
		onReady()
	end
end

function ClientRacingDungeonBase:tryShowBlackScreenBeforeHideLoading(onReady)
	if not self:needShowBlackScreenBeforeHideLoading() then
		return false
	end

	local ui = pg.global and pg.global.ui
	local sceneAdapter = pg.global and pg.global.scene

	if not ui or not sceneAdapter or ui:checkUIOpen(UIConst.UI_ID_BLACK_SCREEN) then
		return false
	end

	self:cancelLoadingBlackScreen()

	local context = {
		onReady = onReady,
		scene = sceneAdapter.curScene
	}

	self._loadingBlackScreenContext = context

	ui:open(UIConst.UI_ID_BLACK_SCREEN, {
		maxDuration = 15,
		blendTime = 0,
		notAutoCloseOnSceneLoaded = true,
		autoCloseByConfig = false,
		isDialogueGraph = true,
		context = context,
		chatType = DialogueConst.ChatType.BLACK_SCREEN
	}, function()
		if self._loadingBlackScreenContext ~= context then
			self:_closeLoadingBlackScreenContext(context)

			return
		end

		if context.reconnecting then
			return
		end

		local sceneAdapter = pg.global and pg.global.scene

		if not sceneAdapter or sceneAdapter.curSpace ~= self or sceneAdapter.curScene ~= context.scene or not sceneAdapter.isSceneReady then
			self:cancelLoadingBlackScreen()

			return
		end

		if not self:needShowBlackScreenBeforeHideLoading() then
			self:_completeLoadingBlackScreenWait(context, true)

			return
		end

		local screen = ui.blackScreen

		if not screen or not screen.view or not screen._openInfo or screen._openInfo.context ~= context then
			self:_completeLoadingBlackScreenWait(context, true)

			return
		end

		self:_completeLoadingBlackScreenWait(context, false)
	end, function()
		if self._loadingBlackScreenContext ~= context or context.reconnecting then
			return
		end

		self:_completeLoadingBlackScreenWait(context, false)

		if self._loadingBlackScreenContext == context then
			self._loadingBlackScreenContext = nil
		end
	end)

	return true
end

function ClientRacingDungeonBase:racingDungeonRestoreTrackShowcaseFinished()
	if not pg.me or pg.me.space ~= self or pg.me.racingReadyed ~= 1 then
		return
	end

	self._worldRaceClientReadyReported = true

	if self.status >= DungeonConst.STATUS.COUNT_DONW then
		self:racingDungeonStopWaitingBgm()
	else
		self:racingDungeonPlayWaitingBgm()
	end

	if self._refreshWorldRaceReadyTips then
		self:_refreshWorldRaceReadyTips()
	end
end

function ClientRacingDungeonBase:racingDungeonPlayWaitingBgm()
	if self.isDestroyed or not pg.me or pg.me.space ~= self then
		return
	end

	if self.status ~= DungeonConst.STATUS.INIT and self.status ~= DungeonConst.STATUS.PLAYER_READY then
		return
	end

	local bgmEvent = RaceConfigData.RACE_WAIT_TO_START_BGM

	if bgmEvent == nil or bgmEvent == "" then
		return
	end

	pg.game.audio:playBgmByLevel("WorldRaceWaiting", bgmEvent, AudioConst.BgmPriority.Level)
end

function ClientRacingDungeonBase:racingDungeonStopWaitingBgm()
	pg.game.audio:stopBgmByLevel("WorldRaceWaiting")
end

function ClientRacingDungeonBase:racingDungeonPlayBgm()
	if not pg.game or not pg.game.audio then
		return
	end

	local trackConfig = WorldRacingTrackData[self.trackId]
	local bgmEvent = trackConfig and trackConfig.trackBgm

	if bgmEvent == nil or bgmEvent == "" then
		return
	end

	pg.game.audio:playBgmByLevel(WorldRaceDungeonConst.BGM_REASON_KEY, bgmEvent, AudioConst.BgmPriority.Level, true)
end

function ClientRacingDungeonBase:racingDungeonStopBgm()
	if not pg.game or not pg.game.audio then
		return
	end

	self:racingDungeonStopWaitingBgm()
	pg.game.audio:stopBgmByLevel(WorldRaceDungeonConst.BGM_REASON_KEY)
end

function ClientRacingDungeonBase:onStatusCountDown(params)
	ClientRacingDungeonBase.super.onStatusCountDown(self, params)
	self:racingDungeonStopWaitingBgm()
end

function ClientRacingDungeonBase:onStatusPlaying(params)
	ClientRacingDungeonBase.super.onStatusPlaying(self, params)
	self:racingDungeonStopWaitingBgm()
	self:racingDungeonPlayBgm()
end

function ClientRacingDungeonBase:onStatusReward(params)
	ClientRacingDungeonBase.super.onStatusReward(self, params)
	self:racingDungeonStopWaitingBgm()
end

function ClientRacingDungeonBase:onStatusClosed(params)
	ClientRacingDungeonBase.super.onStatusClosed(self, params)
	self:racingDungeonStopBgm()
end

function ClientRacingDungeonBase:onWorldRaceTrackShowcaseFinished()
	self:racingDungeonPlayWaitingBgm()

	if self:hasTrackShowcaseFinished() or pg.space ~= self or not pg.me or not pg.me.reportWorldRaceClientReady then
		return false
	end

	self._worldRaceTrackShowcasePending = true

	if self.racingGroundReady ~= true then
		return false
	end

	self._worldRaceTrackShowcasePending = false
	self._worldRaceClientReadyReported = true

	pg.me:reportWorldRaceClientReady()

	return true
end

function ClientRacingDungeonBase:destroy()
	self:refreshWorldRaceFinishMark(true)
	self:racingDungeonStopWaitingBgm()

	if pg.me and pg.me.space == self then
		pg.me:stopWorldRaceTransformBgm()
	end

	self:cancelLoadingBlackScreen()

	if not EnableBotTest and pg.space == self then
		appFacade.abilityMgr:SetContinuousTrapDetectionEnabled(false)
	end

	self.waitGroundReadySet = {}
	self.racingStartSandboxId = nil
	self._worldRaceClientReadyReported = nil

	ClientRacingDungeonBase.super.destroy(self)
end

return ClientRacingDungeonBase
