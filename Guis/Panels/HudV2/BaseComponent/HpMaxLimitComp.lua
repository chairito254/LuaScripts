-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\HpMaxLimitComp.lua

local AttributeConst = require("Common.Const.AttributeConst")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local HpMaxLimitComp = Class.LightClass("HpMaxLimitComp")
local HP_MAX_LIMIT_PROGRESS_TIME = 0.33
local HpMaxLimitChange = {
	INCREASE = 2,
	APPEAR = 1,
	RECOVER = 4,
	DECREASE = 3
}

function HpMaxLimitComp:refresh(entity, withProgress, needReset, limitChange)
	local slider = self.slider

	if IsNil(slider) then
		return
	end

	if needReset then
		slider:KillProcessAnim()
	end

	local attributes = entity and entity.actorCombatAttribute

	if not attributes then
		slider:SetValueWithoutCallback(0)

		return
	end

	local ratio = attributes and attributes:getAttribValue(AttributeConst.recoverable_hp_max_ratio) or 0
	local lockedRatio = math.max(0, 1 - ratio) or 0

	lockedRatio = lockedRatio >= 1 and 0 or lockedRatio

	if withProgress then
		if limitChange == HpMaxLimitChange.APPEAR then
			slider:SetActive(true)
			self:invokeFriendlyPetEffect(entity, CS.XGUI.EInvokeTime.Custom2)
		elseif limitChange == HpMaxLimitChange.RECOVER then
			self:invokeFriendlyPetEffect(entity, CS.XGUI.EInvokeTime.Custom1)
		end

		slider:ProgressToValue(lockedRatio, function()
			if limitChange == HpMaxLimitChange.RECOVER and NotNil(slider) then
				slider:SetActive(false)
			end
		end, HP_MAX_LIMIT_PROGRESS_TIME)
	else
		slider:SetActive(lockedRatio > 0)
		slider:SetValueWithoutCallback(lockedRatio)
	end
end

function HpMaxLimitComp:onRatioChange(showStatusEntity, data)
	if showStatusEntity and data.entity and showStatusEntity.id == data.entity.id then
		local wasLimited = data.oldValue > 0 and data.oldValue < 1
		local isLimited = data.newValue > 0 and data.newValue < 1
		local limitChange

		if isLimited and not wasLimited then
			limitChange = HpMaxLimitChange.APPEAR
		elseif wasLimited and not isLimited then
			limitChange = HpMaxLimitChange.RECOVER
		elseif isLimited then
			if data.newValue < data.oldValue then
				limitChange = HpMaxLimitChange.INCREASE
			elseif data.newValue > data.oldValue then
				limitChange = HpMaxLimitChange.DECREASE
			end
		end

		self:refresh(data.entity, true, nil, limitChange)
	end
end

function HpMaxLimitComp:onBind(objectReference)
	local slider = objectReference and objectReference:GetRefValue("upperLimitUSlider")

	if self.slider == slider then
		return false
	end

	self:stopProgress()

	self.slider = slider

	return true
end

function HpMaxLimitComp:stopProgress()
	if NotNil(self.slider) then
		self.slider:KillProcessAnim()
	end
end

function HpMaxLimitComp:destroy()
	self:stopProgress()

	self.slider = nil
end

function HpMaxLimitComp:invokeFriendlyPetEffect(entity, invokeName)
	local pet = entity

	if Utils.isCreation(entity) or Utils.isPuppet(entity) then
		pet = entity:getMasterEntity()
	end

	if not Utils.isPet(pet) then
		return
	end

	if IsNil(self.slider) then
		return
	end

	local me = pg.me
	local owner = Utils.getMasterPlayer(pet)

	if me and owner and owner.uid and (owner.uid == me.uid or me:isUidTeamMember(owner.uid)) and not Utils.isEnemy(pg.pawn or me, entity) then
		self.slider:InvokeCallback(invokeName)
	end
end

return HpMaxLimitComp
