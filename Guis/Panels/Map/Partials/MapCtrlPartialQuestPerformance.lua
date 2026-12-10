-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\Partials\\MapCtrlPartialQuestPerformance.lua

local Const = require("Common.Const.Const")
local QuestConst = require("Common.Const.QuestConst")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local GameStringConfig = require("Data.gamestring_config_data")
local QuestCatalogConfig = require("Data.quest_catalog")
local UIConst = require("Const.UIConst")

return function(MapCtrl)
	MapCtrl.QUEST_TRACK_STATE = {
		TRACK_LOCKED = 3,
		TRACKED = 2,
		TRACKABLE = 1
	}

	local GAME_STRING_REWARD_TITLE = "ROGUE_DIEC_REWARD"
	local GAME_STRING_TRACK = "TRACK"
	local GAME_STRING_UNTRACK = "UNTRACK"
	local GAME_STRING_TRACKED = "SPECIAL_TRAIN_IN_TRACK"
	local GAME_STRING_RECOMMEND_LEVEL = "QUEST_RECOMMEND_LEVEL_MANUAL_TEXT"

	local function setComActive(com, active)
		if IsNil(com) then
			return
		end

		com.gameObject:SetActiveEx(active)
	end

	local function getGameStringTextId(key)
		local config = GameStringConfig[key]

		return config and config.desc or nil
	end

	local function setTextByGameStringKey(textComponent, key)
		if IsNil(textComponent) then
			return
		end

		ClientTextUtils.setTextWithId(textComponent, getGameStringTextId(key))
	end

	local BTN_TEXT_KEY = "txtNameUText"

	local function setQuestPerformanceBtnText(button, gameStringKey)
		if IsNil(button) then
			return
		end

		local objectReference = button.transform:GetComponent("ObjectReference")
		local textComponent = NotNil(objectReference) and objectReference:GetRefValue(BTN_TEXT_KEY) or nil

		if IsNil(textComponent) then
			return
		end

		setTextByGameStringKey(textComponent, gameStringKey)
	end

	function MapCtrl:setQuestPerformanceRightStickScrollEnabled(enable)
		local coms = self:getQuestPerformanceComs()

		if coms == nil or IsNil(coms.scrollRect) then
			return
		end

		coms.scrollRect:SetRightStickScrollForceDisabled(not enable)
	end

	function MapCtrl:isQuestPerformanceOpened()
		return self.view:isTaskPerformanceActive()
	end

	function MapCtrl:isLocationDetailOpened()
		return self.view:isLocationInfoActive() or self:isQuestPerformanceOpened()
	end

	function MapCtrl:getQuestPerformanceComs()
		local coms = self.questPerformanceComs

		if coms ~= nil and NotNil(coms.objectReference) then
			return coms
		end

		local objectReference = self.view:getTaskPerformanceObjectReference()

		if IsNil(objectReference) then
			return nil
		end

		self.questPerformanceComs = {
			objectReference = objectReference,
			allbtnClose = objectReference:GetRefValue("allbtnClose"),
			btnClose = objectReference:GetRefValue("btnCloseUButton"),
			imgPreview = objectReference:GetRefValue("imgPreviewUImage"),
			iconQuest = objectReference:GetRefValue("iconQuestUImage"),
			txtTitleName = objectReference:GetRefValue("txtTitleNameUSDFText"),
			txtName = objectReference:GetRefValue("txtNameUSDFText"),
			txtDescName = objectReference:GetRefValue("txtDescNameUSDFText"),
			level = objectReference:GetRefValue("levelUWidget"),
			skillRewardInfo = objectReference:GetRefValue("skillBtnInfo"),
			btnTrack = objectReference:GetRefValue("btnConfirmUButton"),
			txtTitle = objectReference:GetRefValue("txtTitleUSDFText"),
			btnInfo = objectReference:GetRefValue("btnInfoUButton"),
			consumeBtn = objectReference:GetRefValue("consumeBtnUButton"),
			txtNum = objectReference:GetRefValue("txtNumUSDFText"),
			txtTime = objectReference:GetRefValue("txtTimeUSDFText"),
			listPeriod = objectReference:GetRefValue("listPeriodUList"),
			iconEmpty = objectReference:GetRefValue("iconEmptyUImage"),
			txtEmptyName = objectReference:GetRefValue("txtEmptyNameUSDFText"),
			imgGlow = objectReference:GetRefValue("imgGlowUImage"),
			imgPoint = objectReference:GetRefValue("imgPointUImage"),
			imgLevelBg = objectReference:GetRefValue("imgLevelBgUImage"),
			txtBg = objectReference:GetRefValue("txtBgUSDFText"),
			scrollRect = objectReference:GetRefValue("scrollRectUScrollRect"),
			skillScrollRect = objectReference:GetRefValue("uScrollRectUScrollRect"),
			trackText = objectReference:GetRefValue("trackText"),
			selectIconUComponent = objectReference:GetRefValue("selectIconUComponent")
		}

		return self.questPerformanceComs
	end

	local function getScrollContentObjectReference(scrollRect)
		if IsNil(scrollRect) then
			return nil, nil
		end

		local content = scrollRect.content
		local objectReference = scrollRect.transform:GetComponent("ObjectReference")

		if IsNil(objectReference) and NotNil(content) then
			objectReference = content.transform:GetComponent("ObjectReference")
		end

		if IsNil(objectReference) then
			return nil, content
		end

		return objectReference, content
	end

	local function getQuestPerformanceScrollComs(coms)
		if coms == nil then
			return nil
		end

		local objectReference, content = getScrollContentObjectReference(coms.scrollRect)

		if objectReference == nil then
			return nil
		end

		return {
			content = content,
			textDesc = objectReference:GetRefValue("textDescUSDFText"),
			listQuest = objectReference:GetRefValue("listQuestUList")
		}
	end

	local function getQuestPerformanceSkillScrollComs(coms)
		if coms == nil then
			return nil
		end

		local objectReference, content = getScrollContentObjectReference(coms.skillScrollRect)

		if objectReference == nil then
			return nil
		end

		return {
			content = content,
			listSkillReward = objectReference:GetRefValue("skillListUList"),
			item1UButton = objectReference:GetRefValue("item1UButton"),
			skillPointListUList = objectReference:GetRefValue("skillPointListUList"),
			title = objectReference:GetRefValue("txtTitleUSDFText")
		}
	end

	local UNUSED_COM_KEYS = {
		"btnInfo",
		"skillRewardInfo",
		"consumeBtn",
		"txtNum",
		"txtTime",
		"iconEmpty",
		"txtEmptyName",
		"txtBg"
	}

	function MapCtrl:hideQuestPerformanceUnusedComs()
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		for i = 1, #UNUSED_COM_KEYS do
			setComActive(coms[UNUSED_COM_KEYS[i]], false)
		end
	end

	function MapCtrl:refreshQuestPerformanceRecommendTag(questId)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		local recommendLv = QuestUtils.getQuestMarkRecommendLv(questId)
		local showStyle, isShowInHud = nil, false

		if recommendLv and recommendLv > 0 then
			showStyle, isShowInHud = QuestUtils.getObjectRecommendLevelStyle(recommendLv)
		end

		local show = isShowInHud and NotNil(coms.level)

		setComActive(coms.level, show)
		setComActive(coms.imgLevelBg, show)
		setComActive(coms.txtBg, show)

		if not show then
			return
		end

		if NotNil(coms.selectIconUComponent) then
			coms.selectIconUComponent:TryChangePage("LvColor", showStyle)
		end

		if NotNil(coms.txtBg) then
			ClientTextUtils.setText(coms.txtBg, string.format(pg.getGameString(GAME_STRING_RECOMMEND_LEVEL), recommendLv))
		end
	end

	function MapCtrl:getQuestMarkTrackState(spawnerId, spawnerTable)
		local isTracked = self:_checkTrackMarkExists(spawnerId, false) or self.differentSceneTrackMark ~= nil and self.differentSceneTrackMark == spawnerId
		local intent = self.questPerformanceTrackIntent

		if intent ~= nil and intent.spawnerId == spawnerId then
			if intent.tracked == isTracked then
				self.questPerformanceTrackIntent = nil
			else
				isTracked = intent.tracked
			end
		end

		if not isTracked then
			return MapCtrl.QUEST_TRACK_STATE.TRACKABLE
		end

		local isSystemManaged = spawnerTable.markType == Const.MAP_MARK_TRACE or spawnerTable.markType == Const.MAP_MARK_QUEST and spawnerTable.questId ~= nil and QuestUtils.isMainQuestType(spawnerTable.questId)

		if isSystemManaged then
			return MapCtrl.QUEST_TRACK_STATE.TRACK_LOCKED
		end

		return MapCtrl.QUEST_TRACK_STATE.TRACKED
	end

	function MapCtrl:refreshQuestPerformanceTrackBtn(markButton, spawnerId, spawnerTable, enableTeleportBtn)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		local trackState = self:getQuestMarkTrackState(spawnerId, spawnerTable)
		local STATE = MapCtrl.QUEST_TRACK_STATE
		local isTracked = trackState ~= STATE.TRACKABLE
		local isTrackLocked = trackState == STATE.TRACK_LOCKED

		self.view:changeTaskPerformancePage("TaskState", isTrackLocked and 1 or 0)

		if NotNil(coms.btnTrack) then
			coms.btnTrack.interactable = true

			setQuestPerformanceBtnText(coms.btnTrack, isTracked and GAME_STRING_UNTRACK or GAME_STRING_TRACK)

			function coms.btnTrack.luaClick()
				if isTrackLocked then
					pg.global.showBubbleMessageRaw(pg.getGameString("UNTRACK_QUEST_MARK"))

					return
				end

				self.questPerformanceTrackIntent = {
					spawnerId = spawnerId,
					tracked = not isTracked
				}

				if isTracked then
					self:unTrackMark(markButton, spawnerId, spawnerTable, enableTeleportBtn)
				else
					self:trackMark(spawnerId, spawnerTable, enableTeleportBtn)
				end
			end
		end

		if NotNil(coms.trackText) then
			ClientTextUtils.setTextWithId(coms.trackText, isTrackLocked and getGameStringTextId(GAME_STRING_TRACKED) or nil)
		end
	end

	function MapCtrl:refreshQuestPerformanceTrackState(spawnerId)
		local ctx = self.questPerformanceCtx

		if ctx == nil or ctx.spawnerId ~= spawnerId or not self:isQuestPerformanceOpened() then
			return
		end

		self:refreshQuestPerformanceTrackBtn(ctx.markButton, ctx.spawnerId, ctx.spawnerTable, ctx.enableTeleportBtn)
	end

	local function getQuestObjectiveItemText(button)
		local objectReference = button.transform:GetComponent("ObjectReference")

		if IsNil(objectReference) then
			return nil
		end

		return objectReference:GetRefValue("txtTaskUSDFText")
	end

	function MapCtrl:onRenderQuestPerformanceObjectiveItem(button, data)
		if button == nil or data == nil then
			return
		end

		local desc = data.desc

		if pg.game.setting:getShowDebugId() then
			desc = string.format("%s-%s-%s", desc or "", data.questId or 0, data.objId or 0)
		end

		ClientTextUtils.setText(getQuestObjectiveItemText(button), desc)
		button:TryChangePage("TaskState", data.state or QuestConst.QUEST_OBJCV_STATE.UNFINISHED)
	end

	function MapCtrl:renderQuestPerformanceObjectives(objectiveList, descId)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		local scrollComs = getQuestPerformanceScrollComs(coms)

		if scrollComs == nil then
			return
		end

		local objectives = objectiveList or {}
		local hasObjective = #objectives > 0

		ClientTextUtils.setTextWithId(scrollComs.textDesc, descId)
		setComActive(scrollComs.textDesc, descId ~= nil)

		if NotNil(scrollComs.listQuest) then
			function scrollComs.listQuest.luaRenderItem(button, _, data)
				self:onRenderQuestPerformanceObjectiveItem(button, data)
			end

			scrollComs.listQuest:SetList(objectives)
			setComActive(scrollComs.listQuest, hasObjective)

			if hasObjective then
				scrollComs.listQuest:RefreshList()
			end
		end

		if NotNil(coms.scrollRect) then
			coms.scrollRect:GoToPos(Vector2.zero, true)
		end
	end

	local function renderQuestPerformanceSkillItem(button, data)
		if button == nil or data == nil then
			return
		end

		local objectReference = button:GetComponent("ObjectReference")

		if IsNil(objectReference) then
			return
		end

		local icon = objectReference:GetRefValue("icon")

		if NotNil(icon) then
			icon.url = data.icon
		end

		ClientTextUtils.setText(objectReference:GetRefValue("txtLevel"), string.format("Lv.%d", data.lv or 1))
		ClientTextUtils.setText(objectReference:GetRefValue("txtName"), data.name)
		button:TryChangePage("HideText", 1)
		button:TryChangePage("SkillLevel", 1)
		button:TryChangePage("SkillStage", 2)
		button:TryChangePage("SkillType", data.isRare and 1 or 0)

		function button.luaClick()
			if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_PLAYER_SKILL_TIP) then
				pg.global.ui:close(UIConst.UI_ID_COMMON_PLAYER_SKILL_TIP)
			else
				pg.global.ui:open(UIConst.UI_ID_COMMON_PLAYER_SKILL_TIP, {
					autoHor = true,
					targetRect = button,
					data = data
				})
			end
		end
	end

	local function renderQuestPerformanceSkillPointItem(button, data)
		if button == nil or data == nil then
			return
		end

		local objectReference = button:GetComponent("ObjectReference")

		if IsNil(objectReference) then
			return
		end

		local icon = objectReference:GetRefValue("icon")

		if NotNil(icon) then
			icon.url = data.icon
		end

		ClientTextUtils.setText(objectReference:GetRefValue("textNum") or objectReference:GetRefValue("txtNum"), string.format("+%d", data.num))
		ClientTextUtils.setText(objectReference:GetRefValue("txtName"), data.name)
	end

	function MapCtrl:renderQuestPerformanceSkillRewards(questId)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return false
		end

		local isAssessTask = QuestUtils.isQuestMarkAssessmentTask(questId)
		local assessReward = isAssessTask and QuestUtils.getQuestMarkAssessmentReward(questId) or nil
		local skReward = assessReward and assessReward.skReward or {}
		local propReward = assessReward and assessReward.propReward or {}
		local hasSkill, hasProp = #skReward > 0, #propReward > 0
		local hasAssessReward = hasSkill or hasProp

		setComActive(coms.skillScrollRect, hasAssessReward)

		local scrollComs = getQuestPerformanceSkillScrollComs(coms)

		if scrollComs == nil then
			return isAssessTask
		end

		setTextByGameStringKey(scrollComs.title, GAME_STRING_REWARD_TITLE)
		setComActive(scrollComs.title, hasAssessReward)
		setComActive(scrollComs.listSkillReward, hasSkill)

		if hasSkill and NotNil(scrollComs.listSkillReward) then
			function scrollComs.listSkillReward.luaRenderItem(button, _, data)
				renderQuestPerformanceSkillItem(button, data)
			end

			scrollComs.listSkillReward:SetList(skReward)
			scrollComs.listSkillReward:RefreshList()
		end

		setComActive(scrollComs.skillPointListUList, hasProp)

		if hasProp and NotNil(scrollComs.skillPointListUList) then
			function scrollComs.skillPointListUList.luaRenderItem(button, _, data)
				renderQuestPerformanceSkillPointItem(button, data)
			end

			scrollComs.skillPointListUList:SetList(propReward)
			scrollComs.skillPointListUList:RefreshList()
		end

		if hasAssessReward and NotNil(coms.skillScrollRect) then
			coms.skillScrollRect:GoToPos(Vector2.zero, true)
		end

		return isAssessTask
	end

	function MapCtrl:renderQuestPerformanceRewards(questId, rewardTable)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		local isAssessTask = self:renderQuestPerformanceSkillRewards(questId)

		if NotNil(coms.selectIconUComponent) then
			coms.selectIconUComponent:TryChangePage("RewardSwitch", isAssessTask and 1 or 0)
		end

		local rewards = rewardTable or {}
		local hasReward = not isAssessTask and #rewards > 0
		local listParent = NotNil(coms.listPeriod) and coms.listPeriod.transform.parent or nil

		if NotNil(listParent) then
			listParent.gameObject:SetActiveEx(hasReward)
		end

		setComActive(coms.listPeriod, hasReward)
		setTextByGameStringKey(coms.txtTitle, GAME_STRING_REWARD_TITLE)
		setComActive(coms.txtTitle, hasReward)

		if not hasReward or IsNil(coms.listPeriod) then
			return
		end

		function coms.listPeriod.luaRenderItem(item, idx, data)
			LuaUIUtils.renderRewards(item, idx, data)
		end

		coms.listPeriod:SetList(rewards)
		coms.listPeriod:RefreshList()
	end

	local CLUE_MARK_CATALOG_ID = 403
	local CLUE_MARK_ICON_FALLBACK = "$UI_Hud_Icon_Clue_Green.png"

	function MapCtrl:getQuestPerformanceTypeIcon(spawnerTable)
		local questId = spawnerTable.questId

		if spawnerTable.markType == Const.MAP_MARK_CLUE or QuestUtils.isQuestOfClueQuestType(questId) then
			local catalog = QuestCatalogConfig[CLUE_MARK_CATALOG_ID]

			if catalog and catalog.mapMarkPoint and catalog.mapMarkPoint ~= "" then
				return catalog.mapMarkPoint
			end

			return CLUE_MARK_ICON_FALLBACK
		end

		return QuestUtils.getQuestTypeIcon(questId)
	end

	function MapCtrl:setQuestPerformanceInfo(markButton, spawnerId, spawnerTable, markInfo, enableTeleportBtn)
		if self.mapMarkFilterComponent.panelOpened then
			self.mapMarkFilterComponent:closePanel()
		end

		if self.mapPetAreaComponent then
			self.mapPetAreaComponent:closePanel()
		end

		self:releaseLocationPresetImg()

		self.locationInfoPanelCurMarkId = spawnerId

		if self.questPerformanceTrackIntent ~= nil and self.questPerformanceTrackIntent.spawnerId ~= spawnerId then
			self.questPerformanceTrackIntent = nil
		end

		local ctx = {
			markButton = markButton,
			spawnerId = spawnerId,
			spawnerTable = spawnerTable,
			enableTeleportBtn = enableTeleportBtn,
			markInfo = markInfo or {}
		}

		self.questPerformanceCtx = ctx
		self.currentLocationInfoCloseBtn = nil
		self.currentLocationInfoCloseHandler = nil

		self:openQuestPerformancePanel(true)
		self.view:loadMapContainer(self.view.taskPerformanceUContainer, function(content)
			if self.questPerformanceCtx ~= ctx then
				return
			end

			if NotNil(content) and NotNil(ctx.markButton) then
				self:setQuestPerformanceRightStickScrollEnabled(false)
				self:renderQuestPerformance(ctx)
			else
				self:onLocationInfoCloseBtnClick()
			end
		end)
	end

	function MapCtrl:renderQuestPerformance(ctx)
		local coms = self:getQuestPerformanceComs()

		if coms == nil then
			return
		end

		local markInfo = ctx.markInfo
		local spawnerTable = ctx.spawnerTable

		if NotNil(coms.btnClose) then
			function coms.btnClose.luaClick()
				self:onLocationInfoCloseBtnClick()
			end

			setComActive(coms.btnClose, true)

			self.currentLocationInfoCloseBtn = coms.btnClose
			self.currentLocationInfoCloseHandler = coms.btnClose.luaClick
		end

		if NotNil(coms.allbtnClose) then
			function coms.allbtnClose.luaClick()
				self:onLocationInfoCloseBtnClick()
			end

			setComActive(coms.allbtnClose, true)
		end

		local _h = MapCtrl._platformHooks

		if _h and _h.shouldHideLocationInfoCloseBtn then
			_h.shouldHideLocationInfoCloseBtn(self)
		end

		if pg.game.setting:getShowDebugId() then
			ClientTextUtils.setTextWithId(coms.txtName, markInfo.titleId)
			ClientTextUtils.setText(coms.txtName, string.format("%s-%s-%s", markInfo.title or "", spawnerTable.markType or 0, ctx.spawnerId or 0))
		else
			ClientTextUtils.setTextWithId(coms.txtName, markInfo.titleId)
		end

		local mainTypeNameId = QuestUtils.getQuestMarkMainTypeNameId(spawnerTable.questId)

		ClientTextUtils.setTextWithId(coms.txtTitleName, mainTypeNameId)
		setComActive(coms.txtTitleName, mainTypeNameId ~= nil)
		ClientTextUtils.setTextWithId(coms.txtDescName, markInfo.sectionNameId)
		setComActive(coms.txtDescName, markInfo.sectionNameId ~= nil)

		local coverImage = QuestUtils.getQuestMarkCoverImage(spawnerTable.questId)
		local hasCover = coverImage ~= nil and coverImage ~= ""

		setComActive(coms.imgPreview, hasCover)

		if hasCover and NotNil(coms.imgPreview) then
			coms.imgPreview.url = coverImage
		end

		if NotNil(coms.iconQuest) then
			coms.iconQuest.url = self:getQuestPerformanceTypeIcon(spawnerTable)
		end

		self:hideQuestPerformanceUnusedComs()
		self:refreshQuestPerformanceRecommendTag(spawnerTable.questId)
		self:renderQuestPerformanceObjectives(markInfo.objectiveList, markInfo.descId)
		self:renderQuestPerformanceRewards(spawnerTable.questId, markInfo.rewardTable)
		self:refreshQuestPerformanceTrackBtn(ctx.markButton, ctx.spawnerId, spawnerTable, ctx.enableTeleportBtn)
	end

	function MapCtrl:openQuestPerformancePanel(enable)
		if not enable then
			self:releaseLocationPresetImg()

			self.currentLocationInfoCloseBtn = nil
			self.currentLocationInfoCloseHandler = nil
			self.questPerformanceCtx = nil
			self.questPerformanceTrackIntent = nil
		end

		self.view:setLocationInfoActive(false)
		self.view:setTaskPerformanceActive(enable)
		self:setQuestPerformanceRightStickScrollEnabled(false)
		self:refreshMapLayerSwitchHotkeyVisible()
		self.view.sortFilterUComponent.gameObject:SetActiveEx(not enable)
		self.view.tabBarTransform.gameObject:SetActiveEx(not enable)
		self:RefreshMapVirtualMouseState()
		self:refreshConsoleBarState()
	end
end
