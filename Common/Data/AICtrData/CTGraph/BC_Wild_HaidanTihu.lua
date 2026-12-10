-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_HaidanTihu.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 8

local _P = CTHelper.DoPatrolBehavior
local _B = CTHelper.BeginBehaviourV2

function _M.executeEventTrigger(flow, eventName)
	if eventName == "LevelMsgTriggerGoMiddle" then
		return _M._to_0_0(flow)
	end

	if eventName == "LevelMsgTriggerFlyIn" then
		return _M._to_2_0(flow)
	end

	if eventName == "LevelMsgTriggerEat" then
		return _M._to_5_0(flow)
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 0 then
		return true
	end

	if nodeId == 2 then
		return _M._to_4_0(flow)
	end

	if nodeId == 4 then
		return true
	end

	if nodeId == 5 then
		return _M._to_7_0(flow)
	end

	if nodeId == 7 then
		return _M._to_8_0(flow)
	end

	if nodeId == 8 then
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

	flow:setActive()

	if _P(flow, 1, 91248562, 0, nil) then
		flow:setContinue(0)

		return true
	end
end

function _M._to_2_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91249353, 1, nil) then
		flow:setContinue(2)

		return true
	end
end

function _M._to_4_0(flow)
	if not _B(flow, "PBT_TriggerBlueprint") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tEventName", "Ready")
	flow:setContinue(4)

	return true
end

function _M._to_5_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91249752, 1, nil) then
		flow:setContinue(5)

		return true
	end
end

function _M._to_7_0(flow)
	if not _B(flow, "PBT_TriggerBlueprint") then
		return
	end

	flow.__agent:clearSubTreeLocalParams()
	flow.__agent:addSubTreeLocalParam("tEventName", "Eaten")
	flow:setContinue(7)

	return true
end

function _M._to_8_0(flow)
	if flow.__isAdditive then
		return
	end

	flow:setActive()

	if _P(flow, 1, 91270497, 1, nil) then
		flow:setContinue(8)

		return true
	end
end

return _M
