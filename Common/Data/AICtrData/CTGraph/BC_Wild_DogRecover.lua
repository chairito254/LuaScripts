-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\AICtrData\\CTGraph\\BC_Wild_DogRecover.lua

local CTHelper = require("Common.AI.ConditionTrigger.CTHelper")
local _M = {}

_M.version = 29

local _C = CTHelper.SafeCall

function _M.executeTickLodTrigger(flow)
	return _M._to_83_0(flow)
end

function _M.executeContinue(flow, nodeId)
	if nodeId == 69 then
		return true
	end

	if nodeId == 83 then
		return _M._to_69_0(flow)
	end
end

function _M.checkInterrupt(flow, nodeId)
	return
end

function _M._to_69_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_26_1(flow)

	if _0 then
		flow:setActive()
		_C(69, "DoBehaviour", flow, "PBT_CustomAnimation")
		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tWaitTime", 0)
		flow.__agent:addSubTreeLocalParam("tAnimationKey", "Behav_Love")
		flow.__agent:addSubTreeLocalParam("tAnimationTimeout", 5)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleKey", "Laugh")
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleTimeout", 5)
		flow.__agent:addSubTreeLocalParam("tTimelineTag", "")
		flow.__agent:addSubTreeLocalParam("tNeedLoop", false)
		flow.__agent:addSubTreeLocalParam("tAnimationPlayOnce", false)
		flow.__agent:addSubTreeLocalParam("tEmojiBubbleMustPlayFull", false)
		flow:setContinue(69)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._to_83_0(flow)
	if flow.__isAdditive then
		return
	end

	local _0 = _M._get_26_1(flow)

	if _0 then
		flow:setActive()
		_C(83, "DoBehaviour", flow, "PBT_PlayEffectOnTarget")

		local _1 = _C(86, "GetSelfId", flow)

		flow.__agent:clearSubTreeLocalParams()
		flow.__agent:addSubTreeLocalParam("tEffectName", "Eff_SceneObject_Firework")
		flow.__agent:addSubTreeLocalParam("tTargetActorId", _1)
		flow:setContinue(83)

		return true
	else
		flow:setActiveFail()
	end
end

function _M._get_14_2(flow)
	return flow:getCache(14, "__iterItem")
end

function _M._get_14_3(flow)
	local _0 = _C(16, "GetAoiEntityTableByLevel", flow, 0, 10, 2)
	local _1 = flow:getTempList()

	for k, v in pairs(_0) do
		flow:setCache(14, "__iterItem", v)

		if _M._get_17_2(flow) then
			_1[#_1 + 1] = v
		end
	end

	return _1
end

function _M._get_17_2(flow)
	local _0 = _M._get_38_2(flow)

	if not _0 then
		return false
	end

	local _2 = _M._get_14_2(flow)
	local _3 = _C(18, "GetDistance", flow, _2, 0, false)
	local _1 = _3 <= 10

	if not _1 then
		return false
	end

	return true
end

function _M._get_26_1(flow)
	local _1 = _M._get_14_3(flow)
	local _0 = not _1 or next(_1) == nil

	return not _0
end

function _M._get_38_2(flow)
	local _2 = _M._get_14_2(flow)
	local _0 = _C(37, "IsControllingPet", flow, _2)

	if not _0 then
		return false
	end

	local _3 = _M._get_14_2(flow)
	local _4 = _C(11, "GetControllingPetActorId", flow, _3)
	local _1 = _C(73, "IsEthnicGroup", flow, _4, 1005)

	if not _1 then
		return false
	end

	return true
end

return _M
