-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\DialogueGraph\\DialogueGraphRuntime\\Node\\DialogueGraphEnterCustomDialogsetNode.lua

local DialogueGraphFlowNode = require("GameApp.DialogueGraph.DialogueGraphRuntime.Node.DialogueGraphFlowNode")
local DialogueGraphUtils = require("GameApp.DialogueGraph.DialogueGraphUtils")
local DialogueGraphEnterCustomDialogsetNode = DialogueGraphFlowNode.extend("DialogueGraphEnterCustomDialogsetNode")
local DialogueGraphConst = require("Const.DialogueGraphConst")
local Utils = require("Common.Utils.Utils")
local NodeFunc = DialogueGraphConst.NODE_FUNC_TYPE
local Quaternion = Quaternion
local EnterType = {
	Move = 2,
	Teleport = 1
}
local ExitType = {
	KeepOriginal = 2,
	ResetPosition = 1
}

local function enumValue(value, values, defaultValue)
	return tonumber(value) or values[value] or defaultValue
end

local function rememberPose(ctx, entityId, csEntity, position, euler)
	if entityId == nil or position == nil or euler == nil then
		return
	end

	local resetEntities = ctx:stateGet("resetEntities")

	if resetEntities == nil then
		resetEntities = {}

		ctx:stateSet("resetEntities", resetEntities)
	end

	if resetEntities[entityId] == nil then
		resetEntities[entityId] = {
			entity = csEntity,
			position = position,
			euler = euler
		}
	end
end

local function reset(ctx)
	local param = ctx:stateGet("dialogsetParam")

	ctx:stateSet("dialogsetParam", nil)

	if param ~= nil then
		ctx:callCmd(NodeFunc.DIALOGUE_CANCEL_PENDING_DIALOGSET, param)
	end

	if not ctx:stateGet("needReset", false) then
		return
	end

	ctx:stateSet("needReset", false)

	local resetEntities = ctx:stateGet("resetEntities")

	if resetEntities ~= nil then
		for _, data in pairs(resetEntities) do
			if data.entity ~= nil and data.entity ~= pg.pawn then
				DialogueGraphUtils.setEntityPosition(data.entity, data.position)

				local rotation = Quaternion.Euler(data.euler.x or 0, data.euler.y or 0, data.euler.z or 0)

				DialogueGraphUtils.setEntityRotation(data.entity, rotation.x, rotation.y, rotation.z, rotation.w, true)
			end
		end
	end

	ctx:stateSet("resetEntities", nil)
	ctx:callCmd(NodeFunc.CAMERA_RESET_DIALOGSET)
end

local function recordEntity(ctx, param, entityId)
	if param.cancelled or not ctx:isValid() then
		return
	end

	local entity = DialogueGraphUtils.getEntityByEntityId(entityId)

	if entity == nil then
		return
	end

	if param.exitType == ExitType.ResetPosition then
		rememberPose(ctx, entityId, entity, entity:getPositionClone(), entity:getRotation():ToEulerAngles())
	end
end

function DialogueGraphEnterCustomDialogsetNode.run(ctx)
	if ctx:inputPort() ~= nil and ctx:inputPort() ~= "In" then
		reset(ctx)

		return
	end

	local enterType = enumValue(ctx:getInput("enterTypeVInput", 1), EnterType, 1)
	local exitType = enumValue(ctx:getInput("exitTypeVInput", 1), ExitType, 1)
	local oldParam = ctx:stateGet("dialogsetParam")

	if oldParam ~= nil then
		ctx:callCmd(NodeFunc.DIALOGUE_CANCEL_PENDING_DIALOGSET, oldParam)
	end

	local cameraId = ctx:getField("cameraId", -1)
	local nodeId = ctx:nodeId()
	local param = {
		nodeType = 2,
		enterType = enterType,
		exitType = exitType,
		taskId = nodeId
	}

	ctx:stateSet("dialogsetParam", param)

	function param.recordEntityCallback(entityId)
		recordEntity(ctx, param, entityId)
	end

	local runtime = ctx:getField("runtime")
	local slotList = ctx:getField("slotList")
	local runtimeSlotList

	if runtime ~= nil then
		runtime = Utils.deepCopyTable(runtime)

		if runtime.dialogsetCameraData ~= nil then
			runtime.dialogsetCameraData.id = cameraId
		end

		runtimeSlotList = runtime.slotList
	end

	if slotList ~= nil then
		slotList = Utils.deepCopyTable(slotList)
	end

	if runtimeSlotList ~= nil and slotList ~= nil then
		for i, slotInfo in ipairs(slotList) do
			local runtimeSlotInfo = runtimeSlotList[i]

			if slotInfo ~= nil and runtimeSlotInfo ~= nil then
				slotInfo.position = runtimeSlotInfo.position
				slotInfo.rotation = runtimeSlotInfo.rotation
			end
		end
	end

	param.runtime = runtime
	param.slotList = slotList

	local cameraFinishTriggered = false

	local function applyCameraFinishCallback()
		if cameraFinishTriggered == true then
			return
		end

		if not ctx:tryConsumeRunToken() then
			return
		end

		cameraFinishTriggered = true

		ctx:triggerFlow("Finish")
	end

	param.applyCameraFinishCallback = applyCameraFinishCallback

	ctx:stateSet("needReset", true)
	ctx:callCmd(NodeFunc.DIALOGUE_ENTER_DIALOGSET, param)

	if runtime == nil or runtime.dialogsetCameraData == nil then
		applyCameraFinishCallback()
	end

	ctx:triggerFlow("Out")
end

function DialogueGraphEnterCustomDialogsetNode.onGraphFinished(ctx)
	reset(ctx)
end

return DialogueGraphEnterCustomDialogsetNode
