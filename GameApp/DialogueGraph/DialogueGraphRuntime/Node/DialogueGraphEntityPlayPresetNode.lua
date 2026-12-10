-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\DialogueGraph\\DialogueGraphRuntime\\Node\\DialogueGraphEntityPlayPresetNode.lua

local DialogueGraphFlowNode = require("GameApp.DialogueGraph.DialogueGraphRuntime.Node.DialogueGraphFlowNode")
local DialogueGraphEntityPlayPresetNode = DialogueGraphFlowNode.extend("DialogueGraphEntityPlayPresetNode")
local DialogueGraphConst = require("Const.DialogueGraphConst")
local NodeFunc = DialogueGraphConst.NODE_FUNC_TYPE
local PMPresetPlayType = DialogueGraphConst.PM_PRESET_PLAY_TYPE

function DialogueGraphEntityPlayPresetNode.run(ctx)
	local param = {
		entityId = ctx:getInput("entityIdVInput"),
		presetName = ctx:getInput("presetNameVInput"),
		playType = ctx:getInput("playTypeVInput", PMPresetPlayType.DEFAULT),
		duration = ctx:getInput("durationVInput", 0),
		disableWhenFinished = ctx:getInput("disableWhenFinishedVInput", false),
		loopCount = ctx:getInput("loopCountVInput", 0)
	}

	ctx:callCmd(NodeFunc.ENTITY_PLAY_PM_PRESET, param)
	ctx:triggerFlow("Out")
end

return DialogueGraphEntityPlayPresetNode
