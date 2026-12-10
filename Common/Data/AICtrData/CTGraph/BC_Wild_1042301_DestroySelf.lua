-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_1042301_DestroySelf.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 5

local _C = CTHelper.SafeCall

function _M.executeEventTrigger(flow, eventName)
	if eventName == "IdleMsgTrigger" then
		return _M._to_0_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 0 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_0_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_8_2(flow)

	if _0 then
		flow:setActive()
		_C(0, "DoBehaviour", flow, "PBT_DestroySelf")
		flow.__agent:clearSubTreeLocalParams()
		flow:setContinue(0)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_3_3(flow)
	local _0 = flow:getCache(10, "__iterItem")

	return _C(3, "GetDistance", flow, _0, 0, false)
end

function _M._get_7_3(flow)
	local _0 = _C(4, "GetAoiEntityTableByLevel", flow, 0, 20, 4)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(7, "__iterItem", v)
	end

	return _1
end

function _M._get_8_2(flow)
	local _2 = _M._get_7_3(flow)
	local _3 = not _2 or next(_2) == nil
	local _0 = not _3

	if not _0 then
		return false
	end

	local _4 = _M._get_9_1(flow)
	local _1 = _C(11, "CheckEntityExist", flow, _4)

	if not _1 then
		return false
	end

	return true
end

function _M._get_9_1(flow)
	local _0 = flow:getCache(9, "1")

	if _0 ~= nil then
		return _0
	end

	_0 = _M._get_10_2(flow)

	flow:setCache(9, "1", _0)

	return _0
end

function _M._get_10_2(flow)
	local _0 = _M._get_7_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(10, "__iterItem", v)

		_1 = _M._get_3_3(flow)

		if _3 == nil then
			_2, _3 = v, _1
		end

		if _1 < _3 then
			_2, _3 = v, _1
		end
	end

	return _2
end

return _M
