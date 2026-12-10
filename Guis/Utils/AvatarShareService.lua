-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Utils\\AvatarShareService.lua

local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local AppearanceMakeupAuthorization = require("Common.Utils.AppearanceMakeupAuthorization")
local GlobalData = require("Core.Client.GlobalData")
local TimerManager = require("Core.Timer.TimerManager")
local ServiceUtils = require("Common.Utils.ServiceUtils")
local ClientUtils = require("Utils.ClientUtils")
local ClientModelUtils = require("Utils.ClientModelUtils")
local AppearanceEffectUtils = require("Utils.AppearanceEffectUtils")
local UIConst = require("Const.UIConst")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local AppearancePointEnum = require("Data.appearance_point_enum")
local Utils = require("Common.Utils.Utils")
local ItemUtils = require("Common.Utils.ItemUtils")
local json = require("json")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarHairSuitData = require("Data.avatar_hair_suit_data")
local AppearanceMakeupPresetData = require("Data.appearance_makeup_preset_data")
local AppearanceData = require("Data.appearance_data")
local md5 = require("md5")
local avatarMgr = pg.global.avatarMgr
local AvatarShareService = {}

AvatarShareService.SHARE_TYPE = {
	HAIR = "hair",
	CLOTHES = "clothes",
	FACE = "face"
}

local UPLOAD_VERIFY_MAX_RETRY = 5
local UPLOAD_VERIFY_INTERVAL = 0.5
local BUILD_SHARE_ID_MAX_RETRY = 10
local SHARE_ID_PATTERN = ".-%-face%-.-"
local SHORT_SHARE_ID_LEN = 16
local SHORT_SHARE_ID_PATTERN = "^[0-9A-F]+$"
local shareIdSeq = 0
local lastPreviewShareType = AvatarShareService.SHARE_TYPE.FACE
local originClothesSnapshot, originFaceImportSnapshot
local CLOTHES_SHARE_LOG = "[ClothesShare]"

local function logClothesShare(fmt, ...)
	if select("#", ...) > 0 then
		print(string.format("%s %s", CLOTHES_SHARE_LOG, string.format(fmt, ...)))
	else
		print(CLOTHES_SHARE_LOG .. " " .. tostring(fmt))
	end
end

local function summarizeStainUnit(stainUnit)
	if not stainUnit then
		return "nil"
	end

	local stainKeys = 0
	local decalKeys = 0

	if stainUnit.stainMatMap then
		for _ in pairs(stainUnit.stainMatMap) do
			stainKeys = stainKeys + 1
		end
	end

	if stainUnit.decalMatMap then
		for _ in pairs(stainUnit.decalMatMap) do
			decalKeys = decalKeys + 1
		end
	end

	return string.format("stainKeys=%d decalKeys=%d empty=%s", stainKeys, decalKeys, tostring(stainKeys == 0 and decalKeys == 0))
end

local function describePresetUnit(presetUnit)
	if presetUnit == nil then
		return "nil"
	end

	if presetUnit == false then
		return "false"
	end

	if presetUnit == true then
		return "true"
	end

	local rawOk, rawTable = pcall(function()
		return presetUnit.getRawTable and presetUnit:getRawTable() or presetUnit
	end)

	if not rawOk or not rawTable then
		return "invalid"
	end

	return string.format("isChange=%s stainMapEmpty=%s decalMapEmpty=%s", tostring(rawTable.isChange), tostring(string.isNilOrEmpty(rawTable.stainMatMap)), tostring(string.isNilOrEmpty(rawTable.decalMatMap)))
end

local function getShareType(customData)
	if not customData then
		return AvatarShareService.SHARE_TYPE.FACE
	end

	return customData.shareType or AvatarShareService.SHARE_TYPE.FACE
end

local function packHairCustomInfo(hairCustomStr)
	if string.isNilOrEmpty(hairCustomStr) then
		return nil
	end

	return compressToStr(hairCustomStr)
end

local function parseMakeupSuitIdFromAvatarConfig(avatarConfigCompressed)
	if string.isNilOrEmpty(avatarConfigCompressed) then
		return -1
	end

	local ok, configStr = pcall(decompressFromStr, avatarConfigCompressed)

	if not ok or string.isNilOrEmpty(configStr) then
		return -1
	end

	local decodeOk, config = pcall(json.decode, configStr)

	if not decodeOk or type(config) ~= "table" then
		return -1
	end

	local suitId = tonumber(config.makeupSuitId)

	if suitId and suitId > 0 then
		return suitId
	end

	return -1
end

local function getImportTargetTemplateId()
	local _, entity = AvatarShareService.getAvatarContext()

	if entity and entity.templateId then
		return entity.templateId
	end

	if pg.me then
		return pg.me.templateId
	end

	return nil
end

function AvatarShareService.validateFaceImportPreconditions(customData)
	if not customData or not customData.avatarConfig then
		return false, "INVALID_ID"
	end

	local targetTemplateId = getImportTargetTemplateId()

	if targetTemplateId and customData.templateId and targetTemplateId ~= customData.templateId then
		return false, "INVALID_TEMPLATE_ID"
	end

	local suitId = parseMakeupSuitIdFromAvatarConfig(customData.avatarConfig)

	if not pg.me then
		if suitId > 0 then
			return false, "APPEARANCE_PAY_FAIL"
		end

		return true
	end

	return true
end

function AvatarShareService.validateHairImportPreconditions(customData)
	if not customData or not customData.hairData or not customData.hairData.customShow then
		return false, "INVALID_ID"
	end

	local targetTemplateId = getImportTargetTemplateId()

	if targetTemplateId and customData.templateId and targetTemplateId ~= customData.templateId then
		return false, "INVALID_TEMPLATE_ID"
	end

	local hairSuitId = tonumber(customData.hairSuitId)

	if (not hairSuitId or hairSuitId <= 0) and customData.hairData.customShow then
		hairSuitId = LuaUIUtils.tryGetHairSuitId(customData.hairData.customShow)
	end

	if not hairSuitId or hairSuitId <= 0 then
		return false, "INVALID_ID"
	end

	if not pg.me then
		local hairSuitInfo = AvatarHairSuitData[hairSuitId]

		if not hairSuitInfo or hairSuitInfo.preview ~= 1 then
			return false, "APPEARANCE_HAIR_NOT_OWNED"
		end

		return true
	end

	if not AppearanceOwnershipUtils.canCustomize(pg.me, hairSuitId) then
		return false, "APPEARANCE_TEMPORARY_DIY_FORBIDDEN"
	end

	if not LuaUIUtils.isHairSuitClaimed(pg.me, hairSuitId) then
		return false, "APPEARANCE_HAIR_NOT_OWNED"
	end

	return true
end

local function deepCopyStainUnit(stainUnit)
	if not stainUnit then
		return {
			stainMatMap = {},
			decalMatMap = {}
		}
	end

	return {
		stainMatMap = Utils.deepCopyTable(stainUnit.stainMatMap or {}),
		decalMatMap = Utils.deepCopyTable(stainUnit.decalMatMap or {})
	}
end

local function buildUnitDesignWrapper(rawTable)
	return {
		getRawTable = function()
			return rawTable
		end
	}
end

local function isStainUnitEmpty(stainUnit)
	if not stainUnit then
		return true
	end

	local stainMap = stainUnit.stainMatMap
	local decalMap = stainUnit.decalMatMap

	return (not stainMap or not next(stainMap)) and (not decalMap or not next(decalMap))
end

local function getClothesDesignUnit(slotId)
	local _, entity = AvatarShareService.getAvatarContext()

	if entity and entity.curShow and entity.curShow.clothesDesigns then
		local unit = entity.curShow.clothesDesigns[slotId]

		if unit then
			return unit
		end
	end

	if pg.me and pg.me.curShow and pg.me.curShow.clothesDesigns then
		return pg.me.curShow.clothesDesigns[slotId]
	end

	return nil
end

local function captureClothesDesignRaw(slotId)
	local unit = getClothesDesignUnit(slotId)

	if not unit then
		return nil
	end

	local rawOk, rawTable = pcall(function()
		return unit:getRawTable()
	end)

	if rawOk and rawTable then
		return Utils.deepCopyTable(rawTable)
	end

	return nil
end

local function rawTableHasStain(raw)
	if not raw then
		return false
	end

	if raw.isChange == false then
		return false
	end

	if not string.isNilOrEmpty(raw.stainMatMap) then
		local ok, stainMap = pcall(function()
			return string.toTable(decompressFromStr(raw.stainMatMap))
		end)

		if ok and stainMap and next(stainMap) then
			return true
		end
	end

	if not string.isNilOrEmpty(raw.decalMatMap) then
		local ok, decalMap = pcall(function()
			return string.toTable(decompressFromStr(raw.decalMatMap))
		end)

		if ok and decalMap and next(decalMap) then
			return true
		end
	end

	return false
end

local function entityHadAppliedClothesStain(snapshot)
	if not snapshot then
		return false
	end

	if rawTableHasStain(snapshot.entityUnitRaw) then
		return true
	end

	local clothId = snapshot.clothId
	local appUnit = pg.me and pg.me.appearanceInfo and pg.me.appearanceInfo[clothId]

	return appUnit ~= nil and (appUnit.designIndex or 0) > 0
end

local function snapshotHadPriorStain(snapshot)
	if not snapshot then
		logClothesShare("snapshotHadPriorStain snapshot=nil -> false")

		return false
	end

	if snapshot.hadPriorStain ~= nil then
		logClothesShare("snapshotHadPriorStain cached=%s designIndex=%s entityRaw=%s workshop=%s", tostring(snapshot.hadPriorStain), tostring(pg.me and pg.me.appearanceInfo and pg.me.appearanceInfo[snapshot.clothId] and pg.me.appearanceInfo[snapshot.clothId].designIndex), tostring(snapshot.entityUnitRaw ~= nil), summarizeStainUnit(snapshot.workshopCurUnit))

		return snapshot.hadPriorStain
	end

	local hadApplied = entityHadAppliedClothesStain(snapshot)

	logClothesShare("snapshotHadPriorStain entityApplied=%s workshop=%s (workshop模板不计入)", tostring(hadApplied), summarizeStainUnit(snapshot.workshopCurUnit))

	return hadApplied
end

local function buildCurUnitFromPresetUnit(presetUnit)
	local curUnit = {
		stainMatMap = {},
		decalMatMap = {}
	}

	if not presetUnit or presetUnit == false or presetUnit == true then
		return curUnit
	end

	local rawTable = presetUnit.getRawTable and presetUnit:getRawTable() or presetUnit

	if rawTable and not string.isNilOrEmpty(rawTable.stainMatMap) then
		curUnit.stainMatMap = string.toTable(decompressFromStr(rawTable.stainMatMap))
	end

	if rawTable and not string.isNilOrEmpty(rawTable.decalMatMap) then
		curUnit.decalMatMap = string.toTable(decompressFromStr(rawTable.decalMatMap))
	end

	return curUnit
end

local function buildUnitDesignFromStainUnit(stainUnit)
	if isStainUnitEmpty(stainUnit) then
		return buildUnitDesignWrapper({
			decalMatMap = "",
			name = "",
			stainMatMap = "",
			isChange = false
		})
	end

	local raw = {
		name = "",
		isChange = true,
		stainMatMap = compressToStr(table.tostring(stainUnit.stainMatMap or {})),
		decalMatMap = compressToStr(table.tostring(stainUnit.decalMatMap or {}))
	}

	return buildUnitDesignWrapper(raw)
end

local function buildUnitDesignFromRawTable(rawTable)
	if not rawTable then
		return nil
	end

	return buildUnitDesignWrapper(Utils.deepCopyTable(rawTable))
end

local function getWorkShopCostumeStainCtrl()
	local stainCtrl = pg.global.ui and pg.global.ui.workShopCostumeStain

	if not stainCtrl or not stainCtrl.view or not stainCtrl.model then
		return nil
	end

	return stainCtrl
end

local function getWorkShopCostumeStainModel()
	local stainCtrl = getWorkShopCostumeStainCtrl()

	return stainCtrl and stainCtrl.model or nil
end

local function refreshClothesStainEditorUI(customData)
	local stainCtrl = getWorkShopCostumeStainCtrl()

	if not stainCtrl then
		return
	end

	local model = stainCtrl.model

	if model.clothId ~= customData.clothId then
		return
	end

	local stainUnit = deepCopyStainUnit(customData.stainUnit)

	table.clear(model.curUnit)
	table.merge(model.curUnit, stainUnit)

	if model.curUnit.stainMatMap == nil then
		model.curUnit.stainMatMap = {}
	end

	if model.curUnit.decalMatMap == nil then
		model.curUnit.decalMatMap = {}
	end

	if stainCtrl.onRefreshAreaView then
		stainCtrl:onRefreshAreaView()
	elseif stainCtrl.colorPick and stainCtrl.colorPick.resetColorPick then
		stainCtrl.colorPick:resetColorPick()
	end

	if stainCtrl.refreshConsume then
		stainCtrl:refreshConsume()
	end
end

local function applyClothStainToEntity(entity, slotId, unit)
	if not entity or not entity.eModel or not unit then
		logClothesShare("applyClothStainToEntity skip entity=%s unit=%s slotId=%s", tostring(entity ~= nil), tostring(unit ~= nil), tostring(slotId))

		return
	end

	local rawTable = unit.getRawTable and unit:getRawTable() or unit

	logClothesShare("applyClothStainToEntity slotId=%s %s modelShaderView=%s shaderView=%s sameView=%s", tostring(slotId), describePresetUnit(unit), tostring(entity.eModel.modelShaderView ~= nil), tostring(entity.eModel.shaderView ~= nil), tostring(entity.eModel.shaderView == entity.eModel.modelShaderView))
	ClientModelUtils.applyClothStainInfo(entity, slotId, unit)

	local shaderView = entity.eModel.shaderView
	local modelShaderView = entity.eModel.modelShaderView

	if shaderView and shaderView ~= modelShaderView then
		if rawTable.isChange == false then
			logClothesShare("applyClothStainToEntity sync shaderView ApplyPreset Default1 slotId=%s", tostring(slotId))
			shaderView:ApplyPreset(slotId, "Default1")
		else
			logClothesShare("applyClothStainToEntity sync shaderView ApplyServerMatInfo slotId=%s", tostring(slotId))

			local unitData = ClientModelUtils.parseStainMatInfo(rawTable)

			shaderView:ApplyServerMatInfo(slotId, unitData)
		end
	end
end

local function applyClothStainPreviewDeferred(entity, slotId, unit, onComplete)
	if not entity or not entity.eModel then
		if onComplete then
			onComplete()
		end

		return
	end

	local modelView = entity.eModel.modelModelView

	local function applyNow()
		applyClothStainToEntity(entity, slotId, unit)

		if onComplete then
			onComplete()
		end
	end

	if modelView.partModel:IsPartModelLoaded(slotId) then
		applyNow()

		return
	end

	local prevCallback = entity.modelPartModelAllLoaded

	function entity.modelPartModelAllLoaded()
		if prevCallback then
			prevCallback()
		end

		applyNow()

		entity.modelPartModelAllLoaded = prevCallback
	end
end

local function restoreClothesInitialPreset(entity, slotId, clothId, onComplete)
	logClothesShare("restoreClothesInitialPreset enter slotId=%s clothId=%s entity=%s", tostring(slotId), tostring(clothId), tostring(entity ~= nil))

	if not entity or not entity.eModel then
		logClothesShare("restoreClothesInitialPreset skip: entity/eModel invalid")

		if onComplete then
			onComplete()
		end

		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	local function applyNow()
		local appUnit = pg.me and pg.me.appearanceInfo and pg.me.appearanceInfo[clothId]
		local designIndex = appUnit and appUnit.designIndex or 0
		local designListLen = appUnit and appUnit.designList and #appUnit.designList or 0

		logClothesShare("restoreClothesInitialPreset applyNow designIndex=%s designListLen=%d partLoaded=%s", tostring(designIndex), designListLen, tostring(entity.eModel.modelModelView.partModel:IsPartModelLoaded(slotId)))

		local presetUnit = AvatarUtils.applyClothesPreset(entity, slotId, clothId)

		logClothesShare("restoreClothesInitialPreset applyClothesPreset -> %s", describePresetUnit(presetUnit))

		if designIndex > 0 and presetUnit and presetUnit ~= false and presetUnit ~= true then
			applyClothStainToEntity(entity, slotId, presetUnit)
		elseif presetUnit == false then
			local modelView = entity.eModel.modelModelView

			if modelView and modelView.shaderView then
				modelView.shaderView:ApplyPreset(slotId, "Default1")
			end

			local shaderView = entity.eModel.shaderView

			if shaderView and (not modelView or shaderView ~= modelView.shaderView) then
				shaderView:ApplyPreset(slotId, "Default1")
			end

			logClothesShare("restoreClothesInitialPreset fallback ApplyPreset Default1")
		else
			logClothesShare("restoreClothesInitialPreset keep Default1, skip reapply designList[1] to shader")
		end

		local stainCtrl = getWorkShopCostumeStainCtrl()

		logClothesShare("restoreClothesInitialPreset stainCtrl=%s modelClothId=%s", tostring(stainCtrl ~= nil), stainCtrl and tostring(stainCtrl.model.clothId) or "nil")

		if stainCtrl and stainCtrl.model.clothId == clothId then
			table.clear(stainCtrl.model.curUnit)

			if designIndex > 0 then
				table.merge(stainCtrl.model.curUnit, buildCurUnitFromPresetUnit(presetUnit))
			else
				stainCtrl.model.curUnit.stainMatMap = {}
				stainCtrl.model.curUnit.decalMatMap = {}
			end

			logClothesShare("restoreClothesInitialPreset curUnit restored %s", summarizeStainUnit(stainCtrl.model.curUnit))
		end

		logClothesShare("restoreClothesInitialPreset applyNow done")

		if onComplete then
			onComplete()
		end
	end

	local modelView = entity.eModel.modelModelView

	if modelView and modelView.partModel:IsPartModelLoaded(slotId) then
		applyNow()

		return
	end

	logClothesShare("restoreClothesInitialPreset defer until part loaded slotId=%s", tostring(slotId))

	local prevCallback = entity.modelPartModelAllLoaded

	function entity.modelPartModelAllLoaded()
		logClothesShare("restoreClothesInitialPreset deferred callback fired slotId=%s", tostring(slotId))

		if prevCallback then
			prevCallback()
		end

		applyNow()

		entity.modelPartModelAllLoaded = prevCallback
	end
end

local function rollbackClothesPreview(entity)
	logClothesShare("rollbackClothesPreview enter entity=%s snapshot=%s", tostring(entity ~= nil), tostring(originClothesSnapshot ~= nil))

	if not entity or not originClothesSnapshot then
		logClothesShare("rollbackClothesPreview abort entity=%s snapshot=%s", tostring(entity ~= nil), tostring(originClothesSnapshot ~= nil))

		return
	end

	local snapshot = originClothesSnapshot
	local slotId = snapshot.slotId
	local stainCtrl = getWorkShopCostumeStainCtrl()
	local workshopUnit = snapshot.workshopCurUnit

	logClothesShare("rollbackClothesPreview slotId=%s clothId=%s workshop=%s entityRaw=%s stainCtrl=%s", tostring(slotId), tostring(snapshot.clothId), summarizeStainUnit(workshopUnit), tostring(snapshot.entityUnitRaw ~= nil), tostring(stainCtrl ~= nil))

	if workshopUnit and stainCtrl and snapshotHadPriorStain(snapshot) then
		local model = stainCtrl.model

		table.clear(model.curUnit)
		table.merge(model.curUnit, Utils.deepCopyTable(workshopUnit))
		logClothesShare("rollbackClothesPreview restored workshop curUnit %s", summarizeStainUnit(model.curUnit))
	end

	local function refreshEditorAfterRollback()
		if stainCtrl then
			if stainCtrl.onRefreshAreaView then
				stainCtrl:onRefreshAreaView()
			elseif stainCtrl.colorPick and stainCtrl.colorPick.resetColorPick then
				stainCtrl.colorPick:resetColorPick()
			end

			if stainCtrl.refreshConsume then
				stainCtrl:refreshConsume()
			end
		end
	end

	local function finishRollback()
		logClothesShare("rollbackClothesPreview finishRollback")
		refreshEditorAfterRollback()

		originClothesSnapshot = nil
	end

	local hadPrior = snapshotHadPriorStain(snapshot)

	logClothesShare("rollbackClothesPreview hadPriorStain=%s branch=%s", tostring(hadPrior), hadPrior and "restoreSnapshot" or "restoreInitialPreset")

	if not hadPrior then
		restoreClothesInitialPreset(entity, slotId, snapshot.clothId, finishRollback)

		return
	end

	local unitToApply

	if workshopUnit and not isStainUnitEmpty(workshopUnit) then
		unitToApply = buildUnitDesignFromStainUnit(workshopUnit)
	elseif snapshot.entityUnitRaw then
		unitToApply = buildUnitDesignFromRawTable(snapshot.entityUnitRaw)
	else
		unitToApply = getClothesDesignUnit(slotId)
	end

	if unitToApply then
		logClothesShare("rollbackClothesPreview branch restoreSnapshot unitToApply=%s", describePresetUnit(unitToApply))
		applyClothStainPreviewDeferred(entity, slotId, unitToApply, finishRollback)

		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local clothId = snapshot.clothId

	if clothId then
		logClothesShare("rollbackClothesPreview branch fallback restoreInitialPreset clothId=%s", tostring(clothId))
		restoreClothesInitialPreset(entity, slotId, clothId, finishRollback)

		return
	end

	logClothesShare("rollbackClothesPreview branch last resort ApplyPreset Default1")

	if entity.eModel then
		local shaderView = entity.eModel.modelShaderView or entity.eModel.shaderView

		if shaderView then
			shaderView:ApplyPreset(slotId, "Default1")
		end

		local liveShaderView = entity.eModel.shaderView

		if liveShaderView and liveShaderView ~= shaderView then
			liveShaderView:ApplyPreset(slotId, "Default1")
		end
	end

	finishRollback()
end

local function saveClothesOriginSnapshot(customData)
	originClothesSnapshot = nil

	if not customData then
		logClothesShare("saveClothesOriginSnapshot skip customData=nil")

		return
	end

	local _, entity = AvatarShareService.getAvatarContext()

	if not entity then
		logClothesShare("saveClothesOriginSnapshot skip entity=nil clothId=%s slotId=%s", tostring(customData.clothId), tostring(customData.slotId))

		return
	end

	local slotId = customData.slotId
	local snapshot = {
		slotId = slotId,
		clothId = customData.clothId,
		entityUnitRaw = captureClothesDesignRaw(slotId)
	}
	local workshopModel = getWorkShopCostumeStainModel()

	if workshopModel and workshopModel.clothId == customData.clothId then
		snapshot.workshopCurUnit = deepCopyStainUnit(workshopModel.curUnit)
	end

	snapshot.hadPriorStain = entityHadAppliedClothesStain(snapshot)
	originClothesSnapshot = snapshot

	logClothesShare("saveClothesOriginSnapshot clothId=%s slotId=%s designIndex=%s workshop=%s entityRaw=%s hadPriorStain=%s", tostring(snapshot.clothId), tostring(snapshot.slotId), tostring(pg.me and pg.me.appearanceInfo and pg.me.appearanceInfo[snapshot.clothId] and pg.me.appearanceInfo[snapshot.clothId].designIndex), summarizeStainUnit(snapshot.workshopCurUnit), tostring(snapshot.entityUnitRaw ~= nil), tostring(snapshot.hadPriorStain))
end

function AvatarShareService.validateClothesImportPreconditions(customData)
	if not customData or not customData.clothId or not customData.slotId or not customData.stainUnit then
		return false, "INVALID_ID"
	end

	local clothId = tonumber(customData.clothId)
	local slotId = tonumber(customData.slotId)

	if not clothId or clothId <= 0 or not slotId or slotId <= 0 then
		return false, "INVALID_ID"
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	if not AvatarUtils.isDyeingEnabled(clothId) then
		return false, "APPEARANCE_CLOTH_DYEING_NOT_VALID"
	end

	if not pg.me then
		return true
	end

	if not AppearanceOwnershipUtils.canCustomize(pg.me, clothId) then
		return false, "APPEARANCE_TEMPORARY_DIY_FORBIDDEN"
	end

	if pg.me.appearanceInfo[clothId] == nil then
		return false, "APPEARANCE_CLOTH_DYEING_NOT_OWNED"
	end

	if not pg.me.curShow or pg.me.curShow.customShow[slotId] ~= clothId then
		return false, "APPEARANCE_CLOTH_DYEING_NOT_VALID"
	end

	local workshopModel = getWorkShopCostumeStainModel()

	if not workshopModel or workshopModel.clothId ~= clothId then
		return false, "APPEARANCE_CLOTH_DYEING_NOT_VALID"
	end

	return true
end

function AvatarShareService.validateImportPreconditions(customData)
	if getShareType(customData) == AvatarShareService.SHARE_TYPE.HAIR then
		return AvatarShareService.validateHairImportPreconditions(customData)
	end

	if getShareType(customData) == AvatarShareService.SHARE_TYPE.CLOTHES then
		return AvatarShareService.validateClothesImportPreconditions(customData)
	end

	return AvatarShareService.validateFaceImportPreconditions(customData)
end

local function buildCurrentHairCurShow(avatarScene, presetKey)
	local curShow = {
		customShow = {},
		hairInfo = {}
	}

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = pg.me and avatarScene and (avatarScene:getCurHairPartId(avatarScene:getCurEntityId(), partId) or 0) or pg.game.avatar.hairSelection[partId]

		if not configId and avatarScene then
			configId = avatarScene:getCurHairPartId(presetKey, partId)
		end

		if configId then
			curShow.customShow[partId] = configId
		end

		if configId and configId ~= 0 then
			local hairCustomStr = pg.global.avatarMgr:GetHairCustomDataString(partId)

			if string.isNilOrEmpty(hairCustomStr) and not pg.me and pg.game.avatar.hairCustomData then
				hairCustomStr = pg.game.avatar.hairCustomData[partId]

				if hairCustomStr and hairCustomStr ~= "" then
					curShow.hairInfo[partId] = hairCustomStr
				end
			else
				curShow.hairInfo[partId] = packHairCustomInfo(hairCustomStr)
			end
		end
	end

	return curShow
end

local function buildCurShowFromHairData(hairData)
	return {
		customShow = hairData.customShow or {},
		hairInfo = hairData.hairInfo or {}
	}
end

local function getEntityHairCurShow(entity, avatarScene)
	if not entity then
		return nil
	end

	local presetKey = entity.avatarPresetKey

	if not presetKey and entity:hasEModelComponent(Const.COMPONENT_INDEX_MODEL) then
		presetKey = entity.eModel.modelModelViewModelInfo:GetPresetKey()
	end

	return buildCurrentHairCurShow(avatarScene, presetKey)
end

local function syncHairSelection(curShow)
	if not curShow or not curShow.customShow then
		return
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = curShow.customShow[partId]

		if configId then
			pg.game.avatar:updateHairSelection(partId, configId, "avatarShareRestore")
		end
	end
end

local function syncEntityHairPreview(entity, curShow)
	if not entity or not curShow or not curShow.customShow or not entity.setCustomShowPreview then
		return
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		entity:setCustomShowPreview(curShow.customShow[partId] or 0, true, partId)
	end
end

local function refreshWorkShopHairList(hairSuitId)
	if not hairSuitId then
		return
	end

	local workShopCtrl = pg.global.ui and pg.global.ui.workShopDesign

	if not workShopCtrl or not workShopCtrl.component then
		return
	end

	pg.game.avatar.optionSelectedData = {
		claimed = true,
		id = hairSuitId
	}
	workShopCtrl.component.selectedHairId = hairSuitId

	if workShopCtrl.component.refreshHairList then
		workShopCtrl.component:refreshHairList(hairSuitId)
	end
end

local function refreshAppearanceHairList(hairSuitId)
	if not hairSuitId then
		return
	end

	local appearanceCtrl = pg.global.ui and pg.global.ui.appearanceV2
	local playerComponent = appearanceCtrl and appearanceCtrl.components and appearanceCtrl.components.player
	local hairComponent = playerComponent and playerComponent.components and playerComponent.components.hair

	if not hairComponent or appearanceCtrl.curComponentName ~= "player" or playerComponent.curComponent ~= hairComponent then
		return
	end

	if hairComponent.refreshImportedHairSelection then
		hairComponent:refreshImportedHairSelection(hairSuitId)
	end
end

local function refreshHairEditorUI(hairSuitId)
	refreshWorkShopHairList(hairSuitId)
	refreshAppearanceHairList(hairSuitId)

	local avatarCtrl = pg.global.ui and pg.global.ui.avatar

	if not avatarCtrl or not avatarCtrl.components then
		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local hairComponent = avatarCtrl.components[AvatarUtils.AVATAR_TYPE.HAIR]

	if not hairComponent or not hairComponent.model then
		return
	end

	if hairSuitId and avatarCtrl.openData then
		avatarCtrl.openData.hairId = hairSuitId
	end

	if hairSuitId then
		hairComponent:sortConfig(hairSuitId)
	end

	if avatarCtrl.isDesignMode then
		local designType = avatarCtrl.openData and avatarCtrl.openData.designType or AvatarUtils.HAIR_DESIGN_TYPE.PRESET

		hairComponent.selectedGroupKey = hairComponent.model.HAIR_PART.WHOLE

		local firstDesignList = hairComponent.model:getHairFirstDesignList()

		for index, designInfo in ipairs(firstDesignList) do
			if designInfo.key == designType then
				avatarCtrl.firstDesignData = designInfo

				local res, btn = avatarCtrl.view.firstDesignUList:TryGetChildAt(index - 1)

				if res then
					btn:OnClickSimulate()

					break
				end

				hairComponent:onFirstDesignSelected(designInfo)

				break
			end
		end
	else
		hairComponent.selectedGroupKey = hairComponent.model.HAIR_PART.WHOLE
		hairComponent.selectedHairOp = AvatarUtils.HAIR_DESIGN_TYPE.PRESET

		hairComponent:refreshComponent()
	end

	avatarCtrl:refreshButtonState()
end

local function isTargetHairPartsLoaded(modelView, curShow)
	if not modelView or not curShow or not curShow.customShow then
		return false
	end

	local partModelInfo = modelView.modelInfo and modelView.modelInfo.partModelInfo

	if not partModelInfo then
		return false
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = curShow.customShow[partId]

		if configId and configId ~= 0 then
			local configData = AppearanceData[configId]
			local expectedResId = configData and configData.res

			if not string.isNilOrEmpty(expectedResId) then
				if partModelInfo:GetPartResId(partId) ~= expectedResId then
					return false
				end

				if not modelView.partModel:IsPartModelLoaded(partId) then
					return false
				end
			end
		end
	end

	return true
end

local function applyEntityHairCustomDataDeferred(entity, curShow, onComplete)
	if not entity or not curShow or not entity.eModel then
		if onComplete then
			onComplete()
		end

		return
	end

	entity.avatarHairRestoreGeneration = (entity.avatarHairRestoreGeneration or 0) + 1

	local restoreGeneration = entity.avatarHairRestoreGeneration
	local modelView = entity.eModel.modelModelView
	local applied = false

	local function applyAllHairCustomData()
		if applied or entity.avatarHairRestoreGeneration ~= restoreGeneration then
			return
		end

		applied = true

		avatarMgr:SetAvatarInstance(entity.eModel)

		local hairSuitId = LuaUIUtils.tryGetHairSuitId(curShow.customShow)
		local hairSuitInfo = hairSuitId and AvatarHairSuitData[hairSuitId]
		local hairAssetId = hairSuitInfo and hairSuitInfo.assetId

		if hairAssetId then
			avatarMgr.avatarHair:SetAssetIdAndLoad(hairAssetId)
		end

		for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
			local configId = curShow.customShow and curShow.customShow[partId]

			if configId and configId ~= 0 then
				ClientModelUtils.applyHairCustomData(entity, curShow, partId)
			else
				modelView.modelInfo:ParseHairCustomData(partId, "")
				modelView.modelInfo:ProcessHairCustomData(partId)
			end
		end

		if hairAssetId and modelView.modelInfo.hairCustomDataDic then
			for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
				local ok, hairCustomData = pcall(function()
					return modelView.modelInfo.hairCustomDataDic[partId]
				end)

				if ok and hairCustomData then
					hairCustomData.assetId = hairAssetId

					modelView.modelInfo:ProcessHairCustomData(partId)

					if modelView.partModel:IsPartModelLoaded(partId) then
						modelView:ApplyHairCustomData(partId)
					end
				end
			end

			avatarMgr.avatarHair:SetAssetIdAndLoad(hairAssetId)
		end

		avatarMgr.avatarHair:InitColors()

		if onComplete then
			onComplete()
		end
	end

	local prevCallback = entity.modelPartModelAllLoaded
	local modelLoadedCallback
	local callbackInvoked = false

	function modelLoadedCallback()
		if callbackInvoked then
			return
		end

		callbackInvoked = true

		if entity.modelPartModelAllLoaded == modelLoadedCallback then
			entity.modelPartModelAllLoaded = prevCallback
		end

		applyAllHairCustomData()

		if prevCallback then
			prevCallback()
		end
	end

	entity.modelPartModelAllLoaded = modelLoadedCallback

	return modelLoadedCallback, restoreGeneration
end

local function resolveHairSuitIdFromCustomData(customData)
	if not customData then
		return nil
	end

	local hairSuitId = tonumber(customData.hairSuitId)

	if (not hairSuitId or hairSuitId <= 0) and customData.hairData and customData.hairData.customShow then
		hairSuitId = LuaUIUtils.tryGetHairSuitId(customData.hairData.customShow)
	end

	return hairSuitId
end

local function restoreEntityHair(entity, curShow, onComplete)
	if not entity or not curShow then
		if onComplete then
			onComplete()
		end

		return
	end

	avatarMgr:SetAvatarInstance(entity.eModel)

	local hairSuitId = LuaUIUtils.tryGetHairSuitId(curShow.customShow)
	local hairSuitInfo = hairSuitId and AvatarHairSuitData[hairSuitId]
	local hairAssetId = hairSuitInfo and hairSuitInfo.assetId
	local param = {}
	local modelView = entity.eModel.modelModelView
	local partModelInfo = entity.eModel.modelModelViewPartModelInfo

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = curShow.customShow[partId]

		AppearanceEffectUtils.setAppearance(entity, partId, configId)

		if configId then
			pg.game.avatar:updateHairSelection(partId, configId, "avatarShareRestore")
		end

		local configData = configId and AppearanceData[configId]

		if configData and configData.res then
			table.insert(param, {
				isApply = true,
				resId = configData.res,
				partId = partId
			})
		else
			local resId = partModelInfo:GetPartResId(partId)

			if not string.isNilOrEmpty(resId) then
				table.insert(param, {
					isApply = false,
					resId = resId
				})
			end
		end
	end

	if hairAssetId then
		avatarMgr.avatarHair:OnHairSuitChanged(nil, hairAssetId)
	end

	syncEntityHairPreview(entity, curShow)
	syncHairSelection(curShow)

	local modelLoadedCallback, restoreGeneration = applyEntityHairCustomDataDeferred(entity, curShow, onComplete)
	local avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	modelView.forceLoadPart = true

	if avatarScene and avatarScene:getCurEntity() == entity then
		param.entityId = avatarScene:getCurEntityId()

		avatarScene:changeHair(param)
	else
		require("Guis.Utils.AvatarUtils").cancelHairTie()

		for _, info in ipairs(param) do
			if info.isApply then
				partModelInfo:ModifyPartItem(info.resId, {
					info.partId
				})
			else
				partModelInfo:RemovePartItem(info.resId)
			end
		end

		ClientModelUtils.refreshModels(entity, modelView)
	end

	modelView.forceLoadPart = false

	TimerManager.addNextFrameCb(function()
		if entity.avatarHairRestoreGeneration == restoreGeneration and isTargetHairPartsLoaded(modelView, curShow) and modelLoadedCallback then
			modelLoadedCallback()
		end
	end)
end

function AvatarShareService.restoreHairData(entity, hairData, onComplete)
	if not entity or not hairData then
		if onComplete then
			onComplete()
		end

		return false
	end

	local curShow = {
		customShow = {},
		hairInfo = {}
	}

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		curShow.customShow[partId] = hairData.customShow and hairData.customShow[partId]
		curShow.hairInfo[partId] = hairData.hairInfo and hairData.hairInfo[partId]
	end

	restoreEntityHair(entity, curShow, onComplete)

	return true
end

local function refreshFacePreviewModelInfo(modelInfo)
	local partModelInfo = modelInfo.partModelInfo
	local clothesBySlot, clothesByRes = {}, {}

	for slotId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		local resId = partModelInfo:GetPartResId(slotId)

		clothesBySlot[slotId] = resId

		if not string.isNilOrEmpty(resId) then
			local item = clothesByRes[resId]

			if not item then
				item = {
					slots = {}
				}
				clothesByRes[resId] = item
			end

			table.insert(item.slots, slotId)
		end
	end

	for resId, part in pairs(partModelInfo.res2Items) do
		local item = clothesByRes[resId]

		if item then
			item.isAvatarWearPart = part.isAvatarWearPart
		end
	end

	modelInfo:ParseToModelInfo()

	local clothesChanged = false

	for slotId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
		if partModelInfo:GetPartResId(slotId) ~= clothesBySlot[slotId] then
			clothesChanged = true

			break
		end
	end

	if clothesChanged then
		for slotId = AppearancePointEnum.Coat, AppearancePointEnum.Cloak do
			local resId = partModelInfo:GetPartResId(slotId)

			if not string.isNilOrEmpty(resId) then
				partModelInfo:RemovePartItem(resId)
			end
		end

		for resId, item in pairs(clothesByRes) do
			partModelInfo:ModifyPartItem(resId, item.slots)
		end

		for resId, part in pairs(partModelInfo.res2Items) do
			local item = clothesByRes[resId]

			if item and item.isAvatarWearPart ~= nil then
				part.isAvatarWearPart = item.isAvatarWearPart
			end
		end
	end
end

local function applyConfigToEntity(entity, avatarConfig, presetKey, keepHair, hairCurShow)
	avatarMgr:SetAvatarInstance(entity.eModel)
	avatarMgr.avatarMakeup:ResetMakeupVisualStateBeforeImport()

	local modelView = entity.eModel.modelModelView

	if presetKey then
		modelView.modelInfo:ParseAvatarRuntimeData(presetKey)
	end

	modelView.modelInfo:ParseCustomData(avatarConfig)
	modelView.modelInfo:ApplyCustomPartAssetIds()
	modelView.modelInfo:ProcessCustomData()
	refreshFacePreviewModelInfo(modelView.modelInfo)
	avatarMgr:SetAvatarInstance(entity.eModel)
	avatarMgr:InitAvatarPart()
	avatarMgr.avatarMakeup:ClearPreviewDecal()

	modelView.forceLoadPart = true

	ClientModelUtils.refreshModels(entity, modelView)
	modelView:RefreshDecal()
	modelView:RefreshMakeup()

	modelView.forceLoadPart = false

	if keepHair then
		local avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

		restoreEntityHair(entity, hairCurShow or getEntityHairCurShow(entity, avatarScene))
	end

	local bodySize = modelView.modelInfo:GetBodySize()

	entity:setModelScale(ClientConst.MODEL_SCALE_KEY.AVATAR, bodySize)
end

local function openImportEditor(customData, callback)
	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local avatarScene, entity = AvatarShareService.getAvatarContext()
	local player = pg.me

	if not avatarScene or not entity then
		if callback then
			callback(false)
		end

		return
	end

	local isHair = getShareType(customData) == AvatarShareService.SHARE_TYPE.HAIR
	local avatarType = isHair and AvatarUtils.AVATAR_TYPE.HAIR or AvatarUtils.AVATAR_TYPE.FACE
	local hairSuitId = isHair and resolveHairSuitIdFromCustomData(customData) or nil
	local editorOpenData, faceSnapshot

	local function finish()
		local avatarCtrl = pg.global.ui.avatar

		if pg.me ~= player or avatarScene.expire or pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE) ~= avatarScene or avatarScene:getCurEntity() ~= entity or not avatarCtrl or not avatarCtrl:checkUIOpen() or avatarCtrl.openData ~= editorOpenData or faceSnapshot and originFaceImportSnapshot ~= faceSnapshot then
			if callback then
				callback(false)
			end

			return
		end

		if avatarCtrl.avatarType ~= avatarType then
			avatarCtrl:switchComponent(avatarType)
		end

		if isHair then
			avatarCtrl.openData.preserveHairDesignBaseline = true

			refreshHairEditorUI(hairSuitId)
		else
			entity.avatarConfig = customData.avatarConfig

			if originFaceImportSnapshot == faceSnapshot then
				originFaceImportSnapshot = nil
			end
		end

		avatarCtrl:refreshButtonState()
		avatarScene:setAvatarCameraModeCloseHead()

		if callback then
			callback(true)
		end
	end

	local avatarCtrl = pg.global.ui.avatar

	if player and not isHair then
		faceSnapshot = originFaceImportSnapshot

		if not faceSnapshot or faceSnapshot.scene ~= avatarScene or faceSnapshot.entity ~= entity or faceSnapshot.player ~= player or faceSnapshot.importAvatarConfig ~= customData.avatarConfig or faceSnapshot.owner ~= avatarCtrl or avatarCtrl and faceSnapshot.ownerOpenData ~= avatarCtrl.openData then
			if callback then
				callback(false)
			end

			return
		end
	end

	if avatarCtrl and avatarCtrl:checkUIOpen() and (not player or avatarCtrl.openData.isDesignMode and avatarCtrl.openData.avatarType == avatarType) then
		editorOpenData = avatarCtrl.openData

		finish()

		return
	end

	if avatarCtrl and avatarCtrl:checkUIOpen() then
		avatarCtrl:closeImmediately()
	end

	editorOpenData = {
		isDesignMode = player ~= nil,
		presetKey = avatarScene:getCurEntityId(),
		avatarType = avatarType,
		designType = isHair and AvatarUtils.HAIR_DESIGN_TYPE.COLOR or AvatarUtils.DESIGN_TYPE.FACE,
		hairId = hairSuitId,
		preserveHairDesignBaseline = isHair,
		appearancePresetInitialAvatarConfig = faceSnapshot and faceSnapshot.avatarConfig or nil
	}

	pg.global.ui:open(UIConst.UI_ID_AVATAR, editorOpenData, finish)
end

function AvatarShareService.commitHairImport(customData, callback)
	openImportEditor(customData, callback)
end

function AvatarShareService.commitClothesImport(customData, callback)
	refreshClothesStainEditorUI(customData)

	originClothesSnapshot = nil

	if callback then
		callback(true)
	end
end

function AvatarShareService.commitImport(customData, callback)
	if getShareType(customData) == AvatarShareService.SHARE_TYPE.HAIR then
		AvatarShareService.commitHairImport(customData, callback)

		return
	end

	if getShareType(customData) == AvatarShareService.SHARE_TYPE.CLOTHES then
		AvatarShareService.commitClothesImport(customData, callback)

		return
	end

	openImportEditor(customData, callback)
end

function AvatarShareService.isShareId(id)
	return not string.isNilOrEmpty(id) and (string.len(id) == SHORT_SHARE_ID_LEN and string.match(id, SHORT_SHARE_ID_PATTERN) ~= nil or string.match(id, SHARE_ID_PATTERN) ~= nil)
end

function AvatarShareService.buildShareId()
	shareIdSeq = shareIdSeq + 1

	local seed = string.format("%s|%s|%s|%s|%s|%s", GlobalData.UserName or "", pg.me and pg.me.uid or "", os.time(), os.clock(), shareIdSeq, tostring({}))

	return string.upper(string.sub(md5.sumhexa(seed), 1, 16))
end

function AvatarShareService.buildUniqueShareId(callback, retryCount)
	retryCount = retryCount or 0

	local id = AvatarShareService.buildShareId()

	ServiceUtils.kvServiceFind(id, function(status, response)
		if status.status and not string.isNilOrEmpty(response.value) then
			if retryCount < BUILD_SHARE_ID_MAX_RETRY then
				AvatarShareService.buildUniqueShareId(callback, retryCount + 1)
			elseif callback then
				callback(nil)
			end

			return
		end

		if callback then
			callback(id)
		end
	end)
end

function AvatarShareService.encodeFaceData(entity)
	if not entity or not entity.eModel then
		return nil, "INVALID_ID"
	end

	local modelView = entity.eModel.modelModelView

	if not modelView or not modelView.modelInfo then
		return nil, "INVALID_ID"
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	avatarMgr:SetAvatarInstance(entity.eModel)

	local templateId = modelView.modelInfo:GetTemplateId()
	local raw = AvatarUtils.getCustomDataStringForSave()
	local avatarConfig = compressToStr(raw)
	local basePresetKey = AvatarUtils.getBasePresetKeyFromAvatarConfig(avatarConfig, templateId)

	if basePresetKey then
		local config = json.decode(raw)

		config.presetKey = basePresetKey
		avatarConfig = compressToStr(json.encode(config))
	end

	local customData = {
		shareType = AvatarShareService.SHARE_TYPE.FACE,
		templateId = templateId,
		presetKey = basePresetKey or modelView.modelInfo:GetPresetKey(),
		avatarConfig = avatarConfig
	}

	return customData
end

function AvatarShareService.encodeHairData(entity, avatarScene, presetKey)
	if not entity or not entity.eModel or not avatarScene or not presetKey then
		return nil, "INVALID_ID"
	end

	local modelView = entity.eModel.modelModelView

	if not modelView or not modelView.modelInfo then
		return nil, "INVALID_ID"
	end

	local hairData = {
		customShow = {},
		hairInfo = {}
	}

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = avatarScene:getCurHairPartId(presetKey, partId)

		if configId then
			hairData.customShow[partId] = configId

			if configId ~= 0 then
				local hairCustomStr = avatarMgr:GetHairCustomDataString(partId)
				local packedInfo = packHairCustomInfo(hairCustomStr)

				if packedInfo then
					hairData.hairInfo[partId] = packedInfo
				end
			end
		end
	end

	local hairSuitId = avatarScene:getCurHairSuitId(presetKey)

	hairSuitId = hairSuitId or LuaUIUtils.tryGetHairSuitId(hairData.customShow)

	if not hairSuitId then
		return nil, "INVALID_ID"
	end

	return {
		shareType = AvatarShareService.SHARE_TYPE.HAIR,
		templateId = modelView.modelInfo:GetTemplateId(),
		presetKey = presetKey,
		hairSuitId = hairSuitId,
		hairData = hairData
	}
end

function AvatarShareService.validateHairExportData(customData, avatarScene, entity, fillMissing)
	local function fail(reason, partId)
		print(string.format("[HairShare] export blocked suit=%s part=%s reason=%s", tostring(type(customData) == "table" and customData.hairSuitId), tostring(partId), tostring(reason)))

		return false, "FAILED"
	end

	local currentScene, currentEntity = AvatarShareService.getAvatarContext()

	if currentScene ~= avatarScene or currentEntity ~= entity or not entity or not entity.eModel then
		return fail("export_entity_changed")
	end

	local modelView = entity.eModel.modelModelView
	local modelInfo = modelView and modelView.modelInfo

	if not modelInfo or type(customData) ~= "table" or getShareType(customData) ~= AvatarShareService.SHARE_TYPE.HAIR or type(customData.hairData) ~= "table" or type(customData.hairData.customShow) ~= "table" or type(customData.hairData.hairInfo) ~= "table" then
		return fail("invalid_export_data")
	end

	local presetKey = modelInfo:GetPresetKey()

	if customData.presetKey ~= presetKey or customData.templateId ~= modelInfo:GetTemplateId() or customData.hairSuitId ~= avatarScene:getCurHairSuitId(presetKey) then
		return fail("export_appearance_changed")
	end

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		local configId = avatarScene:getCurHairPartId(presetKey, partId) or 0

		if (customData.hairData.customShow[partId] or 0) ~= configId then
			return fail("part_changed", partId)
		end

		local packedInfo = customData.hairData.hairInfo[partId]

		if packedInfo ~= nil and type(packedInfo) ~= "string" then
			return fail("invalid_hair_info", partId)
		end

		if configId ~= 0 then
			if not fillMissing and string.isNilOrEmpty(packedInfo) then
				return fail("export_snapshot_missing", partId)
			end

			local callOk, matches, validatedData, reason = pcall(function()
				local raw = string.isNilOrEmpty(packedInfo) and "" or decompressFromStr(packedInfo)

				return avatarMgr:TryValidateHairExportData(entity.eModel, partId, raw)
			end)

			if not callOk then
				return fail("validation_exception:" .. tostring(matches), partId)
			end

			if not matches then
				return fail(reason, partId)
			end

			if string.isNilOrEmpty(packedInfo) then
				customData.hairData.hairInfo[partId] = packHairCustomInfo(validatedData)
			end
		elseif not string.isNilOrEmpty(packedInfo) then
			return fail("empty_part_has_color", partId)
		end
	end

	return true
end

function AvatarShareService.encodeClothesData(clothId, slotId, curUnit)
	if not clothId or not slotId or not curUnit then
		return nil, "INVALID_ID"
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	if not AvatarUtils.isDyeingEnabled(clothId) then
		return nil, "APPEARANCE_CLOTH_DYEING_NOT_VALID"
	end

	return {
		shareType = AvatarShareService.SHARE_TYPE.CLOTHES,
		clothId = clothId,
		slotId = slotId,
		stainUnit = deepCopyStainUnit(curUnit)
	}
end

function AvatarShareService.serializePayload(customData)
	return compressToStr(table.tostring(customData))
end

function AvatarShareService.deserializePayload(payloadStr)
	if string.isNilOrEmpty(payloadStr) then
		return nil, "INVALID_ID"
	end

	local ok, customData = pcall(function()
		return string.toTable(decompressFromStr(payloadStr))
	end)

	if not ok or not customData then
		return nil, "INVALID_ID"
	end

	customData.shareType = customData.shareType or AvatarShareService.SHARE_TYPE.FACE

	if customData.shareType == AvatarShareService.SHARE_TYPE.HAIR then
		if not customData.hairData or not customData.hairData.customShow then
			return nil, "INVALID_ID"
		end
	elseif customData.shareType == AvatarShareService.SHARE_TYPE.CLOTHES then
		if not customData.clothId or not customData.slotId or not customData.stainUnit then
			return nil, "INVALID_ID"
		end
	elseif not customData.avatarConfig then
		return nil, "INVALID_ID"
	end

	return customData
end

function AvatarShareService.upload(id, payload, callback)
	if not pg.me then
		if callback then
			callback(false)
		end

		return
	end

	pg.me:serverMsg("RPC_CS_UploadAppearancePhoto", id, payload)
	AvatarShareService.verifyUpload(id, payload, 0, callback)
end

function AvatarShareService.verifyUpload(id, payload, retryCount, callback)
	ServiceUtils.kvServiceFind(id, function(status, response)
		if status.status and not string.isNilOrEmpty(response.value) then
			if callback then
				callback(true)
			end

			return
		end

		if retryCount < UPLOAD_VERIFY_MAX_RETRY then
			TimerManager.addTimer(UPLOAD_VERIFY_INTERVAL, function()
				AvatarShareService.verifyUpload(id, payload, retryCount + 1, callback)
			end)
		elseif callback then
			callback(false)
		end
	end)
end

function AvatarShareService.download(id, callback)
	if not AvatarShareService.isShareId(id) then
		if callback then
			callback(false, nil)
		end

		return
	end

	ServiceUtils.kvServiceFind(id, function(status, response)
		if status.status and not string.isNilOrEmpty(response.value) then
			if callback then
				callback(true, response.value)
			end
		elseif callback then
			callback(false, nil)
		end
	end)
end

function AvatarShareService.getAvatarContext()
	local avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	if not avatarScene then
		return nil, nil
	end

	return avatarScene, avatarScene:getCurEntity()
end

function AvatarShareService.saveOriginSnapshot(customData)
	originFaceImportSnapshot = nil

	if customData and getShareType(customData) == AvatarShareService.SHARE_TYPE.CLOTHES then
		saveClothesOriginSnapshot(customData)

		return
	end

	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not entity then
		return
	end

	local modelView = entity.eModel.modelModelView
	local presetKey = modelView.modelInfo:GetPresetKey()
	local capturedHairCurShow = buildCurrentHairCurShow(avatarScene, presetKey)
	local curShow = {
		customShow = {},
		hairInfo = {}
	}

	for partId = AppearancePointEnum.Fringe, AppearancePointEnum.Plait do
		curShow.customShow[partId] = capturedHairCurShow.customShow[partId]
		curShow.hairInfo[partId] = capturedHairCurShow.hairInfo[partId]
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	avatarMgr:SetAvatarInstance(entity.eModel)

	local avatarConfig = AvatarUtils.getCustomDataStringForSave()

	presetKey = AvatarUtils.getBasePresetKeyFromAvatarConfig(compressToStr(avatarConfig), entity.templateId) or presetKey

	pg.game.avatar:recordAppearance(presetKey, avatarConfig, curShow)

	if getShareType(customData) == AvatarShareService.SHARE_TYPE.FACE and type(avatarConfig) == "string" and avatarConfig ~= "" then
		local owner = pg.global.ui.avatar

		originFaceImportSnapshot = {
			scene = avatarScene,
			entity = entity,
			player = pg.me,
			owner = owner,
			ownerOpenData = owner and owner.openData,
			avatarConfig = compressToStr(avatarConfig),
			importAvatarConfig = customData and customData.avatarConfig
		}
	end
end

function AvatarShareService.applyFacePreview(customData)
	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not entity then
		return false, "INVALID_ID"
	end

	if entity.templateId ~= customData.templateId then
		return false, "INVALID_TEMPLATE_ID"
	end

	local snapshot = originFaceImportSnapshot

	if snapshot and snapshot.scene == avatarScene and snapshot.entity == entity and snapshot.player == pg.me and snapshot.importAvatarConfig == nil then
		snapshot.importAvatarConfig = customData.avatarConfig
	end

	local avatarConfig = decompressFromStr(customData.avatarConfig)
	local hairCurShow = getEntityHairCurShow(entity, avatarScene)
	local modelView = entity.eModel.modelModelView
	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local presetKey = AvatarUtils.getBasePresetKeyFromAvatarConfig(customData.avatarConfig, entity.templateId) or customData.presetKey

	if not presetKey or presetKey < 0 then
		presetKey = modelView.modelInfo:GetPresetKey()
	end

	applyConfigToEntity(entity, avatarConfig, presetKey, true, hairCurShow)

	entity.avatarConfig = customData.avatarConfig

	return true
end

function AvatarShareService.applyHairPreview(customData)
	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not entity then
		return false, "INVALID_ID"
	end

	if entity.templateId ~= customData.templateId then
		return false, "INVALID_TEMPLATE_ID"
	end

	avatarMgr:SetAvatarInstance(entity.eModel)

	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local avatarCtrl = pg.global.ui.avatar
	local inHairDesign = avatarCtrl and avatarCtrl:checkUIOpen() and avatarCtrl.openData.isDesignMode and avatarCtrl.openData.avatarType == AvatarUtils.AVATAR_TYPE.HAIR

	if pg.me and not inHairDesign then
		avatarScene.useAvatarHairCustomDataCache = avatarMgr:CacheCurrentAvatarHairCustomData()
	end

	local hairSuitId = resolveHairSuitIdFromCustomData(customData)
	local curShow = buildCurShowFromHairData(customData.hairData)

	restoreEntityHair(entity, curShow, function()
		refreshHairEditorUI(hairSuitId)
	end)

	return true
end

function AvatarShareService.applyClothesPreview(customData)
	local _, entity = AvatarShareService.getAvatarContext()

	logClothesShare("applyClothesPreview clothId=%s slotId=%s entity=%s stain=%s", tostring(customData and customData.clothId), tostring(customData and customData.slotId), tostring(entity ~= nil), summarizeStainUnit(customData and customData.stainUnit))

	if not entity then
		return false, "INVALID_ID"
	end

	local slotId = customData.slotId
	local unit = buildUnitDesignFromStainUnit(customData.stainUnit)

	applyClothStainPreviewDeferred(entity, slotId, unit, function()
		refreshClothesStainEditorUI(customData)
	end)
	refreshClothesStainEditorUI(customData)

	return true
end

function AvatarShareService.rollbackPreview()
	if lastPreviewShareType == AvatarShareService.SHARE_TYPE.FACE then
		originFaceImportSnapshot = nil
	end

	local _, entity = AvatarShareService.getAvatarContext()

	logClothesShare("rollbackPreview lastPreviewShareType=%s entity=%s clothesSnapshot=%s", tostring(lastPreviewShareType), tostring(entity ~= nil), tostring(originClothesSnapshot ~= nil))

	if not entity then
		logClothesShare("rollbackPreview abort entity=nil")

		return
	end

	if lastPreviewShareType == AvatarShareService.SHARE_TYPE.CLOTHES then
		rollbackClothesPreview(entity)

		return
	end

	if lastPreviewShareType == AvatarShareService.SHARE_TYPE.HAIR then
		if pg.game.avatar.originCurShow then
			local originHairSuitId = LuaUIUtils.tryGetHairSuitId(pg.game.avatar.originCurShow.customShow)

			restoreEntityHair(entity, pg.game.avatar.originCurShow, function()
				refreshHairEditorUI(originHairSuitId)
			end)
		end

		return
	end

	if not pg.game.avatar.originPresetKey then
		return
	end

	applyConfigToEntity(entity, pg.game.avatar.originAvatarConfig, pg.game.avatar.originPresetKey, true, pg.game.avatar.originCurShow)

	entity.avatarConfig = compressToStr(pg.game.avatar.originAvatarConfig)
end

function AvatarShareService.confirmImport(customData, callback, cancelCallback, isCurrent)
	if getShareType(customData) ~= AvatarShareService.SHARE_TYPE.FACE or not pg.me then
		AvatarShareService.commitImport(customData, callback)

		return
	end

	local snapshot = originFaceImportSnapshot
	local player = pg.me
	local cancelled, completed, dialog

	local function validContext()
		local scene, entity = AvatarShareService.getAvatarContext()
		local owner = pg.global.ui.avatar

		return not cancelled and not completed and (not isCurrent or isCurrent()) and snapshot and originFaceImportSnapshot == snapshot and pg.me == player and snapshot.player == player and scene == snapshot.scene and scene and not scene.expire and entity == snapshot.entity and snapshot.importAvatarConfig == customData.avatarConfig and snapshot.owner == owner and (not owner or snapshot.ownerOpenData == owner.openData)
	end

	local function finish(success, err)
		if cancelled or completed then
			return
		end

		completed = true

		if err then
			pg.global.showBubbleMessageRaw(pg.getGameString(err), 3)
		end

		if callback then
			callback(success)
		end
	end

	local function cleanup()
		cancelled = true

		if not completed and originFaceImportSnapshot == snapshot then
			originFaceImportSnapshot = nil
		end

		local tip = pg.global.ui.commonUseConfirm

		if dialog and tip and tip.iData == dialog then
			tip:close()
		end
	end

	local function accept()
		if not validContext() then
			return
		end

		local filtered = AppearanceMakeupAuthorization.filterConfig(player, customData.avatarConfig)

		if not filtered then
			finish(false, "INVALID_ID")

			return
		end

		if filtered ~= customData.avatarConfig then
			local acceptedData = Utils.deepCopyTable(customData)

			acceptedData.avatarConfig = filtered

			local ok, applied, err = pcall(AvatarShareService.applyFacePreview, acceptedData)

			if not ok or not applied then
				finish(false, ok and err or "INVALID_ID")

				return
			end

			snapshot.importAvatarConfig = filtered
			customData.avatarConfig = filtered
		end

		AvatarShareService.commitImport(customData, function(success)
			if cancelled or isCurrent and not isCurrent() then
				return
			end

			finish(success)
		end)
	end

	if not validContext() then
		finish(false, "INVALID_ID")

		return cleanup
	end

	local filtered, lockedItemIds = AppearanceMakeupAuthorization.filterConfig(player, customData.avatarConfig)

	if not filtered then
		finish(false, "INVALID_ID")

		return cleanup
	end

	if #lockedItemIds == 0 then
		accept()

		return cleanup
	end

	local items = {}

	for _, itemId in ipairs(lockedItemIds) do
		items[#items + 1] = {
			itemId,
			1,
			ownNum = 1,
			hideNum = true
		}
	end

	local answered = false

	dialog = {
		muteCheckEnough = true,
		hideCurrency = true,
		title = pg.getGameString("PHOTO_STUDIO_LOCKED_CONTENT_TITLE"),
		tipTop = pg.getGameString("PHOTO_STUDIO_LOCKED_CONTENT_DESC"),
		data = items,
		confirmCb = function()
			if answered or not validContext() then
				return
			end

			answered = true

			accept()
		end,
		cancelCb = function()
			if answered or not validContext() then
				return
			end

			answered = true

			if cancelCallback then
				cancelCallback()
			end
		end
	}

	pg.global.ui.commonUseConfirm:open(dialog)

	return cleanup
end

function AvatarShareService.openImportConfirmPanel(id, customData)
	pg.global.ui:open(UIConst.UI_ID_AVATAR_IMPORT_CONFIRM, {
		confirmCb = function(callback, cancelCallback, isCurrent)
			return AvatarShareService.confirmImport(customData, function(success)
				if success and pg.global.ui.avatarImport then
					pg.global.ui.avatarImport:close()
				end

				if callback then
					callback(success)
				end
			end, cancelCallback, isCurrent)
		end,
		cancelCb = function()
			logClothesShare("openImportConfirmPanel cancelCb")
			AvatarShareService.rollbackPreview()

			if pg.global.ui.avatarImport then
				pg.global.ui.avatarImport:close()
			end
		end,
		id = id,
		customData = customData,
		shareType = getShareType(customData)
	})
end

function AvatarShareService.openFaceWorkShop()
	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	return AvatarUtils.openFacePresetEditor({
		isDesignMode = true,
		avatarType = AvatarUtils.AVATAR_TYPE.FACE,
		designType = AvatarUtils.DESIGN_TYPE.FACE
	})
end

function AvatarShareService.previewImport(id, payloadStr)
	local customData, errKey = AvatarShareService.deserializePayload(payloadStr)

	if not customData then
		return false, errKey
	end

	local ok, validateErr = AvatarShareService.validateImportPreconditions(customData)

	if not ok then
		return false, validateErr
	end

	lastPreviewShareType = getShareType(customData)

	logClothesShare("previewImport id=%s shareType=%s clothId=%s slotId=%s", tostring(id), tostring(lastPreviewShareType), tostring(customData.clothId), tostring(customData.slotId))

	local previewOk, applyErr

	if lastPreviewShareType == AvatarShareService.SHARE_TYPE.HAIR then
		previewOk, applyErr = AvatarShareService.applyHairPreview(customData)
	elseif lastPreviewShareType == AvatarShareService.SHARE_TYPE.CLOTHES then
		previewOk, applyErr = AvatarShareService.applyClothesPreview(customData)
	else
		previewOk, applyErr = AvatarShareService.applyFacePreview(customData)
	end

	if not previewOk then
		return false, applyErr
	end

	AvatarShareService.openImportConfirmPanel(id, customData)

	return true
end

local function decodeFaceTestPayload(source)
	local payloadStr = string.gsub(source, "%s+", "")
	local decodeOk, customData = pcall(AvatarShareService.deserializePayload, payloadStr)
	local config

	if not decodeOk or type(customData) ~= "table" then
		local configStr = source

		if string.sub(source, 1, 1) ~= "{" then
			configStr = decompressFromStr(payloadStr)
		end

		config = json.decode(configStr)

		if type(config) ~= "table" or type(config.faceCustomData) ~= "table" and type(config.bodyCustomData) ~= "table" and type(config.makeupCustomData) ~= "table" then
			return nil, nil, "INVALID_ID"
		end

		customData = {
			shareType = AvatarShareService.SHARE_TYPE.FACE,
			templateId = config.templateId,
			presetKey = config.presetKey,
			avatarConfig = compressToStr(configStr)
		}
		payloadStr = AvatarShareService.serializePayload(customData)
	end

	if getShareType(customData) ~= AvatarShareService.SHARE_TYPE.FACE or type(customData.avatarConfig) ~= "string" or string.isNilOrEmpty(customData.avatarConfig) then
		return nil, nil, "INVALID_ID"
	end

	if type(customData.templateId) ~= "number" or customData.templateId <= 0 or customData.templateId % 1 ~= 0 then
		return nil, nil, "INVALID_TEMPLATE_ID"
	end

	if customData.presetKey ~= nil and (type(customData.presetKey) ~= "number" or customData.presetKey % 1 ~= 0) then
		return nil, nil, "INVALID_ID"
	end

	config = config or json.decode(decompressFromStr(customData.avatarConfig))

	if type(config) ~= "table" then
		return nil, nil, "INVALID_ID"
	end

	if config.templateId ~= nil and (type(config.templateId) ~= "number" or config.templateId % 1 ~= 0) then
		return nil, nil, "INVALID_ID"
	end

	if config.templateId and config.templateId > 0 and config.templateId ~= customData.templateId then
		return nil, nil, "INVALID_TEMPLATE_ID"
	end

	if config.presetKey ~= nil and (type(config.presetKey) ~= "number" or config.presetKey % 1 ~= 0) then
		return nil, nil, "INVALID_ID"
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")
	local basePresetKey = AvatarUtils.getBasePresetKeyFromAvatarConfig(customData.avatarConfig, customData.templateId)

	if config.presetKey and config.presetKey > 0 and customData.presetKey and customData.presetKey > 0 and config.presetKey ~= customData.presetKey and basePresetKey ~= customData.presetKey then
		return nil, nil, "INVALID_ID"
	end

	return customData, payloadStr
end

function AvatarShareService.testImportFacePayload(payloadStr, onComplete)
	local function finish(success, errKey)
		if not success then
			pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)
		end

		if onComplete then
			onComplete(success, errKey)
		end

		return success, errKey
	end

	if payloadStr == nil then
		payloadStr = UIUtils.ClipboardReader()
	end

	if type(payloadStr) ~= "string" then
		return finish(false, "INVALID_ID")
	end

	payloadStr = string.trim(payloadStr)

	local quote = string.sub(payloadStr, 1, 1)

	if (quote == "'" or quote == "\"") and string.sub(payloadStr, -1) == quote then
		payloadStr = string.trim(string.sub(payloadStr, 2, -2))
	end

	if string.isNilOrEmpty(payloadStr) then
		return finish(false, "INVALID_ID")
	end

	local decodeOk, customData, normalizedPayload, decodeErr = pcall(decodeFaceTestPayload, payloadStr)

	if not decodeOk or not customData then
		return finish(false, decodeErr or "INVALID_ID")
	end

	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not avatarScene or not entity then
		return finish(false, "INVALID_ID")
	end

	local ok, validateErr = AvatarShareService.validateFaceImportPreconditions(customData)

	if not ok then
		return finish(false, validateErr)
	end

	AvatarShareService.saveOriginSnapshot(customData)

	local callOk, previewOk, previewErr = xpcall(function()
		return AvatarShareService.previewImport("", normalizedPayload)
	end, debug.traceback)

	if not callOk or not previewOk then
		if not callOk then
			print("[FaceShare] testImportFacePayload preview failed: " .. tostring(previewOk))
		end

		local rollbackOk, rollbackErr = xpcall(AvatarShareService.rollbackPreview, debug.traceback)

		if not rollbackOk then
			print("[FaceShare] testImportFacePayload rollback failed: " .. tostring(rollbackErr))
		end

		return finish(false, callOk and previewErr or "INVALID_ID")
	end

	return finish(true)
end

function AvatarShareService.testImportHairPayload(payloadStr, onComplete)
	local function finish(success, errKey)
		if not success then
			pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)
		end

		if onComplete then
			onComplete(success, errKey)
		end

		return success, errKey
	end

	if payloadStr == nil then
		payloadStr = UIUtils.ClipboardReader()
	end

	if type(payloadStr) ~= "string" then
		return finish(false, "INVALID_ID")
	end

	payloadStr = string.trim(payloadStr)

	local quote = string.sub(payloadStr, 1, 1)

	if (quote == "'" or quote == "\"") and string.sub(payloadStr, -1) == quote then
		payloadStr = string.sub(payloadStr, 2, -2)
	end

	payloadStr = string.gsub(payloadStr, "%s+", "")

	local decodeOk, customData, deserializeErr = pcall(AvatarShareService.deserializePayload, payloadStr)

	if not decodeOk or type(customData) ~= "table" then
		return finish(false, deserializeErr or "INVALID_ID")
	end

	if getShareType(customData) ~= AvatarShareService.SHARE_TYPE.HAIR or type(customData.hairData) ~= "table" or type(customData.hairData.customShow) ~= "table" or customData.hairData.hairInfo ~= nil and type(customData.hairData.hairInfo) ~= "table" then
		return finish(false, "INVALID_ID")
	end

	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not avatarScene or not entity then
		return finish(false, "INVALID_ID")
	end

	local ok, validateErr = AvatarShareService.validateHairImportPreconditions(customData)

	if not ok then
		return finish(false, validateErr)
	end

	AvatarShareService.saveOriginSnapshot(customData)

	local previewOk, previewErr = AvatarShareService.previewImport("", payloadStr)

	if not previewOk then
		AvatarShareService.rollbackPreview()
	end

	return finish(previewOk, previewErr)
end

function AvatarShareService.importById(id, onComplete)
	id = string.trim(id or "")

	if string.isNilOrEmpty(id) then
		pg.global.showBubbleMessageRaw(pg.getGameString("INVALID_ID"), 2)

		if onComplete then
			onComplete(false, "INVALID_ID")
		end

		return
	end

	AvatarShareService.download(id, function(success, payload)
		if not success then
			pg.global.showBubbleMessageRaw(pg.getGameString("INVALID_ID"), 2)

			if onComplete then
				onComplete(false, "INVALID_ID")
			end

			return
		end

		local customData, deserializeErr = AvatarShareService.deserializePayload(payload)

		if not customData then
			pg.global.showBubbleMessageRaw(pg.getGameString(deserializeErr or "INVALID_ID"), 2)

			if onComplete then
				onComplete(false, deserializeErr)
			end

			return
		end

		local ok, validateErr = AvatarShareService.validateImportPreconditions(customData)

		if not ok then
			pg.global.showBubbleMessageRaw(pg.getGameString(validateErr or "INVALID_ID"), 2)

			if onComplete then
				onComplete(false, validateErr)
			end

			return
		end

		AvatarShareService.saveOriginSnapshot(customData)

		local previewOk, previewErr = AvatarShareService.previewImport(id, payload)

		if not previewOk then
			AvatarShareService.rollbackPreview()
			pg.global.showBubbleMessageRaw(pg.getGameString(previewErr or "INVALID_ID"), 2)
		end

		if onComplete then
			onComplete(previewOk, previewErr)
		end
	end)
end

function AvatarShareService.tryImportFromClipboard(expectedShareType)
	local buffer = string.trim(UIUtils.ClipboardReader() or "")

	if not AvatarShareService.isShareId(buffer) then
		return
	end

	AvatarShareService.download(buffer, function(success, payload)
		if not success then
			return
		end

		local customData, errKey = AvatarShareService.deserializePayload(payload)

		if not customData then
			pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)
			UIUtils.ClipboardWriter("")

			return
		end

		local shareType = getShareType(customData)

		if expectedShareType == AvatarShareService.SHARE_TYPE.CLOTHES then
			if shareType ~= AvatarShareService.SHARE_TYPE.CLOTHES then
				return
			end
		elseif shareType == AvatarShareService.SHARE_TYPE.CLOTHES then
			return
		end

		local ok, validateErr = AvatarShareService.validateImportPreconditions(customData)

		if not ok then
			pg.global.showBubbleMessageRaw(pg.getGameString(validateErr or "INVALID_ID"), 2)
			UIUtils.ClipboardWriter("")

			return
		end

		local cueKey = "IMPORT_AVATAR_CUE"

		if shareType == AvatarShareService.SHARE_TYPE.HAIR then
			cueKey = "IMPORT_HAIR_CUE"
		elseif shareType == AvatarShareService.SHARE_TYPE.CLOTHES then
			cueKey = "IMPORT_STAIN_CUE"
		end

		local desc = pg.getGameString(cueKey)

		ClientUtils.showConfirmRaw("", desc, function()
			AvatarShareService.saveOriginSnapshot(customData)

			local previewOk, previewErr = AvatarShareService.previewImport(buffer, payload)

			if not previewOk then
				AvatarShareService.rollbackPreview()
				pg.global.showBubbleMessageRaw(pg.getGameString(previewErr or "INVALID_ID"), 2)
			end

			UIUtils.ClipboardWriter("")
		end, false, function()
			UIUtils.ClipboardWriter("")
		end)
	end)
end

local function openSharePanelAndUpload(avatarScene, customData, avatarType, cameraModeFn, validatePayload)
	local payload = AvatarShareService.serializePayload(customData)

	local function checkPayload(stage)
		if not validatePayload then
			return true
		end

		local callOk, valid = pcall(validatePayload, payload)

		if not callOk or not valid then
			print(string.format("[HairShare] export blocked stage=%s validation=%s", stage, tostring(valid)))
			pg.global.showBubbleMessageRaw(pg.getGameString("FAILED"), 2)

			return false
		end

		return true
	end

	if not checkPayload("before_share") then
		return
	end

	AvatarShareService.buildUniqueShareId(function(id)
		if not id then
			pg.global.showBubbleMessageRaw(pg.getGameString("INVALID_ID"), 2)

			return
		end

		local shareInfo = {
			id = id,
			avatarType = avatarType
		}

		pg.global.ui:open(UIConst.UI_ID_PHOTO_DOWNLOAD_TEMPLATE, {
			avatarShareInfo = shareInfo
		}, function()
			local shareCtrl = pg.global.ui.photoDownloadTemplate

			if not shareCtrl:checkUIOpen() or shareCtrl.avatarShareInfo ~= shareInfo then
				return
			end

			avatarScene:setCurEntityRot(0, 0.5)
			cameraModeFn(avatarScene)
			pg.game.input:setEnabledViewCtrl(false, ClientConst.ViewControl.SHARE_SNAPSHOT)
			TimerManager.addTimer(avatarScene.cameraDuration, function()
				if not shareCtrl:checkUIOpen() or shareCtrl.avatarShareInfo ~= shareInfo then
					pg.game.input:setEnabledViewCtrl(true, ClientConst.ViewControl.SHARE_SNAPSHOT)

					return
				end

				shareCtrl:capturePreview(function(sprite)
					if not shareCtrl:checkUIOpen() or shareCtrl.avatarShareInfo ~= shareInfo then
						if NotNil(sprite) then
							pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
						end

						return
					end

					if not NotNil(sprite) or not checkPayload("before_upload") then
						if NotNil(sprite) then
							pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
						end

						shareCtrl:closePanel()

						return
					end

					if not shareCtrl:setScreenShot(sprite) then
						if NotNil(sprite) then
							pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
						end

						return
					end

					AvatarShareService.upload(id, payload, function(uploadOk)
						if uploadOk then
							pg.global.showBubbleMessageRaw(pg.getGameString("UPLOAD_AVATAR_SUCCESS"), 2)
						else
							pg.global.showBubbleMessageRaw(pg.getGameString("INVALID_ID"), 2)
						end
					end)
				end)
			end)
		end)
	end)
end

function AvatarShareService.exportFace()
	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not avatarScene or not entity then
		return
	end

	local customData, errKey = AvatarShareService.encodeFaceData(entity)

	if not customData then
		pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)

		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	openSharePanelAndUpload(avatarScene, customData, AvatarUtils.AVATAR_TYPE.FACE, function(scene)
		scene:setAvatarCameraModeFar()
	end)
end

function AvatarShareService.exportHair()
	local avatarScene, entity = AvatarShareService.getAvatarContext()

	if not avatarScene or not entity then
		return
	end

	local presetKey = entity.eModel.modelModelViewModelInfo:GetPresetKey()
	local customData, errKey = AvatarShareService.encodeHairData(entity, avatarScene, presetKey)

	if not customData then
		pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)

		return
	end

	local valid, validationErr = AvatarShareService.validateHairExportData(customData, avatarScene, entity, true)

	if not valid then
		pg.global.showBubbleMessageRaw(pg.getGameString(validationErr), 2)

		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	openSharePanelAndUpload(avatarScene, customData, AvatarUtils.AVATAR_TYPE.HAIR, function(scene)
		scene:setAvatarCameraModeCloseHead()
	end, function(payload)
		local decoded = AvatarShareService.deserializePayload(payload)

		return AvatarShareService.validateHairExportData(decoded, avatarScene, entity, false)
	end)
end

function AvatarShareService.exportClothes()
	local model = getWorkShopCostumeStainModel()

	if not model or not model.avatarScene then
		return
	end

	local clothId = model.clothId
	local slotId = model.slotId
	local customData, errKey = AvatarShareService.encodeClothesData(clothId, slotId, model.curUnit)

	if not customData then
		pg.global.showBubbleMessageRaw(pg.getGameString(errKey or "INVALID_ID"), 2)

		return
	end

	local AvatarUtils = require("Guis.Utils.AvatarUtils")

	openSharePanelAndUpload(model.avatarScene, customData, AvatarUtils.AVATAR_TYPE.CLOTHES, function()
		model:initAvatarSceneData(true)
	end)
end

function AvatarShareService.openImportPanel(shareType)
	pg.global.ui:open(UIConst.UI_ID_AVATAR_IMPORT, {
		shareType = shareType or AvatarShareService.SHARE_TYPE.FACE
	})
end

return AvatarShareService
