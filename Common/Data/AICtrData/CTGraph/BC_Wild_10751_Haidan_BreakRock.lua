-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_BreakRock.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 5

local _P = CTHelper.DoPatrolBehavior

function _M.executeEventTrigger(flow, eventName)
	if eventName == "LevelMsgTriggerFind" then
		return _M._to_4_0(flow)
	end

	if eventName == "LevelMsgTriggerGo1" then
		return _M._to_5_0(flow)
	end

	if eventName == "LevelMsgTriggerGo2" then
		return _M._to_6_0(flow)
	end

	if eventName == "LevelMsgTriggerGo3" then
		return _M._to_7_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 4 then
		return _M._to_8_0(flow)
	end

	if nodeId == 5 then
		return true
	end

	if nodeId == 6 then
		return true
	end

	if nodeId == 7 then
		return true
	end

	if nodeId == 8 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_4_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91411190, 1, nil) then
		flow:setContinue(4)

		return true
	end
end

function _M._to_5_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91411135, 1, nil) then
		flow:setContinue(5)

		return true
	end
end

function _M._to_6_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91411134, 1, nil) then
		flow:setContinue(6)

		return true
	end
end

function _M._to_7_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91411133, 1, nil) then
		flow:setContinue(7)

		return true
	end
end

function _M._to_8_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91406832, 0, nil) then
		flow:setContinue(8)

		return true
	end
end

return _M
