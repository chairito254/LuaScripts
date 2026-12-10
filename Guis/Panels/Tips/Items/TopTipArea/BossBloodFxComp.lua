-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\TopTipArea\\BossBloodFxComp.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local TimerManager = require("Core.Timer.TimerManager")
local SysConfigData = require("Data.sys_config_data")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local UIConst = require("Const.UIConst")
local RectUtil = require("Guis.Panels.Tips.Items.TopTipArea.BossTitleRectUtil")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIObjectPool = require("Utils.UIObjectPool")
local Prof = require("Guis.Panels.Tips.Items.TopTipArea.BossTitleProfiler")
local logger = LoggerManager.getLogger("BossBloodFxComp")
local AnimationHelper = CS.FunPlus.WorldX.Utils.AnimationHelper
local DoTweenAnimMgr = DoTweenAnimMgr
local HP_FX_RETRACT_TWEEN_ID = "bossHpFxRetract"
local BLOOD_FX_POOL_SIZE = 4
local UNLOCK_FX_TWEEN_SECOND = 0.3
local BOSS_HP_HUD_BLOOD_VX_TIME_LIMIT = 15
local SHAKE_FXVX_ANI_INVOKE_INDEX = CS.XGUI.EInvokeTime.Custom2
local BLOOD_FXVX_CUSTOM2 = CS.XGUI.EInvokeTime.Custom2
local BLOOD_FXVX_CUSTOM3 = CS.XGUI.EInvokeTime.Custom3
local BLOOD_FXVX_CUSTOM4 = CS.XGUI.EInvokeTime.Custom4
local BLOOD_FXVX_CUSTOM5 = CS.XGUI.EInvokeTime.Custom5
local BLOOD_BREAK_FXVX_ANI_DURATION = 0.2
local BLOOD_BREAK_FXVX_ANI_INVOKE_INDEX = CS.XGUI.EInvokeTime.Custom1
local STATE_BREAK = UIConst.BLOOD_BREAK_STATE.STATE_BREAK
local STATE_BREAK_RECOVER = UIConst.BLOOD_BREAK_STATE.STATE_BREAK_RECOVER
local BLOOD_HP_FADE = "$VX_Node_HUD_HP_BOSS_FakeHp.prefab"
local CROSS_BAR_FULL_FADE_FX_PRELOAD_COUNT = 5
local CROSS_BAR_FULL_FADE_FX_POOL_MAX_COUNT = 5
local CROSS_BAR_CUSTOM_FADE_FX_PRELOAD_COUNT = 1
local CROSS_BAR_FAKE_HP_IN_CLIP = "VX_Node_HUD_HP_BOSS_Multi_FakeHp_In"
local CROSS_BAR_FAKE_HP_DECREASE_CLIP = "VX_Node_HUD_HP_BOSS_Multi_FakeHp_Decrease"
local CROSS_BAR_FAKE_HP_OUT_CLIP = "VX_Node_HUD_HP_BOSS_Multi_FakeHp_Out"
local CROSS_BAR_FAKE_HP_IN_DURATION = 0.3
local CROSS_BAR_FAKE_HP_DECREASE_DURATION = 0.5
local CROSS_BAR_FAKE_HP_OUT_DURATION = 0.2
local CROSS_BAR_HANDLE_HIDE_DELAY = 0.3
local CROSS_BAR_PHASE_RETRACTING = 1
local CROSS_BAR_PHASE_FLASHING = 2
local CROSS_BAR_DAMAGE_EPSILON = 0.01
local CROSS_BAR_FX_STAGES = {
	["in"] = {
		clip = CROSS_BAR_FAKE_HP_IN_CLIP,
		duration = CROSS_BAR_FAKE_HP_IN_DURATION
	},
	decrease = {
		clip = CROSS_BAR_FAKE_HP_DECREASE_CLIP,
		duration = CROSS_BAR_FAKE_HP_DECREASE_DURATION
	},
	out = {
		clip = CROSS_BAR_FAKE_HP_OUT_CLIP,
		duration = CROSS_BAR_FAKE_HP_OUT_DURATION
	}
}
local BossBloodFxComp = Class.LightClass("BossBloodFxComp")

function BossBloodFxComp:ctor(owner)
	self.owner = owner
	self.timers = {}
	self.poolVersion = 0
	self.needRetractTime = 0
	self.crossBarSerial = 0
	self.crossBarPools = {
		full = {
			readyCount = 0,
			warmCount = 0
		},
		custom = {
			readyCount = 0,
			warmCount = 0
		}
	}
	self.isCrossBarPartialDamageFxActive = false

	function self.delayRetract()
		if Time.realSecondCache >= self.needRetractTime then
			self.timers.m_unlockBloodFxVxTimer = nil

			if self.m_bloodFxActive then
				self:retract(math.clamp(self.owner.hpState.curRatio, 0, 1), UNLOCK_FX_TWEEN_SECOND)
			end
		else
			local limitSecond = math.max(0, self.needRetractTime - Time.realSecondCache)

			self.timers.m_unlockBloodFxVxTimer = TimerManager.addTimer(limitSecond, self.delayRetract)
		end
	end
end

function BossBloodFxComp:onBind(bloodObjectReference)
	local bloodNewRectTransform = bloodObjectReference:GetRefValue("bloodNewRectTransform")

	self.fxVXRectTransform = bloodObjectReference:GetRefValue("fxVXRectTransform")
	self.vXBloodHandleUWidget = bloodObjectReference:GetRefValue("vXBloodHandleUWidget")
	self.allHpWidth = (bloodNewRectTransform and bloodNewRectTransform.sizeDelta and bloodNewRectTransform.sizeDelta.x or 0.1) - 8
	self.fxVXRectSizeY = self.fxVXRectTransform and self.fxVXRectTransform.sizeDelta and self.fxVXRectTransform.sizeDelta.y or 0

	if self.vXBloodHandleUWidget then
		self.vXBloodHandleUWidget:SetActive(true)
	end

	self.hpFakeListUWidget = bloodObjectReference:GetRefValue("hpFakeListUWidget")
	self.hpFakeCustomUWidget = bloodObjectReference:GetRefValue("hpFakeCustomUWidget")

	if self.hpFakeListUWidget then
		LuaUIUtils.setUIVisible(self.hpFakeListUWidget, false)
	end

	if self.hpFakeCustomUWidget then
		LuaUIUtils.setUIVisible(self.hpFakeCustomUWidget, false)
		self.hpFakeCustomUWidget.transform:SetSiblingIndex(0)
	end

	self.bloodHpUWidget = bloodObjectReference:GetRefValue("bloodHpUWidget")
end

function BossBloodFxComp:init()
	if not self.fxVXRectTransform then
		return
	end

	if self.m_bloodFxList then
		self:resetAll()

		return
	end

	self.m_bloodFxList = {}
	self.m_bloodFxActive = nil
	self.m_bloodFxCursor = 1
	self.m_nextRetractTime = 0
	self.poolVersion = self.poolVersion + 1

	local poolVersion = self.poolVersion
	local originFx = self:newBloodFx(self.fxVXRectTransform)

	table.insert(self.m_bloodFxList, originFx)

	local parent = self.fxVXRectTransform.parent
	local pos = self.fxVXRectTransform.position

	for i = 1, BLOOD_FX_POOL_SIZE - 1 do
		pg.global.resMgr:ResInstantiateAsync(self.fxVXRectTransform.gameObject, function(gameObj)
			if self.poolVersion ~= poolVersion or self.m_bloodFxList == nil then
				if NotNil(gameObj) then
					pg.global.resMgr:ResDestroyObject(gameObj)
				end

				return
			end

			local rect = gameObj.transform:GetComponent("RectTransform")
			local fx = self:newBloodFx(rect)

			table.insert(self.m_bloodFxList, fx)
		end, pos, Quaternion.identity, parent)
	end
end

function BossBloodFxComp:destroy()
	self:resetCrossBarDamageState()
	self:destroyCrossBarFadeFxPool()

	self.poolVersion = self.poolVersion + 1

	if self.m_bloodFxList then
		for _, fx in ipairs(self.m_bloodFxList) do
			DoTweenAnimMgr.Kill(fx.rect.gameObject, LuaUIUtils.TweenId(HP_FX_RETRACT_TWEEN_ID), false)
		end

		self.m_bloodFxList = nil
	end

	self.m_bloodFxActive = nil
	self.m_bloodFxCursor = 1
	self.m_nextRetractTime = 0
	self.isBreakingFx = nil

	self:clearUnlockTimer()
end

function BossBloodFxComp:reset()
	self:resetCrossBarDamageState()
	self:resetAll()
	self:clearUnlockTimer()

	self.isBreakingFx = nil
end

function BossBloodFxComp:onHpDisplayChanged(preRawHp, preStage)
	local owner = self.owner
	local state = owner.hpState
	local rawDelta = preRawHp - state.rawCurHp
	local isHpReduced = rawDelta > 0
	local bottomRatio = math.clamp(state.curRatio, 0, 1)
	local anchorRatio = math.clamp(bottomRatio + rawDelta / state.barSize, 0, 1)
	local isBreakHpFx = owner.breakState == STATE_BREAK or owner.breakState == STATE_BREAK_RECOVER

	if not isHpReduced then
		return
	end

	local isCrossBar = preStage ~= nil and state.curStage ~= nil and preStage > state.curStage

	if isBreakHpFx then
		if isCrossBar then
			local lastAnchor = (bottomRatio + rawDelta / state.barSize - (preStage - state.curStage)) % 1

			self:accumulate(lastAnchor, 0)
			self:retract(0, UNLOCK_FX_TWEEN_SECOND)
			self:accumulate(1, bottomRatio)
			owner.rootComponent:InvokeCallback(SHAKE_FXVX_ANI_INVOKE_INDEX)
		end

		self:accumulate(anchorRatio, bottomRatio)
		owner.rootComponent:InvokeCallback(BLOOD_FXVX_CUSTOM2)

		return
	end

	if self.crossBarRun then
		self:handleDamageDuringCrossBarFx(rawDelta, preRawHp, preStage)

		return
	end

	if isCrossBar then
		self:startCrossBarDamage(rawDelta, preStage - state.curStage)
		owner.rootComponent:InvokeCallback(SHAKE_FXVX_ANI_INVOKE_INDEX)

		return
	end

	self:accumulate(anchorRatio, bottomRatio)
	self:setUnlockDelayTimer()
end

function BossBloodFxComp:onBreakStarted(entity, isIgnoreHpLock)
	local isCrossBarFxActive = self.crossBarRun ~= nil

	self:resetCrossBarDamageState()

	if isIgnoreHpLock then
		return
	end

	self.isBreakingFx = true

	self.owner:refreshHpDisplay(entity)

	if isCrossBarFxActive then
		self.owner.hp:applyHpToBar(false, true, false)
	end

	self:retract(math.clamp(self.owner.hpState.curRatio, 0, 1), UNLOCK_FX_TWEEN_SECOND)
end

function BossBloodFxComp:onBreakEnded(entity, isIgnoreHpLock)
	local owner = self.owner

	owner.rootComponent:InvokeCallback(BLOOD_BREAK_FXVX_ANI_INVOKE_INDEX)

	self.isBreakingFx = nil

	if self.timers.m_unlockBreakFxVxTimer then
		return
	end

	self.timers.m_unlockBreakFxVxTimer = TimerManager.addTimer(BLOOD_BREAK_FXVX_ANI_DURATION, function()
		self.timers.m_unlockBreakFxVxTimer = nil

		owner:refreshHpDisplay(entity)

		local duration = isIgnoreHpLock and 0 or UNLOCK_FX_TWEEN_SECOND

		self:retract(math.clamp(owner.hpState.curRatio, 0, 1), duration)
	end)
end

function BossBloodFxComp:clearUnlockTimer()
	if self.timers.m_unlockBloodFxVxTimer then
		TimerManager.removeTimer(self.timers.m_unlockBloodFxVxTimer)

		self.timers.m_unlockBloodFxVxTimer = nil
	end

	if self.timers.m_unlockBreakFxVxTimer then
		TimerManager.removeTimer(self.timers.m_unlockBreakFxVxTimer)

		self.timers.m_unlockBreakFxVxTimer = nil
	end
end

function BossBloodFxComp:setUnlockDelayTimer()
	self.needRetractTime = Time.realSecondCache + SysConfigData.BOSS_HP_HUD_BLOOD_VX_TIME_LIMIT

	if self.timers.m_unlockBloodFxVxTimer then
		return
	end

	local limitSecond = SysConfigData.BOSS_HP_HUD_BLOOD_VX_TIME_LIMIT

	self.timers.m_unlockBloodFxVxTimer = TimerManager.addTimer(limitSecond, self.delayRetract)
end

function BossBloodFxComp:newBloodFx(rect)
	local go = rect.gameObject
	local objectReference = go:GetComponent("ObjectReference")
	local _, posY = rect:GetAnchoredPositionEx()

	return {
		alive = false,
		topRatio = 0,
		rect = rect,
		go = go,
		uWidget = go:GetComponent("UImage"),
		vxLine = objectReference:GetRefValue("vxLineRectTransform"),
		vxLine2 = objectReference:GetRefValue("vxLine2RectTransform"),
		posY = posY
	}
end

function BossBloodFxComp:applyByRatio(fx, topRatio, bottomRatio)
	RectUtil.applyRectByRatio(fx.rect, self.allHpWidth, self.fxVXRectSizeY, topRatio, bottomRatio, fx.posY)
end

function BossBloodFxComp:acquire(anchorRatio)
	local count = #self.m_bloodFxList

	if (count == 0 or count < self.m_bloodFxCursor) and LoggerManager.checkLogger(LoggerConst.ERROR) then
		logger:error("BossBloodFxComp: acquire error")
	end

	local fx = self.m_bloodFxList[self.m_bloodFxCursor]

	self:resetFx(fx)

	self.m_bloodFxCursor = self.m_bloodFxCursor % count + 1
	fx.topRatio = anchorRatio
	fx.alive = true

	self:setActiveFast(fx.rect, true)

	self.m_bloodFxActive = fx

	return fx
end

function BossBloodFxComp:accumulate(anchorRatio, bottomRatio)
	Prof.count("fxAccumulate")

	if not self.owner.hp or not self.owner.hp:isBound() then
		return
	end

	local fx = self.m_bloodFxActive

	if not self.m_bloodFxActive then
		self:acquire(anchorRatio)

		fx = self.m_bloodFxActive

		fx.uWidget:InvokeCallback(BLOOD_FXVX_CUSTOM5)
	end

	self:applyByRatio(fx, math.clamp(fx.topRatio, 0, 1), math.clamp(bottomRatio, 0, 1))
	self:refreshLines(true)
end

function BossBloodFxComp:retract(frozenBottom, duration, completeCb)
	local fx = self.m_bloodFxActive

	if not fx then
		return
	end

	local isCrossBarPartialDamageFx = self.isCrossBarPartialDamageFxActive

	Prof.count("fxRetract")

	self.m_bloodFxActive = nil

	fx.uWidget:InvokeCallback(BLOOD_FXVX_CUSTOM4)

	if isCrossBarPartialDamageFx then
		self.isCrossBarPartialDamageFxActive = false

		self.owner.hp:onCrossBarPartialDamageFxRetractStarted()
	end

	local fromTop = math.clamp(fx.topRatio, 0, 1)
	local bottom = math.clamp(frozenBottom, 0, 1)
	local delay = math.max(0, self.m_nextRetractTime - Time.time)

	self.m_nextRetractTime = math.max(Time.time, self.m_nextRetractTime) + duration

	RectUtil.startRetractTween(fx.rect, HP_FX_RETRACT_TWEEN_ID, fromTop, bottom, duration, delay, function(t)
		Prof.count("fxTweenUpdate")
		self:applyByRatio(fx, t, bottom)
	end, function()
		self:recycle(fx)

		if completeCb then
			completeCb()
		end
	end)
	self:refreshLines()
end

function BossBloodFxComp:recycle(fx)
	self:resetFx(fx)
	self:refreshLines()
end

function BossBloodFxComp:setActiveFast(trans, isActive)
	if isActive then
		trans:SetLocalScaleEx(1, 1, 1)
	else
		trans:SetLocalScaleEx(0, 0, 0)
	end
end

function BossBloodFxComp:resetFx(fx)
	DoTweenAnimMgr.Kill(fx.rect.gameObject, LuaUIUtils.TweenId(HP_FX_RETRACT_TWEEN_ID), false)

	fx.alive = false
	fx.topRatio = 0

	self:applyByRatio(fx, 0, 0)
	self:setActiveFast(fx.vxLine, false)
	self:setActiveFast(fx.vxLine2, false)
	self:setActiveFast(fx.rect, false)
end

function BossBloodFxComp:resetAll()
	if not self.m_bloodFxList then
		return
	end

	for _, fx in ipairs(self.m_bloodFxList) do
		self:resetFx(fx)
	end

	self.m_bloodFxActive = nil
	self.m_bloodFxCursor = 1
	self.m_nextRetractTime = 0
end

function BossBloodFxComp:refreshLines(isAttack)
	Prof.count("fxRefreshLines")

	if isAttack == nil then
		isAttack = false
	end

	local count = #self.m_bloodFxList
	local activeIndex = (self.m_bloodFxCursor - 2) % count + 1

	for i = 1, count do
		local curIndex = (activeIndex - i) % count + 1
		local preIndex = (activeIndex - 1 - i) % count + 1
		local fx = self.m_bloodFxList[curIndex]

		if fx.alive == false then
			return
		else
			fx.uWidget:InvokeCallback(BLOOD_FXVX_CUSTOM3)
		end

		self:setActiveFast(fx.vxLine, self.m_bloodFxList[preIndex].alive == false or preIndex == activeIndex)
		self:setActiveFast(fx.vxLine2, curIndex == activeIndex)
	end
end

function BossBloodFxComp:resetCrossBarDamageState()
	local run = self.crossBarRun

	self.crossBarRun = nil
	self.isCrossBarPartialDamageFxActive = false

	for _, name in ipairs({
		"full",
		"custom"
	}) do
		self.crossBarPools[name].waiter = nil

		if run and run.groups[name] then
			self:releaseCrossBarGroup(run.groups[name])
		end
	end

	if self.owner.hp then
		self.owner.hp:resetCrossBarPartialDamageFxPresentation()
	end

	for _, name in ipairs({
		"full",
		"custom"
	}) do
		local pool = self.crossBarPools[name].pool

		if pool then
			pool:recycleAll()
		end
	end

	self:setCrossBarVisible("handle", true)
	self:setCrossBarVisible("full", false)
	self:setCrossBarVisible("custom", false)
end

function BossBloodFxComp:startCrossBarDamage(rawDelta, crossedBarCount)
	local state = self.owner.hpState
	local barSize = state.barSize > 0 and state.barSize or 1
	local overflow = math.max(crossedBarCount * barSize - state.displayCurHp, 0)

	if self.timers.m_unlockBloodFxVxTimer then
		TimerManager.removeTimer(self.timers.m_unlockBloodFxVxTimer)

		self.timers.m_unlockBloodFxVxTimer = nil
	end

	self.crossBarSerial = self.crossBarSerial + 1

	local run = {
		deferredDamage = 0,
		id = self.crossBarSerial,
		phase = CROSS_BAR_PHASE_RETRACTING,
		pendingDamage = overflow,
		barSize = barSize,
		groups = {}
	}

	self.crossBarRun = run

	if overflow > CROSS_BAR_DAMAGE_EPSILON then
		self.owner.hp:prepareCrossBarRealHpForFlash()
	end

	self:accumulate(math.clamp(math.max(rawDelta - overflow, 0) / barSize, 0, 1), 0)
	self:retract(0, UNLOCK_FX_TWEEN_SECOND, function()
		if self.crossBarRun ~= run then
			return
		end

		self.owner.hp:advanceCrossBarDisplayedStage()

		if run.phase ~= CROSS_BAR_PHASE_RETRACTING then
			return
		end

		if run.pendingDamage > CROSS_BAR_DAMAGE_EPSILON then
			self:startCrossBarFlashDamageFx(run)
		else
			self.crossBarRun = nil

			self.owner.hp:syncCrossBarDisplayedStage()
		end
	end)

	if barSize <= overflow + CROSS_BAR_DAMAGE_EPSILON then
		self:startCrossBarFlashDamageFx(run)
	end
end

function BossBloodFxComp:handleDamageDuringCrossBarFx(rawDelta, preRawHp, preStage)
	local run = self.crossBarRun

	if run.phase == CROSS_BAR_PHASE_FLASHING then
		if run.deferredStartRawHp == nil then
			run.deferredStartRawHp, run.deferredStartStage = preRawHp, preStage
		end

		run.deferredDamage = run.deferredDamage + rawDelta

		return
	end

	local previousDamage = run.pendingDamage

	run.pendingDamage = previousDamage + rawDelta

	if previousDamage <= CROSS_BAR_DAMAGE_EPSILON and run.pendingDamage > CROSS_BAR_DAMAGE_EPSILON then
		self.owner.hp:prepareCrossBarRealHpForFlash()
	end

	if run.pendingDamage + CROSS_BAR_DAMAGE_EPSILON >= run.barSize then
		self:startCrossBarFlashDamageFx(run)
	end
end

function BossBloodFxComp:startCrossBarFlashDamageFx(run)
	local state = self.owner.hpState
	local fullCount = math.floor((run.pendingDamage + CROSS_BAR_DAMAGE_EPSILON) / run.barSize)

	run.remainder = math.max(run.pendingDamage - fullCount * run.barSize, 0)

	local maxHp = state.displayMaxHp > 0 and state.displayMaxHp or run.barSize
	local displayDamage = math.max(maxHp - state.displayCurHp, 0)
	local hasCustom = run.remainder > CROSS_BAR_DAMAGE_EPSILON and displayDamage > CROSS_BAR_DAMAGE_EPSILON
	local ratio = math.clamp(displayDamage / maxHp, 0, 1)
	local speed = hasCustom and (fullCount > 0 and fullCount + ratio or 1 / ratio) or fullCount

	run.phase, run.pendingDamage = CROSS_BAR_PHASE_FLASHING, 0
	run.targetHp, run.targetMaxHp = state.displayCurHp, state.displayMaxHp
	run.hideAddonBlood = state.hideAddonBlood

	local full = self:newCrossBarGroup("full", fullCount, speed, speed, CROSS_BAR_FAKE_HP_DECREASE_DURATION)

	run.groups.full = full

	if hasCustom or fullCount > 0 and state.hideAddonBlood and displayDamage <= CROSS_BAR_DAMAGE_EPSILON then
		local sampleTime = hasCustom and CROSS_BAR_FAKE_HP_DECREASE_DURATION * math.clamp(1 - state.displayCurHp / maxHp, 0, 1) or 0

		run.groups.custom = self:newCrossBarGroup("custom", 1, speed, fullCount > 0 and speed or 1, sampleTime)
	end

	if IsNil(self.hpFakeListUWidget) then
		self:startCrossBarTail(run, true)

		run.groups = {}

		self:finishCrossBarPlayback(run)

		return
	end

	if fullCount == 0 then
		run.groups.full = nil

		self:startCrossBarTail(run, true)
		self:finishCrossBarPlayback(run)
	else
		self:prepareCrossBarFadeFxPool(full.slots, function()
			if self.crossBarRun == run then
				self:acquireCrossBarGroup(run, full)
			end
		end)
	end

	if run.groups.custom then
		self:acquireCrossBarGroup(run, run.groups.custom)
	end
end

function BossBloodFxComp:finishCrossBarPlayback(run)
	if self.crossBarRun ~= run or next(run.groups) then
		return
	end

	self:showCrossBarRealHp(run)
	self:setCrossBarVisible("handle", true)
	self:setCrossBarVisible("full", false)

	local state = self.owner.hpState
	local damage = run.deferredStartRawHp and math.max(run.deferredStartRawHp - state.rawCurHp, 0) or run.deferredDamage
	local crossed = run.deferredStartStage and state.curStage and math.max(run.deferredStartStage - state.curStage, 0) or 0

	self.crossBarRun = nil

	if crossed > 0 then
		self:startCrossBarDamage(damage, crossed)

		return
	end

	self.owner.hp:syncCrossBarDisplayedStage()

	if not run.customPlayed then
		damage = damage + run.remainder
	end

	if damage <= CROSS_BAR_DAMAGE_EPSILON then
		return
	end

	self:setCrossBarVisible("handle", true)

	local bottom = math.clamp(state.curRatio, 0, 1)

	self:accumulate(math.clamp(bottom + damage / run.barSize, 0, 1), bottom)

	if self.m_bloodFxActive then
		self.isCrossBarPartialDamageFxActive = true

		self.owner.hp:onCrossBarPartialDamageFxActivated()
	end

	self:setUnlockDelayTimer()
end

function BossBloodFxComp:shouldDeferCrossBarHpApply()
	return self.crossBarRun ~= nil
end

function BossBloodFxComp:shouldDeferCrossBarStageApply(preStage)
	if self.owner.breakState == STATE_BREAK or self.owner.breakState == STATE_BREAK_RECOVER then
		return false
	end

	if self.crossBarRun then
		return true
	end

	local curStage = self.owner.hpState.curStage

	return preStage ~= nil and curStage ~= nil and curStage < preStage
end

function BossBloodFxComp:prepareCrossBarFadeFxPool(targetCount, readyCallback)
	if IsNil(self.hpFakeListUWidget) then
		return
	end

	local count = math.clamp(math.floor(targetCount or CROSS_BAR_FULL_FADE_FX_PRELOAD_COUNT), 0, CROSS_BAR_FULL_FADE_FX_POOL_MAX_COUNT)

	self:prepareCrossBarPool("full", self.hpFakeListUWidget, count, readyCallback)

	if NotNil(self.hpFakeCustomUWidget) then
		self:prepareCrossBarPool("custom", self.hpFakeCustomUWidget, CROSS_BAR_CUSTOM_FADE_FX_PRELOAD_COUNT)
	end
end

function BossBloodFxComp:prepareCrossBarPool(name, parent, count, callback)
	local resource = self.crossBarPools[name]

	if not resource.pool then
		resource.pool = UIObjectPool.new(BLOOD_HP_FADE, parent, 0, 1, 1, 1)
	end

	local pool, previousCount = resource.pool, resource.warmCount

	resource.warmCount = math.max(previousCount, count)

	for index = previousCount + 1, count do
		local id = name == "custom" and "boss_cross_bar_custom_warm" or string.format("boss_cross_bar_full_warm_%d", index)

		pool:createFromPool(nil, id, function(item)
			if resource.pool ~= pool then
				pool:destroyInstance(item.gameObject)

				return
			end

			pool:recycleToPool(item.id)

			if name == "full" then
				self:sortCrossBarIdleFxPool(pool)
			end

			resource.readyCount = resource.readyCount + 1

			self:notifyCrossBarPoolReady(resource)
		end)
	end

	if callback then
		resource.waiter = {
			count = count,
			callback = callback
		}

		self:notifyCrossBarPoolReady(resource)
	end
end

function BossBloodFxComp:notifyCrossBarPoolReady(resource)
	local waiter = resource.waiter

	if not waiter or resource.readyCount < waiter.count then
		return
	end

	resource.waiter = nil

	waiter.callback()
end

function BossBloodFxComp:destroyCrossBarFadeFxPool()
	for _, name in ipairs({
		"full",
		"custom"
	}) do
		local resource = self.crossBarPools[name]

		if resource.pool then
			resource.pool:destroy()
		end

		resource.pool, resource.waiter = nil
		resource.warmCount, resource.readyCount = 0, 0
	end
end

function BossBloodFxComp:acquireCrossBarGroup(run, group)
	local resource = self.crossBarPools[group.name]
	local pool = resource.pool

	if not pool then
		self:finishCrossBarGroup(run, group, group.name == "custom")

		return
	end

	if resource.readyCount < group.slots then
		resource.waiter = {
			count = group.slots,
			callback = function()
				if self.crossBarRun == run then
					self:acquireCrossBarGroup(run, group)
				end
			end
		}

		return
	end

	for index = 1, group.slots do
		local slot = index
		local id = group.name == "custom" and string.format("boss_cross_bar_custom_%d", run.id) or string.format("boss_cross_bar_full_%d_%d", run.id, slot)

		pool:createFromPool(nil, id, function(item)
			if resource.pool ~= pool or self.crossBarRun ~= run or run.groups[group.name] ~= group then
				if resource.pool == pool then
					pool:recycleToPool(item.id)

					if group.name == "full" then
						self:sortCrossBarIdleFxPool(pool)
					end
				else
					pool:destroyInstance(item.gameObject)
				end

				return
			end

			item.gameObject:SetActiveEx(false)

			if group.name == "full" then
				self:moveCrossBarFullFxToBack(item)
			end

			group.items[slot] = {
				poolItem = item,
				gameObject = item.gameObject,
				animation = item.gameObject:GetComponent("Animation")
			}
			group.loaded = group.loaded + 1

			if group.loaded == group.slots then
				self:prepareCrossBarGroupOrder(group)
				self:startCrossBarGroup(run, group)
			end
		end)
	end
end

function BossBloodFxComp:newCrossBarGroup(name, count, speed, decreaseSpeed, sampleTime)
	return {
		loaded = 0,
		name = name,
		count = count,
		slots = math.min(count, CROSS_BAR_FULL_FADE_FX_POOL_MAX_COUNT),
		speed = speed,
		decreaseSpeed = decreaseSpeed,
		sampleTime = sampleTime,
		items = {},
		timers = {},
		status = name == "full" and "waiting" or nil
	}
end

function BossBloodFxComp:startCrossBarTail(run, decreaseReady)
	if self.crossBarRun ~= run then
		return
	end

	local custom = run.groups.custom

	if not custom then
		if decreaseReady then
			self:showCrossBarRealHp(run)
			self:setCrossBarVisible("handle", true)
		end

		return
	end

	custom.decreaseReady = custom.decreaseReady or decreaseReady

	if not custom.status then
		self:setCrossBarVisible("handle", false)

		custom.status = "waiting"

		self:startCrossBarGroup(run, custom)
	elseif custom.status == "inFinished" and custom.decreaseReady then
		custom.status = "decreasing"

		if custom.sampleTime == 0 then
			self:showCrossBarRealHp(run)
			self:playCrossBarStage(run, custom, 1, "out")
		else
			self:playCrossBarStage(run, custom, 1, "decrease")
			self.owner.hp:refreshAddonBloodVisible()
		end
	end
end

function BossBloodFxComp:startCrossBarGroup(run, group)
	if self.crossBarRun ~= run or group.status ~= "waiting" or group.loaded < group.slots then
		return
	end

	if group.name == "custom" then
		if IsNil(group.items[1].gameObject) then
			self:finishCrossBarGroup(run, group, true)

			return
		end

		run.customPlayed = true
	end

	group.status = "playing"

	self:setCrossBarVisible("full", true)

	if group.name == "custom" then
		self:setCrossBarVisible("custom", true)
	end

	self:playCrossBarStage(run, group, 1, "in")
end

function BossBloodFxComp:playCrossBarStage(run, group, index, stage)
	local custom = group.name == "custom"
	local item = group.items[(index - 1) % group.slots + 1]
	local missing = not item or (custom or stage == "in") and IsNil(item.gameObject) or not custom and stage ~= "in" and IsNil(item.animation)

	if missing and (custom or stage ~= "in") then
		if custom or stage == "decrease" or index == group.count then
			self:finishCrossBarGroup(run, group)
		end

		return
	end

	if stage == "in" and not missing then
		if NotNil(item.animation) then
			item.animation:Stop()
		end

		item.gameObject:SetActiveEx(false)

		if not custom and index > group.slots then
			self:moveCrossBarFullFxToBack(item)
		end

		item.gameObject:SetActiveEx(true)
	end

	local info = CROSS_BAR_FX_STAGES[stage]
	local speed = stage == "decrease" and group.decreaseSpeed or group.speed

	if stage == "in" and not run.firstInStarted then
		speed = 1
		run.firstInStarted = true
	end

	local duration = stage == "decrease" and group.sampleTime or info.duration
	local played = not missing and self:playCrossBarFxAnimation(item, info.clip, speed)

	if custom and not played then
		if stage ~= "out" then
			run.customPlayed = false
		end

		self:finishCrossBarGroup(run, group)

		return
	end

	if not custom then
		if stage == "in" then
			if index ~= 1 then
				return
			end

			self:addCrossBarTimer(run, group, CROSS_BAR_HANDLE_HIDE_DELAY, function()
				if not run.realHpShown then
					self:setCrossBarVisible("handle", false)
				end
			end)
		elseif stage == "decrease" then
			if index == group.count then
				self:startCrossBarTail(run)
			else
				self:playCrossBarStage(run, group, index + 1, "in")
			end
		end
	end

	self:addCrossBarTimer(run, group, duration / speed, function()
		if stage == "in" then
			if custom then
				group.status = "inFinished"

				self:startCrossBarTail(run)
			else
				self:playCrossBarStage(run, group, index, "decrease")
			end
		elseif stage == "decrease" then
			if custom then
				self:sampleCrossBarFxAnimationAtTime(item, info.clip, duration)
				self:showCrossBarRealHp(run)
			else
				self.owner.hp:advanceCrossBarDisplayedStage()
			end

			self:playCrossBarStage(run, group, index, "out")

			if not custom and index < group.count then
				self:playCrossBarStage(run, group, index + 1, "decrease")
			elseif not custom then
				self:startCrossBarTail(run, true)
			end
		else
			if not custom and NotNil(item.gameObject) then
				item.gameObject:SetActiveEx(false)
			end

			if custom or index == group.count then
				self:finishCrossBarGroup(run, group)
			end
		end
	end)
end

function BossBloodFxComp:addCrossBarTimer(run, group, delay, callback)
	local id

	id = TimerManager.addTimer(delay, function()
		if not group.timers[id] then
			return
		end

		group.timers[id] = nil

		if self.crossBarRun == run and run.groups[group.name] == group then
			callback()
		end
	end)
	group.timers[id] = true
end

function BossBloodFxComp:releaseCrossBarGroup(group)
	for id in pairs(group.timers) do
		TimerManager.removeTimer(id)

		group.timers[id] = nil
	end

	local pool = self.crossBarPools[group.name].pool

	for key, item in pairs(group.items) do
		if group.name == "custom" and NotNil(item.animation) then
			item.animation:Stop()
		end

		if pool then
			pool:recycleToPool(item.poolItem.id)
		end

		group.items[key] = nil
	end

	if group.name == "full" and pool then
		self:sortCrossBarIdleFxPool(pool)
	end

	group.loaded = 0
end

function BossBloodFxComp:finishCrossBarGroup(run, group, skipPresentation)
	if self.crossBarRun ~= run then
		return
	end

	if group.name == "full" then
		self:startCrossBarTail(run, true)
	end

	self:releaseCrossBarGroup(group)

	if group.name == "custom" and not skipPresentation then
		self:setCrossBarVisible("custom", false)
	end

	run.groups[group.name] = nil

	self:finishCrossBarPlayback(run)
end

function BossBloodFxComp:setCrossBarVisible(name, visible)
	local widget = name == "full" and self.hpFakeListUWidget or name == "custom" and self.hpFakeCustomUWidget or name == "handle" and self.vXBloodHandleUWidget

	if widget and NotNil(widget) then
		LuaUIUtils.setUIVisible(widget, visible)
	end
end

function BossBloodFxComp:showCrossBarRealHp(run)
	if run.realHpShown then
		return
	end

	run.realHpShown = true

	self.owner.hp:refreshAddonBloodVisible()
	self.owner.hp:onCrossBarLastFullFxDecreaseStarted(run.targetHp, run.targetMaxHp)
end

function BossBloodFxComp:playCrossBarFxAnimation(item, clipName, speed)
	local animation = item and item.animation

	if IsNil(animation) or IsNil(animation:get_Item(clipName)) then
		return false
	end

	AnimationHelper.PlayAnimExtend(animation, clipName, true, speed, 0)

	return true
end

function BossBloodFxComp:sampleCrossBarFxAnimationAtTime(item, clipName, sampleTime)
	local animation = item and item.animation

	if IsNil(animation) then
		return false
	end

	local state = animation:get_Item(clipName)

	if IsNil(state) then
		return false
	end

	local player = item.gameObject:GetComponent(typeof(CS.FunPlus.WorldX.Utils.AnimationPlayExtend))

	if NotNil(player) then
		player:StopCoroutineAnim()
	end

	state.time, state.speed, state.enabled = sampleTime, 0, true

	animation:Sample()

	return true
end

function BossBloodFxComp:prepareCrossBarGroupOrder(group)
	for _, item in ipairs(group.items) do
		if group.name == "full" and NotNil(item.gameObject) then
			self:moveCrossBarFullFxToBack(item)
		end
	end
end

function BossBloodFxComp:sortCrossBarIdleFxPool(pool)
	for _, item in ipairs(pool.objectPool) do
		if not item.activeStatus and NotNil(item.gameObject) then
			self:moveCrossBarFullFxToBack(item)
		end
	end
end

function BossBloodFxComp:moveCrossBarFullFxToBack(item)
	item.gameObject.transform:SetSiblingIndex(NotNil(self.hpFakeCustomUWidget) and 1 or 0)
end

return BossBloodFxComp
