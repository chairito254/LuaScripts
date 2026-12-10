-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\TopLogo\\Component\\TopLogoEggCombatComponent.lua

local Class = require("Core.Framework.Class")
local EventConst = require("Common.Const.EventConst")
local UIConst = require("Const.UIConst")
local Utils = require("Common.Utils.Utils")
local TopLogoCombatComponent = require("Guis.Panels.TopLogo.Component.TopLogoCombatComponent")
local TopLogoEggCombatComponent = Class.LightClass("TopLogoEggCombatComponent", TopLogoCombatComponent)

function TopLogoEggCombatComponent:getBreakBarPageIndex()
	return 1
end

function TopLogoEggCombatComponent:getMainPetHealthInfo()
	local master = self.topLogoItem.entity:getMasterEntity()

	return master and master.partnerList and master.partnerList[1]
end

function TopLogoEggCombatComponent:getCombatInfoState()
	local pet = self:getMainPetHealthInfo()
	local curHp = pet and pet.curHp
	local maxHp = pet and pet.maxHp

	if self.lastPetHp ~= curHp or self.lastPetMaxHp ~= maxHp then
		self.lastPetHp = curHp
		self.lastPetMaxHp = maxHp

		self:markDirty(EventConst.TOPLOGO_HEALTH_POINT)
	end

	if not maxHp or not (maxHp > 0) then
		return UIConst.HEALTH_STATE.NAME
	end

	if Utils.isEnemy(pg.pawn, self.entity) then
		return curHp < maxHp and UIConst.HEALTH_STATE.NAME_BLOOD or UIConst.HEALTH_STATE.NAME
	elseif self.entity._isMainPlayerMaster then
		local inCombat = self.entity.isInCombat and self.entity:isInCombat()

		if inCombat then
			return UIConst.HEALTH_STATE.NAME_BLOOD
		else
			return UIConst.HEALTH_STATE.NAME
		end
	else
		return UIConst.HEALTH_STATE.NAME_BLOOD
	end
end

function TopLogoEggCombatComponent:realRefreshHealthPoint()
	local pet = self:getMainPetHealthInfo()

	if pet then
		TopLogoEggCombatComponent.super.realRefreshHealthPoint(self, pet)
	end
end

function TopLogoEggCombatComponent:getBarHpFxLockInfoFillVal()
	local pet = self:getMainPetHealthInfo()

	if not pet or pet.maxHp <= 0 then
		return 0
	end

	return math.clamp(pet.curHp / (pet.maxHp - 0.01), 0, 1)
end

return TopLogoEggCombatComponent
