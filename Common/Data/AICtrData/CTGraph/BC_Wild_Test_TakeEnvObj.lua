-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_Test_TakeEnvObj.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 32

local _C = CTHelper.SafeCall
local _P = CTHelper.DoPatrolBehavior
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

local function _doBehaviourTail_0(flow, nodeId, value0)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("tBeTakeTargetId", value0)
	flow:setContinue(nodeId)

	return true
end

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_41_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 25 then
		return _M._to_26_0(flow)
	end

	if nodeId == 26 then
		return _M._to_86_0(flow)
	end

	if nodeId == 42 then
		return _M._to_43_0(flow)
	end

	if nodeId == 43 then
		return _M._to_88_0(flow)
	end

	if nodeId == 52 then
		return _M._to_56_0(flow)
	end

	if nodeId == 56 then
		return _M._to_87_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	if nodeId == 25 then
		return _M._get_84_2(flow)
	end
end

function _M._to_25_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_76_1(flow)
	local _1 = _M.checkInterrupt(flow, 25)

	if _0 and not _1 then
		flow:setActive()
		_C(25, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _2 = _M._get_18_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _2)
		flow.__agent:addSubTreeLocalParam("tStopDist", 0.6)
		flow.__agent:addSubTreeLocalParam("tMaxTimeout", 10)
		flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
		flow.__agent:addSubTreeLocalParam("tSpeed", 0)
		flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 10)
		flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 2)
		flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
		flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
		flow:setContinue(25)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_26_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_85_1(flow)

	if _0 then
		flow:setActive()
		_C(26, "DoBehaviour", flow, "PBT_TryAttachPassenger")

		local _1 = _M._get_18_1(flow)

		return _doBehaviourTail_0(flow, 26, _1)
	else
		flow:setActiveFail()
	end
end

function _M._to_41_0(flow)
	local _2 = _M._get_38_1(flow)
	local _0 = _2 > 0

	if _0 then
		return _M._to_52_0(flow)
	end

	local _3 = _M._get_38_1(flow)
	local _1 = _3 == 0

	if _1 then
		return _M._to_25_0(flow)
	end
end

function _M._to_42_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	local _0 = _M._get_32_1(flow)

	if _P(flow, 1, _0, 1, nil) then
		flow:setContinue(42)

		return true
	end
end

function _M._to_43_0(flow)
	if not _B(flow, "PBT_TryDeteachPassenger") then
		return
	end

	local _0 = _M._get_18_1(flow)

	return _doBehaviourTail_0(flow, 43, _0)
end

function _M._to_52_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	local _0 = _M._get_32_1(flow)

	if _P(flow, 1, _0, 1, nil) then
		flow:setContinue(52)

		return true
	end
end

function _M._to_56_0(flow)
	if not _B(flow, "PBT_TryDeteachPassenger") then
		return
	end

	local _0 = _M._get_18_1(flow)

	return _doBehaviourTail_0(flow, 56, _0)
end

function _M._to_86_0(flow)
	flow:setActive()

	local _0 = _M._get_18_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_Be_Take_Back_Going")

	return _M._to_42_0(flow)
end

function _M._to_87_0(flow)
	flow:setActive()

	local _0 = _M._get_18_1(flow)

	_C(87, "AddEntityTag", flow, _0, "TE_Env_Be_Take_Back_End")

	return true
end

function _M._to_88_0(flow)
	flow:setActive()

	local _0 = _M._get_18_1(flow)

	_C(88, "AddEntityTag", flow, _0, "TE_Env_Be_Take_Back_End")

	return true
end

function _M._get_3_3(flow)
	return flow:getCache(3, "__iterItem")
end

function _M._get_3_2(flow)
	local _0 = _C(68, "GetAoiEntityTableByLevel", flow, 0, 30, 256)

	if _0 == nil then
		return
	end

	local _1 = flow:getTempList()

	for k, v in ipairs(_0) do
		flow:setCache(3, "__iterItem", v)

		if _M._get_11_3(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_11_3(flow)
	local _3 = _M._get_3_3(flow)
	local _0 = _C(5, "HasEntityTag", flow, _3, "TE_Env_Be_Take_Back")

	if not _0 then
		return false
	end

	local _4 = _M._get_3_3(flow)
	local _1 = _C(27, "CheckCanAttachPassenger", flow, _4)

	if not _1 then
		return false
	end

	local _5 = _M._get_3_3(flow)
	local _6 = _C(61, "HasEntityTag", flow, _5, "TE_Env_Be_Take_Back_End")
	local _2 = not _6

	if not _2 then
		return false
	end

	return true
end

function _M._get_12_1(flow)
	local _0 = flow:getCache(12, "canBeTake")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_3_2(flow)

	flow:setCache(12, "canBeTake", _0)

	return _0
end

function _M._get_15_2(flow)
	local _0 = _M._get_12_1(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(15, "__iterItem", v)

		_1 = _M._get_16_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_16_3(flow)
	local _0 = flow:getCache(15, "__iterItem")

	return _C(16, "GetDistance", flow, 0, _0, false)
end

function _M._get_18_1(flow)
	local _0 = flow:getCache(18, "beTakeTargetId")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_15_2(flow)

	flow:setCache(18, "beTakeTargetId", _0)

	return _0
end

function _M._get_32_1(flow)
	local _0 = flow:getCache(32, "takeRouteId")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_67_8(flow)

	flow:setCache(32, "takeRouteId", _0)

	return _0
end

function _M._get_38_1(flow)
	local _0 = flow:getCache(38, "beTakeEnvObjId")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_80_0(flow)

	flow:setCache(38, "beTakeEnvObjId", _0)

	return _0
end

function _M._get_67_8(flow)
	return _C(67, "GetRouteIdFromEntity", flow, 0, 0, 0, 0, "", "TakeEnvObj", "", "")
end

function _M._get_76_1(flow)
	local _1 = _M._get_12_1(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_80_0(flow)
	return _C(80, "GetAttachedPassengerActorId", flow)
end

function _M._get_84_2(flow)
	local _0 = _M._get_18_1(flow)

	return _C(84, "HasEntityTag", flow, _0, "TE_Env_Be_Take_Back_Going")
end

function _M._get_85_1(flow)
	local _0 = _M._get_84_2(flow)

	return not _0
end

return _M
