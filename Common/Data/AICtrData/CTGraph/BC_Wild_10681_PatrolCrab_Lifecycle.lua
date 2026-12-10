-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10681_PatrolCrab_Lifecycle.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 31

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_12_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 12 then
		return _M._to_24_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_12_0(flow)
	if not _B(flow, "PBT_Behav_Com_MimicryIn") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(12)

	return true
end

function _M._to_24_0(flow)
	local _0 = _C(35, "IsChildOfCharState", flow, 0, "MIMICRY")

	if _0 then
		flow:setActive()

		local _1 = _C(23, "GetSelfId", flow)

		_A(flow, "DoSysEvent", _1, 2213)

		return true
	else
		flow:setActiveFail()
	end
end

return _M
