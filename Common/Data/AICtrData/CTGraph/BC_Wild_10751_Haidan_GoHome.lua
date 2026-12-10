-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_GoHome.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local CTRConst = require("Common.AICt.CTRConst")
local _M = {}

_M.version = 8

local _C = CTHelper.SafeCall

local function _doBehaviourTail_0(flow, nodeId, value0, value1, value2)
	local agent = flow.__agent

	agent:clearSubTreeLocalParams()
	agent:addSubTreeLocalParam("tFollowEntActorID", value0)
	agent:addSubTreeLocalParam("tFollowStopDist", value1)
	agent:addSubTreeLocalParam("tStartFollowDist", value2)
	flow:setContinue(nodeId)

	return true
end

function _M.executeEventTrigger(flow, eventName)
	if eventName == "Event_PER_Follow" then
		return _M._to_26_0(flow)
	end

	if eventName == "LevelMsgTriggerOut" then
		flow:setActive()

		local _0 = _M._get_20_0(flow)

		_C(18, "SetAIBlackboardValue", flow, _0, "CounterInt_1", 1)
		flow:setActive()
		_C(35, "SetEntityCacheValue", flow, 0, "Haidan_10751_Love", 0)

		return true
	end

	if eventName == "LevelMsgTriggerIn" then
		flow:setActive()

		local _1 = _M._get_20_0(flow)

		_C(21, "SetAIBlackboardValue", flow, _1, "CounterInt_1", 0)

		return true
	end
end

function _M.executeEndTrigger(flow)
	return _M._to_34_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 24 then
		return true
	end

	if nodeId == 25 then
		return _M._to_32_0(flow)
	end

	if nodeId == 32 then
		return true
	end
end

function _M.checkInterrupt(flow, nodeId)
	if nodeId == 24 then
		return _M._get_17_4(flow)
	end

	if nodeId == 25 then
		return _M._get_17_4(flow)
	end

	if nodeId == 32 then
		return _M._get_17_4(flow)
	end
end

function _M._to_24_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_23_3(flow)
	local _1 = _M.checkInterrupt(flow, 24)

	if _0 and not _1 then
		flow:setActive()
		_C(24, "DoBehaviour", flow, "PBT_FollowOneByOne")

		local _2 = _M._get_1_5(flow)

		return _doBehaviourTail_0(flow, 24, _2, 2, 0)
	else
		flow:setActiveFail()
	end
end

function _M._to_25_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_23_3(flow)
	local _1 = _M.checkInterrupt(flow, 25)

	if _0 and not _1 then
		flow:setActive()
		_C(25, "DoBehaviour", flow, "PBT_ShowEmojiBubble")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Love")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 2)
		flow:setContinue(25)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_26_0(flow)
	local _0 = _M._get_30_2(flow)

	if _0 then
		return _M._to_24_0(flow)
	end

	local _2 = _M._get_30_2(flow)
	local _1 = not _2

	if _1 then
		return _M._to_28_0(flow)
	end
end

function _M._to_28_0(flow)
	local _0 = _M._get_23_3(flow)

	if _0 then
		flow:setActive()
		_C(28, "SetEntityCacheValue", flow, 0, "Haidan_10751_Love", 1)

		return _M._to_25_0(flow)
	else
		flow:setActiveFail()
	end
end

function _M._to_32_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_23_3(flow)
	local _1 = _M.checkInterrupt(flow, 32)

	if _0 and not _1 then
		flow:setActive()
		_C(32, "DoBehaviour", flow, "PBT_FollowOneByOne")

		local _2 = _M._get_1_5(flow)

		return _doBehaviourTail_0(flow, 32, _2, 2, 0)
	else
		flow:setActiveFail()
	end
end

function _M._to_34_0(flow)
	local _0 = flow.__finishType == CTRConst.FlowFinishType.Interrupt

	if _0 then
		flow:setActive()
		_C(34, "SetEntityCacheValue", flow, 0, "Haidan_10751_Love", 0)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_0_2(flow)
	return flow:getContextValue("interactObjectActorId")
end

function _M._get_1_5(flow)
	local _5 = _M._get_0_2(flow)
	local _0 = _C(3, "IsEntityType", flow, _5, "ACTOR_TYPE_PLAYER")

	if _0 then
		local _1 = _M._get_0_2(flow)

		return _1
	end

	local _4 = _M._get_0_2(flow)
	local _2 = _C(2, "IsEntityType", flow, _4, "ACTOR_TYPE_PET")

	if _2 then
		local _6 = _M._get_0_2(flow)
		local _3 = _C(4, "GetPetMaster", flow, _6)

		return _3
	end

	return -1
end

function _M._get_5_1(flow)
	local _0 = _M._get_1_5(flow)

	return _C(5, "IsControllingPet", flow, _0)
end

function _M._get_8_2(flow)
	local _1 = _M._get_1_5(flow)
	local _2 = _C(6, "GetControllingPetActorId", flow, _1)
	local _0 = _C(7, "GetPetData", flow, _2, "baseFormPet", true, -1)

	return _0 == 1062300
end

function _M._get_11_0(flow)
	return _C(11, "GetSelfId", flow)
end

function _M._get_13_2(flow)
	local _1 = _M._get_11_0(flow)
	local _0 = _C(12, "GetAIBlackboardValue", flow, _1, "CounterInt_1")

	return _0 == 1
end

function _M._get_17_4(flow)
	local _7 = _M._get_5_1(flow)
	local _0 = not _7

	if _0 then
		return true
	end

	local _8 = _M._get_8_2(flow)
	local _1 = not _8

	if _1 then
		return true
	end

	local _4 = _M._get_11_0(flow)
	local _5 = _M._get_1_5(flow)
	local _6 = _C(9, "GetDistance", flow, _4, _5, false)
	local _2 = _6 > 15

	if _2 then
		return true
	end

	local _3 = _M._get_13_2(flow)

	if _3 then
		return true
	end

	return false
end

function _M._get_20_0(flow)
	return _C(20, "GetSelfId", flow)
end

function _M._get_23_3(flow)
	local _0 = _M._get_5_1(flow)

	if not _0 then
		return false
	end

	local _1 = _M._get_8_2(flow)

	if not _1 then
		return false
	end

	local _3 = _M._get_13_2(flow)
	local _2 = not _3

	if not _2 then
		return false
	end

	return true
end

function _M._get_30_2(flow)
	local _0 = _C(29, "GetEntityCacheValue", flow, "Haidan_10751_Love", 0)

	return _0 == 1
end

return _M
