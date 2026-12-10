-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\AbilityUIUtils.lua

local logger = require("Core.Log.LoggerManager").getLogger("AbilityUIUtils")
local Utils = require("Common.Utils.Utils")
local AbilityUtils = require("Common.Utils.AbilityUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local GenderTextUtils = require("Utils.GenderTextUtils")
local ClientUtils = require("Utils.ClientUtils")
local ItemUtils = require("Common.Utils.ItemUtils")
local ClientAbilityUtils = require("Utils.ClientAbilityUtils")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local AbilityConst = require("Common.Const.AbilityConst")
local UIConst = require("Const.UIConst")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local AudioConst = require("Const.AudioConst")
local AvatarData = require("Data.avatar_data")
local SkillTagData = require("Data.skill_tag_data")
local AbilityParamData = require("Data.ability_param_data")
local AbilitySettingGlobalConstData = require("Data.ability_setting_global_const_data")
local ElementPropData = require("Data.element_prop_data")
local TempleSkillNameReplaceData = require("Data.temple_skill_name_replace_data")
local AddressDataConst = require("Const.AddressDataConst")
local TimerManager = require("Core.Timer.TimerManager")
local lume = require("Core.Common.lume")
local Time = require("Core.Common.Time")
local UIStringPool = require("Guis.Utils.UIStringPool")
local ClientSwitch = require("Common.ClientSwitch")
local NoticeDef = require("Common.NoticeDef")
local pg = pg
local ToBool = ToBool
local NotNil = NotNil
local AbilityUIUtils = {}
local SKILL_FAIL_NOTICE_SUPPRESS = {
	NoticeDef.WITHOUT_COMBO_ABILITY,
	NoticeDef.CD_LACK
}

function AbilityUIUtils.getSkillOwnerId(owner)
	return owner and (owner.actorId or owner.id) or nil
end

function AbilityUIUtils.resetEventSkillState(skillInfo, abilityId, owner)
	local ownerId = AbilityUIUtils.getSkillOwnerId(owner)

	if skillInfo.abilityId ~= abilityId or skillInfo.eventSkillOwnerId ~= ownerId then
		skillInfo.overrideTagId = nil
		skillInfo.overrideTagId = nil
		skillInfo.appliedOverrideTagId = nil
	end

	skillInfo.eventSkillOwnerId = ownerId
end

function AbilityUIUtils.setSkillDisplayName(btnRefInfo, skillInfo, name)
	local cache = btnRefInfo.nameTextCache
	local language = pg.languageType
	local gender = cache and GenderTextUtils.getPlayerGender()

	if cache and cache.text ~= nil and cache.source == (name or "") and cache.target == btnRefInfo.skillName and cache.language == language and cache.gender == gender and cache.abilityId == skillInfo.abilityId and cache.pawn == skillInfo.pawn then
		skillInfo.displayedSkillNameCached = true
		skillInfo.displayedSkillName = cache.text

		return
	end

	local displayName = pg.getLocalizationText(name or "")

	if cache or not skillInfo.enableLuaStateCache or not skillInfo.displayedSkillNameCached or skillInfo.displayedSkillName ~= displayName then
		skillInfo.displayedSkillNameCached = true
		skillInfo.displayedSkillName = displayName

		ClientTextUtils.setText(btnRefInfo.skillName, displayName)
	end

	if cache and btnRefInfo.skillName then
		cache.source = name or ""
		cache.target = btnRefInfo.skillName
		cache.language = language
		cache.gender = gender
		cache.abilityId = skillInfo.abilityId
		cache.pawn = skillInfo.pawn
		cache.text = displayName
	end
end

function AbilityUIUtils.setSkillNameWithoutOverride(btnRefInfo, skillInfo, name)
	if skillInfo.overrideTagId == nil then
		skillInfo.appliedOverrideTagId = nil

		AbilityUIUtils.setSkillDisplayName(btnRefInfo, skillInfo, name)
	end
end

function AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, iconUrl)
	if not skillInfo.enableLuaStateCache or not skillInfo.displayedSkillIconCached or skillInfo.displayedSkillIcon ~= iconUrl then
		skillInfo.displayedSkillIconCached = true
		skillInfo.displayedSkillIcon = iconUrl
		btnRefInfo.icon.url = iconUrl

		if btnRefInfo.waterIconBgUImage then
			btnRefInfo.waterIconBgUImage.url = iconUrl
			btnRefInfo.waterFillUImage.url = iconUrl
		else
			skillInfo.waitFreshWaterIcon = iconUrl
		end
	end
end

function AbilityUIUtils.setUIViewVisibleByCache(skillInfo, cacheKey, uiItem, visible)
	if not skillInfo.enableLuaStateCache or skillInfo[cacheKey] ~= visible then
		skillInfo[cacheKey] = visible

		LuaUIUtils.setUIViewVisible(uiItem, visible)
	end
end

function AbilityUIUtils.setGameObjectActiveByCache(skillInfo, cacheKey, gameObject, active)
	if not skillInfo.enableLuaStateCache or skillInfo[cacheKey] ~= active then
		skillInfo[cacheKey] = active

		gameObject:SetActiveEx(active)
	end
end

function AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, pageName, page)
	local pageCache = skillInfo.buttonPageCache

	if not pageCache then
		pageCache = {}
		skillInfo.buttonPageCache = pageCache
	end

	if not skillInfo.enableLuaStateCache or pageCache[pageName] ~= page then
		pageCache[pageName] = page

		btnRefInfo.button:TryChangePage(pageName, page)
	end
end

function AbilityUIUtils.getSkillBtnRefInfo(button, cacheBtnRefInfo)
	local objectReference = button:GetComponent("ObjectReference")
	local btnRefInfo = cacheBtnRefInfo or {}

	btnRefInfo.button = button
	btnRefInfo.objRef = objectReference

	local skillNameRoot = objectReference:GetRefValue("skillName")

	if skillNameRoot then
		btnRefInfo.skillNameRoot = skillNameRoot:GetComponent("UWidget")
	end

	btnRefInfo.skillName = objectReference:GetRefValue("txtNameUText")
	btnRefInfo.icon = objectReference:GetRefValue("iconUImage")
	btnRefInfo.keyBindingPro = objectReference:GetRefValue("keyBindingPro")
	btnRefInfo.pointListUContainer = objectReference:GetRefValue("pointListUContainer")
	btnRefInfo.countDown = objectReference:GetRefValue("cDUCountDown")
	btnRefInfo.maskMana = objectReference:GetRefValue("maskManaTransform")
	btnRefInfo.costRoot = objectReference:GetRefValue("costTransform")

	if NotNil(btnRefInfo.costRoot) then
		btnRefInfo.costNum = objectReference:GetRefValue("costNumUSDFText")
	end

	btnRefInfo.itemNumber = objectReference:GetRefValue("itemNumber")
	btnRefInfo.switchSkillCountDown = objectReference:GetRefValue("countDownMultiSkillUCountDown")
	btnRefInfo.strengthenUContainer = objectReference:GetRefValue("vXStrengthenGlowUContainer")
	btnRefInfo.transUContainer = objectReference:GetRefValue("transUContainer")
	btnRefInfo.waterStorageUContainer = objectReference:GetRefValue("waterStorageUContainer")

	return btnRefInfo
end

function AbilityUIUtils.fillCombatSkillInfo(skillInfo, abilityType)
	local isControllongPet = Utils.isPet(pg.pawn)

	if isControllongPet then
		local pet = pg.me:getCurMainCombatPetEntity()

		AbilityUIUtils.fillPetSkillInfoByType(skillInfo, pet, abilityType)

		skillInfo.pawn = pet

		return
	end

	AbilityUIUtils.fillPlayerSkillInfBySkillType(skillInfo, abilityType)

	skillInfo.pawn = pg.me
	skillInfo.intensityData = nil
end

function AbilityUIUtils.fillExploreSkillInfo(skillInfo)
	local isControllongPet = Utils.isPet(pg.pawn)

	if not isControllongPet then
		AbilityUIUtils.fillPlayerSkillInfBySkillType(skillInfo, AbilityConst.PLAYER_INITIATIVE_TYPE.INITIATIVE_T)

		skillInfo.intensityData = nil
		skillInfo.pawn = pg.me
	else
		local pet = pg.me:getCurMainCombatPetEntity()

		AbilityUIUtils.fillPetSkillInfoByType(skillInfo, pet, AbilityConst.EXPLORE_ABILITY)

		skillInfo.pawn = pet
	end
end

function AbilityUIUtils.fillPlayerSkillInfBySkillType(skillInfo, skillType)
	local playerSkillInfo = pg.me:getSkillInfoBySkillType(skillType)
	local abilityId = playerSkillInfo and playerSkillInfo.abilityId

	if skillType == AbilityConst.PLAYER_INITIATIVE_TYPE.INITIATIVE_T then
		abilityId = ClientConst.BackSkillId
	end

	if abilityId then
		local abilityId = pg.me:getRealCastAbilityId(abilityId)

		AbilityUIUtils.resetEventSkillState(skillInfo, abilityId, pg.me)

		local abilityParamData = pg.global.abilityMgr:getAbilityParamData(abilityId)

		if pg.me:checkArkSceneState() and not lume.findInList(abilityParamData.stateCheckExclude, Const.ARK_STATE_NAME) then
			AbilityUIUtils.resetEventSkillState(skillInfo, AbilityConst.ABILITY_ID_EMPTY, pg.me)

			skillInfo.abilityId = AbilityConst.ABILITY_ID_EMPTY

			return
		end

		skillInfo.abilityId = abilityId

		local attackType = abilityParamData.attackType
		local epCost = AbilityUtils.getAbilityParamEpCost(abilityParamData, pg.pawn)

		skillInfo.cost = epCost
		skillInfo.showCost = true
		skillInfo.elementType = abilityParamData.elementType
		skillInfo.name = abilityParamData.name

		if abilityParamData.tags and abilityParamData.tags[1] then
			local tagInfo = SkillTagData[abilityParamData.tags[1]]

			if tagInfo then
				skillInfo.name = tagInfo.tagName
			end
		end

		skillInfo.attackType = attackType
		skillInfo.skillType = skillType
		skillInfo.skillIcon = abilityParamData.icon
		skillInfo.abilityParamData = abilityParamData
		skillInfo.abilityType = skillType

		local abilityTemplateData = pg.global.abilityMgr:getAbilityTemplate(abilityId)

		if abilityTemplateData and abilityTemplateData.maxLoadedCnt then
			skillInfo.backListNum = abilityTemplateData.maxLoadedCnt
			skillInfo.loadingCd = abilityTemplateData.loadingCd
		else
			skillInfo.backListNum = nil
			skillInfo.loadingCd = nil
		end
	else
		AbilityUIUtils.resetEventSkillState(skillInfo, AbilityConst.ABILITY_ID_EMPTY, pg.me)

		skillInfo.abilityId = AbilityConst.ABILITY_ID_EMPTY
	end
end

function AbilityUIUtils.fillPetSkillInfoByType(skillInfo, pet, abilityType)
	if not pet then
		AbilityUIUtils.resetEventSkillState(skillInfo, AbilityConst.ABILITY_ID_EMPTY, pet)

		skillInfo.abilityId = AbilityConst.ABILITY_ID_EMPTY

		return
	end

	local abilityId = pet:getSkillIdByType(abilityType)

	AbilityUIUtils.fillSkillInfoByAbilityId(skillInfo, abilityId, pet)
end

function AbilityUIUtils.fillSkillInfoByAbilityId(skillInfo, abilityId, ent)
	if ToBool(abilityId) then
		AbilityUIUtils.resetEventSkillState(skillInfo, abilityId, ent)

		skillInfo.abilityId = abilityId

		local abilityTemplateData = pg.global.abilityMgr:getAbilityTemplate(abilityId)
		local abilityType = abilityTemplateData.abilityType
		local abilityParamId = pg.global.abilityMgr:getAbilityParamId(abilityId)
		local abilityParamData = AbilityParamData[abilityParamId] or {}
		local attackType = abilityParamData.attackType
		local epCost = AbilityUtils.getAbilityParamEpCost(abilityParamData, ent)

		if epCost then
			skillInfo.cost = epCost
			skillInfo.showCost = true
		end

		if abilityType == AbilityConst.ULTIMATE_ABILITY then
			skillInfo.cost = AbilityUtils.getAbilityParamSpCost(abilityParamData, ent)
			skillInfo.showCost = false
		end

		local rogueEpCost = AbilityUtils.getRogueEpCost(abilityParamData, pg.me)

		if rogueEpCost then
			skillInfo.rogueEpCost = rogueEpCost
		else
			skillInfo.rogueEpCost = nil
		end

		skillInfo.elementType = abilityParamData.elementType
		skillInfo.name = abilityParamData.name

		if abilityParamData.tags and abilityParamData.tags[1] and SkillTagData[abilityParamData.tags[1]] then
			skillInfo.name = SkillTagData[abilityParamData.tags[1]].tagName
		end

		if pg.me and pg.me.space and pg.me.space.isTemple and pg.me.space:isTemple() then
			local replaceData = TempleSkillNameReplaceData[abilityParamId]

			if replaceData then
				skillInfo.name = replaceData.tagName
			end
		end

		skillInfo.abilityId = abilityId
		skillInfo.attackType = attackType
		skillInfo.abilityType = abilityType
		skillInfo.abilityParamData = abilityParamData

		local skillIcon = abilityTemplateData.overrideIcon and abilityTemplateData.overrideIcon or abilityParamData.icon

		skillInfo.skillIcon = skillIcon

		if abilityTemplateData and abilityTemplateData.maxLoadedCnt then
			skillInfo.backListNum = abilityTemplateData.maxLoadedCnt
			skillInfo.loadingCd = abilityTemplateData.loadingCd
		else
			skillInfo.backListNum = nil
			skillInfo.loadingCd = nil
		end
	else
		AbilityUIUtils.resetEventSkillState(skillInfo, AbilityConst.ABILITY_ID_EMPTY, ent)

		skillInfo.abilityId = AbilityConst.ABILITY_ID_EMPTY
		skillInfo.backListNum = nil
		skillInfo.loadingCd = nil
	end
end

function AbilityUIUtils.fillMobileBtnExtraSkillInfo(skillInfo, skillWidget, skillJoyStick)
	skillInfo.skillJoyStick = skillJoyStick

	local hasJoyStick = NotNil(skillInfo.skillJoyStick)

	skillInfo.useJoyStick = hasJoyStick

	if hasJoyStick then
		local virtualRadiusScale = AbilitySettingGlobalConstData.indicatorJoystickVirtualRadiusScale or 1

		skillInfo.skillJoyStick.deadZoneThreshold = 0
		skillInfo.skillJoyStick.fixedHoldUsePressPosition = true
		skillInfo.skillJoyStick.virtualRadiusScale = math.max(virtualRadiusScale, 1)

		skillInfo.skillJoyStick.gameObject:SetActiveEx(false)
	end

	skillInfo.parentComponent = skillWidget and skillWidget:GetComponent("UWidget") or nil
end

function AbilityUIUtils.requestExitSupportPetControlAndCast(abilityId)
	local player = pg.me

	if not player then
		return
	end

	player:serverMsgNoGC("RPC_CS_NotifyExitSupportPetControl", abilityId or 0)
end

function AbilityUIUtils.handleNormalAttackActionPerformed(uiComp)
	local player = pg.me

	if player == nil then
		return
	end

	if not pg.game.input.lockCursor and not pg.game.input:isUsingGamepad() and not pg.global.ui:runPlatformByMobile() then
		return
	end

	if not pg.game:checkModuleEnable(ClientConst.ModuleKey.NormalAttack) then
		return
	end

	if pg.game.controller:isInControlMainPlayer() and player:checkPetUseGoSkill() then
		AbilityUIUtils.useGoSkill()

		return
	end

	if player:isControllingPet() and pg.pawn:BURROW_ST() and not pg.pawn:SKILL_ST() then
		pg.pawn:stopBurrow()

		return
	end

	if pg.me.inExploreState then
		return
	end

	if Utils.isSupportPet(pg.pawn, true) then
		local mainPet = player:getCurMainCombatPetEntity()
		local abilityId = mainPet and mainPet:getSkillIdByType(AbilityConst.WEAPON_NORMAL_ATK_ABILITY)

		AbilityUIUtils.requestExitSupportPetControlAndCast(abilityId)

		return
	end

	local abilityId = AbilityUtils:getNormalAttackAbilityId()

	if ToBool(abilityId) then
		pg.game.controller.longPressMap[abilityId] = Time.secondCache

		if pg.game.controller:isInControlMainPlayer() and player.isUsePetSkillMode then
			AbilityUIUtils.useGoSkill()

			return
		end

		pg.game.controller:useSkill(abilityId, AbilityConst.WEAPON_NORMAL_ATK_ABILITY)
	end

	AbilityUIUtils.cancelNormalAttackLongPressCallback(uiComp)

	uiComp.normalAttackLongPressTimer = uiComp:startTimer(function()
		AbilityUIUtils.onNormalAttackLongPress()
	end, 0)
end

function AbilityUIUtils.handleNormalAttackActionCanceled(uiComp)
	if pg.pawn and pg.pawn.combatTimelineRef.isNormalAttack and pg.pawn.combatTimelineRef.cnt > 0 then
		pg.pawn:stopChargeByAbilityId(pg.pawn.combatTimelineRef.abilityId)
	end

	AbilityUIUtils.cancelNormalAttackLongPressCallback(uiComp)

	pg.game.controller.nextSkillAction.holdSkillId = 0

	local abilityId = AbilityUtils:getNormalAttackAbilityId()

	if ToBool(abilityId) then
		pg.game.controller.longPressMap[abilityId] = nil
	end
end

function AbilityUIUtils.cancelNormalAttackLongPressCallback(uiComp)
	if uiComp.normalAttackLongPressTimer then
		uiComp:killTimer(uiComp.normalAttackLongPressTimer)
	end

	uiComp.normalAttackLongPressTimer = nil
end

function AbilityUIUtils.onNormalAttackLongPress()
	if not pg.game.input.lockCursor and not pg.game.input:isUsingGamepad() and not pg.global.ui:runPlatformByMobile() then
		return
	end

	if next(pg.game.controller.autoCastController.autoCastInfo) then
		return
	end

	local abilityId = AbilityUtils:getNormalAttackAbilityId()

	if ToBool(abilityId) then
		pg.game.controller.nextSkillAction.holdSkillId = abilityId
	end
end

function AbilityUIUtils.useGoSkill()
	local player = pg.me

	if not player then
		return
	end

	local avatarData = AvatarData[player.templateId]

	if avatarData then
		local skillId = avatarData.GoAbilityId

		pg.game.controller:useSkill(skillId)
	end
end

function AbilityUIUtils.getAbilityMobileCastType(abilityId)
	local mobileCastType = 0

	if ToBool(abilityId) then
		local abilityParamData = pg.global.abilityMgr:getAbilityParamData(abilityId)

		mobileCastType = abilityParamData.mobileCastType

		if not mobileCastType then
			if AbilityUtils.isChargeAbility(abilityId) then
				mobileCastType = AbilityConst.MobileCastType.Charge
			else
				mobileCastType = AbilityConst.MobileCastType.Default
			end
		end
	end

	return mobileCastType
end

function AbilityUIUtils.setSkillBtnInfo(btnRefInfo, skillInfo)
	AbilityUIUtils.setSkillBtnBasicInfo(btnRefInfo, skillInfo)
	AbilityUIUtils.refreshSkillState(btnRefInfo, skillInfo)
end

function AbilityUIUtils.setSkillBtnBasicInfo(btnRefInfo, skillInfo)
	local skillNameRoot = btnRefInfo.skillNameRoot

	if skillNameRoot then
		local hideSkillType = pg.game.setting:getHideSkillType() and true or false

		if not skillInfo.enableLuaStateCache or skillInfo.hideSkillType ~= hideSkillType then
			skillInfo.hideSkillType = hideSkillType
			skillNameRoot.visibility = hideSkillType and CS.XGUI.EVisibility.Hidden or CS.XGUI.EVisibility.Visible
		end
	end

	local keyBindingPro = btnRefInfo.keyBindingPro

	if skillInfo.overrideTagId then
		AbilityUIUtils.refreshSkillBtnTag(btnRefInfo, skillInfo)
	else
		AbilityUIUtils.setSkillDisplayName(btnRefInfo, skillInfo, skillInfo.name)
	end

	AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, skillInfo.skillIcon)

	if keyBindingPro and (not skillInfo.enableLuaStateCache or not skillInfo.actionPathCached or skillInfo.cachedActionPath ~= skillInfo.actionPath) then
		skillInfo.actionPathCached = true
		skillInfo.cachedActionPath = skillInfo.actionPath
		keyBindingPro.actionPath = skillInfo.actionPath
	end
end

function AbilityUIUtils.refreshSkillState(btnRefInfo, skillInfo, cooldownOnly)
	AbilityUIUtils.refreshCDState(btnRefInfo, skillInfo)
	AbilityUIUtils.refreshCostState(btnRefInfo, skillInfo)

	if not cooldownOnly then
		AbilityUIUtils.refreshResistState(btnRefInfo, skillInfo)
	end

	AbilityUIUtils.refreshChangeState(btnRefInfo, skillInfo)

	if not cooldownOnly then
		AbilityUIUtils.refreshSkillIntensityStyle(btnRefInfo, skillInfo)
	end

	AbilityUIUtils.refreshLoadCntList(btnRefInfo, skillInfo)

	if skillInfo.isExploreSkill then
		AbilityUIUtils.refreshWaterStorage(btnRefInfo, skillInfo)
	end
end

function AbilityUIUtils.getAbilityCdUiLimit(pawn)
	return UIConst.CD_LIMIT * (pawn.authoritativeBehaviorTimeScale or 1)
end

function AbilityUIUtils.playAbilityCdCountDown(countDown, pawn, duration, totalDuration, frozen, ignoreCurFrameUpdate)
	local scale = pawn.authoritativeBehaviorTimeScale or 1

	countDown:PlayWithTimeScale(duration, totalDuration, scale, ignoreCurFrameUpdate == true)

	if scale == 0 or frozen then
		countDown:Stop()
	end
end

function AbilityUIUtils.refreshCDState(btnRefInfo, skillInfo)
	local countDown = btnRefInfo.countDown

	if countDown then
		local countDownVisible = false
		local pawn = skillInfo.pawn or pg.pawn

		if skillInfo.abilityId and skillInfo.abilityId ~= AbilityConst.ABILITY_ID_EMPTY then
			local realAbilityId = pawn:getRealCastAbilityId(skillInfo.abilityId)
			local ability = pawn:getRawAbility(realAbilityId)

			if ability and ability.cdEndTime then
				local endTime = ability.cdEndTime
				local timeNow = pawn:getAbilityCdTime()
				local freezeDuration = pawn.abilityFreezeMap[realAbilityId]
				local duration = freezeDuration or endTime - timeNow
				local cd = AbilityUtils.getAbilityParamCdForUI(realAbilityId, pawn)
				local totalDuration = math.max(duration, cd)
				local loadedInfo = pawn.abilityLoadingMap[realAbilityId]

				if loadedInfo and loadedInfo.cnt and skillInfo.backListNum and loadedInfo.cnt ~= skillInfo.backListNum then
					totalDuration = skillInfo.loadingCd or 0
					duration = loadedInfo:getRemainingTime(totalDuration, pawn.authoritativeBehaviorTimeScale or 1, Time.secondCache)
					duration = math.max(0, duration)
				end

				if duration > AbilityUIUtils.getAbilityCdUiLimit(pawn) or freezeDuration then
					countDownVisible = true

					local ownerId = AbilityUIUtils.getSkillOwnerId(pawn)

					if not skillInfo.enableLuaStateCache or skillInfo.cdOwnerId ~= ownerId or skillInfo.cdAbilityId ~= realAbilityId or skillInfo.cdEndTime ~= endTime or skillInfo.cdFreezeDuration ~= freezeDuration or skillInfo.cdTotalDuration ~= totalDuration or skillInfo.cdLoadedCnt ~= (loadedInfo and loadedInfo.cnt) or skillInfo.cdLoadedLastTime ~= (loadedInfo and loadedInfo.lastTime) or skillInfo.cdLoadedPausedTimeLeft ~= (loadedInfo and loadedInfo.pausedTimeLeft) or skillInfo.cdTimeScale ~= (pawn.authoritativeBehaviorTimeScale or 1) or skillInfo.cdClockOffset ~= (pawn.buffTimeOffset or 0) then
						skillInfo.cdOwnerId = ownerId
						skillInfo.cdAbilityId = realAbilityId
						skillInfo.cdEndTime = endTime
						skillInfo.cdFreezeDuration = freezeDuration
						skillInfo.cdTotalDuration = totalDuration
						skillInfo.cdLoadedCnt = loadedInfo and loadedInfo.cnt
						skillInfo.cdLoadedLastTime = loadedInfo and loadedInfo.lastTime
						skillInfo.cdLoadedPausedTimeLeft = loadedInfo and loadedInfo.pausedTimeLeft
						skillInfo.cdTimeScale = pawn.authoritativeBehaviorTimeScale or 1
						skillInfo.cdClockOffset = pawn.buffTimeOffset or 0

						AbilityUIUtils.playAbilityCdCountDown(countDown, pawn, duration, totalDuration, freezeDuration)
					end
				end

				if not skillInfo.enableLuaStateCache or not skillInfo.countDownCallbackRegistered then
					skillInfo.countDownCallbackRegistered = true

					function countDown.luaFinished()
						skillInfo.countDownVisible = false
						skillInfo.cdEndTime = nil

						LuaUIUtils.setUIViewVisible(countDown, false)
						AbilityUIUtils.refreshCostState(btnRefInfo, skillInfo)
						btnRefInfo.button:InvokeCallback(CS.XGUI.EInvokeTime.User3)
					end
				end
			end
		end

		if not countDownVisible then
			skillInfo.cdEndTime = nil
		end

		AbilityUIUtils.setUIViewVisibleByCache(skillInfo, "countDownVisible", countDown, countDownVisible)
	end
end

function AbilityUIUtils.refreshCostState(btnRefInfo, skillInfo, isItemCountChange)
	if skillInfo.isFinalSkill then
		return AbilityUIUtils.refreshFinalSkillCostState(btnRefInfo, skillInfo)
	else
		AbilityUIUtils.refreshNormalCostState(btnRefInfo, skillInfo, isItemCountChange)
	end
end

function AbilityUIUtils.refreshFinalSkillCostState(btnRefInfo, skillInfo)
	local button = btnRefInfo.button
	local pawn = skillInfo.pawn or pg.pawn
	local skillValid, costValid, cdValid = AbilityUIUtils.isSkillVaild(skillInfo)
	local isBuffForbidAbility = pg.pawn and pg.pawn.isBuffForbidAbility
	local pageNum = isBuffForbidAbility and 0 or AbilityUIUtils.getFinalSkillBigSkillPage(skillInfo, skillValid)
	local alphaPageName = "Ready"

	button:TryChangePage("Ready", 1, skillInfo.initialReadySync == true)

	if not costValid or not cdValid then
		alphaPageName = "NotReady"
	end

	AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "BigSkill", pageNum)
	AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "Alpha", alphaPageName)

	local curSp = pawn.actorCombatAttribute:getSp()
	local energyCount = 0

	if curSp >= 300 then
		energyCount = 3
	elseif curSp >= 200 then
		energyCount = 2
	elseif curSp >= 100 then
		energyCount = 1
	end

	AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "EnergyCount", energyCount)
	AbilityUIUtils.refreshFinalSkillDisplayState(btnRefInfo, skillInfo)

	return skillValid, costValid, cdValid
end

function AbilityUIUtils.isSkillItemNumberVisible(btnRefInfo, skillInfo)
	if skillInfo.itemNumberCount == nil or skillInfo.visible == false or not AbilityUIUtils.isSkillRowCurrent(btnRefInfo, skillInfo) then
		return false
	end

	local component = btnRefInfo.loadCntOwner

	if not component then
		return true
	end

	return pg.me and not pg.me.inTeammateView and not btnRefInfo.loadCntPageOwner:checkUIClosing() and component.skillUIVisible ~= false and component.combatSkillUIVisible ~= false and (skillInfo.isExploreSkill or not component.exploreSkillOnly and component.skillListVisible ~= false)
end

function AbilityUIUtils.renderSkillItemNumber(content, skillInfo, animate)
	local refs = content:GetComponent("ObjectReference")
	local refresh = refs:GetRefValue("vXRefreshUContainer").gameObject

	refresh:SetActiveEx(false)

	if animate then
		refresh:SetActiveEx(true)
	end

	ClientTextUtils.setText(refs:GetRefValue("numUSDFText"), math.min(skillInfo.itemNumberCount, 99))
	content:TryChangePage("Item", skillInfo.itemNumberCostValid and 0 or 1)
end

function AbilityUIUtils.refreshSkillItemNumber(btnRefInfo, skillInfo, animate)
	local container = btnRefInfo.itemNumber

	if IsNil(container) then
		return
	end

	if not AbilityUIUtils.isSkillItemNumberVisible(btnRefInfo, skillInfo) then
		AbilityUIUtils.setGameObjectActiveByCache(skillInfo, "itemNumberVisible", container.gameObject, false)

		local request = btnRefInfo.itemNumberRequest

		if request then
			btnRefInfo.itemNumberRequest = nil

			if NotNil(request.container) then
				request.container:DestroyContent()
			end
		end

		return
	end

	if container:CheckURLLoaded() then
		AbilityUIUtils.renderSkillItemNumber(container.content, skillInfo, animate)
		AbilityUIUtils.setGameObjectActiveByCache(skillInfo, "itemNumberVisible", container.gameObject, true)

		return
	end

	AbilityUIUtils.setGameObjectActiveByCache(skillInfo, "itemNumberVisible", container.gameObject, false)

	local request = btnRefInfo.itemNumberRequest

	if request and request.container == container then
		return
	end

	local component = btnRefInfo.loadCntOwner
	local view = component and component.view

	request = {
		container = container
	}
	btnRefInfo.itemNumberRequest = request

	UIContainerAsyncUtils.load(container, nil, function()
		return btnRefInfo.itemNumberRequest == request
	end, function(content)
		btnRefInfo.itemNumberRequest = nil

		if btnRefInfo.itemNumber ~= container or component and component.view ~= view or not AbilityUIUtils.isSkillItemNumberVisible(btnRefInfo, skillInfo) then
			return
		end

		AbilityUIUtils.renderSkillItemNumber(content, skillInfo, false)
		AbilityUIUtils.setGameObjectActiveByCache(skillInfo, "itemNumberVisible", container.gameObject, true)
	end, function()
		btnRefInfo.itemNumberRequest = nil
	end)
end

function AbilityUIUtils.refreshNormalCostState(btnRefInfo, skillInfo, isItemCountChange)
	local button = btnRefInfo.button
	local instant = skillInfo.initialReadySync == true
	local maskMana = btnRefInfo.maskMana
	local costRoot = btnRefInfo.costRoot

	if skillInfo.ignoreValidation then
		skillInfo.itemNumberCount = nil

		AbilityUIUtils.refreshSkillItemNumber(btnRefInfo, skillInfo)
		button:TryChangePage("Ready", 1, instant)

		if NotNil(costRoot) then
			AbilityUIUtils.setUIViewVisibleByCache(skillInfo, "costVisible", costRoot, false)
		end

		return
	end

	local curAbilityData = skillInfo
	local pawn = skillInfo.pawn or pg.pawn
	local isRePressSkillSlotActive = AbilityUIUtils.isRePressSkillSlotActive(pawn, skillInfo.abilityId)
	local abilityMap = pawn.abilityMap or {}
	local abilityInfo = abilityMap[skillInfo.abilityId]
	local switchInfo = pawn.abilitySwitchInfo[skillInfo.abilityId]
	local curAbilityId = switchInfo and switchInfo[1] or skillInfo.abilityId

	if switchInfo then
		local toAbilityId = switchInfo[1]
		local isChange = switchInfo[2]

		if isChange and toAbilityId then
			curAbilityData = LuaUIUtils.getSkillInfByAbilityId(toAbilityId)
			abilityInfo = abilityMap[toAbilityId]
		end
	end

	local enough = true
	local abilityCost = curAbilityData.cost
	local abilityParamData = curAbilityData.abilityParamData or {}

	if abilityInfo then
		local curAbilityCost = abilityInfo:getCurEpCostForUI(pawn)

		if curAbilityCost then
			local curEnergy = ClientUtils.getSkillEnergyByType(curAbilityData)

			enough = curAbilityCost <= curEnergy
			abilityCost = curAbilityCost
		end

		local rogueEpCost = AbilityUtils.getRogueEpCost(abilityParamData, pg.me)

		if rogueEpCost and rogueEpCost > AbilityUtils.getRogueEp(pg.me) then
			enough = false
		end
	end

	if isRePressSkillSlotActive then
		enough = true
	end

	local itemCostValid = true
	local itemCount

	if abilityParamData.costItemId then
		itemCount = ItemUtils.getItemCountById(pg.me, abilityParamData.costItemId, true)
		itemCostValid = itemCount >= abilityParamData.costItemCnt
	end

	if isRePressSkillSlotActive then
		itemCostValid = true
	end

	skillInfo.itemNumberCount, skillInfo.itemNumberCostValid = itemCount, itemCostValid

	AbilityUIUtils.refreshSkillItemNumber(btnRefInfo, skillInfo, isItemCountChange)

	if NotNil(costRoot) then
		local hideCostForRePress = isRePressSkillSlotActive

		if switchInfo and switchInfo.rePressDisplayEndTime then
			local remaining = switchInfo.rePressDisplayEndTime - pawn:getBuffTime()

			hideCostForRePress = remaining > AbilityUIUtils.getAbilityCdUiLimit(pawn)
		end

		local costVisible = not hideCostForRePress and curAbilityData.showCost and abilityCost and abilityCost > 0 or false

		if costVisible then
			local costNum = btnRefInfo.costNum
			local costText = UIStringPool.getTwoDigitText(abilityCost)

			if not skillInfo.enableLuaStateCache or skillInfo.costText ~= costText then
				skillInfo.costText = costText

				ClientTextUtils.setText(costNum, costText)
			end
		end

		AbilityUIUtils.setUIViewVisibleByCache(skillInfo, "costVisible", costRoot, costVisible)
	end

	local cdValid = true

	if abilityInfo and abilityInfo.cdEndTime then
		local endTime = abilityInfo.cdEndTime
		local timeNow = pawn:getAbilityCdTime()
		local duration = endTime - timeNow

		cdValid = (duration <= 0 or duration < AbilityUIUtils.getAbilityCdUiLimit(pawn)) and not pawn.abilityFreezeMap[abilityInfo.abilityId]
	end

	if isRePressSkillSlotActive then
		cdValid = true
	end

	local stateValid = true

	if not skillInfo.isNormalAttack then
		stateValid = not pawn.isBuffForbidAbility
	end

	local checkSummonRole = not skillInfo.isSupportPetButton or pawn == pg.pawn

	if stateValid and not isRePressSkillSlotActive and not Utils.isSupportPet(pawn, checkSummonRole) then
		stateValid = pawn:checkCharacterStateCastAbilityValid(curAbilityId)
	end

	if pawn:SPECIAL_ATTACK_ST() then
		stateValid = false
	end

	if isRePressSkillSlotActive then
		stateValid = true
	end

	if maskMana then
		local showMask = not enough or not stateValid

		AbilityUIUtils.setUIViewVisibleByCache(skillInfo, "maskManaVisible", maskMana, showMask)
	end

	local forceGrayState = not isRePressSkillSlotActive and pawn.space and Utils.isSpaceRogueDungeon(pawn.space.spaceType) and not pawn:isInCombat() and not AbilityUtils.isNormalAttack(skillInfo.abilityId)

	if forceGrayState then
		button:TryChangePage("Ready", 0, instant)
	elseif isRePressSkillSlotActive then
		button:TryChangePage("Ready", 1, instant)
	elseif not itemCostValid or not stateValid then
		button:TryChangePage("Ready", 2, instant)
	elseif enough and cdValid then
		if skillInfo.backListNum then
			AbilityUIUtils.refreshBackListState(pawn, button, skillInfo)
		else
			button:TryChangePage("Ready", 1, instant)
		end
	elseif skillInfo.backListNum then
		AbilityUIUtils.refreshBackListState(pawn, button, skillInfo)
	else
		button:TryChangePage("Ready", 0, instant)
	end
end

function AbilityUIUtils.isRePressSkillSlotActive(pawn, abilityId)
	local rePressSkillSlotInfo = pawn and pawn.rePressSkillSlotInfo and pawn.rePressSkillSlotInfo[abilityId]

	return rePressSkillSlotInfo ~= nil and rePressSkillSlotInfo.endTime ~= nil and pawn:getGameTime() < rePressSkillSlotInfo.endTime
end

function AbilityUIUtils.getResistInfo()
	return LuaUIUtils.isResistInfoVisible()
end

function AbilityUIUtils.refreshResistState(buttonOrRefInfo, skillInfo)
	local btnRefInfo = buttonOrRefInfo.button and buttonOrRefInfo or nil
	local button = btnRefInfo and btnRefInfo.button or buttonOrRefInfo
	local visible = skillInfo.resistVisible
	local targetEntity = skillInfo.resistTargetEntity

	if visible == nil then
		visible, targetEntity = AbilityUIUtils.getResistInfo()

		if skillInfo.enableLuaStateCache then
			skillInfo.resistVisible = visible
			skillInfo.resistTargetEntity = targetEntity
		end
	end

	local resistPage = 1

	if not visible then
		-- block empty
	elseif skillInfo.abilityId ~= AbilityConst.ABILITY_ID_EMPTY then
		local abilityParamData = pg.global.abilityMgr:getAbilityParamData(skillInfo.abilityId)

		if not abilityParamData or abilityParamData.skillType ~= Const.SkillType.Explore then
			local skillElementType = skillInfo.elementType
			local damageShowEnum = Utils.getElementAgainstShowEnum(skillElementType, targetEntity.elementTypes)

			if damageShowEnum == Const.DAMAGE_SHOW_ENUM_EXCELLENT then
				resistPage = 2
			elseif damageShowEnum == Const.DAMAGE_SHOW_ENUM_WEAK or damageShowEnum == Const.DAMAGE_SHOW_ENUM_USELESS then
				resistPage = 0
			end
		end
	end

	if not skillInfo.enableLuaStateCache or skillInfo.resistPage ~= resistPage then
		button:TryChangePage("Resist", resistPage)

		skillInfo.resistPage = resistPage
	end
end

function AbilityUIUtils.isSwitchSkillFreezing(pawn, abilityId)
	local freezeTimeMap = pawn and pawn.switchSkillFreezeTimeMap
	local freezeTime = freezeTimeMap and freezeTimeMap[abilityId]

	if ToBool(freezeTime) then
		return freezeTime
	end

	return nil
end

function AbilityUIUtils.inSwitchSkillWindow(pawn, abilityId)
	local switchInfo = pawn and pawn.abilitySwitchInfo and pawn.abilitySwitchInfo[abilityId]

	if not switchInfo or not switchInfo[2] or not switchInfo[3] then
		return false
	end

	local freezeTime = switchInfo[5] and AbilityUIUtils.isSwitchSkillFreezing(pawn, abilityId)
	local nowTime = freezeTime or switchInfo[5] and pawn:getBuffTime() or pawn:getGameTime()

	return nowTime < switchInfo[3]
end

function AbilityUIUtils.isInCombo(data)
	if data == nil or data.abilityId == nil then
		return false
	end

	local pawn = data.pawn or pg.pawn

	if not pawn or not pawn.abilitySwitchInfo then
		return false
	end

	return AbilityUIUtils.inSwitchSkillWindow(pawn, data.abilityId)
end

function AbilityUIUtils.isSkillVaild(data)
	if not data or not data.abilityId then
		return false, false, false
	end

	local pawn = data.pawn or pg.pawn

	if not pawn or not pawn.abilityMap then
		return false, false, false
	end

	if AbilityUIUtils.isRePressSkillSlotActive(pawn, data.abilityId) then
		return true, true, true
	end

	local costValid = true
	local cdValid = true
	local realAbilityId = pawn:getRealCastAbilityId(data.abilityId)
	local abilityInfo = pawn:getRawAbility(realAbilityId)

	if realAbilityId and realAbilityId > 0 then
		costValid = pawn:checkAbilityCost(realAbilityId)
	else
		costValid = false
	end

	if data.rogueEpCost then
		local abilityParamData = pg.global.abilityMgr:getAbilityParamData(realAbilityId)

		if abilityParamData then
			local realRogueEpCost = AbilityUtils.getRogueEpCost(abilityParamData, pg.me)

			if realRogueEpCost and realRogueEpCost > AbilityUtils.getRogueEp(pg.me) then
				costValid = false
			end
		end
	end

	if abilityInfo and abilityInfo.cdEndTime then
		local endTime = abilityInfo.cdEndTime
		local timeNow = pawn:getAbilityCdTime()
		local duration = pawn.abilityFreezeMap[realAbilityId] or endTime - timeNow

		cdValid = duration <= 0 or duration < AbilityUIUtils.getAbilityCdUiLimit(pawn)
	end

	return costValid and cdValid, costValid, cdValid
end

function AbilityUIUtils.getFinalSkillBigSkillPage(data, skillValid)
	if skillValid == nil then
		skillValid = AbilityUIUtils.isSkillVaild(data)
	end

	local isInCombo = AbilityUIUtils.isInCombo(data)

	if isInCombo then
		return 2
	elseif skillValid then
		return 1
	else
		return 0
	end
end

function AbilityUIUtils.getSwitchSkillCountDown(btnRefInfo, skillInfo, switchSkillType)
	if btnRefInfo.switchSkillCountDown then
		return btnRefInfo.switchSkillCountDown
	end

	local container = btnRefInfo.countdownUContainer

	if not container then
		return nil
	end

	if container:CheckURLLoaded() then
		if btnRefInfo.countdownInvalidContent == container.content then
			return nil
		end

		local objectReference = container.content:GetComponent("ObjectReference")
		local countDown = objectReference and objectReference:GetRefValue("switchSkillCountDown")

		if IsNil(countDown) then
			btnRefInfo.countdownInvalidContent = container.content

			logger:error("Missing switchSkillCountDown, url, reference: ", container.defaultUrl, "switchSkillCountDown")

			return nil
		end

		btnRefInfo.countdownInvalidContent = nil
		btnRefInfo.switchSkillCountDown = countDown
		skillInfo.switchSkillType = switchSkillType

		countDown:TryChangePage("Type", switchSkillType)

		return countDown
	end

	if btnRefInfo.countdownLoading then
		return nil
	end

	local owner = btnRefInfo.countdownOwner

	btnRefInfo.countdownLoading = true

	container:LoadDefaultUrlManually(function(content)
		btnRefInfo.countdownLoading = false

		if not owner.view or not owner.ctrl.mobile3C or owner.ctrl.mobile3C.normalAttackBtnRef ~= btnRefInfo then
			return
		end

		if IsNil(content) then
			logger:error("Failed to load normal-attack countdown, component, url: ", owner.compName, container.defaultUrl)

			return
		end

		owner:refreshNormalAttackBtn()
	end)

	return nil
end

function AbilityUIUtils.playSwitchSkillCountDown(countDown, skillInfo, pawn, duration, totalTime, endTime, freezeTime, windowKind, targetId, timeScale)
	local ownerId = AbilityUIUtils.getSkillOwnerId(pawn)
	local clockOffset = timeScale and (pawn.buffTimeOffset or 0)

	if not skillInfo.enableLuaStateCache or skillInfo.switchCountdownWidget ~= countDown or skillInfo.switchCountdownOwnerId ~= ownerId or skillInfo.switchCountdownAbilityId ~= skillInfo.abilityId or skillInfo.switchCountdownEndTime ~= endTime or skillInfo.switchCountdownTotalTime ~= totalTime or skillInfo.switchCountdownFreezeTime ~= freezeTime or skillInfo.switchCountdownTimeScale ~= timeScale or skillInfo.switchCountdownClockOffset ~= clockOffset or skillInfo.switchCountdownKind ~= windowKind or skillInfo.switchCountdownTargetId ~= targetId then
		local scale = timeScale and timeScale >= 0 and timeScale or 1

		countDown:PlayWithTimeScale(duration, totalTime, scale, false)

		if freezeTime or scale == 0 then
			countDown:Stop()
		end

		skillInfo.switchCountdownWidget = countDown
		skillInfo.switchCountdownOwnerId = ownerId
		skillInfo.switchCountdownAbilityId = skillInfo.abilityId
		skillInfo.switchCountdownEndTime = endTime
		skillInfo.switchCountdownTotalTime = totalTime
		skillInfo.switchCountdownFreezeTime = freezeTime
		skillInfo.switchCountdownTimeScale = timeScale
		skillInfo.switchCountdownClockOffset = clockOffset
		skillInfo.switchCountdownKind = windowKind
		skillInfo.switchCountdownTargetId = targetId
	end
end

function AbilityUIUtils.refreshChangeState(btnRefInfo, skillInfo, skillValid)
	local button = btnRefInfo.button

	if skillInfo.isFloatingState then
		AbilityUIUtils.setSkillDisplayName(btnRefInfo, skillInfo, skillInfo.btnText)
		AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, skillInfo.btnIcon)

		return
	end

	local countDown = btnRefInfo.switchSkillCountDown
	local switchState = 0

	if skillValid == nil then
		skillValid = AbilityUIUtils.isSkillVaild(skillInfo)
	end

	local bigSkillState = skillValid and 1 or 0

	if skillInfo.abilityId then
		local pawn = skillInfo.pawn or pg.pawn
		local timeNow = pawn:getGameTime()
		local abilityTemplate = pg.global.abilityMgr:getAbilityTemplate(skillInfo.abilityId)
		local isSwitchAbility = abilityTemplate and (abilityTemplate.isSwitch or abilityTemplate.canRepress)
		local switchSkillType = isSwitchAbility and 1 or 0

		if countDown and (not skillInfo.enableLuaStateCache or skillInfo.switchSkillType ~= switchSkillType) then
			skillInfo.switchSkillType = switchSkillType

			countDown:TryChangePage("Type", switchSkillType)
		end

		local switchInfo = pawn.abilitySwitchInfo[skillInfo.abilityId]

		if switchInfo then
			local toAbilityId = switchInfo[1]
			local isChange = switchInfo[2]
			local endTime = switchInfo.rePressDisplayEndTime or switchInfo[3] or 0
			local totalTime = switchInfo[4] or 0
			local isSwitchFreezing = switchInfo[5] and AbilityUIUtils.isSwitchSkillFreezing(pawn, skillInfo.abilityId) or nil
			local useBuffClock = switchInfo[5] or switchInfo.rePressDisplayEndTime ~= nil
			local switchNow = useBuffClock and pawn:getBuffTime(timeNow) or timeNow
			local switchScale = useBuffClock and (pawn.authoritativeBehaviorTimeScale or 1) or nil
			local duration = endTime - (isSwitchFreezing or switchNow)

			if isChange then
				if toAbilityId then
					local switchedSkillInfo = LuaUIUtils.getSkillInfByAbilityId(toAbilityId)

					AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, AbilityUIUtils.getSkillSwitchIcon(pawn, toAbilityId, switchedSkillInfo.skillIcon))
					AbilityUIUtils.setSkillNameWithoutOverride(btnRefInfo, skillInfo, switchedSkillInfo.name)
				end

				if duration > UIConst.CD_LIMIT * (switchScale or 1) then
					switchState = 1
					bigSkillState = 2
					countDown = AbilityUIUtils.getSwitchSkillCountDown(btnRefInfo, skillInfo, switchSkillType)

					if countDown then
						AbilityUIUtils.playSwitchSkillCountDown(countDown, skillInfo, pawn, duration, totalTime, endTime, isSwitchFreezing, "switch", toAbilityId, switchScale)
					end
				end
			else
				AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, AbilityUIUtils.getSkillSwitchIcon(pawn, skillInfo.abilityId, skillInfo.skillIcon))
				AbilityUIUtils.setSkillNameWithoutOverride(btnRefInfo, skillInfo, skillInfo.name)
			end
		else
			AbilityUIUtils.setSkillIcon(btnRefInfo, skillInfo, AbilityUIUtils.getSkillSwitchIcon(pawn, skillInfo.abilityId, skillInfo.skillIcon))
			AbilityUIUtils.setSkillNameWithoutOverride(btnRefInfo, skillInfo, skillInfo.name)
		end

		local countDownChangeInfo = pawn.abilityCountDownInfo[skillInfo.abilityId]

		if not switchInfo and countDownChangeInfo then
			local isChange = countDownChangeInfo[1]
			local endTime = countDownChangeInfo[2]
			local duration = endTime - timeNow
			local totalTime = countDownChangeInfo[3] or 0

			if isChange and duration > UIConst.CD_LIMIT then
				switchState = 1
				bigSkillState = 2
				countDown = AbilityUIUtils.getSwitchSkillCountDown(btnRefInfo, skillInfo, switchSkillType)

				if countDown then
					AbilityUIUtils.playSwitchSkillCountDown(countDown, skillInfo, pawn, duration, totalTime, endTime, nil, "duration", nil)
				end
			end
		end
	end

	if switchState == 0 then
		skillInfo.switchCountdownEndTime = nil
	end

	AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "Change", switchState)

	local isBuffForbidAbility = pg.pawn and pg.pawn.isBuffForbidAbility

	bigSkillState = isBuffForbidAbility and 0 or bigSkillState

	AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "BigSkill", bigSkillState)

	if switchState == 1 then
		button:InvokeCallback(CS.XGUI.EInvokeTime.User3)
	end

	if skillInfo.isFinalSkill then
		AbilityUIUtils.refreshBigSkillCost(btnRefInfo, skillInfo)
	end
end

function AbilityUIUtils.getSkillSwitchIcon(ent, abilityId, icon)
	if ent.switchSkillIconData and ent.switchSkillIconData[abilityId] ~= nil then
		if ent.switchSkillIconData[abilityId] == false then
			return icon
		else
			return ent.switchSkillIconData[abilityId]
		end
	end

	return icon
end

function AbilityUIUtils.refreshBigSkillCost(btnRefInfo, data)
	if not data.bigSkillCostRefsInitialized then
		local objectReference = btnRefInfo.objRef or btnRefInfo.button:GetComponent("ObjectReference")

		if objectReference then
			data.usedTimesUWidget = objectReference:GetRefValue("usedTimesUWidget")
			data.numUSDFText = objectReference:GetRefValue("numUSDFText")
			data.bigSkillCostRefsInitialized = data.usedTimesUWidget ~= nil and data.numUSDFText ~= nil
		end
	end

	local usedTimesUWidget = data.usedTimesUWidget
	local numUSDFText = data.numUSDFText

	if usedTimesUWidget and numUSDFText then
		local pawn = data.pawn or pg.pawn
		local ability = pawn:getAbility(data.abilityId)

		if ability then
			local spCost = ability.spCost or 0
			local count = math.floor(spCost / 100)
			local usedTimesVisible = count > 1

			if not data.enableLuaStateCache or data.usedTimesVisible ~= usedTimesVisible then
				data.usedTimesVisible = usedTimesVisible

				usedTimesUWidget.gameObject:SetActiveEx(usedTimesVisible)
			end

			if not data.enableLuaStateCache or data.bigSkillCostCount ~= count then
				data.bigSkillCostCount = count

				ClientTextUtils.setText(numUSDFText, count)
			end
		elseif not data.enableLuaStateCache or data.usedTimesVisible ~= false then
			data.usedTimesVisible = false

			usedTimesUWidget.gameObject:SetActiveEx(false)
		end
	end
end

function AbilityUIUtils.refreshBackListState(pawn, button, data)
	local abilityId = data.abilityId
	local loadedInfo = pawn.abilityLoadingMap[abilityId]
	local loadedCnt = loadedInfo and loadedInfo.cnt or 0
	local hasLoadedCnt = loadedCnt > 0
	local isReady = hasLoadedCnt

	if pawn:getVirtualCastAbilityId(abilityId) == AbilityConst.BACK_SKILL_ID and not pg.me:isInCombat() then
		isReady = false
	end

	button:TryChangePage("Ready", isReady and 1 or 0, data.initialReadySync == true)
	button:TryChangePage("Charging", hasLoadedCnt and 0 or 1)
end

function AbilityUIUtils.refreshSkillIntensityStyle(btnRefInfo, skillInfo)
	local button = btnRefInfo.button
	local intensityData = skillInfo and skillInfo.intensityData
	local intensityStyle = 0
	local intensityTagId

	if intensityData and not btnRefInfo.intensityHidden and ((intensityData.endTime or 0) <= 0 or intensityData.endTime > Time.realSecondCache) and intensityData.isOpen and intensityData.intensityStyle then
		intensityStyle = intensityData.intensityStyle
		intensityTagId = intensityData.tagId

		if (skillInfo.isNormalAttack or skillInfo.isFinalSkill) and intensityStyle == AbilityConst.IntensitySkillTyle.ReduceEpCost then
			intensityStyle = 1
		end
	end

	if not skillInfo.enableLuaStateCache or skillInfo.cachedIntensityStyle ~= intensityStyle then
		button:TryChangePage("Strengthen", intensityStyle)

		skillInfo.cachedIntensityStyle = intensityStyle
	end

	if intensityStyle ~= 0 then
		local elementInfo = ElementPropData[skillInfo.elementType or 0]

		if elementInfo then
			local elementName = elementInfo.name or ""

			if not skillInfo.enableLuaStateCache or skillInfo.cachedIntensityElementName ~= elementName then
				button:TryChangePage("type", elementName)

				skillInfo.cachedIntensityElementName = elementName
			end
		end

		local vXStrengthenGlowUContainer = btnRefInfo.strengthenUContainer

		if vXStrengthenGlowUContainer and not skillInfo.strengthenContainerLoaded and not skillInfo.strengthenContainerLoading then
			if vXStrengthenGlowUContainer:CheckURLLoaded() then
				skillInfo.strengthenContainerLoaded = true
			else
				skillInfo.strengthenContainerLoading = true

				vXStrengthenGlowUContainer:LoadDefaultUrlManually(function()
					skillInfo.strengthenContainerLoading = nil
					skillInfo.strengthenContainerLoaded = true
				end)
			end
		end

		if intensityData.intensityStyle == AbilityConst.IntensitySkillTyle.Tag and (not skillInfo.enableLuaStateCache or skillInfo.cachedIntensityTagId ~= intensityTagId) then
			local tagData = SkillTagData[intensityTagId]

			if tagData then
				local transUContainer = btnRefInfo.transUContainer

				AbilityUIUtils.refreshSkillTags(transUContainer, tagData)
			end

			skillInfo.cachedIntensityTagId = intensityTagId
		end
	else
		skillInfo.cachedIntensityElementName = nil
		skillInfo.cachedIntensityTagId = nil
	end
end

function AbilityUIUtils.refreshSkillTags(transUContainer, tagData)
	local function renderTag()
		local objectReference = transUContainer.content:GetComponent("ObjectReference")
		local txtTransUBaseText = objectReference:GetRefValue("txtTransUBaseText")

		ClientTextUtils.setText(txtTransUBaseText, pg.getLocalizationText(tagData.tagName))
	end

	local transUContainerLoaded = transUContainer:CheckURLLoaded()

	if transUContainerLoaded then
		renderTag()
	else
		transUContainer:LoadDefaultUrlManually(function(uwi)
			renderTag()
		end)
	end
end

function AbilityUIUtils.refreshSkillBtnTag(btnRefInfo, skillInfo)
	local overrideTagId = skillInfo.overrideTagId

	if skillInfo.enableLuaStateCache and skillInfo.appliedOverrideTagId == overrideTagId then
		return
	end

	local tagData = overrideTagId and SkillTagData[overrideTagId]

	if tagData then
		AbilityUIUtils.setSkillDisplayName(btnRefInfo, skillInfo, tagData.tagName)

		skillInfo.appliedOverrideTagId = overrideTagId
	end
end

function AbilityUIUtils.renderLoadCntItem(button, index, data)
	button:SetSelected(data.selected)
end

function AbilityUIUtils.clearLoadCntList(btnRefInfo, skillInfo)
	UIContainerAsyncUtils.hide(btnRefInfo.pointListUContainer)

	skillInfo.loadCntLoading = nil
	skillInfo.loadCntAbilityId, skillInfo.loadCntMax, skillInfo.loadCntValue = nil
	skillInfo.loadCntContent = nil
end

function AbilityUIUtils.isSkillRowCurrent(btnRefInfo, skillInfo)
	local component = btnRefInfo.loadCntOwner

	if not component then
		return true
	end

	local owner, index, view = btnRefInfo.loadCntPageOwner, btnRefInfo.loadCntIndex, component.view

	return owner and owner._isOpen and view and owner.view == view and not view._destroyed and component.skillBtnRefList and component.skillBtnRefList[index] == btnRefInfo and component.skillListInfo and component.skillListInfo[index] == skillInfo
end

function AbilityUIUtils.refreshLoadCntList(btnRefInfo, skillInfo, loadedCount)
	local container = btnRefInfo.pointListUContainer

	if IsNil(container) or not AbilityUIUtils.isSkillRowCurrent(btnRefInfo, skillInfo) then
		return
	end

	local backListNum = skillInfo.backListNum
	local needShow = not btnRefInfo.loadCntHidden and skillInfo.visible ~= false and btnRefInfo.dataValid ~= false and backListNum and backListNum > 1 or false

	if not skillInfo.enableLuaStateCache or skillInfo.loadCntVisible ~= needShow then
		skillInfo.loadCntVisible = needShow

		container.gameObject:SetActiveEx(needShow)
	end

	if not needShow then
		AbilityUIUtils.clearLoadCntList(btnRefInfo, skillInfo)

		return
	end

	local abilityId, pawn, button = skillInfo.abilityId, skillInfo.pawn, btnRefInfo.button
	local abilityData = pg.me.abilityLoadingMap[abilityId] or pg.pawn.abilityLoadingMap[abilityId]
	local count = loadedCount ~= nil and loadedCount or abilityData and abilityData.cnt or 0
	local sameSkill = skillInfo.loadCntAbilityId == abilityId and skillInfo.loadCntMax == backListNum and skillInfo.loadCntPawn == pawn

	if not sameSkill and skillInfo.loadCntLoading then
		AbilityUIUtils.clearLoadCntList(btnRefInfo, skillInfo)
	end

	local oldCount = skillInfo.loadCntValue

	skillInfo.loadCntAbilityId, skillInfo.loadCntMax, skillInfo.loadCntValue, skillInfo.loadCntPawn = abilityId, backListNum, count, pawn

	if not container.forceSyncLoad and NotNil(container.content) and skillInfo.loadCntContent == container.content and sameSkill then
		if skillInfo.enableLuaStateCache and oldCount == count then
			return
		end

		for i = 1, backListNum do
			local found, child = container.content:TryGetChildAt(i - 1)

			if found and (not skillInfo.enableLuaStateCache or oldCount == nil or i <= oldCount ~= (i <= count)) then
				child:SetSelected(i <= count)
			end
		end

		return
	end

	if skillInfo.loadCntLoading then
		return
	end

	local component = btnRefInfo.loadCntOwner
	local view = component and component.view

	local function isCurrent()
		return NotNil(button) and btnRefInfo.button == button and btnRefInfo.dataValid ~= false and not btnRefInfo.loadCntHidden and skillInfo.abilityId == abilityId and skillInfo.pawn == pawn and skillInfo.visible ~= false and skillInfo.loadCntAbilityId == abilityId and skillInfo.loadCntMax == backListNum and AbilityUIUtils.isSkillRowCurrent(btnRefInfo, skillInfo) and (not component or component.view == view)
	end

	if not isCurrent() then
		return
	end

	skillInfo.loadCntLoading = true

	UIContainerAsyncUtils.load(container, nil, isCurrent, function(content)
		skillInfo.loadCntLoading = nil
		skillInfo.loadCntContent = content

		local items = {}

		for i = 1, backListNum do
			items[i] = {
				selected = i <= skillInfo.loadCntValue
			}
		end

		content.luaRenderItem = AbilityUIUtils.renderLoadCntItem

		content:SetList(items)
		content.gameObject:SetActiveEx(true)
	end, function()
		skillInfo.loadCntLoading = nil
	end)
end

function AbilityUIUtils.refreshWaterStorage(btnRefInfo, skillInfo)
	local waterStorageUContainer = btnRefInfo.waterStorageUContainer

	if waterStorageUContainer == nil then
		return
	end

	local pawn = skillInfo.pawn
	local realAbilityId = skillInfo.abilityId
	local switchInfo = pawn and pawn.abilitySwitchInfo and pawn.abilitySwitchInfo[skillInfo.abilityId]

	if switchInfo and switchInfo[1] then
		realAbilityId = switchInfo[1]
	end

	local ownerId = AbilityUIUtils.getSkillOwnerId(pawn)

	if not skillInfo.enableLuaStateCache or not skillInfo.waterStorageStateCached or skillInfo.waterStorageAbilityId ~= skillInfo.abilityId or skillInfo.waterStorageOwnerId ~= ownerId then
		skillInfo.waterStorageStateCached = true
		skillInfo.waterStorageAbilityId = skillInfo.abilityId
		skillInfo.waterStorageOwnerId = ownerId
		skillInfo.isWaterExploreSkill = pawn and pawn.isMainPet and AbilityUtils.isUseWaterExploreAbility(pawn, skillInfo.abilityId) or false
	end

	local needShow = skillInfo.isWaterExploreSkill and true or false

	if not skillInfo.enableLuaStateCache or skillInfo.waterStorageVisible ~= needShow then
		skillInfo.waterStorageVisible = needShow

		waterStorageUContainer.gameObject:SetActiveEx(needShow)
	end

	local iconVisible = not needShow

	if btnRefInfo.icon and (not skillInfo.enableLuaStateCache or skillInfo.waterStorageIconVisible ~= iconVisible) then
		skillInfo.waterStorageIconVisible = iconVisible

		LuaUIUtils.setUIViewVisible(btnRefInfo.icon, iconVisible)
	end

	if not needShow then
		skillInfo.waitFreshWaterIcon = nil

		return
	end

	local waterStorageUContainerLoaded = waterStorageUContainer:CheckURLLoaded()

	if waterStorageUContainerLoaded then
		local entity = pawn
		local waterConfigData = entity:getWaterConfigData()
		local costVal = AbilityUtils.getAbilityParamWaterCost(entity, realAbilityId)

		if NotNil(btnRefInfo.costRoot) then
			AbilityUIUtils.setUIViewVisibleByCache(skillInfo, "costVisible", btnRefInfo.costRoot, costVal > 0)
		end

		local curWaterVal = entity:getCurWaterVal()

		if not skillInfo.enableLuaStateCache or skillInfo.waterCostVal ~= costVal then
			skillInfo.waterCostVal = costVal

			ClientTextUtils.setText(btnRefInfo.waterNum, costVal)
			LuaUIUtils.setUIVisible(btnRefInfo.costUWidget, costVal ~= 0)
		end

		if not skillInfo.enableLuaStateCache or skillInfo.waterValue ~= curWaterVal or skillInfo.waterValueCost ~= costVal then
			skillInfo.waterValue = curWaterVal

			if costVal == 0 then
				btnRefInfo.waterSlider.value = 1
			else
				btnRefInfo.waterSlider.value = curWaterVal / costVal
			end

			skillInfo.waterValueCost = costVal
		end

		if skillInfo.waitFreshWaterIcon then
			btnRefInfo.waterIconBgUImage.url = skillInfo.waitFreshWaterIcon
			btnRefInfo.waterFillUImage.url = skillInfo.waitFreshWaterIcon
			skillInfo.waitFreshWaterIcon = nil
		end
	elseif not skillInfo.waterStorageLoading then
		skillInfo.waterStorageLoading = true

		waterStorageUContainer:LoadDefaultUrlManually(function()
			skillInfo.waterStorageLoading = nil

			local objectReference = waterStorageUContainer.content:GetComponent("ObjectReference")

			btnRefInfo.waterNum = objectReference:GetRefValue("numUSDFText")
			btnRefInfo.waterSlider = objectReference:GetRefValue("sliderUSlider")
			btnRefInfo.costUWidget = objectReference:GetRefValue("costUWidget")
			btnRefInfo.waterIconBgUImage = objectReference:GetRefValue("iconBgUImage")
			btnRefInfo.waterFillUImage = objectReference:GetRefValue("fillUImage")

			AbilityUIUtils.refreshWaterStorage(btnRefInfo, skillInfo)
		end)
	end
end

function AbilityUIUtils.refreshAbilityGrayState(btnRefInfo, skillInfo)
	local player = pg.pawn

	if player.space and Utils.isSpaceRogueDungeon(player.space.spaceType) and not player:isInCombat() and not AbilityUtils.isNormalAttack(skillInfo.abilityId) then
		local button = btnRefInfo.button

		button:TryChangePage("Ready", 0)
		AbilityUIUtils.tryChangeButtonPage(btnRefInfo, skillInfo, "BigSkill", 0)

		if skillInfo.isFinalSkill then
			AbilityUIUtils.refreshFinalSkillDisplayState(btnRefInfo, skillInfo)
		end
	else
		AbilityUIUtils.refreshCostState(btnRefInfo, skillInfo)
	end
end

function AbilityUIUtils.setFinalSkillBtnInfo(btnRefInfo, skillInfo, skipCD)
	local keyBindingPro = btnRefInfo.keyBindingPro
	local keyBoardContent = keyBindingPro.keyBoardContent

	if keyBoardContent then
		local isMobileInteract = pg.global.ui.uiMgr:CheckIsMobileInteract()
		local keyBoardVisible = not isMobileInteract and skillInfo.abilityId ~= AbilityConst.ABILITY_ID_EMPTY

		if not skillInfo.enableLuaStateCache or skillInfo.keyBoardVisible ~= keyBoardVisible then
			skillInfo.keyBoardVisible = keyBoardVisible

			keyBoardContent.gameObject:SetActiveEx(keyBoardVisible)
		end
	end

	AbilityUIUtils.setSkillBtnBasicInfo(btnRefInfo, skillInfo)

	return AbilityUIUtils.refreshFinalSkillState(btnRefInfo, skillInfo, skipCD)
end

function AbilityUIUtils.refreshFinalSkillState(btnRefInfo, skillInfo, skipCD, dynamicOnly)
	if not skipCD then
		AbilityUIUtils.refreshCDState(btnRefInfo, skillInfo)
	end

	local skillValid, costValid, cdValid = AbilityUIUtils.refreshCostState(btnRefInfo, skillInfo)

	if not dynamicOnly then
		AbilityUIUtils.refreshResistState(btnRefInfo, skillInfo)
	end

	AbilityUIUtils.refreshChangeState(btnRefInfo, skillInfo, skillValid)

	if not dynamicOnly then
		AbilityUIUtils.refreshSkillIntensityStyle(btnRefInfo, skillInfo)

		local elementInfo = ElementPropData[skillInfo.elementType or 0]
		local button = btnRefInfo.button
		local elementName = elementInfo and elementInfo.name or "null"

		button:TryChangePage("type", elementName)
	end

	AbilityUIUtils.refreshFinalSkillBtnBar(btnRefInfo, skillInfo)

	return skillValid, costValid, cdValid
end

function AbilityUIUtils.refreshFinalSkillBtnBar(btnRefInfo, skillInfo)
	local curSp = pg.pawn.actorCombatAttribute:getSp()
	local canShowGlowTip = skillInfo.abilityId and skillInfo.abilityId ~= AbilityConst.ABILITY_ID_EMPTY
	local hasUltimatePet = false

	if canShowGlowTip then
		local ability = pg.pawn:getAbility(skillInfo.abilityId)

		if ability then
			canShowGlowTip = curSp >= (ability.spCost or 0)
		end
	end

	for i = 1, 3 do
		AbilityUIUtils.refreshFinalSkillBtnBarInternal(btnRefInfo, skillInfo, i, curSp, canShowGlowTip, hasUltimatePet)
	end
end

function AbilityUIUtils.refreshFinalSkillBarPage(barRefInfo, bigSkillLitePage, enableLuaStateCache)
	barRefInfo.desiredBigSkillLitePage = bigSkillLitePage

	if enableLuaStateCache and barRefInfo.bigSkillLitePage == bigSkillLitePage then
		return
	end

	local container = barRefInfo.fullEffectUContainer
	local needsLoading = bigSkillLitePage ~= 0 and not container:CheckURLLoaded()
	local appliedPage = needsLoading and 0 or bigSkillLitePage

	if not enableLuaStateCache or barRefInfo.bigSkillLitePage ~= appliedPage then
		barRefInfo.bigSkillLitePage = appliedPage

		barRefInfo.energyRateBarUComponent:TryChangePage("BigSkillLite", appliedPage)
	end

	if not needsLoading or barRefInfo.fullEffectLoading then
		return
	end

	barRefInfo.fullEffectLoading = true

	container:LoadDefaultUrlManually(function(content)
		barRefInfo.fullEffectLoading = nil

		if IsNil(content) or IsNil(barRefInfo.energyRateBarUComponent) then
			return
		end

		AbilityUIUtils.refreshFinalSkillBarPage(barRefInfo, barRefInfo.desiredBigSkillLitePage, enableLuaStateCache)
	end)
end

function AbilityUIUtils.refreshFinalSkillBtnBarInternal(btnRefInfo, skillInfo, index, curSp, canShowGlowTip, hasUltimatePet)
	local barSpStart = (index - 1) * 100
	local finalSkillBarRefs = skillInfo.finalSkillBarRefs

	if not finalSkillBarRefs then
		finalSkillBarRefs = {}
		skillInfo.finalSkillBarRefs = finalSkillBarRefs
	end

	local barRefInfo = finalSkillBarRefs[index]

	if not barRefInfo then
		local energyRateBarObjRef = btnRefInfo.objRef:GetRefValue(UIStringPool.getHudFinalSkillBarName(index))

		if not energyRateBarObjRef then
			return
		end

		barRefInfo = {
			slider = energyRateBarObjRef:GetRefValue("sliderUSlider"),
			energyRateBarUComponent = energyRateBarObjRef:GetRefValue("energyRateBarUComponent"),
			handleUImage = energyRateBarObjRef:GetRefValue("handleUImage"),
			fullEffectUContainer = energyRateBarObjRef:GetRefValue("fullEffectUContainer")
		}
		finalSkillBarRefs[index] = barRefInfo
	end

	local energyRateBarObjRef = barRefInfo

	if energyRateBarObjRef then
		local sliderValue = 0

		if barSpStart < curSp then
			sliderValue = (curSp - barSpStart) / 100

			if sliderValue > 1 then
				sliderValue = 1
			end
		end

		local slider = barRefInfo.slider
		local handleUImage = barRefInfo.handleUImage

		if not barRefInfo.sliderInitialized then
			barRefInfo.sliderInitialized = true
			slider.maxValue = 1
		end

		if not skillInfo.enableLuaStateCache or barRefInfo.sliderValue ~= sliderValue then
			barRefInfo.sliderValue = sliderValue
			slider.value = sliderValue
		end

		local sliderHandleVisible = sliderValue >= 0.1 and sliderValue < 1

		if not skillInfo.enableLuaStateCache or barRefInfo.sliderHandleVisible ~= sliderHandleVisible then
			barRefInfo.sliderHandleVisible = sliderHandleVisible

			LuaUIUtils.setUIViewVisible(handleUImage, sliderHandleVisible)
		end

		local bigSkillLitePage

		bigSkillLitePage = sliderValue >= 1 and canShowGlowTip and 2 or sliderValue >= 1 and hasUltimatePet and 3 or 0

		AbilityUIUtils.refreshFinalSkillBarPage(barRefInfo, bigSkillLitePage, skillInfo.enableLuaStateCache)
	end
end

function AbilityUIUtils.refreshFinalSkillDisplayState(btnRefInfo, skillInfo)
	local isEmpty, isDisable = AbilityUIUtils.checkFinalSkillEmptyState(skillInfo)

	btnRefInfo.button:TryChangePage("EmptyState", isEmpty and 1 or 0)

	if isDisable then
		btnRefInfo.button:TryChangePage("Ready", 2)
	end
end

function AbilityUIUtils.checkFinalSkillEmptyState(data)
	if not data then
		return true
	end

	if data.abilityId == AbilityConst.ABILITY_ID_EMPTY then
		return true
	end

	if not pg.pawn then
		return true
	end

	local pawnState = pg.pawn.characterState
	local isFlying = pawnState and CharacterStateConst.isChildOfState(pawnState, CharacterStateConst.FLYING)

	if isFlying then
		if pg.me:isControllingExplorePet() then
			return true
		end

		if not ToBool(data.abilityId) or pg.pawn.checkCharacterStateCastAbilityValid and not pg.pawn:checkCharacterStateCastAbilityValid(data.abilityId) then
			return false, true
		end
	end

	local isGliding = pawnState and CharacterStateConst.isChildOfState(pawnState, CharacterStateConst.GLIDING)

	if isGliding or pg.pawn.isBuffForbidAbility then
		return false, true
	end

	return false
end

function AbilityUIUtils.registSkillBtnEventNormal(button, skillInfo)
	button.enabledLongPress = true

	function button.luaBeginLongPress()
		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility then
			return
		end

		local _, reason, precheckFailed = ClientAbilityUtils.showAbilityIndicator(skillInfo.abilityId, true)

		if precheckFailed then
			skillInfo.skillFailIndicatorPrecheck = true

			AbilityUIUtils.handleSkillFailResult(button, skillInfo, skillInfo.abilityId, false, reason)

			return
		end
	end

	function button.luaPress()
		AbilityUIUtils.clearSkillFailFeedback(skillInfo)

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
			AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY)

			return
		end

		local abilityId = skillInfo.abilityId

		pg.game.controller.longPressMap[abilityId] = Time.secondCache

		if skillInfo.abilityType then
			local endSwitch = pg.pawn:tryStopSwitchAbility(abilityId)

			if endSwitch then
				return
			end
		end

		if Utils.isSupportPet(pg.pawn, true) then
			AbilityUIUtils.requestExitSupportPetControlAndCast(abilityId)

			return
		end

		pg.game.controller.curCastAbilityPawnActorId = pg.pawn.actorId

		if ClientAbilityUtils.needShowAbilityIndicator(abilityId) then
			return
		end

		local result, reason = pg.game.controller:useSkill(abilityId, skillInfo.abilityType, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, result, reason)
	end

	function button.luaRelease()
		local abilityId = skillInfo.abilityId
		local indicatorPrecheckFailed = skillInfo.skillFailIndicatorPrecheck == true

		if pg.game.controller.curCastAbilityPawnActorId == pg.pawn.actorId then
			local result, reason = ClientAbilityUtils.hideAbilityIndicator(not indicatorPrecheckFailed, abilityId, nil, true)

			if not indicatorPrecheckFailed then
				AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, result, reason)
			end
		end

		skillInfo.skillFailIndicatorPrecheck = nil

		if skillInfo.abilityType then
			pg.pawn:stopChargeByAbilityId(abilityId)
		end

		pg.game.controller.longPressMap[abilityId] = nil
	end
end

function AbilityUIUtils.registUltimateBtnEventNormal(button, skillInfo)
	button.enabledLongPress = true

	function button.luaBeginLongPress()
		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility then
			return
		end

		local _, reason, precheckFailed = ClientAbilityUtils.showAbilityIndicator(skillInfo.abilityId, true)

		if precheckFailed then
			skillInfo.skillFailIndicatorPrecheck = true

			AbilityUIUtils.handleSkillFailResult(button, skillInfo, skillInfo.abilityId, false, reason)

			return
		end
	end

	function button.luaPress()
		AbilityUIUtils.clearSkillFailFeedback(skillInfo)

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
			AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY)

			return
		end

		local abilityId = skillInfo.abilityId

		if skillInfo.isUsePetSkillMode then
			abilityId = skillInfo.playerAbilityId
		end

		pg.game.controller.longPressMap[abilityId] = Time.secondCache

		if skillInfo.abilityType then
			local endSwitch = pg.pawn:tryStopSwitchAbility(abilityId)

			if endSwitch then
				return
			end
		end

		if Utils.isSupportPet(pg.pawn, true) then
			AbilityUIUtils.requestExitSupportPetControlAndCast(abilityId)

			return
		end

		if pg.me.tempForbidUltimate then
			return
		end

		pg.game.controller.curCastAbilityPawnActorId = pg.pawn.actorId

		if ClientAbilityUtils.needShowAbilityIndicator(abilityId) then
			return
		end

		local isBigSkill = false

		if ToBool(skillInfo.abilityId) then
			local abilityParamData = pg.global.abilityMgr:getAbilityParamData(skillInfo.abilityId)

			isBigSkill = abilityParamData.skillType == Const.SkillType.Ultimate
		end

		local isVaild = AbilityUIUtils.isSkillVaild(skillInfo)
		local inCombo = AbilityUIUtils.isInCombo(skillInfo)

		if isVaild and isBigSkill and inCombo then
			button:TryChangePage("Ready", 0)
			button:TryChangePage("Ready", 1)
		end

		local result, reason = pg.game.controller:useSkill(abilityId, skillInfo.abilityType, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, result, reason)
	end

	function button.luaRelease()
		local abilityId = skillInfo.abilityId
		local indicatorPrecheckFailed = skillInfo.skillFailIndicatorPrecheck == true

		if pg.game.controller.curCastAbilityPawnActorId == pg.pawn.actorId then
			local result, reason = ClientAbilityUtils.hideAbilityIndicator(not indicatorPrecheckFailed, abilityId, nil, true)

			if not indicatorPrecheckFailed then
				AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, result, reason)
			end
		end

		skillInfo.skillFailIndicatorPrecheck = nil

		if skillInfo.abilityType then
			pg.pawn:stopChargeByAbilityId(abilityId)
		end

		pg.game.controller.longPressMap[abilityId] = nil
	end
end

function AbilityUIUtils.fillNormalAttackSkillInfo(skillInfo)
	local isControllongPet = Utils.isPet(pg.pawn)
	local ent = isControllongPet and pg.pawn or pg.me
	local abilityId = AbilityUtils:getNormalAttackAbilityId()

	AbilityUIUtils.fillSkillInfoByAbilityId(skillInfo, abilityId, ent)

	skillInfo.pawn = ent
	skillInfo.isNormalAttack = true
	skillInfo.intensityData = nil
	skillInfo.skillIcon = AddressDataConst.MOBILE_NORMAL_ATTACK
end

function AbilityUIUtils.registSkillBtnEventMobileLegacy(button, skillInfo)
	local skillJoyStick = skillInfo.skillJoyStick
	local parentComponent = skillInfo.parentComponent
	local skillQteHandled = false

	function button.luaPress()
		skillQteHandled = false

		if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
			skillQteHandled = true

			return
		end

		local realAbilityId = skillInfo.abilityId
		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(realAbilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
			AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY, true)

			return
		end

		if skillInfo.isUsePetSkillMode then
			realAbilityId = skillInfo.playerAbilityId
		end

		if skillInfo.abilityType then
			local endSwitch = pg.pawn:tryStopSwitchAbility(realAbilityId)

			if endSwitch then
				return
			end
		end

		if Utils.isSupportPet(pg.pawn, true) then
			AbilityUIUtils.requestExitSupportPetControlAndCast(skillInfo.abilityId)

			return
		end

		pg.game.controller.longPressMap[skillInfo.abilityId] = Time.secondCache

		local result, reason = pg.game.controller:useSkill(realAbilityId, skillInfo.abilityType, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, realAbilityId, result, reason, true)

		if needSkillJoyStick then
			if result and skillInfo.useJoyStick and mobileCastType == AbilityConst.MobileCastType.Aim then
				if NotNil(skillJoyStick) then
					skillJoyStick.gameObject:SetActiveEx(true)
				end

				if parentComponent then
					parentComponent:TryChangePage("expand", 1)
				end

				skillJoyStick.defaultOpacity = 1
			end
		elseif not skillInfo.isUsePetSkillMode and skillInfo.abilityType then
			pg.pawn:stopChargeByAbilityId(realAbilityId)
		end
	end

	function button.luaRelease()
		if skillQteHandled then
			skillQteHandled = false

			return
		end

		local abilityId = skillInfo.abilityId

		if pg.game.controller.longPressMap[abilityId] then
			pg.game.controller.longPressMap[abilityId] = nil
		end

		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if needSkillJoyStick then
			if mobileCastType == AbilityConst.MobileCastType.Aim and skillInfo.useJoyStick and skillJoyStick.isDragging then
				return
			end

			if skillInfo.useJoyStick and parentComponent then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					pg.game.input:setViewAxisByDelta(0, 0)
					parentComponent:TryChangePage("expand", 0)

					skillJoyStick.defaultOpacity = 0

					if NotNil(skillJoyStick) then
						skillJoyStick.gameObject:SetActiveEx(false)
					end
				end
			end

			if skillInfo.isUsePetSkillMode then
				return
			end

			if skillInfo.abilityType then
				pg.pawn:stopChargeByAbilityId(abilityId)
			end
		end
	end

	if skillInfo.useJoyStick then
		function skillJoyStick.luaDragUpdate(x, y)
			local abilityId = skillInfo.abilityId
			local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)

			if mobileCastType == AbilityConst.MobileCastType.Aim then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					pg.game.input:setViewAxisByFrameDeltaPixel(x, y)
				end
			end
		end

		function skillJoyStick.luaJoyStickEndDrag()
			local abilityId = skillInfo.abilityId
			local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)

			if mobileCastType == AbilityConst.MobileCastType.Aim then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					parentComponent:TryChangePage("expand", 0)

					skillJoyStick.defaultOpacity = 0

					if NotNil(skillJoyStick) then
						skillJoyStick.gameObject:SetActiveEx(false)
					end

					pg.game.input:setViewAxisByDelta(0, 0)

					if skillInfo.isUsePetSkillMode then
						return
					end

					if skillInfo.abilityType then
						pg.pawn:stopChargeByAbilityId(abilityId)
					end
				end
			end
		end
	end
end

function AbilityUIUtils.prepareMobileSkillIndicatorJoyStick(skillInfo)
	local skillJoyStick = skillInfo.skillJoyStick

	if NotNil(skillJoyStick) then
		skillJoyStick.longPressDragEnabled = true
		skillJoyStick.defaultOpacity = 0

		skillJoyStick.gameObject:SetActiveEx(true)
	end

	if skillInfo.parentComponent then
		skillInfo.parentComponent:TryChangePage("expand", 1)
	end
end

function AbilityUIUtils.setMobileSkillIndicatorState(skillInfo, mobileSkillComponent, active)
	AbilityUIUtils.setMobileSkillIndicatorGesturePreCancel(skillInfo, false)

	if active then
		mobileSkillComponent.activeMobileIndicatorSkillInfo = skillInfo
	elseif mobileSkillComponent.activeMobileIndicatorSkillInfo == skillInfo then
		mobileSkillComponent.activeMobileIndicatorSkillInfo = nil
	end

	LuaUIUtils.setUIVisible(mobileSkillComponent.btnCancelUButton, mobileSkillComponent.activeMobileIndicatorSkillInfo ~= nil)
end

function AbilityUIUtils.showMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, button)
	if not skillInfo.mobileIndicatorGestureAbilityId or skillInfo.mobileIndicatorShown then
		return
	end

	skillInfo.mobileIndicatorShown = true

	if NotNil(skillInfo.skillJoyStick) then
		skillInfo.skillJoyStick.defaultOpacity = 1
	end

	AbilityUIUtils.setMobileSkillIndicatorState(skillInfo, mobileSkillComponent, true)

	local abilityId = skillInfo.mobileIndicatorGestureAbilityId
	local _, reason, precheckFailed = ClientAbilityUtils.showAbilityIndicator(abilityId, true)

	if precheckFailed then
		skillInfo.skillFailIndicatorPrecheck = true

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, false, reason, true)
	end
end

function AbilityUIUtils.finishMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, needCastAbility, button)
	if skillInfo.mobileIndicatorFinishing or not skillInfo.mobileIndicatorGestureAbilityId then
		return false
	end

	skillInfo.mobileIndicatorFinishing = true

	local abilityId = skillInfo.mobileIndicatorGestureAbilityId
	local skillAbilityId = skillInfo.mobileIndicatorGestureSkillAbilityId

	skillInfo.mobileIndicatorGestureAbilityId = nil
	skillInfo.mobileIndicatorGestureSkillAbilityId = nil

	local pawn = pg.getEntityByActorId(skillInfo.mobileIndicatorGesturePawnActorId)
	local isSamePawn = pawn and pg.pawn and pawn.actorId == pg.pawn.actorId

	if pawn then
		local shouldCast = isSamePawn and needCastAbility == true and not skillInfo.skillFailIndicatorPrecheck
		local result, reason = ClientAbilityUtils.hideAbilityIndicator(shouldCast, abilityId, pawn, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, abilityId, result, reason, true)

		if skillInfo.abilityType then
			pawn:stopChargeByAbilityId(skillAbilityId)
		end
	end

	if skillAbilityId and pg.game.controller.longPressMap[skillAbilityId] then
		pg.game.controller.longPressMap[skillAbilityId] = nil
	end

	if pawn and pawn.setAbilityIndicatorMobileAxis then
		pawn:setAbilityIndicatorMobileAxis()
	end

	pg.game.input:setViewAxisByDelta(0, 0)

	skillInfo.mobileIndicatorGesturePawnActorId = nil
	skillInfo.mobileIndicatorShown = false

	AbilityUIUtils.setMobileSkillIndicatorState(skillInfo, mobileSkillComponent, false)

	if skillInfo.parentComponent then
		skillInfo.parentComponent:TryChangePage("expand", 0)
	end

	if NotNil(skillInfo.skillJoyStick) then
		skillInfo.skillJoyStick.defaultOpacity = 0

		skillInfo.skillJoyStick.gameObject:SetActiveEx(false)
	end

	skillInfo.mobileIndicatorFinishing = false

	if isSamePawn and needCastAbility == true then
		AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
	end

	AbilityUIUtils.clearSkillFailFeedback(skillInfo)

	return true
end

function AbilityUIUtils.setMobileSkillIndicatorGesturePreCancel(skillInfo, preCancel, r, g, b, a)
	preCancel = preCancel == true
	skillInfo.mobileIndicatorPreCancel = preCancel

	if NotNil(skillInfo.skillJoyStick) then
		skillInfo.skillJoyStick:TryChangePage("CancelMode", preCancel and 1 or 0)
	end

	local pawn = pg.pawn

	if pawn and pawn.actorId == skillInfo.mobileIndicatorGesturePawnActorId and pawn.setAbilityIndicatorPreCancel then
		pawn:setAbilityIndicatorPreCancel(preCancel, r, g, b, a)
	end
end

function AbilityUIUtils.onMobileSkillIndicatorPress(skillInfo, legacyPress, button)
	skillInfo.mobileIndicatorFinishing = false
	skillInfo.mobileIndicatorQteHandled = false
	skillInfo.mobileIndicatorGestureStarted = false

	local realAbilityId = skillInfo.abilityId

	if skillInfo.isUsePetSkillMode then
		realAbilityId = skillInfo.playerAbilityId
	end

	if not ToBool(realAbilityId) or not ClientAbilityUtils.needShowAbilityIndicator(realAbilityId) or AbilityUIUtils.isRePressSkillSlotActive(pg.pawn, realAbilityId) then
		legacyPress()

		return
	end

	if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
		skillInfo.mobileIndicatorQteHandled = true

		return
	end

	if pg.me and pg.me.invasionInputDisabled then
		return
	end

	if not pg.pawn or pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
		AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY, true)

		return
	end

	if skillInfo.isFinalSkill and pg.me.tempForbidUltimate then
		return
	end

	if skillInfo.abilityType then
		local endSwitch = pg.pawn:tryStopSwitchAbility(realAbilityId)

		if endSwitch then
			return
		end
	end

	if Utils.isSupportPet(pg.pawn, true) then
		AbilityUIUtils.requestExitSupportPetControlAndCast(skillInfo.abilityId)

		return
	end

	local castAbilityId = pg.pawn:getRealCastAbilityId(realAbilityId)
	local canCast, reason = pg.pawn:checkCanCastAbilityNoTarget(castAbilityId, nil, false)

	if not canCast then
		AbilityUIUtils.handleSkillFailResult(button, skillInfo, castAbilityId, false, reason, true)

		return
	end

	pg.game.controller.longPressMap[skillInfo.abilityId] = Time.secondCache
	pg.game.controller.curCastAbilityPawnActorId = pg.pawn.actorId
	skillInfo.mobileIndicatorGestureStarted = true
	skillInfo.mobileIndicatorGestureAbilityId = realAbilityId
	skillInfo.mobileIndicatorGestureSkillAbilityId = skillInfo.abilityId
	skillInfo.mobileIndicatorGesturePawnActorId = pg.pawn.actorId
	skillInfo.mobileIndicatorShown = false

	if pg.pawn.setAbilityIndicatorMobileAxis then
		pg.pawn:setAbilityIndicatorMobileAxis(0, 0, 0)
	end

	AbilityUIUtils.prepareMobileSkillIndicatorJoyStick(skillInfo)
end

function AbilityUIUtils.onMobileSkillIndicatorRelease(skillInfo, mobileSkillComponent, legacyRelease, button)
	if skillInfo.mobileIndicatorQteHandled then
		skillInfo.mobileIndicatorQteHandled = false

		return
	end

	if not skillInfo.mobileIndicatorGestureAbilityId then
		if skillInfo.mobileIndicatorGestureStarted then
			return
		end

		legacyRelease()

		return
	end

	if NotNil(skillInfo.skillJoyStick) and skillInfo.skillJoyStick.isDragging then
		return
	end

	local needCastAbility = skillInfo.mobileIndicatorPreCancel ~= true

	AbilityUIUtils.finishMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, needCastAbility, button)
end

function AbilityUIUtils.onMobileSkillIndicatorValueChanged(skillInfo, mobileSkillComponent, x, y, len, button)
	if not skillInfo.mobileIndicatorGestureAbilityId then
		return
	end

	if NotNil(skillInfo.skillJoyStick) and skillInfo.skillJoyStick.isDragging then
		AbilityUIUtils.showMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, button)
	end

	if pg.pawn and pg.pawn.setAbilityIndicatorMobileAxis then
		pg.pawn:setAbilityIndicatorMobileAxis(x, y, len)
	end
end

function AbilityUIUtils.onMobileSkillIndicatorDragUpdate(skillInfo, legacyDragUpdate, x, y)
	if skillInfo.mobileIndicatorGestureAbilityId then
		if skillInfo.mobileIndicatorShown then
			local abilityTemplate = pg.global.abilityMgr:getAbilityTemplate(skillInfo.mobileIndicatorGestureAbilityId)

			if not abilityTemplate or not abilityTemplate.selectPosTarget then
				pg.game.input:setViewAxisByFrameDeltaPixel(x, y)
			end
		end

		return
	end

	if legacyDragUpdate then
		legacyDragUpdate(x, y)
	end
end

function AbilityUIUtils.onMobileSkillIndicatorEndDrag(skillInfo, mobileSkillComponent, legacyEndDrag, button)
	if skillInfo.mobileIndicatorFinishing then
		return
	end

	if skillInfo.mobileIndicatorGestureAbilityId then
		local needCastAbility = skillInfo.mobileIndicatorPreCancel ~= true

		AbilityUIUtils.finishMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, needCastAbility, button)

		return
	end

	if legacyEndDrag then
		legacyEndDrag()
	end
end

function AbilityUIUtils.registSkillBtnEventMobile(button, skillInfo, mobileSkillComponent)
	AbilityUIUtils.registSkillBtnEventMobileLegacy(button, skillInfo)

	local skillJoyStick = skillInfo.skillJoyStick
	local legacyPress = button.luaPress
	local legacyRelease = button.luaRelease
	local legacyDragUpdate = skillJoyStick and skillJoyStick.luaDragUpdate
	local legacyEndDrag = skillJoyStick and skillJoyStick.luaJoyStickEndDrag

	button.enabledLongPress = true
	button.luaClick = nil

	function button.luaPress()
		AbilityUIUtils.clearSkillFailFeedback(skillInfo)
		AbilityUIUtils.onMobileSkillIndicatorPress(skillInfo, legacyPress, button)
	end

	function button.luaBeginLongPress()
		AbilityUIUtils.showMobileSkillIndicatorGesture(skillInfo, mobileSkillComponent, button)
	end

	function button.luaRelease()
		AbilityUIUtils.onMobileSkillIndicatorRelease(skillInfo, mobileSkillComponent, legacyRelease, button)

		if not skillInfo.mobileIndicatorFinishing and (not skillJoyStick or not skillJoyStick.isDragging) then
			AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
		end
	end

	if NotNil(skillJoyStick) then
		function skillJoyStick.luaValueChanged(x, y, len)
			AbilityUIUtils.onMobileSkillIndicatorValueChanged(skillInfo, mobileSkillComponent, x, y, len, button)
		end

		function skillJoyStick.luaDragUpdate(x, y)
			AbilityUIUtils.onMobileSkillIndicatorDragUpdate(skillInfo, legacyDragUpdate, x, y)
		end

		function skillJoyStick.luaJoyStickEndDrag()
			AbilityUIUtils.onMobileSkillIndicatorEndDrag(skillInfo, mobileSkillComponent, legacyEndDrag, button)

			if not skillInfo.mobileIndicatorFinishing then
				AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
			end
		end
	end
end

function AbilityUIUtils.registSkillBtnEventMobileClickVer(button, skillInfo)
	local skillJoyStick = skillInfo.skillJoyStick
	local parentComponent = skillInfo.parentComponent
	local skillQteHandled = false

	button.enabledLongPress = true

	function button.luaPress()
		AbilityUIUtils.clearSkillFailFeedback(skillInfo)

		skillQteHandled = false

		if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
			skillQteHandled = true

			return
		end

		local realAbilityId = skillInfo.abilityId
		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(realAbilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if not needSkillJoyStick then
			return
		end

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
			AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY, true)

			return
		end

		if skillInfo.isUsePetSkillMode then
			realAbilityId = skillInfo.playerAbilityId
		end

		if Utils.isSupportPet(pg.pawn, true) then
			AbilityUIUtils.requestExitSupportPetControlAndCast(skillInfo.abilityId)

			return
		end

		if skillInfo.useJoyStick and mobileCastType == AbilityConst.MobileCastType.Aim then
			if NotNil(skillJoyStick) then
				skillJoyStick.gameObject:SetActiveEx(true)
			end

			if parentComponent then
				parentComponent:TryChangePage("expand", 1)
			end

			skillJoyStick.defaultOpacity = 1
		end
	end

	function button.luaBeginLongPress()
		if skillQteHandled then
			return
		end

		if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
			skillQteHandled = true

			return
		end

		local realAbilityId = skillInfo.abilityId
		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(realAbilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if not needSkillJoyStick then
			return
		end

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.me.tempForbidUltimate then
			return
		end

		if pg.pawn.isBuffForbidAbility then
			return
		end

		if skillInfo.isUsePetSkillMode then
			realAbilityId = skillInfo.playerAbilityId
		end

		pg.game.controller.longPressMap[skillInfo.abilityId] = Time.secondCache

		local result, reason = pg.game.controller:useSkill(realAbilityId, skillInfo.abilityType, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, realAbilityId, result, reason, true)

		if needSkillJoyStick and result and skillInfo.useJoyStick and mobileCastType == AbilityConst.MobileCastType.Aim then
			if NotNil(skillJoyStick) then
				skillJoyStick.gameObject:SetActiveEx(true)
			end

			if parentComponent then
				parentComponent:TryChangePage("expand", 1)
			end

			skillJoyStick.defaultOpacity = 1
		end
	end

	function button.luaRelease()
		if skillQteHandled then
			return
		end

		local abilityId = skillInfo.abilityId

		if pg.game.controller.longPressMap[abilityId] then
			pg.game.controller.longPressMap[abilityId] = nil
		end

		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if needSkillJoyStick then
			if mobileCastType == AbilityConst.MobileCastType.Aim then
				if skillInfo.useJoyStick and skillJoyStick.isDragging then
					return
				end

				AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
			end

			if skillInfo.useJoyStick and parentComponent then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					pg.game.input:setViewAxisByDelta(0, 0)
					parentComponent:TryChangePage("expand", 0)

					skillJoyStick.defaultOpacity = 0

					if NotNil(skillJoyStick) then
						skillJoyStick.gameObject:SetActiveEx(false)
					end
				end
			end

			if skillInfo.isUsePetSkillMode then
				AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)

				return
			end

			if skillInfo.abilityType then
				pg.pawn:stopChargeByAbilityId(abilityId)
			end
		end

		AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
	end

	function button.luaClick()
		AbilityUIUtils.clearSkillFailFeedback(skillInfo)

		if skillQteHandled then
			skillQteHandled = false

			return
		end

		if AbilityUIUtils.handleMobileSkillButtonQte(skillInfo) then
			return
		end

		local realAbilityId = skillInfo.abilityId
		local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(realAbilityId)
		local needSkillJoyStick = mobileCastType == AbilityConst.MobileCastType.Aim or mobileCastType == AbilityConst.MobileCastType.Charge

		if needSkillJoyStick then
			return
		end

		if pg.me and pg.me.invasionInputDisabled then
			return
		end

		if pg.pawn.isBuffForbidAbility or pg.pawn:SWITCH_ANIM_ST() then
			AbilityUIUtils.handleSkillFailNotice(button, skillInfo, NoticeDef.CUR_STATE_CANNOT_USE_ABILITY)

			return
		end

		if skillInfo.isUsePetSkillMode then
			realAbilityId = skillInfo.playerAbilityId
		end

		if skillInfo.abilityType then
			local endSwitch = pg.pawn:tryStopSwitchAbility(realAbilityId)

			if endSwitch then
				return
			end
		end

		if Utils.isSupportPet(pg.pawn, true) then
			AbilityUIUtils.requestExitSupportPetControlAndCast(skillInfo.abilityId)

			return
		end

		local result, reason = pg.game.controller:useSkill(realAbilityId, skillInfo.abilityType, true)

		AbilityUIUtils.handleSkillFailResult(button, skillInfo, realAbilityId, result, reason, false)
	end

	if skillInfo.useJoyStick then
		function skillJoyStick.luaDragUpdate(x, y)
			local abilityId = skillInfo.abilityId
			local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)

			if mobileCastType == AbilityConst.MobileCastType.Aim then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					pg.game.input:setViewAxisByFrameDeltaPixel(x, y)
				end
			end
		end

		function skillJoyStick.luaJoyStickEndDrag()
			AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)

			local abilityId = skillInfo.abilityId
			local mobileCastType = AbilityUIUtils.getAbilityMobileCastType(abilityId)

			if mobileCastType == AbilityConst.MobileCastType.Aim then
				local ret, page = parentComponent:TryGetCurrentPage("expand")

				if page == 1 then
					parentComponent:TryChangePage("expand", 0)

					skillJoyStick.defaultOpacity = 0

					if NotNil(skillJoyStick) then
						skillJoyStick.gameObject:SetActiveEx(false)
					end

					pg.game.input:setViewAxisByDelta(0, 0)

					if skillInfo.isUsePetSkillMode then
						return
					end

					if skillInfo.abilityType then
						pg.pawn:stopChargeByAbilityId(abilityId)
					end
				end
			end
		end
	end
end

function AbilityUIUtils.refreshRogueSkill(uContainer, skillInfo)
	if uContainer:CheckURLLoaded() then
		AbilityUIUtils.refreshRogueSkillInternal(uContainer, skillInfo)
	else
		uContainer:LoadDefaultUrlManually(function()
			AbilityUIUtils.refreshRogueSkillInternal(uContainer, skillInfo)
		end)
	end
end

function AbilityUIUtils.refreshRogueSkillInternal(uContainer, skillInfo)
	local button = uContainer.content:GetComponent("UButton")
	local objectReference = uContainer.content:GetComponent("ObjectReference")
	local btnRefInfo = AbilityUIUtils.getSkillBtnRefInfo(button)

	AbilityUIUtils.setSkillBtnInfo(btnRefInfo, skillInfo)
	AbilityUIUtils.registSkillBtnEventNormal(button, skillInfo)

	local curEp = pg.me.rogueCombatData[AbilityConst.ROGUE_BATTLE_DATA_KEY.SKILL_EP] or 0
	local maxEp = pg.me.rogueCombatData[AbilityConst.ROGUE_BATTLE_DATA_KEY.SKILL_EP_MAX] or 100

	curEp = math.min(curEp, maxEp)

	local energyUSlider = objectReference:GetRefValue("energyUSlider")

	energyUSlider.maxValue = maxEp

	energyUSlider:ProgressToValue(curEp, nil)

	if pg.me:EXTRA_TEMP_PET_ST() then
		button:TryChangePage("State", 2)
		energyUSlider:SetActive(true)
	elseif maxEp <= curEp then
		button:TryChangePage("State", 1)
	else
		button:TryChangePage("State", 0)
	end

	local roatateHandleUWidget = objectReference:GetRefValue("roatateHandleUWidget")

	if curEp == 0 or maxEp <= curEp then
		roatateHandleUWidget:SetActive(false)
	else
		local t = curEp / maxEp

		roatateHandleUWidget.transform.localRotation = Quaternion.Euler(0, 0, math.clamp(t, 90, -90))

		roatateHandleUWidget:SetActive(true)
	end
end

function AbilityUIUtils.refreshRogueSkillCost(uContainer)
	if not uContainer or not uContainer.content then
		return
	end

	local button = uContainer.content:GetComponent("UButton")
	local curEp = pg.me.rogueCombatData[AbilityConst.ROGUE_BATTLE_DATA_KEY.SKILL_EP] or 0
	local maxEp = pg.me.rogueCombatData[AbilityConst.ROGUE_BATTLE_DATA_KEY.SKILL_EP_MAX] or 100

	curEp = math.min(curEp, maxEp)

	local objectReference = uContainer.content:GetComponent("ObjectReference")
	local energyUSlider = objectReference:GetRefValue("energyUSlider")

	energyUSlider.maxValue = maxEp

	energyUSlider:ProgressToValue(curEp, nil)

	if pg.me:EXTRA_TEMP_PET_ST() then
		button:TryChangePage("State", 2)
		energyUSlider:SetActive(true)
	elseif maxEp <= curEp then
		button:TryChangePage("State", 1)
	else
		button:TryChangePage("State", 0)
	end

	local roatateHandleUWidget = objectReference:GetRefValue("roatateHandleUWidget")

	if curEp == 0 or maxEp <= curEp then
		roatateHandleUWidget:SetActive(false)
	else
		local t = curEp / maxEp

		roatateHandleUWidget.transform.localRotation = Quaternion.Euler(0, 0, math.clamp(t, 90, -90))

		roatateHandleUWidget:SetActive(true)
	end
end

function AbilityUIUtils.handleMobileSkillButtonQte(skillInfo)
	local qte = pg.game and pg.game.qte

	if not qte or not qte:isQtePlaying() or not skillInfo then
		return false
	end

	return qte:handleMobileSkillButtonClick(skillInfo.actionPath)
end

function AbilityUIUtils.handleSkillFailResult(button, skillInfo, skillId, result, reason, deferMobile)
	if result ~= false then
		return
	end

	if reason == AbilityConst.ABILITY_CAST_ABILITY_NOT_ENOUGH_ITEM and skillId and pg.pawn then
		skillId = pg.pawn:getRealCastAbilityId(skillId)
	end

	return pg.game.controller:showUseSkillFailedMsg(skillId, result, reason, skillInfo and skillInfo.abilityType, function(noticeId, ...)
		return AbilityUIUtils.handleSkillFailNotice(button, skillInfo, noticeId, deferMobile, ...)
	end)
end

function AbilityUIUtils.showSkillFailNotice(noticeId, ...)
	if lume.find(SKILL_FAIL_NOTICE_SUPPRESS, noticeId) then
		return false
	end

	ClientUtils.showBubbleMessageById(noticeId, ...)

	return true
end

function AbilityUIUtils.triggerSkillFailEffect(button)
	local user2 = CS.XGUI.EInvokeTime.User2

	if NotNil(button) and button.CheckHasEvent and button:CheckHasEvent(user2) then
		button:InvokeCallback(user2)
	end

	pg.game.audio:playEvent(AudioConst.SFX_UI_Combat_Skill_Click_Denied)
	pg.game.input:playRumbleByName(ClientConst.RumbleLayer.DEFAULT, "CommonLight")
end

function AbilityUIUtils.clearSkillFailFeedback(skillInfo)
	if skillInfo then
		skillInfo.skillFailFeedbackPending = nil
		skillInfo.skillFailIndicatorPrecheck = nil
	end
end

function AbilityUIUtils.handleSkillFailNotice(button, skillInfo, noticeId, deferMobile, ...)
	if noticeId == nil or noticeId == NoticeDef.FAIL then
		return false
	end

	if skillInfo then
		if deferMobile and pg.global.ui:runPlatformByMobile() then
			skillInfo.skillFailFeedbackPending = true
		else
			AbilityUIUtils.triggerSkillFailEffect(button)
		end
	end

	return AbilityUIUtils.showSkillFailNotice(noticeId, ...)
end

function AbilityUIUtils.flushSkillFailFeedback(button, skillInfo)
	if not skillInfo or not skillInfo.skillFailFeedbackPending then
		return
	end

	skillInfo.skillFailFeedbackPending = nil

	AbilityUIUtils.triggerSkillFailEffect(button)
end

return AbilityUIUtils
