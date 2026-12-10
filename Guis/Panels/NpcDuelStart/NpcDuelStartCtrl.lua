-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\NpcDuelStart\\NpcDuelStartCtrl.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local AddressDataConst = require("Const.AddressDataConst")
local Const = require("Common.Const.Const")
local AudioConst = require("Const.AudioConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local lume = require("Core.Common.lume")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetCardAsyncUtils = require("Utils.PetCardAsyncUtils")
local MessageName = require("Const.MessageName")
local NpcDuelData = require("Data.npc_duel_data")
local NpcDuelPetRuleUtils = require("Common.Utils.NpcDuelPetRuleUtils")
local NoticeDef = require("Common.NoticeDef")
local NpcDuelStartCtrl = Class.LightClass("NpcDuelStartCtrl", UICtrl)
local PetData = require("Data.pet_data")
local PetManagementDataHelper = require("Utils.PetManagementDataHelper")
local ShowTitleData = require("Data.show_title_data")
local Utils = require("Common.Utils.Utils")
local PetPrototypeData = require("Data.pet_prototype_data")
local ElementNameToId = require("Data.element_name_to_id")
local PetResearchIdToNumber = require("Data.pet_research_id_to_number")
local PlayerBadgeData = require("Data.player_badge_data")
local NpcDuelStartPetDetail = require("Guis.Panels.NpcDuelStart.NpcDuelStartPetDetail")

NpcDuelStartCtrl.MAX_FIGHT_PETS_COUNT = PetManagementDataHelper.MAX_FIGHT_PETS_COUNT
NpcDuelStartCtrl.messages = {
	[MessageName.CUR_COMBAT_PET_CHANGED] = {
		"onPetFormationUpdate",
		true
	},
	[MessageName.FIGHT_GROUP_CHANGE] = {
		"onPetFormationUpdate",
		true
	},
	[MessageName.MODIFY_PET_FORMATION] = {
		"onPetFormationUpdate",
		true
	},
	[MessageName.PET_INTIMACY_CHANGED] = {
		"onPetIntimacyChanged",
		true
	}
}

local function isPetBanned(cfg, templateId)
	return not NpcDuelPetRuleUtils:isPetAllowed(tonumber(templateId), cfg.petAllowRules, cfg.petBanRules)
end

function NpcDuelStartCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:closePanel()
	end

	function self.view.btnInfoUButton.luaClick()
		pg.global.ui:open(UIConst.UI_ID_HELP, {
			helpId = self:getHelpId(),
			keepVisibleUIs = {
				[UIConst.UI_ID_NPC_DUEL_START] = true
			}
		})
	end

	function self.view.petManagementUButton.luaClick()
		self.petPreviewUISceneSuspended = true

		self:deactivatePetPreviewUIScene()

		local cfg = self:getNpcDuelCfg() or EMPTY_TABLE

		pg.global.ui.petManagement:open({
			isNpcDuelMode = true,
			npcDuelId = self.curNpcDuelId,
			npcDuelVariantId = self.curNpcDuelVariantId,
			petBanTipsId = cfg.petBanTipId,
			isPetBanned = function(templateId)
				return isPetBanned(cfg, templateId)
			end
		}, function()
			if pg.global.ui.petManagement:checkUIVisible() then
				pg.game.audio:trySetState("bgm_battle_pvp_menu", "bgm_battle_pvp_secondary", "npcDuel")
			end
		end, function()
			self.petPreviewUISceneSuspended = false

			self:activatePetPreviewUIScene()
		end, nil, nil, true)
	end

	function self.view.buttonStartUButton.luaClick()
		if not self.canChallenge then
			return
		end

		self:onClickStart()
	end

	function self.view.btnRecommendUButton.luaClick()
		local cfg = self:getNpcDuelCfg()

		pg.global.ui:open(UIConst.UI_ID_RECOMMEND_PET, {
			isNpcDuel = true,
			recommendPet = cfg.recommendPetRef
		})
	end
end

function NpcDuelStartCtrl:checkCommonQuit()
	return self.closePanelCommonDisabled ~= true
end

function NpcDuelStartCtrl:closePanel()
	if self.closing then
		return
	end

	self.closing = true

	if self.view.uIPbBattleRoomMain2UComponent and self.view.uIPbBattleRoomMain2UComponent:CheckHasEvent(CS.XGUI.EInvokeTime.Custom1) then
		self.view.uIPbBattleRoomMain2UComponent:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.Custom1, function()
			self:close()
		end)
	else
		self:close()
	end
end

function NpcDuelStartCtrl:onClickStart()
	local player = pg.me

	if player:isInQuickLinkFormation() or player.quickLinkFormationRequest then
		local view = self.view
		local duelId, variantId = self.curNpcDuelId, self.curNpcDuelVariantId

		player:requestSavedPetFormation(function(ok)
			if ok and self.view == view and not self.closing and not self:checkUIClosing() and self.curNpcDuelId == duelId and self.curNpcDuelVariantId == variantId then
				self:onClickStart()
			end
		end, "npcDuel")

		return
	end

	local ret = NpcDuelPetRuleUtils:checkPetBattleRuleForNpcDuel(pg.me, self:getNpcDuelCfg())

	if ret ~= NoticeDef.SUCCESS then
		return
	end

	pg.me:startNpcDuel(function()
		self.closePanelCommonDisabled = true

		self.uiScene:playSleAnimation_NPC("NPCDuel_BeforeBattle_R_PrepareToLoading", "NPCDuel_BeforeBattle_R_Loading")
		self.uiScene:playSleAnimation_Player("NPCDuel_BeforeBattle_L_PrepareToLoading", "NPCDuel_BeforeBattle_L_Loading")
		self.view.uIPbBattleRoomMain2UComponent:TryChangePage("Stage", 1)
		pg.game.audio:playEvent("SFX_UI_Npcduel_Battleroom_Start")
		self.uiScene:bgAnimToConfirm()
		self.uiScene:cameraAnimToConfirm()
		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("npcDuel_back", not self.closePanelCommonDisabled)
	end)
end

function NpcDuelStartCtrl:getNpcDuelCfg()
	return NpcDuelData[self.curNpcDuelId] and NpcDuelData[self.curNpcDuelId][self.curNpcDuelVariantId]
end

function NpcDuelStartCtrl:getHelpId()
	local npcDuelData = self:getNpcDuelCfg()

	return npcDuelData and npcDuelData.helpId
end

function NpcDuelStartCtrl:getBgMat()
	local npcDuelData = self:getNpcDuelCfg()

	return npcDuelData and npcDuelData.backgroundMat
end

function NpcDuelStartCtrl:getLoadingTitle()
	local npcDuelData = self:getNpcDuelCfg()

	return npcDuelData and npcDuelData.loadingTitle
end

function NpcDuelStartCtrl:getNpcTitle()
	local npcDuelData = self:getNpcDuelCfg()

	return npcDuelData and npcDuelData.npcTitle
end

function NpcDuelStartCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.firstIned = false
	self.closePanelCommonDisabled = false
	self.showConsoleBar_npcDuel_select = false
	self.closing = false
	self.petPreviewTipsOpenCount = 0
	self.canChallenge = false
	self.curNpcDuelId = pg.me.curNpcDuelId
	self.curNpcDuelVariantId = pg.me.curNpcDuelVariantId

	if self.curNpcDuelId == 0 or self.curNpcDuelVariantId == 0 then
		return
	end

	self.uiScene:previewModel_Left()
	self.uiScene:previewModel_Right(self:getNpcDuelCfg())

	if self.playInTimer then
		self:killTimer(self.playInTimer)

		self.playInTimer = nil
	end

	self.uiScene:applyMaterialEffect(self:getBgMat())

	self.playInTimer = self:startTimer(function()
		if pg.game.npcDuel then
			pg.game.npcDuel:npcDuelMaskFadeInStage2()
		end

		self.playInTimer = nil
		self.firstIned = true

		self:playInAnim()
		pg.game.audio:playEvent("SFX_UI_Npcduel_Battleroom_Enter")
		pg.game.audio:playBgm("bgm_battle_pvp_prepare", AudioConst.BgmPriority.Loading)
		pg.game.audio:trySetState("bgm_battle_pvp_menu", "bgm_battle_pvp_menu", "npcDuel")
	end, 1)

	ClientTextUtils.setText(self.view.buttonStartUSDFText, ClientTextUtils.getGameString("NPCDUEL_START"))
	ClientTextUtils.setText(self.view.titleUSDFText, ClientTextUtils.getGameString("NPCDUEL_PREPARE"))
	ClientTextUtils.setText(self.view.textTeamUSDFText, ClientTextUtils.getGameString("NPCDUEL_TEAM"))
	ClientTextUtils.setText(self.view.loadingVenueSubUSDFText, ClientTextUtils.getGameString("NPCDUEL_LOADING"))
	ClientTextUtils.setText(self.view.loadingVenueNameUSDFText, pg.getLocalizationText(self:getLoadingTitle()))

	local cfg = self:getNpcDuelCfg()
	local firstRewardId = cfg and cfg.firstRewardId

	self.view.rewardTransform.gameObject:SetActiveEx(ToBool(firstRewardId))

	local hasRecommendPet = ToBool(cfg and cfg.recommendPetRef)

	self.view.btnRecommendUButton.gameObject:SetActiveEx(hasRecommendPet)
	self.view.uIPbBattleRoomMain2UComponent:TryChangePage("TitleBar", hasRecommendPet and "Recommend" or "Normal")
	LuaUIUtils.setRewardListByDropId(self.view.listRewardUList, firstRewardId, nil, false, false, true)

	self.battleGameplayKey = cfg.BattleGameplay
	self.battleGameplayDescKey = cfg.BattleGameplayDesc

	if ToBool(self.battleGameplayKey) then
		ClientTextUtils.setText(self.view.newModTagTextUSDFText, ClientTextUtils.getGameString(self.battleGameplayKey))

		function self.view.newModTagUButton.luaRenderTooltip(btn, popup)
			local objectReference = popup:GetComponent("ObjectReference")
			local nameUSDFText = objectReference:GetRefValue("nameUSDFText")
			local textUSDFText = objectReference:GetRefValue("textUSDFText")

			ClientTextUtils.setText(nameUSDFText, ClientTextUtils.getGameString(self.battleGameplayKey))
			ClientTextUtils.setText(textUSDFText, ClientTextUtils.getGameString(self.battleGameplayDescKey))
		end

		self.view.newModTagUButton.gameObject:SetActiveEx(true)
	else
		self.view.newModTagUButton.gameObject:SetActiveEx(false)
	end

	self:refreshLeftPlayer()
	self:refreshRightPlayer()
	self:refreshTopRecommendPet()
	self:refreshGroupSelector()
	self:refreshBuff()
	self:refreshPanelTime()
end

function NpcDuelStartCtrl:refreshConsoleBarState()
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("npcDuel_back", not self.closePanelCommonDisabled)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("npcDuel_select", ToBool(self.showConsoleBar_npcDuel_select))
end

function NpcDuelStartCtrl:setViewVisible(visible)
	NpcDuelStartCtrl.super.setViewVisible(self, visible)

	if not self.firstIned then
		return
	end

	if visible then
		pg.game.audio:trySetState("bgm_battle_pvp_menu", "bgm_battle_pvp_menu", "npcDuel")
		self:refreshLeftPlayer()
		self:refreshTopRecommendPet()
		self.uiScene:bgAnimToClamp()
	end
end

function NpcDuelStartCtrl:onUISceneVisibleChange(visible)
	if visible then
		UICtrl.onUISceneVisibleChange(self, true)
		self:activatePetPreviewUIScene()
	else
		self:deactivatePetPreviewUIScene()
		UICtrl.onUISceneVisibleChange(self, false)
	end
end

function NpcDuelStartCtrl:playInAnim()
	self.uiScene:playSleAnimation_NPC("NPCDuel_BeforeBattle_R_PrepareStart", "NPCDuel_BeforeBattle_R_Prepare")
	self.uiScene:playSleAnimation_Player("NPCDuel_BeforeBattle_L_PrepareStart", "NPCDuel_BeforeBattle_L_Prepare")

	local battleRoomComp = self.view.uIPbBattleRoomMain2UComponent

	if battleRoomComp and battleRoomComp:CheckHasEvent(CS.XGUI.EInvokeTime.Custom2) then
		battleRoomComp:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.Custom2, function()
			self.canChallenge = true
		end)
	else
		self.canChallenge = true
	end

	self.uiScene:bgAnimToIn()
	self.uiScene:cameraAnimToIn()
end

function NpcDuelStartCtrl:onDestroy()
	if pg.me and pg.me.resetStartNpcDuelRequesting then
		pg.me:resetStartNpcDuelRequesting()
	end

	if pg.me and pg.me.clearNpcDuelPreviewPets then
		pg.me:clearNpcDuelPreviewPets()
	end

	self:destroyPetPreviewUIScene()

	if self.playInTimer then
		self:killTimer(self.playInTimer)

		self.playInTimer = nil
	end

	pg.game.audio:stopBgm(AudioConst.BgmPriority.Loading)
	UICtrl.onDestroy(self)
end

function NpcDuelStartCtrl:ensurePetPreviewUIScene(callback)
	if not self.petPreviewUIScene then
		self.petPreviewUIScene = pg.game.uiScene:getScene(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE)

		if not self.petPreviewUIScene then
			self.petPreviewUIScene = pg.game.uiScene:getUISceneInst(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab)
		end

		self.petPreviewUIScene:bindUICtrlKey(self.module)
	end

	if callback then
		self.petPreviewUISceneCallbacks = self.petPreviewUISceneCallbacks or {}

		table.insert(self.petPreviewUISceneCallbacks, callback)
	end

	if self.petPreviewUIScene:checkLoaded() then
		local scene = self:isPetPreviewUISceneReady() and self.petPreviewUIScene or nil

		if scene then
			self:activatePetPreviewUIScene()
		end

		self:dispatchPetPreviewUISceneCallbacks(scene)

		return self.petPreviewUIScene
	end

	if self.inLoadPetPreviewUIScene then
		return self.petPreviewUIScene
	end

	self.inLoadPetPreviewUIScene = true

	self.petPreviewUIScene:startLoad(function(succeed)
		self.inLoadPetPreviewUIScene = false

		if not succeed or not self.view or not self.petPreviewUIScene then
			self:dispatchPetPreviewUISceneCallbacks(nil)

			return
		end

		local scene = self:isPetPreviewUISceneReady() and self.petPreviewUIScene or nil

		if scene then
			self:activatePetPreviewUIScene()
		end

		self:dispatchPetPreviewUISceneCallbacks(scene)
	end)

	return self.petPreviewUIScene
end

function NpcDuelStartCtrl:isPetPreviewUISceneReady()
	return self.petPreviewUIScene and self.petPreviewUIScene:checkLoaded() and not IsNil(self.petPreviewUIScene.scene)
end

function NpcDuelStartCtrl:activatePetPreviewUIScene()
	if self.petPreviewUISceneSuspended or not self:checkUIVisible() then
		return
	end

	if not self:isPetPreviewUISceneReady() then
		return
	end

	if not self:hasUISceneOwner(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, self.module) then
		pg.game.uiScene:switchToScene(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, true, true, true, self.module)
	end

	if self.petPreviewUIScene.setLocalEnv then
		self.petPreviewUIScene:setLocalEnv()
	end

	self:syncPetPreviewCameraState()
end

function NpcDuelStartCtrl:deactivatePetPreviewUIScene()
	if not self:isPetPreviewUISceneReady() then
		return
	end

	if not self:hasUISceneOwner(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, self.module) then
		return
	end

	pg.game.uiScene:switchOutScene(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, true, nil, self.module)
end

function NpcDuelStartCtrl:dispatchPetPreviewUISceneCallbacks(scene)
	local callbacks = self.petPreviewUISceneCallbacks

	self.petPreviewUISceneCallbacks = nil

	if not callbacks then
		return
	end

	for _, callback in ipairs(callbacks) do
		callback(scene)
	end
end

function NpcDuelStartCtrl:destroyPetPreviewUIScene()
	self.petPreviewUISceneCallbacks = nil
	self.inLoadPetPreviewUIScene = false

	if not self.petPreviewUIScene then
		return
	end

	self.petPreviewUIScene:removeUICtrlKey(self.module)
	pg.game.uiScene:switchOutScene(UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE, self.petPreviewUIScene:checkHasUICtrlBind(), nil, self.module)

	self.petPreviewUIScene = nil
end

function NpcDuelStartCtrl:refreshTopRecommendPet()
	local objectReference = self.view.titleTowerObjectReference
	local textLvUBaseText = objectReference:GetRefValue("textLvUBaseText")
	local listRoundUList = objectReference:GetRefValue("listRoundUList")
	local titleTowerUComponent = objectReference:GetRefValue("titleTowerUComponent")
	local textRecommendUBaseText = objectReference:GetRefValue("textRecommendUBaseText")

	ClientTextUtils.setText(textRecommendUBaseText, ClientTextUtils.getGameString("NPCDUEL_RECOMMEND") .. ":")

	local npcDuelData = self:getNpcDuelCfg()

	if npcDuelData then
		local recommendedLevel = pg.game.npcDuel:getNpcDuelLevelByDuelId(self.curNpcDuelId, self.curNpcDuelVariantId)

		ClientTextUtils.setText(textLvUBaseText, ClientTextUtils.formatShortLevel(recommendedLevel))

		function listRoundUList.luaRenderItem(button, index, data)
			self:renderElementButton(button, data)
		end

		local elements = {}

		for _, v in pairs(npcDuelData.recommendedElements or EMPTY_TABLE) do
			table.insert(elements, {
				element = v
			})
		end

		listRoundUList:SetList(elements)
		titleTowerUComponent:TryChangePage("TextState", self:getIsRecommendLv() and 0 or 1)
	end
end

function NpcDuelStartCtrl:getIsRecommendLv()
	local recommendedLevel = pg.game.npcDuel:getNpcDuelLevelByDuelId(self.curNpcDuelId, self.curNpcDuelVariantId)

	if not recommendedLevel then
		return true
	end

	local teamAvgLevel = pg.game.npcDuel:getPlayerTeamAvgLevel() or 0

	return teamAvgLevel > 0 and recommendedLevel <= teamAvgLevel
end

function NpcDuelStartCtrl:renderElementButton(button, data)
	button:TryChangePage("type", data.element)
end

function NpcDuelStartCtrl:IsRecommendElement(elementName)
	local npcDuelData = self:getNpcDuelCfg()

	if not npcDuelData then
		return false
	end

	return ToBool(lume.findInList(npcDuelData.recommendedElements, elementName))
end

function NpcDuelStartCtrl:refreshLeftPlayer()
	ClientTextUtils.setText(self.view.left.textPlayerNameUSDFText, pg.me.playerName)
	ClientTextUtils.setText(self.view.left.textPlayerNameSmallTextPlus, pg.me.playerName)

	local petsData = self.model:getCurPetFormation().petsData or EMPTY_TABLE
	local cfg = self:getNpcDuelCfg() or EMPTY_TABLE
	local hasBan = false
	local petCount = 0

	for _, data in ipairs(petsData) do
		if data.tIndex ~= 1 then
			petCount = petCount + 1

			local pet = pg.me:getPetInfo(data.id)

			data.isBan = isPetBanned(cfg, pet and pet.templateId)
			hasBan = hasBan or data.isBan
		end
	end

	local needsMorePets = cfg.isCloneMode == 1 and petCount < self.MAX_FIGHT_PETS_COUNT
	local disableTipKey = needsMorePets and "NPCDUEL_BATTLE_GAMEPLAY_COUNTNOTENOUGH" or "NPCDUEL_BATTLE_GAMEPLAY_BAN"

	ClientTextUtils.setText(self.view.disableTipsUSDFText, ClientTextUtils.getGameString(disableTipKey))
	self.view.buttonStartUButton:TryChangePage("DisableTips", (needsMorePets or hasBan) and 1 or 0)

	function self.view.listLeftUList.luaRenderItem(button, index, data)
		button.draggable = false

		if data.tIndex ~= 1 then
			self:renderPetItem(button, index, data, true)
		end
	end

	self.view.listLeftUList:SetList(petsData)

	local objectReference = self.view.left.nationLevelObjectReference:GetComponent("ObjectReference")
	local bgUImage = objectReference:GetRefValue("bgUImage")
	local numUSDFText = objectReference:GetRefValue("numUSDFText")

	ClientTextUtils.setText(numUSDFText, LuaUIUtils.getStarTitleNameForIcon(pg.me.starTitle))

	bgUImage.url = LuaUIUtils.getStarIcon(pg.me.starTitle)

	local fullStarName = LuaUIUtils.getStarTitleName(pg.me.starTitle, true)

	ClientTextUtils.setText(self.view.left.textTagUSDFText, fullStarName)
end

function NpcDuelStartCtrl:refreshRightPlayer()
	local botName = pg.me:getCurNpcDuelBotName()

	if pg.game.setting and pg.game.setting:getShowDebugId() then
		botName = string.format("%s|%s_%s", botName, self.curNpcDuelId, self.curNpcDuelVariantId)
	end

	ClientTextUtils.setText(self.view.right.textPlayerNameUSDFText, botName)
	ClientTextUtils.setText(self.view.right.textPlayerNameSmallTextPlus, botName)
	ClientTextUtils.setText(self.view.right.textTagUSDFText, pg.getLocalizationText(self:getNpcTitle()))

	local pets = pg.me.npcDuelBotInfo.petList
	local petsData = {}
	local npcDuelData = self:getNpcDuelCfg()
	local isCloneMode = npcDuelData.isCloneMode == 1

	for i = 1, NpcDuelStartCtrl.MAX_FIGHT_PETS_COUNT do
		local pet = pets[i]

		if isCloneMode then
			table.insert(petsData, {
				tIndex = 2,
				isCloneMode = isCloneMode
			})
		elseif pet then
			local data = PetData[pet.templateId]

			table.insert(petsData, {
				tIndex = 0,
				petInfo = pet,
				petData = data
			})
		else
			table.insert(petsData, {
				tIndex = 1
			})
		end
	end

	function self.view.listRightUList.luaRenderItem(button, index, data)
		button.interactable = false
		button.draggable = false

		if data.tIndex == 0 then
			self:renderNpcPetItem(button, index, data)
		elseif data.tIndex == 2 then
			local objectReference = button:GetComponent("ObjectReference")
			local panelCPObjectReference = objectReference:GetRefValue("panelCPObjectReference")

			panelCPObjectReference.gameObject:SetActiveEx(false)
		end
	end

	self.view.listRightUList:SetList(petsData)

	local objectReference = self.view.right.nationLevelObjectReference:GetComponent("ObjectReference")
	local bgUImage = objectReference:GetRefValue("bgUImage")
	local numUSDFText = objectReference:GetRefValue("numUSDFText")

	if npcDuelData then
		local badgeId = npcDuelData.badgeId
		local badgeData = badgeId and PlayerBadgeData[badgeId]

		if badgeData then
			bgUImage.url = badgeData.icon

			ClientTextUtils.setText(numUSDFText, "")
		else
			local titleId = npcDuelData.titleId

			if titleId then
				bgUImage.url = LuaUIUtils.getStarIcon(titleId)

				ClientTextUtils.setText(numUSDFText, LuaUIUtils.getStarTitleNameForIcon(titleId))
			end
		end
	end
end

function NpcDuelStartCtrl:ensurePetInfoDefaults(petInfo)
	petInfo.pageIndex = petInfo.pageIndex or 0
	petInfo.ratingString = petInfo.ratingString or "INTERFACE_DISPLAY_RATING_1"
	petInfo.controlFeatureId = petInfo.controlFeatureId or 0
	petInfo.breedTalent = petInfo.breedTalent or {}
	petInfo.bookNum = petInfo.bookNum or 0
	petInfo.time = petInfo.time or 0

	if not petInfo.basePropertyList then
		petInfo.basePropertyList = {}

		for i = 1, Const.BASE_PROPERTY_CNT do
			petInfo.basePropertyList[i] = {
				indLv = 0,
				iLvLn = 0
			}
		end
	end

	return petInfo
end

function NpcDuelStartCtrl:setPetPreviewTipsOpen(open)
	local count = self.petPreviewTipsOpenCount or 0

	if open then
		count = count + 1
	else
		count = count - 1
	end

	if count < 0 then
		count = 0
	end

	self.petPreviewTipsOpenCount = count

	self:syncPetPreviewCameraState()
end

function NpcDuelStartCtrl:syncPetPreviewCameraState()
	if not self:isPetPreviewUISceneReady() then
		return
	end

	if not self.petPreviewUIScene.enableCamera then
		return
	end

	local enable = (self.petPreviewTipsOpenCount or 0) > 0

	self.petPreviewUIScene:enableCamera(enable)
end

function NpcDuelStartCtrl:setPetInfoTooltip(button, getPetInfoFunc, isPlayer)
	button.tooltipTemplateUrl = "$UI_Pop_PetInfo_Tips.prefab"

	if isPlayer then
		button:SetVerticalAlignment(CS.XGUI.EVerticalAlignment.Bottom)
		button:SetPopupDirection(CS.XGUI.EPopupDirection.Right)
	else
		button:SetVerticalAlignment(CS.XGUI.EVerticalAlignment.Bottom)
		button:SetPopupDirection(CS.XGUI.EPopupDirection.Left)
	end

	local tooltipState = {}

	function button.luaRenderTooltip(btn, popup)
		tooltipState.detail = self:renderPetInfoCard(self:ensurePetInfoDefaults(getPetInfoFunc()), popup, btn)
		self.petInfoDetail = tooltipState.detail
	end

	function button.luaTooltipPopup(_, flag)
		self:setPetPreviewTipsOpen(ToBool(flag))

		if not flag and self.petInfoDetail == tooltipState.detail then
			self.petInfoDetail = nil
		end

		if not flag then
			tooltipState.detail = nil
		end
	end
end

function NpcDuelStartCtrl:renderNpcPetItem(button, index, data)
	local petData = data.petData
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local panelCPUContainer = objectReference:GetRefValue("panelCPUContainer")
	local previewPetInfo = pg.me:getNpcDuelPreviewBotPetInfo(index + 1)
	local label = previewPetInfo and previewPetInfo.label or data.petInfo.label
	local gender = previewPetInfo and previewPetInfo.gender or data.petInfo.gender
	local level = previewPetInfo and previewPetInfo.level or data.petInfo.level

	iconUImage.url = LuaUIUtils.getPetIcon(petData.iconName, LuaUIUtils.PET_ICON, label, gender)

	button:TryChangePage("Type", Utils.isLabelShiny(label) and 1 or 0)

	local prototypeData = PetPrototypeData[data.petInfo.templateId]
	local elementType = prototypeData.elementType or {}
	local _, elementNames = LuaUIUtils.getElementInfo(petData.elementType, ElementNameToId[elementType[1]])

	self:setElements(panelCPUContainer, level, elementNames, button, data)
	self:setPetInfoTooltip(button, function()
		return PetManagementDataHelper.setUpPetInfo(previewPetInfo)
	end, false)
end

function NpcDuelStartCtrl:renderPetItem(button, index, data, isPlayer)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local panelCPUContainer = objectReference:GetRefValue("panelCPUContainer")
	local recommendTransform = objectReference:GetRefValue("recommendTransform")

	iconUImage.url = LuaUIUtils.getPetIcon(data.iconName, LuaUIUtils.PET_ICON, data.label, data.gender)

	local pet = pg.me:getPetInfo(data.id)
	local level = pet and pet.level or 0

	self:setElements(panelCPUContainer, level, data.elementNames, button, data)
	self:refreshHeadRecommendElement(recommendTransform, data.elementNames)
	button:TryChangePage("Type", Utils.isLabelShiny(data.label) and 1 or 0)
	button:TryChangePage("state", data.isBan and 1 or 0)
	self:setPetInfoTooltip(button, function()
		local petInfo = PetManagementDataHelper.setUpPetInfo(pet)

		return petInfo
	end, isPlayer)
end

function NpcDuelStartCtrl:setElements(panelCPUContainer, level, elementNames, button, data)
	local view = self.view
	local duelId, variantId = self.curNpcDuelId, self.curNpcDuelVariantId

	PetCardAsyncUtils.renderCP(panelCPUContainer, ClientTextUtils.formatShortLevel(level), elementNames, function()
		return self._isOpen and self.view == view and view and not view._destroyed and self.curNpcDuelId == duelId and self.curNpcDuelVariantId == variantId and NotNil(button) and button.dataFromUList == data
	end)
end

function NpcDuelStartCtrl:renderPetInfoCard(petData, component, tooltipButton)
	return NpcDuelStartPetDetail.new(component, petData, self, tooltipButton)
end

function NpcDuelStartCtrl:onPetIntimacyChanged(info)
	if self.petInfoDetail then
		self.petInfoDetail:onPetIntimacyChanged(info)
	end
end

function NpcDuelStartCtrl:refreshHeadRecommendElement(recommendTransform, elementNames)
	if #elementNames <= 0 then
		recommendTransform.gameObject:SetActiveEx(false)
	elseif #elementNames == 1 then
		local element1 = elementNames[1].element

		recommendTransform.gameObject:SetActiveEx(self:IsRecommendElement(element1))
	else
		local element1 = elementNames[1].element
		local element2 = elementNames[2].element
		local showRec = self:IsRecommendElement(element1) or self:IsRecommendElement(element2)

		recommendTransform.gameObject:SetActiveEx(showRec)
	end
end

function NpcDuelStartCtrl:onPetFormationUpdate()
	self:refreshLeftPlayer()
	self:refreshGroupSelector()
	self:refreshTopRecommendPet()
end

function NpcDuelStartCtrl:getCurGroupNameContent()
	local groupData = self.model:getGroupNameInfo(pg.me.curPetFormationIndex)

	if groupData.customName and groupData.customName ~= "" then
		return groupData.customName
	end

	return pg.getGameString("DEFAULT_GROUP_NAME") .. " " .. groupData.idx
end

function NpcDuelStartCtrl:refreshCurGroupName()
	local objectReference = self.view.btnSwitchUSelector:GetComponent("ObjectReference")

	if IsNil(objectReference) then
		return
	end

	local groupNameContent = self:getCurGroupNameContent()
	local groupName = objectReference:GetRefValue("groupName")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	if not IsNil(groupName) then
		ClientTextUtils.setText(groupName, groupNameContent)
	end

	if not IsNil(txtNameUText) then
		ClientTextUtils.setText(txtNameUText, groupNameContent)
	end
end

function NpcDuelStartCtrl:refreshGroupSelector()
	self:refreshCurGroupName()

	function self.view.btnSwitchUSelector.luaRenderPopup(_, list)
		local cfg = self:getNpcDuelCfg() or EMPTY_TABLE
		local groupInfos = self.model:getGroupInfos()

		lume.reverseInPlace(groupInfos)

		local groupId = pg.me.curPetFormationIndex
		local selectGroupId = pg.me.curPetFormationIndex

		function list.luaRenderItem(button, _, data)
			local formationIndex = data.idx

			button.name = formationIndex

			local objRef = button:GetComponent("ObjectReference")
			local nameUText = objRef:GetRefValue("nameUText")
			local numCPUText = objRef:GetRefValue("numCPUText")
			local btnRenameUButton = objRef:GetRefValue("btnRenameUButton")
			local keyUWidget = objRef:GetRefValue("keyUWidget")
			local listUList = objRef:GetRefValue("listUList")

			if not IsNil(btnRenameUButton) then
				btnRenameUButton.gameObject:SetActiveEx(false)
			end

			if not IsNil(keyUWidget) then
				keyUWidget:SetForceInactive(CS.XGUI.ForceInactiveSource.Business, true)
			end

			local groupData = self.model:getGroupNameInfo(formationIndex)

			if groupData.customName and groupData.customName ~= "" then
				ClientTextUtils.setText(nameUText, groupData.customName)
			else
				ClientTextUtils.setText(nameUText, pg.getGameString("DEFAULT_GROUP_NAME"), " ", groupData.idx)
			end

			local totalCp = 0

			for i = 1, #groupData.pets do
				totalCp = totalCp + groupData.pets[i].cp
			end

			ClientTextUtils.setText(numCPUText, "CP: ", totalCp)

			local tCount = lume.count(groupData.pets)

			if tCount < self.MAX_FIGHT_PETS_COUNT then
				for _ = 1, self.MAX_FIGHT_PETS_COUNT - tCount do
					local t = {}

					t.empty = true
					groupData.pets[#groupData.pets + 1] = t
				end
			end

			function listUList.luaRenderItem(button1, index1, data)
				local objectReference = button1:GetComponent("ObjectReference")
				local iconUImage = objectReference:GetRefValue("iconUImage")
				local recommendRectTransform = objectReference:GetRefValue("recommendRectTransform")

				button1.draggable = false
				button1.navForceNonInteractable = true

				if data.empty then
					button1:TryChangePage("state", 2)
					button1:TryChangePage("Ban", 0)
					LuaUIUtils.renderPetHeadFlashBgAndFrame(objectReference, false)
				else
					local pet = pg.me.pets[data.id]
					local templateId = pet and pet.templateId
					local isBan = isPetBanned(cfg, templateId)

					button1:TryChangePage("state", isBan and 1 or 0)
					button1:TryChangePage("Ban", isBan and 1 or 0)

					local shinyStyle = data.shinyStyle or pet and pet.shinyStyle or 0

					LuaUIUtils.renderPetHeadFlashBgAndFrame(objectReference, data.isShiny, shinyStyle)

					local pData = PetData[templateId] or {}
					local _, elementNames = LuaUIUtils.getElementInfo(pData.elementType)

					self:refreshHeadRecommendElement(recommendRectTransform, elementNames)
					iconUImage:SetUrlWithCallback(LuaUIUtils.getPetIcon(data.iconName, LuaUIUtils.PET_ICON, data.label, data.gender), function()
						return
					end)
				end
			end

			listUList:SetList(groupData.pets)

			function button.luaClick()
				self:switchGroupToIdx(formationIndex)
			end
		end

		function list.luaFinishRender(subList)
			local btns = subList:GetAllButtons()

			for i = 0, btns.Length - 1 do
				local btn = btns[i]
				local selectBtnName = tostring(selectGroupId)

				btn:TryChangePage("select", btn.name == selectBtnName and 1 or 0)
				btn:TryChangePage("inUse", btn.name == selectBtnName and 1 or 0)

				local groupData = self.model:getGroupNameInfo(ToInt(btn.name))

				btn:TryChangePage("State", #groupData.pets <= 0 and 1 or 0)

				if btn.name == selectBtnName then
					subList:SelectItem(i)

					local gotoIndex = i - 2

					if gotoIndex < 0 then
						gotoIndex = 0
					end

					subList:GoToItem(btns[gotoIndex], true)

					if pg.game.input:isUsingGamepad() then
						CS.XGUI.Navigation.NavManager.Instance:FocusItem(btns[i])
					end
				end
			end
		end

		list:SetList(groupInfos)
	end

	function self.view.btnSwitchUSelector.luaOnPopupChanged(bol)
		if bol then
			local popup = self.view.btnSwitchUSelector:GetPopupInstance()
			local objRef = popup:GetComponent("ObjectReference")
			local mainUComponent = objRef:GetRefValue("mainUComponent")

			mainUComponent:TryChangePage("UnfoldSet", "Down")
		end

		self.view.blackMaskTransform.gameObject:SetActiveEx(bol)

		self.showConsoleBar_npcDuel_select = bol

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("npcDuel_select", bol)
	end
end

function NpcDuelStartCtrl:switchGroupToIdx(formationIndex)
	local player = pg.me

	if player:isInQuickLinkFormation() or player.quickLinkFormationRequest then
		player:selectSavedPetFormation(formationIndex)
	else
		player:serverMsg("RPC_CS_SelectPrepareFormation", formationIndex)
	end
end

function NpcDuelStartCtrl:refreshBuff()
	local buffInfo = pg.me:getCurBuffInfo()

	if next(buffInfo) then
		self.view.spaceBuffObjectReference.gameObject:SetActiveEx(true)

		self.view.buffIconUImage.url = buffInfo.buffIcon
		self.view.buffNameUSDFText.text = buffInfo.buffName

		ClientTextUtils.setText(self.view.buffNameUSDFText, buffInfo.buffName)

		function self.view.buffSkillUButton.luaRenderTooltip(button, toolTip)
			self:RenderBuffPopup(toolTip)
		end
	else
		self.view.spaceBuffObjectReference.gameObject:SetActiveEx(false)
	end
end

function NpcDuelStartCtrl:RenderBuffPopup(toolTip)
	local objectReference = toolTip:GetComponent("ObjectReference")
	local rootCmp = objectReference:GetRefValue("rootCmp")
	local buffNameUText = objectReference:GetRefValue("buffNameUText")
	local buffDetailUText = objectReference:GetRefValue("buffDetailUText")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local buffInfo = pg.me:getCurBuffInfo()

	if next(buffInfo) then
		rootCmp:TryChangePage("InfoState", "Icon")
		ClientTextUtils.setText(buffNameUText, buffInfo.buffName)
		ClientTextUtils.setText(buffDetailUText, buffInfo.buffDesc)

		iconUImage.url = buffInfo.buffIcon
	end
end

function NpcDuelStartCtrl:refreshPanelTime()
	local npcDuelData = self:getNpcDuelCfg()

	if not npcDuelData then
		return
	end

	local time = npcDuelData.maxDuration

	if time then
		ClientTextUtils.setText(self.view.txtTimeUSDFText, LuaUIUtils.getCountDownFormateText(time, false))
		ClientTextUtils.setText(self.view.txtTitle1USDFText, pg.getGameString("NPCDUEL_BATTLE_MAX_DURATION"))
	else
		ClientTextUtils.setText(self.view.txtTimeUSDFText, "")
		ClientTextUtils.setText(self.view.txtTitle1USDFText, "")
	end

	local winConditionDesc = pg.me:getNpcDuelWinCondDesc()

	if not string.isNilOrEmpty(winConditionDesc) then
		ClientTextUtils.setText(self.view.txtSubUSDFText, pg.getLocalizationText(winConditionDesc))
		ClientTextUtils.setText(self.view.txtTitle2USDFText, pg.getGameString("NPCDUEL_BATTLE_WIN_CONDITION"))
	else
		self.txtTitle2USDFText = ""
		self.txtSubUSDFText = ""

		ClientTextUtils.setText(self.view.txtSubUSDFText, "")
		ClientTextUtils.setText(self.view.txtTitle2USDFText, "")
	end
end

return NpcDuelStartCtrl
