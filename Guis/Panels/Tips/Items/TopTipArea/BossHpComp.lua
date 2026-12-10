-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\TopTipArea\\BossHpComp.lua

local Class = require("Core.Framework.Class")
local ClientTextUtils = require("Utils.ClientTextUtils")
local BossRushUtils = require("Utils.BossRushUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Prof = require("Guis.Panels.Tips.Items.TopTipArea.BossTitleProfiler")
local BossHpComp = Class.LightClass("BossHpComp")

function BossHpComp:ctor(owner)
	self.owner = owner
	self.lastBossStage = nil
	self.lastBossRushStage = nil
	self.m_lastSyncedCurHp = nil
	self.isAddonBloodLoading = false
end

function BossHpComp:onBind(objectReference)
	self.barHp = objectReference:GetRefValue("barHp")
	self.addonBloodUContainer = objectReference:GetRefValue("addonBloodUContainer")
	self.hpNumUWidget = objectReference:GetRefValue("hpNumUWidget")
	self.hpNumUBaseText = objectReference:GetRefValue("hpNumUBaseText")

	self.barHp:TryChangePage("NameChar", 2)
end

function BossHpComp:initTargetInfo()
	local multiHpBar = self:refreshMultiHpBarView(self.owner.curTarget)

	if pg.me.space:isBossRushEnv() then
		self:refreshBossStage(true)
	elseif multiHpBar > 1 then
		ClientTextUtils.setText(self.hpNumUBaseText, "x", multiHpBar)
	end
end

function BossHpComp:getStagePos()
	if self.hpNumUBaseText then
		return self.hpNumUBaseText.transform.position
	end
end

function BossHpComp:isBound()
	return self.barHp ~= nil and NotNil(self.barHp)
end

function BossHpComp:newHpState()
	return {
		displayCurHp = 0,
		rawMaxHp = 1,
		rawCurHp = 0,
		barSize = 1,
		curRatio = 0,
		displayMaxHp = 1
	}
end

function BossHpComp:getHpDisplayRatio(curHp, maxHp)
	return math.clamp(curHp / (maxHp - 0.01), 0, 1)
end

function BossHpComp:refreshHpDisplay(entity)
	local owner = self.owner
	local state = owner.hpState
	local rawCurHp = entity.curHp or 0
	local rawMaxHp = entity.maxHp or 1
	local displayCurHp, displayMaxHp = rawCurHp, rawMaxHp
	local barSize = rawMaxHp
	local multiHpBar = self:refreshMultiHpBarView(entity)

	if pg.space:isBossRushEnv() then
		local grade, curValue, maxValue = BossRushUtils.getBossCurHpState(rawCurHp, rawMaxHp, entity)

		state.hideAddonBlood = BossRushUtils.checkIsBossLastHp(rawCurHp, rawMaxHp, entity)
		state.curStage = BossRushUtils.getBossTotalHpCount() - grade + 1
		displayCurHp = curValue
		displayMaxHp = maxValue
		barSize = maxValue
	elseif multiHpBar > 1 then
		local oneHpBar = rawMaxHp / multiHpBar
		local curStage = math.max(math.min(math.ceil(rawCurHp / oneHpBar), multiHpBar), 1)

		displayCurHp = rawCurHp - (curStage - 1) * oneHpBar
		displayMaxHp = oneHpBar
		barSize = oneHpBar
		state.curStage = curStage
		state.hideAddonBlood = curStage <= 1
	else
		state.curStage = nil
		state.hideAddonBlood = nil
	end

	state.rawCurHp = rawCurHp
	state.rawMaxHp = rawMaxHp
	state.displayCurHp = displayCurHp
	state.displayMaxHp = displayMaxHp
	state.barSize = barSize > 0 and barSize or 1
	state.curRatio = self:getHpDisplayRatio(displayCurHp, displayMaxHp)
end

function BossHpComp:applyHpToBar(isFirstSet, forceCrossBarApply, deferCrossBarStageApply)
	local owner = self.owner
	local state = owner.hpState
	local shouldDeferStageApply = deferCrossBarStageApply

	if shouldDeferStageApply == nil and owner.bloodFx then
		shouldDeferStageApply = owner.bloodFx:shouldDeferCrossBarStageApply()
	end

	if not shouldDeferStageApply then
		self:setDisplayedBossStage(state.curStage, isFirstSet)
	end

	self:refreshAddonBloodVisible(shouldDeferStageApply)

	self.barHp.maxHp = state.displayMaxHp

	if isFirstSet and pg.space:isNpcDuel() then
		self.barHp.hp = state.displayCurHp
	end

	if forceCrossBarApply or not owner.bloodFx or not owner.bloodFx:shouldDeferCrossBarHpApply() then
		self.barHp.hp = state.displayCurHp
	end
end

function BossHpComp:refreshHealthPoint(entity)
	local owner = self.owner

	Prof.markHpFrame()

	if not owner.m_isCreated then
		return
	end

	if not owner.curTarget or owner.curTarget.id ~= entity.id then
		return
	end

	local newCurHp = entity and entity.curHp

	if newCurHp ~= nil and self.m_lastSyncedCurHp ~= nil and math.abs(self.m_lastSyncedCurHp - newCurHp) < 0.01 then
		return
	end

	local isFirstSet = self.m_lastSyncedCurHp == nil
	local preRawHp = self.m_lastSyncedCurHp or newCurHp or 0

	self.m_lastSyncedCurHp = newCurHp

	if owner.m_isSwitchTargetFadingOut then
		return
	end

	if entity and self.barHp then
		Prof.count("hpApplied")
		Prof.beginSample("BossTitle.refreshHp")

		local preStage = owner.hpState.curStage

		self:refreshHpDisplay(entity)

		local deferCrossBarStageApply = owner.bloodFx:shouldDeferCrossBarStageApply(preStage)

		self:applyHpToBar(isFirstSet, false, deferCrossBarStageApply)
		owner.bloodFx:onHpDisplayChanged(preRawHp, preStage)
		Prof.endSample()
	else
		owner.hpState.curRatio = 0
	end
end

function BossHpComp:refreshBossStage(isInit)
	local owner = self.owner

	if not owner.m_isCreated then
		return
	end

	if not owner.curTarget then
		return
	end

	if not pg.me.space:isBossRushEnv() then
		return
	end

	local newStage = pg.space.levelStage or 0
	local totalHpCount = BossRushUtils.getBossTotalHpCount()
	local displayedStage = owner.hpState.curStage or totalHpCount - newStage

	if not isInit and owner.bloodFx:shouldDeferCrossBarStageApply() then
		return
	end

	self:setDisplayedBossStage(displayedStage, isInit)
end

function BossHpComp:getMultiHpBarCount(entity)
	local configData = entity and entity:getConfigData()

	return configData and configData.mutiHpBar or 1
end

function BossHpComp:refreshMultiHpBarView(entity)
	local multiHpBar = self:getMultiHpBarCount(entity)
	local showMultiHpBar = multiHpBar > 1 or pg.me.space:isBossRushEnv()

	self:refreshAddonBloodVisible()
	self.hpNumUWidget:SetActiveFastestAndMarkIgnoreLayout(showMultiHpBar)

	if showMultiHpBar and self.owner.bloodFx then
		self.owner.bloodFx:prepareCrossBarFadeFxPool()
	end

	if showMultiHpBar and not self.addonBloodUContainer:CheckURLLoaded() and not self.isAddonBloodLoading then
		self.isAddonBloodLoading = true

		self.addonBloodUContainer:LoadDefaultUrlManually(function()
			self.isAddonBloodLoading = false
		end)
	end

	return multiHpBar
end

function BossHpComp:reset()
	local owner = self.owner

	owner.hpState = self:newHpState()
	self.m_lastSyncedCurHp = nil
	self.lastBossStage = nil
	self.lastBossRushStage = nil

	if self.barHp then
		self.barHp:ResetFxLockInfo()
	end

	self:resetCrossBarPartialDamageFxPresentation()
end

function BossHpComp:destroy()
	self:reset()
end

function BossHpComp:prepareCrossBarRealHpForFlash()
	local bloodFx = self.owner.bloodFx
	local bloodHpUWidget = bloodFx and bloodFx.bloodHpUWidget
	local state = self.owner.hpState

	if self.barHp then
		self.barHp.maxHp = state.displayMaxHp
		self.barHp.hp = state.displayMaxHp
	end

	if bloodHpUWidget and NotNil(bloodHpUWidget) then
		LuaUIUtils.setUIVisible(bloodHpUWidget, false)
	end
end

function BossHpComp:onCrossBarLastFullFxDecreaseStarted(displayCurHp, displayMaxHp)
	local bloodFx = self.owner.bloodFx
	local bloodHpUWidget = bloodFx and bloodFx.bloodHpUWidget

	self:syncCrossBarRealHp(displayCurHp, displayMaxHp)

	if bloodHpUWidget and NotNil(bloodHpUWidget) then
		LuaUIUtils.setUIVisible(bloodHpUWidget, true)
		bloodHpUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end
end

function BossHpComp:onCrossBarPartialDamageFxActivated()
	local bloodFx = self.owner.bloodFx
	local bloodHpUWidget = bloodFx.bloodHpUWidget

	self:applyHpToBar(false, true)
	LuaUIUtils.setUIVisible(bloodHpUWidget, true)
end

function BossHpComp:onCrossBarPartialDamageFxRetractStarted()
	local bloodFx = self.owner.bloodFx
	local bloodHpUWidget = bloodFx.bloodHpUWidget

	self:applyHpToBar(false, true)
	LuaUIUtils.setUIVisible(bloodHpUWidget, true)
end

function BossHpComp:resetCrossBarPartialDamageFxPresentation()
	local bloodFx = self.owner and self.owner.bloodFx
	local bloodHpUWidget = bloodFx and bloodFx.bloodHpUWidget

	if bloodHpUWidget and NotNil(bloodHpUWidget) then
		LuaUIUtils.setUIVisible(bloodHpUWidget, true)
	end

	self:refreshAddonBloodVisible()
end

function BossHpComp:getDisplayedBossStage()
	if pg.me.space:isBossRushEnv() then
		if self.lastBossRushStage == nil then
			return nil
		end

		return BossRushUtils.getBossTotalHpCount() - self.lastBossRushStage
	end

	return self.lastBossStage
end

function BossHpComp:setDisplayedBossStage(stage, isFirstSet)
	if not stage or self:getDisplayedBossStage() == stage then
		return
	end

	if pg.me.space:isBossRushEnv() then
		self.lastBossRushStage = BossRushUtils.getBossTotalHpCount() - stage
	else
		self.lastBossStage = stage
	end

	if not isFirstSet and stage ~= 0 then
		self.owner.rootComponent:InvokeCallback(CS.XGUI.EInvokeTime.User2)
	end

	ClientTextUtils.setText(self.hpNumUBaseText, "x", stage)
end

function BossHpComp:advanceCrossBarDisplayedStage()
	local state = self.owner.hpState
	local displayedStage = self:getDisplayedBossStage()
	local targetStage = state.curStage

	if not displayedStage or not targetStage or displayedStage <= targetStage then
		return
	end

	self:setDisplayedBossStage(math.max(displayedStage - 1, targetStage), false)
end

function BossHpComp:syncCrossBarDisplayedStage()
	self:setDisplayedBossStage(self.owner.hpState.curStage, false)
	self:refreshAddonBloodVisible()
end

function BossHpComp:syncCrossBarRealHp(displayCurHp, displayMaxHp)
	if self.barHp and displayCurHp ~= nil and displayMaxHp ~= nil then
		self.barHp.maxHp = displayMaxHp
		self.barHp.hp = displayCurHp

		return
	end

	self:applyHpToBar(false, true)
end

function BossHpComp:refreshAddonBloodVisible(deferCrossBarStageApply)
	if IsNil(self.addonBloodUContainer) then
		return
	end

	local owner = self.owner
	local run = owner.bloodFx and owner.bloodFx.crossBarRun
	local hideAddonBlood = owner.hpState.hideAddonBlood

	if run or deferCrossBarStageApply then
		local custom = run and run.groups.custom

		hideAddonBlood = run and (run.realHpShown or custom and custom.status == "decreasing") and run.hideAddonBlood
	end

	local space = pg.me and pg.me.space
	local showMultiHpBar = self:getMultiHpBarCount(owner.curTarget) > 1 or space ~= nil and space:isBossRushEnv()

	LuaUIUtils.setUIVisible(self.addonBloodUContainer, showMultiHpBar and not hideAddonBlood)
end

return BossHpComp
