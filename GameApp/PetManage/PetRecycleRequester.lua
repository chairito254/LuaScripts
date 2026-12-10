-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\PetManage\\PetRecycleRequester.lua

local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local ItemConstSourceData = require("Data.item_const_source_data")
local Const = require("Common.Const.Const")
local NoticeDef = require("Common.NoticeDef")
local Time = require("Core.Common.Time")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("PetRecycleRequester")
local UNITY_EDITOR = UNITY_EDITOR
local weakValueMeta = {
	__mode = "v"
}
local PetRecycleRequester = Class.LiteClass("PetRecycleRequester")

function PetRecycleRequester:ctor(owner)
	self.owner = owner
	self.pendingBatches = {}
	self.pendingPetIds = {}
	self.pendingDirectPetIds = {}
end

function PetRecycleRequester:isVisualHeld()
	local context = self.visualContext
	local player = context and context.playerRef[1]

	return player ~= nil and player == pg.me and not player.destroyed
end

function PetRecycleRequester:beginVisualHold(player)
	self.visualContext = {
		playerRef = setmetatable({
			player
		}, weakValueMeta),
		lastChangeFrame = Time.frameCount
	}

	return self.visualContext
end

function PetRecycleRequester:markVisualChanged(player, kind)
	if player == pg.me and self:isVisualHeld() then
		local context = self.visualContext

		context.lastChangeFrame = Time.frameCount

		if kind == "box" then
			context.boxChanged = true
		elseif kind == "sequence" then
			context.sequenceChanged = true
		end

		return true
	end

	return false
end

function PetRecycleRequester:queueVisualRefresh(player, reason)
	if not player or player ~= pg.me or player.destroyed then
		return
	end

	local context = self.visualContext or self:beginVisualHold(player)

	context.lastChangeFrame = Time.frameCount

	if not self.activeContext and not context.directPetIds then
		context.finished = true
		context.reason = context.reason or reason or "success"
	end
end

function PetRecycleRequester:releaseDirectPets(petIds)
	for _, petId in ipairs(petIds) do
		self.pendingDirectPetIds[petId] = nil
	end

	self.owner:unmarkRecyclingPets(petIds)
end

function PetRecycleRequester:updateVisual()
	local context = self.visualContext

	if not context then
		return
	end

	local player = context.playerRef[1]

	if not player or player ~= pg.me or player.destroyed then
		self:clear("playerDestroyed")

		return
	end

	if context.directPetIds and Time.getTickSecond() >= context.deadline then
		context.directPetIds = nil
		context.finished = true
		context.reason = "timeout"
		context.lastChangeFrame = Time.frameCount

		logger:error("recycle pet visual hold timed out, uid=%s", tostring(player.uid))
	end

	if not context.finished or Time.frameCount <= context.lastChangeFrame then
		return
	end

	self.owner:_flushWarehouseChanged(true)

	if self.visualContext ~= context or player ~= pg.me or player.destroyed then
		return
	end

	local boxChanged = context.boxChanged
	local sequenceChanged = context.sequenceChanged

	context.boxChanged = nil
	context.sequenceChanged = nil

	self.owner:_replayHeldBoxMessages(boxChanged, sequenceChanged)

	if self.visualContext ~= context or player ~= pg.me or player.destroyed then
		return
	end

	self.visualContext = nil

	self.owner:_commitRecyclePetVisual(player, context.reason)
end

function PetRecycleRequester:start(petIds, batchTimeout)
	if self.activeContext or self.visualContext then
		return false, "busy"
	end

	if Utils.isNilOrEmptyTable(petIds) then
		return false, "empty"
	end

	if self.owner:hasRecyclingPet(petIds) then
		return false, "petPending"
	end

	local player = pg.me

	if not player or player.destroyed or not player.server then
		return false, "unavailable"
	end

	if player.isRecycling then
		return false, "busy"
	end

	local snapshot, selected = {}, {}

	for _, petId in ipairs(petIds) do
		if self.pendingPetIds[petId] or self.pendingDirectPetIds[petId] then
			return false, "petPending"
		end

		if not selected[petId] then
			selected[petId] = true
			snapshot[#snapshot + 1] = petId
		end
	end

	local batchCount = math.ceil(#snapshot / Const.RECYCLE_PET_BATCH_SIZE)

	if batchCount <= 1 then
		local visual = self:beginVisualHold(player)

		visual.directPetIds = selected
		visual.deadline = Time.getTickSecond() + Const.BATCH_REQUEST_TOTAL_TIMEOUT_SECONDS

		for _, petId in ipairs(snapshot) do
			self.pendingDirectPetIds[petId] = selected
		end

		self.owner:markRecyclingPets(snapshot)

		local ok, err = pcall(player.serverMsg, player, "RPC_CS_RecyclePet", snapshot, 0)

		if not ok then
			if self.visualContext == visual then
				self.visualContext = nil
			end

			self:releaseDirectPets(snapshot)
			logger:error("recycle pet send failed, uid=%s, error=%s", tostring(player.uid), tostring(err))

			return false, "sendFailed"
		end

		return true
	end

	local batchReqSystem = pg.game.serialBatchRequest

	if not batchReqSystem then
		return false, "unavailable"
	end

	local context = {
		playerRef = setmetatable({
			player
		}, weakValueMeta),
		petIds = snapshot,
		batchRequest = batchReqSystem
	}

	self.activeContext = context

	local visual = self:beginVisualHold(player)

	self.owner:markRecyclingPets(snapshot)
	player:refreshRecyclingStatus(true)

	local taskId, reason = context.batchRequest:start({
		showProgress = true,
		items = snapshot,
		batchSize = Const.RECYCLE_PET_BATCH_SIZE,
		batchTimeout = batchTimeout or Const.BATCH_REQUEST_DEFAULT_TIMEOUT_SECONDS,
		maxRetries = Const.BATCH_REQUEST_DEFAULT_RETRY_COUNT,
		player = player,
		rewardSource = ItemConstSourceData.ITEM_SOURCE_RECYCLE_PET,
		sendBatch = function(items, clientBatch, batch)
			return self:sendBatch(context, items, clientBatch, batch)
		end,
		onFinished = function(summary)
			self:onFinished(context, summary)
		end
	})

	context.taskId = taskId

	if not taskId then
		self.activeContext = nil

		if self.visualContext == visual then
			self.visualContext = nil
		end

		self.owner:unmarkRecyclingPets(snapshot)
		player:refreshRecyclingStatus(false)

		return false, reason
	end

	if UNITY_EDITOR and Const.OpenBatchRequestDebug and self.activeContext == context then
		local BatchRequestTest = require("GameApp.BatchRequest.BatchRequestTest")
		local testError

		context.test, testError = BatchRequestTest.take(player, math.ceil(#snapshot / Const.RECYCLE_PET_BATCH_SIZE), Const.BATCH_REQUEST_DEFAULT_RETRY_COUNT)

		if testError then
			context.batchRequest:cancel(taskId, "testInvalidBatch")
			pg.global.ui.tips:showTextTip(testError)

			return false, "testInvalidBatch"
		end
	end

	return true
end

function PetRecycleRequester:sendBatch(context, petIds, clientBatch, batch)
	local player = context.playerRef[1]

	if self.activeContext ~= context or not player or player.destroyed or player ~= pg.me or not player.server then
		batch.noLateTracking = true

		return false
	end

	batch.noLateTracking = nil

	local pending = {
		context = context,
		petIds = petIds
	}

	self.pendingBatches[clientBatch] = pending

	for _, petId in ipairs(petIds) do
		self.pendingPetIds[petId] = clientBatch
	end

	local function beforeFunc(reason)
		if self.activeContext == context and self.pendingBatches[clientBatch] == pending then
			self:releaseBatch(clientBatch)
			context.batchRequest:onBatchFailed(clientBatch, reason)
		end
	end

	local function attemptFailedFunc(reason)
		if self.activeContext == context and self.pendingBatches[clientBatch] == pending then
			context.batchRequest:onBatchAttemptFailed(clientBatch, reason)
		end
	end

	if context.test and not context.test:beforeSend(clientBatch, player, beforeFunc, batch, attemptFailedFunc) then
		return true
	end

	local ok = pcall(player.serverMsg, player, "RPC_CS_RecyclePet", petIds, clientBatch)

	if not ok then
		batch.noLateTracking = true

		self:releaseBatch(clientBatch)

		return false
	end

	if context.test then
		context.test:onRealSend(clientBatch)
		context.test:afterSend(clientBatch, player)
	end

	return true
end

function PetRecycleRequester:releaseBatch(clientBatch)
	local pending = self.pendingBatches[clientBatch]

	if not pending then
		return
	end

	self.pendingBatches[clientBatch] = nil

	local releasedPetIds = {}

	for _, petId in ipairs(pending.petIds) do
		if self.pendingPetIds[petId] == clientBatch then
			self.pendingPetIds[petId] = nil
			releasedPetIds[#releasedPetIds + 1] = petId
		end
	end

	if #releasedPetIds > 0 then
		self.owner:unmarkRecyclingPets(releasedPetIds)
	end
end

function PetRecycleRequester:onCompleted(player, releasedPetInfos, clientBatch, completedItemDict)
	if not clientBatch or clientBatch == 0 then
		if not player or player ~= pg.me or player.destroyed then
			return true
		end

		local context = self.visualContext
		local completedRequests = {}

		if Utils.isNilOrEmptyTable(releasedPetInfos) then
			local onlyRequest

			for _, request in pairs(self.pendingDirectPetIds) do
				if onlyRequest and onlyRequest ~= request then
					onlyRequest = nil

					break
				end

				onlyRequest = request
			end

			if onlyRequest then
				completedRequests[onlyRequest] = true
			end
		else
			for _, petInfo in ipairs(releasedPetInfos) do
				local petId = Utils.isTable(petInfo) and (petInfo.id or petInfo.petId) or petInfo
				local request = self.pendingDirectPetIds[petId]

				if request then
					completedRequests[request] = true
				end
			end
		end

		local releasedIds = {}

		for request in pairs(completedRequests) do
			if context and context.directPetIds == request then
				context.directPetIds = nil
			end

			for petId in pairs(request) do
				releasedIds[#releasedIds + 1] = petId
			end
		end

		self:releaseDirectPets(releasedIds)
		self.owner:refreshRecyclePetList(player)

		return true
	end

	local pending = self.pendingBatches[clientBatch]

	if not pending then
		local batchReqSystem = pg.game and pg.game.serialBatchRequest

		if batchReqSystem and batchReqSystem.onBatchCompleted then
			batchReqSystem:onBatchCompleted(clientBatch, releasedPetInfos, completedItemDict)
		end

		return true
	end

	if not player or player.destroyed or pending.context.playerRef[1] ~= player or player ~= pg.me then
		return true
	end

	if pending.context.test then
		pending.context.test:onCompleted(clientBatch)
	end

	local wasActive = self.activeContext == pending.context

	self:releaseBatch(clientBatch)

	local accepted = pending.context.batchRequest:onBatchCompleted(clientBatch, releasedPetInfos, completedItemDict)

	if not accepted and not wasActive then
		self.owner:refreshRecyclePetList(player, "lateResult")
	end

	return true
end

function PetRecycleRequester:onFinished(context, summary)
	if self.activeContext ~= context then
		return
	end

	self.activeContext = nil

	if context.test then
		local skippedClientBatch = context.test:finish(summary)

		if skippedClientBatch then
			self:releaseBatch(skippedClientBatch)
		end
	end

	local player = context.playerRef[1]
	local isCurrentPlayer = player and not player.destroyed and player == pg.me

	if player and not player.destroyed then
		player:refreshRecyclingStatus(false)
	end

	self.owner:unmarkRecyclingPets(context.petIds)

	for clientBatch, pending in pairs(self.pendingBatches) do
		if pending.context == context then
			if isCurrentPlayer then
				self.owner:markRecyclingPets(pending.petIds)
			else
				self:releaseBatch(clientBatch)
			end
		end
	end

	if isCurrentPlayer and summary.reason ~= "logout" and summary.reason ~= "cleared" and summary.reason ~= "destroyed" and summary.reason ~= "playerDestroyed" then
		self.owner:refreshRecyclePetList(player, summary.reason)

		if summary.reason == "success" then
			local releasedCount = 0

			for _, batchResult in ipairs(summary.results) do
				releasedCount = releasedCount + #(batchResult.result or {})
			end

			if releasedCount == #context.petIds then
				local noticeId = next(summary.completedItemDict) and NoticeDef.SET_FREE_SUCCESS_GET_ITEM or NoticeDef.SET_FREE_SUCCESS

				pg.global.showBubbleMessageById(noticeId)
			end
		end
	else
		self.visualContext = nil

		self.owner:clearWarehouseRefresh()
	end
end

function PetRecycleRequester:clear(reason)
	self.visualContext = nil

	self.owner:clearWarehouseRefresh()

	local directPetIds = {}

	for petId in pairs(self.pendingDirectPetIds) do
		directPetIds[#directPetIds + 1] = petId
	end

	self:releaseDirectPets(directPetIds)

	if UNITY_EDITOR then
		local BatchRequestTest = require("GameApp.BatchRequest.BatchRequestTest")

		BatchRequestTest.clear()
	end

	local context = self.activeContext

	if context then
		context.batchRequest:cancel(context.taskId, reason)

		if self.activeContext == context then
			self:onFinished(context, {
				reason = reason
			})
		end
	end

	for clientBatch in pairs(self.pendingBatches) do
		self:releaseBatch(clientBatch)
	end

	self.visualContext = nil
end

return PetRecycleRequester
