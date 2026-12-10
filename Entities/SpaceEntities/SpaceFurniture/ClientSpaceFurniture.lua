-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\SpaceFurniture\\ClientSpaceFurniture.lua

local Class = require("Core.Framework.Class")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local ClientModelEntity = require("Entities.ClientModelEntity")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local HomeObjectData = require("Data.home_object_data")
local HomelandConfigData = require("Data.homeland_config_data")
local InteractionConst = require("Common.Const.InteractionConst")
local UIConst = require("Const.UIConst")
local ClientAoiComponent = require("Entities.SpaceEntities.CommonComponent.ClientAoiComponent")
local ClientInteractionComponent = require("Entities.SpaceEntities.CommonComponent.ClientInteractionComponent")
local ClientPhysicsComponent = require("Entities.SpaceEntities.CommonComponent.ClientPhysicsComponent")
local ClientTopLogoComponent = require("Entities.SpaceEntities.CommonComponent.ClientTopLogoComponent")
local ClientHomeStateInteractComponent = require("Entities.SpaceEntities.Home.ClientHomeStateInteractComponent")
local ClientAnimatorComponent = require("Entities.SpaceEntities.CommonComponent.ClientAnimatorComponent")
local ClientAudioComponent = require("Entities.SpaceEntities.CommonComponent.ClientAudioComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientSpaceFurniture = Class.Class("ClientSpaceFurniture", ClientModelEntity)

ClientSpaceFurniture.BORN_SCALE_TWEEN_ID = "spaceFurnitureBornScale"
ClientSpaceFurniture.BORN_SCALE_DURATION = 0.2

local ClientSpaceFurnitureComponents = {
	ClientAoiComponent,
	ClientInteractionComponent,
	ClientPhysicsComponent,
	ClientTopLogoComponent,
	ClientHomeStateInteractComponent,
	ClientAnimatorComponent,
	ClientAudioComponent
}

Class.AddComponents(ClientSpaceFurniture, ClientSpaceFurnitureComponents)

function ClientSpaceFurniture:ctor(entityId)
	ClientSpaceFurniture.super.ctor(self, entityId)

	self.actorType = Const.ACTOR_TYPE_HOME_OBJECT
	self.hasPlayedBornScaleAnim = false
	self.bornScaleTarget = 1
end

function ClientSpaceFurniture:init(dict)
	ClientSpaceFurniture.super.init(self, dict)

	if self.homeTemplateId == nil and dict.homeTemplateId ~= nil then
		rawset(self, "homeTemplateId", dict.homeTemplateId)
	end

	self.canUseFurnitureInteraction = not HomeLandUtils.getHomeInteractionConfig(self.homeTemplateId) or pg.me and dict.ownerUid == pg.me.uid

	local configData = self:getConfigData()

	if configData.needIndicatorIcon == 1 and self.canUseFurnitureInteraction then
		self.forbiddenTopLogo = false
		self.topLogoType = ClientConst.TopLogoType.InteractableObject
		self.overrideTopLogoEnterDistance = HomelandConfigData.IndicatorIconDisplayArea or 10
		self.indicatorIconHeight = configData.IndicatorIconHeight
	else
		self.forbiddenTopLogo = true
	end

	return true
end

function ClientSpaceFurniture:start()
	ClientSpaceFurniture.super.start(self)
	self:initInteraction()
end

function ClientSpaceFurniture:destroy()
	local position, bounds

	if NotNil(self.eModel and self.eModel.itemModel) then
		position = self:getPositionClone()
		bounds = self:getConfigData().boundSize or {
			1,
			1
		}
	end

	ClientSpaceFurniture.super.destroy(self)

	if position then
		pg.game.home:refreshOrnamentShadow(position, bounds)
	end
end

function ClientSpaceFurniture:initializeComponents()
	ClientSpaceFurniture.super.initializeComponents(self)
	self:addEModelMonoComponent(Const.COMPONENT_IDX_PHYSX)
	self:addEModelComponent(Const.COMPONENT_IDX_ITEM)
end

function ClientSpaceFurniture:getConfigData()
	if self.homeTemplateId then
		return HomeObjectData[self.homeTemplateId] or {}
	end

	return {}
end

function ClientSpaceFurniture:refreshAppearance()
	ClientSpaceFurniture.super.refreshAppearance(self)

	if self.eModel then
		self:setScaleNumber(0)

		local configData = self:getConfigData()
		local resId = configData.prefabResID

		if resId then
			self.bornScaleTarget = configData.prefabScale or 1

			self.eModel:SetModelResId(Const.COMPONENT_IDX_ITEM, resId, ClientConst.InstantiatePriority.Low, ClientConst.AsyncLoadPriority.Low)
		end
	end
end

function ClientSpaceFurniture:onItemModelLoaded()
	self.isModelLoaded = true

	self.eModel:SetHomeObjectCollider(Const.COMPONENT_IDX_PHYSX)
	self.eModel:SetTag(Const.COMPONENT_IDX_PHYSX, Const.TAG_ACTOR, self.actorId, 0)

	local modelText = self:getConfigData().modelText

	if modelText then
		self.eModel.modelView:SetModelText(pg.getLocalizationText(modelText), ClientConst.ModelTextType.Default)
	end

	self:playBornScaleAnim()
	self:postComponentMethod("EVENT_onModelLoaded")
	self:setModelLoaded(true)
end

function ClientSpaceFurniture:on_stateInteractValue_changed(oldState, newState)
	if self.onOrnamentInteractionStateChanged then
		self:onOrnamentInteractionStateChanged(oldState, newState)
	end
end

function ClientSpaceFurniture:playBornScaleAnim()
	if self.hasPlayedBornScaleAnim then
		return
	end

	if not self.eModel then
		return
	end

	self.hasPlayedBornScaleAnim = true

	local targetScale = self.bornScaleTarget or self:getConfigData().prefabScale or 1

	DoTweenAnimMgr.Kill(self.actorId, LuaUIUtils.TweenId(self.BORN_SCALE_TWEEN_ID), true)
	DoTweenAnimMgr.DoFloat(self.actorId, 0, targetScale, LuaUIUtils.TweenId(self.BORN_SCALE_TWEEN_ID), self.BORN_SCALE_DURATION, 0, CS.DG.Tweening.Ease.__CastFrom(Const.DoTweenEaseType.OutBack), function()
		return
	end, function(value)
		self:setScaleNumber(value)
	end, function()
		return
	end, false)
end

function ClientSpaceFurniture:initInteraction()
	if self.eModel == nil or not self.canUseFurnitureInteraction then
		return
	end

	local configData = self:getConfigData()
	local actionPrototypeIds = configData.actionPrototypeIds

	if actionPrototypeIds and not HomeLandUtils.getHomeInteractionConfig(self.homeTemplateId) then
		self.interactionListData = {}

		for _, actionPrototypeId in ipairs(actionPrototypeIds) do
			self.interactionListData[#self.interactionListData + 1] = {
				globalId = self:getGlobalId(),
				actionPrototypeId = actionPrototypeId,
				overrideInteractDis = configData.interactDistance,
				name = configData.name or configData.entityName
			}
		end
	else
		self.interactionListData = nil
	end

	self:postComponentMethod("EVENT_InitInteractionList")
end

function ClientSpaceFurniture:getInteractionListData()
	return self.interactionListData
end

function ClientSpaceFurniture:checkCanInteract(interactUnit)
	return self.visible ~= false and self.space ~= nil
end

function ClientSpaceFurniture:interact(interactUnit)
	if interactUnit.interactionType == InteractionConst.INTERACTION_TYPE_MARKET then
		local configData = self:getConfigData()

		if configData.shopId then
			pg.global.ui:open(UIConst.UI_ID_HOMELAND_MARKET, {
				shopId = configData.shopId,
				shopName = configData.name
			})
		else
			pg.global.showBubbleMessageRaw(pg.getGameString("FUNC_NOT_AVAILABLE"), 3)
		end
	end

	if interactUnit.interactionType == InteractionConst.INTERACTION_TYPE_HOME_INVENTORY then
		pg.global.ui:open(UIConst.UI_ID_HOME_INVENTORY, {})
	end
end

function ClientSpaceFurniture:setScale(scale)
	self:setPositionAgentScale(scale.x, scale.y, scale.z)
	self:postComponentMethod("EVENT_onEntityScaleChanged")
end

function ClientSpaceFurniture:getScale()
	return self:getPositionAgentScale()
end

function ClientSpaceFurniture:onEntityPositionChanged()
	self:postComponentMethod("EVENT_onEntityPositionChanged")
end

return ClientSpaceFurniture
