-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10681_PirateCrab_FitghtEachOther_Seek.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 6

local _C = CTHelper.SafeCall

function _M.executeTickLodTrigger(flow)
	return _M._to_0_0(flow)
end

function _M._to_0_0(flow)
	local _3 = _M._get_5_3(flow)
	local _4 = not _3 or next(_3) == nil
	local _0 = not _4

	if _0 then
		flow:setActive()

		local _1 = _M._get_10_2(flow)
		local _2 = flow:getMessageContext()

		_2.sourceActorId = flow.__actorId

		flow:sendMessage(_1, "Msg_10681_FightEachOther_Seek", _2)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_2_3(flow)
	local _4 = _M._get_5_2(flow)
	local _3 = _C(7, "GetPuppetData", flow, _4, "petPrototypeId", true, 0)
	local _0 = _3 == 1068100

	if not _0 then
		return false
	end

	local _5 = _M._get_5_2(flow)
	local _6 = _C(8, "IsInBehavTag", flow, _5, "TB_10681_FightEachOther")
	local _1 = not _6

	if not _1 then
		return false
	end

	local _7 = _M._get_5_2(flow)
	local _2 = _C(14, "HasEntityTag", flow, _7, "TE_Par_10681_FightEachOther")

	if not _2 then
		return false
	end

	return true
end

function _M._get_5_3(flow)
	local _0 = _C(4, "GetAoiEntityTableByLevel", flow, 0, 20, 8)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(5, "__iterItem", v)

		if _M._get_2_3(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_5_2(flow)
	return flow:getCache(5, "__iterItem")
end

function _M._get_9_3(flow)
	local _0 = flow:getCache(10, "__iterItem")

	return _C(9, "GetDistance", flow, _0, 0, false)
end

function _M._get_10_2(flow)
	local _0 = _M._get_5_3(flow)

	if _0 == nil then
		return
	end

	local _1, _2, _3

	for _, v in ipairs(_0) do
		flow:setCache(10, "__iterItem", v)

		_1 = _M._get_9_3(flow)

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
