-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\RogUltimateUnlock\\RogUltimateUnlockCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local AbilityUtils = require("Common.Utils.AbilityUtils")
local AbilityParamData = require("Data.ability_param_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local RogueUtils = require("Utils.RogueUtils")
local UIConst = require("Const.UIConst")
local TimerManager = require("Core.Timer.TimerManager")
local RogueConst = require("Const.RogueConst")
local RogueTransformData = require("Data.rogue_transform_data")
local CameraConst = require("GameApp.Camera.CameraConst")
local RogUltimateUnlockCtrl = Class.LightClass("RogUltimateUnlockCtrl", UICtrl)

function RogUltimateUnlockCtrl:onOpen(info)
	TimerManager.removeTimer(self.radarTimerId)

	self.radarTimerId = nil
	self.isClosing = false

	if not pg.me or not pg.me.space or not pg.me.space:isRogueEnv() then
		self:close()

		return
	end

	self.view.imgBossUImage.url = RogueUtils.getUltimatePetTransformVerticalPainting()
	self.abilityId = RogueUtils.getUltimatePetTransformAbilityId()
	self.abilityParamId = AbilityUtils.getAbilityParamId(self.abilityId)
	self.abilityCfg = AbilityParamData[self.abilityParamId]
	self.ultimatePetTemplateId = RogueUtils.getUltimatePetTemplateID()
	self.rogPetCount = RogueConst.MAX_PET_COUNT
	self.rogSpace = pg.me.space

	if not self.abilityCfg then
		self:close()

		return
	end

	ClientTextUtils.setText(self.view.bossTipUBaseText, pg.getGameString("ROGUE_TRANSFORM_BOSS_TIP"))
	self:_refreshPetCP(false)
	self:_refreshFinalShow()
	self:_refreshUnlockShow()
	UIUtils.PlayAnimation(self.view.animRoot, "VX_Ani_Tower_Unlock_Transformation_In")

	local startFrame = 115

	self.radarTimerId = TimerManager.addTimer(startFrame / 60, function()
		self.radarTimerId = nil

		self:_refreshRadarShow()

		if not self.isClosing then
			self:_refreshPetCP(true)
		end
	end)

	pg.game.audio:playEvent("SFX_UI_Rouge_GetTransformed")
	pg.game.camera:setDofEnable(CameraConst.DofStateKeys.RogUltimateUnlock, true)
end

function RogUltimateUnlockCtrl:onDestroy()
	pg.game.camera:setDofEnable(CameraConst.DofStateKeys.RogUltimateUnlock, false)
	UICtrl.onDestroy(self)

	if self.radarTimerId then
		TimerManager.removeTimer(self.radarTimerId)

		self.radarTimerId = nil
	end

	if RogueUtils.isInRogueSpace() then
		pg.me.space:nextCacheInfo()
	end
end

function RogUltimateUnlockCtrl:close()
	if self.isClosing then
		return
	end

	self.isClosing = true

	UIUtils.PlayAnimation(self.view.animRoot, "VX_Ani_Tower_Unlock_Transformation_Out", function()
		UICtrl.close(self)
	end)
end

function RogUltimateUnlockCtrl:_refreshUnlockShow()
	self.view.imgUltimateUnlock.url = self.abilityCfg.icon

	ClientTextUtils.setTextWithId(self.view.txtUltimateUnlock, self.abilityCfg.name)
end

function RogUltimateUnlockCtrl:_refreshFinalShow()
	function self.view.btnClose.luaClick()
		self:close()
	end

	function self.view.btnRules.luaRenderTooltip(button, toolTip)
		local objectReference = toolTip:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(txtNameUSDFText, pg.getGameString("TOWER_ROGUE_TRANSFORM_TIP"))
	end

	local series = pg.me.rogueUltimateSeries
	local transformCfg = RogueTransformData[series]

	if transformCfg then
		RogueUtils.renderSkillBtn(self.view.itemUltimate, transformCfg.bossUltimateSkillId, transformCfg.bossUltimateSkillVideo)
		RogueUtils.renderSkillBtn(self.view.itemSkill1, transformCfg.bossSkill1Id, transformCfg.bossSkill1Video)
		RogueUtils.renderSkillBtn(self.view.itemSkill2, transformCfg.bossSkill2Id, transformCfg.bossSkill2Video)
	end

	local rogSpace = self.rogSpace

	for i = 1, self.rogPetCount do
		local button = self.view.itemPet[i]
		local petInfo = rogSpace.petInfos[i]

		LuaUIUtils.renderPetHeadRound(button, petInfo, nil, {
			deferPetHeadStats = true
		})

		button.interactable = false
		button.draggable = false
	end

	RogueUtils.renderUltimatePetPropRadar(self.view.compRadar, true)
end

function RogUltimateUnlockCtrl:_refreshRadarShow()
	RogueUtils.renderUltimatePetPropRadarTransit(self.view.compRadar)
end

function RogUltimateUnlockCtrl:_refreshPetCP(show)
	local rogSpace = self.rogSpace

	for index = 1, self.rogPetCount do
		local button = self.view.itemPet[index]
		local petInfo = rogSpace.petInfos[index]
		local refs = button:GetComponent("ObjectReference")
		local container = refs:GetRefValue("panelCPUContainer")

		if NotNil(container) then
			container.gameObject:SetActiveEx(show)

			if not show then
				UIContainerAsyncUtils.hide(container)
			elseif petInfo and not petInfo.isEmpty then
				LuaUIUtils.renderPetHeadCP(button, petInfo, true, {
					detachedPetHead = true,
					addonOwner = self,
					addonIsValid = function()
						return not self.isClosing and self.rogSpace == rogSpace and rogSpace.petInfos[index] == petInfo
					end
				})
			end
		end
	end
end

return RogUltimateUnlockCtrl
