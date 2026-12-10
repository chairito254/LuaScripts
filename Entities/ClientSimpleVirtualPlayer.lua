-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\ClientSimpleVirtualPlayer.lua

local Class = require("Core.Framework.Class")
local ClientSimpleVirtualEntity = require("Entities.ClientSimpleVirtualEntity")
local ClientConst = require("Const.ClientConst")
local Utils = require("Common.Utils.Utils")
local ClientModelUtils = require("Utils.ClientModelUtils")
local AppearanceEffectUtils = require("Utils.AppearanceEffectUtils")
local ClientAppearanceComponent = require("Entities.SpaceEntities.CommonComponent.ClientAppearanceComponent")
local AvatarData = require("Data.avatar_data")
local AvatarPresetData = require("Data.avatar_preset_data")
local AppearanceData = require("Data.appearance_data")
local AppearanceSuitData = require("Data.appearance_suit_data")
local AppearancePointEnum = require("Data.appearance_point_enum")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local ClientSimpleVirtualPlayer = Class.Class("ClientSimpleVirtualPlayer", ClientSimpleVirtualEntity)
local ClientVirtualPlayerComponents = {
	ClientAppearanceComponent
}

Class.AddComponents(ClientSimpleVirtualPlayer, ClientVirtualPlayerComponents)

local function getAppearanceData(configId)
	return AppearanceData[configId] or {}
end

function ClientSimpleVirtualPlayer:init(dict)
	ClientSimpleVirtualPlayer.super.init(self, dict)

	if dict then
		self._cashShopStainPreviewSource = dict.cashShopStainPreviewSource
		self._cashShopStainPreview = self._cashShopStainPreviewSource and (dict.cashShopMirrorStainPlan or self._cashShopStainPreviewSource._cashShopStainPreview)
		self.copyEntity = dict.copyEntity
		self.isAppearancePreview = dict.isAppearancePreview == true
		self.templateId = self.copyEntity and self.copyEntity.templateId or dict.templateId
		self.avatarPresetKey = self.copyEntity and self.copyEntity.avatarPresetKey or dict.avatarPresetKey
		self.avatarConfig = self.copyEntity and self.copyEntity.avatarConfig or dict.avatarConfig
		self.curShow = self.copyEntity and self.copyEntity.curShow or dict.curShow
		self.syncLoad = dict.syncLoad
		self.needFacialHighLight = dict.needFacialHighLight
		self.useDefaultParts = dict.useDefaultParts
		self.customShow = {}

		if self.copyEntity and self.copyEntity.curShow and self.copyEntity.curShow.customShow then
			for partId, configId in pairs(self.copyEntity.curShow.customShow) do
				self.customShow[partId] = configId
			end
		end

		self.customShowPreview = {}
	end
end

function ClientSimpleVirtualPlayer:postInitializeComponents()
	ClientSimpleVirtualPlayer.super.postInitializeComponents(self)

	self.eModel.isMainAuthority = true
end

function ClientSimpleVirtualPlayer:scheduleSnapshotAppearanceRestore()
	if not self.isSnapshotAppearancePreview or self.snapshotAppearanceRestorePending then
		return
	end

	local view = self.eModel and self.eModel.modelModelView

	if not view or not view.firstLoaded then
		return
	end

	self.snapshotAppearanceRestorePending = true

	self:addTimer(0, function()
		self.snapshotAppearanceRestorePending = nil

		local customization = self.appearanceCustomization
		local currentView = self.eModel and self.eModel.modelModelView

		if not currentView or not currentView.firstLoaded or not customization or customization.disposed or self.appearanceCustomizationDisposed then
			return
		end

		local ok, err = customization.persistence:restoreAuthoritative()

		if not ok and err then
			require("Core.Log.LoggerManager").getLogger("ClientSimpleVirtualPlayer"):error("restore snapshot appearance form failed: %s", tostring(err))
		end

		customization.tailorComponent:reapply(AppearanceData)
	end)
end

function ClientSimpleVirtualPlayer:onModelRefreshed()
	ClientSimpleVirtualPlayer.super.onModelRefreshed(self)
	pgUtils.DisablePlayerLight(self.eModel)
	self:scheduleSnapshotAppearanceRestore()
end

function ClientSimpleVirtualPlayer:onAnimatorReady()
	ClientSimpleVirtualPlayer.super.onAnimatorReady(self)

	local modelView = self.eModel.modelModelView

	self:addTimer(0.1, function()
		modelView:RefreshDecal()
	end)
end

function ClientSimpleVirtualPlayer:getConfigData()
	if self.templateId then
		return AvatarData[self.templateId] or {}
	end

	return {}
end

function ClientSimpleVirtualPlayer:refreshAppearance()
	local customization = self.appearanceCustomization

	if not self.eModel or not customization or customization.disposed or self.appearanceCustomizationDisposed then
		return
	end

	self.appearanceEffectInfo = {}

	local configData = self:getConfigData()
	local modelView = self.eModel.modelModelView

	modelView.isAppearancePreview = self.isAppearancePreview

	if self.copyEntity then
		local sourceCustomization = self.copyEntity.appearanceCustomization

		if sourceCustomization and sourceCustomization.disposed then
			sourceCustomization = nil
		end

		if self.copyEntity == pg.me and sourceCustomization then
			local restored, err = sourceCustomization.persistence:restore()

			if not restored and err then
				require("Core.Log.LoggerManager").getLogger("ClientSimpleVirtualPlayer"):error("restore appearance form failed: %s", tostring(err))
				pg.global.showBubbleMessageRaw(pg.getGameString("FORM_LOAD_FAIL_TOAST"))
			end
		end

		if not sourceCustomization then
			local cleared, err = customization.formModelComponent:clearCopiedState()

			if not cleared then
				error(err)
			end
		end

		modelView.modelInfo:CopyFrom(self.copyEntity.eModel.modelModelViewModelInfo)
		AppearanceEffectUtils.copyAppearanceInfo(self, self.copyEntity)

		if sourceCustomization then
			sourceCustomization.formModelComponent:copyState(self, AppearanceData)
		end
	elseif self.useDefaultParts then
		modelView.modelInfo:ParseAvatarRuntimeData(self.avatarPresetKey)
		modelView.modelInfo:ParseToModelInfo()

		modelView.modelInfo.physiqueModelInfo.modelInfoPathID = configData.modelInfoRef or ""

		ClientModelUtils.setupDefaultHairRes(modelView.modelInfo, self.avatarPresetKey)

		local defaultSuitId = pg.game.avatar:getAvatarPresetData(self.avatarPresetKey).defaultSuit
		local clothesIdList = AppearanceSuitData[defaultSuitId].appearanceList or {}

		for _, id in ipairs(clothesIdList) do
			local clothesData = AppearanceData[id]

			if clothesData then
				AppearanceEffectUtils.setPartAppearance(self, id, true)
				modelView.modelInfo.partModelInfo:ModifyPartItem(clothesData.res, Utils.deepCopyTable(clothesData.points))
			end
		end
	else
		ClientModelUtils.initModelInfoByCustomData(self, pg.game.avatar:getPresetKey(self), configData)
	end

	if self.needFacialHighLight then
		local GameConst = CS.FunPlus.WorldX.Const.GameConst
		local highLightInfo = AvatarUtils.getModelResPart(self, self.avatarPresetKey, GameConst.PART_FACE_HIGH_LIGHT)
		local highLightResId = highLightInfo and highLightInfo.resId or ""

		if highLightResId ~= "" then
			modelView.modelInfo.partModelInfo:ModifyPartItem(highLightResId, {
				GameConst.PART_FACE_HIGH_LIGHT
			})
		end
	end

	modelView.modelInfo.physiqueModelInfo.isAlwaysAnimate = true

	ClientModelUtils.applyAnimController(self, self.eModel, configData)
	self.eModel:AddShadowComp(ClientConst.ShadowPriority.Appearance)

	modelView.forceLoadPart = true

	ClientModelUtils.refreshModels(self, modelView)

	modelView.forceLoadPart = false

	local bodySize = modelView.modelInfo:GetBodySize()

	self:setModelScale(ClientConst.MODEL_SCALE_KEY.AVATAR, bodySize)
	self:scheduleSnapshotAppearanceRestore()
end

function ClientSimpleVirtualPlayer:getAppearanceConfigId(slotId, applyPreview, ignorePreviewSetToZero)
	local configId = self.curShow.customShow[slotId]

	if self.customShow and self.customShow[slotId] ~= nil then
		configId = self.customShow[slotId]
	end

	if applyPreview and self.customShowPreview and next(self.customShowPreview) then
		if self.customShowPreview[slotId] ~= nil then
			configId = self.customShowPreview[slotId]
		elseif not ignorePreviewSetToZero then
			configId = 0
		end
	end

	local previews = applyPreview and self.customShowPreview
	local data = previews and configId and AppearanceData and AppearanceData[configId]

	if previews and next(previews) and data and data.type == 2 and data.points and #data.points > 1 then
		for _, point in ipairs(data.points) do
			local pointId = self.curShow.customShow[point]

			if self.customShow and self.customShow[point] ~= nil then
				pointId = self.customShow[point]
			end

			if previews[point] ~= nil then
				pointId = previews[point]
			elseif not ignorePreviewSetToZero then
				pointId = 0
			end

			if pointId ~= configId then
				return 0
			end
		end
	end

	return configId
end

function ClientSimpleVirtualPlayer:syncToServer()
	local actions = {}

	for partId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local oldClothesId = pg.me.curShow.customShow[partId]
		local newClothesId = self.customShow[partId]

		if newClothesId ~= nil and newClothesId ~= oldClothesId and (newClothesId ~= 0 or (oldClothesId or 0) > 0) then
			if newClothesId == 0 then
				local isExist = false

				for _, action in ipairs(actions) do
					if action[1] == oldClothesId then
						isExist = true
					end
				end

				if not isExist then
					table.insert(actions, {
						oldClothesId,
						false,
						partId
					})
				end
			else
				local isExist = false

				for _, action in ipairs(actions) do
					if action[1] == newClothesId then
						isExist = true
					end
				end

				if not isExist then
					table.insert(actions, {
						newClothesId,
						true,
						partId
					})
				end
			end
		end
	end

	local hairEquipChanged = false

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local oldConfigId = pg.me.curShow.customShow[partId]
		local newConfigId = self.customShow[partId]

		if newConfigId ~= nil and newConfigId ~= oldConfigId and (newConfigId ~= 0 or (oldConfigId or 0) > 0) then
			if newConfigId == 0 then
				table.insert(actions, {
					oldConfigId,
					false,
					partId
				})
			else
				hairEquipChanged = true

				table.insert(actions, {
					newConfigId,
					true,
					partId
				})
			end
		end
	end

	local jewelryEquipActions = {}

	for partId = AppearancePointEnum.Jewelry1, AppearancePointEnum.Jewelry10 do
		local oldConfigId = pg.me.curShow.customShow[partId]
		local newConfigId = self.customShow[partId]

		if newConfigId ~= nil and newConfigId ~= oldConfigId then
			if oldConfigId and oldConfigId ~= 0 then
				table.insert(actions, {
					oldConfigId,
					false,
					partId
				})
			end

			if newConfigId ~= 0 then
				table.insert(jewelryEquipActions, {
					newConfigId,
					true,
					partId
				})
			end
		end
	end

	for _, action in ipairs(jewelryEquipActions) do
		table.insert(actions, action)
	end

	for partId = AppearancePointEnum.FootPrint, AppearancePointEnum.Effect do
		local oldConfigId = pg.me.curShow.customShow[partId]
		local newConfigId = self.customShow[partId]

		if newConfigId ~= nil and newConfigId ~= oldConfigId and (newConfigId ~= 0 or (oldConfigId or 0) > 0) then
			if newConfigId == 0 then
				table.insert(actions, {
					oldConfigId,
					false,
					partId
				})
			else
				table.insert(actions, {
					newConfigId,
					true,
					partId
				})
			end
		end
	end

	local draft = self.suitHairDraft

	self.suitHairDraft = nil

	local matched = draft and pg.me.delayRecordHairInfo == draft and AvatarUtils.matchesSuitHairParts(draft.expectedHairParts, pg.me.curShow.customShow, self.customShow)

	if draft and pg.me.delayRecordHairInfo == draft then
		if matched and hairEquipChanged and draft.hairCustomData then
			draft.awaitingCommit = false
		else
			pg.me.delayRecordHairInfo = nil
		end
	end

	if not Utils.isEmptyTable(actions) then
		if hairEquipChanged and not matched then
			AvatarUtils.captureDelayRecordHairInfo()
		end

		if matched and pg.me.delayRecordHairInfo == draft then
			local player = pg.me

			player:serverMsg("RPC_CS_MultiSetAppearanceShow", actions, function(success)
				if not success and player.delayRecordHairInfo == draft then
					player.delayRecordHairInfo = nil
				end
			end)
		else
			pg.me:serverMsg("RPC_CS_MultiSetAppearanceShow", actions)
		end
	end
end

function ClientSimpleVirtualPlayer:setCustomShow(configId, isApply, slotId)
	if slotId then
		self:setAppearanceSimple(self.customShow, configId, isApply, slotId)
		self:setAppearanceSimple(self.customShowPreview, configId, isApply, slotId)
	else
		self:setAppearanceWithOccupy(self.customShow, configId, isApply)
		self:setAppearanceWithOccupy(self.customShowPreview, configId, isApply)
	end

	self:notifyAppearanceEdited()
end

function ClientSimpleVirtualPlayer:setCustomShowPreview(configId, isApply, slotId)
	if slotId then
		self:setAppearanceSimple(self.customShowPreview, configId, isApply, slotId)
	else
		self:setAppearanceWithOccupyForPreview(configId, isApply)
	end

	self:notifyAppearanceEdited()
end

function ClientSimpleVirtualPlayer:setAppearanceWithOccupy(refTable, configId, isApply)
	local data = getAppearanceData(configId)

	if isApply then
		local clearedOld = {}

		for _, slotId in ipairs(data.points) do
			local oldConfigId = refTable[slotId]

			if oldConfigId and oldConfigId ~= 0 and not clearedOld[oldConfigId] then
				clearedOld[oldConfigId] = true

				local oldData = getAppearanceData(oldConfigId)

				for _, sId in ipairs(oldData.points) do
					refTable[sId] = 0
				end
			end

			refTable[slotId] = configId
		end
	else
		for _, slotId in ipairs(data.points) do
			if refTable[slotId] == configId then
				refTable[slotId] = 0
			end
		end
	end
end

function ClientSimpleVirtualPlayer:setAppearanceWithOccupyForPreview(configId, isApply)
	local data = getAppearanceData(configId)
	local refTable = self.customShowPreview

	if not isApply then
		for _, slotId in ipairs(data.points) do
			if refTable[slotId] == configId then
				refTable[slotId] = 0
			end
		end

		return
	end

	local clearedOld = {}

	for _, slotId in ipairs(data.points) do
		local oldConfigId = self:getAppearanceConfigId(slotId, true, true)

		if oldConfigId and oldConfigId ~= 0 and not clearedOld[oldConfigId] then
			clearedOld[oldConfigId] = true

			local oldData = getAppearanceData(oldConfigId)

			for _, sId in ipairs(oldData.points) do
				if self:getAppearanceConfigId(sId, true, true) == oldConfigId then
					refTable[sId] = 0
				end
			end
		end

		refTable[slotId] = configId
	end
end

function ClientSimpleVirtualPlayer:setAppearanceSimple(refTable, configId, isApply, slotId)
	if isApply then
		refTable[slotId] = configId
	elseif refTable[slotId] == configId then
		refTable[slotId] = 0
	end
end

function ClientSimpleVirtualPlayer:cancelAppearanceBySlotWithOccupy(refTable, slotId, force)
	local clearValue = force and 0 or nil
	local configId = refTable[slotId]

	if not configId or configId == 0 then
		refTable[slotId] = clearValue

		return
	end

	local data = getAppearanceData(configId)

	if data.points and #data.points > 0 then
		for _, sId in ipairs(data.points) do
			if refTable[sId] == configId then
				refTable[sId] = clearValue
			end
		end
	else
		refTable[slotId] = clearValue
	end
end

function ClientSimpleVirtualPlayer:cancelCustomShowPreview(slotId, force)
	self:cancelAppearanceBySlotWithOccupy(self.customShowPreview, slotId, force)
	self:notifyAppearanceEdited()
end

function ClientSimpleVirtualPlayer:cancelCustomShow(slotId, force)
	self:cancelAppearanceBySlotWithOccupy(self.customShow, slotId, force)
	self:cancelAppearanceBySlotWithOccupy(self.customShowPreview, slotId, force)
	self:notifyAppearanceEdited()
end

function ClientSimpleVirtualPlayer:notifyAppearanceEdited()
	if self.onAppearanceEdited then
		self.onAppearanceEdited()
	end
end

return ClientSimpleVirtualPlayer
