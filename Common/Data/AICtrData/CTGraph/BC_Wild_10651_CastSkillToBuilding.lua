-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10651_CastSkillToBuilding.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 20

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_19_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 16 then
		return true
	end

	if nodeId == 18 then
		return _M._to_32_0(flow)
	end

	if nodeId == 32 then
		return _M._to_16_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_16_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	local _0 = _M._get_3_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tSkillId", 16510900)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(16)

	return true
end

function _M._to_18_0(flow)
	if not _B(flow, "PBT_TurnToTargetAtYaw") then
		return
	end

	local _0 = _M._get_3_1(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTgtId", _0)
	flow.__agent:addSubTreeLocalParam("tTargetAtYawDegree", 0)
	flow.__agent:addSubTreeLocalParam("tInstant", false)
	flow:setContinue(18)

	return true
end

function _M._to_19_0(flow)
	local _1 = _M._get_1_3(flow)
	local _2 = not _1 or next(_1) == nil
	local _0 = not _2

	if _0 then
		return _M._to_18_0(flow)
	end
end

function _M._to_32_0(flow)
	if not _B(flow, "PBT_Wild_10501_DreamDialogue") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("firstDialogueId", 91698800)
	flow.__agent:addSubTreeLocalParam("lastDialogueId", 91698802)
	flow:setContinue(32)

	return true
end

function _M._get_1_2(flow)
	return flow:getCache(1, "__iterItem")
end

function _M._get_1_3(flow)
	local _0 = _C(4, "GetAoiEntityTableByLevel", flow, 0, 30, 256)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(1, "__iterItem", v)

		if _M._get_25_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_3_1(flow)
	local _0 = flow:getCache(3, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_30_2(flow)

	flow:setCache(3, "1", _0)

	return _0
end

function _M._get_25_2(flow)
	local _0 = _M._get_1_2(flow)

	return _C(25, "HasEntityTag", flow, _0, "TE_Env_IceBuilding")
end

function _M._get_30_2(flow)
	local _0 = _M._get_1_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(30, "__iterItem", v)

		_1 = _M._get_31_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

function _M._get_31_3(flow)
	local _0 = flow:getCache(30, "__iterItem")

	return _C(31, "GetDistance", flow, _0, 0, false)
end

return _M
