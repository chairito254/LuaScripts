-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10631_sneakNo3state.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 15

local _C = CTHelper.SafeCall
local _A = CTHelper.DoAction

function _M.executeTickLodTrigger(flow)
	return _M._to_25_0(flow)
end

function _M._to_25_0(flow)
	local _1 = _C(32, "IsChildOfCharState", flow, 0, "SNEAK")
	local _0 = not _1

	if _0 then
		flow:setActive()
		_A(flow, "SetVisionAreaOverride", "visionAreaDefault")

		return true
	else
		flow:setActiveFail()
	end
end

return _M
