-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Scenes\\UIScenes\\WorldRaceSettlementScene.lua

local Class = require("Core.Framework.Class")
local ModelScene = require("GameApp.Scenes.UIScenes.ModelScene")
local UISceneBase = require("GameApp.UIScene.UISceneBase")
local PlayableConst = require("Common.Const.PlayableConst")
local Utils = require("Common.Utils.Utils")
local RaceConfigData = require("Data.racing_config_data")
local WorldRaceSettlementScene = Class.LightClass("WorldRaceSettlementScene", UISceneBase)

function WorldRaceSettlementScene:onStart()
	local globalTransform = self.scene.transform:Find("Global")

	if IsNil(globalTransform) then
		return
	end

	self.objectReference = globalTransform:GetComponent("ObjectReference")
	self.camera = self.objectReference:GetRefValue("camera")
	self.entityRootTransform = self.objectReference:GetRefValue("entityRootTransform")
	self.boyLight = self.objectReference:GetRefValue("boyLight")
	self.girlLight = self.objectReference:GetRefValue("girlLight")

	self.objectReference:GetRefValue("petLight").gameObject:SetActiveEx(false)
	self.boyLight.gameObject:SetActiveEx(false)
	self.girlLight.gameObject:SetActiveEx(false)
	self.objectReference:GetRefValue("exclusiveTransform").gameObject:SetActiveEx(true)

	local background = self.objectReference:GetRefValue("exclusiveBaseXRender").gameObject

	background:SetActiveEx(true)
	self.objectReference:GetRefValue("exclusiveTopXRender").gameObject:SetActiveEx(false)
	UIUtils.PlayPMOfGameObjectByPMName(background, "Eff_Background_Lightsweep_01", "Assets/Res_BranchSync/Environment/UIscene/T_LVUIRacing_BackGround_Racing01_CA.png", 0, "MI_LVUIMall_BackGround_Tanglang_B379FB01")

	self.camera.targetTexture = nil
	self.camera.transform.localPosition = Vector3(-0.42, 1.05, 10.31)

	self.camera:GetComponent("XCameraData"):SetFov(5.3)
	self:onActiveChanged(self.enable)

	self.winnerPlayerId = nil
	self.winnerAnimation = nil
end

function WorldRaceSettlementScene:onActiveChanged(active)
	if active and NotNil(self.camera) then
		pg.global.cameraMgr:SetUISceneCamera(self.camera)
	end
end

function WorldRaceSettlementScene:getAvatarManager()
	return self:getIndependentAvatarManager()
end

function WorldRaceSettlementScene:checkAllEntityReady(ignoreTimeout)
	return ModelScene.checkAllEntityReady(self, ignoreTimeout)
end

function WorldRaceSettlementScene:_clearWinner()
	if self.winnerPlayerId then
		self:removeEntity(self.winnerPlayerId)
	end

	self.winnerPlayerId = nil
	self.winnerAnimation = nil
	self.waitLoadEntity = false

	self.boyLight.gameObject:SetActiveEx(false)
	self.girlLight.gameObject:SetActiveEx(false)
end

function WorldRaceSettlementScene:setWinner(winnerInfo)
	if IsNil(self.objectReference) then
		return false
	end

	self:_clearWinner()

	if not winnerInfo or not winnerInfo.playerId or not winnerInfo.avatarPresetKey or not pg.game.avatar:getAvatarPresetData(winnerInfo.avatarPresetKey) then
		return false
	end

	local curShow = winnerInfo.curShow

	if type(curShow) == "string" then
		local decoded = curShow ~= "" and decompressFromStr(curShow) or ""

		curShow = decoded and decoded ~= "" and string.toTable(decoded) or nil
	end

	self.winnerPlayerId = winnerInfo.playerId

	local presetData = pg.game.avatar:getAvatarPresetData(winnerInfo.avatarPresetKey)
	local isFemale = presetData.body and math.floor(presetData.body / 10) == 1

	self.boyLight.gameObject:SetActiveEx(not isFemale)
	self.girlLight.gameObject:SetActiveEx(isFemale == true)

	local animationKey = RaceConfigData.MULTI_RACE_CHAMPION_ANIM

	if Utils.isTable(animationKey) and #animationKey > 1 then
		self.winnerAnimation = {
			animationKey[1],
			animationKey[2],
			animationKey[3],
			{
				true
			}
		}
	else
		animationKey = Utils.isTable(animationKey) and animationKey[1] or animationKey
		self.winnerAnimation = PlayableConst[animationKey] or PlayableConst.Show_Idle
	end

	ModelScene.showPlayerEntity(self, {
		[self.winnerPlayerId] = {
			avatarConfig = winnerInfo.avatarConfig,
			curShow = curShow or {},
			avatarPresetKey = winnerInfo.avatarPresetKey,
			ani = Utils.isTable(self.winnerAnimation) and PlayableConst.Show_Idle or self.winnerAnimation
		}
	}, true)

	return true
end

function WorldRaceSettlementScene:onAllEntityLoaded()
	local winnerEntity = self.winnerPlayerId and self:getEntity(self.winnerPlayerId)

	if not winnerEntity then
		return
	end

	winnerEntity.eModel.modelModelView:EnableSkinnedMeshRendererUpdateWhenOffscreen()
	self:runWhenAnimatorReady(winnerEntity, function()
		if self.winnerPlayerId and self:getEntity(self.winnerPlayerId) == winnerEntity then
			if Utils.isTable(self.winnerAnimation) then
				winnerEntity:playCfgAnimation(self.winnerAnimation)
			else
				winnerEntity:playAnimation(self.winnerAnimation, true, nil, true)
			end
		end
	end)
end

return WorldRaceSettlementScene
