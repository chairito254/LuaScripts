-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\DynamicFeature\\PhyFrozenShellFeature.lua

local Class = require("Core.Framework.Class")
local ECSConst = require("Common.Const.ECSConst")
local ItemAttachData = require("Data.item_attach_data")
local iFeature = require("Entities.SpaceEntities.DynamicFeature.iFeature")
local PhyFrozenShellFeature = Class.LiteClass("PhyFrozenShellFeature", iFeature)

function PhyFrozenShellFeature:init(master, data)
	PhyFrozenShellFeature.super.init(self, master, data)

	self.targetId = data.targetId
end

function PhyFrozenShellFeature:onEnterSpace()
	self.active = true

	self:onMasterModelLoaded()
end

function PhyFrozenShellFeature:onMasterModelLoaded()
	local shell = self.master

	if not self.active or not shell.isModelLoaded or not shell.eModel then
		return
	end

	if self.boundModel == shell.eModel then
		return
	end

	self:releaseBinding()

	local config = assert(ItemAttachData[ECSConst.PHY_FROZEN_SHELL_ATTACH_ID])

	self.releasePhysics = CS.FunPlus.WorldX.GameApp.Ecs.PhyFrozenShellPhysics.Bind(shell.eModel, self.targetId)
	self.boundModel = shell.eModel

	shell:setWaitingAttach(true)
	shell:applyEntityAttachConfig(self.targetId, config)
end

function PhyFrozenShellFeature:releaseBinding()
	if self.releasePhysics then
		self.releasePhysics()

		self.releasePhysics = nil
	end

	if self.boundModel and self.master.eModel == self.boundModel and self.master.attachTargetEntId == self.targetId then
		self.master:detach()
	end

	self.boundModel = nil
end

function PhyFrozenShellFeature:onLeaveSpace()
	self.active = false

	self:releaseBinding()
end

return PhyFrozenShellFeature
