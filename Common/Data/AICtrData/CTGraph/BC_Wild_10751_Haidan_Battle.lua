-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_Battle.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 9

local _C = CTHelper.SafeCall
local _P = CTHelper.DoPatrolBehavior
local _A = CTHelper.DoAction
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

function _M.executeEventTrigger(flow, eventName)
	if eventName == "LevelMsgTriggerXING" then
		flow:setActive()
		_A(flow, "PlayEffectOnTarget", 0, "Eff_Common_Battle_Break", 5)
		flow:setActive()
		_A(flow, "PlayEffectOnTarget", 0, "Eff_Debuff_stun", 99999)
		flow:setActive()

		local _1 = _C(27, "GetSelfId", flow)

		_A(flow, "playSound", _1, "ui_sfx_parmon_break", 0)

		return _M._to_8_0(flow)
	end

	if eventName == "LevelMsgTriggerDAN" then
		flow:setActive()
		_A(flow, "PlayEffectOnTarget", 0, "Eff_Common_Battle_Break", 5)
		flow:setActive()
		_A(flow, "PlayEffectOnTarget", 0, "Eff_Debuff_stun", 99999)
		flow:setActive()

		local _0 = _C(28, "GetSelfId", flow)

		_A(flow, "playSound", _0, "ui_sfx_parmon_break", 0)

		return _M._to_21_0(flow)
	end
end

function _M.executeEndTrigger(flow)
	flow:setActive()
	_A(flow, "StopEffectOnTarget", 0, "Eff_Debuff_stun")

	return true
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 8 then
		return _M._to_11_0(flow)
	end

	if nodeId == 11 then
		return _M._to_12_0(flow)
	end

	if nodeId == 13 then
		return _M._to_14_0(flow)
	end

	if nodeId == 14 then
		return true
	end

	if nodeId == 17 then
		return _M._to_18_0(flow)
	end

	if nodeId == 18 then
		return true
	end

	if nodeId == 21 then
		return _M._to_22_0(flow)
	end

	if nodeId == 22 then
		return _M._to_19_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_8_0(flow)
	if not _B(flow, "PBT_Behav_Com_MimicryOut") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(8)

	return true
end

function _M._to_11_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 11, 0, "StunLoop", 4, "", 0, "", true, false, false)
end

function _M._to_12_0(flow)
	flow:setActive()
	_A(flow, "StopEffectOnTarget", 0, "Eff_Debuff_stun")

	return _M._to_13_0(flow)
end

function _M._to_13_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 13, 0, "StunEnd", 0, "", 0, "", false, true, false)
end

function _M._to_14_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91618003, 0, nil) then
		flow:setContinue(14)

		return true
	end
end

function _M._to_17_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 17, 0, "StunEnd", 0, "", 0, "", false, true, false)
end

function _M._to_18_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91618002, 0, nil) then
		flow:setContinue(18)

		return true
	end
end

function _M._to_19_0(flow)
	flow:setActive()
	_A(flow, "StopEffectOnTarget", 0, "Eff_Debuff_stun")

	return _M._to_17_0(flow)
end

function _M._to_21_0(flow)
	if not _B(flow, "PBT_Behav_Com_MimicryOut") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow:setContinue(21)

	return true
end

function _M._to_22_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	return _doBehaviourTail_0(flow, 22, 0, "StunLoop", 4, "", 0, "", true, false, false)
end

return _M
