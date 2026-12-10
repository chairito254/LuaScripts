-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10463_AttackIce.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 8

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

local function _doBehaviourTail_0(flow, nodeId, value0, value1, value2, value3, value4, value5, value6, value7, value8, value9)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("tTargetActorId", value0)
	agent:addSubTreeLocalParam("tStopDist", value1)
	agent:addSubTreeLocalParam("tMaxTimeout", value2)
	agent:addSubTreeLocalParam("tFaceTarget", value3)
	agent:addSubTreeLocalParam("tSpeed", value4)
	agent:addSubTreeLocalParam("tMoveUpdateLevel", value5)
	agent:addSubTreeLocalParam("tPathFindType", value6)
	agent:addSubTreeLocalParam("tSpeedRateType", value7)
	agent:addSubTreeLocalParam("tUseAccurateArrive", value8)
	agent:addSubTreeLocalParam("tNoBodySize", value9)
	flow:setContinue(nodeId)

	return true
end

function _M.executeTickLodTrigger(flow)
	return _M._to_29_0(flow)
end

function _M.executeEndTrigger(flow)
	flow:setActive()

	local _0 = _M._get_6_1(flow)

	_A(flow, "RemoveEntityTag", _0, "TE_Env_BeUsed")

	return true
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 3 then
		return _M._to_2_0(flow)
	end

	if nodeId == 21 then
		return _M._to_22_0(flow)
	end

	if nodeId == 23 then
		return _M._to_24_0(flow)
	end

	if nodeId == 25 then
		return true
	end

	if nodeId == 33 then
		return true
	end

	if nodeId == 39 then
		return _M._to_30_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_2_0(flow)
	flow:setActive()

	local _0 = _M._get_6_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_BeUsed")
	flow:setActive()

	local _1 = _C(0, "GetSelfId", flow)

	_A(flow, "StartNpcDialog", 1080002, _1)

	return _M._to_39_0(flow)
end

function _M._to_3_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_19_2(flow)

	if _0 then
		flow:setActive()
		_C(3, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_6_1(flow)

		return _doBehaviourTail_0(flow, 3, _1, 0.25, 6, true, 1, 99999, 0, 0, false, false)
	else
		flow:setActiveFail()
	end
end

function _M._to_21_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_19_2(flow)

	if _0 then
		flow:setActive()
		_C(21, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_6_1(flow)

		return _doBehaviourTail_0(flow, 21, _1, 0.5, 6, true, 4, 99999, 0, 2, false, false)
	else
		flow:setActiveFail()
	end
end

function _M._to_22_0(flow)
	flow:setActive()

	local _0 = _M._get_6_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_BeUsed")

	return _M._to_23_0(flow)
end

function _M._to_23_0(flow)
	if not _B(flow, "PBT_CustomLoopAnimation") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Eat")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tAnimationStartKey", "Behav_EatStart")
	flow.__agent:addSubTreeLocalParam("tAnimationLoopKey", "Behav_EatLoop")
	flow.__agent:addSubTreeLocalParam("tAnimationEndKey", "Behav_EatEnd")
	flow.__agent:addSubTreeLocalParam("tAnimationTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tTimelineTag", "")
	flow.__agent:addSubTreeLocalParam("tNeedLoop", false)
	flow.__agent:addSubTreeLocalParam("tAnimationPlayOnce", false)
	flow:setContinue(23)

	return true
end

function _M._to_24_0(flow)
	flow:setActive()

	local _0 = _M._get_6_1(flow)

	_A(flow, "DestroyEnvObj", _0, 0)

	return _M._to_25_0(flow)
end

function _M._to_25_0(flow)
	if not _B(flow, "PBT_AddBuff") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tBuffId", 1145115)
	flow.__agent:addSubTreeLocalParam("duration", 5)
	flow:setContinue(25)

	return true
end

function _M._to_29_0(flow)
	local _2 = _M._get_5_1(flow)
	local _0 = not _2

	if _0 then
		return _M._to_3_0(flow)
	end

	local _1 = _M._get_5_1(flow)

	if _1 then
		return _M._to_21_0(flow)
	end
end

function _M._to_30_0(flow)
	flow:setActive()

	local _0 = _M._get_6_1(flow)

	_A(flow, "RemoveEntityTag", _0, "TE_Env_BeUsed")

	return _M._to_33_0(flow)
end

function _M._to_33_0(flow)
	if not _B(flow, "PBT_TriggerBlueprint") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tEventName", "AttackIce")
	flow:setContinue(33)

	return true
end

function _M._to_39_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _C(38, "CheckCanUseSkill", flow, 0, 14610900)

	if _0 then
		flow:setActive()
		_C(39, "DoBehaviour", flow, "PBT_CastSkill")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tWaitTime", 2)
		flow.__agent:addSubTreeLocalParam("tSkillId", 14610900)
		flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", 0)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
		flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
		flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
		flow:setContinue(39)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_5_1(flow)
	return _C(5, "CheckHasEntityTag", flow, 0, "TE_Wild_10501_Rage")
end

function _M._get_6_1(flow)
	local _0 = flow:getCache(6, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_14_2(flow)

	flow:setCache(6, "1", _0)

	return _0
end

function _M._get_13_3(flow)
	local _0 = flow:getCache(14, "__iterItem")

	return _C(13, "GetDistance", flow, _0, 0, false)
end

function _M._get_14_2(flow)
	local _0 = _M._get_15_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(14, "__iterItem", v)

		_1 = _M._get_13_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_15_3(flow)
	local _0 = _C(16, "GetAoiEntityTableByLevel", flow, 0, 10, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(15, "__iterItem", v)

		if _M._get_17_3(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_15_2(flow)
	return flow:getCache(15, "__iterItem")
end

function _M._get_17_3(flow)
	local _4 = _M._get_15_2(flow)
	local _0 = _C(10, "HasEntityTag", flow, _4, "TE_Env_Ice")

	if not _0 then
		return false
	end

	local _2 = _M._get_15_2(flow)
	local _3 = _C(7, "HasEntityTag", flow, _2, "TE_Env_Attaching", "TE_Env_BeUsed")
	local _1 = not _3

	if not _1 then
		return false
	end

	if false then
		return false
	end

	return true
end

function _M._get_19_2(flow)
	local _3 = _M._get_15_3(flow)
	local _4 = not _3 or next(_3) == nil
	local _0 = not _4

	if not _0 then
		return false
	end

	local _2 = _M._get_6_1(flow)
	local _1 = _C(12, "CheckEntityExist", flow, _2)

	if not _1 then
		return false
	end

	return true
end

return _M
