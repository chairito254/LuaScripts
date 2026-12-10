-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\AI\\BehaviacAgent\\Unit\\Plan\\EventPlan.lua

local class = require("Core.Framework.Class")
local BaseEcologyPlan = require("Common.AI.BehaviacAgent.Unit.Plan.BaseEcologyPlan")
local AiConst = require("Common.Const.AiConst")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("EventPlan")
local TimerManager = require("Core.Timer.TimerManager")
local CallbackHandlerNoGC = require("Core.Common.CallbackHandlerNoGC")
local LoggerConst = require("Core.Log.LoggerConst")
local PlanPool = require("Common.AI.BehaviacAgent.Unit.Plan.PlanPool")
local EventPlan = class.LightClass("EventPlan", BaseEcologyPlan)

function EventPlan:recycleInit(flow, rawData, behaviourID)
	self.rawData = rawData
	self.targetEntity = nil
	self.behaviourID = behaviourID
	self.flow = flow

	flow:setFinishFunc(self.breakPlan, self)

	return true
end

function EventPlan:getPriority()
	return self.rawData.priority or 0
end

function EventPlan:initPlan(entity)
	if not entity then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("event plan init error: entity is nil")
		end

		return false
	end

	self.targetEntity = entity

	return not self.flow:isFinish()
end

function EventPlan:tryRunPlan()
	self.flow:setContinueFlag()

	return true
end

function EventPlan:breakPlan()
	local tTargetEntity = self.targetEntity

	if tTargetEntity == nil then
		return
	end

	self.targetEntity = nil

	tTargetEntity:clearCurrentAIParmonPlan(self)
	TimerManager.addNextFrameCb(CallbackHandlerNoGC.new(self, self.destroy))

	local tPlanType = self:getPlanType()
	local tPlanId = self:getID()
	local flowFinishType = self:getFlowFinishType()

	tTargetEntity:postComponentMethod("onAIPlanFinish", tPlanType, tPlanId, flowFinishType)
	self.flow:dispose()

	self.flow = nil

	EventPlan.ReturnEventPlan(self)
end

function EventPlan:destroy()
	return
end

function EventPlan:getInterruptType()
	return self.rawData.interruptType or AiConst.AIBeInterruptedType.CanInterruptedByHighPriority
end

function EventPlan:checkAbortPlan()
	return self.flow:checkInterrupt()
end

function EventPlan.GetEventPlan(flow, rawData, behaviourID)
	return PlanPool.getNewPlan(AiConst.ParmonPlanType.EventPlan, flow, rawData, behaviourID)
end

function EventPlan.ReturnEventPlan(plan)
	PlanPool.returnPlan(plan)
end

function EventPlan:getPlanType()
	return AiConst.ParmonPlanType.EventPlan
end

function EventPlan:getPlanTagList()
	return self.rawData.behavTag
end

function EventPlan:getID()
	return self.behaviourID
end

function EventPlan:getPlanCD()
	return self.rawData.coolDown
end

function EventPlan:isGroupBehav()
	return self.rawData.isGroupBehav == 1
end

function EventPlan:getFlowFinishType()
	return self.flow and self.flow.__finishType
end

function EventPlan:tickCheckPlanInterrupt()
	return self.flow and self.flow:checkInterrupt()
end

function EventPlan:tickCheckPlanContinue()
	return self.flow and self.flow:checkCanContinue()
end

function EventPlan:tryFlowContinue()
	return self.flow:executeContinue()
end

return EventPlan
