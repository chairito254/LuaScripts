-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\FlowCanvas\\Nodes\\StartDynamicVoxelDrainNode.lua

local Class = require("Core.Framework.Class")
local FlowNode = require("Common.FlowCanvas.Nodes.FlowNode")
local SandboxConst = require("Common.Const.SandboxConst")
local StartDynamicVoxelDrainNode = Class.LiteClass("StartDynamicVoxelDrainNode", FlowNode)

function StartDynamicVoxelDrainNode:ctor(nodeId, nodeData, graph)
	StartDynamicVoxelDrainNode.super.ctor(self, nodeId, nodeData, graph)
end

function StartDynamicVoxelDrainNode:registerPorts()
	self:addFlowInput("In", function(context, inputPortName)
		self:onInPortCalled(context, inputPortName)
	end)

	self.flowOut_Out = self:addFlowOutput("Out")
	self.flowOut_Failed = self:addFlowOutput("Failed")
	self.valueInput_LevelItemId = self:addValueInput("LevelItemId")
	self.valueInput_SubCompId = self:addValueInput("SubCompId")
end

function StartDynamicVoxelDrainNode:onInPortCalled(context, inputPortName)
	local space = context:getSpace()

	if not space then
		self.flowOut_Failed:call(context)

		return
	end

	local levelItemId = self:getContextValue(context, self.valueInput_LevelItemId)
	local subCompId = self:getContextValue(context, self.valueInput_SubCompId)

	if type(levelItemId) ~= "number" or levelItemId ~= levelItemId or levelItemId <= -math.huge or levelItemId >= math.huge or levelItemId % 1 ~= 0 or type(subCompId) ~= "number" or subCompId ~= subCompId or subCompId <= -math.huge or subCompId >= math.huge or subCompId % 1 ~= 0 then
		self.flowOut_Failed:call(context)

		return
	end

	local levelItem = space:getLevelItem(context.sandboxId, levelItemId)
	local subComp = levelItem and levelItem:getSubComp(subCompId)

	if not subComp or type(subComp.getClassType) ~= "function" or subComp:getClassType() ~= SandboxConst.SUB_COMPONENT_TYPE.DynamicVoxelSB or type(subComp.startDrain) ~= "function" or not subComp:startDrain() then
		self.flowOut_Failed:call(context)

		return
	end

	self.flowOut_Out:call(context)
end

return StartDynamicVoxelDrainNode
