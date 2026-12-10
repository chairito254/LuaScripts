-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10671_FollowLeader.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local CTRConst = require("Common.AICt.CTRConst")
local _M = {}

_M.version = 15

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		flow:setActive()
		_A(flow, "AddBuff", 0, 1145142, -1)

		return _M._to_13_0(flow)
	end
end

function _M.executeEndTrigger(flow)
	return _M._to_16_0(flow)
end

function _M._to_13_0(flow)
	local _2 = _M._get_11_1(flow)
	local _0 = _C(12, "CheckEntityExist", flow, _2)

	if _0 then
		flow:setActive()

		local _1 = _M._get_11_1(flow)

		_A(flow, "JoinTrainFollow", _1, 0.2, 0.5, 8, 12, 0)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_16_0(flow)
	local _0 = flow.__finishType == CTRConst.FlowFinishType.Break

	if _0 then
		flow:setActive()
		_A(flow, "StopTrainFollow")

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_11_1(flow)
	return _C(11, "GetLeaderId", flow, 0)
end

return _M
