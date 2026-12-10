-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10681_PatrolCrab_Interaction.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 38

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "CommonClientMsgTriggerInteract" then
		return _M._to_35_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 35 then
		return _M._to_36_0(flow)
	end

	if nodeId == 38 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_35_0(flow)
	if not _B(flow, "PBT_Behav_Com_MimicryOut") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(35)

	return true
end

function _M._to_36_0(flow)
	flow:setActive()

	local _0 = _C(37, "GetSelfId", flow)

	_A(flow, "DoSysEvent", _0, 2211)

	return _M._to_38_0(flow)
end

function _M._to_38_0(flow)
	if not _B(flow, "PBT_ReadyToFight") then
		return
	end

	local _0 = _C(39, "GetAuthorityPlayer", flow)
	local _1 = _M._get_18_2(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tSensorTgtId", _0)
	flow.__agent:addSubTreeLocalParam("tRandomWaitTime", _1)
	flow.__agent:addSubTreeLocalParam("tShowExclamation", true)
	flow:setContinue(38)

	return true
end

function _M._get_18_2(flow)
	local _0 = _C(17, "RandomInteger", flow, 2, 6)

	return 0.05 * _0
end

return _M
