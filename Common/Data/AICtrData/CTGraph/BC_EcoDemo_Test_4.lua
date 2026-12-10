-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_EcoDemo_Test_4.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 19

local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "SensedMsgTrigger" then
		flow:setActive()
		_A(flow, "SetOverrideCanSwim", 0, 3)

		return _M._to_84_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 83 then
		return true
	end

	if nodeId == 84 then
		return _M._to_82_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_82_0(flow)
	flow:setActive()
	_A(flow, "ClearOverrideCanSwim", 0)

	return _M._to_83_0(flow)
end

function _M._to_83_0(flow)
	if not _B(flow, "PBT_Com_Node_Wait") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 20)
	flow:setContinue(83)

	return true
end

function _M._to_84_0(flow)
	if not _B(flow, "PBT_Com_Node_Wait") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 5)
	flow:setContinue(84)

	return true
end

return _M
