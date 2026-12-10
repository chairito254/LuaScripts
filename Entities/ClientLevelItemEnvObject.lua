-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\ClientLevelItemEnvObject.lua

local Class = require("Core.Framework.Class")
local ClientEntity = require("Core.Client.ClientEntity")
local Const = require("Common.Const.Const")
local VirtualEntUtils = require("Common.Utils.VirtualEntUtils")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local ClientPosRotComponent = require("Entities.SpaceEntities.CommonComponent.ClientPosRotComponent")
local ClientAoiComponent = require("Entities.SpaceEntities.CommonComponent.ClientAoiComponent")
local PerceptibilityResponseComponent = require("Common.Components.PerceptibilityResponseComponent")
local ClientLevelItemEnvObject = Class.Class("ClientLevelItemEnvObject", ClientEntity)

Class.AddComponents(ClientLevelItemEnvObject, {
	ClientPosRotComponent,
	ClientAoiComponent,
	PerceptibilityResponseComponent
})

function ClientLevelItemEnvObject:init(dict)
	self.actorId = VirtualEntUtils.getNewVirtualEntActorId()
	self.actorType = Const.ACTOR_TYPE_ENVOBJ
	self.clenUsrType = Const.CLEN_USR_TYPE_ENVOBJ

	local tag = dict.entityTag

	assert(type(tag) == "string" and tag ~= "", "EnvObjectProxy: entityTag 必须是非空字符串")

	self.entityTagCache = {
		[tag] = true
	}
	self.levelItem = dict.levelItem
	self.refLevelItemId = dict.levelItem.id
	self.state = dict.state
	self.canBeHit = false
	self.curHighGrassId = 0

	ClientLevelItemEnvObject.super.init(self, dict)

	return true
end

function ClientLevelItemEnvObject:getConfigData()
	return EMPTY_TABLE
end

function ClientLevelItemEnvObject:getLockPartPosition(partId)
	return self:getPosition()
end

function ClientLevelItemEnvObject:getHeight()
	return 0
end

function ClientLevelItemEnvObject:canBeLookAt()
	return false
end

function ClientLevelItemEnvObject:canBeLocked()
	return false
end

return ClientLevelItemEnvObject
