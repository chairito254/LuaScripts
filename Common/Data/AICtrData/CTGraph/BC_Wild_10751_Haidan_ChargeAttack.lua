-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_ChargeAttack.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 19

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_57_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 4 then
		return _M._to_5_0(flow)
	end

	if nodeId == 5 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	if nodeId == 4 then
		return _M._get_49_2(flow)
	end
end

function _M._to_4_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_55_1(flow)
	local _1 = _M.checkInterrupt(flow, 4)

	if _0 and not _1 then
		flow:setActive()
		_C(4, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _2 = _M._get_56_2(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _2)
		flow.__agent:addSubTreeLocalParam("tStopDist", 0.5)
		flow.__agent:addSubTreeLocalParam("tMaxTimeout", 10)
		flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
		flow.__agent:addSubTreeLocalParam("tSpeed", 5)
		flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 10)
		flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 2)
		flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
		flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
		flow:setContinue(4)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_5_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tSkillId", 10210220)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", 0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Angry")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 2)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(5)

	return true
end

function _M._to_57_0(flow)
	local _0 = _M._get_55_1(flow)

	if _0 then
		flow:setActive()
		_A(flow, "ShowQuestionMark", 0, "DirectFull")

		return _M._to_4_0(flow)
	else
		flow:setActiveFail()
	end
end

function _M._get_7_3(flow)
	local _0 = _C(6, "GetPerceptibilityTable", flow)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(7, "__iterItem", k)

		if _M._get_23_3(flow) then
			_1[#_1 + 1] = k
		end
	end

	return _1
end

function _M._get_7_2(flow)
	return flow:getCache(7, "__iterItem")
end

function _M._get_23_3(flow)
	local _3 = _M._get_7_2(flow)
	local _4 = _C(24, "GetPerceptibilityValue", flow, _3)
	local _0 = _4 > 0

	if not _0 then
		return false
	end

	local _1 = _M._get_35_2(flow)

	if not _1 then
		return false
	end

	local _2 = _M._get_61_2(flow)

	if not _2 then
		return false
	end

	return true
end

function _M._get_29_2(flow)
	local _1 = _M._get_7_2(flow)
	local _0 = _C(19, "GetControllingPetActorId", flow, _1)

	return _C(29, "GetPetData", flow, _0, "ethnicGroup", true, -1)
end

function _M._get_34_2(flow)
	local _2 = _M._get_29_2(flow)
	local _0 = _2 > 0

	if not _0 then
		return false
	end

	local _3 = _M._get_29_2(flow)
	local _4 = _3 == 1002
	local _1 = not _4

	if not _1 then
		return false
	end

	return true
end

function _M._get_35_2(flow)
	local _2 = _M._get_7_2(flow)
	local _3 = _C(13, "IsControllingPet", flow, _2)
	local _0 = not _3

	if _0 then
		return true
	end

	local _1 = _M._get_34_2(flow)

	if _1 then
		return true
	end

	return false
end

function _M._get_49_2(flow)
	local _2 = _C(45, "GetSelfId", flow)
	local _3 = _M._get_56_2(flow)
	local _4 = _C(44, "GetDistance", flow, _2, _3, false)
	local _0 = _4 > 15

	if _0 then
		return true
	end

	local _5 = _M._get_56_2(flow)
	local _6 = _C(47, "CheckEntityExist", flow, _5)
	local _1 = not _6

	if _1 then
		return true
	end

	return false
end

function _M._get_55_1(flow)
	local _1 = _M._get_7_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_56_2(flow)
	local _0 = _M._get_7_3(flow)

	return _C(56, "GetTableValueByKey", flow, _0, 1)
end

function _M._get_61_2(flow)
	local _2 = _M._get_7_2(flow)
	local _3 = _C(26, "GetTargetBuffLayerCount", flow, _2, 2175101)
	local _0 = _3 > 0

	if _0 then
		return true
	end

	local _4 = _M._get_7_2(flow)
	local _5 = _C(58, "GetControllingPetActorId", flow, _4)
	local _6 = _C(59, "GetTargetBuffLayerCount", flow, _5, 2175101)
	local _1 = _6 > 0

	if _1 then
		return true
	end

	return false
end

return _M
