-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\SpaceFurniture\\ClientSpaceFurnitureVehicle.lua

local Class = require("Core.Framework.Class")
local ClientBench = require("Entities.SpaceEntities.VehicleEntities.ClientBench")
local ClientModelEntity = require("Entities.ClientModelEntity")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local ClientUtils = require("Utils.ClientUtils")
local HomeObjectData = require("Data.home_object_data")
local SpaceFurnitureObjectData = require("Data.space_furniture_object_data")
local HomelandConfigData = require("Data.homeland_config_data")
local ClientModelBatchComponent = require("Entities.SpaceEntities.CommonComponent.ClientModelBatchComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientSpaceFurnitureVehicle = Class.Class("ClientSpaceFurnitureVehicle", ClientBench)

ClientSpaceFurnitureVehicle.BORN_SCALE_TWEEN_ID = "spaceFurnitureVehicleBornScale"
ClientSpaceFurnitureVehicle.BORN_SCALE_DURATION = 0.2

local ClientSpaceFurnitureVehicleComponents = {
	ClientModelBatchComponent
}

Class.AddComponents(ClientSpaceFurnitureVehicle, ClientSpaceFurnitureVehicleComponents)

function ClientSpaceFurnitureVehicle:ctor(entityId)
	ClientSpaceFurnitureVehicle.super.ctor(self, entityId)

	self.hasPlayedBornScaleAnim = false
	self.bornScaleTarget = 1
end

function ClientSpaceFurnitureVehicle:init(dict)
	if self.homeTemplateId == nil and dict.homeTemplateId ~= nil then
		rawset(self, "homeTemplateId", dict.homeTemplateId)
	end

	return ClientSpaceFurnitureVehicle.super.init(self, dict)
end

function ClientSpaceFurnitureVehicle:postInit(dict)
	local ret = ClientSpaceFurnitureVehicle.super.postInit(self, dict)
	local homeObjectConfig = self.homeTemplateId and SpaceFurnitureObjectData[self.homeTemplateId]

	if homeObjectConfig and homeObjectConfig.needIndicatorIcon == 1 then
		self.forbiddenTopLogo = false
		self.topLogoType = ClientConst.TopLogoType.InteractableObject
		self.overrideTopLogoEnterDistance = HomelandConfigData.IndicatorIconDisplayArea or 10
		self.indicatorIconHeight = homeObjectConfig.IndicatorIconHeight
	end

	return ret
end

function ClientSpaceFurnitureVehicle:initializeComponents()
	ClientSpaceFurnitureVehicle.super.initializeComponents(self)
	self:addEModelMonoComponent(Const.COMPONENT_IDX_PHYSX)
	self:addEModelComponent(Const.COMPONENT_IDX_ITEM)
end

function ClientSpaceFurnitureVehicle:getConfigData()
	if self.homeTemplateId then
		return SpaceFurnitureObjectData[self.homeTemplateId] or {}
	end

	return {}
end

function ClientSpaceFurnitureVehicle:refreshAppearance()
	local configData = self:getConfigData()
	local resId = configData.prefabResID

	if resId then
		ClientModelEntity.refreshAppearance(self)

		if self:hasEModelComponent(Const.COMPONENT_IDX_ITEM) then
			self.bornScaleTarget = configData.prefabScale or 1

			self:setScaleNumber(self:getVehicleConfig().vehicleType == "SnowSled" and self.bornScaleTarget or 0)
			self:setEnableRendererBatch(self:checkEnableRendererBatch())
			self.eModel:SetModelResId(Const.COMPONENT_IDX_ITEM, resId, ClientConst.InstantiatePriority.Low, ClientConst.AsyncLoadPriority.Low)
		end

		return
	end

	ClientSpaceFurnitureVehicle.super.refreshAppearance(self)
end

function ClientSpaceFurnitureVehicle:checkEnableRendererBatch()
	return ClientUtils.checkEnableRendererBatch() and not self:getConfigData().disableRendererBatch
end

function ClientSpaceFurnitureVehicle:onItemModelLoaded()
	self.isModelLoaded = true

	if self.onPrefabModelLoaded then
		self:onPrefabModelLoaded()
	end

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

function ClientSpaceFurnitureVehicle:playBornScaleAnim()
	if self.hasPlayedBornScaleAnim then
		return
	end

	if not self.eModel then
		return
	end

	self.hasPlayedBornScaleAnim = true

	local tweenId = LuaUIUtils.TweenId(self.BORN_SCALE_TWEEN_ID)
	local ease = CS.DG.Tweening.Ease.__CastFrom(Const.DoTweenEaseType.OutBack)

	if self:getVehicleConfig().vehicleType == "SnowSled" then
		local model = self.eModel.itemModel

		if IsNil(model) then
			return
		end

		local visualRoot = model.transform:Find("VisualRoot")

		if IsNil(visualRoot) then
			return
		end

		local animators = visualRoot:GetComponentsInChildren(typeof(CS.UnityEngine.Animator), true)

		for i = 0, animators.Length - 1 do
			local part = animators[i].transform

			DoTweenAnimMgr.Kill(part.gameObject, tweenId, true)

			local scale = part.localScale

			DoTweenAnimMgr.DoFloat(part.gameObject, 0, 1, tweenId, self.BORN_SCALE_DURATION, 0, ease, nil, function(value)
				part:SetLocalScaleEx(scale.x * value, scale.y * value, scale.z * value)
			end, nil)
		end

		return
	end

	local targetScale = self.bornScaleTarget or self:getConfigData().prefabScale or 1

	DoTweenAnimMgr.Kill(self.actorId, tweenId, true)
	DoTweenAnimMgr.DoFloat(self.actorId, 0, targetScale, tweenId, self.BORN_SCALE_DURATION, 0, ease, function()
		return
	end, function(value)
		self:setScaleNumber(value)
	end, function()
		return
	end, false)
end

function ClientSpaceFurnitureVehicle:destroy()
	local config = HomeObjectData[self.homeTemplateId]
	local position = self.isModelLoaded and config and self:getPositionClone()

	ClientSpaceFurnitureVehicle.super.destroy(self)

	if position then
		pg.game.home:refreshOrnamentShadow(position, config.boundSize or {
			1,
			1
		})
	end
end

function ClientSpaceFurnitureVehicle:destroyEntity(reason, delay)
	if pg.me then
		pg.me:serverMsg("RPC_CS_RecycleWorldFurniture")
	end
end

return ClientSpaceFurnitureVehicle
