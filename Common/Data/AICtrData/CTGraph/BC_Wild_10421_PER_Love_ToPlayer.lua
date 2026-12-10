-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10421_PER_Love_ToPlayer.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 41

local _C = CTHelper.SafeCall

function _M.executeEventTrigger(flow, eventName)
	if eventName == "Event_PER_Love" then
		return _M._to_59_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 59 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_59_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_36_1(flow)

	if _0 then
		flow:setActive()
		_C(59, "DoBehaviour", flow, "PBT_Wild_10421_LoveFollow")

		local _1 = _M._get_47_2(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tTarget", _1)
		flow.__agent:addSubTreeLocalParam("tFollowStopDist", 2)
		flow.__agent:addSubTreeLocalParam("tLoveTime", 10)
		flow:setContinue(59)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_36_1(flow)
	local _0 = flow:getSubMacro("BCM_Common_CheckPER")
	local _1 = _M._get_47_2(flow)

	_0:setContextValue("tActorId", _1)

	local _2 = _0:getMacroValue("tIsPlayer")

	flow:clearSubMacro(_0)

	return _2
end

function _M._get_47_2(flow)
	return flow:getContextValue("interactObjectActorId")
end

return _M
