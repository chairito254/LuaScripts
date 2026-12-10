-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientColdWindSettlementComponent.lua

local Class = require("Core.Framework.Class")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Time = require("Core.Common.Time")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ClientColdWindSettlementComponent = Class.Component("ClientColdWindSettlementComponent")

function ClientColdWindSettlementComponent:ctor()
	self._coldWindSettlementTimerId = nil
	self._coldWindSettlementAreaKey = nil
	self._coldWindNextEligibleTime = {}
	self._coldWindSettlementSerial = 0
	self._coldWindTeamRecipients = {}
	self._coldWindSettlementDestroyed = false
	self._coldWindSettlementLeavingSpace = false
	self._coldWindControlReevalSerial = 0
	self._coldWindControlReevalTimerId = nil
	self._coldWindControlLastVerdict = nil
	self._coldWindControlLastVerdictTargetId = nil
end

function ClientColdWindSettlementComponent:getColdWindSettlementOwner()
	local player = pg.me

	if player ~= nil and not player.destroyed and not player._coldWindSettlementDestroyed then
		if self == player then
			return player
		end

		if Utils.isPet(self) and self.master == player then
			return player
		end
	end

	if Utils.isPuppet(self) and not self._coldWindSettlementDestroyed then
		return self
	end
end

function ClientColdWindSettlementComponent:setColdWindTeamRecipient(target, enabled)
	if self ~= pg.me or self._coldWindSettlementDestroyed then
		return
	end

	self._coldWindTeamRecipients[target] = enabled == true and not target.destroyed and true or nil
end

function ClientColdWindSettlementComponent:_getColdWindEligibilityTarget()
	if self.destroyed or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	if self == pg.me then
		local target = pg.pawn

		if target and not target.destroyed and target.space == self.space and (target == self or Utils.isPet(target) and target.master == self) then
			return target
		end
	elseif Utils.isPuppet(self) and self.isMainAuthority then
		return self
	end
end

function ClientColdWindSettlementComponent:refreshColdWindSettlement()
	local target = self:_getColdWindEligibilityTarget()
	local context = target and target:getColdWindContext()

	if context == nil or not target:isColdWindExposed() then
		self:_stopColdWindSettlement()

		return
	end

	if self._coldWindSettlementTimerId ~= nil and self._coldWindSettlementAreaKey == context.areaKey then
		return
	end

	self:_startColdWindSettlement(target)
end

function ClientColdWindSettlementComponent:_startColdWindSettlement(target)
	self:_stopColdWindSettlement()

	local context = target:getColdWindContext()
	local interval = context and context.config and context.config.buffSettlementInterval

	if context == nil or interval == nil or interval <= 0 then
		return
	end

	local areaKey, now = context.areaKey, Time.realSecondCache

	self._coldWindSettlementAreaKey = areaKey

	local serial = self._coldWindSettlementSerial
	local deadline = self._coldWindNextEligibleTime[areaKey]

	if deadline == nil or deadline <= now then
		local reported = self:_tryReportColdWindEligibility(target)

		deadline = now + interval

		if reported then
			self._coldWindNextEligibleTime[areaKey] = deadline
		end
	end

	if serial ~= self._coldWindSettlementSerial or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	self:_scheduleColdWindSettlement(areaKey, deadline)
end

function ClientColdWindSettlementComponent:_scheduleColdWindSettlement(areaKey, deadline)
	if self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	if self._coldWindSettlementTimerId ~= nil then
		self:removeTimer(self._coldWindSettlementTimerId)
	end

	self._coldWindSettlementSerial = self._coldWindSettlementSerial + 1
	self._coldWindSettlementAreaKey = areaKey
	self._coldWindSettlementTimerId = self:addTimer(math.max(deadline - Time.realSecondCache, 0), CallbackHandler(self, "_onColdWindSettlementTimer", areaKey, deadline, self._coldWindSettlementSerial))
end

function ClientColdWindSettlementComponent:_onColdWindSettlementTimer(areaKey, deadline, serial)
	if serial ~= self._coldWindSettlementSerial or areaKey ~= self._coldWindSettlementAreaKey or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	local timerId = self._coldWindSettlementTimerId

	self._coldWindSettlementTimerId = nil

	if timerId ~= nil then
		self:removeTimer(timerId)
	end

	local target = self:_getColdWindEligibilityTarget()
	local context = target and target:getColdWindContext()

	if context == nil or context.areaKey ~= areaKey or not target:isColdWindExposed() then
		self:refreshColdWindSettlement()

		return
	end

	if deadline > Time.realSecondCache then
		self:_scheduleColdWindSettlement(areaKey, deadline)

		return
	end

	local interval = context.config and context.config.buffSettlementInterval

	if interval == nil or interval <= 0 then
		self:_stopColdWindSettlement()

		return
	end

	local nextDeadline = Time.realSecondCache + interval

	if self:_tryReportColdWindEligibility(target) then
		self._coldWindNextEligibleTime[areaKey] = nextDeadline
	end

	if serial ~= self._coldWindSettlementSerial or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	self:_scheduleColdWindSettlement(areaKey, nextDeadline)
end

function ClientColdWindSettlementComponent:_tryReportColdWindEligibility(target)
	if target == nil or target.destroyed or pg.me == nil or pg.me.destroyed or pg.me:isServerLost() then
		return false
	end

	local teamTarget = self == pg.me and (target == pg.me or Utils.isPet(target) and target.master == pg.me)
	local puppetTarget = self == target and Utils.isPuppet(target) and target.isMainAuthority

	if not teamTarget and not puppetTarget then
		return false
	end

	if puppetTarget and (target.aoi == nil or not target.aoiState or target.authority ~= Const.AUTHORITY_MASTER) then
		return false
	end

	if not target:isColdWindExposed() then
		return false
	end

	local context = target:getColdWindContext()
	local config = context and context.config
	local threshold = config and config.debuffTemperatureThreshold

	if threshold == nil or config.buffId == nil or config.buffId <= 0 then
		return false
	end

	local success, temperature = target:tryGetColdWindTemperature()

	if not success or temperature == nil or threshold <= temperature then
		return false
	end

	if puppetTarget then
		target:serverMsg("RPC_CS_ReportWildColdWindBuffEligibility", context.sandboxId, context.levelItemId, context.cycleSerial)
	else
		pg.me:serverMsg("RPC_CS_ReportColdWindBuffEligibility", context.sandboxId, context.levelItemId, target.id, context.cycleSerial)
	end

	self._coldWindControlLastVerdict = nil
	self._coldWindControlLastVerdictTargetId = nil

	return true
end

function ClientColdWindSettlementComponent:_stopColdWindSettlement()
	self._coldWindSettlementSerial = self._coldWindSettlementSerial + 1

	local timerId = self._coldWindSettlementTimerId

	self._coldWindSettlementTimerId = nil
	self._coldWindSettlementAreaKey = nil

	if timerId ~= nil then
		self:removeTimer(timerId)
	end
end

function ClientColdWindSettlementComponent:_scheduleColdWindReevalOnControlChange()
	if self ~= pg.me or self.destroyed or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	self._coldWindControlReevalSerial = self._coldWindControlReevalSerial + 1

	local serial = self._coldWindControlReevalSerial
	local timerId = self._coldWindControlReevalTimerId

	self._coldWindControlReevalTimerId = nil

	if timerId ~= nil then
		self:removeTimer(timerId)
	end

	self._coldWindControlReevalTimerId = self:addTimer(0, CallbackHandler(self, "_onColdWindControlReevalTimer", serial))
end

function ClientColdWindSettlementComponent:_onColdWindControlReevalTimer(serial)
	if serial ~= self._coldWindControlReevalSerial or self.destroyed or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	self._coldWindControlReevalTimerId = nil

	self:_evaluateColdWindOnControlChange()
end

function ClientColdWindSettlementComponent:_evaluateColdWindOnControlChange()
	if self ~= pg.me or self.destroyed or self._coldWindSettlementDestroyed or self._coldWindSettlementLeavingSpace then
		return
	end

	local target = self:_getColdWindEligibilityTarget()

	if target == nil or target.destroyed or type(target.getColdWindContext) ~= "function" then
		return
	end

	local detectionReported = type(target.hasColdWindDetectionReported) == "function" and target:hasColdWindDetectionReported()
	local context = target:getColdWindContext()
	local temperature, threshold, keepCold

	if context == nil then
		if not detectionReported then
			return
		end

		keepCold = false
	elseif context.config == nil then
		return
	else
		local success, value = target:tryGetColdWindTemperature()

		temperature = value
		threshold = context.config.debuffTemperatureThreshold

		if not success or temperature == nil then
			return
		end

		keepCold = temperature < threshold
	end

	local deduped = keepCold == self._coldWindControlLastVerdict and target.id == self._coldWindControlLastVerdictTargetId

	if deduped then
		return keepCold
	end

	self._coldWindControlLastVerdict = keepCold
	self._coldWindControlLastVerdictTargetId = target.id

	pg.me:serverMsg("RPC_CS_NotifyColdWindControlChange", keepCold)

	return keepCold
end

function ClientColdWindSettlementComponent:_cancelColdWindControlReeval()
	self._coldWindControlReevalSerial = self._coldWindControlReevalSerial + 1

	local timerId = self._coldWindControlReevalTimerId

	self._coldWindControlReevalTimerId = nil
	self._coldWindControlLastVerdict = nil
	self._coldWindControlLastVerdictTargetId = nil

	if timerId ~= nil then
		self:removeTimer(timerId)
	end
end

function ClientColdWindSettlementComponent:EVENT_OnPetControlChanged()
	if self ~= pg.me or self.destroyed or self._coldWindSettlementDestroyed then
		return
	end

	local recipients = {}

	for target in pairs(self._coldWindTeamRecipients) do
		recipients[#recipients + 1] = target
	end

	for _, target in ipairs(recipients) do
		if not target.destroyed then
			target:refreshColdWindRecipient()
		else
			self._coldWindTeamRecipients[target] = nil
		end
	end

	self:refreshColdWindSettlement()
	self:_scheduleColdWindReevalOnControlChange()
end

function ClientColdWindSettlementComponent:onEnterSpace()
	self._coldWindSettlementLeavingSpace = false
	self._coldWindControlLastVerdict = nil
	self._coldWindControlLastVerdictTargetId = nil

	self:_scheduleColdWindReevalOnControlChange()
end

function ClientColdWindSettlementComponent:onLeaveSpace()
	self._coldWindSettlementLeavingSpace = true

	self:_stopColdWindSettlement()
	self:_cancelColdWindControlReeval()

	self._coldWindTeamRecipients = {}
end

function ClientColdWindSettlementComponent:destroy()
	if self._coldWindSettlementDestroyed then
		return
	end

	self._coldWindSettlementDestroyed = true

	self:_stopColdWindSettlement()
	self:_cancelColdWindControlReeval()

	self._coldWindTeamRecipients = {}
	self._coldWindNextEligibleTime = {}
end

return ClientColdWindSettlementComponent
