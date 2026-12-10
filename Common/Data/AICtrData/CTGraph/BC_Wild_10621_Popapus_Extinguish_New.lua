-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10621_Popapus_Extinguish_New.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 24

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_23_0(flow)
end

function _M.executeEventTrigger(flow, eventName)
	return
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 0 then
		return true
	end

	if nodeId == 1 then
		return _M._to_40_0(flow)
	end

	if nodeId == 2 then
		return true
	end

	if nodeId == 4 then
		return true
	end

	if nodeId == 40 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_1_0(flow)
	if not _B(flow, "PBT_MoveToTargetEntityAtPos") then
		return
	end

	local _0 = _M._get_26_1(flow)
	local _1 = _M._get_48_2(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tStopDist", 0.3)
	flow.__agent:addSubTreeLocalParam("tMaxTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
	flow.__agent:addSubTreeLocalParam("tTargetYaw", _1)
	flow.__agent:addSubTreeLocalParam("tTargetDistance", 12)
	flow.__agent:addSubTreeLocalParam("tNoBodySize", true)
	flow.__agent:addSubTreeLocalParam("tSpeed", 0)
	flow.__agent:addSubTreeLocalParam("tSpeedRateType", 2)
	flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
	flow:setContinue(1)

	return true
end

function _M._to_23_0(flow)
	local _0 = _M._get_11_2(flow)

	if _0 then
		return _M._to_1_0(flow)
	end
end

function _M._to_40_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	local _0 = _M._get_26_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tSkillId", 16210200)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Furious")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 3)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(40)

	return true
end

function _M._get_5_2(flow)
	local _4 = _M._get_25_2(flow)
	local _0 = _C(46, "CheckHasChemState", flow, _4, "STATE_AFLAME_KEY")

	if not _0 then
		return false
	end

	local _3 = _M._get_25_2(flow)
	local _2 = _C(7, "GetDistance", flow, _3, 0, false)
	local _1 = _2 <= 24

	if not _1 then
		return false
	end

	return true
end

function _M._get_11_2(flow)
	local _2 = _M._get_25_3(flow)
	local _3 = not _2 or next(_2) == nil
	local _0 = not _3

	if not _0 then
		return false
	end

	local _1 = _C(8, "CheckCanUseSkill", flow, 0, 16210200)

	if not _1 then
		return false
	end

	return true
end

function _M._get_21_1(flow)
	local _0 = _M._get_25_3(flow)

	return _C(21, "SelectOneByRandom", flow, _0)
end

function _M._get_25_2(flow)
	return flow:getCache(25, "__iterItem")
end

function _M._get_25_3(flow)
	local _0 = _C(27, "GetAoiEntityTableByLevel", flow, 0, 30, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(25, "__iterItem", v)

		if _M._get_5_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_26_1(flow)
	local _0 = flow:getCache(26, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_21_1(flow)

	flow:setCache(26, "1", _0)

	return _0
end

function _M._get_48_2(flow)
	local _0 = _M._get_26_1(flow)
	local _1 = _C(47, "GetSelfId", flow)

	return _C(48, "GetAngleByEntity", flow, _0, _1)
end

return _M
