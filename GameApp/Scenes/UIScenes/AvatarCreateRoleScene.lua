-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Scenes\\UIScenes\\AvatarCreateRoleScene.lua

local Class = require("Core.Framework.Class")
local UISceneBase = require("GameApp.UIScene.UISceneBase")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local UIConst = require("Const.UIConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientConst = require("Const.ClientConst")
local AudioConst = require("Const.AudioConst")
local TimerManager = require("Core.Timer.TimerManager")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AvatarPresetData = require("Data.avatar_preset_data")
local ClientSimpleVirtualPlayer = require("Entities.ClientSimpleVirtualPlayer")
local AvatarCreateRoleScene = Class.LightClass("AvatarCreateRoleScene", UISceneBase)

AvatarCreateRoleScene.ENTITY_SLOT_ID = {
	BOY_LOOP = -1758607216,
	GIRL = -960799485,
	BOY = -1467211069,
	GIRL_LOOP = -1879547106
}

local BODY_TYPE = {
	BOY = 21,
	GIRL = 11
}

local function getPresetIdByBody(body)
	local resultId, resultSort

	for id, cfg in pairs(AvatarPresetData) do
		if cfg.body == body and cfg.sort and (resultSort == nil or resultSort > cfg.sort) then
			resultId, resultSort = id, cfg.sort
		end
	end

	return resultId
end

AvatarCreateRoleScene.ENTITY_TYPE = {
	BOY = getPresetIdByBody(BODY_TYPE.BOY),
	GIRL = getPresetIdByBody(BODY_TYPE.GIRL)
}

function AvatarCreateRoleScene:getAvatarManager()
	return self:getIndependentAvatarManager()
end

function AvatarCreateRoleScene:onStart()
	self:initScene()
end

function AvatarCreateRoleScene:initScene()
	self.scene.transform.position = Vector3(0, 500, 0)
	self.objectReference = self.scene.transform:Find("Global"):GetComponent("ObjectReference")
	self.createRoleCutSceneRoot = self.objectReference:GetRefValue("createRoleCutSceneRoot")
	self.createRoleLoopCutSceneRoot = self.objectReference:GetRefValue("createRoleLoopCutSceneRoot")
	self.textUSDFText = self.objectReference:GetRefValue("textUSDFText")
	self.genderSelectionCanvas = self.objectReference:GetRefValue("genderSelectionCanvas")
	self.genderSelectionPattern01 = self.objectReference:GetRefValue("genderSelectionPattern01")
	self.genderSelectionPattern02 = self.objectReference:GetRefValue("genderSelectionPattern02")

	local global = self.scene.transform:Find("Global")

	self.sharedModelAnchor = global:Find("SharedModelAnchor")

	if IsNil(self.sharedModelAnchor) then
		local anchorGo = CS.UnityEngine.GameObject("SharedModelAnchor")

		anchorGo.transform:SetParent(global)

		anchorGo.transform.localPosition = Vector3.zero
		anchorGo.transform.localRotation = Quaternion.identity
		anchorGo.transform.localScale = Vector3.one
		self.sharedModelAnchor = anchorGo.transform
	end

	self.sharedModelAnchor.gameObject:SetActiveEx(false)
	self:preProcess()
	ClientTextUtils.setText(self.textUSDFText, pg.getGameString("CHOOSE_YOUR_APPEARANCE"))
end

function AvatarCreateRoleScene:onDestroy()
	local avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	if not avatarScene or avatarScene.expire then
		pg.game.audio:playBgm(nil, AudioConst.BgmPriority.Avatar)
	end
end

function AvatarCreateRoleScene:preProcess()
	self.timelineAssetsPrepared = false

	self.createRoleCutSceneRoot:BindCreateEntityDelegate(function(data)
		local slotKey = tonumber(data.slotKey)

		if slotKey == AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL then
			return self:createTrackRefVirtualEntity(data, AvatarCreateRoleScene.ENTITY_TYPE.GIRL)
		elseif slotKey == AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY then
			return self:createTrackRefVirtualEntity(data, AvatarCreateRoleScene.ENTITY_TYPE.BOY)
		end
	end)
	self.createRoleCutSceneRoot:CreateAndBindAssets(true)
	self.createRoleCutSceneRoot:WaitAssetsReady(function()
		if self.expire then
			return
		end

		self:bindLoopTimelineToSharedModels()
	end)
end

function AvatarCreateRoleScene:bindLoopTimelineToSharedModels()
	self.createRoleLoopCutSceneRoot:BindCreateEntityDelegate(function(data)
		local slotKey = tonumber(data.slotKey)

		if slotKey == AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL_LOOP then
			local girlEnt = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL]

			return self:bindTimelineEntity(data, girlEnt)
		elseif slotKey == AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY_LOOP then
			local boyEnt = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY]

			return self:bindTimelineEntity(data, boyEnt)
		end
	end)
	self.createRoleLoopCutSceneRoot:CreateAndBindAssets(true)
	self:ensureCutsceneLayer()
	self.createRoleLoopCutSceneRoot:WaitAssetsReady(function()
		if not self.expire then
			self.timelineAssetsPrepared = true
		end
	end)
end

function AvatarCreateRoleScene:createTrackRefVirtualEntity(virtualEntityData, presetKey)
	local templateId = pg.game.avatar:getAvatarPresetData(presetKey).templateId
	local initDict = {
		useDefaultParts = true,
		templateId = templateId,
		avatarPresetKey = presetKey
	}
	local virtualEntity = self:createEntity(tonumber(virtualEntityData.slotKey), ClientSimpleVirtualPlayer, initDict)

	virtualEntity.eModel:SetTransformParent(self.sharedModelAnchor)
	virtualEntity.eModel:SetTransformLocalPosition()
	virtualEntity.eModel:SetTransformLocalRotation(0, 0, 0, 1)
	virtualEntity.eModel:SetTransformLocalScale()

	local modelView = virtualEntity.eModel.modelModelView

	if NotNil(modelView) then
		modelView.keepBoneSpringClosed = true
	end

	if virtualEntity.isModelLoaded then
		self:tryActivatePreviewModels()
	else
		local previousCallback = virtualEntity.modelLoadedCallback

		function virtualEntity.modelLoadedCallback()
			if self.expire then
				return
			end

			virtualEntity.modelLoadedCallback = previousCallback

			if previousCallback then
				previousCallback()
			end

			self:tryActivatePreviewModels()
		end
	end

	return self:bindTimelineEntity(virtualEntityData, virtualEntity)
end

function AvatarCreateRoleScene:bindTimelineEntity(data, entity)
	if not entity then
		return nil
	end

	local function prepared()
		if not self.expire and data.OnVirtualEntityPrepared then
			data.OnVirtualEntityPrepared()
		end
	end

	local modelView = entity.eModel.modelView

	if NotNil(modelView) and not modelView:IsAnimatorRead() then
		local previousCallback = entity.onAnimatorReadyCallback

		function entity.onAnimatorReadyCallback(...)
			if self.expire then
				return
			end

			if previousCallback then
				previousCallback(...)
			end

			prepared()
		end
	else
		prepared()
	end

	return entity.eModel
end

function AvatarCreateRoleScene:arePreviewModelsLoaded()
	if self.expire then
		return false
	end

	local boy = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY]
	local girl = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL]

	return boy ~= nil and girl ~= nil and boy.isModelLoaded == true and girl.isModelLoaded == true
end

function AvatarCreateRoleScene:arePreviewModelsReady()
	if not self:arePreviewModelsLoaded() then
		return false
	end

	local boyModel = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY].eModel.modelView
	local girlModel = self.entPool[AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL].eModel.modelView

	return NotNil(boyModel) and NotNil(girlModel) and boyModel:IsAnimatorRead() and girlModel:IsAnimatorRead()
end

function AvatarCreateRoleScene:tryActivatePreviewModels()
	if not self:arePreviewModelsLoaded() then
		return
	end

	self.sharedModelAnchor.gameObject:SetActiveEx(true)
	self:closePreviewBoneSprings()
end

function AvatarCreateRoleScene:closePreviewBoneSprings()
	local slots = {
		AvatarCreateRoleScene.ENTITY_SLOT_ID.BOY,
		AvatarCreateRoleScene.ENTITY_SLOT_ID.GIRL
	}

	for _, slotId in ipairs(slots) do
		local entity = self.entPool[slotId]
		local modelView = entity and entity.eModel and entity.eModel.modelModelView

		if entity and NotNil(modelView) and NotNil(entity.eModel.modelRoot) then
			modelView.keepBoneSpringClosed = true

			modelView:CloseBoneSpring(entity.eModel.modelRoot)
		end
	end
end

function AvatarCreateRoleScene:ensureCutsceneLayer()
	if IsNil(self.createRoleCutSceneRoot) or IsNil(self.createRoleCutSceneRoot.transform) or IsNil(self.createRoleLoopCutSceneRoot) or IsNil(self.createRoleLoopCutSceneRoot.transform) then
		return
	end

	LuaUIUtils.safeSetGoLayer(self.createRoleCutSceneRoot.transform.gameObject, ClientConst.LayerDefine.LAYER_UI_SCENE)
	LuaUIUtils.safeSetGoLayer(self.createRoleLoopCutSceneRoot.transform.gameObject, ClientConst.LayerDefine.LAYER_UI_SCENE)
end

function AvatarCreateRoleScene:getTimelineSkipReason()
	if pg.game.avatar.jumpToCreateRoleTimelineEnd == true then
		return "return_to_selection"
	end

	local ui = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_CREATE_ROLE_TIMELINE)

	if ui and not ui.isFeedTrial and ClientConfigEnableRoleCreateAnim == "0" then
		return "client_config"
	end
end

function AvatarCreateRoleScene:sampleIntroTimelineEnd()
	local root = self.createRoleCutSceneRoot

	if IsNil(root) then
		return
	end

	if not root.gameObject.activeSelf then
		root.gameObject:SetActiveEx(true)
	end

	local director = root:GetComponent(typeof(CS.UnityEngine.Playables.PlayableDirector))

	if IsNil(director) then
		return
	end

	local duration = director.duration

	if not duration or duration <= 0 then
		return
	end

	director.time = math.max(duration - 0.016666666666666666, 0)

	director:Evaluate()
	director:Pause()
end

function AvatarCreateRoleScene:retainGenderSelectionDressing()
	if self.genderSelectionDressingRetained or IsNil(self.objectReference) then
		return
	end

	self:sampleIntroTimelineEnd()

	local anchor = self.objectReference.transform
	local retained = {}

	local function retain(target)
		if IsNil(target) then
			return
		end

		local go = target.gameObject
		local transform = go.transform
		local parent = transform.parent

		if IsNil(parent) or parent:GetInstanceID() ~= anchor:GetInstanceID() then
			transform:SetParent(anchor, true)
		end

		go:SetActiveEx(true)

		retained[#retained + 1] = go
	end

	retain(self.genderSelectionCanvas)
	retain(self.genderSelectionPattern01)
	retain(self.genderSelectionPattern02)

	if NotNil(self.textUSDFText) then
		local textGo = self.textUSDFText.gameObject

		textGo:SetActiveEx(true)

		retained[#retained + 1] = textGo
	end

	self.genderSelectionDressingRetained = retained
end

function AvatarCreateRoleScene:restoreGenderSelectionDressing()
	if self.genderSelectionDressingRetained then
		self:setGenderSelectionDressingActive(true)

		return
	end

	local function hidden(target)
		return NotNil(target) and not target.gameObject.activeInHierarchy
	end

	if not hidden(self.genderSelectionCanvas) and not hidden(self.genderSelectionPattern01) and not hidden(self.genderSelectionPattern02) and not hidden(self.textUSDFText) then
		return
	end

	self:retainGenderSelectionDressing()

	local root = self.createRoleCutSceneRoot

	if NotNil(root) then
		local director = root:GetComponent(typeof(CS.UnityEngine.Playables.PlayableDirector))

		if NotNil(director) then
			director:Stop()
		end
	end

	self:setGenderSelectionDressingActive(true)
end

function AvatarCreateRoleScene:setGenderSelectionDressingActive(active)
	local retained = self.genderSelectionDressingRetained

	if not retained then
		return
	end

	for _, go in ipairs(retained) do
		if NotNil(go) then
			go:SetActiveEx(active)
		end
	end
end

function AvatarCreateRoleScene:resetGenderSelectionCamera()
	local brains = self.scene:GetComponentsInChildren(typeof(CS.Cinemachine.CinemachineBrain), true)

	for i = 0, brains.Length - 1 do
		local brain = brains[i]

		if NotNil(brain) and brain.enabled then
			brain.enabled = false
			brain.enabled = true
		end
	end
end

function AvatarCreateRoleScene:playGenderSelectionTimeline()
	self:retainGenderSelectionDressing()
	self.createRoleCutSceneRoot.gameObject:SetActiveEx(false)
	self:setGenderSelectionDressingActive(true)
	self:resetGenderSelectionCamera()
	self.createRoleLoopCutSceneRoot:TryPlayTimeline()

	local director = self.createRoleLoopCutSceneRoot:GetComponent(typeof(CS.UnityEngine.Playables.PlayableDirector))

	if NotNil(director) then
		director:Evaluate()
	end
end

function AvatarCreateRoleScene:prepareTimelineFirstFrame(readyCallback)
	if IsNil(self.createRoleCutSceneRoot) or IsNil(self.createRoleLoopCutSceneRoot) then
		return nil
	end

	self:ensureCutsceneLayer()

	local skipReason = self:getTimelineSkipReason()
	local skipIntro = skipReason ~= nil
	local targetRoot = skipIntro and self.createRoleLoopCutSceneRoot or self.createRoleCutSceneRoot

	self.preparedTimelineRoot = targetRoot
	self.preparedTimelineSkipIntro = skipIntro
	self.preparedTimelineSkipReason = skipReason

	if skipIntro then
		self:retainGenderSelectionDressing()
		self.createRoleCutSceneRoot.gameObject:SetActiveEx(false)
		self:setGenderSelectionDressingActive(true)
	end

	local cameras = targetRoot:GetComponentsInChildren(typeof(CS.FunPlus.WorldX.Cutscene.RefVirtualCameraBehavior), true)
	local originalBlendInTimes = {}
	local cameraCount = cameras and cameras.Length or 0

	for i = 0, cameraCount - 1 do
		originalBlendInTimes[i] = cameras[i].blendInTime
		cameras[i].blendInTime = 0
	end

	return function()
		if skipIntro then
			self:resetGenderSelectionCamera()
		end

		local director = targetRoot:GetComponent(typeof(CS.UnityEngine.Playables.PlayableDirector))

		if IsNil(director) then
			for i = 0, cameraCount - 1 do
				cameras[i].blendInTime = originalBlendInTimes[i]
			end

			if readyCallback then
				readyCallback()
			end

			return
		end

		director.time = 0.03333333333333333

		director:Evaluate()
		director:Pause()

		for i = 0, cameraCount - 1 do
			cameras[i].blendInTime = originalBlendInTimes[i]
		end

		TimerManager.addSpecificFrameCb(2, false, function()
			if self.enable == true and readyCallback then
				readyCallback()
			end
		end)
	end
end

local function reportCreateRoleTimeline(name, result, reason, source)
	local ui = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_CREATE_ROLE_TIMELINE)

	if ui and not ui.isFeedTrial and not pg.me then
		pg.global.sdkManager:reportLoadingStep(name, result, {
			reason = reason,
			source = source
		})
	end
end

function AvatarCreateRoleScene:playPreparedTimeline()
	local targetRoot = self.preparedTimelineRoot

	if IsNil(targetRoot) then
		self:playTimeline()

		return
	end

	local skipIntro = self.preparedTimelineSkipIntro == true
	local skipReason = self.preparedTimelineSkipReason

	self.preparedTimelineRoot = nil
	self.preparedTimelineSkipIntro = nil
	self.preparedTimelineSkipReason = nil
	pg.game.avatar.jumpToCreateRoleTimelineEnd = false

	pg.game.audio:playBgm("BGM_AppearanceSystem", AudioConst.BgmPriority.Avatar)

	if skipIntro then
		self:playGenderSelectionTimeline()

		local createRoleUI = pg.global.ui.createRoleTimeline

		if createRoleUI then
			createRoleUI:onTimelineFinished()
		end

		reportCreateRoleTimeline("finish_timeline_create_role", "skipped", skipReason, "prepared")

		return
	end

	reportCreateRoleTimeline("start_timeline_create_role", "", "play_requested", "prepared")
	targetRoot:TryPlayTimelineWithCallback(function()
		self:restoreGenderSelectionDressing()
		self.createRoleLoopCutSceneRoot:TryPlayTimeline()

		local createRoleUI = pg.global.ui.createRoleTimeline

		if createRoleUI then
			createRoleUI:onTimelineFinished()
		end

		reportCreateRoleTimeline("finish_timeline_create_role", "success", "timeline_stopped", "prepared")
	end)
end

local RefVirtualCameraBehavior = CS.FunPlus.WorldX.Cutscene.RefVirtualCameraBehavior
local PlayableDirector = CS.UnityEngine.Playables.PlayableDirector

local function releaseCutsceneRoot(root)
	if IsNil(root) then
		return
	end

	local director = root:GetComponent(typeof(PlayableDirector))

	if not IsNil(director) then
		director:Pause()
	end

	local cameras = root:GetComponentsInChildren(typeof(RefVirtualCameraBehavior), true)
	local cameraCount = cameras and cameras.Length or 0

	for i = 0, cameraCount - 1 do
		cameras[i].blendOutTime = 0
	end

	root.gameObject:SetActiveEx(false)
end

function AvatarCreateRoleScene:releaseForSnapshot()
	self.preparedTimelineRoot = nil
	self.preparedTimelineSkipIntro = nil
	self.preparedTimelineSkipReason = nil

	releaseCutsceneRoot(self.createRoleCutSceneRoot)
	releaseCutsceneRoot(self.createRoleLoopCutSceneRoot)
	self:setGenderSelectionDressingActive(false)
end

function AvatarCreateRoleScene:playTimeline()
	if IsNil(self.createRoleCutSceneRoot) or IsNil(self.createRoleLoopCutSceneRoot) then
		reportCreateRoleTimeline("finish_timeline_create_role", "failed", "timeline_root_missing", "fallback")

		return
	end

	self:ensureCutsceneLayer()

	local createRoleUI = pg.global.ui.createRoleTimeline
	local skipReason = self:getTimelineSkipReason()

	if skipReason then
		pg.game.audio:playBgm("BGM_AppearanceSystem", AudioConst.BgmPriority.Avatar)
		self:playGenderSelectionTimeline()

		pg.game.avatar.jumpToCreateRoleTimelineEnd = false

		if createRoleUI then
			createRoleUI:onTimelineFinished()
		end

		reportCreateRoleTimeline("finish_timeline_create_role", "skipped", skipReason, "fallback")

		return
	end

	pg.game.audio:playBgm("BGM_AppearanceSystem", AudioConst.BgmPriority.Avatar)
	reportCreateRoleTimeline("start_timeline_create_role", "", "play_requested", "fallback")
	self.createRoleCutSceneRoot:TryPlayTimelineWithCallback(function()
		self:restoreGenderSelectionDressing()
		self.createRoleLoopCutSceneRoot:TryPlayTimeline()

		if createRoleUI then
			createRoleUI:onTimelineFinished()
		end

		reportCreateRoleTimeline("finish_timeline_create_role", "success", "timeline_stopped", "fallback")
	end)
end

return AvatarCreateRoleScene
