-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_10751_Haidan_GoHomeEasy.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 8

local _C = CTHelper.SafeCall

function _M.executeEventTrigger(flow, eventName)
	if eventName == "Event_PER_Follow" then
		return _M._to_26_0(flow)
	end

	if eventName == "LevelMsgTriggerOut" then
		flow:setActive()

		local _0 = _M._get_19_0(flow)

		_C(18, "SetAIBlackboardValue", flow, _0, "CounterInt_1", 1)

		return true
	end

	if eventName == "LevelMsgTriggerIn" then
		flow:setActive()

		local _1 = _M._get_19_0(flow)

		_C(24, "SetAIBlackboardValue", flow, _1, "CounterInt_1", 0)

		return true
	end
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 12 then
		return true
	end

	if nodeId == 26 then
		return _M._to_12_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	if nodeId == 12 then
		return _M._get_14_4(flow)
	end

	if nodeId == 26 then
		return _M._get_14_4(flow)
	end
end

function _M._to_12_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_9_3(flow)
	local _1 = _M.checkInterrupt(flow, 12)

	if _0 and not _1 then
		flow:setActive()
		_C(12, "DoBehaviour", flow, "PBT_FollowOneByOne")

		local _2 = _M._get_4_5(flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tFollowEntActorID", _2)
		flow.__agent:addSubTreeLocalParam("tFollowStopDist", 2)
		flow.__agent:addSubTreeLocalParam("tStartFollowDist", 0)
		flow:setContinue(12)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_26_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_9_3(flow)
	local _1 = _M.checkInterrupt(flow, 26)

	if _0 and not _1 then
		flow:setActive()
		_C(26, "DoBehaviour", flow, "PBT_ShowEmojiBubble")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Love")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 2)
		flow:setContinue(26)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_0_2(flow)
	return flow:getContextValue("interactObjectActorId")
end

function _M._get_4_5(flow)
	local _4 = _M._get_0_2(flow)
	local _0 = _C(1, "IsEntityType", flow, _4, "ACTOR_TYPE_PLAYER")

	if _0 then
		local _1 = _M._get_0_2(flow)

		return _1
	end

	local _5 = _M._get_0_2(flow)
	local _2 = _C(2, "IsEntityType", flow, _5, "ACTOR_TYPE_PET")

	if _2 then
		local _6 = _M._get_0_2(flow)
		local _3 = _C(3, "GetPetMaster", flow, _6)

		return _3
	end

	return -1
end

function _M._get_5_1(flow)
	local _0 = _M._get_4_5(flow)

	return _C(5, "IsControllingPet", flow, _0)
end

function _M._get_8_2(flow)
	local _1 = _M._get_4_5(flow)
	local _2 = _C(6, "GetControllingPetActorId", flow, _1)
	local _0 = _C(7, "GetPetData", flow, _2, "baseFormPet", true, -1)

	return _0 == 1062300
end

function _M._get_9_3(flow)
	local _0 = _M._get_5_1(flow)

	if not _0 then
		return false
	end

	local _1 = _M._get_8_2(flow)

	if not _1 then
		return false
	end

	local _3 = _M._get_21_2(flow)
	local _2 = not _3

	if not _2 then
		return false
	end

	return true
end

function _M._get_10_0(flow)
	return _C(10, "GetSelfId", flow)
end

function _M._get_14_4(flow)
	local _4 = _M._get_5_1(flow)
	local _0 = not _4

	if _0 then
		return true
	end

	local _5 = _M._get_8_2(flow)
	local _1 = not _5

	if _1 then
		return true
	end

	local _6 = _M._get_10_0(flow)
	local _7 = _M._get_4_5(flow)
	local _8 = _C(11, "GetDistance", flow, _6, _7, false)
	local _2 = _8 > 10

	if _2 then
		return true
	end

	local _3 = _M._get_21_2(flow)

	if _3 then
		return true
	end

	return false
end

function _M._get_19_0(flow)
	return _C(19, "GetSelfId", flow)
end

function _M._get_21_2(flow)
	local _1 = _M._get_10_0(flow)
	local _0 = _C(20, "GetAIBlackboardValue", flow, _1, "CounterInt_1")

	return _0 == 1
end

return _M
