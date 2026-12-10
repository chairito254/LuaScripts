-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\ClientRobEggTideAltar.lua

local class = require("Core.Framework.Class")
local ClientPuppet = require("Entities.SpaceEntities.ClientPuppet")
local INITIAL_EFFECT = "Eff_Env_GrabEggBattle_SeaPearl_01"
local ACTIVATED_EFFECT = "Eff_Env_GrabEggBattle_SeaPearl_02"
local ClientRobEggTideAltar = class.Class("ClientRobEggTideAltar", ClientPuppet)

function ClientRobEggTideAltar:start()
	ClientRobEggTideAltar.super.start(self)
	self:refreshAltarEffect()
end

function ClientRobEggTideAltar:onModelRefreshed()
	ClientRobEggTideAltar.super.onModelRefreshed(self)
	self:refreshAltarEffect(true)
end

function ClientRobEggTideAltar:onIsActivatedChanged(oldValue, newValue)
	self:refreshAltarEffect()
	self:refreshInteractTrigger()
end

function ClientRobEggTideAltar:getInteractiveDist()
	if self.isActivated then
		return 0
	end

	return ClientRobEggTideAltar.super.getInteractiveDist(self)
end

function ClientRobEggTideAltar:refreshAltarEffect(forceRefresh)
	if EnableBotTest or not self:modelLoaded() or not self:canPlayEffect() then
		return
	end

	local effectKey = self.isActivated and ACTIVATED_EFFECT or INITIAL_EFFECT

	if not forceRefresh and self.altarEffectKey == effectKey then
		return
	end

	self:clearAltarEffect()

	self.altarEffectId = self:playEffect(effectKey)

	if self.altarEffectId then
		self.altarEffectKey = effectKey
	end
end

function ClientRobEggTideAltar:clearAltarEffect()
	if self.altarEffectId then
		self:stopEffectById(self.altarEffectId)

		self.altarEffectId = nil
	end

	self.altarEffectKey = nil
end

function ClientRobEggTideAltar:destroy()
	self:clearAltarEffect()
	ClientRobEggTideAltar.super.destroy(self)
end

return ClientRobEggTideAltar
