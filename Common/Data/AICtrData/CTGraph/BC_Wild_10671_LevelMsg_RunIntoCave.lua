-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10671_LevelMsg_RunIntoCave.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 21

local _C = CTHelper.SafeCall
local _P = CTHelper.DoPatrolBehavior

function _M.executeEventTrigger(flow, eventName)
	if eventName == "LevelMsgTriggerRunIntoCave" then
		return _M._to_33_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 30 then
		return true
	end

	if nodeId == 33 then
		return _M._to_30_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_30_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	local _0 = _M._get_27_1(flow)

	if _P(flow, 1, _0, 1, nil) then
		flow:setContinue(30)

		return true
	end
end

function _M._to_33_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_20_1(flow)

	if _0 then
		flow:setActive()
		_C(33, "DoBehaviour", flow, "PBT_AddBuff")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tBuffId", 1145142)
		flow.__agent:addSubTreeLocalParam("duration", -1)
		flow:setContinue(33)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_20_1(flow)
	local _1 = _M._get_26_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_23_2(flow)
	local _1 = _M._get_26_2(flow)
	local _0 = _C(22, "GetDistanceFromEntityToResPointPort", flow, 0, _1)

	return _0 < 5
end

function _M._get_26_3(flow)
	local _0 = _C(25, "GetAoiResPointPortTableByLevel", flow, 0, 10, 0, {
		"TR_NS_GenericTemplate"
	}, nil)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(26, "__iterItem", v)

		if _M._get_23_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_26_2(flow)
	return flow:getCache(26, "__iterItem")
end

function _M._get_27_1(flow)
	local _1 = _M._get_28_2(flow)
	local _0 = _C(21, "UnpackResPointPort", flow, _1, 1)

	return _C(27, "GetRouteIdFromResPoint", flow, false, _0)
end

function _M._get_28_2(flow)
	local _0 = _M._get_26_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(28, "__iterItem", v)

		_1 = _M._get_29_2(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_29_2(flow)
	local _0 = flow:getCache(28, "__iterItem")

	return _C(29, "GetDistanceFromEntityToResPointPort", flow, 0, _0)
end

return _M
