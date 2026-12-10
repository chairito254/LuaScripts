-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10671_WarmSelf.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 25

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

local function _doBehaviourTail_0(flow, nodeId, value0, value1)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("tEmojiBubbleKey", value0)
	agent:addSubTreeLocalParam("tEmojiBubbleTimeout", value1)
	flow:setContinue(nodeId)

	return true
end

function _M.executeEventTrigger(flow, eventName)
	if eventName == "OnAddBuffTrigger" then
		return _M._to_94_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 85 then
		return _M._to_96_0(flow)
	end

	if nodeId == 94 then
		return _M._to_95_0(flow)
	end

	if nodeId == 95 then
		return _M._to_85_0(flow)
	end

	if nodeId == 96 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_85_0(flow)
	if not _B(flow, "PBT_CastSkill") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tSkillId", 16710401)
	flow.__agent:addSubTreeLocalParam("tSkillTargetActorId", 0)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tRaycastOpen", false)
	flow.__agent:addSubTreeLocalParam("tCastAbilitySource", 0)
	flow:setContinue(85)

	return true
end

function _M._to_94_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_93_2(flow)

	if _0 then
		flow:setActive()
		_C(94, "DoBehaviour", flow, "PBT_ShowEmojiBubble")

		return _doBehaviourTail_0(flow, 94, "Cold", 5)
	else
		flow:setActiveFail()
	end
end

function _M._to_95_0(flow)
	if not _B(flow, "PBT_Com_Node_Wait") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 5)
	flow:setContinue(95)

	return true
end

function _M._to_96_0(flow)
	if not _B(flow, "PBT_ShowEmojiBubble") then
		return
	end

	return _doBehaviourTail_0(flow, 96, "Happy", 5)
end

function _M._get_0_1(flow)
	return flow:getContextValue("buffId")
end

function _M._get_93_2(flow)
	local _2 = _M._get_0_1(flow)
	local _0 = _2 == 11163

	if _0 then
		return true
	end

	local _3 = _M._get_0_1(flow)
	local _1 = _3 == 11164

	if _1 then
		return true
	end

	return false
end

return _M
