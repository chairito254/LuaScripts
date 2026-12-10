-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\DialogueGraph\\DialogueGraphRuntime\\Node\\DialogueGraphEnterCustomDialogsetCameraNode.lua

local DialogueGraphFlowNode = require("GameApp.DialogueGraph.DialogueGraphRuntime.Node.DialogueGraphFlowNode")
local DialogueGraphUtils = require("GameApp.DialogueGraph.DialogueGraphUtils")
local DialogueGraphEnterCustomDialogsetCameraNode = DialogueGraphFlowNode.extend("DialogueGraphEnterCustomDialogsetCameraNode")
local DialogueGraphConst = require("Const.DialogueGraphConst")
local Utils = require("Common.Utils.Utils")
local NodeFunc = DialogueGraphConst.NODE_FUNC_TYPE

local function reset(ctx)
	if not ctx:stateGet("needReset", false) then
		return
	end

	ctx:stateSet("needReset", false)
	ctx:callCmd(NodeFunc.CAMERA_RESET_DIALOGSET)
end

function DialogueGraphEnterCustomDialogsetCameraNode.run(ctx)
	if ctx:inputPort() == "Stop" then
		reset(ctx)

		return
	end

	local runtime = ctx:getField("runtime")

	if runtime == nil or runtime.dialogsetCameraData == nil then
		return false, "未选择预设镜头！"
	end

	runtime = Utils.deepCopyTable(runtime)

	local cameraFinishTriggered = false

	local function finishCallback()
		if cameraFinishTriggered == true then
			return
		end

		if not ctx:tryConsumeRunToken() then
			return
		end

		cameraFinishTriggered = true

		ctx:triggerFlow("Out")
	end

	local cameraId = ctx:getField("cameraId", -1)
	local nodeType = 2
	local nodeId = ctx:nodeId()

	runtime.dialogsetCameraData.id = cameraId

	local param = {
		nodeType = nodeType,
		applyCameraFinishCallback = finishCallback,
		runtime = runtime
	}

	ctx:stateSet("needReset", true)
	ctx:callCmd(NodeFunc.DIALOGUE_APPLY_DIALOGSET_CAMERA, param)
end

function DialogueGraphEnterCustomDialogsetCameraNode.onGraphFinished(ctx)
	reset(ctx)
end

return DialogueGraphEnterCustomDialogsetCameraNode
