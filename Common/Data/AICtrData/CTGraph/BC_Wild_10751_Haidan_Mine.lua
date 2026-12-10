-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_Mine.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 21

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_43_0(flow)
end

function _M.executeEndTrigger(flow)
	flow:setActive()

	local _0 = _C(52, "GetSelfId", flow)

	_C(49, "SetEntityCacheValue", flow, _0, "Haidan_10751_MineBusy", 0)

	return true
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 46 then
		return _M._to_47_0(flow)
	end

	if nodeId == 47 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_43_0(flow)
	local _0 = _M._get_41_3(flow)

	if _0 then
		flow:setActive()

		local _1 = _M._get_51_0(flow)

		_C(43, "SetEntityCacheValue", flow, _1, "Haidan_10751_MineBusy", 1)

		return _M._to_46_0(flow)
	else
		flow:setActiveFail()
	end
end

function _M._to_46_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_40_3(flow)

	if _0 then
		flow:setActive()
		_C(46, "DoBehaviour", flow, "PBT_CastSkill")

		local _1 = _M._get_51_0(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
		flow.__agent:addSubTreeLocalParam("tSkillId", 10310510)
		flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", _1)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 0)
		flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
		flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
		flow:setContinue(46)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_47_0(flow)
	if not _B(flow, "PBT_SwitchState") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tCharacterState", "LOCOMOTION")
	flow.__agent:addSubTreeLocalParam("tAnimationKey", "")
	flow:setContinue(47)

	return true
end

function _M._get_2_1(flow)
	local _0 = _M._get_50_0(flow)

	return _C(2, "IsChildOfCharState", flow, _0, "MIMICRY")
end

function _M._get_5_1(flow)
	local _0 = _C(1, "GetSelfId", flow)

	return _C(5, "GetAoiEntityTableByLevel", flow, _0, 10, 14)
end

function _M._get_6_2(flow)
	return flow:getCache(6, "__iterItem")
end

function _M._get_6_3(flow)
	local _0 = _M._get_5_1(flow)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(6, "__iterItem", v)

		if _M._get_84_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_11_3(flow)
	local _3 = _M._get_6_2(flow)
	local _0 = _C(8, "IsEntityType", flow, _3, "ACTOR_TYPE_PLAYER")

	if not _0 then
		return false
	end

	local _4 = _M._get_6_2(flow)
	local _5 = _C(9, "IsControllingPet", flow, _4)
	local _1 = not _5

	if not _1 then
		return false
	end

	local _2 = _M._get_58_1(flow)

	if not _2 then
		return false
	end

	return true
end

function _M._get_13_1(flow)
	local _0 = _M._get_6_2(flow)

	return _C(13, "GetPetMaster", flow, _0)
end

function _M._get_18_2(flow)
	local _0 = _M._get_6_2(flow)

	return _C(18, "GetPetData", flow, _0, "baseFormPet", true, -1)
end

function _M._get_22_7(flow)
	local _0 = _M._get_58_1(flow)

	if not _0 then
		return false
	end

	local _7 = _M._get_6_2(flow)
	local _1 = _C(12, "IsEntityType", flow, _7, "ACTOR_TYPE_PET")

	if not _1 then
		return false
	end

	local _8 = _M._get_13_1(flow)
	local _2 = _C(14, "IsEntityType", flow, _8, "ACTOR_TYPE_PLAYER")

	if not _2 then
		return false
	end

	local _9 = _M._get_13_1(flow)
	local _3 = _C(15, "IsControllingPet", flow, _9)

	if not _3 then
		return false
	end

	local _15 = _M._get_18_2(flow)
	local _4 = _15 > 0

	if not _4 then
		return false
	end

	local _13 = _M._get_18_2(flow)
	local _14 = _13 == 1075100
	local _5 = not _14

	if not _5 then
		return false
	end

	local _10 = _M._get_13_1(flow)
	local _11 = _C(16, "GetControllingPetActorId", flow, _10)
	local _12 = _M._get_6_2(flow)
	local _6 = _11 == _12

	if not _6 then
		return false
	end

	return true
end

function _M._get_24_2(flow)
	local _0 = _M._get_6_2(flow)

	return _C(24, "GetPuppetData", flow, _0, "baseFormPet", true, -1)
end

function _M._get_28_3(flow)
	local _3 = _M._get_6_2(flow)
	local _0 = _C(23, "IsEntityType", flow, _3, "ACTOR_TYPE_PUPPET")

	if not _0 then
		return false
	end

	local _6 = _M._get_24_2(flow)
	local _1 = _6 > 0

	if not _1 then
		return false
	end

	local _4 = _M._get_24_2(flow)
	local _5 = _4 == 1075100
	local _2 = not _5

	if not _2 then
		return false
	end

	return true
end

function _M._get_34_3(flow)
	local _0 = _M._get_6_2(flow)
	local _1 = _M._get_53_0(flow)

	return _C(34, "GetDistance", flow, _0, _1, true)
end

function _M._get_37_4(flow)
	local _4 = _M._get_6_2(flow)
	local _5 = _M._get_53_0(flow)
	local _6 = _4 == _5
	local _0 = not _6

	if not _0 then
		return false
	end

	local _1 = _M._get_54_3(flow)

	if not _1 then
		return false
	end

	local _7 = _M._get_34_3(flow)
	local _2 = _7 >= 0

	if not _2 then
		return false
	end

	local _8 = _M._get_34_3(flow)
	local _3 = _8 <= 0.1

	if not _3 then
		return false
	end

	return true
end

function _M._get_39_1(flow)
	local _1 = _M._get_6_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_40_3(flow)
	local _0 = _M._get_2_1(flow)

	if not _0 then
		return false
	end

	local _1 = _M._get_39_1(flow)

	if not _1 then
		return false
	end

	if false then
		return false
	end

	return true
end

function _M._get_41_3(flow)
	local _0 = _M._get_2_1(flow)

	if not _0 then
		return false
	end

	local _3 = _M._get_50_0(flow)
	local _4 = _C(3, "GetEntityCacheValue", flow, "Haidan_10751_MineBusy", _3)
	local _1 = _4 == 0

	if not _1 then
		return false
	end

	local _2 = _M._get_39_1(flow)

	if not _2 then
		return false
	end

	return true
end

function _M._get_50_0(flow)
	return _C(50, "GetSelfId", flow)
end

function _M._get_51_0(flow)
	return _C(51, "GetSelfId", flow)
end

function _M._get_53_0(flow)
	return _C(53, "GetSelfId", flow)
end

function _M._get_54_3(flow)
	local _0 = _M._get_11_3(flow)

	if _0 then
		return true
	end

	local _1 = _M._get_22_7(flow)

	if _1 then
		return true
	end

	local _2 = _M._get_28_3(flow)

	if _2 then
		return true
	end

	return false
end

function _M._get_58_1(flow)
	local _1 = _M._get_6_2(flow)
	local _0 = _C(57, "IsPlayerInCombat", flow, _1)

	return not _0
end

function _M._get_59_4(flow)
	local _0 = _M._get_83_2(flow)

	if not _0 then
		return false
	end

	local _4 = _M._get_6_2(flow)
	local _5 = _M._get_79_0(flow)
	local _6 = _4 == _5
	local _1 = not _6

	if not _1 then
		return false
	end

	local _8 = _M._get_80_3(flow)
	local _2 = _8 >= 0

	if not _2 then
		return false
	end

	local _7 = _M._get_80_3(flow)
	local _3 = _7 <= 0.45

	if not _3 then
		return false
	end

	return true
end

function _M._get_61_1(flow)
	local _0 = _M._get_6_2(flow)

	return _C(61, "GetPetMaster", flow, _0)
end

function _M._get_65_2(flow)
	local _0 = _M._get_6_2(flow)

	return _C(65, "GetPetData", flow, _0, "baseFormPet", true, -1)
end

function _M._get_69_7(flow)
	local _0 = _M._get_75_1(flow)

	if not _0 then
		return false
	end

	local _7 = _M._get_6_2(flow)
	local _1 = _C(60, "IsEntityType", flow, _7, "ACTOR_TYPE_PET")

	if not _1 then
		return false
	end

	local _8 = _M._get_61_1(flow)
	local _2 = _C(62, "IsEntityType", flow, _8, "ACTOR_TYPE_PLAYER")

	if not _2 then
		return false
	end

	local _9 = _M._get_61_1(flow)
	local _3 = _C(63, "IsControllingPet", flow, _9)

	if not _3 then
		return false
	end

	local _14 = _M._get_65_2(flow)
	local _4 = _14 > 0

	if not _4 then
		return false
	end

	local _12 = _M._get_65_2(flow)
	local _13 = _12 == 1075100
	local _5 = not _13

	if not _5 then
		return false
	end

	local _15 = _M._get_61_1(flow)
	local _10 = _C(70, "GetControllingPetActorId", flow, _15)
	local _11 = _M._get_6_2(flow)
	local _6 = _10 == _11

	if not _6 then
		return false
	end

	return true
end

function _M._get_74_3(flow)
	local _3 = _M._get_6_2(flow)
	local _0 = _C(71, "IsEntityType", flow, _3, "ACTOR_TYPE_PLAYER")

	if not _0 then
		return false
	end

	local _4 = _M._get_6_2(flow)
	local _5 = _C(72, "IsControllingPet", flow, _4)
	local _1 = not _5

	if not _1 then
		return false
	end

	local _2 = _M._get_75_1(flow)

	if not _2 then
		return false
	end

	return true
end

function _M._get_75_1(flow)
	local _0 = _M._get_6_2(flow)

	return _C(75, "IsPlayerInCombat", flow, _0)
end

function _M._get_79_0(flow)
	return _C(79, "GetSelfId", flow)
end

function _M._get_80_3(flow)
	local _0 = _M._get_6_2(flow)
	local _1 = _M._get_79_0(flow)

	return _C(80, "GetDistance", flow, _0, _1, true)
end

function _M._get_83_2(flow)
	local _0 = _M._get_74_3(flow)

	if _0 then
		return true
	end

	local _1 = _M._get_69_7(flow)

	if _1 then
		return true
	end

	return false
end

function _M._get_84_2(flow)
	local _0 = _M._get_37_4(flow)

	if _0 then
		return true
	end

	local _1 = _M._get_59_4(flow)

	if _1 then
		return true
	end

	return false
end

return _M
