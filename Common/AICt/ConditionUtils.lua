-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\AICt\\ConditionUtils.lua

local CTUtils = require("Common.AI.ConditionTrigger.CTUtils")
local ConditionUtils = {}

ConditionUtils.graphDic = {}

function ConditionUtils.switchAICtrBreakDebugMode(graphId, mode)
	CTUtils.setGraphDebugMode(graphId, mode)
end

function ConditionUtils.bindToCSharpGraphFunc(graphId, startGraphAction, executeNodeAction, endGraphAction)
	local graph = CTUtils.getGraph(graphId)

	if graph then
		graph.startGraphAction = startGraphAction
		graph.executeNodeAction = executeNodeAction
		graph.endGraphAction = endGraphAction
	end
end

return ConditionUtils
