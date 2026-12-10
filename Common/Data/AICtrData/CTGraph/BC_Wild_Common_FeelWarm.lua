-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_Common_FeelWarm.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 9

local _C = CTHelper.SafeCall
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "OnRemoveBuffTrigger" then
		return _M._to_16_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 1 then
		return true
	end

	if nodeId == 16 then
		return _M._to_1_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_1_0(flow)
	if not _B(flow, "PBT_CustomAnimation") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
	flow.__agent:addSubTreeLocalParam("tAnimationKey", "Behav_Happy")
	flow.__agent:addSubTreeLocalParam("tAnimationTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Love")
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
	flow.__agent:addSubTreeLocalParam("tTimelineTag", "")
	flow.__agent:addSubTreeLocalParam("tNeedLoop", true)
	flow.__agent:addSubTreeLocalParam("tAnimationPlayOnce", false)
	flow.__agent:addSubTreeLocalParam("tEmojiBubbleMustPlayFull", false)
	flow:setContinue(1)

	return true
end

function _M._to_16_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_21_2(flow)

	if _0 then
		flow:setActive()
		_C(16, "DoBehaviour", flow, "PBT_Wild_10501_DreamDialogue")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("firstDialogueId", 91812031)
		flow.__agent:addSubTreeLocalParam("lastDialogueId", 91812032)
		flow:setContinue(16)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_18_1(flow)
	return flow:getContextValue("buffId")
end

function _M._get_21_2(flow)
	local _2 = _M._get_18_1(flow)
	local _0 = _2 == 11163

	if _0 then
		return true
	end

	local _3 = _M._get_18_1(flow)
	local _1 = _3 == 11164

	if _1 then
		return true
	end

	return false
end

return _M
