-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_SearchOther_Test_1.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 17

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction

function _M.executeTickLodTrigger(flow)
	return _M._to_27_0(flow)
end

function _M._to_27_0(flow)
	local _2 = _M._get_11_1(flow)
	local _3 = not _2 or next(_2) == nil
	local _0 = not _3

	if _0 then
		flow:setActive()

		local _4 = _M._get_11_1(flow)
		local _1 = _C(25, "SelectOneByRandom", flow, _4)

		_A(flow, "PlayEffectOnTarget", _1, "", -1)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_11_1(flow)
	return _C(11, "GetAoiEntityTableByLevel", flow, 0, 30, 32)
end

return _M
