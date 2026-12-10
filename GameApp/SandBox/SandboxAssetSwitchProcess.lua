-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SandboxAssetSwitchProcess.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local TimerManager = require("Core.Timer.TimerManager")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Utils = require("Common.Utils.Utils")
local ClientUtils = require("Utils.ClientUtils")
local UIConst = require("Const.UIConst")
local logger = LoggerManager.getLogger("SandboxAssetSwitchProcess", "Sandbox", LoggerConst.ERROR)
local SandboxAssetSwitchProcess = Class.LightClass("SandboxAssetSwitchProcess")

function SandboxAssetSwitchProcess:_copyIdList(ids, legacyId)
	if ids == nil and legacyId ~= nil then
		ids = {
			legacyId
		}
	end

	local result = {}

	if not Utils.isTable(ids) then
		return result
	end

	for _, id in ipairs(ids) do
		if type(id) == "number" and id == math.floor(id) and id > 0 then
			result[#result + 1] = id
		end
	end

	return result
end

function SandboxAssetSwitchProcess:_makeIdSet(ids)
	local result = {}

	for _, id in ipairs(ids or {}) do
		result[id] = true
	end

	return result
end

function SandboxAssetSwitchProcess:_containsId(ids, id)
	return ids and ids[id] == true
end

function SandboxAssetSwitchProcess:ctor(space)
	self.space = space
	self.pendingOperations = {}
	self.retiredRequests = {}
	self.generationByControl = {}
	self.terminalsByControl = {}
	self.pendingSwitches = {}
	self.pendingTargetOwner = {}
	self.pendingCommits = {}
	self.drainTimerId = nil
end

function SandboxAssetSwitchProcess:_log(reason)
	local tx = self.current or self.terminal
	local p = tx and tx.payload or {}

	logger:error("SandboxAssetSwitch", tx and tx.requestId, tx and tx.generation, p.controlSandboxId, table.concat(p.oldSandboxIds or {}, ","), table.concat(p.newSandboxIds or {}, ","), tx and tx.phase, reason)
end

function SandboxAssetSwitchProcess:_startTimer()
	if self.timerId then
		return
	end

	self.timerId = TimerManager.addRepeatTimer(0.1, function()
		local tx = self.current

		if tx then
			self:_tryBeginTerrain(tx)

			if self.current == tx and Time.realSecondCache >= tx.deadline then
				self:_onDeadline()
			end
		elseif self.pendingCommitRequestId and Time.realSecondCache >= self.pendingDeadline then
			if not self.pendingWaitLogged then
				self:_log("WaitingForPrepare")

				self.pendingWaitLogged = true
			end

			self.pendingDeadline = Time.realSecondCache + 20
		end
	end)
end

function SandboxAssetSwitchProcess:_stopTimer()
	if self.timerId then
		TimerManager.removeTimer(self.timerId)

		self.timerId = nil
	end
end

function SandboxAssetSwitchProcess:getCreationGateRequestId()
	if self.destroyed then
		return nil
	end

	local tx = self.current

	if tx and not tx.creationGateReleased then
		return tx.requestId
	end

	return self.pendingCommitRequestId
end

function SandboxAssetSwitchProcess:queueSandboxOperation(sandboxId, callback)
	local tx = self.current

	if tx and not tx.creationGateReleased and self:_containsId(tx.targetSandboxIds, sandboxId) then
		tx.operations[#tx.operations + 1] = callback

		return true
	end

	local owner = self.pendingTargetOwner[sandboxId]
	local record = owner and self.pendingSwitches[owner]

	if record and record.targetIds[sandboxId] then
		record.operations[#record.operations + 1] = callback

		return true
	end

	if not tx and self.pendingCommitRequestId then
		self.pendingOperations[#self.pendingOperations + 1] = {
			sandboxId,
			callback
		}

		return true
	end

	return false
end

function SandboxAssetSwitchProcess:_clearEntityQueue(requestId, replay)
	if pg.me and pg.me.space == self.space then
		pg.me:finishTerrainDeferredEntities(requestId, replay)
	end
end

function SandboxAssetSwitchProcess:_prepareIdLists(payload)
	local oldIds = self:_copyIdList(payload.oldSandboxIds, payload.fromSandboxId)
	local newIds = self:_copyIdList(payload.newSandboxIds, payload.toSandboxId)

	payload.oldSandboxIds = oldIds
	payload.newSandboxIds = newIds
	payload.fromSandboxId = oldIds[1]
	payload.toSandboxId = newIds[1]

	return oldIds, newIds
end

function SandboxAssetSwitchProcess:_recordFromPayload(controlId, requestId, generation, payload, committed, sourceUnloaded, isRestoring)
	local oldSandboxIds, newSandboxIds = self:_prepareIdLists(payload)

	return {
		requestId = requestId,
		generation = generation,
		controlId = controlId,
		payload = payload,
		kind = isRestoring and "settled" or "switch",
		targetIds = self:_makeIdSet(newSandboxIds),
		sourceIds = self:_makeIdSet(oldSandboxIds),
		committed = committed == true,
		sourceUnloaded = sourceUnloaded == true,
		operations = {}
	}
end

function SandboxAssetSwitchProcess:_mergePendingSwitch(record, payload, committed, sourceUnloaded)
	record.payload = payload
	record.committed = record.committed or committed
	record.sourceUnloaded = record.sourceUnloaded or sourceUnloaded

	if payload.phase == "Settled" then
		record.kind = "settled"
	end
end

function SandboxAssetSwitchProcess:_removePendingSwitch(record)
	if self.pendingSwitches[record.controlId] == record then
		self.pendingSwitches[record.controlId] = nil
	end

	for sandboxId in pairs(record.targetIds or {}) do
		if self.pendingTargetOwner[sandboxId] == record.controlId then
			self.pendingTargetOwner[sandboxId] = nil
		end
	end
end

function SandboxAssetSwitchProcess:_dropPendingSwitch(record)
	self:_removePendingSwitch(record)

	self.retiredRequests[record.requestId] = true
	self.pendingCommits[record.requestId] = nil
end

function SandboxAssetSwitchProcess:_pendingSwitchByRequestId(requestId)
	for _, record in pairs(self.pendingSwitches) do
		if record.requestId == requestId then
			return record
		end
	end

	return nil
end

function SandboxAssetSwitchProcess:_hasPendingSwitch()
	for _, record in pairs(self.pendingSwitches) do
		if record.kind == "switch" then
			return true
		end
	end

	return false
end

function SandboxAssetSwitchProcess:_enqueueSwitch(record)
	if self.retiredRequests[record.requestId] then
		return
	end

	local old = self.pendingSwitches[record.controlId]

	if old then
		if old.requestId == record.requestId then
			self:_mergePendingSwitch(old, record.payload, record.committed, record.sourceUnloaded)

			return
		end

		if record.generation <= old.generation then
			return
		end

		self:_dropPendingSwitch(old)
	end

	if self.pendingCommits[record.requestId] then
		record.committed = true
	end

	self.pendingSwitches[record.controlId] = record

	for sandboxId in pairs(record.targetIds) do
		self.pendingTargetOwner[sandboxId] = record.controlId
	end

	self.generationByControl[record.controlId] = math.max(self.generationByControl[record.controlId] or 0, record.generation)

	self:_ensureDrainTimer()
end

function SandboxAssetSwitchProcess:_takeDrainRecord()
	local fallback

	for _, record in pairs(self.pendingSwitches) do
		if record.kind == "switch" then
			return record
		end

		fallback = fallback or record
	end

	return fallback
end

function SandboxAssetSwitchProcess:_pauseCurrentRestore()
	local tx = self.current

	if not tx or not tx.restoringSettled or tx.localFinished then
		return nil
	end

	if tx.assetSettled then
		self:_finishLocal(tx.assetSuccess, tx.reason)

		return nil
	end

	if tx.terrainBegun and tx.component then
		local ok, reason = pcall(tx.component.CancelTerrainSwitch, tx.component, tx.requestId)

		if not ok then
			self:_log(tostring(reason))
		end
	end

	local record = {
		kind = "settled",
		sourceUnloaded = true,
		committed = true,
		requestId = tx.requestId,
		generation = tx.generation,
		controlId = tx.payload.controlSandboxId,
		payload = tx.payload,
		targetIds = tx.targetSandboxIds,
		sourceIds = tx.sourceSandboxIds,
		operations = tx.operations or {}
	}

	tx.operations = {}
	self.current = nil

	if not self.pendingCommitRequestId then
		self:_stopTimer()
	end

	self:_enqueueSwitch(record)

	return record
end

function SandboxAssetSwitchProcess:_beginSwitch(record)
	local payload = record.payload
	local requestId = record.requestId
	local oldSandboxIds, newSandboxIds = self:_prepareIdLists(payload)
	local seconds = payload.timeoutSeconds

	if type(seconds) ~= "number" or seconds ~= seconds or seconds <= 0 or seconds >= math.huge then
		seconds = 20
	end

	local committed = record.committed or payload.committed == true or payload.phase == "Committed" or payload.phase == "Settled" or self.pendingCommitRequestId == requestId or self.pendingCommits[requestId] == true
	local sourceUnloaded = record.sourceUnloaded or payload.phase == "SourceUnloaded" or committed
	local pending = {}

	if self.pendingCommitRequestId == requestId then
		pending = self.pendingOperations
		self.pendingOperations = {}
		self.pendingCommitRequestId = nil
		self.pendingWaitLogged = nil
	end

	local tx = {
		phase = "Covered",
		assetSuccess = false,
		requestId = requestId,
		generation = record.generation,
		payload = payload,
		seconds = seconds,
		deadline = Time.realSecondCache + seconds,
		operations = record.operations or {},
		committed = committed,
		restoringSettled = record.kind == "settled",
		sourceSandboxIds = record.sourceIds or self:_makeIdSet(oldSandboxIds),
		targetSandboxIds = record.targetIds or self:_makeIdSet(newSandboxIds),
		readyTargetIds = {},
		targetReady = #newSandboxIds == 0
	}

	self.current = tx
	self.terminal = nil
	self.generationByControl[record.controlId] = math.max(self.generationByControl[record.controlId] or 0, record.generation)

	self:_removePendingSwitch(record)

	self.pendingCommits[requestId] = nil

	self:_startTimer()

	for _, operation in ipairs(pending) do
		if self.current ~= tx then
			return
		end

		if self:_containsId(tx.targetSandboxIds, operation[1]) then
			tx.operations[#tx.operations + 1] = operation[2]
		else
			ClientUtils.tryWithLogError(operation[2])
		end
	end

	if sourceUnloaded or committed then
		self:onSourceSandboxUnloaded(requestId)
	end

	if self.current ~= tx then
		return
	end

	if tx.restoringSettled then
		tx.covered = true

		self:_tryBeginTerrain(tx)

		return
	end

	local info = {
		toSandboxId = payload.toSandboxId,
		toSandboxIds = newSandboxIds,
		timeTravelType = payload.timeTravelType,
		assetSwitchRequestId = requestId,
		isTransactionValid = function()
			return not self.destroyed and self.current == tx and not tx.localFinished
		end,
		onCovered = function(id)
			self:onCovered(id)
		end,
		onClosed = function(id)
			self:_onUiClosed(id)
		end
	}

	tx.uiInfo = info

	pg.global.ui:open(UIConst.UI_ID_SANDBOX_SWITCH_BLACK_SCREEN, info, nil, function()
		self:_onUiClosed(requestId)
	end)
end

function SandboxAssetSwitchProcess:prepare(requestId, payload)
	if self.destroyed or type(requestId) ~= "string" or requestId == "" or self.retiredRequests[requestId] or not Utils.isTable(payload) then
		return
	end

	local controlId = payload.controlSandboxId

	if type(controlId) ~= "number" or controlId ~= controlId or controlId ~= math.floor(controlId) or controlId <= 0 then
		self:_log("InvalidControlSandboxId")

		return
	end

	local generation = payload.generation

	if type(generation) ~= "number" or generation ~= generation then
		return
	end

	local committed = payload.committed == true or payload.phase == "Committed" or payload.phase == "Settled"
	local sourceUnloaded = payload.phase == "SourceUnloaded" or committed
	local isRestoring = payload.phase == "Settled"
	local record = self.pendingSwitches[controlId]

	if record and record.requestId == requestId then
		self:_mergePendingSwitch(record, payload, committed, sourceUnloaded)

		return
	end

	local clientGen = self.generationByControl[controlId] or 0

	if generation < clientGen then
		return
	end

	if generation == clientGen then
		local tx = self.current

		if tx and tx.requestId == requestId then
			if sourceUnloaded then
				self:onSourceSandboxUnloaded(requestId)
			end

			if committed then
				self:commit(requestId)
			end
		end

		return
	end

	if record then
		if generation <= record.generation then
			self.pendingCommits[requestId] = nil

			return
		end

		self:_dropPendingSwitch(record)
	end

	local tx = self.current

	if tx then
		local currentControlId = tx.payload and tx.payload.controlSandboxId

		if currentControlId == controlId then
			self:cancel(tx.requestId)
		elseif isRestoring then
			self:_enqueueSwitch(self:_recordFromPayload(controlId, requestId, generation, payload, committed, sourceUnloaded, true))

			return
		elseif tx.restoringSettled == true then
			self:_pauseCurrentRestore()
		else
			self:_enqueueSwitch(self:_recordFromPayload(controlId, requestId, generation, payload, committed, sourceUnloaded, false))

			return
		end
	elseif not isRestoring and self:_hasPendingSwitch() then
		self:_enqueueSwitch(self:_recordFromPayload(controlId, requestId, generation, payload, committed, sourceUnloaded, true))

		return
	end

	self:_beginSwitch(self:_recordFromPayload(controlId, requestId, generation, payload, committed, sourceUnloaded, isRestoring))
end

function SandboxAssetSwitchProcess:_ensureDrainTimer()
	if self.drainTimerId then
		return
	end

	self.drainTimerId = TimerManager.addRepeatTimer(0.1, function()
		self:_tryDrainPendingSwitch()
	end)
end

function SandboxAssetSwitchProcess:_tryDrainPendingSwitch()
	if self.destroyed or self.current then
		return
	end

	local record = self:_takeDrainRecord()

	if not record then
		if self.drainTimerId then
			TimerManager.removeTimer(self.drainTimerId)

			self.drainTimerId = nil
		end

		return
	end

	self:_beginSwitch(record)
end

function SandboxAssetSwitchProcess:isRestoringSettledControl(sandboxId)
	local tx = self.current

	if tx and tx.payload ~= nil and tx.payload.controlSandboxId == sandboxId then
		return not tx.cancelled and tx.restoringSettled == true
	end

	local pending = self.pendingSwitches[sandboxId]

	if pending then
		return pending.kind == "settled"
	end

	tx = self.terminalsByControl[sandboxId]

	if not tx or tx.cancelled or tx.assetSuccess ~= true then
		return false
	end

	return tx.restoringSettled == true and tx.payload ~= nil and tx.payload.controlSandboxId == sandboxId
end

function SandboxAssetSwitchProcess:restoreSnapshot(snapshots)
	if not Utils.isTable(snapshots) then
		return
	end

	local latestByControl = {}

	for _, payload in pairs(snapshots) do
		if Utils.isTable(payload) and type(payload.controlSandboxId) == "number" and type(payload.generation) == "number" and payload.generation == payload.generation then
			local controlId = payload.controlSandboxId
			local latest = latestByControl[controlId]

			if not latest or payload.generation > latest.generation then
				latestByControl[controlId] = payload
			end
		end
	end

	for _, payload in pairs(latestByControl) do
		self:prepare(payload.requestId, payload)
	end
end

function SandboxAssetSwitchProcess:onCovered(requestId)
	local tx = self.current

	if not tx or tx.requestId ~= requestId or tx.covered then
		return
	end

	tx.covered = true
	tx.phase = "Source"
	tx.deadline = Time.realSecondCache + tx.seconds

	self:_report(tx, "Covered", true, "")

	if self.current == tx then
		self:_tryBeginTerrain(tx)
	end
end

function SandboxAssetSwitchProcess:onSourceSandboxUnloaded(requestId)
	local tx = self.current

	if not tx or tx.requestId ~= requestId then
		return
	end

	if not tx.sourceUnloaded then
		tx.sourceUnloaded = true
		tx.phase = "Terrain"
		tx.deadline = Time.realSecondCache + tx.seconds
	end

	self:_tryBeginTerrain(tx)
end

function SandboxAssetSwitchProcess:onTerrainComponentReady(elementId)
	local tx = self.current

	if tx and tx.payload.elementId == elementId then
		self:_tryBeginTerrain(tx)
	end
end

function SandboxAssetSwitchProcess:_tryBeginTerrain(tx)
	if self.destroyed or self.current ~= tx or tx.cancelled then
		return
	end

	local ok, reason = pcall(self._beginTerrainIfReady, self, tx)

	if not ok and self.current == tx then
		self:onAssetsSettled(tx.requestId, false, tostring(reason))
	end
end

function SandboxAssetSwitchProcess:_beginTerrainIfReady(tx)
	if tx.terrainBegun or tx.assetSettled or not tx.covered or not tx.sourceUnloaded then
		return
	end

	if not tx.restoringSettled and not tx.sourceStopped then
		tx.sourceStopped = true

		for _, sandboxId in ipairs(tx.payload.oldSandboxIds or {}) do
			local source = self.space:getSandbox(sandboxId)

			if source then
				source:disable()
			end
		end

		if self.current ~= tx then
			return
		end
	end

	local control = self.space:getSandbox(tx.payload.controlSandboxId)
	local element = control and control.levelItems and control.levelItems[tx.payload.elementId]
	local component = element and element:getTerrainComponent()

	if not component then
		return
	end

	if not component:MatchesTerrainConfig(tx.payload.oldPrefabResIds or {}, tx.payload.newPrefabResIds or {}) then
		self:onAssetsSettled(tx.requestId, false, "TerrainConfigMismatch")

		return
	end

	tx.terrainBegun = true
	tx.component = component

	component:BeginTerrainSwitch(tx.requestId, tx.restoringSettled, function(id, success, reason)
		if self.current == tx and not tx.cancelled then
			self:onAssetsSettled(id, success, reason)
		end
	end)
end

function SandboxAssetSwitchProcess:onAssetsSettled(requestId, success, reason)
	local tx = self.current

	if not tx or tx.requestId ~= requestId or tx.assetSettled then
		return
	end

	tx.assetSettled = true
	tx.assetSuccess = success == true
	tx.reason = tx.assetSuccess and "" or reason or "TerrainFailed"
	tx.phase = "Commit"
	tx.deadline = Time.realSecondCache + tx.seconds

	if not tx.assetSuccess then
		self:_log(tx.reason)
	end

	self:_report(tx, "AssetSettled", tx.assetSuccess, tx.reason)

	if self.current == tx then
		self:_releaseCreationGate(tx)
	end
end

function SandboxAssetSwitchProcess:commit(requestId)
	if self.destroyed or type(requestId) ~= "string" or requestId == "" or self.retiredRequests[requestId] then
		return
	end

	local record = self:_pendingSwitchByRequestId(requestId)

	if record then
		record.committed = true

		if record.payload and record.payload.phase ~= "Settled" then
			record.payload.phase = "Committed"
		end

		return
	end

	local tx = self.current

	if not tx or tx.requestId ~= requestId then
		if tx then
			self.pendingCommits[requestId] = true

			return
		end

		self.pendingCommitRequestId = requestId
		self.pendingDeadline = Time.realSecondCache + 20

		self:_startTimer()

		return
	end

	tx.committed = true

	self:onSourceSandboxUnloaded(requestId)
	self:_releaseCreationGate(tx)
end

function SandboxAssetSwitchProcess:_releaseCreationGate(tx)
	if self.current ~= tx or tx.creationGateReleased or not tx.committed or not tx.assetSettled then
		return
	end

	tx.creationGateReleased = true
	tx.phase = "Finish"
	tx.deadline = Time.realSecondCache + tx.seconds
	tx.replaying = true

	local operations = tx.operations

	tx.operations = {}

	for _, callback in ipairs(operations) do
		if self.current ~= tx then
			break
		end

		ClientUtils.tryWithLogError(callback)
	end

	if self.current ~= tx then
		return
	end

	self:_clearEntityQueue(tx.requestId, true)

	if self.current ~= tx then
		return
	end

	tx.replaying = false

	if tx.restoringSettled then
		for _, sandboxId in ipairs(tx.payload.newSandboxIds or {}) do
			local target = self.space:getSandbox(sandboxId)

			if target and target.enabled and target.ready then
				self:onSandboxReady(target)
			end
		end
	end

	self:_tryFinish()
end

function SandboxAssetSwitchProcess:onTargetSandboxStarting(sandboxId)
	local tx = self.current

	if tx and self:_containsId(tx.targetSandboxIds, sandboxId) then
		local target = self.space:getSandbox(sandboxId)

		tx.targetStartingIds = tx.targetStartingIds or {}
		tx.previousTargetShells = tx.previousTargetShells or {}
		tx.targetStartingIds[sandboxId] = true
		tx.previousTargetShells[sandboxId] = target and target.shell
		tx.readyTargetIds[sandboxId] = nil
		tx.targetReady = false
	end
end

function SandboxAssetSwitchProcess:onSandboxReady(sandbox)
	local tx = self.current

	if tx and tx.creationGateReleased and self:_containsId(tx.targetSandboxIds, sandbox.id) and self.space:getSandbox(sandbox.id) == sandbox then
		local previousShell = tx.previousTargetShells and tx.previousTargetShells[sandbox.id]
		local started = tx.restoringSettled or tx.targetStartingIds and tx.targetStartingIds[sandbox.id] and sandbox.shell ~= previousShell

		if not started or tx.readyTargetIds[sandbox.id] then
			return
		end

		tx.readyTargetIds[sandbox.id] = true
		tx.targetReady = true

		for _, sandboxId in ipairs(tx.payload.newSandboxIds or {}) do
			if not tx.readyTargetIds[sandboxId] then
				tx.targetReady = false

				break
			end
		end

		self:_tryFinish()
	end
end

function SandboxAssetSwitchProcess:_getUi(requestId)
	local ctrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_SANDBOX_SWITCH_BLACK_SCREEN)

	return ctrl and ctrl._assetSwitchRequestId == requestId and ctrl or nil
end

function SandboxAssetSwitchProcess:_closeUi(requestId)
	local ctrl = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_SANDBOX_SWITCH_BLACK_SCREEN)

	if not ctrl then
		return
	end

	if ctrl._assetSwitchRequestId == requestId then
		ctrl:forceFinishAssetSwitch(requestId)
	elseif ctrl._openInfo and ctrl._openInfo.assetSwitchRequestId == requestId then
		ctrl:closeImmediately()
	end
end

function SandboxAssetSwitchProcess:_tryFinish()
	local tx = self.current

	if not tx or not tx.creationGateReleased or not tx.targetReady or tx.replaying then
		return
	end

	if tx.restoringSettled or tx.uiClosed then
		self:_finishLocal(tx.assetSuccess, tx.reason)

		return
	end

	local ctrl = self:_getUi(tx.requestId)

	if ctrl then
		ctrl:setAssetSwitchReady(tx.requestId)
	end
end

function SandboxAssetSwitchProcess:_onDeadline()
	local tx = self.current

	if not tx then
		return
	end

	if not tx.covered then
		tx.covered = true
		tx.phase = "Source"
		tx.deadline = Time.realSecondCache + tx.seconds

		self:_log("CoveredTimeout")
		self:_report(tx, "Covered", false, "CoveredTimeout")

		if self.current == tx then
			self:_tryBeginTerrain(tx)
		end
	elseif tx.sourceUnloaded and not tx.assetSettled then
		if tx.component then
			local ok, reason = pcall(tx.component.CancelTerrainSwitch, tx.component, tx.requestId)

			if not ok then
				self:_log(tostring(reason))
			end
		end

		if self.current == tx then
			self:onAssetsSettled(tx.requestId, false, "TerrainTimeout")
		end
	elseif not tx.creationGateReleased then
		if not tx.authorityWaitLogged then
			self:_log("WaitingForServer" .. tx.phase)

			tx.authorityWaitLogged = true
		end

		tx.deadline = Time.realSecondCache + tx.seconds
	else
		self:_log(tx.phase .. "Timeout")
		self:_finishLocal(false, tx.phase .. "Timeout")
	end
end

function SandboxAssetSwitchProcess:_onUiClosed(requestId)
	local tx = self.current

	if tx and tx.requestId == requestId then
		tx.uiClosed = true

		self:_tryFinish()
	end
end

function SandboxAssetSwitchProcess:_report(tx, status, success, reason)
	if tx.restoringSettled or self.destroyed then
		return
	end

	local key = "reported" .. status

	if tx[key] then
		return
	end

	tx[key] = true

	if pg.me and pg.me.space == self.space then
		pg.me:reliableServerSpaceMsg("RPC_CS_SandboxAssetSwitchStatus", {
			tx.requestId,
			status,
			success,
			reason or ""
		})
	end
end

function SandboxAssetSwitchProcess:_finishLocal(success, reason)
	local tx = self.current

	if not tx or tx.localFinished then
		return
	end

	tx.localFinished = true
	self.retiredRequests[tx.requestId] = true
	self.current = nil
	self.terminalsByControl[tx.payload.controlSandboxId] = tx
	self.terminal = tx

	self:_stopTimer()

	if not tx.creationGateReleased then
		self:_clearEntityQueue(tx.requestId, false)
	end

	tx.operations = {}

	if not tx.uiClosed then
		self:_closeUi(tx.requestId)
	end

	tx.uiInfo = nil
	tx.targetShell = nil

	self:_report(tx, "LocalFinished", success, reason)
end

function SandboxAssetSwitchProcess:cancel(requestId)
	if type(requestId) ~= "string" or requestId == "" then
		return
	end

	self.retiredRequests[requestId] = true

	local record = self:_pendingSwitchByRequestId(requestId)

	if record then
		self:_dropPendingSwitch(record)
	end

	self.pendingCommits[requestId] = nil

	if self.pendingCommitRequestId == requestId then
		self.pendingCommitRequestId = nil
		self.pendingOperations = {}

		self:_clearEntityQueue(requestId, false)

		if not self.current then
			self:_stopTimer()
		end
	end

	local tx = self.current

	if not tx or tx.requestId ~= requestId or tx.cancelled then
		return
	end

	tx.cancelled = true

	if tx.component and not tx.assetSettled then
		local ok, reason = pcall(tx.component.CancelTerrainSwitch, tx.component, requestId)

		if not ok then
			self:_log(tostring(reason))
		end
	end

	if self.current == tx then
		self:_finishLocal(false, "Cancelled")
	end
end

function SandboxAssetSwitchProcess:destroy()
	if self.destroyed then
		return
	end

	self.destroyed = true

	if self.current then
		self:cancel(self.current.requestId)
	end

	if self.pendingCommitRequestId then
		self:cancel(self.pendingCommitRequestId)
	end

	self:_stopTimer()

	self.pendingSwitches = {}
	self.pendingTargetOwner = {}
	self.pendingCommits = {}

	if self.drainTimerId then
		TimerManager.removeTimer(self.drainTimerId)

		self.drainTimerId = nil
	end

	self.generationByControl = {}
	self.terminalsByControl = {}
	self.terminal = nil
	self.space = nil
end

return SandboxAssetSwitchProcess
