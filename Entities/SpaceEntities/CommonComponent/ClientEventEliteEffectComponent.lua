-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientEventEliteEffectComponent.lua

local Class = require("Core.Framework.Class")
local ClientEventEliteEffectComponent = Class.Component("ClientEventEliteEffectComponent")

function ClientEventEliteEffectComponent:ctor()
	self._eventEliteEffects = {}
	self._eventEliteEffectsClosing = false
end

function ClientEventEliteEffectComponent:start()
	self:refreshEventEliteEffects()
end

function ClientEventEliteEffectComponent:preDestroy()
	self._eventEliteEffectsClosing = true

	self:_stopEventEliteEffects()
end

function ClientEventEliteEffectComponent:destroy()
	self._eventEliteEffectsClosing = true

	self:_stopEventEliteEffects()
end

function ClientEventEliteEffectComponent:onLeaveSpace()
	self:_stopEventEliteEffects()
end

function ClientEventEliteEffectComponent:EVENT_EnterScene()
	self:refreshEventEliteEffects()
end

function ClientEventEliteEffectComponent:EVENT_OnAnimatorReady()
	self:refreshEventEliteEffects()
end

function ClientEventEliteEffectComponent:EVENT_OnModelVisibleChange(visible)
	if visible then
		self:refreshEventEliteEffects()
	end
end

function ClientEventEliteEffectComponent:EVENT_OnModelRefreshed()
	self:_stopEventEliteEffects()
	self:refreshEventEliteEffects()
end

function ClientEventEliteEffectComponent:_stopEventEliteEffects()
	local effects = self._eventEliteEffects

	self._eventEliteEffects = {}

	for _, effect in pairs(effects) do
		if effect.id and effect.id ~= 0 then
			self:stopEffectById(effect.id)
		end
	end
end

function ClientEventEliteEffectComponent:refreshEventEliteEffects()
	if self._eventEliteEffectsClosing or self.destroyed or self.isDestroyed then
		return
	end

	local eventSystem = pg.game and pg.game.event
	local effectKeys = eventSystem and eventSystem:getEliteEffectKeys(self) or EMPTY_TABLE

	for effectKey, effect in pairs(self._eventEliteEffects) do
		if not effectKeys[effectKey] then
			self._eventEliteEffects[effectKey] = nil

			if effect.id and effect.id ~= 0 then
				self:stopEffectById(effect.id)
			end
		end
	end

	if not next(effectKeys) then
		return
	end

	local ready = self.started and self.space and self.isInScene and self.eModel and self.active ~= false and self.visible ~= false and self:canPlayEffect()

	if not ready then
		return
	end

	local modelView = self.eModel.modelModelView

	if IsNil(modelView) or not modelView:IsAnimatorRead() then
		return
	end

	for effectKey in pairs(effectKeys) do
		local stillNeeded = not self._eventEliteEffectsClosing and eventSystem:getEliteEffectKeys(self)[effectKey]

		if stillNeeded and not self._eventEliteEffects[effectKey] then
			local effect = {}

			self._eventEliteEffects[effectKey] = effect

			local effectId = self:playEffect(effectKey)

			if effectId and effectId ~= 0 then
				if self._eventEliteEffects[effectKey] == effect then
					effect.id = effectId
				else
					self:stopEffectById(effectId)
				end
			elseif self._eventEliteEffects[effectKey] == effect then
				self._eventEliteEffects[effectKey] = nil
			end
		end
	end
end

return ClientEventEliteEffectComponent
