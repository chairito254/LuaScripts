-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_EcoHabit_IdlePatrol.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 9

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_120_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 120 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_120_0(flow)
	if not _B(flow, "PBT_Behav_Com_IdlePatrol") then
		return
	end

	local _0 = _M._get_121_3(flow)
	local _1 = _M._get_121_4(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("SpeedRateType", _0)
	flow.__agent:addSubTreeLocalParam("Speed", _1)
	flow:setContinue(120)

	return true
end

function _M._get_121_3(flow)
	local _0 = _M._get_123_0(flow)

	return _C(121, "GetPatrolData", flow, _0, 0, 1, 1)
end

function _M._get_121_4(flow)
	local _0 = _M._get_123_0(flow)

	return _C(121, "GetPatrolData", flow, _0, 0, 1, 2)
end

function _M._get_123_0(flow)
	return _C(123, "GetSelfId", flow)
end

return _M
