-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10231_LeaderMsg_FlyawayFromNpc.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 15

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "LevelMsgTriggerFlyaway" then
		return _M._to_84_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 67 then
		return _M._to_89_0(flow)
	end

	if nodeId == 84 then
		return _M._to_67_0(flow)
	end

	if nodeId == 89 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_67_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_74_1(flow)

	if _0 then
		flow:setActive()
		_C(67, "DoBehaviour", flow, "PBT_LeaveTarget")

		local _1 = _M._get_83_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tLeaveDistance", 5)
		flow.__agent:addSubTreeLocalParam("tSpeed", 4)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 2)
		flow.__agent:addSubTreeLocalParam("tMaxTime", 3)
		flow:setContinue(67)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_84_0(flow)
	if not _B(flow, "PBT_SwitchState") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tCharacterState", "FLYING")
	flow.__agent:addSubTreeLocalParam("tAnimationKey", "")
	flow:setContinue(84)

	return true
end

function _M._to_89_0(flow)
	if not _B(flow, "PBT_DestroySelf") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(89)

	return true
end

function _M._get_68_3(flow)
	local _0 = _C(69, "GetAoiEntityTableByLevel", flow, 0, 10, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(68, "__iterItem", v)

		if _M._get_88_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_68_2(flow)
	return flow:getCache(68, "__iterItem")
end

function _M._get_74_1(flow)
	local _1 = _M._get_68_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_81_3(flow)
	local _0 = flow:getCache(82, "__iterItem")

	return _C(81, "GetDistance", flow, _0, 0, false)
end

function _M._get_82_2(flow)
	local _0 = _M._get_68_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(82, "__iterItem", v)

		_1 = _M._get_81_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_83_1(flow)
	local _0 = flow:getCache(83, "target")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_82_2(flow)

	flow:setCache(83, "target", _0)

	return _0
end

function _M._get_88_2(flow)
	local _0 = _M._get_68_2(flow)

	return _C(88, "HasEntityTag", flow, _0, "TE_Env_UniversalMark_A")
end

return _M
