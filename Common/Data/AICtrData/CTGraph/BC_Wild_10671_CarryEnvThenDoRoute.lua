-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10671_CarryEnvThenDoRoute.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 25

local _C = CTHelper.SafeCall
local _P = CTHelper.DoPatrolBehavior
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_94_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 94 then
		return _M._to_95_0(flow)
	end

	if nodeId == 95 then
		return _M._to_112_0(flow)
	end

	if nodeId == 117 then
		return _M._to_119_0(flow)
	end

	if nodeId == 119 then
		return _M._to_120_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_94_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_98_2(flow)

	if _0 then
		flow:setActive()
		_C(94, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_111_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tStopDist", 0.6)
		flow.__agent:addSubTreeLocalParam("tMaxTimeout", 10)
		flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
		flow.__agent:addSubTreeLocalParam("tSpeed", 0)
		flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 99999)
		flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 0)
		flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
		flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
		flow:setContinue(94)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_95_0(flow)
	if not _B(flow, "PBT_TryAttachPassenger") then
		return
	end

	local _0 = _M._get_111_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tBeTakeTargetId", _0)
	flow:setContinue(95)

	return true
end

function _M._to_112_0(flow)
	flow:setActive()

	local _0 = _M._get_111_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_Be_Take_Back_Going")

	return _M._to_117_0(flow)
end

function _M._to_117_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	local _0 = _M._get_115_1(flow)

	if _P(flow, 1, _0, 1, nil) then
		flow:setContinue(117)

		return true
	end
end

function _M._to_119_0(flow)
	if not _B(flow, "PBT_TryDeteachPassenger") then
		return
	end

	local _0 = _M._get_111_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tBeTakeTargetId", _0)
	flow:setContinue(119)

	return true
end

function _M._to_120_0(flow)
	flow:setActive()

	local _0 = _M._get_111_1(flow)

	_C(120, "AddEntityTag", flow, _0, "TE_Env_Be_Take_Back_End")

	return true
end

function _M._get_98_2(flow)
	local _4 = _M._get_102_3(flow)
	local _2 = not _4 or next(_4) == nil
	local _0 = not _2

	if not _0 then
		return false
	end

	local _3 = _M._get_111_1(flow)
	local _1 = _C(105, "CheckEntityExist", flow, _3)

	if not _1 then
		return false
	end

	return true
end

function _M._get_102_2(flow)
	return flow:getCache(102, "__iterItem")
end

function _M._get_102_3(flow)
	local _0 = _C(101, "GetAoiEntityTableByLevel", flow, 0, 10, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(102, "__iterItem", v)

		if _M._get_114_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_103_2(flow)
	local _0 = _M._get_102_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(103, "__iterItem", v)

		_1 = _M._get_104_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_104_3(flow)
	local _0 = flow:getCache(103, "__iterItem")

	return _C(104, "GetDistance", flow, _0, 0, false)
end

function _M._get_111_1(flow)
	local _0 = flow:getCache(111, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_103_2(flow)

	flow:setCache(111, "1", _0)

	return _0
end

function _M._get_114_2(flow)
	local _2 = _M._get_102_2(flow)
	local _0 = _C(107, "HasEntityTag", flow, _2, "TE_Env_Be_Take_Back")

	if not _0 then
		return false
	end

	local _3 = _M._get_102_2(flow)
	local _1 = _C(113, "CheckCanAttachPassenger", flow, _3)

	if not _1 then
		return false
	end

	return true
end

function _M._get_115_1(flow)
	local _0 = flow:getCache(115, "takeRouteId")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_116_8(flow)

	flow:setCache(115, "takeRouteId", _0)

	return _0
end

function _M._get_116_8(flow)
	return _C(116, "GetRouteIdFromEntity", flow, 0, 0, 0, 0, "", "TakeEnvObj", "", "")
end

return _M
