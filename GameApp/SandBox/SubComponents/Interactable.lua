-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\SubComponents\\Interactable.lua

local Class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local InteractionConst = require("Common.Const.InteractionConst")
local SubComponent = require("GameApp.Sandbox.SubComponents.SubComponent")
local SandboxConst = require("Common.Const.SandboxConst")
local ConflictTypes = require("Common.ConflictTypes")
local Const = require("Common.Const.Const")
local InteractData = require("Data.interact_data")
local StateConflictData = require("Data.state_conflict_data")
local Interactable = Class.LightClass("Interactable", SubComponent)

function Interactable:ctor(id, levelItem, info)
	Interactable.super.ctor(self, id, levelItem, info)
end

function Interactable:onInteract(isEnter, actionPrototypeId, pos, id, rotation)
	if self.info.validateInteract then
		if isEnter then
			self:onEnterRange(rotation)
		else
			self:onLeaveRange()
		end

		return
	end

	if isEnter then
		facade:SendMessageCommand(MessageName.ENTER_TRIGGER, {
			dist = 1,
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			interactFunc = function()
				if not self.levelItem:checkPermission(SandboxConst.Permission.OwnerInScene, true) then
					return
				end

				self:interact()
			end,
			actionPrototypeId = actionPrototypeId,
			targetPos = pos,
			globalId = id
		})
	else
		facade:SendMessageCommand(MessageName.LEAVE_TRIGGER, {
			interactionType = InteractionConst.INTERACTION_TYPE_SWITCH,
			actionPrototypeId = actionPrototypeId,
			globalId = id
		})
	end
end

function Interactable:interact()
	if self.info.validateInteract and (not self:canInteract() or not pg.me:checkStatus(ConflictTypes.CT_MULTI_INTERACT, true)) then
		return
	end

	if self.levelItem.onLocalSubComponentInteract then
		self.levelItem:onLocalSubComponentInteract(self.id)
	end

	self:serverMsg("RPC_CS_Interact")
end

function Interactable:onEnterRange(rotation)
	if self.inRange then
		return
	end

	self.inRange = true
	self.rotation = rotation
	self.interactionData = {
		{
			interactPartId = self.info.interactPartId,
			actionPrototypeId = self.info.actionPrototypeId,
			globalId = self.levelItem:getInteractGlobalId(self.id),
			canInteractiveFunc = function()
				return self:canInteract()
			end,
			interactFunc = function()
				self:interact()
			end
		}
	}

	facade:SendMessageCommand(MessageName.ENTER_TRIGGER_MULTI_INTERACT, self.interactionData)
end

function Interactable:canInteract()
	return self.inRange and pg.me ~= nil and InteractData[self.info.actionPrototypeId] ~= nil and StateConflictData[ConflictTypes.CT_MULTI_INTERACT] ~= nil and not pg.me:isInLevelItemInteractState() and (not self.levelItem.canSubComponentInteract or self.levelItem:canSubComponentInteract(self))
end

function Interactable:RPC_SC_InteractAccepted()
	if not self.inRange or not pg.me then
		return
	end

	if pg.pawn then
		pg.pawn:setRotation(self.rotation, true, Const.AgentTransformReasonConst.LogicFromLua)
	end

	self.levelItem:informServerInteract()
end

function Interactable:onLeaveRange()
	if not self.inRange then
		return
	end

	self.inRange = false

	facade:SendMessageCommand(MessageName.LEAVE_TRIGGER_MULTI_INTERACT, self.interactionData)

	self.interactionData = nil
	self.rotation = nil

	if pg.me then
		self:serverMsg("RPC_CS_CancelInteract")
	end
end

return Interactable
