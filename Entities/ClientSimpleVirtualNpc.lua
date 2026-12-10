-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\ClientSimpleVirtualNpc.lua

local CommonConst = require("Common.Const.Const")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local ClientSimpleVirtualEntity = require("Entities.ClientSimpleVirtualEntity")
local MessageName = require("Const.MessageName")
local ClientModelUtils = require("Utils.ClientModelUtils")
local ClientConst = require("Const.ClientConst")
local AppearanceEffectUtils = require("Utils.AppearanceEffectUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local PuppetData = require("Data.puppet_data")
local SysConfigData = require("Data.sys_config_data")
local NpcAvatarData = require("Data.npc_avatar_data")
local EModelUtils = require("Entities.Utils.EModelUtils")
local Const = require("Common.Const.Const")
local ClientSimpleVirtualNpc = Class.Class("ClientSimpleVirtualNpc", ClientSimpleVirtualEntity)

function ClientSimpleVirtualNpc:init(dict)
	ClientSimpleVirtualNpc.super.init(self, dict)

	self.dic = dict
	self.templateId = dict.templateId
	self.syncLoad = dict.syncLoad

	if Utils.isVirtualTwinPuppet(dict.templateId) then
		local twinPetChoiceIndex = pg.me and pg.me.twinPetChoiceIndex or 0

		if twinPetChoiceIndex ~= 0 then
			self.templateId = Utils.getVirtualTwinPuppetTemplateId(dict.templateId, twinPetChoiceIndex)
		end
	end

	local pData = PuppetData[self.templateId]

	self:setConfigData(pData)

	self.gender = dict.gender or pData and pData.gender or 0
	self.copyEntity = dict.copyEntity

	if self.copyEntity and self.copyEntity.curShow then
		self.curShow = self.copyEntity.curShow
	end
end

function ClientSimpleVirtualNpc:initializeComponents()
	ClientSimpleVirtualNpc.super.initializeComponents(self)

	if self.dic.applyMotion then
		self:addEModelComponent(CommonConst.COMPONENT_MOTION)

		local configData = self:getConfigData()

		self.eModel:SetOverrideSteering(Const.COMPONENT_MOTION, configData.turnMaxTime or SysConfigData.defaultTurnMaxTime)
		self:addEModelComponent(CommonConst.COMPONENT_AUTO_PATH_FIND)
	end
end

function ClientSimpleVirtualNpc:postInitializeComponents()
	if self.eModel then
		self.eModel:PostInitialize()
	end
end

function ClientSimpleVirtualNpc:onModelRefreshed()
	ClientSimpleVirtualNpc.super.onModelRefreshed(self)
	facade:SendMessageCommand(MessageName.ON_MODEL_REFRESHED, self.id)

	if self.modelLoadedCallback then
		self.modelLoadedCallback()
	end
end

function ClientSimpleVirtualNpc:refreshAppearance()
	if not self.eModel then
		return
	end

	self.appearanceEffectInfo = {}

	local configData = self:getConfigData()
	local label = self:getLabel()
	local gender = self:getGender()
	local modelView = self.eModel.modelModelView
	local bodySize = 1

	if self.copyEntity then
		if self.copyEntity.curShow then
			self.curShow = self.copyEntity.curShow
		end

		modelView.modelInfo:CopyFrom(self.copyEntity.eModel.modelModelViewModelInfo)

		bodySize = self.copyEntity.modelScaleMap and self.copyEntity.modelScaleMap[ClientConst.MODEL_SCALE_KEY.AVATAR] or 1

		AppearanceEffectUtils.copyAppearanceInfo(self, self.copyEntity)
	else
		local extraInfo = ClientModelUtils.getModelExtraInfo(configData, label or 0, gender or 0, true)
		local result, realPrefabResID = AvatarUtils.refreshNPCModelData(configData)

		if not result then
			ClientModelUtils.applyModelAppearance(modelView.modelInfo, configData, extraInfo)

			if configData.appearanceResID then
				local npcAvatarData = NpcAvatarData[configData.appearanceResID] or {}
				local presetKey = npcAvatarData.avatarId

				if presetKey then
					modelView.modelInfo:ParseAvatarRuntimeData(presetKey)
					modelView.modelInfo:ParseToModelInfo()

					bodySize = modelView.modelInfo:GetBodySize()
				end
			end
		else
			extraInfo.prefabResID = realPrefabResID

			ClientModelUtils.applyModelAppearance(modelView.modelInfo, configData, extraInfo)
		end

		if self.attachBaseEffects then
			self:attachBaseEffects(extraInfo.attachEffects)
		end
	end

	if self.dic.position ~= nil and self.dic.rotation ~= nil then
		local rot = Quaternion.Euler(self.dic.rotation[1], self.dic.rotation[2], self.dic.rotation[3])

		EModelUtils.setAgentPositionAndRotation(self, self.dic.position, rot)
	end

	if not self.dic.applyAnim then
		modelView.modelInfo.physiqueModelInfo.animControllerAssetID = ""
	end

	ClientModelUtils.refreshModels(self, modelView)

	if self.copyEntity then
		ClientModelUtils.applyCopiedPlayerClothStain(self, self.copyEntity)
	end

	self:setModelScale(ClientConst.MODEL_SCALE_KEY.AVATAR, bodySize)
end

function ClientSimpleVirtualNpc:onPartModelAllLoaded()
	if self.copyEntity then
		ClientModelUtils.applyCopiedPlayerClothStain(self, self.copyEntity)
	end
end

function ClientSimpleVirtualNpc:getLabel()
	return self.dic.label or self:getConfigData().label
end

function ClientSimpleVirtualNpc:getGender()
	return self.gender
end

return ClientSimpleVirtualNpc
