-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10681_PirateCrab_FitghtEachOther_Fight.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 28

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

local function _doBehaviourTail_0(flow, nodeId, value0, value1, value2, value3, value4, value5, value6, value7, value8)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("tWaitTime", value0)
	agent:addSubTreeLocalParam("tAnimationKey", value1)
	agent:addSubTreeLocalParam("tAnimationTimeout", value2)
	agent:addSubTreeLocalParam("tEmojiBubbleKey", value3)
	agent:addSubTreeLocalParam("tEmojiBubbleTimeout", value4)
	agent:addSubTreeLocalParam("tTimelineTag", value5)
	agent:addSubTreeLocalParam("tNeedLoop", value6)
	agent:addSubTreeLocalParam("tAnimationPlayOnce", value7)
	agent:addSubTreeLocalParam("tEmojiBubbleMustPlayFull", value8)
	flow:setContinue(nodeId)

	return true
end

function _M.executeMessageTrigger(flow, eventName)
	if eventName == "Msg_10681_FightEachOther_Response" then
		return _M._to_5_0(flow)
	end
end

function _M.executeEndTrigger(flow)
	flow:setActive()

	local _0 = _C(6, "GetSelfId", flow)
	local _1 = flow:getMessageContext()

	_1.sourceActorId = flow.__actorId

	flow:sendMessage(_0, "Msg_10681_FightEachOther_End", _1)

	return true
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 3 then
		return _M._to_21_0(flow)
	end

	if nodeId == 5 then
		return _M._to_3_0(flow)
	end

	if nodeId == 7 then
		return _M._to_19_0(flow)
	end

	if nodeId == 10 then
		return true
	end

	if nodeId == 21 then
		return _M._to_7_0(flow)
	end

	if nodeId == 23 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_3_0(flow)
	if not _B(flow, "PBT_TurnToTargetAtYaw") then
		return
	end

	local _0 = _M._get_1_2(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTgtId", _0)
	flow.__agent:addSubTreeLocalParam("tTargetAtYawDegree", 0)
	flow.__agent:addSubTreeLocalParam("tInstant", false)
	flow:setContinue(3)

	return true
end

function _M._to_5_0(flow)
	if not _B(flow, "PBT_MoveToTargetEntity") then
		return
	end

	local _0 = _M._get_1_2(flow)

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tTargetActorId", _0)
	flow.__agent:addSubTreeLocalParam("tStopDist", 3)
	flow.__agent:addSubTreeLocalParam("tMaxTimeout", 7)
	flow.__agent:addSubTreeLocalParam("tFaceTarget", true)
	flow.__agent:addSubTreeLocalParam("tSpeed", 0)
	flow.__agent:addSubTreeLocalParam("tMoveUpdateLevel", 99999)
	flow.__agent:addSubTreeLocalParam("tPathFindType", 0)
	flow.__agent:addSubTreeLocalParam("tSpeedRateType", 0)
	flow.__agent:addSubTreeLocalParam("tUseAccurateArrive", false)
	flow.__agent:addSubTreeLocalParam("tNoBodySize", false)
	flow:setContinue(5)

	return true
end

function _M._to_7_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 7, 0, "Skill_Greed", 1.25, "", 1.25, "", false, true, false)
end

function _M._to_10_0(flow)
	if not _B(flow, "PBT_Com_Happy_New") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tAnimationTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tTimelineTag", "")
	flow.__agent:addSubTreeLocalParam("tNeedLoop", false)
	flow.__agent:addSubTreeLocalParam("tPlayOnce", false)
	flow:setContinue(10)

	return true
end

function _M._to_19_0(flow)
	local _0 = _M._get_12_2(flow)

	if _0 then
		return _M._to_10_0(flow)
	end

	local _2 = _M._get_12_2(flow)
	local _1 = not _2

	if _1 then
		return _M._to_23_0(flow)
	end
end

function _M._to_21_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 21, 0, "Behav_Angry", 3.2, "Angry", 3.2, "", false, true, false)
end

function _M._to_23_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 23, 0, "Behav_Cry", 4, "Mistake", 4, "", false, true, false)
end

function _M._get_1_2(flow)
	return flow:getContextValue("ActorId")
end

function _M._get_12_2(flow)
	local _0 = _M._get_1_2(flow)
	local _1 = _C(14, "GetSelfId", flow)

	return _1 < _0
end

return _M
