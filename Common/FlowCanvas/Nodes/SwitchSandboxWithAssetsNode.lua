-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\FlowCanvas\\Nodes\\SwitchSandboxWithAssetsNode.lua

local Class = require("Core.Framework.Class")
local FlowNode = require("Common.FlowCanvas.Nodes.FlowNode")
local SwitchSandboxWithAssetsNode = Class.LiteClass("SwitchSandboxWithAssetsNode", FlowNode)

function SwitchSandboxWithAssetsNode:ctor(nodeId, nodeData, graph)
	self.requestContextKey = "sandboxAssetSwitchRequests" .. nodeId

	SwitchSandboxWithAssetsNode.super.ctor(self, nodeId, nodeData, graph)
end

function SwitchSandboxWithAssetsNode:registerPorts()
	self:addFlowInput("In", function(context, inputPortName)
		self:On_In_PortCalled(context, inputPortName)
	end)

	self.flowOut_Out = self:addFlowOutput("Out")

	for _, name in ipairs({
		"ElementId",
		"FromSandboxIds",
		"ToSandboxIds",
		"FromSandboxId",
		"ToSandboxId",
		"TimeTravelType",
		"TimeoutSeconds"
	}) do
		self["valueInput_" .. name] = self:addValueInput(name)
	end

	for _, name in ipairs({
		"Success",
		"ErrorReason",
		"RequestId"
	}) do
		local portName = name

		self["valueOutput_" .. portName] = self:addValueOutput(portName, function(context)
			return self:getContextValue(context, self["valueOutput_" .. portName])
		end)
	end
end

function SwitchSandboxWithAssetsNode:On_In_PortCalled(context, inputPortName)
	local space = context:getSpace()

	if not space then
		return
	end

	local calls = context:getContextValue(self.requestContextKey) or {}

	context:setContextValue(self.requestContextKey, calls)

	local call = {}

	calls[call] = true

	local function complete(requestId, success, errorReason)
		if context._destroyed or context:getContextValue(self.requestContextKey) ~= calls or not calls[call] then
			return
		end

		calls[call] = nil

		self:onSwitchFinished(context, requestId, success, errorReason)
	end

	local process = space.sandboxAssetSwitchProcess

	if not process then
		complete("", false, "SwitchProcessUnavailable")

		return
	end

	local fromSandboxIds = self:getContextValue(context, self.valueInput_FromSandboxIds)
	local toSandboxIds = self:getContextValue(context, self.valueInput_ToSandboxIds)
	local fromSandboxId = self:getContextValue(context, self.valueInput_FromSandboxId)
	local toSandboxId = self:getContextValue(context, self.valueInput_ToSandboxId)

	process:begin(context, self.nodeId, {
		elementId = self:getContextValue(context, self.valueInput_ElementId),
		fromSandboxIds = fromSandboxIds,
		toSandboxIds = toSandboxIds,
		fromSandboxId = fromSandboxId,
		toSandboxId = toSandboxId,
		timeTravelType = self:getContextValue(context, self.valueInput_TimeTravelType),
		timeoutSeconds = self:getContextValue(context, self.valueInput_TimeoutSeconds)
	}, complete)
end

function SwitchSandboxWithAssetsNode:onSwitchFinished(context, requestId, success, errorReason)
	if context._destroyed or not context.space then
		return
	end

	self:setContextValue(context, self.valueOutput_RequestId, requestId or "")
	self:setContextValue(context, self.valueOutput_Success, success == true)
	self:setContextValue(context, self.valueOutput_ErrorReason, errorReason or "")
	self.flowOut_Out:call(context)
end

function SwitchSandboxWithAssetsNode:onContextDestroy(context)
	context:setContextValue(self.requestContextKey, nil)

	local process = context.space and context.space.sandboxAssetSwitchProcess

	if process then
		process:cancelByContext(context, self.nodeId)
	end

	SwitchSandboxWithAssetsNode.super.onContextDestroy(self, context)
end

return SwitchSandboxWithAssetsNode
