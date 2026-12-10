-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Feed\\FeedRevisit.lua

local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local ClientUtils = require("Utils.ClientUtils")
local CallbackHandler = require("Core.Common.CallbackHandler")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local DouyinRevisitFunctionData = require("Data.douyin_revisit_function_data")
local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("FeedRevisit")
local REVISIT_CHANNEL = 1
local REVISIT_SCENE_SUFFIX = "3041"
local REVISIT_REPORT_SCENE = 7001
local REPORT_DEADLINE_SECONDS = 30
local FeedRevisit = {
	requestId = 0
}

local function stopReportTimer()
	if FeedRevisit.reportTimer then
		TimerManager.removeTimer(FeedRevisit.reportTimer)

		FeedRevisit.reportTimer = nil
	end

	FeedRevisit.reportContext = nil
end

function FeedRevisit.reportOnce(requestId, reason, uiId)
	if requestId ~= FeedRevisit.requestId or FeedRevisit.reportedRequestId == requestId then
		return false
	end

	stopReportTimer()

	FeedRevisit.reportedRequestId = requestId

	pg.global.sdkManager:reportScene(REVISIT_REPORT_SCENE)
	FeedRevisit.logStage("report_sent", "pass", "scene=7001 reason=" .. tostring(reason) .. " elapsed=" .. tostring(Time.getTickSecond() - (FeedRevisit.reportStartedAt or Time.getTickSecond())) .. " uiId=" .. tostring(uiId))

	return true
end

function FeedRevisit.isRevisit(data)
	local scene = data and tostring(data.scene or "") or ""

	return data ~= nil and tonumber(data.feedGameChannel) == REVISIT_CHANNEL and string.sub(scene, -#REVISIT_SCENE_SUFFIX) == REVISIT_SCENE_SUFFIX
end

function FeedRevisit.hasPending()
	return FeedRevisit.pendingFunctionId ~= nil
end

function FeedRevisit.logStage(stage, result, detail)
	local level = result == "fail" and LoggerConst.WARN or LoggerConst.INFO

	if LoggerManager.checkLogger(level) then
		logger:log(level, "[DouyinRevisit] stage=%s result=%s requestId=%s functionId=%s %s", tostring(stage), tostring(result), tostring(FeedRevisit.requestId), tostring(FeedRevisit.activeFunctionId), tostring(detail or ""))
	end
end

function FeedRevisit.tryLogin()
	if not FeedRevisit.hasPending() then
		return false
	end

	local ui = pg and pg.global and pg.global.ui
	local ctrl = ui and ui:tryGetCtrlByUid(UIConst.UI_ID_LOGIN)

	if not pg or not pg.game or not ctrl or not ctrl.view or not ctrl:checkUIVisible() then
		return false
	end

	return ctrl:tryAutoLoginForRevisit()
end

function FeedRevisit:onTargetUIReady(requestId, uiId)
	local wasOpening = self.openingRequest and self.openingRequest.requestId == requestId

	if wasOpening then
		self.openingRequest = nil
	end

	if requestId ~= self.requestId then
		if wasOpening and self.hasPending() then
			self.tryOpen()
		end

		return
	end

	if self.reportedRequestId == requestId and not wasOpening then
		return
	end

	local ctrl = pg.global.ui:tryGetCtrlByUid(uiId)

	if not ctrl or not ctrl.view or not ctrl:checkUIOpen() then
		self.logStage("target_ui_loaded", "fail", "reason=ui_not_open uiId=" .. tostring(uiId))

		self.reportContext = nil

		return
	end

	if self.reportedRequestId == requestId then
		return
	end

	self.reportContext = {
		requestId = requestId,
		uiId = uiId
	}

	self.tryReport()
end

function FeedRevisit.tryReport()
	if not FeedRevisit.reportStartedAt or FeedRevisit.reportedRequestId == FeedRevisit.requestId then
		return false
	end

	local context = FeedRevisit.reportContext

	if context and context.requestId ~= FeedRevisit.requestId then
		FeedRevisit.reportContext = nil
		context = nil
	end

	if context then
		local ui = pg and pg.global and pg.global.ui
		local ctrl = ui and ui:tryGetCtrlByUid(context.uiId)

		if not ctrl or not ctrl.view or not ctrl:checkUIOpen() then
			FeedRevisit.logStage("target_ready", "fail", "reason=target_closed uiId=" .. tostring(context.uiId))

			FeedRevisit.reportContext = nil
		else
			local scene = pg.global.scene

			if FeedRevisit.isReady() and ctrl:checkUIVisible() and (not scene or not scene.deferSceneReveal and not scene.sceneRevealFrameCb and scene.blackScreenId == 0) and not ui:checkUIVisible(scene and scene.curLoadingPanelId or UIConst.UI_ID_LOADING) and not ui:checkUIVisible(UIConst.UI_ID_AVATAR_LOADING) and pg.game.loading:isFinished() then
				return FeedRevisit.reportOnce(context.requestId, "target_ready", context.uiId)
			end
		end
	end

	if Time.getTickSecond() - FeedRevisit.reportStartedAt >= REPORT_DEADLINE_SECONDS then
		local config = DouyinRevisitFunctionData[FeedRevisit.activeFunctionId]

		return FeedRevisit.reportOnce(FeedRevisit.requestId, "timeout_fallback", config and config.eventParam and config.eventParam[1])
	end

	return false
end

function FeedRevisit.onFocusIn(data, source)
	if not FeedRevisit.isRevisit(data) then
		return false
	end

	local detail = "source=" .. tostring(source or "focus") .. " scene=" .. tostring(data and data.scene) .. " channel=" .. tostring(data and data.feedGameChannel) .. " sdkFunctionId=" .. tostring(data and data.feedGameScene) .. " sdkChannel=" .. tostring(rawget(_G, "ClientConfigSDKChannelName"))
	local functionId = tonumber(data.feedGameScene)

	if functionId == nil or functionId <= 0 then
		FeedRevisit.logStage("launch_received", "fail", detail .. " reason=invalid_function_id")

		return false
	end

	local contentId = tostring(data.feedGameContentId or "")

	if functionId == FeedRevisit.activeFunctionId and contentId == FeedRevisit.activeContentId and (FeedRevisit.hasPending() or FeedRevisit.openingRequest or FeedRevisit.reportTimer) then
		if FeedRevisit.hasPending() then
			if FeedRevisit.isReady() then
				return FeedRevisit.tryOpen()
			end

			FeedRevisit.tryLogin()
		end

		return false
	end

	stopReportTimer()

	FeedRevisit.requestId = FeedRevisit.requestId + 1
	FeedRevisit.activeFunctionId = functionId
	FeedRevisit.activeContentId = contentId
	FeedRevisit.pendingFunctionId = functionId
	FeedRevisit.reportStartedAt = Time.getTickSecond()

	FeedRevisit.logStage("launch_received", "pass", detail)

	FeedRevisit.reportTimer = TimerManager.addRepeatTimer(0.1, FeedRevisit.tryReport)

	if FeedRevisit.isReady() then
		return FeedRevisit.tryOpen()
	end

	FeedRevisit.tryLogin()

	return false
end

function FeedRevisit.isReady()
	return FREE_WALK ~= true and pg ~= nil and pg.game ~= nil and pg.game.gameState == ClientConst.GS_PLAYGAME and pg.me ~= nil and pg.me.space ~= nil and pg.me.isInScene == true
end

function FeedRevisit.checkConditions(config)
	if config.condition == nil then
		return true
	end

	for _, conditionId in ipairs(config.condition) do
		if not ClientUtils.checkCondition(conditionId) then
			FeedRevisit.logStage("condition", "fail", "conditionId=" .. tostring(conditionId))

			return false
		end
	end

	return true
end

function FeedRevisit.tryOpen()
	local functionId = FeedRevisit.pendingFunctionId

	if functionId == nil or not FeedRevisit.isReady() then
		return false
	end

	if FeedRevisit.openingRequest then
		local previousCtrl = pg.global.ui:tryGetCtrlByUid(FeedRevisit.openingRequest.uiId)

		if previousCtrl and previousCtrl:checkUIOpen() then
			return false
		end

		FeedRevisit.openingRequest = nil
	end

	FeedRevisit.pendingFunctionId = nil

	local config = DouyinRevisitFunctionData[functionId]

	if config == nil then
		FeedRevisit.logStage("config", "fail", "reason=config_missing")

		return false
	end

	if not FeedRevisit.checkConditions(config) then
		return false
	end

	if config.eventType == "openUI" then
		local requestId = FeedRevisit.requestId
		local uiId = config.eventParam[1]

		FeedRevisit.openingRequest = {
			requestId = requestId,
			uiId = uiId
		}

		pg.me:doEventByData({
			config.eventType,
			config.eventParam
		}, {
			uiOpenCb = CallbackHandler(FeedRevisit, "onTargetUIReady", requestId, uiId)
		})

		local ctrl = pg.global.ui:tryGetCtrlByUid(uiId)
		local isOpen = ctrl and ctrl:checkUIOpen()

		if not isOpen and FeedRevisit.openingRequest and FeedRevisit.openingRequest.requestId == requestId then
			FeedRevisit.logStage("event_dispatched", "fail", "uiId=" .. tostring(uiId))

			FeedRevisit.openingRequest = nil
		end
	else
		pg.me:doEventByData({
			config.eventType,
			config.eventParam
		})
		FeedRevisit.reportOnce(FeedRevisit.requestId, "non_ui_event")
	end

	return true
end

function FeedRevisit.clear()
	stopReportTimer()

	FeedRevisit.requestId = FeedRevisit.requestId + 1
	FeedRevisit.pendingFunctionId = nil
	FeedRevisit.activeFunctionId = nil
	FeedRevisit.activeContentId = nil
	FeedRevisit.openingRequest = nil
	FeedRevisit.reportedRequestId = nil
	FeedRevisit.reportStartedAt = nil
end

return FeedRevisit
