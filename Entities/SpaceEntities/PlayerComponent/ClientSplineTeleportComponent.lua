-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientSplineTeleportComponent.lua

local Class = require("Core.Framework.Class")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Utils = require("Common.Utils.Utils")
local Time = require("Core.Common.Time")
local VolumeConfigData = require("Data.volume_config_data")
local BlackScreenData = require("Data.black_screen_data")
local UIConst = require("Const.UIConst")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local SceneUtils = require("Common.Utils.SceneUtils")
local SplineTeleportUtils = require("Common.Utils.SplineTeleportUtils")
local logger = LoggerManager.getLogger("ClientSplineTeleportComponent")
local SPLINE_TELEPORT_HUD_HIDE_REASON = "SplineTeleport"
local SPLINE_TELEPORT_CHECK_INTERVAL = 0.1
local ClientSplineTeleportComponent = Class.Component("ClientSplineTeleportComponent")

function ClientSplineTeleportComponent:_isSameSplineTeleportRequest(a, b)
	return a.requestId == b.requestId and a.sceneId == b.sceneId and a.spaceId == b.spaceId and a.areaId == b.areaId
end

function ClientSplineTeleportComponent:_logSplineTeleportError(payload, reason)
	if LoggerManager.checkLogger(LoggerConst.ERROR) then
		logger:error("SplineTeleport player=%s requestId=%s sceneId=%s spaceId=%s areaId=%s reason=%s", tostring(self.id), tostring(table.safe_get(payload, "requestId")), tostring(table.safe_get(payload, "sceneId")), tostring(table.safe_get(payload, "spaceId")), tostring(table.safe_get(payload, "areaId")), tostring(reason))
	end
end

function ClientSplineTeleportComponent:ctor()
	self._splineTeleportRequest = nil
	self._splineTeleportLastSeenRequestId = 0
	self._splineTeleportGeneration = 0
	self._splineTeleportEffectCancel = nil
	self._splineTeleportAckSent = false
	self._splineTeleportDisposed = false
	self._splineTeleportVolumeEffect = nil
	self._splineTeleportBlackEffect = nil
	self._splineTeleportEnteredAreas = {}
	self._splineTeleportDangerAreas = {}
	self._splineTeleportLastReportedAreas = nil
	self._splineTeleportUIHidden = false
	self._splineTeleportAppliedHidden = nil
	self._splineTeleportAppliedHudCtrl = nil
	self._splineTeleportAppliedTipsCtrl = nil
	self._splineTeleportNextCheckTime = 0
end

function ClientSplineTeleportComponent:_forceSplineTeleportCheck()
	self._splineTeleportNextCheckTime = 0
end

function ClientSplineTeleportComponent:_setSplineTeleportUIHidden(hidden)
	self._splineTeleportUIHidden = hidden

	self:syncSplineTeleportUIState()
end

function ClientSplineTeleportComponent:syncSplineTeleportUIState()
	local ui = pg.global.ui

	if not ui then
		return
	end

	local hudCtrl = ui:tryGetCtrlByUid(UIConst.UI_ID_HUD_V2)
	local hidden = self._splineTeleportUIHidden

	if hudCtrl and hudCtrl.setUIHide and (hudCtrl ~= self._splineTeleportAppliedHudCtrl or hidden ~= self._splineTeleportAppliedHidden) then
		hudCtrl:setUIHide(SPLINE_TELEPORT_HUD_HIDE_REASON, self._splineTeleportUIHidden)
	end

	local tipsCtrl = ui:tryGetCtrlByUid(UIConst.UI_ID_TIPS)

	if tipsCtrl and tipsCtrl.setShortCutKeyVisibleByFlag and (tipsCtrl ~= self._splineTeleportAppliedTipsCtrl or hidden ~= self._splineTeleportAppliedHidden) then
		tipsCtrl:setShortCutKeyVisibleByFlag(TipAreaConst.TipItemFlag.ItemFlag_SplineTeleport, not self._splineTeleportUIHidden)
	end

	self._splineTeleportAppliedHidden = hidden
	self._splineTeleportAppliedHudCtrl = hudCtrl
	self._splineTeleportAppliedTipsCtrl = tipsCtrl
end

function ClientSplineTeleportComponent:onEnterSpace()
	self:clearSplineTeleportAreaDetection(false)
	self:_clearSplineTeleportEffect("enter_space")
end

function ClientSplineTeleportComponent:onLeaveSpace()
	self:clearSplineTeleportAreaDetection(false)
	self:_clearSplineTeleportEffect("leave_space")
end

function ClientSplineTeleportComponent:onLoseServer()
	self._splineTeleportLastReportedAreas = nil

	self:_clearSplineTeleportEffect("server_lost")
end

function ClientSplineTeleportComponent:EVENT_PostReload()
	SplineTeleportUtils.clearCache()
end

function ClientSplineTeleportComponent:destroy()
	self._splineTeleportDisposed = true

	self:clearSplineTeleportAreaDetection(false)
	self:_clearSplineTeleportEffect("destroy")
end

function ClientSplineTeleportComponent:_getSplineTeleportAreaKey(dataSceneId, areaId)
	return tostring(dataSceneId) .. ":" .. tostring(areaId)
end

function ClientSplineTeleportComponent:_resolveEnteredSplineTeleportArea(areaId)
	local space = self.space
	local areaData = space and space.runtimeAreas and space.runtimeAreas[areaId]

	if not areaData or areaData.enable == false or not Utils.isTable(areaData.splineTeleport) or space:getAreaData(areaId) ~= areaData then
		return nil
	end

	local mainSceneId = SceneUtils.getMainSceneId(space.sceneId)
	local mainAreas = SceneUtils.getSceneAreaData(mainSceneId, space.id)
	local dataSceneId

	if mainAreas and mainAreas[areaId] == areaData then
		dataSceneId = mainSceneId
	elseif mainSceneId ~= space.sceneId then
		local sceneAreas = SceneUtils.getSceneAreaData(space.sceneId, space.id)

		if sceneAreas and sceneAreas[areaId] == areaData then
			dataSceneId = space.sceneId
		end
	end

	if dataSceneId == nil then
		return nil
	end

	local valid, reason = SplineTeleportUtils.validateConfig(areaData)

	if not valid then
		self:_logSplineTeleportError({
			sceneId = space.sceneId,
			spaceId = space.id,
			areaId = areaId
		}, reason)

		return nil
	end

	return {
		areaId = areaId,
		dataSceneId = dataSceneId,
		areaData = areaData
	}
end

function ClientSplineTeleportComponent:onEnterSplineTeleportArea(areaId)
	if self._splineTeleportDisposed or self ~= pg.me then
		return
	end

	self:_forceSplineTeleportCheck()

	self._splineTeleportEnteredAreas[areaId] = self:_resolveEnteredSplineTeleportArea(areaId)
end

function ClientSplineTeleportComponent:onExitSplineTeleportArea(areaId)
	self:_forceSplineTeleportCheck()

	self._splineTeleportEnteredAreas[areaId] = nil

	local danger = self._splineTeleportDangerAreas

	for key, entry in pairs(danger) do
		if entry.areaId == areaId then
			danger[key] = nil
		end
	end

	local request = self._splineTeleportRequest

	if request and request.areaId == areaId then
		self:_clearSplineTeleportEffect("area_left", self._splineTeleportAckSent)
	end

	self:_reportSplineTeleportDangerAreas()
end

function ClientSplineTeleportComponent:tick(deltaTime)
	if self._splineTeleportDisposed or self ~= pg.me or self.destroyed or self.isDestroyed or self.isLeavingSpace or not self.space then
		return
	end

	local nowTime = Time.realtimeSinceStartup

	if nowTime < (self._splineTeleportNextCheckTime or 0) then
		return
	end

	self._splineTeleportNextCheckTime = nowTime + SPLINE_TELEPORT_CHECK_INTERVAL

	local dangerous = {}
	local runtimeAreas = self.space.runtimeAreas or {}
	local point = self:getPosition()

	for areaId, entry in pairs(self._splineTeleportEnteredAreas) do
		local areaData = entry.areaData

		if runtimeAreas[areaId] ~= areaData or areaData.enable == false or not Utils.isTable(areaData.splineTeleport) then
			self._splineTeleportEnteredAreas[areaId] = nil
		elseif not SplineTeleportUtils.isInsideCorridors(areaData.splineTeleport.corridors, point) then
			dangerous[self:_getSplineTeleportAreaKey(entry.dataSceneId, areaId)] = entry
		end
	end

	self._splineTeleportDangerAreas = dangerous

	self:_setSplineTeleportUIHidden(next(dangerous) ~= nil)

	local request = self._splineTeleportRequest

	if request and not dangerous[self:_getSplineTeleportAreaKey(request.dataSceneId or request.sceneId, request.areaId)] then
		self:_clearSplineTeleportEffect("area_safe", self._splineTeleportAckSent)
	end

	self:_reportSplineTeleportDangerAreas()
end

function ClientSplineTeleportComponent:_reportSplineTeleportDangerAreas()
	if self._splineTeleportDisposed or self ~= pg.me or self.destroyed or self.isDestroyed or self.isLeavingSpace or not self.space or self:isServerLost() then
		return
	end

	local dangerous, previous = self._splineTeleportDangerAreas, self._splineTeleportLastReportedAreas
	local changed = previous == nil

	for key in pairs(dangerous) do
		if not previous or not previous[key] then
			changed = true

			break
		end
	end

	if not changed then
		for key in pairs(previous) do
			if not dangerous[key] then
				changed = true

				break
			end
		end
	end

	if not changed then
		return
	end

	local entries, reported = {}, {}

	for key, entry in pairs(dangerous) do
		entries[#entries + 1] = entry
		reported[key] = true
	end

	table.sort(entries, function(a, b)
		if a.dataSceneId ~= b.dataSceneId then
			return a.dataSceneId < b.dataSceneId
		end

		return a.areaId < b.areaId
	end)

	local areas = {}

	for _, entry in ipairs(entries) do
		local area = {
			areaId = entry.areaId
		}

		if entry.dataSceneId ~= self.space.sceneId then
			area.dataSceneId = entry.dataSceneId
		end

		areas[#areas + 1] = area
	end

	self._splineTeleportLastReportedAreas = reported

	self:serverMsg("RPC_CS_UpdateSplineTeleportAreas", {
		sceneId = self.space.sceneId,
		spaceId = self.space.id,
		areas = areas
	})
end

function ClientSplineTeleportComponent:clearSplineTeleportAreaDetection(notifyServer)
	self:_forceSplineTeleportCheck()

	self._splineTeleportEnteredAreas = {}
	self._splineTeleportDangerAreas = {}

	self:_setSplineTeleportUIHidden(false)

	if notifyServer then
		local request = self._splineTeleportRequest

		if request then
			self:_clearSplineTeleportEffect("area_detection_stopped", self._splineTeleportAckSent)
		end

		self:_reportSplineTeleportDangerAreas()
	else
		self._splineTeleportLastReportedAreas = nil
	end
end

function ClientSplineTeleportComponent:_isSplineTeleportContextValid(payload)
	if not Utils.isTable(payload) or self ~= pg.me or self._splineTeleportDisposed or self.destroyed or self.isDestroyed or self.isLeavingSpace or not self.space then
		return false
	end

	return payload.sceneId == self.space.sceneId and payload.spaceId == self.space.id
end

function ClientSplineTeleportComponent:_resolveSplineTeleportLocalConfig(payload)
	local dataSceneId = payload.dataSceneId

	if dataSceneId == nil then
		dataSceneId = payload.sceneId
	end

	local ok, config = pcall(function()
		if dataSceneId ~= payload.sceneId and dataSceneId ~= SceneUtils.getMainSceneId(payload.sceneId) then
			error("invalid_data_scene")
		end

		local areas = SceneUtils.getSceneAreaData(dataSceneId, payload.spaceId)
		local area = Utils.isTable(areas) and areas[payload.areaId]
		local source = Utils.isTable(area) and area.splineTeleport

		if not Utils.isTable(source) then
			error("local_area_config_missing")
		end

		local effectKey, blackScreenId = source.effectKey, source.blackScreenId

		if type(effectKey) ~= "string" and type(effectKey) ~= "number" then
			effectKey = nil
		end

		if blackScreenId ~= nil and type(blackScreenId) ~= "number" then
			blackScreenId = -1
		end

		return {
			dataSceneId = dataSceneId,
			effectKey = effectKey,
			blackScreenId = blackScreenId or 0
		}
	end)

	if not ok then
		self:_logSplineTeleportError(payload, "local_config_failed:dataSceneId=" .. tostring(dataSceneId) .. ":" .. tostring(config))

		return nil
	end

	return config
end

function ClientSplineTeleportComponent:RPC_SC_BeginSplineTeleport(payload)
	if not self:_isSplineTeleportContextValid(payload) then
		return
	end

	local current = self._splineTeleportRequest
	local dataSceneId = payload.dataSceneId

	if dataSceneId == nil then
		dataSceneId = payload.sceneId
	end

	if payload.requestId <= self._splineTeleportLastSeenRequestId then
		if current and payload.requestId == current.requestId and (not self:_isSameSplineTeleportRequest(current, payload) or current.dataSceneId ~= dataSceneId) then
			self:_logSplineTeleportError(payload, "begin_identity_conflict")
		end

		return
	end

	self._splineTeleportLastSeenRequestId = payload.requestId

	local key = self:_getSplineTeleportAreaKey(dataSceneId, payload.areaId)

	if self:isServerLost() or self._splineTeleportLastReportedAreas == nil or not self._splineTeleportDangerAreas[key] then
		return
	end

	self:_clearSplineTeleportEffect("replaced")

	if self._splineTeleportLastSeenRequestId ~= payload.requestId or not self:_isSplineTeleportContextValid(payload) then
		return
	end

	local request = {
		blackScreenId = 0,
		requestId = payload.requestId,
		sceneId = payload.sceneId,
		spaceId = payload.spaceId,
		areaId = payload.areaId,
		dataSceneId = dataSceneId
	}

	self._splineTeleportRequest = request

	local generation = self._splineTeleportGeneration
	local config = self:_resolveSplineTeleportLocalConfig({
		requestId = request.requestId,
		sceneId = request.sceneId,
		spaceId = request.spaceId,
		areaId = request.areaId,
		dataSceneId = dataSceneId
	})

	if self._splineTeleportRequest ~= request or self._splineTeleportGeneration ~= generation or not self:_isSplineTeleportContextValid(request) then
		return
	end

	if not config then
		self:_onSplineTeleportEffectComplete(request.requestId, generation)

		return
	end

	request.dataSceneId, request.effectKey, request.blackScreenId = config.dataSceneId, config.effectKey, config.blackScreenId

	local ok, cancel = pcall(self._playSplineTeleportScreenEffect, self, request.effectKey, function()
		self:_onSplineTeleportEffectComplete(request.requestId, generation)
	end)

	if not ok then
		self:_logSplineTeleportError(request, cancel)

		if self._splineTeleportRequest == request and self._splineTeleportGeneration == generation then
			self:_clearSplineTeleportEffect("effect_failed")
		end

		return
	end

	if type(cancel) == "function" then
		if self._splineTeleportRequest == request and self._splineTeleportGeneration == generation then
			self._splineTeleportEffectCancel = cancel
		else
			local cancelOk, err = pcall(cancel)

			if not cancelOk then
				self:_logSplineTeleportError(request, err)
			end
		end
	end
end

function ClientSplineTeleportComponent:RPC_SC_EndSplineTeleport(payload)
	if not self:_isSplineTeleportContextValid(payload) or type(payload.reason) ~= "string" then
		return
	end

	self._splineTeleportLastSeenRequestId = math.max(self._splineTeleportLastSeenRequestId, payload.requestId)

	local request = self._splineTeleportRequest

	if request and self:_isSameSplineTeleportRequest(request, payload) then
		self:_clearSplineTeleportEffect(payload.reason, true)
	end
end

function ClientSplineTeleportComponent:_resolveSplineTeleportVolumeConfig(effectKey)
	local volumeId = tonumber(effectKey)

	if not volumeId then
		self:_logSplineTeleportError(self._splineTeleportRequest, "invalid_volume_id:" .. tostring(effectKey))

		return nil
	end

	local config = VolumeConfigData[volumeId]

	if not Utils.isTable(config) or type(config.resId) ~= "string" or config.resId == "" then
		self:_logSplineTeleportError(self._splineTeleportRequest, "invalid_volume_config:" .. tostring(volumeId))

		return nil
	end

	return {
		volumeId = volumeId,
		priority = config.priority,
		resId = config.resId,
		lerpTime = config.lerpTime or -1
	}
end

function ClientSplineTeleportComponent:_playSplineTeleportScreenEffect(effectKey, onComplete)
	local config = self:_resolveSplineTeleportVolumeConfig(effectKey)

	if not config then
		onComplete()

		return nil
	end

	local cameraManager = pg.global.cameraMgr

	if not cameraManager then
		self:_logSplineTeleportError(self._splineTeleportRequest, "camera_manager_missing")

		return nil
	end

	local effect = {
		completed = false,
		accepted = false,
		released = false,
		cancelled = false,
		volumeId = config.volumeId,
		resId = config.resId,
		manager = cameraManager,
		onComplete = onComplete,
		request = self._splineTeleportRequest,
		generation = self._splineTeleportGeneration
	}

	self._splineTeleportVolumeEffect = effect

	local accepted = cameraManager:AddVolumeEffect(config.priority, config.resId, config.lerpTime, function()
		effect.completed = true

		self:_onSplineTeleportVolumeReady(effect)
	end)

	effect.accepted = accepted == true

	if not effect.accepted then
		effect.onComplete = nil

		if self._splineTeleportVolumeEffect == effect then
			self._splineTeleportVolumeEffect = nil
		end

		self:_logSplineTeleportError(effect.request, "volume_effect_not_accepted")

		return nil
	end

	if effect.cancelled then
		self:_releaseSplineTeleportVolumeEffect(effect)
	else
		self:_onSplineTeleportVolumeReady(effect)
	end

	return function()
		self:_releaseSplineTeleportVolumeEffect(effect)
	end
end

function ClientSplineTeleportComponent:_onSplineTeleportVolumeReady(effect)
	if not effect.accepted or not effect.completed or effect.cancelled or not effect.onComplete or self._splineTeleportVolumeEffect ~= effect or self._splineTeleportRequest ~= effect.request or self._splineTeleportGeneration ~= effect.generation or not self:_isSplineTeleportContextValid(effect.request) then
		return
	end

	local onComplete = effect.onComplete

	effect.onComplete = nil

	onComplete()
end

function ClientSplineTeleportComponent:_releaseSplineTeleportVolumeEffect(effect)
	if not effect then
		return
	end

	effect.cancelled = true
	effect.onComplete = nil

	if self._splineTeleportVolumeEffect == effect then
		self._splineTeleportVolumeEffect = nil
	end

	if effect.accepted and not effect.released then
		effect.released = true

		if effect.manager and effect.resId then
			effect.manager:DelVolumeEffect(effect.resId)
		end
	end
end

function ClientSplineTeleportComponent:_onSplineTeleportEffectComplete(requestId, generation)
	local request = self._splineTeleportRequest

	if not request or request.requestId ~= requestId or self._splineTeleportGeneration ~= generation or self._splineTeleportAckSent or not self:_isSplineTeleportContextValid(request) then
		return
	end

	self._splineTeleportAckSent = true

	self:_startSplineTeleportBlackTransition(request.blackScreenId)

	if self._splineTeleportRequest ~= request or self._splineTeleportGeneration ~= generation or not self:_isSplineTeleportContextValid(request) then
		return
	end

	self:serverMsg("RPC_CS_SplineTeleportEffectFinished", {
		requestId = request.requestId,
		sceneId = request.sceneId,
		spaceId = request.spaceId,
		areaId = request.areaId
	})
end

function ClientSplineTeleportComponent:_resolveSplineTeleportBlackScreen(blackScreenId)
	if blackScreenId == nil or blackScreenId == 0 then
		return nil
	end

	local config = BlackScreenData[blackScreenId]

	if not Utils.isTable(config) or config.type ~= 1 and config.type ~= 2 or config.autoCloseTime <= 0 then
		self:_logSplineTeleportError(self._splineTeleportRequest, "invalid_black_screen_config:" .. tostring(blackScreenId))

		return nil
	end

	return {
		id = blackScreenId,
		uid = config.type == 1 and UIConst.UI_ID_BLACK_SCREEN or UIConst.UI_ID_WHITE_SCREEN
	}
end

function ClientSplineTeleportComponent:_startSplineTeleportBlackTransition(blackScreenId)
	local request = self._splineTeleportRequest
	local effect
	local ok, err = pcall(function()
		local config = self:_resolveSplineTeleportBlackScreen(blackScreenId)

		if not config then
			return
		end

		local adapter = pg.global.ui

		if not adapter then
			self:_logSplineTeleportError(request, "black_ui_missing")

			return
		end

		local ctrl = adapter:tryGetCtrlByUid(config.uid)

		if adapter:checkUIOpen(config.uid) or ctrl and (ctrl._loadState == UIConst.LOAD_STATE.LOADING or ctrl._blurGatePending or ctrl.blackTimer ~= nil or ctrl._inloadUIScene) then
			self:_logSplineTeleportError(request, "black_ui_busy:" .. tostring(config.id))

			return
		end

		local openInfo = {
			autoCloseByConfig = true,
			notAutoCloseOnSceneLoaded = true,
			id = config.id,
			context = {}
		}

		effect = {
			cancelled = false,
			adapter = adapter,
			uid = config.uid,
			blackScreenId = config.id,
			openInfo = openInfo
		}
		self._splineTeleportBlackEffect = effect

		adapter:open(effect.uid, openInfo, function()
			self:_onSplineTeleportBlackScreenOpened(effect)
		end, function()
			self:_onSplineTeleportBlackScreenClosed(effect)
		end)

		if self._splineTeleportBlackEffect ~= effect or effect.cancelled then
			self:_onSplineTeleportBlackScreenOpened(effect)

			return
		end

		ctrl = adapter:tryGetCtrlByUid(effect.uid)

		if not ctrl or ctrl._openInfo ~= openInfo or not ctrl:checkUIOpen() then
			self._splineTeleportBlackEffect = nil
			effect.cancelled = true

			self:_logSplineTeleportError(request, "black_ui_not_accepted:" .. tostring(config.id))
		end
	end)

	if not ok then
		if effect and self._splineTeleportBlackEffect == effect then
			self:_cancelSplineTeleportBlackTransition()
		end

		self:_logSplineTeleportError(request, "black_start_failed:" .. tostring(err))
	end
end

function ClientSplineTeleportComponent:_onSplineTeleportBlackScreenOpened(effect)
	local ok, err = pcall(function()
		local ctrl = effect.adapter:tryGetCtrlByUid(effect.uid)
		local ownsUI = ctrl and ctrl._openInfo == effect.openInfo

		if self._splineTeleportBlackEffect ~= effect or effect.cancelled then
			if ownsUI then
				effect.adapter:closeImmediately(effect.uid)
			end

			return
		end

		if self._splineTeleportDisposed or self.destroyed or self.isDestroyed or self.isLeavingSpace or self ~= pg.me then
			self:_cancelSplineTeleportBlackTransition()
		elseif not ownsUI then
			self._splineTeleportBlackEffect = nil
			effect.cancelled = true
		end
	end)

	if not ok then
		if self._splineTeleportBlackEffect == effect then
			self:_cancelSplineTeleportBlackTransition()
		end

		self:_logSplineTeleportError(self._splineTeleportRequest, "black_open_callback_failed:" .. tostring(err))
	end
end

function ClientSplineTeleportComponent:_onSplineTeleportBlackScreenClosed(effect)
	effect.cancelled = true

	if self._splineTeleportBlackEffect == effect then
		self._splineTeleportBlackEffect = nil
	end
end

function ClientSplineTeleportComponent:_cancelSplineTeleportBlackTransition()
	local effect = self._splineTeleportBlackEffect

	if not effect then
		return
	end

	self._splineTeleportBlackEffect = nil
	effect.cancelled = true

	local ok, err = pcall(function()
		local ctrl = effect.adapter:tryGetCtrlByUid(effect.uid)

		if ctrl and ctrl._openInfo == effect.openInfo then
			effect.adapter:closeImmediately(effect.uid)
		end
	end)

	if not ok then
		self:_logSplineTeleportError(self._splineTeleportRequest, "black_cancel_failed:" .. tostring(err))
	end
end

function ClientSplineTeleportComponent:_clearSplineTeleportEffect(reason, preserveBlack)
	local request = self._splineTeleportRequest
	local cancel = self._splineTeleportEffectCancel

	self._splineTeleportGeneration = self._splineTeleportGeneration + 1
	self._splineTeleportEffectCancel = nil
	self._splineTeleportRequest = nil
	self._splineTeleportAckSent = false

	self:_forceSplineTeleportCheck()

	local effect = self._splineTeleportVolumeEffect

	if not preserveBlack then
		self:_cancelSplineTeleportBlackTransition()
	end

	if cancel then
		local ok, err = pcall(cancel)

		if not ok then
			self:_logSplineTeleportError(request, reason .. ":" .. tostring(err))
		end
	end

	self:_releaseSplineTeleportVolumeEffect(effect)
end

return ClientSplineTeleportComponent
