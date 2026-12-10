-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10631_minisnhaixiang.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 12

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction
local _B = CTHelper.BeginBehaviourV2

function _M.executeTickLodTrigger(flow)
	return _M._to_36_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 34 then
		return true
	end

	if nodeId == 35 then
		return _M._to_34_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_33_0(flow)
	local _0 = _C(31, "IsChildOfCharState", flow, 0, "SNEAK")

	if _0 then
		flow:setActive()
		_A(flow, "SetVisionAreaOverride", "visionAreaNone")

		return _M._to_35_0(flow)
	else
		flow:setActiveFail()
	end
end

function _M._to_34_0(flow)
	if not _B(flow, "PBT_Behav_GamePlay_Leave") then
		return
	end

	local _0 = _M._get_32_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tLeaveDistance", 10)
	flow.__agent:addSubTreeLocalParam("tSpeed", 4)
	flow.__agent:addSubTreeLocalParam("tSpeedRateType", 1)
	flow.__agent:addSubTreeLocalParam("tMaxTime", 5)
	flow:setContinue(34)

	return true
end

function _M._to_35_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_27_1(flow)

	if _0 then
		flow:setActive()
		_C(35, "DoBehaviour", flow, "PBT_CustomAnimation")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
		flow.__agent:addSubTreeLocalParam("tAnimationKey", "SneakInGround")
		flow.__agent:addSubTreeLocalParam("tAnimationTimeout", 1)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Naughty")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 3)
		flow.__agent:addSubTreeLocalParam("tTimelineTag", "")
		flow.__agent:addSubTreeLocalParam("tNeedLoop", false)
		flow.__agent:addSubTreeLocalParam("tAnimationPlayOnce", false)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleMustPlayFull", false)
		flow:setContinue(35)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_36_0(flow)
	local _1 = _C(37, "RandomInteger", flow, 0, 100)
	local _0 = _1 > 50

	if _0 then
		return _M._to_33_0(flow)
	end
end

function _M._get_21_2(flow)
	return flow:getCache(21, "__iterItem")
end

function _M._get_21_3(flow)
	local _0 = _C(22, "GetAoiEntityTableByLevel", flow, 0, 10, 12)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(21, "__iterItem", v)

		if _M._get_40_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_27_1(flow)
	local _1 = _M._get_21_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_29_3(flow)
	local _0 = flow:getCache(30, "__iterItem")

	return _C(29, "GetDistance", flow, _0, 0, false)
end

function _M._get_30_2(flow)
	local _0 = _M._get_21_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(30, "__iterItem", v)

		_1 = _M._get_29_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_32_1(flow)
	local _0 = flow:getCache(32, "TargetId")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_30_2(flow)

	flow:setCache(32, "TargetId", _0)

	return _0
end

function _M._get_40_2(flow)
	local _3 = _M._get_21_2(flow)
	local _2 = _C(24, "GetDistance", flow, _3, 0, false)
	local _0 = _2 <= 5

	if not _0 then
		return false
	end

	local _4 = _M._get_21_2(flow)
	local _1 = _C(39, "IsEthnicGroup", flow, _4, 1046)

	if not _1 then
		return false
	end

	return true
end

return _M
