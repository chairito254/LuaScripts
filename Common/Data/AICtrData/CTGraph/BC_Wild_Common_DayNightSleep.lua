-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_Common_DayNightSleep.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 5

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

local function _doBehaviourTail_0(flow, nodeId, value0, value1, value2)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("sleepTimeOut", value0)
	agent:addSubTreeLocalParam("tShowEmojiBubble", value1)
	agent:addSubTreeLocalParam("tisLoop", value2)
	flow:setContinue(nodeId)

	return true
end

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_5_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 1 then
		return true
	end

	if nodeId == 6 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_1_0(flow)
	if not _B(flow, "PBT_Sleep") then
		return
	end

	return _doBehaviourTail_0(flow, 1, 60, true, false)
end

function _M._to_5_0(flow)
	local _2 = _M._get_3_0(flow)
	local _0 = _C(0, "IsSameDayTime", flow, _2, 2)

	if _0 then
		return _M._to_1_0(flow)
	end

	local _3 = _M._get_3_0(flow)
	local _1 = _C(7, "IsSameDayTime", flow, _3, 1)

	if _1 then
		return _M._to_6_0(flow)
	end
end

function _M._to_6_0(flow)
	if not _B(flow, "PBT_Sleep") then
		return
	end

	return _doBehaviourTail_0(flow, 6, 1, false, false)
end

function _M._get_3_0(flow)
	return _C(3, "GetDayTime", flow)
end

return _M
