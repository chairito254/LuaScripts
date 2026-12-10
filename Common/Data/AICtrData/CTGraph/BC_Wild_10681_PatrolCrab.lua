-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10681_PatrolCrab.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 12

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_47_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 37 then
		return true
	end

	if nodeId == 47 then
		return _M._to_37_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_37_0(flow)
	if not _B(flow, "PBT_10681_PatrolCrab") then
		return
	end

	local _0 = _M._get_36_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tFollowEntActorID", _0)
	flow.__agent:addSubTreeLocalParam("tFollowStopDist", 2)
	flow.__agent:addSubTreeLocalParam("tStartFollowDist", 0)
	flow:setContinue(37)

	return true
end

function _M._to_47_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_44_1(flow)

	if _0 then
		flow:setActive()
		_C(47, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_36_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tStopDist", 0.2)
		flow.__agent:addSubTreeLocalParam("tMaxTimeout", 5)
		flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
		flow.__agent:addSubTreeLocalParam("tSpeed", 0)
		flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 99999)
		flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 2)
		flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
		flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
		flow:setContinue(47)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_36_1(flow)
	local _0 = flow:getCache(36, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_46_2(flow)

	flow:setCache(36, "1", _0)

	return _0
end

function _M._get_38_3(flow)
	local _0 = _C(42, "GetAoiEntityTableByLevel", flow, 0, 30, 8)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(38, "__iterItem", v)

		if _M._get_39_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_38_2(flow)
	return flow:getCache(38, "__iterItem")
end

function _M._get_39_2(flow)
	local _0 = _M._get_38_2(flow)

	return _C(39, "HasEntityTag", flow, _0, "TE_Wild_PatrolCrabLLeader")
end

function _M._get_41_3(flow)
	local _0 = flow:getCache(46, "__iterItem")

	return _C(41, "GetDistance", flow, _0, 0, false)
end

function _M._get_44_1(flow)
	local _1 = _M._get_38_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_46_2(flow)
	local _0 = _M._get_38_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(46, "__iterItem", v)

		_1 = _M._get_41_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

return _M
