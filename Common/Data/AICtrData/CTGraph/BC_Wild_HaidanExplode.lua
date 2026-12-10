-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_HaidanExplode.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 19

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_6_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 6 then
		return _M._to_26_0(flow)
	end

	if nodeId == 26 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_6_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_7_2(flow)

	if _0 then
		flow:setActive()
		_C(6, "DoBehaviour", flow, "PBT_MoveToTargetEntity")

		local _1 = _M._get_35_1(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tStopDist", 0.2)
		flow.__agent:addSubTreeLocalParam("tMaxTimeout", 10)
		flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
		flow.__agent:addSubTreeLocalParam("tSpeed", 0)
		flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 99999)
		flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
		flow.__agent:addSubTreeLocalParam("tSpeedRateType", 1)
		flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
		flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
		flow:setContinue(6)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_26_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 1)
	flow.__agent:addSubTreeLocalParam("tSkillId", 10210220)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", 0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Angry")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 2)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(26)

	return true
end

function _M._get_7_2(flow)
	local _2 = _M._get_35_1(flow)
	local _3 = _C(12, "GetPerceptibilityValue", flow, _2)
	local _0 = _3 > 9

	if not _0 then
		return false
	end

	local _1 = _M._get_40_2(flow)

	if not _1 then
		return false
	end

	return true
end

function _M._get_16_1(flow)
	return _C(16, "GetAoiEntityTableByLevel", flow, 0, 30, 2)
end

function _M._get_27_2(flow)
	return _C(27, "GetTargetBuffLayerCount", flow, 0, 10016)
end

function _M._get_35_1(flow)
	local _0 = _C(34, "GetPerceptibilityTable", flow)

	if _0 == nil then
		return
	end

	local key = next(_0)
	local value = _0[key]

	for k, v in pairs(_0) do
		if value < v then
			key, value = k, v
		end
	end

	return key
end

function _M._get_40_2(flow)
	local _2 = _M._get_35_1(flow)
	local _3 = _C(0, "GetTargetBuffLayerCount", flow, _2, 10016)
	local _0 = _3 > 0

	if _0 then
		return true
	end

	local _4 = _M._get_35_1(flow)
	local _5 = _C(39, "GetControllingPetActorId", flow, _4)
	local _6 = _C(41, "GetTargetBuffLayerCount", flow, _5, 10016)
	local _1 = _6 > 0

	if _1 then
		return true
	end

	return false
end

return _M
