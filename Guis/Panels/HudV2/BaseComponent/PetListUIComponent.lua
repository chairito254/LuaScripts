-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\PetListUIComponent.lua

local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local ClientUtils = require("Utils.ClientUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local BuffUIUtils = require("Utils.BuffUIUtils")
local PetListUIUtils = require("Utils.PetListUIUtils")
local AbilityUtils = require("Common.Utils.AbilityUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientAbilityUtils = require("Utils.ClientAbilityUtils")
local AbilityUIUtils = require("Utils.AbilityUIUtils")
local CombatActionTool = require("Common.Ability.CombatActionTool")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local GamePadConst = require("Guis.GamePad.GamePadConst")
local AbilityConst = require("Common.Const.AbilityConst")
local AddressDataConst = require("Const.AddressDataConst")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local SysConfigData = require("Data.sys_config_data")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local NoticeDef = require("Common.NoticeDef")
local MessageName = require("Const.MessageName")
local UIStringPool = require("Guis.Utils.UIStringPool")
local lume = require("Core.Common.lume")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local ToBool = ToBool
local NotNil = NotNil
local pg = pg
local MAX_PET_COUNT = 4
local INVALID_ITEM = -1
local PET_TEAM_PROGRESS_START_TIME = 0.25
local PetListUIComponent = Class.LightClass("PetListUIComponent", HudBaseComponent)

PetListUIComponent.messages = {
	[MessageName.SCENE_LOADED] = {
		"refreshQuickSwitchPetTeamVisible",
		true
	},
	[MessageName.MODULE_ENABLE_CHANGED] = {
		"onModuleEnableChanged",
		true
	},
	[MessageName.ROGUE_EXTRA_TEMP_PET_STATE_CHANGE] = {
		"onExtraTempPetStateChange",
		true
	},
	[MessageName.MAIN_PLAYER_EP_CHANGE] = {
		"onPlayerEpChange",
		true
	},
	[MessageName.SPECIAL_ATTACK_MODE_CHANGE] = {
		"onPlayerEpChange",
		true
	},
	[MessageName.ON_ABILITY_EP_COST_CHANGED] = {
		"onPlayerEpChange",
		true
	},
	[MessageName.PET_HP_CHANGE] = {
		"refreshPossessHp",
		true
	},
	[MessageName.SWITCH_PET_CD_UPDATE] = {
		"onSwitchPetCDUpdate",
		true
	},
	[MessageName.PET_ALIVE_CHANGE] = {
		"refreshPetAlive",
		true
	},
	[MessageName.LOCKED_TARGET_CHANGE] = {
		"refreshPetListOnLockedTgtChange",
		true
	},
	[MessageName.PLAYER_COMBAT_STATUS_UPDATE] = {
		"onPlayerCombatStatusUpdate",
		true
	},
	[MessageName.SKILL_SWITCH_UPDATE] = {
		"refreshChangeState",
		true
	},
	[MessageName.ON_CONTROL_ENT] = {
		"refreshPetListOnControlEntChange",
		true
	},
	[MessageName.COMBAT_PET_CHANGED] = {
		"refreshPetListOnCombatPetChange",
		true
	},
	[MessageName.COMBAT_PET_TEMPLATE_CHANGE] = {
		"refreshHudPetListByEnt",
		true
	},
	[MessageName.ON_SPACE_BATTLE_MODE_CHANGE] = {
		"refreshPetListOnBattleModeChange",
		true
	},
	[MessageName.BUFF_CHANGE] = {
		"onBuffChange",
		true
	},
	[MessageName.ON_BUFF_ADD] = {
		"onBuffAdd",
		true
	},
	[MessageName.ON_BUFF_REMOVE] = {
		"onBuffRemove",
		true
	},
	[MessageName.ON_BUFF_EXPIRED_TIME_CHANGE] = {
		"onBuffExpiredTimeChange",
		true
	},
	[MessageName.BUFF_LAYER_CHANGE] = {
		"onBuffLayerChange",
		true
	},
	[MessageName.PLAYER_PET_CUR_ABILITY_CHANGED] = {
		"onPetCurEquipAbilityChange",
		true
	},
	[MessageName.PET_LEVEL_CHANGED] = {
		"onPetLevel",
		true
	},
	[MessageName.PET_ADD_EXP] = {
		"onPetLevel",
		true
	},
	[MessageName.PLAYER_PET_CUR_PROPERTY_CHANGED] = {
		"onPetCrownStateChange",
		true
	},
	[MessageName.PET_NEW_PROP_CHANGE] = {
		"onPetCrownStateChange",
		true
	},
	[MessageName.PET_PROP_LEARN_CHANGE] = {
		"onPetCrownStateChange",
		true
	},
	[MessageName.SKILL_CD_END_TIME_UPDATE] = {
		"onSupportSkillCdUpdate",
		true
	},
	[MessageName.PREPARE_PETS_UPDATE] = {
		"refreshHudPetList",
		true
	},
	[MessageName.PET_SHOW_HEAL_EFFECT] = {
		"onShowPetHealEffect",
		true
	},
	[MessageName.SHIELD_CHANGE] = {
		"refreshPetShieldByPetEnt",
		true
	},
	[MessageName.SHIELD_BREAK] = {
		"refreshPetShieldBreakByPetEnt",
		true
	},
	[MessageName.FIRST_ENTER_TEAM] = {
		"refreshQuickSwitchPetTeamVisible",
		true
	},
	[MessageName.LEAVE_TEAM] = {
		"refreshQuickSwitchPetTeamVisible",
		true
	},
	[MessageName.LEAVE_CATCH_MODE_ST] = {
		"leaveLevelUpInCatch",
		true
	},
	[MessageName.ENTER_EXIT_DELAY_EXPLORE_STATE] = {
		"refreshPetListOnDelayExploreChange",
		true
	},
	[MessageName.EXIT_EXIT_DELAY_EXPLORE_STATE] = {
		"refreshPetListOnDelayExploreChange",
		true
	},
	[MessageName.MODIFY_PET_FORMATION] = {
		"onPetFormationModified",
		true
	},
	[MessageName.FIGHT_GROUP_CHANGE] = {
		"onPetFormationModified",
		true
	},
	[MessageName.CHARACTER_STATE_CHANGED] = {
		"onCharacterStateChanged",
		true
	},
	[MessageName.PAWN_PET_SUMMON_ROLE_CHANGED] = {
		"refreshPetListOnDelayExploreChange",
		true
	},
	[MessageName.ON_BUFF_FORBID_ABILITY_CHANGED] = {
		"refreshPetListOnDelayExploreChange",
		true
	},
	[MessageName.ON_BUFF_CONTROL_ST_CHANGED] = {
		"onCharacterStateChanged",
		true
	},
	[MessageName.MAIN_PET_ENTER_SPACE] = {
		"refreshHudPetListByEnt",
		true
	},
	[MessageName.DUNGEON_TEAMMATEVIEW_CHANGE] = {
		"onTeammateViewChange",
		true
	},
	[MessageName.PET_EXPLORE_STATE_CHANGED] = {
		"onQuickSwitchPetTeamStateChanged",
		true
	},
	[MessageName.SPECIAL_STATE_CHANGE] = {
		"onQuickSwitchPetTeamStateChanged",
		true
	},
	[MessageName.SKILL_VISIBLE_CHANGE] = {
		"onQuickSwitchPetTeamStateChanged",
		true
	},
	[MessageName.PLAYER_CUR_SKILL_MAP] = {
		"onQuickSwitchPetTeamSkillMapChanged",
		true
	},
	[MessageName.ON_CONTROL_ENT_CHANGED] = {
		"onQuickSwitchPetTeamStateChanged",
		true
	},
	[MessageName.CONTROL_STATE_CHANGE] = {
		"onQuickSwitchPetTeamControlStateChanged",
		true
	},
	[MessageName.CHANGE_HUD_SKILL_EX] = {
		"onQuickSwitchPetTeamStateChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onPetTeamInputChanged",
		true
	},
	[MessageName.INPUT_GAMEPAD_CONTROL_MODE_CHANGE] = {
		"onPetTeamInputChanged",
		true
	}
}

function PetListUIComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.petUList = self.objectReference:GetRefValue("listPetUList")
	self.keyHintUWidget = self.objectReference:GetRefValue("keyHintUWidget")
	self.keyUButton = self.objectReference:GetRefValue("keyUButton")

	local keyBtnObjectReference = self.keyUButton:GetComponent("ObjectReference")

	self.switchPetTeamHotKeyContent = keyBtnObjectReference:GetRefValue("keyHotKeyContent")
	self.petTeamLongPressProgressContainer = keyBtnObjectReference:GetRefValue("progressPressContainerUContainer")
	self.panelUComponent = self.objectReference:GetRefValue("panelUComponent")
	self.quickSwitchTeamPanelTransform = self.objectReference:GetRefValue("quickSwitchTeamPanelTransform")
	self.panelTeamSelUContainer = self.objectReference:GetRefValue("panelTeamSelUContainer")
	self.showAnim = self.objectReference:GetRefValue("showAnim")
end

function PetListUIComponent:initView()
	self:initViewState()
	self:initPetListNecessaryTable()
	self:initCustomKeyBinding()

	function self.petUList.luaRenderItem(button, index, data)
		local petIdx = index + 1

		if data.tIndex == 0 then
			self:_cachePetBtnComponent(button, petIdx)
			self:_initPetBtnListener(button, petIdx)
			self:refreshPet(button, petIdx, data)
		elseif data.tIndex == 1 then
			button.enabledLongPress = true
			button.longPressDelay = 0.1

			self:_cacheSupportPetBtnComponent(button, petIdx)
			self:refreshSupportPet(button, petIdx)
		end
	end

	function self.petUList.luaClick(button, data)
		if data.index == nil or data.index == -1 then
			return
		end

		if data.tIndex == 0 then
			self:clickPet(data.index)
		end
	end

	self:initQuickSwitchPetTeamView()
	self:refreshPetListVisible()
	self:refreshHudPetList(true)
end

function PetListUIComponent:initViewState()
	self.showPetList = true
	self.showQuickSwitchPetTeam = true
	self.quickSwitchPetTeamPanelOpened = false
	self.gamepadPetTeamPressControl = nil
	self.gamepadPetTeamShortPressButton = nil
	self.gamepadPetTeamLongPressTimer = nil
	self.spaceBattleModeDirty = true
	self.isListInit = false

	local player = pg.me

	self.curSelectedPetIndex = player.curIndex
	self.curPlayerInFuse = not player:isControllingMaster()
	self.curPetMaxCnt = #player.petPrepareList
end

function PetListUIComponent:initPetListNecessaryTable()
	self.buffDisappearHintTimer = {}

	if jit then
		local table_new = require("table.new")

		self.petInfoList = table_new(4, 0)
		self.petBtnRefList = table_new(4, 0)
		self.petLevelUpCmdList = table_new(4, 0)
		self.petLevelUpTimer = table_new(4, 0)
		self.recommendTimer = table_new(4, 0)
		self.lastShowHealEffectTimeMap = table_new(4, 0)
		self.petSheildActiveRecords = table_new(4, 0)
		self.petSheildIsInBreakRecords = table_new(4, 0)
		self.delayHideBarShieldTimers = table_new(4, 0)
		self.petLevelUpContents = table_new(4, 0)
		self.petLevelUpObjRefs = table_new(4, 0)
		self.curPetBuffLists = table_new(4, 0)
	else
		self.petInfoList = {}
		self.petBtnRefList = {}
		self.petLevelUpCmdList = {}
		self.petLevelUpTimer = {}
		self.recommendTimer = {}
		self.lastShowHealEffectTimeMap = {}
		self.petSheildActiveRecords = {}
		self.petSheildIsInBreakRecords = {}
		self.delayHideBarShieldTimers = {}
		self.petLevelUpContents = {}
		self.petLevelUpObjRefs = {}
		self.curPetBuffLists = {}
	end

	for i = 1, MAX_PET_COUNT do
		self.petInfoList[i] = {
			id = false
		}
		self.petBtnRefList[i] = {
			supportSkillSceneValid = true,
			supportSkillVisible = true,
			imgTryVisible = false,
			resistState = UIConst.RESIST_STATE.NONE,
			petState = UIConst.PET_LIST_PET_STATE.NORMAL
		}
	end

	PetListUIUtils.fillFollowPetInfos(self.petInfoList)
end

function PetListUIComponent:initCustomKeyBinding()
	local confirmKey = GamePadConst.INDEX_TO_PATH[GamePadConst.FUNCTION_INDEX.A]

	self:addExitPanelTrigger("ConfirmByGamepad", confirmKey, true)

	local switchPetListBind = KeyBindingPro.GetOrAddKeyBindingByName(self.transform.gameObject, "gamepadSwitchPetList")

	switchPetListBind.isVirtual = true
	switchPetListBind.actionPath = "Hud/SwitchPetList"

	function switchPetListBind.luaTrigger(inputInfo)
		return self:handleGamepadSwitchPetList(inputInfo)
	end

	local ctrlKeyBind = KeyBindingPro.GetOrAddKeyBindingByName(self.transform.gameObject, "ctrlKey")

	ctrlKeyBind.isVirtual = true
	ctrlKeyBind.actionPath = "Skill/SupportSkillHint"

	function ctrlKeyBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:setSupportSkillActionPathEnable(true)
		elseif inputInfo.phase == "Canceled" then
			self:setSupportSkillActionPathEnable(false)
		end
	end
end

function PetListUIComponent:onDestroy()
	if self.quickSwitchPetTeamLoading then
		self:onTriggerCloseQuickSwitchPanel(false)
	end

	self.panelTeamSelUContainer = nil
	self.quickSwitchPetTeamLoading = nil
	self.temporaryTeam = nil
	self.temporaryTeamButton = nil
	self.temporaryPetTeamData = nil
	self.temporaryPetTeamLoading = nil

	self:cancelGamepadPetTeamLongPress()

	self.petTeamLongPressProgressContainer = nil

	if self.buffDisappearHintTimer ~= nil then
		for _, timerId in pairs(self.buffDisappearHintTimer) do
			TimerManager.removeTimer(timerId)
		end

		self.buffDisappearHintTimer = nil
	end

	if self.delayHideBarShieldTimers ~= nil then
		for _, timerId in pairs(self.delayHideBarShieldTimers) do
			if timerId then
				TimerManager.removeTimer(timerId)
			end
		end

		self.delayHideBarShieldTimers = nil
	end

	if self.petLevelUpTimer ~= nil then
		for _, timerId in pairs(self.petLevelUpTimer) do
			TimerManager.removeTimer(timerId)
		end

		self.petLevelUpTimer = nil
	end

	if self.recommendTimer ~= nil then
		for _, timerId in pairs(self.recommendTimer) do
			TimerManager.removeTimer(timerId)
		end

		self.recommendTimer = nil
	end

	if self.lastShowHealEffectTimeMap then
		for _, timerId in pairs(self.lastShowHealEffectTimeMap) do
			TimerManager.removeTimer(timerId)
		end

		self.lastShowHealEffectTimeMap = nil
	end

	self.petInfoList = nil
	self.petBtnRefList = nil
	self.petLevelUpCmdList = nil
	self.petSheildActiveRecords = nil
	self.petSheildIsInBreakRecords = nil
	self.petLevelUpContents = nil
	self.petLevelUpObjRefs = nil
	self.curPetBuffLists = nil

	HudBaseComponent.onDestroy(self)
end

function PetListUIComponent:refreshPetListVisible()
	if not self.petUList then
		return
	end

	local visible = pg.game:checkModuleEnable(ClientConst.ModuleKey.PetList)
	local space = pg.space

	if space and space.isMultiRacingDungeon and space:isMultiRacingDungeon() then
		visible = true
	end

	if pg.me and pg.me.isUsingExtraTempPet then
		visible = false
	end

	if self.showPetList ~= visible then
		self.showPetList = visible

		self.petUList:SetActiveByOutOfView(visible, true)
		self:refreshQuickSwitchPetTeamVisible()
	end
end

function PetListUIComponent:refreshHudPetList(isInit)
	if self.isListInit and pg.game.seamless:seam_sys_isSwitchSeamless() then
		return
	end

	if not isInit then
		PetListUIUtils.fillFollowPetInfos(self.petInfoList)
	end

	self.curPetMaxCnt = #pg.me.petPrepareList

	if self.spaceBattleModeDirty then
		if not self.isListInit then
			self.petUList:SetList(self.petInfoList)

			self.isListInit = true
		else
			self.petUList:RefreshList()
		end

		self.spaceBattleModeDirty = false

		return
	end

	for idx = 1, MAX_PET_COUNT do
		local data = self.petInfoList[idx]
		local button = self.petBtnRefList[idx].button

		if data.tIndex == 1 then
			self:refreshSupportPet(button, idx)
		else
			self:refreshPet(button, idx, data)
		end
	end
end

function PetListUIComponent:_refreshPetIcon(petIdx, data)
	local btnRefInfo = self.petBtnRefList[petIdx]
	local icon = btnRefInfo.icon
	local iconUrl = data.iconUrl

	if IsNil(icon) or iconUrl == nil or iconUrl == "" then
		return
	end

	if btnRefInfo.displayedPetIconUrl ~= iconUrl then
		btnRefInfo.displayedPetIconUrl = iconUrl

		icon:SetUrlWithCallback(iconUrl, nil)
	end
end

function PetListUIComponent:refreshPet(button, petIdx, data)
	local valid = data.index ~= INVALID_ITEM

	self:refreshPetBtnVisible(button, data, valid)

	if not valid then
		return
	end

	local btnRefInfo = self.petBtnRefList[petIdx]
	local objectReference = btnRefInfo.objRef

	self:refreshPetTemporaryTeamTag(button, objectReference)
	self:refreshPetCrown(objectReference, data)
	self:refreshPetBtnState(petIdx)
	self:refreshPetState(button, petIdx)
	self:showBtnResist(button, petIdx)
	self:showBtnRecommend(button, petIdx)

	local curPlayerSpace = pg.me and pg.me.space

	if self.spaceBattleModeDirty and self:checkSupportSkillBtnNeedLoad(curPlayerSpace) and btnRefInfo.skillUContainer:CheckURLLoaded() then
		self:_cachePetSupportSkillComponent(btnRefInfo.skillUContainer.content, petIdx)
	end

	self:refreshPetSupportSkillBtnState(btnRefInfo.skillUContainer, petIdx)

	if btnRefInfo.petSupportSkillBtn and btnRefInfo.skillUContainer:CheckURLLoaded() then
		self:refreshSupportSkillCD(btnRefInfo.skillUContainer.content, nil, Utils.getPlayerPetByTeamIndex(pg.me, petIdx), petIdx, nil)
	end

	local isDittoDungeon = curPlayerSpace and curPlayerSpace:isDittoSpace()
	local curImgTryVisible = data.isTrial and not isDittoDungeon

	if btnRefInfo.imgTryVisible ~= curImgTryVisible then
		local imgTryingUContainer = btnRefInfo.itemTryingUContainer

		LuaUIUtils.setUIViewVisible(imgTryingUContainer, curImgTryVisible)

		btnRefInfo.imgTryVisible = curImgTryVisible

		if curImgTryVisible and not imgTryingUContainer:CheckURLLoaded() then
			imgTryingUContainer:LoadDefaultUrlManually(function(context)
				local imgTryObjRef = context:GetComponent("ObjectReference")
				local imgTryText = imgTryObjRef:GetRefValue("textUSDFText")

				ClientTextUtils.setText(imgTryText, pg.getGameString("GLAMOUR_EVENT_TRIAL"))
			end)
		end
	end

	if data.petFunctionTypeIconDirty then
		local functionTypeIcon = btnRefInfo.functionTypeIcon

		functionTypeIcon.url = data.petFunctionTypeIcon
	end

	local cmdList = self.petLevelUpCmdList[petIdx]

	if cmdList ~= nil then
		local nextCmd = cmdList[1]
		local petInfo = self.petInfoList[petIdx]

		if nextCmd == nil or petInfo == nil or nextCmd.petId ~= petInfo.id then
			self:clearLevelUpCmdList(petIdx)

			cmdList = nil
		end
	end

	if not ToBool(cmdList) then
		self:refreshPetLevel(petIdx)
	end

	self:refreshElement(objectReference, petIdx, data)
	self:refreshPetHp(objectReference, petIdx)
	self:_refreshPetIcon(petIdx, data)
	self:refreshBuffList(objectReference, petIdx)
end

function PetListUIComponent:refreshPetTemporaryTeamTag(button, objectReference)
	local isTemporary = pg.me:isInQuickLinkFormation()

	button:TryChangePage("Tag", isTemporary and 1 or 0)

	if isTemporary then
		local txtTag = objectReference:GetRefValue("txtTag")

		ClientTextUtils.setText(txtTag, pg.getGameString("GM_TAB_TEMPORARY"))
	end
end

function PetListUIComponent:refreshPetCrown(objectReference, data, forceRefresh)
	if not objectReference or not data then
		return
	end

	local petCrownUContainer = objectReference:GetRefValue("petCrownUContainer")
	local crownUComponent = objectReference:GetRefValue("crownUComponent")

	if IsNil(petCrownUContainer) and IsNil(crownUComponent) then
		return
	end

	local petChanged = data.crownPetId ~= data.id
	local crownState = data.petCrownState

	if forceRefresh or petChanged or crownState == nil then
		crownState = UIConst.PET_CROWN_STATE.NONE

		local petInfo = data.id and pg.me and not pg.me.inTeammateView and pg.me:getPetInfo(data.id) or nil

		if petInfo and not petInfo:isCatchReporting() then
			local propLevels = pg.game.petManage:getPetPropLevels(petInfo)

			crownState = LuaUIUtils.getPetCrownState(propLevels)
		end

		data.crownPetId = data.id
		data.petCrownState = crownState
	end

	local replayCrown = petChanged == true and crownState ~= UIConst.PET_CROWN_STATE.NONE

	if NotNil(petCrownUContainer) then
		LuaUIUtils.refreshPetCrownContainer(petCrownUContainer, crownState, replayCrown)

		return
	end

	LuaUIUtils.applyPetCrownPage(crownUComponent, crownState, replayCrown)
end

function PetListUIComponent:refreshPetBtnVisible(button, data, valid)
	local needRefreshVisible = data.btnValidDirty

	if needRefreshVisible then
		button:SetActiveByOutOfView(valid)
	end
end

function PetListUIComponent:refreshSupportPet(petButton, petIdx)
	local btnRefInfo = self.petBtnRefList[petIdx]

	btnRefInfo.supportSkillInfo = nil
	btnRefInfo.supportSkillBtnRefInfo = nil

	local objectReference = btnRefInfo.objRef
	local petIcon = btnRefInfo.icon
	local data = self.petInfoList[petIdx]

	self:refreshPetCrown(objectReference, data)

	local player = pg.me
	local preparePetId = player and player.petPrepareList and player.petPrepareList[petIdx]
	local petEntity = Utils.getPlayerPetByTeamIndex(player, petIdx)

	if not petEntity then
		btnRefInfo.supportSkillNameTextCache = nil
		btnRefInfo.displayedPetIconUrl = nil
		petIcon.url = nil

		petButton:TryChangePage("Empty", 1)

		return
	end

	local supportSkillBtn = btnRefInfo.supportSkillBtn

	btnRefInfo.displayedPetIconUrl = data.iconUrl
	petIcon.url = data.iconUrl

	local entityCoreAbilityId = petEntity.coreAbilityId
	local petCoreAbilityId = entityCoreAbilityId

	if not ToBool(petCoreAbilityId) then
		local petInfo = player and preparePetId and player:getPetInfo(preparePetId)

		petCoreAbilityId = petInfo and petEntity.id == preparePetId and petInfo.templateId == petEntity.templateId and AbilityUtils.getCoreAbilityIdByPetInfo(petInfo)
	end

	local abilityInfo, skillBtnRefInfo

	if not ToBool(petCoreAbilityId) then
		btnRefInfo.supportSkillNameTextCache = nil

		petButton:TryChangePage("Empty", 1)

		local btnObjRef = supportSkillBtn:GetComponent("ObjectReference")
		local keyBindingPro = btnObjRef:GetRefValue("keyBindingPro")

		keyBindingPro.actionPath = UIStringPool.getHudPetActionPath(petIdx)
	else
		petButton:TryChangePage("Empty", 0)

		abilityInfo = LuaUIUtils.getSkillInfByAbilityId(petCoreAbilityId, petEntity)
		abilityInfo.actionPath = UIStringPool.getHudPetActionPath(petIdx)
		abilityInfo.pawn = petEntity
		abilityInfo.isSupportPetButton = true
		btnRefInfo.supportSkillNameTextCache = btnRefInfo.supportSkillNameTextCache or {}
		skillBtnRefInfo = AbilityUIUtils.getSkillBtnRefInfo(supportSkillBtn)
		skillBtnRefInfo.nameTextCache = btnRefInfo.supportSkillNameTextCache

		AbilityUIUtils.setSkillBtnBasicInfo(skillBtnRefInfo, abilityInfo)
		AbilityUIUtils.refreshSkillState(skillBtnRefInfo, abilityInfo)
		self:refreshSupportPetUsingState(petButton, btnRefInfo, petEntity)
	end

	self:registerSupportPetSkillBtn(supportSkillBtn, petButton, petIdx, abilityInfo)
	self:refreshBuffList(objectReference, petIdx)

	if ToBool(entityCoreAbilityId) then
		btnRefInfo.supportSkillInfo = abilityInfo
		btnRefInfo.supportSkillBtnRefInfo = skillBtnRefInfo
	end
end

function PetListUIComponent:refreshSupportPetUsingState(petButton, btnRefInfo, petEntity)
	local using = petEntity.id == pg.me.curCombatPetId and Utils.isSupportPet(petEntity, true)

	petButton:TryChangePage("State", using and 1 or 0)

	if using and not pg.global.ui.uiMgr:CheckIsMobileInteract() then
		self:loadSupportPetUsingEffect(petButton, btnRefInfo)
	end
end

function PetListUIComponent:loadSupportPetUsingEffect(petButton, btnRefInfo)
	local container = btnRefInfo.objRef:GetRefValue("vXWidgetUContainer")

	if container:CheckURLLoaded() or btnRefInfo.loadingSupportUsingEffect == container then
		return
	end

	btnRefInfo.loadingSupportUsingEffect = container

	container:LoadDefaultUrlManually(function(content)
		if btnRefInfo.loadingSupportUsingEffect == container then
			btnRefInfo.loadingSupportUsingEffect = nil
		end

		if IsNil(content) or IsNil(petButton) or btnRefInfo.button ~= petButton then
			return
		end

		local _, page = petButton:TryGetCurrentPage("State")

		if page == 1 then
			petButton:InvokeCallback(CS.XGUI.EInvokeTime.User1)
		end
	end)
end

function PetListUIComponent:refreshSupportPetSkillState(petButton, petIdx, refreshCD, refreshUsing)
	local btnRefInfo = self.petBtnRefList[petIdx]
	local skillInfo = btnRefInfo.supportSkillInfo
	local petEntity = Utils.getPlayerPetByTeamIndex(pg.me, petIdx)

	if not skillInfo or not petEntity or btnRefInfo.button ~= petButton or skillInfo.pawn ~= petEntity or skillInfo.abilityId ~= petEntity.coreAbilityId then
		self:refreshSupportPet(petButton, petIdx)

		return
	end

	if refreshUsing then
		self:refreshSupportPetUsingState(petButton, btnRefInfo, petEntity)
	end

	local skillBtnRefInfo = btnRefInfo.supportSkillBtnRefInfo

	if refreshCD then
		AbilityUIUtils.refreshSkillState(skillBtnRefInfo, skillInfo)
	else
		AbilityUIUtils.refreshCostState(skillBtnRefInfo, skillInfo)
	end
end

function PetListUIComponent:setPetSupportSkillBtn(supportSkillUContainer, petIdx)
	self:refreshPetSupportSkillBtnState(supportSkillUContainer, petIdx)

	local btnSkillUButton = supportSkillUContainer.content
	local btnObjRef = btnSkillUButton:GetComponent("ObjectReference")
	local keyHotKeyContent = btnObjRef:GetRefValue("keyHotKeyContent")

	keyHotKeyContent:SetHotKeyPaths(UIStringPool.getHudPetActionPath(petIdx))
	keyHotKeyContent.gameObject:SetActiveEx(false)

	local keyBinding = btnSkillUButton:GetComponent("KeyBindingPro")

	keyBinding.actionPath = UIStringPool.getHudSupportPetActionPath(petIdx)
	keyBinding.isVirtual = true

	function keyBinding.luaTrigger(inputInfo)
		if pg.game.input:isUsingGamepad() then
			local hudV2 = pg.global.ui.hudV2

			if hudV2 and hudV2.RD and hudV2.RD.skill and hudV2.RD.skill.blockEvents then
				return true
			end
		end

		if inputInfo.phase == "Performed" then
			btnSkillUButton:OnClickSimulate()
		end
	end

	function btnSkillUButton.luaClick()
		if not self.showPetList then
			return
		end

		local petEntId = petIdx and pg.me.petPrepareList[petIdx]
		local petEntity = petEntId and pg.getEntity(petEntId)

		if not petEntity then
			return
		end

		local lockedActorId = pg.me.lockedActorId ~= 0 and pg.me.lockedActorId or nil
		local curPetCoreAbilityId = petEntity.coreAbilityId
		local result, reason = petEntity:checkCanCastAbility(curPetCoreAbilityId, lockedActorId)

		if not result then
			local noticeId = Utils.abilityReason2noticeId(reason)

			if NoticeDef.FAIL ~= noticeId then
				pg.global.showBubbleMessageById(noticeId)
			end

			return
		end

		pg.me:switchToPetByIndex(petIdx, true, curPetCoreAbilityId)
	end
end

function PetListUIComponent:loadPetSupportSkill(petIdx)
	local btnRefInfo = self.petBtnRefList[petIdx]
	local container = btnRefInfo.skillUContainer

	if container:CheckURLLoaded() then
		self:onPetSupportSkillLoaded(petIdx, btnRefInfo, container, container.content)

		return
	end

	if btnRefInfo.supportSkillLoading == container then
		return
	end

	btnRefInfo.supportSkillLoading = container

	container:LoadDefaultUrlManually(function(content)
		if btnRefInfo.supportSkillLoading == container then
			btnRefInfo.supportSkillLoading = nil
		end

		self:onPetSupportSkillLoaded(petIdx, btnRefInfo, container, content)
	end)
end

function PetListUIComponent:onPetSupportSkillLoaded(petIdx, btnRefInfo, container, content)
	if not self.view or not self.petBtnRefList or not self.petInfoList or self.petBtnRefList[petIdx] ~= btnRefInfo or btnRefInfo.skillUContainer ~= container then
		return
	end

	local data = self.petInfoList[petIdx]

	if not data or data.index == INVALID_ITEM or data.tIndex ~= 0 then
		return
	end

	if IsNil(content) then
		logger:error("Failed to load HUD pet support skill, petIdx, url: ", petIdx, container.defaultUrl)

		return
	end

	self:_cachePetSupportSkillComponent(content, petIdx)
	self:setPetSupportSkillBtn(container, petIdx)
	container:SetActiveByOutOfView(btnRefInfo.supportSkillVisible and not btnRefInfo.isSelected)
	self:refreshSupportSkillCD(content, nil, pg.getEntity(data.id), petIdx, nil)
end

function PetListUIComponent:refreshPetSupportSkillBtnState(supportSkillUContainer, petIdx)
	local petInfo = self.petInfoList[petIdx]
	local petEntity = pg.getEntity(petInfo.id)

	if not supportSkillUContainer then
		return
	end

	local btnRefInfo = self.petBtnRefList[petIdx]
	local btnSkillUButton = btnRefInfo.petSupportSkillBtn
	local petCoreAbilityId = petEntity and petEntity.coreAbilityId
	local hasEquipSupportSkill = petEntity ~= nil and LuaUIUtils.checkHasEquipCoreAbility(petEntity)
	local isNormalBattleMode = petEntity ~= nil and (not petEntity.space or petEntity.space.battleMode == 0)

	btnRefInfo.supportSkillSceneValid = self:checkSupportSkillBtnNeedLoad(pg.me and pg.me.space)

	local canShowSupportSkillBtn = isNormalBattleMode and hasEquipSupportSkill and btnRefInfo.supportSkillSceneValid

	if btnRefInfo.supportSkillVisible ~= canShowSupportSkillBtn then
		btnRefInfo.supportSkillVisible = canShowSupportSkillBtn

		supportSkillUContainer:SetActiveByOutOfView(canShowSupportSkillBtn and not btnRefInfo.isSelected)
	end

	if not canShowSupportSkillBtn then
		if not hasEquipSupportSkill then
			btnRefInfo.petCoreAbilityId = nil
			btnRefInfo.supportSkillEpCost = nil
		end

		return
	end

	if not btnSkillUButton or btnSkillUButton ~= supportSkillUContainer.content then
		if not btnRefInfo.isSelected then
			self:loadPetSupportSkill(petIdx)
		end

		return
	end

	if btnRefInfo.petCoreAbilityId ~= petCoreAbilityId then
		btnRefInfo.petCoreAbilityId = petCoreAbilityId

		local iconSkillUImage = btnRefInfo.iconSkillUImage
		local skillCostUSDFText = btnRefInfo.skillCostUSDFText
		local skillInfo = LuaUIUtils.getSkillInfByAbilityId(petCoreAbilityId, petEntity)

		iconSkillUImage.url = skillInfo.skillIcon

		local skillCost, epCostValid = LuaUIUtils.getRealSkillCost(skillInfo, petEntity, petCoreAbilityId, btnRefInfo.skillCostData)

		skillCost = skillCost or 0
		btnRefInfo.supportSkillEpCost = skillCost

		ClientTextUtils.setText(skillCostUSDFText, UIStringPool.getTwoDigitText(skillCost))

		if not epCostValid or not petEntity:checkAbilityCd(petCoreAbilityId) then
			btnSkillUButton:TryChangePage("Ready", 0)
		elseif btnSkillUButton:TryChangePage("Ready", 1) then
			self:loadPetSupportSkillReadyFx(petIdx)
		end
	end
end

function PetListUIComponent:refreshPetSupportSkillBtnReady(petIdx, ignoreCdCheck)
	local petInfo = self.petInfoList[petIdx]
	local petEntity = pg.getEntity(petInfo.id)

	if not petEntity then
		return
	end

	local btnRefInfo = self.petBtnRefList[petIdx]
	local btnSkillUButton = btnRefInfo.petSupportSkillBtn

	if not btnSkillUButton then
		return
	end

	local petCoreAbilityId = petEntity.coreAbilityId
	local _, epCostValid = LuaUIUtils.getRealSkillCost(nil, petEntity, petCoreAbilityId, btnRefInfo.skillCostData)

	if not epCostValid or not ignoreCdCheck and not petEntity:checkAbilityCd(petCoreAbilityId) then
		btnSkillUButton:TryChangePage("Ready", 0)
	elseif btnSkillUButton:TryChangePage("Ready", 1) then
		self:loadPetSupportSkillReadyFx(petIdx)
	end
end

function PetListUIComponent:refreshPetSupportSkillEpCost(petIdx)
	local petInfo = self.petInfoList[petIdx]
	local petEntity = pg.getEntity(petInfo.id)

	if not petEntity then
		return
	end

	local btnRefInfo = self.petBtnRefList[petIdx]
	local btnSkillUButton = btnRefInfo.petSupportSkillBtn

	if not btnSkillUButton then
		return
	end

	if not LuaUIUtils.checkHasEquipCoreAbility(petEntity) then
		btnRefInfo.petCoreAbilityId = nil
		btnRefInfo.supportSkillEpCost = nil

		return
	end

	local petCoreAbilityId = petEntity.coreAbilityId
	local skillCost, epCostValid = LuaUIUtils.getRealSkillCost(nil, petEntity, petCoreAbilityId, btnRefInfo.skillCostData)

	skillCost = skillCost or 0

	local skillCostUSDFText = btnRefInfo.skillCostUSDFText

	if btnRefInfo.supportSkillEpCost ~= skillCost then
		btnRefInfo.supportSkillEpCost = skillCost

		ClientTextUtils.setText(skillCostUSDFText, UIStringPool.getTwoDigitText(skillCost))
	end

	if not epCostValid or not petEntity:checkAbilityCd(petCoreAbilityId) then
		btnSkillUButton:TryChangePage("Ready", 0)
	elseif btnSkillUButton:TryChangePage("Ready", 1) then
		self:loadPetSupportSkillReadyFx(petIdx)
	end
end

function PetListUIComponent:loadPetSupportSkillReadyFx(petIdx)
	local btnRefInfo = self.petBtnRefList[petIdx]
	local container = btnRefInfo.skillReadyFxUContainer

	if container:CheckURLLoaded() or btnRefInfo.loadingSkillReadyFx == container then
		return
	end

	btnRefInfo.loadingSkillReadyFx = container

	container:LoadDefaultUrlManually(function()
		if btnRefInfo.loadingSkillReadyFx == container then
			btnRefInfo.loadingSkillReadyFx = nil
		end
	end)
end

function PetListUIComponent:checkSupportSkillBtnNeedLoad(curPlayerSpace)
	if curPlayerSpace then
		if Utils.isWorldRacingDungeonSpaceType(curPlayerSpace.spaceType) then
			return false
		end

		if curPlayerSpace:isHomeland() then
			return false
		end

		if curPlayerSpace.sceneId == Const.SCENE_ID.ARK then
			return false
		end
	end

	return true
end

function PetListUIComponent:onTeammateViewChange()
	self:onQuickSwitchPetTeamStateChanged()
	self:refreshHudPetList()
end

function PetListUIComponent:setSupportSkillActionPathEnable(enable)
	local player = pg.me

	if not player then
		return
	end

	local curPlayerSpace = player.space

	if curPlayerSpace and curPlayerSpace:isSupportPetMode() then
		return
	end

	if not self:checkSupportSkillBtnNeedLoad(curPlayerSpace) then
		return
	end

	for i = 1, self.curPetMaxCnt do
		local hasEquipSupportSkill = false
		local petEntity = Utils.getPlayerPetByTeamIndex(player, i)

		if petEntity then
			local petCoreAbilityId = petEntity.coreAbilityId

			hasEquipSupportSkill = LuaUIUtils.checkHasEquipCoreAbility(petEntity)
		end

		local btnRefInfo = self.petBtnRefList and self.petBtnRefList[i]
		local supportSkillVisible = btnRefInfo and btnRefInfo.supportSkillVisible and not btnRefInfo.isSelected

		if hasEquipSupportSkill and supportSkillVisible then
			local button = self:getButtonByIdx(i)

			if button then
				button:TryChangePage("HaveSkillKey", enable and 1 or 0)
			end
		end
	end
end

function PetListUIComponent:onSupportSkillCdUpdate(info)
	if not info or not info.abilityId then
		return
	end

	for i = 1, self.curPetMaxCnt do
		local petEntity = Utils.getPlayerPetByTeamIndex(pg.me, i)

		if petEntity and petEntity.coreAbilityId == info.abilityId then
			local coreAbilityId = petEntity.coreAbilityId
			local button = self:getButtonByIdx(i)

			if button then
				local data = self.petInfoList[i]

				if data.tIndex == 0 then
					local skillUContainer = self.petBtnRefList[i].skillUContainer
					local skillComponent = skillUContainer.content

					if skillComponent then
						self:refreshSupportSkillCD(skillComponent, skillUContainer, petEntity, i, self.refreshPetSupportSkillBtnReady)
					end
				elseif data.tIndex == 1 then
					self:refreshSupportPetSkillState(button, i, true)
				end
			end
		end
	end
end

function PetListUIComponent:refreshSupportSkillCD(button, refreshTarget, petEntity, index, refreshBtnFunc)
	if not petEntity then
		return
	end

	local btnRefInfo = self.petBtnRefList[index]
	local countDown = btnRefInfo.petSupportSkillCountDown
	local countDownVisible = false
	local coreAbilityId = petEntity.coreAbilityId
	local ability = petEntity:getAbility(coreAbilityId)

	if ability and ability.cdEndTime then
		local endTime = ability.cdEndTime
		local timeNow = petEntity:getAbilityCdTime()
		local freezeDuration = petEntity.abilityFreezeMap[coreAbilityId]
		local duration = freezeDuration or endTime - timeNow
		local cd = AbilityUtils.getAbilityParamCdForUI(coreAbilityId, petEntity)
		local totalDuration = math.max(duration, cd)

		if duration > AbilityUIUtils.getAbilityCdUiLimit(petEntity) or freezeDuration then
			countDownVisible = true

			AbilityUIUtils.playAbilityCdCountDown(countDown, petEntity, duration, totalDuration, freezeDuration, true)
		end

		if refreshBtnFunc ~= nil and countDown.luaFinished == nil then
			function countDown.luaFinished()
				countDown.gameObject:SetActiveEx(false)
				refreshBtnFunc(self, index, true)
			end
		end
	end

	if countDown then
		countDown.gameObject:SetActiveEx(countDownVisible)
	end

	if refreshBtnFunc ~= nil then
		refreshBtnFunc(self, index)
	end
end

function PetListUIComponent:onPlayerEpChange()
	for i = 1, self.curPetMaxCnt do
		local button = self:getButtonByIdx(i)

		if button then
			local data = self.petInfoList[i]

			if data.tIndex == 0 then
				self:refreshPetSupportSkillEpCost(i)
			elseif data.tIndex == 1 then
				self:refreshSupportPetSkillState(button, i, false)
			end
		end
	end
end

function PetListUIComponent:onPetCurEquipAbilityChange()
	self:onQuickSwitchPetTeamStateChanged()

	for i = 1, self.curPetMaxCnt do
		local skillUContainer = self.petBtnRefList[i].skillUContainer

		if skillUContainer then
			local data = self.petInfoList[i]

			if data.tIndex == 0 then
				self:refreshPetSupportSkillBtnState(skillUContainer, i)
			end
		end
	end
end

function PetListUIComponent:refreshElement(btnObjectReference, petIdx, data)
	if not data.elementDirty then
		return
	end

	data.elementDirty = false

	local elementNames = data.elementNames
	local element1 = btnObjectReference:GetRefValue("element1UButton")
	local element2 = btnObjectReference:GetRefValue("element2UButton")

	if #elementNames == 0 then
		LuaUIUtils.setUIViewVisible(element1, false)
		LuaUIUtils.setUIViewVisible(element2, false)
	elseif #elementNames == 1 then
		LuaUIUtils.setUIViewVisible(element1, true)
		LuaUIUtils.setUIViewVisible(element2, false)
		LuaUIUtils.setElementButtonNew(element1, elementNames[1].element, false)
	else
		LuaUIUtils.setUIViewVisible(element1, true)
		LuaUIUtils.setUIViewVisible(element2, true)
		LuaUIUtils.setElementButtonNew(element1, elementNames[1].element, false)
		LuaUIUtils.setElementButtonNew(element2, elementNames[2].element, false)
	end
end

function PetListUIComponent:refreshPetBtnState(petIdx, isMobile)
	if petIdx <= 0 then
		return
	end

	local btnRefInfo = self.petBtnRefList[petIdx]
	local button = btnRefInfo.button

	if not button then
		return
	end

	if self.petInfoList[petIdx].tIndex == 1 then
		if btnRefInfo.supportSkillInfo then
			self:refreshSupportPetSkillState(button, petIdx, false, true)
		end

		return
	end

	local player = pg.me
	local curIndex = player.curIndex
	local isCurPetSelected = curIndex == petIdx
	local isControlState = player.controlState == Const.CONTROL_STATE_CONTROL

	if pg.game.controller:isInDelayExit() then
		button:TryChangePage("State", "Normal")
	elseif pg.pawn.isInBuffControlST then
		button:TryChangePage("State", "Disable")
	elseif player.clientExploreEntId or CharacterStateConst.isExploreState(pg.pawn.characterState) or CharacterStateConst.isChildOfState(pg.pawn.characterState, CharacterStateConst.FLYING) or CharacterStateConst.isChildOfState(pg.pawn.characterState, CharacterStateConst.FALL) then
		if isCurPetSelected and isControlState then
			if not isMobile then
				button:TryChangePage("State", "Fusion")
				self:loadPetFusionGlow(petIdx)
			end
		else
			button:TryChangePage("State", "Disable")
		end
	elseif isCurPetSelected then
		if not isMobile then
			if isControlState then
				button:TryChangePage("State", "Fusion")
				self:loadPetFusionGlow(petIdx)
			else
				button:TryChangePage("State", "Select")
			end
		end
	else
		button:TryChangePage("State", "Normal")
	end

	if isCurPetSelected ~= btnRefInfo.isSelected then
		btnRefInfo.isSelected = isCurPetSelected

		if btnRefInfo.skillUContainer then
			self:refreshPetSupportSkillBtnState(btnRefInfo.skillUContainer, petIdx)
			btnRefInfo.skillUContainer:SetActiveByOutOfView(not isCurPetSelected and btnRefInfo.supportSkillVisible)
		end
	end
end

function PetListUIComponent:loadPetFusionGlow(petIdx)
	local petInfo = self.petInfoList and self.petInfoList[petIdx]
	local btnRefInfo = self.petBtnRefList and self.petBtnRefList[petIdx]

	if not petInfo or petInfo.index == INVALID_ITEM or petInfo.tIndex ~= 0 or not btnRefInfo or IsNil(btnRefInfo.button) or pg.global.ui.uiMgr:CheckIsMobileInteract() then
		return
	end

	local objectReference = btnRefInfo.objRef

	if IsNil(objectReference) then
		logger:error("Missing HUD pet fusion ObjectReference, petIdx: ", petIdx)

		return
	end

	local container = objectReference:GetRefValue("vXGlowUContainer")

	if IsNil(container) then
		logger:error("Missing HUD pet fusion container vXGlowUContainer, petIdx: ", petIdx)

		return
	end

	if container:CheckURLLoaded() or btnRefInfo.loadingFusionGlow == container then
		return
	end

	btnRefInfo.loadingFusionGlow = container

	container:LoadDefaultUrlManually(function()
		if btnRefInfo.loadingFusionGlow == container then
			btnRefInfo.loadingFusionGlow = nil
		end
	end)
end

function PetListUIComponent.renderBuffItem(button, index, data)
	BuffUIUtils.setBuffInfo(button, data)
end

function PetListUIComponent.clickBuffItem(button, data)
	local info = data

	info.targetRect = button
	info.autoHor = true

	pg.global.ui:open(UIConst.UI_ID_COMMON_BUFF_INFO_TIP, info)
end

function PetListUIComponent:refreshBuffList(btnObjectReference, petIdx)
	if btnObjectReference == nil then
		btnObjectReference = self:getButtonObjRef(petIdx)
	end

	if btnObjectReference == nil then
		return
	end

	local listBuff = btnObjectReference:GetRefValue("listBuffUList")

	if not listBuff then
		return
	end

	listBuff.luaRenderItem = PetListUIComponent.renderBuffItem
	listBuff.luaClick = PetListUIComponent.clickBuffItem

	local petEnt = self.ctrl.model:getFollowPetEnt(petIdx)
	local buffs = petEnt and BuffUIUtils.getUIBuffList(petEnt, SysConfigData.teammateBuffCount or 4) or nil
	local visible = ToBool(buffs)

	if visible then
		listBuff:SetList(buffs)
	else
		listBuff:SetList({})
	end

	self.curPetBuffLists[petIdx] = buffs

	LuaUIUtils.setUIViewVisible(listBuff, visible)
end

function PetListUIComponent:refreshPetHp(btnObjectReference, petIdx)
	if btnObjectReference == nil then
		btnObjectReference = self:getButtonObjRef(petIdx)
	end

	if not btnObjectReference then
		return
	end

	local partnerInfo = pg.me.partnerList[petIdx]
	local barHPSlider = btnObjectReference:GetRefValue("barHPSlider")

	if barHPSlider then
		barHPSlider:ProgressHp(partnerInfo.curHp / partnerInfo.maxHp)
	end
end

function PetListUIComponent:refreshPetAlive(petIdx)
	local petBtn = self:getButtonByIdx(petIdx)

	self:refreshPetState(petBtn, petIdx)
end

function PetListUIComponent:refreshPetState(button, petIdx, ignoreCdCheck)
	if not button then
		return
	end

	local player = pg.me
	local pet = player.partnerList[petIdx]
	local curPetState = UIConst.PET_LIST_PET_STATE.NORMAL

	if pet.isAlive == false then
		curPetState = UIConst.PET_LIST_PET_STATE.DEAD
	elseif not ignoreCdCheck then
		local now = Time.secondCache
		local duration = (player.switchPetEndCDs[petIdx] or 0) - now

		if duration > 0 then
			curPetState = UIConst.PET_LIST_PET_STATE.CD
		end
	end

	local btnRefInfo = self.petBtnRefList[petIdx]

	if curPetState ~= btnRefInfo.petState then
		btnRefInfo.petState = curPetState

		button:TryChangePage("petState", curPetState)
	end
end

function PetListUIComponent:onSwitchPetCDUpdate(info)
	local player = pg.me
	local now = Time.secondCache

	for idx = 1, self.curPetMaxCnt do
		if info.petIdx == idx then
			local duration = player.switchPetEndCDs[idx] - now
			local button = self:getButtonByIdx(idx)
			local objectReference = self:getButtonObjRef(idx)
			local cd = objectReference:GetRefValue("cDUCountDown")
			local refreshUWidget = objectReference:GetRefValue("refreshUWidget")

			if duration > 0 and player.switchPetCD > 0 then
				if cd.luaFinished == nil then
					function cd.luaFinished()
						cd.gameObject:SetActiveEx(false)
						self:refreshPetState(button, idx, true)

						button.interactable = true

						if refreshUWidget then
							refreshUWidget:InvokeCallback(CS.XGUI.EInvokeTime.User1)
						end
					end
				end

				cd.gameObject:SetActiveEx(true)

				self.petBtnRefList[idx].petState = UIConst.PET_LIST_PET_STATE.CD

				button:TryChangePage("petState", "cd")
				cd:Stop()
				cd:Play(duration, player.switchPetCD, true)
			else
				cd.gameObject:SetActiveEx(false)
				self:refreshPetState(button, idx)

				button.interactable = true
			end
		end
	end
end

function PetListUIComponent:_initPetBtnListener(button, index)
	local btnObjRef = self.petBtnRefList[index].objRef
	local keyBinding = btnObjRef:GetRefValue("petBtnKeyBindingPro")

	keyBinding.actionPath = UIStringPool.getHudPetActionPath(index)

	if keyBinding.luaTrigger ~= nil then
		return
	end

	keyBinding.isVirtual = true

	function keyBinding.luaTrigger(inputInfo)
		if pg.game.input:isUsingGamepad() then
			if not self:canHandleGamepadPetTeamInput() then
				return true
			end

			if inputInfo.phase == "Performed" and self.gamepadPetTeamPressControl then
				self.gamepadPetTeamShortPressButton = button

				return false
			end
		end

		if inputInfo.phase == "Performed" then
			button:OnClickSimulate()
		end
	end
end

function PetListUIComponent:canHandleGamepadPetTeamInput()
	if not pg.game.input:isUsingGamepad() or not self:checkUIShow() or self.quickSwitchPetTeamPanelOpened then
		return false
	end

	local hudV2 = pg.global.ui.hudV2

	if hudV2 and hudV2.RD and hudV2.RD.skill and hudV2.RD.skill.blockEvents then
		return false
	end

	return not pg.global.ui:checkUIOpen(UIConst.UI_ID_INTERACT_GESTURE)
end

function PetListUIComponent:handleGamepadSwitchPetList(inputInfo)
	if inputInfo.phase == "Canceled" then
		if not self.gamepadPetTeamPressControl then
			return true
		end

		local isShortPress = self.gamepadPetTeamLongPressTimer ~= nil
		local button = self.gamepadPetTeamShortPressButton

		self:cancelGamepadPetTeamLongPress()

		if isShortPress and button and self:canHandleGamepadPetTeamInput() then
			button:OnClickSimulate()
		end

		return false
	end

	if inputInfo.phase == "Performed" and self:canHandleGamepadPetTeamInput() then
		self:cancelGamepadPetTeamLongPress()

		self.gamepadPetTeamPressControl = inputInfo.inputControl
		self.gamepadPetTeamPressStartTime = Time.realtimeSinceStartup
		self.gamepadPetTeamLongPressTimer = self:startTimer(function()
			self:killTimer(self.gamepadPetTeamLongPressTimer)

			self.gamepadPetTeamLongPressTimer = nil

			self:refreshGamepadPetTeamLongPressProgress()

			if self:canHandleGamepadPetTeamInput() then
				self:openQuickSwitchPetTeamPanel()
			end
		end, GamePadConst.LONG_PRESS_THRESHOLD)

		self:refreshGamepadPetTeamLongPressProgress()
	end

	return true
end

function PetListUIComponent:cancelGamepadPetTeamLongPress()
	self:killTimer(self.gamepadPetTeamLongPressTimer)

	self.gamepadPetTeamLongPressTimer = nil
	self.gamepadPetTeamPressControl = nil
	self.gamepadPetTeamShortPressButton = nil
	self.gamepadPetTeamPressStartTime = nil

	self:refreshGamepadPetTeamLongPressProgress()
end

function PetListUIComponent:refreshGamepadPetTeamLongPressProgress()
	local container = self.petTeamLongPressProgressContainer
	local progress = NotNil(container) and container.content or nil

	if not NotNil(progress) then
		return
	end

	if not self.gamepadPetTeamLongPressTimer or not progress.gameObject.activeInHierarchy then
		progress:ProgressToValue(0, nil, 0)

		return
	end

	local elapsed = Time.realtimeSinceStartup - self.gamepadPetTeamPressStartTime
	local fillDuration = GamePadConst.LONG_PRESS_THRESHOLD - PET_TEAM_PROGRESS_START_TIME
	local fillTime = math.min(math.max(elapsed - PET_TEAM_PROGRESS_START_TIME, 0), fillDuration)
	local delay = math.max(PET_TEAM_PROGRESS_START_TIME - elapsed, 0)

	progress:ProgressToValue(fillTime / fillDuration, nil, 0)
	progress:ProgressToValue(1, nil, fillDuration - fillTime, delay, CS.DG.Tweening.Ease.Linear)
end

function PetListUIComponent:refreshQuickSwitchPetTeamHotKeys()
	local isGamepad = pg.game.input:isUsingGamepad()
	local showGamepadPetTeamHint = isGamepad and pg.global.inputMgr:CheckActionPathInCurDevice("Hud/SwitchPetList")

	if self.switchPetTeamHotKeyContent then
		if showGamepadPetTeamHint then
			self.switchPetTeamHotKeyContent:SetHotKeyIconKey("DpadFull")
		else
			self.switchPetTeamHotKeyContent:SetHotKeyPaths("Hud/SwitchPetTeam")
		end
	end

	if NotNil(self.petTeamLongPressProgressContainer) then
		self.petTeamLongPressProgressContainer:SetActive(showGamepadPetTeamHint)
	end

	if self.keyHotKeyContent then
		if isGamepad and pg.global.inputMgr:CheckActionPathInCurDevice("Hud/InteractScroll") then
			self.keyHotKeyContent:SetHotKeyIconKey("InteractScroll")
		else
			self.keyHotKeyContent:SetHotKeyPaths("Hud/InteractScroll")
		end
	end
end

function PetListUIComponent:refreshConfirmHotKey()
	if not self.confirmHotKeyContent then
		return
	end

	local actionPath = pg.game.input:isUsingGamepad() and GamePadConst.INDEX_TO_PATH[GamePadConst.FUNCTION_INDEX.A] or "Hud/SwitchPetTeam"

	self.confirmHotKeyContent:SetHotKeyPaths(actionPath)
end

function PetListUIComponent:onPetTeamInputChanged()
	self:cancelGamepadPetTeamLongPress()
	self:refreshQuickSwitchPetTeamHotKeys()
	self:refreshConfirmHotKey()
end

function PetListUIComponent:onHide()
	self:cancelGamepadPetTeamLongPress()

	if self.quickSwitchPetTeamLoading then
		self:onTriggerCloseQuickSwitchPanel(false)
	end
end

function PetListUIComponent:onPlayerCombatStatusUpdate(status)
	self:onQuickSwitchPetTeamStateChanged()
	self:refreshRecommendOnCombatChanged(status)

	if status == Const.COMBAT_STATUS_NORMAL then
		pg.global.ui.hatredArrowTip:enableDangerTips(false)
		pg.game.markShare:muteInfoStampSystem(false)
	elseif status == Const.COMBAT_STATUS_IN_COMBAT then
		pg.global.ui.hatredArrowTip:enableDangerTips(true)
		pg.game.markShare:muteInfoStampSystem(true)
	end
end

function PetListUIComponent:showBtnRecommend(button, idx)
	local visible = LuaUIUtils.isResistInfoVisible()

	if not visible then
		self:hideBtnRecommend(button, idx)

		return
	end

	local lockedActorId = pg.me.lockedActorId or 0
	local lockedEnt = pg.getEntityByActorId(lockedActorId)
	local isLock = Utils.getLockState(pg.me) == AbilityConst.LockState.Lock
	local petData = self.petInfoList[idx]

	if not lockedEnt or not petData then
		self:hideBtnRecommend(button, idx)

		return
	end

	local factor = CombatActionTool.getElementAgainstValue(petData.mainElementType, lockedEnt.elementTypes)

	if (isLock or pg.me:isInCombat()) and factor > 1 then
		if self.recommendTimer[idx] then
			TimerManager.removeTimer(self.recommendTimer[idx])

			self.recommendTimer[idx] = nil
		end

		button:TryChangePage("ResistWarn", 1)

		self.recommendTimer[idx] = TimerManager.addTimer(UIConst.DISPLAY_RESIST_TIME, function()
			self:hideBtnRecommend(button, idx)
		end)
	else
		self:hideBtnRecommend(button, idx)
	end
end

function PetListUIComponent:hideBtnRecommend(button, idx)
	if self.recommendTimer[idx] then
		TimerManager.removeTimer(self.recommendTimer[idx])

		self.recommendTimer[idx] = nil
	end

	button:TryChangePage("ResistWarn", 0)
end

function PetListUIComponent:refreshRecommendOnCombatChanged(status)
	for idx = 1, self.curPetMaxCnt do
		local button = self:getButtonByIdx(idx)
		local visible = LuaUIUtils.isResistInfoVisible()

		if button then
			if visible and status == Const.COMBAT_STATUS_IN_COMBAT then
				self:showBtnRecommend(button, idx)
			else
				self:hideBtnRecommend(button, idx)
			end
		end
	end
end

function PetListUIComponent:getResistFactor(button, idx, lockedEnt)
	if not lockedEnt then
		return 1
	end

	local petData = self.petInfoList[idx]
	local factor = 1

	if petData.tIndex == 1 then
		local petEnt = pg.getEntity(petData.id)
		local coreAbilityElementType = 0

		if petEnt and petEnt.coreAbilityId ~= 0 then
			coreAbilityElementType = pg.global.abilityMgr:getAbilityParamData(petEnt.coreAbilityId).elementType or 0
		end

		factor = CombatActionTool.getElementAgainstValue(coreAbilityElementType, lockedEnt.elementTypes)
	else
		factor = CombatActionTool.getElementAgainstValue(petData.mainElementType, lockedEnt.elementTypes)
	end

	return factor
end

function PetListUIComponent:showBtnResist(button, idx)
	local visible = LuaUIUtils.isResistInfoVisible()
	local curResistState = UIConst.RESIST_STATE.NONE

	if visible then
		local lockedActorId = pg.me.lockedActorId or 0
		local lockedEnt = pg.getEntityByActorId(lockedActorId)
		local factor = self:getResistFactor(button, idx, lockedEnt)

		if factor > 1 then
			curResistState = UIConst.RESIST_STATE.HEAVY
		elseif factor < 1 then
			curResistState = UIConst.RESIST_STATE.LIGHT
		end
	end

	local btnRefInfo = self.petBtnRefList[idx]

	if btnRefInfo.resistState ~= curResistState then
		btnRefInfo.resistState = curResistState

		button:TryChangePage("Resist", curResistState)
	end
end

function PetListUIComponent:clickPet(index)
	if not self.showPetList then
		return
	end

	if pg.pawn.isInBuffControlST then
		self:onSwitchPetFailed(true)

		return
	end

	local result, showBlockedToast = pg.me:switchToPetByIndex(index, true)

	if result == false then
		self:onSwitchPetFailed(showBlockedToast)
	end
end

function PetListUIComponent:refreshPetLevel(petIdx, level)
	local data = self.petInfoList[petIdx]

	if data.tIndex == 1 then
		return
	end

	if level == nil and not data.levelDirty then
		return
	end

	local levelNumText = self.petBtnRefList[petIdx].levelNum

	level = level or data.level
	data.level = level
	data.levelDirty = false

	ClientTextUtils.setText(levelNumText, level)
end

function PetListUIComponent:clearLevelUpCmdList(petIdx)
	local timer = self.petLevelUpTimer[petIdx]

	if ToBool(timer) then
		TimerManager.removeTimer(timer)
	end

	self.petLevelUpTimer[petIdx] = nil
	self.petLevelUpCmdList[petIdx] = nil
end

function PetListUIComponent:enterLevelUpInCatch(info)
	self.transform.parent.gameObject:SetActiveEx(true)
	self.transform.gameObject:SetActiveEx(true)
	self.panelUComponent:TryChangePage("Synopsis", 0)
	self.keyHintUWidget.gameObject:SetActiveEx(false)
	self.petUList.gameObject:SetActiveEx(true)

	for idx, entityId in ipairs(pg.me.petPrepareList) do
		local button = self:getButtonByIdx(idx)

		if button then
			local visible = true

			if info.petId == entityId then
				button.gameObject:SetActiveEx(visible)
			elseif not self.petLevelUpCmdList[idx] then
				button.gameObject:SetActiveEx(false)
			else
				button.gameObject:SetActiveEx(visible)
			end
		end
	end
end

function PetListUIComponent:isShowkeyHintUWidget()
	return self:getQuickSwitchPetTeamVisible() and not pg.global.ui:runPlatformByMobile() and (not pg.game.input:isUsingGamepad() or pg.global.inputMgr:CheckActionPathInCurDevice("Hud/SwitchPetList"))
end

function PetListUIComponent:leaveLevelUpInCatch()
	self.keyHintUWidget.gameObject:SetActiveEx(self:isShowkeyHintUWidget())

	for idx, id in ipairs(pg.me.petPrepareList) do
		local button = self:getButtonByIdx(idx)
		local visible = true

		if button then
			button.gameObject:SetActiveEx(visible)
		end
	end

	self.petUList.gameObject:SetActiveEx(not pg.me:CATCH_MODE_ST())
end

function PetListUIComponent:onPetLevel(info)
	if pg.me:CATCH_MODE_ST() then
		self:enterLevelUpInCatch(info)
	end

	local petId = info.petId
	local petIdx

	for idx, petInfo in ipairs(self.petInfoList) do
		if petInfo.id == petId then
			petIdx = idx

			break
		end
	end

	if petIdx == nil then
		return
	end

	local newLevel = info.newLevel
	local oldLevel = info.oldLevel
	local isLevelUp = oldLevel < newLevel

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_PET_MANAGEMENT) then
		self:refreshPetLevel(petIdx, isLevelUp and newLevel or nil)

		return
	end

	if self.petLevelUpCmdList[petIdx] == nil then
		self.petLevelUpCmdList[petIdx] = {}
	end

	local cmdList = self.petLevelUpCmdList[petIdx]

	if oldLevel == newLevel then
		cmdList[#cmdList + 1] = {
			isLevelUp = false,
			addExp = info.addExp,
			petId = petId
		}
	elseif isLevelUp then
		cmdList[#cmdList + 1] = {
			addExpInLevelUp = true,
			isLevelUp = false,
			addExp = info.addExp,
			petId = petId
		}
		cmdList[#cmdList + 1] = {
			isLevelUp = true,
			petId = petId,
			toLevel = newLevel
		}
	end

	if ToBool(self.petLevelUpTimer[petIdx]) == false then
		self:consumeLevelUpCmd(petIdx)
	end
end

function PetListUIComponent:consumeLevelUpCmd(petIdx)
	local cmdList = self.petLevelUpCmdList[petIdx]
	local button = self:getButtonByIdx(petIdx)
	local petInfo = self.petInfoList[petIdx]
	local isSupportPetBtn = petInfo and petInfo.tIndex == 1

	if not button or isSupportPetBtn then
		self:clearLevelUpCmdList(petIdx)

		return
	end

	if not self:checkLevelUpFxReadyAndPlay(petIdx) then
		return
	end

	local petLevelUpContent = self.petLevelUpContents[petIdx]

	LuaUIUtils.setUIViewVisible(petLevelUpContent, false)

	if not ToBool(cmdList) then
		petLevelUpContent:TryChangePage("Level", 0)

		return
	end

	local nextCmd = cmdList[1]

	if nextCmd == nil or petInfo == nil or nextCmd.petId ~= petInfo.id then
		self:clearLevelUpCmdList(petIdx)

		cmdList = nil

		self:refreshPetLevel(petIdx)

		return
	end

	local cmd = cmdList[1]

	if self.petLevelUpTimer[petIdx] then
		TimerManager.removeTimer(self.petLevelUpTimer[petIdx])

		self.petLevelUpTimer[petIdx] = nil
	end

	local objectReference = self:getButtonObjRef(petIdx)

	button:TryChangePage("Hint", 1)
	LuaUIUtils.setUIViewVisible(petLevelUpContent, true)

	local anim = self.petLevelUpObjRefs[petIdx]:GetRefValue("levelUpAnimation")
	local isLevelUp = cmd.isLevelUp
	local toLevel = cmd.toLevel
	local appearDuration = anim:GetClip(isLevelUp and "VX_Node_HUD_HP_Pet_LevelUp" or "VX_Node_HUD_HP_Pet_EXP_Get").length

	self.petLevelUpTimer[petIdx] = TimerManager.addTimer(appearDuration, function()
		table.remove(cmdList, 1)

		self.petLevelUpTimer[petIdx] = nil

		if #self.petLevelUpCmdList[petIdx] == 0 and pg.me:CATCH_MODE_ST() then
			button.gameObject:SetActiveEx(false)
		end

		button:TryChangePage("Hint", 0)

		if isLevelUp then
			self:refreshPetLevel(petIdx, toLevel)
		end

		self:consumeLevelUpCmd(petIdx)
	end)

	if not isLevelUp then
		petLevelUpContent:TryChangePage("Level", 0)
		petLevelUpContent:TryChangePage("Level", 1)

		local txtExp = self.petLevelUpObjRefs[petIdx]:GetRefValue("textNumUSDFText")

		if cmd.addExp then
			ClientTextUtils.setText(txtExp, cmd.addExp)
		else
			ClientTextUtils.setText(txtExp, "")
		end
	else
		petLevelUpContent:TryChangePage("Level", 2)

		local txtLevel = self.petLevelUpObjRefs[petIdx]:GetRefValue("textLevelUSDFText")
		local player = pg.me
		local petId = player.petPrepareList[petIdx]
		local level = toLevel or player:getPetInfo(petId).level

		ClientTextUtils.setText(txtLevel, ClientTextUtils.formatShortLevel(level))
		pg.game.audio:triggerEvent("SFX_UI_ParmonUpgrade")

		local petEnt = pg.getEntity(pg.me.petPrepareList[petIdx])

		if petEnt then
			petEnt:playEffect("Eff_Parmon_LevelUp")

			if pg.global.ui:runPlatformByMobile() then
				self:playLevelUpMobile(petEnt, level)
			end
		end
	end
end

function PetListUIComponent:playLevelUpMobile(petEnt, level)
	local petLevelUpComp = petEnt.ensureToplogoComponent and petEnt:ensureToplogoComponent(UIConst.TOPLOGO_COMPONENT.PET_LEVEL_UP)

	if petLevelUpComp then
		petLevelUpComp:playPetLevelUp(level)
	end

	facade:sendMsgToUI(MessageName.PET_LEVEL_UP_ARROW, level)
end

function PetListUIComponent:showHealEffect(button, idx)
	button = button or self:getButtonByIdx(idx)

	if button == nil then
		return
	end

	if self.lastShowHealEffectTimeMap[idx] then
		return
	end

	button:TryChangePage("recover", "none")
	button:TryChangePage("recover", "recover")

	self.lastShowHealEffectTimeMap[idx] = TimerManager.addTimer(1.5, function()
		self.lastShowHealEffectTimeMap[idx] = nil

		if NotNil(button) then
			button:TryChangePage("recover", "none")
		end
	end)
end

function PetListUIComponent:refreshQuickSwitchPetTeamVisible(formCntDirty)
	local visible = self:getQuickSwitchPetTeamVisible(formCntDirty)

	if visible ~= self.showQuickSwitchPetTeam then
		self.showQuickSwitchPetTeam = visible

		self.keyHintUWidget:SetActiveFastest(visible, true)
	end
end

function PetListUIComponent:getQuickSwitchPetTeamVisible(formCntDirty)
	local player = pg.me

	if not player then
		return false
	end

	local isInRogue = player and player.space and player.space:isRogueEnv()
	local isDuel = pg.space and (pg.space:isNpcDuel() or pg.space:isPlayerDuel())

	if formCntDirty then
		self.prepareFormationCnt = Utils.getPetPrepareFormationCnt(player)
	end

	local hasTemporaryTeam = player:isInQuickLinkFormation()

	return self.showPetList and player.petTeamType == Const.PET_TEAM_TYPE_DEFAULT and (self.prepareFormationCnt > 1 or hasTemporaryTeam) and not isInRogue and not isDuel and not Utils.isSelfInSpaceDungeon() and PetListUIComponent.canOpenQuickSwitchPetTeamPanel()
end

function PetListUIComponent:onQuickSwitchPetTeamStateChanged()
	if self.quickSwitchPetTeamPanelOpened then
		self:onTriggerCloseQuickSwitchPanel(false)
	else
		self:refreshQuickSwitchPetTeamVisible()
	end
end

function PetListUIComponent:onQuickSwitchPetTeamSkillMapChanged(args)
	if args[1] == pg.pawn and args[3] ~= false then
		self:onQuickSwitchPetTeamStateChanged()
	end
end

function PetListUIComponent:onQuickSwitchPetTeamControlStateChanged(info)
	if pg.me and info.playerId == pg.me.uid then
		self:onQuickSwitchPetTeamStateChanged()
	end
end

function PetListUIComponent:initQuickSwitchPetTeamView()
	self:refreshQuickSwitchPetTeamVisible(true)

	local switchPetKey = "Hud/SwitchPetTeam"

	self.keyUButton:SetGamepadAction("")
	self:refreshQuickSwitchPetTeamHotKeys()

	if NotNil(self.petTeamLongPressProgressContainer) then
		self.petTeamLongPressProgressContainer:LoadDefaultUrlManually(function()
			self:refreshGamepadPetTeamLongPressProgress()
		end)
	end

	function self.keyUButton.luaClick()
		if not pg.game.input:isUsingGamepad() then
			self:openQuickSwitchPetTeamPanel()
		end
	end

	local keyBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.keyUButton.gameObject, "quickSwitchPetTeamBtn")

	keyBinding.actionPath = switchPetKey
	keyBinding.isVirtual = true

	function keyBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			if not pg.game.input:isUsingGamepad() then
				self:openQuickSwitchPetTeamPanel()
			end

			return false
		end

		return true
	end

	self:addExitPanelTrigger("ExitByESC", "Common/Cancel", false)
	self:addExitPanelTrigger("ExitByV", switchPetKey, true)
	self:addExitPanelTrigger("ExitByLeftButton", "Common/MouseLeftButton", true)
end

function PetListUIComponent:setQuickSwitchPetTeamList()
	self:refreshQuickSwitchPetTeamHotKeys()

	local scrollBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.quickSwitchTeamPanelTransform.gameObject, "quickSwitchPetTeamScroll")

	scrollBinding.actionPath = "Hud/InteractScroll"
	scrollBinding.isVirtual = true

	function scrollBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			local deltaZoom = inputInfo.valueVec2.y

			if self:triggerOnMouseScroll(deltaZoom) then
				return false
			end
		end

		return true
	end

	function self.quickSwitchPetTeamUList.luaRenderItem(button, index, data)
		self:setupPetTeamEntry(button, index, data)
	end

	function self.quickSwitchPetTeamUList.luaSelectedChanged(uList)
		self:onQuickSwitchPetTeamSelectionChanged(uList)
	end

	function self.quickSwitchPetTeamUList.luaClick(button, data)
		self:onTriggerCloseQuickSwitchPanel(true, data.index)
	end

	function self.confirmUButton.luaClick()
		self:onTriggerCloseQuickSwitchPanel(true)
	end

	function self.exitUButton.luaClick()
		self:onTriggerCloseQuickSwitchPanel(false)
	end
end

function PetListUIComponent:onQuickSwitchPetTeamSelectionChanged(uList)
	local previousIndex = self.lastQuickSwitchSelectIndex
	local selectedIndex = uList.selectedIndex

	self.lastQuickSwitchSelectIndex = selectedIndex
	self.curQuickSwitchSelectIndex = selectedIndex

	if previousIndex and previousIndex >= 0 and previousIndex ~= selectedIndex then
		local exists, button = uList:TryGetChildAt(previousIndex)

		if exists then
			self:refreshPetCellSelected(button)
		end
	end

	if selectedIndex >= 0 then
		local exists, button = uList:TryGetChildAt(selectedIndex)

		if exists then
			self:refreshPetCellSelected(button)
		end
	end

	if self.temporaryTeamButton then
		self:refreshPetCellSelected(self.temporaryTeamButton)
	end
end

function PetListUIComponent:setupPetTeamEntry(button, index, data)
	local row = button.customData

	if not row then
		local objectReference = button:GetComponent("ObjectReference")

		LuaUIUtils.setUIViewVisible(objectReference:GetRefValue("keyHotKeyContent"), false)

		row = {
			teamNumUWidget = objectReference:GetRefValue("teamNumUWidget"),
			teamNameText = objectReference:GetRefValue("teamNameText"),
			originalTeamText = objectReference:GetRefValue("originalTeamText"),
			teamNumberText = objectReference:GetRefValue("txtNumUSDFText"),
			headTemplates = {
				objectReference:GetRefValue("petHeadTemplate"),
				objectReference:GetRefValue("emptyPetHeadTemplate")
			},
			slots = {}
		}

		local capacity = Utils.getCombatPetMaxNum(Const.COMBAT_TYPE_DEFAULT)

		for slotIndex = 1, capacity do
			local key = "petHeadSlot" .. slotIndex
			local transform = objectReference:GetRefValue(key)

			if IsNil(transform) then
				logger:error("Missing quick formation row slot, key: ", key)

				return
			end

			row.slots[slotIndex] = {
				transform = transform
			}
		end

		button.customData = row
	end

	if row.slotCount ~= data.slotCount then
		for slotIndex, slot in ipairs(row.slots) do
			local visible = slotIndex <= data.slotCount
			local slotObject = slot.transform.gameObject

			if slotObject.activeSelf ~= visible then
				slotObject:SetActive(visible)
			end
		end

		row.slotCount = data.slotCount
	end

	self:refreshPetCellSelected(button)
	button:TryChangePage("Formation", data.isOriginal and 1 or 0)
	ClientTextUtils.setText(row.originalTeamText, pg.getGameString("ORIGIN_TEAM_NAME"))
	row.teamNumUWidget:SetActiveFastestAndMarkIgnoreLayout(not data.isTemporary)

	if row.index ~= data.index then
		ClientTextUtils.setText(row.teamNumberText, data.index)

		row.index = data.index
	end

	if row.displayName ~= data.displayName then
		ClientTextUtils.setText(row.teamNameText, data.displayName)

		row.displayName = data.displayName
	end

	for slotIndex = 1, data.slotCount do
		local slot = row.slots[slotIndex]
		local petData = data.petsData[slotIndex]

		if not slot.activeHead or not self:isSameQuickSwitchPet(slot.petData, petData) then
			self:refreshQuickSwitchPetHead(row, slot, slotIndex, petData)
		end

		if petData then
			self:refreshQuickSwitchPetRestraint(slot.activeHead, petData)
		end
	end
end

function PetListUIComponent:isSameQuickSwitchPet(previousPet, pet)
	if previousPet == pet then
		return true
	end

	if not previousPet or not pet or previousPet.id ~= pet.id or previousPet.iconName ~= pet.iconName or previousPet.gender ~= pet.gender or previousPet.label ~= pet.label or previousPet.mainElementType ~= pet.mainElementType then
		return false
	end

	local previousElements = previousPet.elementNames
	local elements = pet.elementNames

	if #previousElements ~= #elements then
		return false
	end

	for index, element in ipairs(elements) do
		if previousElements[index].element ~= element.element then
			return false
		end
	end

	return true
end

function PetListUIComponent:hasQuickSwitchRowChanged(previousRow, row)
	if previousRow.displayName ~= row.displayName or previousRow.slotCount ~= row.slotCount or previousRow.isOriginal ~= row.isOriginal then
		return true
	end

	for slotIndex = 1, row.slotCount do
		if not self:isSameQuickSwitchPet(previousRow.petsData[slotIndex], row.petsData[slotIndex]) then
			return true
		end
	end

	return false
end

function PetListUIComponent:refreshQuickSwitchPetHead(row, slot, slotIndex, petData)
	local hasPet = petData ~= nil
	local templateIndex = hasPet and 1 or 2
	local head = slot[templateIndex]

	if not head then
		head = CS.UnityEngine.Object.Instantiate(row.headTemplates[templateIndex], slot.transform, false)
		head.buttonType = CS.XGUI.EButtonType.Default
		slot[templateIndex] = head
	end

	if slot.activeHead ~= head then
		if slot.activeHead then
			slot.activeHead:SetActive(false)
		end

		head:SetActive(true)

		slot.activeHead = head
	end

	if hasPet then
		self:setupPetCellInfo(head, slotIndex - 1, petData)
	end

	slot.petData = petData
end

function PetListUIComponent:refreshPetCellSelected(button)
	local objectReference = button:GetComponent("ObjectReference")
	local cellUComponent = objectReference:GetRefValue("cellUComponent")
	local selected = button.isSelected

	if button == self.temporaryTeamButton then
		selected = self.curQuickSwitchSelectIndex == -1
	end

	if selected then
		cellUComponent:TryChangePage("Select", 1)
	else
		cellUComponent:TryChangePage("Select", 0)
	end
end

function PetListUIComponent:setupPetCellInfo(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local iconUrl = LuaUIUtils.getPetIcon(data.iconName, LuaUIUtils.PET_ICON, data.label, data.gender)

	iconUImage.url = iconUrl

	LuaUIUtils.showPetCellElements(objectReference, data.elementNames)
end

function PetListUIComponent:refreshQuickSwitchPetRestraint(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local addOnUComponent = objectReference:GetRefValue("addOnUComponent")
	local lockedActorId = pg.me.lockedActorId or 0
	local lockedEnt = pg.getEntityByActorId(lockedActorId)
	local state = 0

	if lockedEnt then
		local factor = CombatActionTool.getElementAgainstValue(data.mainElementType, lockedEnt.elementTypes)

		if factor > 1 then
			state = 1
		elseif factor < 1 then
			state = 2
		end
	end

	local _, previousState = addOnUComponent:TryGetCurrentPage("RestraintState")

	addOnUComponent:TryChangePage("RestraintState", state)

	if previousState == state then
		return
	end

	local headData = button.customData or {}

	button.customData = headData

	self:killTimer(headData.restraintWarnTimer)

	headData.restraintWarnTimer = nil

	addOnUComponent:TryChangePage("ResistWarn", state == 1 and 1 or 0)

	if state == 1 then
		headData.restraintWarnTimer = self:startTimer(function()
			self:killTimer(headData.restraintWarnTimer)

			headData.restraintWarnTimer = nil

			if NotNil(addOnUComponent) then
				addOnUComponent:TryChangePage("ResistWarn", 0)
			end
		end, UIConst.DISPLAY_RESIST_TIME)
	end
end

function PetListUIComponent:refreshQuickSwitchPetTeamRestraint()
	local teamList = self.quickSwitchPetTeamUList

	if not teamList then
		return
	end

	for index = 0, teamList.itemCount - 1 do
		local ret, button = teamList:TryGetChildAt(index)
		local row = ret and button.customData

		if row then
			for slotIndex = 1, row.slotCount do
				local slot = row.slots[slotIndex]

				if slot.petData then
					self:refreshQuickSwitchPetRestraint(slot.activeHead, slot.petData)
				end
			end
		end
	end

	local temporaryRow = self.temporaryPetTeamData and self.temporaryTeamButton and self.temporaryTeamButton.customData

	if temporaryRow then
		for slotIndex = 1, temporaryRow.slotCount do
			local slot = temporaryRow.slots[slotIndex]

			if slot.petData then
				self:refreshQuickSwitchPetRestraint(slot.activeHead, slot.petData)
			end
		end
	end
end

function PetListUIComponent:addExitPanelTrigger(name, actionPath, isSelect)
	local keyBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.quickSwitchTeamPanelTransform.gameObject, name)

	keyBinding.actionPath = actionPath
	keyBinding.isVirtual = true
	keyBinding.priority = 1

	function keyBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:onTriggerCloseQuickSwitchPanel(isSelect)

			return false
		end

		return true
	end
end

function PetListUIComponent:onTriggerCloseQuickSwitchPanel(isSelect, formationIndex)
	if not self.quickSwitchPetTeamPanelOpened then
		return
	end

	self.quickSwitchPetTeamPanelOpened = false

	if isSelect and self.quickSwitchPetTeamUList and pg.me then
		if pg.me:isInCombat() then
			pg.global.showBubbleMessage(NoticeDef.SWITCH_PET_IN_COMBAT)
		elseif pg.me:isControllingExploreEnt() then
			pg.global.showBubbleMessage(NoticeDef.CANNOT_SWITCH_PET_IN_STATE)
		else
			if formationIndex == nil then
				local formationData = self.curPetTeamFormationData[self.curQuickSwitchSelectIndex + 1]

				formationIndex = formationData and formationData.index
			end

			if formationIndex then
				if formationIndex ~= pg.me.curPetFormationIndex and pg.pawn and Utils.isPet(pg.pawn) and pg.pawn.stopFly then
					pg.pawn:stopFly()
				end

				pg.me:serverMsg("RPC_CS_SelectPrepareFormation", formationIndex)
			end
		end
	end

	if self.panelUComponent then
		self.panelUComponent:TryChangePage("TeamSel", 0)
	end

	if pg.me then
		pg.me.forbidCameraZoom = false
	end

	pg.global.ui.interact:setUIHide(UIConst.UI_HIDE_KEY.PET_TEAM_QUICK_SWITCH, false)
	pg.global.ui.hudV2:restoreBaseComponentsState(UIConst.UI_HIDE_KEY.PET_TEAM_QUICK_SWITCH)
	self:refreshQuickSwitchPetTeamVisible()
end

function PetListUIComponent:triggerOnMouseScroll(deltaZoom)
	if self.curQuickSwitchMaxIndex < 0 then
		return
	end

	self.lastQuickSwitchSelectIndex = self.curQuickSwitchSelectIndex

	if self.curQuickSwitchSelectIndex == -1 then
		if deltaZoom > 0 then
			return
		end

		self.curQuickSwitchSelectIndex = 0

		for index, data in ipairs(self.curPetTeamFormationData) do
			if data.isOriginal then
				self.curQuickSwitchSelectIndex = index - 1

				break
			end
		end
	elseif deltaZoom > 0 then
		self.curQuickSwitchSelectIndex = math.max(0, self.curQuickSwitchSelectIndex - 1)
	else
		self.curQuickSwitchSelectIndex = math.min(self.curQuickSwitchMaxIndex, self.curQuickSwitchSelectIndex + 1)
	end

	self.quickSwitchPetTeamUList:GoToIndexMinCost(self.curQuickSwitchSelectIndex, true, self.lastQuickSwitchSelectIndex == -1)
end

function PetListUIComponent.canOpenQuickSwitchPetTeamPanel()
	local player = pg.me
	local pawn = pg.pawn

	if not player or not pawn or player:isInCombat() or player:QTE_ST() or player.isHudInSkillExState or player.inTeammateView or player:isControllingExploreEnt() or player:RIDING_ST() or player:SPECIAL_VEHICLE_RIDE_ST() then
		return false
	end

	local characterState = pawn.characterState

	if CharacterStateConst.isExploreState(characterState) or CharacterStateConst.isChildOfState(characterState, CharacterStateConst.FLYING) or CharacterStateConst.isChildOfState(characterState, CharacterStateConst.CLIMBWATERFALL) or CharacterStateConst.isChildOfState(characterState, CharacterStateConst.SURF) or CharacterStateConst.isChildOfState(characterState, CharacterStateConst.SWIMMIMICRY) then
		return false
	end

	return pg.game:checkModuleEnable(ClientConst.ModuleKey.Skill) and pg.game:checkModuleEnable(ClientConst.ModuleKey.NormalAttack) and pg.game:checkModuleEnable(ClientConst.ModuleKey.Dash) and (not pg.space or not pg.space.isGrabEgg or not pg.space:isGrabEgg())
end

function PetListUIComponent:loadQuickSwitchPetTeamPanel()
	local container = self.panelTeamSelUContainer

	if self.quickSwitchPetTeamLoading == container then
		return
	end

	self.quickSwitchPetTeamLoading = container

	container:LoadDefaultUrlManually(function(content)
		if self.panelTeamSelUContainer ~= container then
			return
		end

		self.quickSwitchPetTeamLoading = nil

		if IsNil(content) then
			self:onTriggerCloseQuickSwitchPanel(false)

			return
		end

		self.panelTeamComponent = content

		local objectReference = content:GetComponent("ObjectReference")

		self.quickSwitchPetTeamUList = objectReference:GetRefValue("quickSwitchPetTeamUList")
		self.confirmUButton = objectReference:GetRefValue("confirmUButton")

		local confirmObjectReference = self.confirmUButton:GetComponent("ObjectReference")

		self.confirmHotKeyContent = confirmObjectReference:GetRefValue("keyHotKeyContent")

		self:refreshConfirmHotKey()

		self.exitUButton = objectReference:GetRefValue("exitUButton")
		self.keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")

		self:setQuickSwitchPetTeamList()

		self.temporaryTeam = objectReference:GetRefValue("temporaryTeam")

		self:setTemporaryPetTeamList()

		if self.quickSwitchPetTeamPanelOpened then
			if self:checkUIShow() and self:getQuickSwitchPetTeamVisible() then
				self:refreshQuickSwitchPetTeamList()
			else
				self:onTriggerCloseQuickSwitchPanel(false)
			end
		end
	end)
end

function PetListUIComponent:refreshQuickSwitchPetTeamList()
	local teamList = self.quickSwitchPetTeamUList
	local previousData = self.curPetTeamFormationData
	local player = pg.me
	local slotCount = Utils.getCombatPetMaxNum(player.combatMode)
	local slotCapacity = Utils.getCombatPetMaxNum(Const.COMBAT_TYPE_DEFAULT)

	if slotCount < 1 or slotCapacity < slotCount then
		logger:error("Invalid quick formation slot count, combatMode, slotCount, capacity: ", player.combatMode, slotCount, slotCapacity)

		return
	end

	self:setTemporaryPetTeamList()

	local petTeamFormationData = LuaUIUtils.getAllPetPrepareBattleTeamInfo()
	local curPetFormationIndex = player.curPetFormationIndex
	local previousSelectedIndex = teamList.selectedIndex
	local replaceList = not previousData or #previousData ~= #petTeamFormationData
	local selectedIndex = 0
	local scrollIndex = 0

	for idx, data in ipairs(petTeamFormationData) do
		data.slotCount = slotCount
		data.isOriginal = self.temporaryPetTeamData ~= nil and data.index == curPetFormationIndex

		if string.isNilOrEmpty(data.teamName) then
			data.displayName = string.format("%s %d", pg.getGameString("DEFAULT_TEAM_NAME"), data.index)
		else
			data.displayName = data.teamName
		end

		if not replaceList and previousData[idx].index ~= data.index then
			replaceList = true
		end

		if data.index == curPetFormationIndex then
			selectedIndex = idx - 1
			scrollIndex = selectedIndex
		end
	end

	if self.temporaryPetTeamData then
		selectedIndex = -1
	end

	self.curQuickSwitchMaxIndex = #petTeamFormationData - 1
	self.curQuickSwitchSelectIndex = selectedIndex

	if replaceList then
		self.lastQuickSwitchSelectIndex = nil
		self.curPetTeamFormationData = petTeamFormationData

		teamList:SetList(petTeamFormationData)
	else
		self.lastQuickSwitchSelectIndex = previousSelectedIndex

		for idx, data in ipairs(petTeamFormationData) do
			local previousRow = previousData[idx]

			if self:hasQuickSwitchRowChanged(previousRow, data) then
				previousRow.displayName = data.displayName
				previousRow.slotCount = data.slotCount
				previousRow.isOriginal = data.isOriginal
				previousRow.petsData = data.petsData

				teamList:RefreshElement(idx - 1)
			end
		end
	end

	if #petTeamFormationData > 0 then
		if replaceList or previousSelectedIndex ~= selectedIndex then
			teamList:SelectItem(selectedIndex)
		end

		teamList:GoToIndex(scrollIndex, true)
	end

	if self.temporaryTeamButton then
		self:refreshPetCellSelected(self.temporaryTeamButton)
	end

	self:refreshQuickSwitchPetTeamRestraint()
end

function PetListUIComponent:openQuickSwitchPetTeamPanel()
	if self.quickSwitchPetTeamPanelOpened or not self:getQuickSwitchPetTeamVisible() then
		return false
	end

	local player = pg.me

	self.panelUComponent:TryChangePage("TeamSel", 1)

	if self.quickSwitchPetTeamUList then
		self:refreshQuickSwitchPetTeamList()
	end

	player.forbidCameraZoom = true

	pg.global.ui.interact:setUIHide(UIConst.UI_HIDE_KEY.PET_TEAM_QUICK_SWITCH, true)

	self.quickSwitchPetTeamPanelOpened = true

	pg.global.ui.hudV2:hideBaseComponentsWithState({
		HudSplicingCfg.componentName.skillRD,
		HudSplicingCfg.componentName.mobileSkill,
		HudSplicingCfg.componentName.mobile3C
	}, UIConst.UI_HIDE_KEY.PET_TEAM_QUICK_SWITCH)
	self:refreshQuickSwitchPetTeamVisible()

	if not self.quickSwitchPetTeamUList then
		self:loadQuickSwitchPetTeamPanel()
	end

	return self.quickSwitchPetTeamPanelOpened
end

function PetListUIComponent:getValidShieldPetIdx(petEnt)
	if not petEnt then
		return 0
	end

	local player = pg.me

	if not player or not player.petPrepareList then
		return
	end

	local refreshPetIdx = 0

	for idx, petId in pairs(player.petPrepareList) do
		if petId == petEnt.id then
			refreshPetIdx = idx

			break
		end
	end

	return refreshPetIdx
end

function PetListUIComponent:refreshPetShieldByPetEnt(petEnt)
	local refreshPetIdx = self:getValidShieldPetIdx(petEnt)

	if refreshPetIdx == 0 then
		return
	end

	self:refreshPetShield(nil, refreshPetIdx, petEnt)
end

function PetListUIComponent:refreshPetShield(btnObjectReference, petIdx, petEnt)
	if petIdx <= 0 or not petEnt then
		return
	end

	local objectReference = self.petBtnRefList[petIdx].objRef
	local barShieldUSlider = self.petBtnRefList[petIdx].barShieldUSlider

	if barShieldUSlider == nil then
		barShieldUSlider = objectReference:GetRefValue("barShieldUSlider")
		self.petBtnRefList[petIdx].barShieldUSlider = barShieldUSlider
	end

	local barShieldUWidget = self.petBtnRefList[petIdx].barShieldUWidget

	if barShieldUWidget == nil then
		barShieldUWidget = objectReference:GetRefValue("barShieldUWidget")
		self.petBtnRefList[petIdx].barShieldUWidget = barShieldUWidget
	end

	local barShieldAnimation = self.petBtnRefList[petIdx].barShieldAnimation

	if barShieldAnimation == nil then
		barShieldAnimation = objectReference:GetRefValue("barShieldAnimation")
		self.petBtnRefList[petIdx].barShieldAnimation = barShieldAnimation
	end

	if not barShieldUSlider or not barShieldUWidget then
		return
	end

	local curShieldPoint = 0
	local maxShieldPoint = 0
	local isShieldExist = false
	local shieldDataList = petEnt and petEnt.shieldDataList or {}

	for i = #shieldDataList, 1, -1 do
		local shieldData = shieldDataList[i]

		if shieldData.curPoint > 0 then
			curShieldPoint = math.max(curShieldPoint, shieldData.curPoint)
			petEnt.shieldMaxPointMap = petEnt.shieldMaxPointMap or {}
			maxShieldPoint = math.max(petEnt.shieldMaxPointMap[shieldData.buffInsId] or 0, curShieldPoint)
			petEnt.shieldMaxPointMap[shieldData.buffInsId] = maxShieldPoint
			isShieldExist = true

			break
		end
	end

	if not isShieldExist or curShieldPoint <= 0 then
		local masterEntity = petEnt:getMasterEntity()
		local masterShieldDataList = masterEntity.shieldDataList or {}

		for i = #masterShieldDataList, 1, -1 do
			local shieldData = masterShieldDataList[i]

			if shieldData.curPoint > 0 then
				curShieldPoint = math.max(curShieldPoint, shieldData.curPoint)
				masterEntity.shieldMaxPointMap = masterEntity.shieldMaxPointMap or {}
				maxShieldPoint = math.max(masterEntity.shieldMaxPointMap[shieldData.buffInsId] or 0, curShieldPoint)
				masterEntity.shieldMaxPointMap[shieldData.buffInsId] = maxShieldPoint
				isShieldExist = true

				break
			end
		end
	end

	local isActived = self.petSheildActiveRecords[petIdx] or false
	local isInBreaking = self.petSheildIsInBreakRecords[petIdx] or false

	if isShieldExist then
		if isActived and isInBreaking then
			self:killPetShieldBreakTimer(petIdx)

			isActived = false
		end

		if not isActived then
			LuaUIUtils.setUIViewVisible(barShieldUWidget, true)

			if barShieldAnimation then
				barShieldAnimation:Play("VX_Node_HUD_HP_Pet_BarShield_In")
			end
		end

		self.petSheildActiveRecords[petIdx] = true
	end

	local shieldPointRatio = 0

	if isShieldExist then
		maxShieldPoint = math.max(maxShieldPoint, 0.01)
		shieldPointRatio = math.clamp(curShieldPoint / maxShieldPoint, 0, 1)
	end

	barShieldUSlider:ProgressHp(shieldPointRatio)
end

function PetListUIComponent:refreshPetShieldBreakByPetEnt(petEnt)
	local refreshPetIdx = self:getValidShieldPetIdx(petEnt)

	if refreshPetIdx == 0 then
		return
	end

	self:refreshPetShieldBreak(nil, refreshPetIdx, petEnt)
end

function PetListUIComponent:refreshPetShieldBreak(btnObjectReference, petIdx, petEnt)
	if petIdx <= 0 or not petEnt then
		return
	end

	if self.petSheildIsInBreakRecords[petIdx] then
		return
	end

	local barShieldUWidget = self.petBtnRefList[petIdx].barShieldUWidget

	if barShieldUWidget == nil then
		local objectReference = self.petBtnRefList[petIdx].objRef

		barShieldUWidget = objectReference:GetRefValue("barShieldUWidget")
		self.petBtnRefList[petIdx].barShieldUWidget = barShieldUWidget
	end

	if not barShieldUWidget then
		return
	end

	local button = self.petBtnRefList[petIdx].button

	self.petSheildIsInBreakRecords[petIdx] = true

	local isActived = self.petSheildActiveRecords[petIdx] or false

	if isActived and button then
		button:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)

		self.delayHideBarShieldTimers[petIdx] = TimerManager.addTimer(0.5, function()
			self:killPetShieldBreakTimer(petIdx)
		end)
	end
end

function PetListUIComponent:killPetShieldBreakTimer(petIdx)
	if petIdx <= 0 then
		return
	end

	local barShieldUWidget = self.petBtnRefList[petIdx].barShieldUWidget

	if barShieldUWidget == nil then
		local objectReference = self.petBtnRefList[petIdx].objRef

		barShieldUWidget = objectReference:GetRefValue("barShieldUWidget")
		self.petBtnRefList[petIdx].barShieldUWidget = barShieldUWidget
	end

	if barShieldUWidget then
		LuaUIUtils.setUIViewVisible(barShieldUWidget, false)
	end

	self.petSheildActiveRecords[petIdx] = false
	self.petSheildIsInBreakRecords[petIdx] = false

	local timerId = self.delayHideBarShieldTimers and self.delayHideBarShieldTimers[petIdx]

	if timerId then
		TimerManager.removeTimer(timerId)
	end

	self.delayHideBarShieldTimers[petIdx] = nil
end

function PetListUIComponent:onPetFormationModified()
	if self.petBtnRefList and self.petInfoList then
		for idx, btnRefInfo in ipairs(self.petBtnRefList) do
			local data = self.petInfoList[idx]

			if btnRefInfo.button and data and data.tIndex == 0 then
				self:refreshPetTemporaryTeamTag(btnRefInfo.button, btnRefInfo.objRef)
			end
		end
	end

	self:refreshQuickSwitchPetTeamVisible(true)
	self:setTemporaryPetTeamList()

	if self.quickSwitchPetTeamPanelOpened and self.quickSwitchPetTeamUList then
		if self:getQuickSwitchPetTeamVisible() then
			self:refreshQuickSwitchPetTeamList()
		else
			self:onTriggerCloseQuickSwitchPanel(false)
		end
	end
end

function PetListUIComponent:onPetCrownStateChange(info)
	if not self.petInfoList then
		return
	end

	local changedPetId = info and info.petId

	for petIdx = 1, MAX_PET_COUNT do
		local data = self.petInfoList[petIdx]

		if data and data.id and (not changedPetId or data.id == changedPetId) then
			local objectReference = self:getButtonObjRef(petIdx)

			self:refreshPetCrown(objectReference, data, true)
		end
	end
end

function PetListUIComponent:registerSupportPetSkillBtn(skillBtn, petBtn, petIdx, skillInfo)
	local skillQteHandled = false

	skillBtn.enabledLongPress = true

	function skillBtn.luaBeginLongPress()
		if skillQteHandled then
			return
		end

		local curPetEntity = Utils.getPlayerPetByTeamIndex(pg.me, petIdx)

		if not curPetEntity or not ToBool(curPetEntity.coreAbilityId) then
			return
		end
	end

	function skillBtn.luaPress()
		skillQteHandled = false

		if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
			skillQteHandled = true

			return
		end

		if not self.showPetList then
			return
		end

		local curPetEntity = Utils.getPlayerPetByTeamIndex(pg.me, petIdx)

		if not curPetEntity or not ToBool(curPetEntity.coreAbilityId) then
			pg.global.showBubbleMessageById(NoticeDef.NOT_EQUIP_SUPPORT_SKILL)
			petBtn:InvokeCallback(CS.XGUI.EInvokeTime.User2)

			return
		end

		pg.game.controller.longPressMap[curPetEntity.coreAbilityId] = Time.secondCache

		local abilityId = curPetEntity.coreAbilityId
		local endSwitch = curPetEntity:tryStopSwitchAbility(abilityId)

		if endSwitch then
			return
		end

		local rePressSkillSlotInfo = curPetEntity.rePressSkillSlotInfo and curPetEntity.rePressSkillSlotInfo[abilityId]
		local gameTime = curPetEntity:getGameTime()

		if rePressSkillSlotInfo and gameTime < rePressSkillSlotInfo.endTime then
			if not rePressSkillSlotInfo.triggerStartTime or gameTime > rePressSkillSlotInfo.triggerStartTime then
				curPetEntity:serverMsg("RPC_CS_RePressSkillSlot", abilityId)
				curPetEntity.subject:notify(AbilityConst.COMBAT_EVENT_ON_RE_PRESS_SKILL_SLOT, abilityId)
			end

			return
		end

		local lockedActorId = pg.me.lockedActorId ~= 0 and pg.me.lockedActorId or nil
		local result, reason = curPetEntity:checkCanCastAbility(abilityId, lockedActorId)

		if not result then
			local noticeId = Utils.abilityReason2noticeId(reason)

			if NoticeDef.FAIL ~= noticeId then
				pg.global.showBubbleMessageById(noticeId)
			end
		else
			local switchResult, showBlockedToast = pg.me:switchToPetByIndex(petIdx, true, abilityId)

			if switchResult == false and showBlockedToast then
				ClientUtils.showBubbleMessage(NoticeDef.SWITCH_PET_BLOCKED)
			end
		end
	end

	function skillBtn.luaRelease()
		if skillQteHandled then
			skillQteHandled = false

			return
		end

		local curPetEntity = Utils.getPlayerPetByTeamIndex(pg.me, petIdx)

		if not curPetEntity or not ToBool(curPetEntity.coreAbilityId) then
			return
		end

		local abilityId = curPetEntity.coreAbilityId

		curPetEntity:stopChargeByAbilityId(abilityId)

		pg.game.controller.longPressMap[curPetEntity.coreAbilityId] = nil
	end
end

function PetListUIComponent:onModuleEnableChanged(changeInfo)
	local moduleKey = changeInfo.moduleKey

	if moduleKey == ClientConst.ModuleKey.PetList then
		self:refreshPetListVisible()
	end

	if moduleKey == ClientConst.ModuleKey.PetList or moduleKey == ClientConst.ModuleKey.Skill or moduleKey == ClientConst.ModuleKey.NormalAttack or moduleKey == ClientConst.ModuleKey.Dash then
		self:onQuickSwitchPetTeamStateChanged()
	end
end

function PetListUIComponent:onExtraTempPetStateChange()
	self:refreshPetListVisible()
end

function PetListUIComponent:refreshPossessHp(petIdx, ov, nv)
	if petIdx > 0 then
		self:refreshPetHp(nil, petIdx)
	end
end

function PetListUIComponent:refreshPetListOnLockedTgtChange()
	if self.quickSwitchPetTeamPanelOpened then
		self:refreshQuickSwitchPetTeamRestraint()
	end

	for idx = 1, self.curPetMaxCnt do
		local button = self:getButtonByIdx(idx)

		if button then
			self:showBtnResist(button, idx)
			self:showBtnRecommend(button, idx)
		end
	end
end

function PetListUIComponent:refreshChangeState(abilityId)
	local player = pg.me

	if not player then
		return
	end

	for i = 1, self.curPetMaxCnt do
		local petEntity = Utils.getPlayerPetByTeamIndex(player, i)

		if petEntity and petEntity.coreAbilityId == abilityId then
			local button = self:getButtonByIdx(i)

			if button then
				local data = self.petInfoList[i]

				if data.tIndex == 0 then
					local skillUContainer = self.petBtnRefList[i].skillUContainer

					self:refreshPetSupportSkillBtnState(skillUContainer, i)

					if skillUContainer and skillUContainer.content then
						self:refreshSupportSkillCD(skillUContainer.content, skillUContainer, petEntity, i, self.refreshPetSupportSkillBtnReady)
					end
				elseif data.tIndex == 1 then
					self:refreshSupportPetSkillState(button, i, true)
				end
			end
		end
	end
end

function PetListUIComponent:onBuffChange(info)
	local petIdx, isTeamBuff = self:m_checkBuffMsgRespond(info)

	if petIdx then
		self:refreshBuffList(nil, petIdx)
	elseif isTeamBuff then
		for i = 1, self.curPetMaxCnt do
			self:refreshBuffList(nil, i)
		end
	end
end

function PetListUIComponent:m_checkBuffMsgRespond(info)
	if not info or not pg.me then
		return nil, false
	end

	local entId = info.entId

	if not entId then
		return nil, false
	end

	local ret, idx = ClientUtils.checkPetIsFollowPet(entId)

	if ret then
		return idx, false
	end

	if info.isTeamBuff and entId == pg.me.id then
		return nil, true
	end

	return nil, false
end

function PetListUIComponent:m_getPartnerBuffUList(petIdx)
	local btnObjectReference = self:getButtonObjRef(petIdx)

	if not btnObjectReference then
		return nil
	end

	return btnObjectReference:GetRefValue("listBuffUList")
end

function PetListUIComponent:onBuffAdd(info)
	local buffData = info and info.newBuffData

	if not buffData then
		return
	end

	local petIdx, isTeamBuff = self:m_checkBuffMsgRespond(info)

	if petIdx then
		self:m_addBuffForPet(petIdx, buffData)
	elseif isTeamBuff then
		for i = 1, self.curPetMaxCnt do
			self:m_addBuffForPet(i, buffData)
		end
	end
end

function PetListUIComponent:m_addBuffForPet(petIdx, buffData)
	local petEnt = self.ctrl.model:getFollowPetEnt(petIdx)

	if not petEnt then
		return
	end

	self.curPetBuffLists[petIdx] = self.curPetBuffLists[petIdx] or {}

	local curList = self.curPetBuffLists[petIdx]
	local listBuff = self:m_getPartnerBuffUList(petIdx)
	local buffInfo = BuffUIUtils._addBuffInfo(buffData, petEnt, {})

	if not buffInfo then
		return
	end

	local maxCount = SysConfigData.teammateBuffCount or 4
	local idx = BuffUIUtils.computeInsertIndex(curList, buffInfo, maxCount)

	if idx <= 0 then
		return
	end

	if maxCount <= #curList then
		BuffUIUtils.tryRemoveBuff(listBuff, curList, #curList)
	end

	BuffUIUtils.tryInsertBuff(listBuff, curList, idx, buffInfo)

	if listBuff then
		LuaUIUtils.setUIViewVisible(listBuff, true)
	end

	local should, delayTime, instanceId = BuffUIUtils.scheduleDisappearHint(self, buffInfo)

	if should then
		self.buffDisappearHintTimer[instanceId] = TimerManager.addTimer(delayTime, function()
			BuffUIUtils.invokeDisappearHintFx(self:m_getPartnerBuffUList(petIdx), curList, instanceId)
		end)
	end
end

function PetListUIComponent:onBuffRemove(info)
	if not info then
		return
	end

	BuffUIUtils.clearBuffDisappearHintTimer(self, info.buffInsId)

	local petIdx, isTeamBuff = self:m_checkBuffMsgRespond(info)

	if petIdx then
		self:m_removeBuffForPet(petIdx, info.buffInsId)
	elseif isTeamBuff then
		for i = 1, self.curPetMaxCnt do
			self:m_removeBuffForPet(i, info.buffInsId)
		end
	end
end

function PetListUIComponent:m_removeBuffForPet(petIdx, buffInsId)
	local curList = self.curPetBuffLists and self.curPetBuffLists[petIdx]

	if not curList then
		return
	end

	local idx = BuffUIUtils.findBuffIndex(curList, buffInsId)

	if idx > 0 then
		local listBuff = self:m_getPartnerBuffUList(petIdx)

		BuffUIUtils.tryRemoveBuff(listBuff, curList, idx)

		if listBuff and #curList == 0 then
			LuaUIUtils.setUIViewVisible(listBuff, false)
		end
	end
end

function PetListUIComponent:onBuffExpiredTimeChange(info)
	local petIdx, isTeamBuff = self:m_checkBuffMsgRespond(info)

	if petIdx then
		self:m_updateBuffExpiredTimeForPet(petIdx, info)
	elseif isTeamBuff then
		for i = 1, self.curPetMaxCnt do
			self:m_updateBuffExpiredTimeForPet(i, info)
		end
	end
end

function PetListUIComponent:m_updateBuffExpiredTimeForPet(petIdx, info)
	local curList = self.curPetBuffLists and self.curPetBuffLists[petIdx]

	if not curList then
		return
	end

	local listBuff = self:m_getPartnerBuffUList(petIdx)
	local buffInfo = BuffUIUtils.updateBuffExpiredTime(listBuff, curList, info)

	if buffInfo then
		local should, delayTime, instanceId = BuffUIUtils.rescheduleDisappearHint(self, buffInfo)

		if should then
			self.buffDisappearHintTimer[instanceId] = TimerManager.addTimer(delayTime, function()
				BuffUIUtils.invokeDisappearHintFx(self:m_getPartnerBuffUList(petIdx), curList, instanceId)
			end)
		end
	end
end

function PetListUIComponent:onBuffLayerChange(info)
	local petIdx, isTeamBuff = self:m_checkBuffMsgRespond(info)

	if petIdx then
		self:invokeBuffLayerFx(info, petIdx)
	elseif isTeamBuff then
		for i = 1, self.curPetMaxCnt do
			self:invokeBuffLayerFx(info, i)
		end
	end
end

function PetListUIComponent:invokeBuffLayerFx(info, petIdx)
	local curBuffList = self.curPetBuffLists[petIdx]

	if not curBuffList then
		return
	end

	BuffUIUtils.applyLayerChange(self:m_getPartnerBuffUList(petIdx), curBuffList, info)
end

function PetListUIComponent:invokeBuffDelayHintFx(info, petIdx)
	local curBuffList = self.curPetBuffLists[petIdx]

	if not curBuffList then
		return
	end

	for index, buffInfo in ipairs(curBuffList) do
		if buffInfo.instanceId == info.newBuffData.instanceId then
			local btnObjectReference = self:getButtonObjRef(petIdx)
			local listBuff = btnObjectReference:GetRefValue("listBuffUList")
			local flag, buffBtn = listBuff:TryGetChildAt(index - 1)

			if flag then
				buffBtn:InvokeCallback(CS.XGUI.EInvokeTime.Custom5)
			end

			break
		end
	end
end

function PetListUIComponent:onShowPetHealEffect(petId)
	for idx, id in ipairs(pg.me.petPrepareList) do
		if id == petId then
			self:showHealEffect(nil, idx)
		end
	end
end

function PetListUIComponent:refreshHudPetListByEnt(ent)
	if not ent then
		return
	end

	local petIdx = ent.partnerIndex

	if petIdx == nil or petIdx <= 0 then
		return
	end

	local petData = self.petInfoList[petIdx]
	local button = self:getButtonByIdx(petIdx)

	if not button then
		return
	end

	if not petData then
		return
	end

	if petData.index == INVALID_ITEM then
		PetListUIUtils.fillFollowPetInfos(self.petInfoList)
	end

	if petData.tIndex == 0 then
		self:refreshPet(button, petIdx, petData)
	elseif petData.tIndex == 1 then
		self:refreshSupportPet(button, petIdx)
	end
end

function PetListUIComponent:refreshPetListOnBattleModeChange(mode)
	if self.spaceBattleMode == mode then
		return
	end

	local hasSupportPet = mode > 0

	for i = 1, self.curPetMaxCnt do
		local curPetInfo = self.petInfoList[i]

		if hasSupportPet and mode < i then
			curPetInfo.tIndex = 1
		else
			curPetInfo.tIndex = 0
		end
	end

	self.spaceBattleMode = mode
	self.spaceBattleModeDirty = true

	self:forceClearInfo()
	self:refreshHudPetList()
end

function PetListUIComponent:refreshPetListOnControlEntChange(info)
	local controlInputEvent = info.inputEvent

	if controlInputEvent == Const.EVENT_CLIENT_PRE_EXPLORE then
		self:refreshPetListOnDelayExploreChange()
	else
		local player = pg.me
		local playerInFuse = not player:isControllingMaster()

		if self.curPlayerInFuse ~= playerInFuse then
			self.curPlayerInFuse = playerInFuse

			self:refreshPetBtnState(self.curSelectedPetIndex)
		end

		if pg.pawn.isInBuffControlST then
			self:refreshPetListOnDelayExploreChange()
		end
	end
end

function PetListUIComponent:refreshPetListOnCombatPetChange(curIndex)
	if curIndex ~= self.curSelectedPetIndex then
		self:refreshPetBtnState(self.curSelectedPetIndex)
		self:refreshPetBtnState(curIndex)

		self.curSelectedPetIndex = curIndex
	end
end

function PetListUIComponent:refreshPetListOnDelayExploreChange()
	for i = 1, self.curPetMaxCnt do
		self:refreshPetBtnState(i)
	end
end

function PetListUIComponent:onCharacterStateChanged()
	if self.quickSwitchPetTeamPanelOpened and not self:getQuickSwitchPetTeamVisible() then
		self:onTriggerCloseQuickSwitchPanel(false)
	else
		self:refreshQuickSwitchPetTeamVisible()
	end

	if pg.me:EXTRA_TEMP_PET_ST() then
		return
	end

	for i = 1, self.curPetMaxCnt do
		self:refreshPetBtnState(i)
	end
end

function PetListUIComponent:onSwitchPetFailed(showBlockedToast)
	for i = 1, self.curPetMaxCnt do
		local maskAnimation = self.petBtnRefList[i].maskAnimation

		if maskAnimation == nil then
			local objectReference = self.petBtnRefList[i].objRef

			maskAnimation = objectReference:GetRefValue("maskAnimation")
			self.petBtnRefList[i].maskAnimation = maskAnimation
		end

		if maskAnimation then
			maskAnimation:Play("VX_Node_HUD_HP_Pet_Shake")
		end
	end

	if showBlockedToast then
		ClientUtils.showBubbleMessage(NoticeDef.SWITCH_PET_BLOCKED)
	end
end

function PetListUIComponent:_cachePetBtnComponent(button, idx)
	local objectReference = button:GetComponent("ObjectReference")
	local btnRefInfo = self.petBtnRefList[idx]

	btnRefInfo.button = button
	btnRefInfo.objRef = objectReference
	btnRefInfo.itemTryingUContainer = objectReference:GetRefValue("itemTryingUContainer")
	btnRefInfo.skillUContainer = objectReference:GetRefValue("btnSkillContainerUContainer")
	btnRefInfo.functionTypeIcon = objectReference:GetRefValue("functionTypeIcon")

	local icon = objectReference:GetRefValue("iconUImage")

	if btnRefInfo.icon ~= icon then
		btnRefInfo.displayedPetIconUrl = nil
	end

	btnRefInfo.icon = icon
	btnRefInfo.levelNum = objectReference:GetRefValue("numUBaseText")
	btnRefInfo.bloodKeyHintUWidget = objectReference:GetRefValue("bloodKeyHintUWidget")

	local isSelected = pg.me.curIndex == idx

	btnRefInfo.isSelected = isSelected

	btnRefInfo.skillUContainer:SetActiveByOutOfView(not isSelected)

	btnRefInfo.supportSkillVisible = not isSelected
end

function PetListUIComponent:setBloodKeyHintVisible(visible)
	if not self.petBtnRefList then
		return
	end

	for i = 1, MAX_PET_COUNT do
		local btnRefInfo = self.petBtnRefList[i]

		if btnRefInfo and btnRefInfo.bloodKeyHintUWidget then
			btnRefInfo.bloodKeyHintUWidget.gameObject:SetActiveEx(visible)
		end
	end
end

function PetListUIComponent:_cacheSupportPetBtnComponent(button, idx)
	local objectReference = button:GetComponent("ObjectReference")
	local btnRefInfo = self.petBtnRefList[idx]

	btnRefInfo.supportSkillInfo = nil
	btnRefInfo.supportSkillBtnRefInfo = nil
	btnRefInfo.supportSkillNameTextCache = nil
	btnRefInfo.button = button
	btnRefInfo.objRef = objectReference
	btnRefInfo.supportSkillBtn = objectReference:GetRefValue("btnSkillUButton")

	local icon = objectReference:GetRefValue("imgPetUImage")

	if btnRefInfo.icon ~= icon then
		btnRefInfo.displayedPetIconUrl = nil
	end

	btnRefInfo.icon = icon
end

function PetListUIComponent:_cachePetSupportSkillComponent(button, idx)
	local objectReference = button:GetComponent("ObjectReference")
	local btnRefInfo = self.petBtnRefList[idx]

	btnRefInfo.petCoreAbilityId = nil
	btnRefInfo.supportSkillEpCost = nil
	btnRefInfo.petSupportSkillBtn = button
	btnRefInfo.skillCostData = btnRefInfo.skillCostData or {}
	btnRefInfo.petSupportSkillCountDown = objectReference:GetRefValue("cDUCountDown")
	btnRefInfo.petSupportSkillCountDownVisible = false
	btnRefInfo.iconSkillUImage = objectReference:GetRefValue("iconUImage")
	btnRefInfo.skillCostUSDFText = objectReference:GetRefValue("numUSDFText")
	btnRefInfo.skillReadyFxUContainer = objectReference:GetRefValue("vXRefreshUContainer")
end

function PetListUIComponent:getButtonByIdx(index)
	return self.petBtnRefList[index].button
end

function PetListUIComponent:getButtonObjRef(index)
	return self.petBtnRefList[index].objRef
end

function PetListUIComponent:checkLevelUpFxReadyAndPlay(petIdx)
	if self.petLevelUpContents[petIdx] then
		return true
	end

	local objectReference = self.petBtnRefList[petIdx].objRef
	local levelUpUContainer = objectReference:GetRefValue("levelNewUContainer")

	levelUpUContainer:LoadDefaultUrlManually(function(content)
		self.petLevelUpContents[petIdx] = content
		self.petLevelUpObjRefs[petIdx] = self.petLevelUpContents[petIdx]:GetComponent("ObjectReference")

		self:consumeLevelUpCmd(petIdx)
	end)

	return false
end

function PetListUIComponent:forceClearInfo()
	for i = 1, MAX_PET_COUNT do
		lume.clear(self.petInfoList[i])

		self.petInfoList[i].id = false

		lume.clear(self.petBtnRefList[i])

		self.petBtnRefList[i].imgTryVisible = false
		self.petBtnRefList[i].resistState = UIConst.RESIST_STATE.NONE
		self.petBtnRefList[i].petState = UIConst.PET_LIST_PET_STATE.NORMAL
	end
end

function PetListUIComponent:playShowAnim()
	if self.showAnim then
		self.showAnim:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function PetListUIComponent:playHideAnim()
	if self.showAnim then
		self.showAnim:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

function PetListUIComponent:setTemporaryPetTeamList()
	local container = self.temporaryTeam

	if IsNil(container) then
		return
	end

	local player = pg.me
	local petId = player and player:getQuickLinkPetId()
	local visible = not string.isNilOrEmpty(petId)

	container:SetActive(visible)

	if not visible then
		self.temporaryPetTeamData = nil

		return
	end

	local petInfo = player:getPetInfo(petId)
	local teamName = pg.getGameString("TEMPORARY_TEAM_NAME")

	self.temporaryPetTeamData = {
		isTemporary = true,
		index = 0,
		displayName = teamName,
		slotCount = Utils.getCombatPetMaxNum(player.combatMode),
		petsData = petInfo and {
			LuaUIUtils.getPetCardMiniTeamInfo(petInfo)
		} or {}
	}

	if self.temporaryPetTeamLoading then
		return
	end

	self.temporaryPetTeamLoading = container

	container:SetUrlWithCallback("$UI_Node_Hud_TeamListCell.prefab", function(button)
		if self.temporaryTeam ~= container or pg.me ~= player then
			return
		end

		self.temporaryPetTeamLoading = nil

		local data = self.temporaryPetTeamData

		if IsNil(button) or not data then
			return
		end

		self.temporaryTeamButton = button
		button.buttonType = CS.XGUI.EButtonType.Default

		function button.luaClick()
			self:onTriggerCloseQuickSwitchPanel(false)
		end

		self:setupPetTeamEntry(button, -1, data)
	end)
end

return PetListUIComponent
