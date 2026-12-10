-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10673_StartTrain.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local CTRConst = require("Common.AICt.CTRConst")
local _M = {}

_M.version = 10

local _C = CTHelper.SafeCall
local _P = CTHelper.DoPatrolBehavior
local _A = CTHelper.DoAction

function _M.executeEventTrigger(flow, eventName)
	if eventName == "OnTrainFollowMemberChangeTrigger" then
		return _M._to_2_0(flow)
	end
end

function _M.executeEndTrigger(flow)
	return _M._to_20_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 2 then
		return _M._to_26_0(flow)
	end

	if nodeId == 26 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_2_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_31_2(flow)

	if _0 then
		flow:setActive()
		_C(2, "DoBehaviour", flow, "PBT_AddBuff")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tBuffId", 1145143)
		flow.__agent:addSubTreeLocalParam("duration", -1)
		flow:setContinue(2)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_20_0(flow)
	local _0 = flow.__finishType == CTRConst.FlowFinishType.Break

	if _0 then
		flow:setActive()
		_A(flow, "StopTrainFollow")

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_26_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_21_1(flow)

	if _0 then
		flow:setActive()

		local _1 = _M._get_25_1(flow)

		if _P(flow, 1, _1, 1, nil) then
			flow:setContinue(26)

			return true
		end
	else
		flow:setActiveFail()
	end
end

function _M._get_21_1(flow)
	local _1 = _M._get_25_1(flow)
	local _0 = _1 == 0

	return not _0
end

function _M._get_25_1(flow)
	local _0 = flow:getCache(25, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_27_1(flow)

	flow:setCache(25, "1", _0)

	return _0
end

function _M._get_27_1(flow)
	return _C(27, "GetRouteIdFromEntitySimple", flow, 0)
end

function _M._get_31_2(flow)
	local _2 = flow:getContextValue("oldValue")
	local _0 = _2 > 0

	if not _0 then
		return false
	end

	local _3 = flow:getContextValue("newValue")
	local _1 = _3 == 5

	if not _1 then
		return false
	end

	return true
end

return _M
