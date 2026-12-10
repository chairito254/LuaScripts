-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientPlayerHomeSeasonComponent.lua

local class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local NoticeDef = require("Common.NoticeDef")
local PropertyTypes = require("Core.PropertySync.PropertyTypes")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Utils = require("Common.Utils.Utils")
local HOME_SEASON_CELEBRATION_INVITE_STATE_ATTRIBUTE = "homeSeasonCelebrationInviteState"
local ClientPlayerHomeSeasonComponent = class.Component("ClientPlayerHomeSeasonComponent")

function ClientPlayerHomeSeasonComponent:onEnterSpace()
	self:refreshHomeCampSeasonScene()
end

function ClientPlayerHomeSeasonComponent:refreshHomeCampSeasonScene()
	local space = self.space

	if space and space:isHomeCamp() then
		space:postComponentMethod("refreshHomeSeasonStationScene")
	end
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonChanged(ov, nv)
	facade:sendMsgToUI(MessageName.HOME_SEASON_CHANGE, {
		oldV = ov,
		newV = nv
	})
	self:refreshHomeCampSeasonScene()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonId_changed(ov, nv)
	self:notifyHomeSeasonChanged(ov, nv)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonUnlockTs_changed(ov, nv)
	self:notifyHomeSeasonChanged(ov, nv)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonStageId_changed(ov, nv)
	facade:sendMsgToUI(MessageName.HOME_SEASON_STAGE_CHANGE, {
		oldV = ov,
		newV = nv
	})
	self:refreshHomeCampSeasonScene()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonOrderList_changed(ov, nv)
	facade:sendMsgToUI(MessageName.ON_HOME_ORDER_LIST_CHANGED)
end

function ClientPlayerHomeSeasonComponent:reqSubmitHomeSeasonOrder(insId, onSuccess)
	self:serverMsg("RPC_CS_SubmitHomeSeasonOrder", insId, function(res)
		if res == NoticeDef.SUCCESS then
			if onSuccess then
				onSuccess()
			end

			facade:sendMsgToUI(MessageName.ON_HOME_ORDER_LIST_CHANGED)
		else
			pg.global.showBubbleMessage(res)
		end
	end)
end

function ClientPlayerHomeSeasonComponent:reqSubmitHomeSeasonConstructionOrder(orderId, callback)
	self:serverMsg("RPC_CS_SubmitHomeSeasonConstructionOrder", orderId, callback)
end

function ClientPlayerHomeSeasonComponent:reqRefreshHomeSeasonConstructionOrder(orderId, callback)
	self:serverMsg("RPC_CS_RefreshHomeSeasonConstructionOrder", orderId, callback)
end

function ClientPlayerHomeSeasonComponent:reqReceiveHomeSeasonCombinedReward(rewardId, callback)
	self:serverMsg("RPC_CS_ReceiveHomeSeasonCombinedConstructionReward", rewardId, callback)
end

function ClientPlayerHomeSeasonComponent:RPC_SC_ReceiveHomeSeasonCombinedConstructionRewardResult(response)
	local result = response[1]

	if result.flag then
		self:notifyHomeSeasonStationBuildChanged()
	else
		pg.global.showBubbleMessage(result.noticeId or NoticeDef.GET_REWARD_FAIL)
	end
end

function ClientPlayerHomeSeasonComponent:RPC_SC_RefreshHomeSeasonConstructionOrdersResult(response)
	local result = response[1]

	if result.flag then
		facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_TASK_CHANGED, {
			refreshState = result.state
		})
	else
		pg.global.showBubbleMessage(NoticeDef.ERROR_INTERACT_EXEC_FAIL)
		facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_TASK_CHANGED, {
			refreshFailed = true
		})
	end
end

function ClientPlayerHomeSeasonComponent:RPC_SC_SubmitHomeSeasonConstructionOrderResult(response)
	local result = response[1]

	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_ORDER_RESULT, {
		isRefresh = false,
		orderId = result.orderId,
		response = result
	})
end

function ClientPlayerHomeSeasonComponent:RPC_SC_RefreshHomeSeasonConstructionOrderResult(response)
	local result = response[1]

	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_ORDER_RESULT, {
		isRefresh = true,
		orderId = result.orderId,
		response = result
	})
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonProgressChanged()
	facade:sendMsgToUI(MessageName.HOME_SEASON_PROGRESS_CHANGE)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCollectionScore_changed(ov, nv)
	self:notifyHomeSeasonProgressChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCollectionRewardStateMap_changed(ov, nv)
	self:notifyHomeSeasonProgressChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCollectionRewardState_added(rewardRowId, rewardState)
	self:notifyHomeSeasonProgressChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCollectionRewardState_deleted(rewardRowId, rewardState)
	self:notifyHomeSeasonProgressChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCollectionRewardState_changed(ov, nv, rewardRowId)
	self:notifyHomeSeasonProgressChanged()
end

function ClientPlayerHomeSeasonComponent:handleHomeSeasonCelebrationResponse(result, callback)
	if result ~= NoticeDef.SUCCESS then
		pg.global.showBubbleMessage(result)
	end

	if callback then
		callback(result)
	end
end

function ClientPlayerHomeSeasonComponent:reqStartHomeSeasonCelebration(festivalId, callback)
	self:serverMsg("RPC_CS_StartHomeSeasonCelebration", festivalId, function(result)
		self:handleHomeSeasonCelebrationResponse(result, callback)
	end)
end

function ClientPlayerHomeSeasonComponent:reqBeginHomeSeasonCelebration(callback)
	self:serverMsg("RPC_CS_BeginHomeSeasonCelebration", function(result)
		self:handleHomeSeasonCelebrationResponse(result, callback)
	end)
end

function ClientPlayerHomeSeasonComponent:reqCancelHomeSeasonCelebration(callback)
	self:serverMsg("RPC_CS_CancelHomeSeasonCelebration", function(result)
		self:handleHomeSeasonCelebrationResponse(result, callback)
	end)
end

function ClientPlayerHomeSeasonComponent:queryHomeSeasonCelebrationInviteStates(ownerUids, callback)
	if #ownerUids == 0 then
		callback({})

		return
	end

	self:callService("UserDataService", "batchGetAttribute", {
		ownerUids,
		{
			HOME_SEASON_CELEBRATION_INVITE_STATE_ATTRIBUTE
		}
	}, CallbackHandler(self, "onQueryHomeSeasonCelebrationInviteStates", ownerUids, callback), {
		callerId = self.uid
	})
end

function ClientPlayerHomeSeasonComponent:onQueryHomeSeasonCelebrationInviteStates(ownerUids, callback, result, response)
	if not result.status then
		callback(nil)

		return
	end

	local stateByOwner = {}

	for _, ownerUid in ipairs(ownerUids) do
		stateByOwner[ownerUid] = false
	end

	if response.Results then
		for _, item in ipairs(response.Results) do
			stateByOwner[item.Uid] = item.AttributesMap[HOME_SEASON_CELEBRATION_INVITE_STATE_ATTRIBUTE] or false
		end
	end

	callback(stateByOwner)
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonTaskChanged(taskId)
	facade:sendMsgToUI(MessageName.HOME_SEASON_TASK_CHANGED, taskId)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskStateMap_changed(ov, nv)
	self:notifyHomeSeasonTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskState_changed(ov, nv, taskId)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskState_added(taskId, taskState)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskState_deleted(taskId, taskState)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskPendingRewardMap_changed(ov, nv)
	self:notifyHomeSeasonTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskPendingReward_changed(ov, nv, taskId)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskPendingReward_added(taskId, pendingRewardCount)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonTaskPendingReward_deleted(taskId, pendingRewardCount)
	self:notifyHomeSeasonTaskChanged(taskId)

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:reqReceiveHomeSeasonTaskReward(taskId, callback)
	self:serverMsg("RPC_CS_ReceiveHomeSeasonTaskReward", taskId, callback)
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonBuffChanged()
	facade:sendMsgToUI(MessageName.HOME_SEASON_BUFF_CHANGE)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffClaimTs_changed()
	self:notifyHomeSeasonBuffChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffClaimBuffId_changed()
	self:notifyHomeSeasonBuffChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffSyncDayKey_changed()
	self:notifyHomeSeasonBuffChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffStateMap_changed(ov, nv)
	self:notifyHomeSeasonBuffChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffState_changed(ov, nv, buffId)
	self:notifyHomeSeasonBuffChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffEffectCount_changed(ov, nv, buffId)
	self:notifyHomeSeasonBuffChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffTime_changed(ov, nv, buffId)
	self:notifyHomeSeasonBuffChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffState_added(buffId, state)
	self:notifyHomeSeasonBuffChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonBuffState_deleted(buffId, state)
	self:notifyHomeSeasonBuffChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonStationTaskChanged(taskId)
	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_TASK_CHANGED, taskId)
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonStationBuildChanged()
	facade:sendMsgToUI(MessageName.HOME_SEASON_STATION_BUILD_CHANGED)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCampFurnitureConstruction_changed()
	self:notifyHomeSeasonStationBuildChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonSubmitConstruction_changed()
	self:notifyHomeSeasonStationBuildChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonConstructionRewardStateMap_changed()
	self:notifyHomeSeasonStationBuildChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonConstructionRewardState_changed()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonConstructionRewardState_added()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonConstructionRewardState_deleted()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCombinedRewardStateMap_changed()
	self:notifyHomeSeasonStationBuildChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCombinedRewardState_changed()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCombinedRewardState_added()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonCombinedRewardState_deleted()
	self:notifyHomeSeasonStationBuildChanged()

	return PropertyTypes.CALLBACK_SWALLOW
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonConstructionState_changed()
	self:notifyHomeSeasonStationBuildChanged()
	self:notifyHomeSeasonStationTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonMemberConstructionMap_changed()
	self:notifyHomeSeasonStationBuildChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonSubmitClaimCount_changed()
	self:notifyHomeSeasonStationTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonSubmitRefreshCount_changed()
	self:notifyHomeSeasonStationTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonSubmitNextReceiveTs_changed()
	self:notifyHomeSeasonStationTaskChanged()
end

function ClientPlayerHomeSeasonComponent:onSeasonBuildingAddCount_changed()
	facade:sendMsgToUI(MessageName.HOME_SEASON_BUILDING_ADD_COUNT_CHANGED)
end

function ClientPlayerHomeSeasonComponent:onSeasonBuildingDecorationMap_changed()
	facade:sendMsgToUI(MessageName.HOME_SEASON_BUILDING_REWARD_CHANGED)
end

function ClientPlayerHomeSeasonComponent:onSeasonBuildingRewardMap_changed()
	facade:sendMsgToUI(MessageName.HOME_SEASON_BUILDING_REWARD_CHANGED)
end

function ClientPlayerHomeSeasonComponent:notifyHomeSeasonVoteChanged()
	facade:sendMsgToUI(MessageName.HOME_SEASON_VOTE_CHANGED)
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonVoteCountMap_changed()
	self:notifyHomeSeasonVoteChanged()
end

function ClientPlayerHomeSeasonComponent:onCampVoteMap_changed()
	self:notifyHomeSeasonVoteChanged()
end

function ClientPlayerHomeSeasonComponent:onCampVoteResultMap_changed()
	self:notifyHomeSeasonVoteChanged()
end

function ClientPlayerHomeSeasonComponent:onVoteRewardMap_changed()
	self:notifyHomeSeasonVoteChanged()
end

function ClientPlayerHomeSeasonComponent:onHomeSeasonVoteSubmitDayKey_changed()
	self:notifyHomeSeasonVoteChanged()
end

function ClientPlayerHomeSeasonComponent:reqSubmitHomeSeasonVote(moduleId, voteItemMap, callback)
	self:serverMsg("RPC_CS_SubmitHomeSeasonVote", moduleId, voteItemMap, callback)
end

function ClientPlayerHomeSeasonComponent:reqReceiveHomeSeasonVoteReward(moduleId, rewardIndex, callback)
	self:serverMsg("RPC_CS_ReceiveHomeSeasonVoteReward", moduleId, rewardIndex, callback)
end

return ClientPlayerHomeSeasonComponent
