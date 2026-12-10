-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientColdWindEnvObjectComponent.lua

local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local Utils = require("Common.Utils.Utils")
local ClientColdWindEnvObjectComponent = Class.Component("ClientColdWindEnvObjectComponent")

local function toWindVector(value)
	if value == nil then
		return
	end

	if not Utils.isTable(value) then
		return value
	end

	return Vector3(value[1] or value.x or 0, value[2] or value.y or 0, value[3] or value.z or 0)
end

function ClientColdWindEnvObjectComponent:ctor()
	self._coldWindContext = nil
	self._coldWindEffectApplied = false
	self._coldWindEffectModel = nil
	self._coldWindEffectContext = nil
	self._coldWindEnvObjectDestroyed = false
	self._coldWindEnvObjectLeavingSpace = false
end

function ClientColdWindEnvObjectComponent:EVENT_AddEComponent()
	self:_clearColdWindEffect()

	if self.entityCanMove then
		self:addEModelComponent(Const.COMPONENT_COLD_WIND_EFFECT)
		self:addEModelComponent(Const.COMPONENT_COLD_WIND_AREA_DETECTOR)
	end

	self:refreshColdWindEnvObject()
end

function ClientColdWindEnvObjectComponent:applyColdWindContext(context)
	if self._coldWindEnvObjectDestroyed or self._coldWindEnvObjectLeavingSpace or self.destroyed then
		return
	end

	self._coldWindContext = context

	self:refreshColdWindEnvObject()
end

function ClientColdWindEnvObjectComponent:getColdWindContext()
	return self._coldWindContext
end

function ClientColdWindEnvObjectComponent:isColdWindExposed()
	local context = self._coldWindContext

	if self._coldWindEnvObjectDestroyed or self._coldWindEnvObjectLeavingSpace or self.destroyed or context == nil or not context.active or not self.isMainAuthority then
		return false
	end

	if not Utils.isEnvObj(self) or not self.entityCanMove then
		return false
	end

	return self.eModel ~= nil and NotNil(self.eModel.rigidbody)
end

function ClientColdWindEnvObjectComponent:canApplyColdWindForce()
	return self:isColdWindExposed() and not self.isHolding and string.isNilOrEmpty(self.lifterId)
end

function ClientColdWindEnvObjectComponent:_submitColdWindEffect()
	local context, model = self._coldWindContext, self.eModel

	if model == nil or context == nil then
		return
	end

	if self._coldWindEffectApplied and self._coldWindEffectModel == model and self._coldWindEffectContext == context then
		return
	end

	self:_clearColdWindEffect()

	local config = context.config
	local direction = config and toWindVector(config.windDirection)

	if direction == nil then
		return
	end

	model:SetColdWindEffect(Const.COMPONENT_COLD_WIND_EFFECT, direction, config.windForce, config.fixedTemperature, config.heatRadiationRate)

	self._coldWindEffectApplied = true
	self._coldWindEffectModel = model
	self._coldWindEffectContext = context
end

function ClientColdWindEnvObjectComponent:_clearColdWindEffect()
	local model, applied = self._coldWindEffectModel, self._coldWindEffectApplied

	self._coldWindEffectApplied = false
	self._coldWindEffectModel = nil
	self._coldWindEffectContext = nil

	if applied and model ~= nil then
		model:ClearColdWindEffect(Const.COMPONENT_COLD_WIND_EFFECT)
	end
end

function ClientColdWindEnvObjectComponent:refreshColdWindEnvObject()
	if self:isColdWindExposed() then
		self:_submitColdWindEffect()
	else
		self:_clearColdWindEffect()
	end
end

function ClientColdWindEnvObjectComponent:EVENT_OnAuthorityChanged()
	self:refreshColdWindEnvObject()
end

function ClientColdWindEnvObjectComponent:onEnterSpace()
	self._coldWindEnvObjectLeavingSpace = false
end

function ClientColdWindEnvObjectComponent:onLeaveSpace()
	self._coldWindEnvObjectLeavingSpace = true
	self._coldWindContext = nil

	self:refreshColdWindEnvObject()
end

function ClientColdWindEnvObjectComponent:destroy()
	if self._coldWindEnvObjectDestroyed then
		return
	end

	self._coldWindEnvObjectDestroyed = true
	self._coldWindContext = nil

	self:refreshColdWindEnvObject()
end

return ClientColdWindEnvObjectComponent
