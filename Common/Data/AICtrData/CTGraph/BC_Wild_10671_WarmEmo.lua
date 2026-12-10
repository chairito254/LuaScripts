-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10671_WarmEmo.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 26

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_90_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 33 then
		return _M._to_85_0(flow)
	end

	if nodeId == 85 then
		return true
	end

	if nodeId == 90 then
		return _M._to_33_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_33_0(flow)
	if not _B(flow, "PBT_MoveToTargetEntity") then
		return
	end

	local _0 = _M._get_80_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tStopDist", 2)
	flow.__agent:addSubTreeLocalParam("tMaxTimeout", 10)
	flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
	flow.__agent:addSubTreeLocalParam("tSpeed", 0)
	flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 99999)
	flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
	flow.__agent:addSubTreeLocalParam("tSpeedRateType", 0)
	flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
	flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
	flow:setContinue(33)

	return true
end

function _M._to_85_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	local _0 = _M._get_80_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tSkillId", 16710401)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Cool")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(85)

	return true
end

function _M._to_90_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_79_2(flow)

	if _0 then
		flow:setActive()
		_C(90, "DoBehaviour", flow, "PBT_ShowEmojiBubble")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Surprise")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
		flow:setContinue(90)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_71_2(flow)
	local _0 = _M._get_78_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(71, "__iterItem", v)

		_1 = _M._get_73_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_73_3(flow)
	local _0 = flow:getCache(71, "__iterItem")

	return _C(73, "GetDistance", flow, _0, 0, false)
end

function _M._get_78_2(flow)
	return flow:getCache(78, "__iterItem")
end

function _M._get_78_3(flow)
	local _0 = _C(74, "GetAoiEntityTableByLevel", flow, 0, 10, 8)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(78, "__iterItem", v)

		if _M._get_82_4(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_79_2(flow)
	local _2 = _M._get_78_3(flow)
	local _3 = not _2 or next(_2) == nil
	local _0 = not _3

	if not _0 then
		return false
	end

	local _4 = _M._get_80_1(flow)
	local _1 = _C(81, "CheckEntityExist", flow, _4)

	if not _1 then
		return false
	end

	return true
end

function _M._get_80_1(flow)
	local _0 = flow:getCache(80, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_71_2(flow)

	flow:setCache(80, "1", _0)

	return _0
end

function _M._get_82_4(flow)
	local _0 = _M._get_78_2(flow)

	return _C(82, "HasEntityTag", flow, _0, "TE_Wild_Cold", "TE_Wild_IntenseCold", "TE_Wild_ExtremeCold")
end

return _M
