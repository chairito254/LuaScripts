-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10461_AttackIce.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 11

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
	return _M._to_109_0(flow)
end

function _M.executeEndTrigger(flow)
	flow:setActive()

	local _0 = _M._get_90_1(flow)

	_A(flow, "RemoveEntityTag", _0, "TE_Env_BeUsed")

	return true
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 93 then
		return _M._to_94_0(flow)
	end

	if nodeId == 100 then
		return _M._to_110_0(flow)
	end

	if nodeId == 101 then
		return _M._to_102_0(flow)
	end

	if nodeId == 103 then
		return _M._to_104_0(flow)
	end

	if nodeId == 105 then
		return true
	end

	if nodeId == 112 then
		return _M._to_100_0(flow)
	end

	if nodeId == 116 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_93_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_77_2(flow)

	if _0 then
		flow:setActive()
		_C(93, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_90_1(flow)

		return _doBehaviourTail_0(flow, 93, _1, 0.25, 6, true, 1, 99999, 0, 0, false, false)
	else
		flow:setActiveFail()
	end
end

function _M._to_94_0(flow)
	flow:setActive()

	local _0 = _M._get_90_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_BeUsed")
	flow:setActive()

	local _1 = _C(97, "GetSelfId", flow)

	_A(flow, "StartNpcDialog", 1080002, _1)

	return _M._to_112_0(flow)
end

function _M._to_100_0(flow)
	if not _B(flow, "PBT_Com_Angry") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(100)

	return true
end

function _M._to_101_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_77_2(flow)

	if _0 then
		flow:setActive()
		_C(101, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_90_1(flow)

		return _doBehaviourTail_0(flow, 101, _1, 0.5, 6, true, 4, 99999, 0, 2, false, false)
	else
		flow:setActiveFail()
	end
end

function _M._to_102_0(flow)
	flow:setActive()

	local _0 = _M._get_90_1(flow)

	_A(flow, "AddEntityTag", _0, "TE_Env_BeUsed")

	return _M._to_103_0(flow)
end

function _M._to_103_0(flow)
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
	flow:setContinue(103)

	return true
end

function _M._to_104_0(flow)
	flow:setActive()

	local _0 = _M._get_90_1(flow)

	_A(flow, "DestroyEnvObj", _0, 0)

	return _M._to_105_0(flow)
end

function _M._to_105_0(flow)
	if not _B(flow, "PBT_AddBuff") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tBuffId", 1145115)
	flow.__agent:addSubTreeLocalParam("duration", 5)
	flow:setContinue(105)

	return true
end

function _M._to_109_0(flow)
	local _2 = _M._get_91_1(flow)
	local _0 = not _2

	if _0 then
		return _M._to_93_0(flow)
	end

	local _1 = _M._get_91_1(flow)

	if _1 then
		return _M._to_101_0(flow)
	end
end

function _M._to_110_0(flow)
	flow:setActive()

	local _0 = _M._get_90_1(flow)

	_A(flow, "RemoveEntityTag", _0, "TE_Env_BeUsed")

	return _M._to_116_0(flow)
end

function _M._to_112_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _C(111, "CheckCanUseSkill", flow, 0, 14610900)

	if _0 then
		flow:setActive()
		_C(112, "DoBehaviour", flow, "PBT_CastSkill")

		local _1 = _M._get_90_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tWaitTime", 2)
		flow.__agent:addSubTreeLocalParam("tSkillId", 14610900)
		flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
		flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
		flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
		flow:setContinue(112)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_116_0(flow)
	if not _B(flow, "PBT_TriggerBlueprint") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tEventName", "AttackIce")
	flow:setContinue(116)

	return true
end

function _M._get_77_2(flow)
	local _4 = _M._get_81_3(flow)
	local _2 = not _4 or next(_4) == nil
	local _0 = not _2

	if not _0 then
		return false
	end

	local _3 = _M._get_90_1(flow)
	local _1 = _C(84, "CheckEntityExist", flow, _3)

	if not _1 then
		return false
	end

	return true
end

function _M._get_79_3(flow)
	local _2 = _M._get_81_2(flow)
	local _0 = _C(86, "HasEntityTag", flow, _2, "TE_Env_Ice")

	if not _0 then
		return false
	end

	local _4 = _M._get_81_2(flow)
	local _3 = _C(89, "HasEntityTag", flow, _4, "TE_Env_Attaching", "TE_Env_BeUsed")
	local _1 = not _3

	if not _1 then
		return false
	end

	if false then
		return false
	end

	return true
end

function _M._get_81_2(flow)
	return flow:getCache(81, "__iterItem")
end

function _M._get_81_3(flow)
	local _0 = _C(80, "GetAoiEntityTableByLevel", flow, 0, 10, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(81, "__iterItem", v)

		if _M._get_79_3(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_82_2(flow)
	local _0 = _M._get_81_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(82, "__iterItem", v)

		_1 = _M._get_83_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_83_3(flow)
	local _0 = flow:getCache(82, "__iterItem")

	return _C(83, "GetDistance", flow, _0, 0, false)
end

function _M._get_90_1(flow)
	local _0 = flow:getCache(90, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_82_2(flow)

	flow:setCache(90, "1", _0)

	return _0
end

function _M._get_91_1(flow)
	return _C(91, "CheckHasEntityTag", flow, 0, "TE_Wild_10501_Rage")
end

return _M
