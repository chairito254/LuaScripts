-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\WorldRace\\WorldRaceRaceInfoUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("WorldRaceRaceInfoUIComponent")
local Class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local ActivityConst = require("Common.Const.ActivityConst")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local DungeonConst = require("Common.Const.DungeonConst")
local WorldRacingData = require("Data.event_world_racing_data")
local WorldRacingPropData = require("Data.world_racing_prop_data")
local RacingConfigData = require("Data.racing_config_data")
local Utils = require("Common.Utils.Utils")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local HotkeyConst = require("Const.HotkeyConst")
local Time = require("Core.Common.Time")
local ClientConst = require("Const.ClientConst")
local ClientSwitch = require("Common.ClientSwitch")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local MULTI_RANK_COLORS = {
	"FFE866",
	"C2E5FF",
	"FFAF68"
}
local MULTI_RANK_EXPANDED_PREF_KEY = "worldRaceMultiRankExpanded"
local CAKE_TOOLTIP_DURATION = 3
local CAKE_PROP_ID = 12
local MANUAL_CAKE_TOOLTIP = "$UI_Common_Tip_Small_Info.prefab"
local WorldRaceRaceInfoUIComponent = Class.LightClass("WorldRaceRaceInfoUIComponent", HudBaseComponent)

WorldRaceRaceInfoUIComponent.messages = {
	[MessageName.WORLD_RACE_SINGLE_SNAPSHOT_CHANGED] = {
		"onWorldRaceSingleSnapshotChanged",
		true
	},
	[MessageName.WORLD_RACE_MULTI_RANK_CHANGED] = {
		"refreshMultiRanking",
		true
	},
	[MessageName.WORLD_RACE_GOLD_COINS_CHANGED] = {
		"onWorldRaceGoldCoinsChanged",
		true
	},
	[MessageName.WORLD_RACE_GOLD_COIN_PICKED] = {
		"_tryShowCakeTooltip",
		true
	},
	[MessageName.DUNGEON_STATE_CHANGE] = {
		"onDungeonStateChanged",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"onInputDeviceChanged",
		true
	}
}

function WorldRaceRaceInfoUIComponent:ctor(ctrl, trans, extInfo)
	self._worldRaceInfoAlive = true

	HudBaseComponent.ctor(self, ctrl, trans, extInfo)
end

function WorldRaceRaceInfoUIComponent:onRootNodeLoaded(trans)
	if not self._worldRaceInfoAlive then
		if trans and trans.gameObject then
			pg.global.uiMgr:DestroyItem(trans.gameObject)
		end

		return
	end

	HudBaseComponent.onRootNodeLoaded(self, trans)
end

function WorldRaceRaceInfoUIComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.rootUComponent = self.objectReference:GetRefValue("rootUComponent")
	self.timeUSDFText = self.objectReference:GetRefValue("timeUSDFText")
	self.endTimeUSDFText = self.objectReference:GetRefValue("endTimeUSDFText")
	self.recordUSDFText = self.objectReference:GetRefValue("recordUSDFText")
	self.rankingUSDFText = self.objectReference:GetRefValue("rankingUSDFText")
	self.rankingListUList = self.objectReference:GetRefValue("rankingListUList")
	self.panelConductUWidget = self.objectReference:GetRefValue("panelConductUWidget")
	self.paneEndUWidget = self.objectReference:GetRefValue("paneEndUWidget")
	self.starBarUContainer = self.objectReference:GetRefValue("starBarUContainer")
	self.evaluateUComponent = self.objectReference:GetRefValue("evaluateUComponent")

	local evaluateObjectReference = self.evaluateUComponent.transform:GetComponent("ObjectReference")

	self.evaluateS = evaluateObjectReference:GetRefValue("evaluateS")
	self.evaluateA = evaluateObjectReference:GetRefValue("evaluateA")
	self.evaluateB = evaluateObjectReference:GetRefValue("evaluateB")
	self.evaluateInfoText = evaluateObjectReference:GetRefValue("infoText")
	self.tipsUComponent = self.objectReference:GetRefValue("tipsUComponent")
	self.textTagUSDFText = self.objectReference:GetRefValue("textTagUSDFText")
	self.btnArrowUButton = self.objectReference:GetRefValue("btnArrowUButton")
	self.arrowKeyHotKeyContent = self.objectReference:GetRefValue("arrowKeyHotKeyContent")
end

function WorldRaceRaceInfoUIComponent:initView()
	local space = pg.space

	self._worldRaceViewReady = true
	self._worldRaceElapsedText = nil
	self.isSingleWorldRace = space and space.racingDungeonGetMode and space:racingDungeonGetMode() == WorldRaceDungeonConst.MODE.SINGLE

	self.btnArrowUButton:SetActive(not self.isSingleWorldRace)
	self.evaluateUComponent:SetActive(false)
	self.tipsUComponent:SetActive(false)
	self.evaluateS:SetActive(false)
	self.evaluateA:SetActive(false)
	self.evaluateB:SetActive(false)
	self:_refreshPhaseVisible(space and space.status)

	if self.isSingleWorldRace then
		self:refreshRaceInfo(space.getWorldRaceSingleUISnapshot and space:getWorldRaceSingleUISnapshot() or nil)
	else
		local arrowPage = pg.global.prefsCacheUtils:getInt(MULTI_RANK_EXPANDED_PREF_KEY, 1, ClientConst.CACHE_TYPE_FLAG.USER)

		self:_setMultiRankingExpanded(arrowPage ~= 0)

		function self.btnArrowUButton.luaClick()
			self:onRankingArrowClicked()
		end

		if self.arrowKeyHotKeyContent then
			local actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadStart

			self.arrowKeyHotKeyContent:SetHotKeyPaths(actionPath)

			self.arrowLongPressHandle = self.ctrl.ctrl:bindGamepadLongPress({
				loadOnDemand = true,
				path = actionPath,
				obj = self.btnArrowUButton.gameObject,
				owner = self,
				canLoadProgress = self.canLoadRankingProgress,
				hotKeyContent = self.arrowKeyHotKeyContent,
				func = function()
					self.btnArrowUButton.luaClick()
				end,
				extraInfo = {
					gamepadOnly = true
				}
			})
		end

		self.rankingUSDFText.supportRichText = true

		function self.rankingListUList.luaRenderItem(button, index, data)
			self:_renderMultiRankingItem(button, data)
		end

		self:refreshMultiRanking()
	end
end

function WorldRaceRaceInfoUIComponent:canLoadRankingProgress()
	local status = pg.space and pg.space.status
	local visiblePhase = status == DungeonConst.STATUS.PLAYING or status == DungeonConst.STATUS.REWARD or status == DungeonConst.STATUS.CLOSE

	return self._worldRaceInfoAlive and self._worldRaceViewReady and not self.isSingleWorldRace and not self._worldRaceLocalFinished and visiblePhase
end

function WorldRaceRaceInfoUIComponent:onInputDeviceChanged()
	self.ctrl.ctrl:refreshGamepadLongPress(self.arrowLongPressHandle)
end

function WorldRaceRaceInfoUIComponent:_setMultiRankingExpanded(expanded)
	local page = expanded and 1 or 0

	self.rootUComponent:TryChangePage("Arrow", page)
	self.btnArrowUButton:TryChangePage("Arrow", page)
	self.rankingListUList:SetActive(expanded)
end

function WorldRaceRaceInfoUIComponent:onRankingArrowClicked()
	if not self._worldRaceViewReady or self.isSingleWorldRace or self._worldRaceLocalFinished then
		return
	end

	local _, page = self.rootUComponent:TryGetCurrentPage("Arrow")
	local nextPage = page == 0 and 1 or 0

	self:_setMultiRankingExpanded(nextPage == 1)
	pg.global.prefsCacheUtils:setInt(MULTI_RANK_EXPANDED_PREF_KEY, nextPage, ClientConst.CACHE_TYPE_FLAG.USER)
	self:_refreshMultiEvaluationDisplay()

	if nextPage == 1 then
		self:_refreshMultiDistances()
	end
end

function WorldRaceRaceInfoUIComponent:refreshMultiRanking()
	if not self._worldRaceViewReady or self.isSingleWorldRace then
		return
	end

	local space = pg.space
	local rankingList = space and space.getWorldRaceMultiRanking and space:getWorldRaceMultiRanking() or {}
	local myInfo

	for _, info in ipairs(rankingList) do
		if pg.me and info.playerId == pg.me.id then
			myInfo = info

			break
		end
	end

	local myRank = myInfo and myInfo.rank

	if myRank ~= self._worldRaceMyRank then
		self._worldRaceEvaluation = nil
	end

	self._worldRaceLocalFinished = myInfo and myInfo.isFinished == true or false

	self:_tryShowCakeTooltip()
	self.btnArrowUButton:SetActive(not self._worldRaceLocalFinished)
	self.ctrl.ctrl:refreshGamepadLongPress(self.arrowLongPressHandle)

	if self._worldRaceLocalFinished then
		self:_setMultiRankingExpanded(true)
	end

	ClientTextUtils.setText(self.rankingUSDFText, string.format("<color=#%s>%s</color><size=50%%><color=#FFFFFF>/%d</color></size>", MULTI_RANK_COLORS[myRank] or "FFFFFF", myRank or "--", #rankingList))

	local displayRankingList = self:_buildMultiRankingDisplayList(rankingList, myRank)

	self._worldRaceRankingList = displayRankingList

	self.rankingListUList:SetList(displayRankingList)
	self:_updateMultiRankFeedback(myInfo)
	self:_refreshMultiEvaluationDisplay()
	self:_refreshMultiDistances()
end

function WorldRaceRaceInfoUIComponent:_buildMultiRankingDisplayList(rankingList, myRank)
	local displayRankingList = {}

	if myRank == nil or myRank <= 3 then
		for index = 1, math.min(4, #rankingList) do
			displayRankingList[#displayRankingList + 1] = rankingList[index]
		end

		return displayRankingList
	end

	displayRankingList[1] = rankingList[1]
	displayRankingList[2] = rankingList[myRank - 1]
	displayRankingList[3] = rankingList[myRank]

	if rankingList[myRank + 1] then
		displayRankingList[4] = rankingList[myRank + 1]
	end

	return displayRankingList
end

function WorldRaceRaceInfoUIComponent:_refreshMultiDistances()
	if not ClientSwitch.EnableWorldRaceMultiDistance then
		return
	end

	if not self._worldRaceViewReady or self.isSingleWorldRace or not self._worldRaceRankingList then
		return
	end

	local _, arrowPage = self.rootUComponent:TryGetCurrentPage("Arrow")

	if arrowPage ~= 1 then
		return
	end

	local space = pg.space

	if not space or not space.getWorldRaceMultiRouteDistance or space.status ~= DungeonConst.STATUS.PLAYING then
		return
	end

	local myDistance = pg.me and space:getWorldRaceMultiRouteDistance(pg.me.id)

	for index, data in ipairs(self._worldRaceRankingList) do
		if not data.isFinished and (not pg.me or data.playerId ~= pg.me.id) then
			local distance = myDistance and space:getWorldRaceMultiRouteDistance(data.playerId)
			local text = "--"

			if distance then
				local meters = math.floor(math.abs(distance - myDistance) + 0.5)

				text = meters == 0 and "0m" or string.format("%+dm", distance < myDistance and -meters or meters)
			end

			if data.distanceText ~= text then
				data.distanceText = text

				local found, button = self.rankingListUList:TryGetChildAt(index - 1)

				if found then
					local objectReference = button:GetComponent("ObjectReference")

					ClientTextUtils.setText(objectReference:GetRefValue("distanceUSDFText"), text)
				end
			end
		end
	end
end

function WorldRaceRaceInfoUIComponent:_renderMultiRankingItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local rootUButton = objectReference:GetRefValue("rootUButton")
	local rankingTxt = objectReference:GetRefValue("rankingUSDFText")
	local numTxt = objectReference:GetRefValue("nameUSDFText")

	ClientTextUtils.setText(rankingTxt, data.rank)
	ClientTextUtils.setText(numTxt, data.name)
	rootUButton:TryChangePage("State", pg.me and data.playerId == pg.me.id and 1 or 0)

	local finishPage = 0

	if data.isFinished then
		finishPage = 1
	elseif data.isExited then
		finishPage = 2
	end

	rootUButton:TryChangePage("Finish", finishPage)

	local distanceText = objectReference:GetRefValue("distanceUSDFText")
	local showDistance = ClientSwitch.EnableWorldRaceMultiDistance and not data.isFinished and (not pg.me or data.playerId ~= pg.me.id)

	distanceText:SetActive(showDistance)
	ClientTextUtils.setText(distanceText, showDistance and (data.distanceText or "--") or "")

	if pg.me and data.playerId == pg.me.id then
		self._worldRaceMyRowRoot = rootUButton
		self._worldRaceMyRowTips = objectReference:GetRefValue("ratingTagUComponent")
	else
		rootUButton:TryChangePage("Tips", 0)

		if self._worldRaceMyRowRoot == rootUButton then
			self._worldRaceMyRowRoot = nil
			self._worldRaceMyRowTips = nil
		end
	end

	self:_refreshMultiEvaluationDisplay()

	local teamNumberUContainer = objectReference:GetRefValue("teamNumberUContainer")

	if teamNumberUContainer then
		teamNumberUContainer:SetActive(false)
	end
end

function WorldRaceRaceInfoUIComponent:loadStarBar()
	if self.starRootUComponent or self.starBarLoading then
		return
	end

	if self.starBarUContainer:CheckURLLoaded() then
		self:_onStarBarLoaded(self.starBarUContainer.content)

		return
	end

	self.starBarLoading = true

	self.starBarUContainer:LoadDefaultUrlManually(function(item)
		self:_onStarBarLoaded(item)
	end)
end

function WorldRaceRaceInfoUIComponent:_onStarBarLoaded(item)
	self.starBarLoading = false

	if not self._worldRaceInfoAlive or not self._worldRaceViewReady then
		return
	end

	if IsNil(item) then
		logger:error("Failed to load world race star bar, component, url: ", self.compName, self.starBarUContainer.defaultUrl)

		return
	end

	if self.starBarUContainer.content ~= item then
		return
	end

	local objectReference = item:GetComponent("ObjectReference")

	self.starRootUComponent = objectReference:GetRefValue("rootUComponent")
	self.scoreUSDFText = objectReference:GetRefValue("scoreUSDFText")
	self.iconBtnUButton = objectReference:GetRefValue("iconBtnUButton")
	self._cakeAutoTooltipTemplate = self.iconBtnUButton.PopupTool.popupTemplate
	self.iconBtnUButton.enabledTooltip = false

	function self.iconBtnUButton.luaClick()
		self:_openManualCakeTooltip()
	end

	function self.iconBtnUButton.luaRenderTooltip(_, popup)
		self:_renderCakeTooltip(popup)
	end

	function self.iconBtnUButton.luaTooltipPopup()
		self:_clearCakeTooltipTimer()
	end

	self.iconBtnUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickPress, nil, function()
		self:_openManualCakeTooltip()

		return false
	end)
	self:refreshStarBar()
	self:_tryShowCakeTooltip()
end

function WorldRaceRaceInfoUIComponent:_openManualCakeTooltip()
	self:_clearCakeTooltipTimer()
	self.iconBtnUButton:CloseTooltip()
	self.iconBtnUButton:OpenTooltipWithUrl(MANUAL_CAKE_TOOLTIP)
end

function WorldRaceRaceInfoUIComponent:_renderCakeTooltip(popup)
	local objectReference = popup:GetComponent("ObjectReference")
	local textDesc = objectReference:GetRefValue("txtNameUSDFText")

	if self.iconBtnUButton.tooltipTemplateUrl == MANUAL_CAKE_TOOLTIP then
		local cake = WorldRacingPropData[CAKE_PROP_ID]

		if cake and cake.propDesc then
			ClientTextUtils.setText(textDesc, pg.getLocalizationText(cake.propDesc))

			return
		end
	end

	ClientTextUtils.setText(textDesc, pg.getGameString("RACING_CAKE_DESC"))
end

function WorldRaceRaceInfoUIComponent:_tryShowCakeTooltip()
	if not self._worldRaceInfoAlive or not self._worldRaceViewReady or IsNil(self.iconBtnUButton) then
		return
	end

	local space = pg.space

	if not space or not space.isRacingDungeon or not space:isRacingDungeon() or not pg.me or pg.me.space ~= space or space.status ~= DungeonConst.STATUS.PLAYING or space.isWorldRacePlayerFinished and space:isWorldRacePlayerFinished(pg.me.id) then
		self.iconBtnUButton:CloseTooltip()

		self.iconBtnUButton.tooltipTemplateUrl = ""

		return
	end

	if space:hasPendingWorldRaceCakeTip() and self:checkUIShow() then
		self.iconBtnUButton.tooltipTemplateUrl = ""
		self.iconBtnUButton.PopupTool.popupTemplate = self._cakeAutoTooltipTemplate

		self.iconBtnUButton:OpenTooltip()

		if self.iconBtnUButton.isTooltipOpen then
			space:markWorldRaceCakeTipShown()

			self._cakeTooltipTimer = self:startTimer(function()
				self:_clearCakeTooltipTimer()

				if not IsNil(self.iconBtnUButton) then
					self.iconBtnUButton:CloseTooltip()
				end
			end, CAKE_TOOLTIP_DURATION)
		end
	end
end

function WorldRaceRaceInfoUIComponent:_clearCakeTooltipTimer()
	self:killTimer(self._cakeTooltipTimer)

	self._cakeTooltipTimer = nil
end

function WorldRaceRaceInfoUIComponent:onShow()
	self:_tryShowCakeTooltip()
end

function WorldRaceRaceInfoUIComponent:onVisibleChange(visible)
	if visible then
		self:_tryShowCakeTooltip()
	elseif not IsNil(self.iconBtnUButton) then
		self.iconBtnUButton:CloseTooltip()

		self.iconBtnUButton.tooltipTemplateUrl = ""
	end
end

function WorldRaceRaceInfoUIComponent:onDungeonStateChanged()
	local space = pg.space

	self:_refreshPhaseVisible(space and space:isRacingDungeon() and space.status or nil)
	self:_tryShowCakeTooltip()

	if not self.isSingleWorldRace then
		self:refreshMultiRanking()
	end
end

function WorldRaceRaceInfoUIComponent:_refreshPhaseVisible(status)
	if not self._worldRaceViewReady then
		return
	end

	local isPlaying = status == DungeonConst.STATUS.PLAYING
	local showMultiRanking = isPlaying or status == DungeonConst.STATUS.REWARD or status == DungeonConst.STATUS.CLOSE

	self.panelConductUWidget:SetActive(showMultiRanking and not self.isSingleWorldRace)
	self.paneEndUWidget:SetActive(isPlaying and self.isSingleWorldRace)
	self.starBarUContainer:SetActive(isPlaying)

	if isPlaying then
		self:loadStarBar()

		if not self._worldRaceTimeTimer then
			self:_refreshRaceTime()

			self._worldRaceTimeTimer = self:startTimer(function()
				self:_refreshRaceTime()
			end, 0.05, true)
		end
	else
		self:killTimer(self._worldRaceTimeTimer)

		self._worldRaceTimeTimer = nil
		self._worldRaceElapsedText = nil
	end

	if isPlaying and not self.isSingleWorldRace then
		if not self._worldRaceDistanceTimer then
			self._worldRaceDistanceTimer = self:startTimer(function()
				self:_tickMultiPresentation()
				self:_refreshMultiDistances()
			end, 0.2, true)
		end
	else
		if self._worldRaceDistanceTimer then
			self:killTimer(self._worldRaceDistanceTimer)

			self._worldRaceDistanceTimer = nil
		end

		if self.isSingleWorldRace then
			if not isPlaying then
				self:_clearSingleGradeFeedback()
			end
		else
			self:_clearMultiRankFeedback()
		end
	end

	self.ctrl.ctrl:refreshGamepadLongPress(self.arrowLongPressHandle)
end

function WorldRaceRaceInfoUIComponent:_refreshRaceTime()
	if not self._worldRaceViewReady or not self:checkUIShow() then
		return
	end

	local space = pg.space

	if not space or not space:isRacingDungeon() or space.status ~= DungeonConst.STATUS.PLAYING then
		return
	end

	local elapsed = math.max(0, Time.secondCache - (space.start_ts or Time.secondCache))
	local timeText = ClientActivityUtils.formatWorldRaceTime(elapsed)

	if self._worldRaceElapsedText == timeText then
		return
	end

	self._worldRaceElapsedText = timeText

	local timeUSDFText = self.isSingleWorldRace and self.endTimeUSDFText or self.timeUSDFText

	ClientTextUtils.setText(timeUSDFText, timeText)
end

function WorldRaceRaceInfoUIComponent:_getMultiRankConfig()
	local phase = ActivityUtils.getOprActivityPhase(ActivityConst.EventType.OpenWorldRacing, pg.me)

	return phase and WorldRacingData[phase] or EMPTY_TABLE
end

function WorldRaceRaceInfoUIComponent:_updateMultiRankFeedback(myInfo)
	if not pg.space or pg.space.status ~= DungeonConst.STATUS.PLAYING or not myInfo or myInfo.isFinished then
		self:_clearMultiRankFeedback()

		return
	end

	local previousRank = self._worldRaceMyRank
	local rank = myInfo.rank

	self._worldRaceMyRank = rank

	if previousRank and rank ~= previousRank then
		self.rootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end

	if rank == 1 then
		if previousRank ~= 1 then
			self._worldRaceFirstTipAt = Time.realSecondCache + 10
		end
	else
		self._worldRaceFirstTipAt = nil
	end

	if rank == 1 and previousRank ~= 1 then
		self:_showMultiEvaluation("MULTI_RACE_EVALUATE_RANK1_1", true)
	elseif previousRank then
		if previousRank < rank then
			self:_showMultiEvaluation("MULTI_RACE_EVALUATE_RANK_DROP", false)
		elseif previousRank > 3 and rank <= 3 then
			self:_showMultiEvaluation("MULTI_RACE_EVALUATE_RANK3", true)
		end
	end
end

function WorldRaceRaceInfoUIComponent:_tickMultiPresentation()
	if not pg.space or pg.space.status ~= DungeonConst.STATUS.PLAYING then
		return
	end

	local now = Time.realSecondCache

	if self._worldRaceEvaluation and now >= self._worldRaceEvaluation.endTime then
		self._worldRaceEvaluation = nil

		self:_refreshMultiEvaluationDisplay()
	end

	if self._worldRaceFirstTipAt and now >= self._worldRaceFirstTipAt then
		self._worldRaceFirstTipAt = nil

		self:_showMultiEvaluation("MULTI_RACE_EVALUATE_RANK1_2", true)
	end
end

function WorldRaceRaceInfoUIComponent:_showMultiEvaluation(textKey, positive)
	local now = Time.realSecondCache

	if self._worldRaceNextTipAt and now < self._worldRaceNextTipAt then
		return
	end

	local config = self:_getMultiRankConfig()
	local duration = tonumber(config.multiRankTipDuration) or 2
	local cooldown = tonumber(config.multiRankTipCooldown) or 2

	self._worldRaceNextTipAt = now + math.max(0, cooldown)

	self:_hideMultiEvaluationWidget()

	self._worldRaceEvaluation = {
		textId = RacingConfigData[textKey],
		positive = positive,
		endTime = now + (duration > 0 and duration or 2)
	}

	self:_refreshMultiEvaluationDisplay()
end

function WorldRaceRaceInfoUIComponent:_hideMultiEvaluationWidget()
	local widget = self._worldRaceTipWidget

	if not IsNil(self._worldRaceTipRoot) then
		self._worldRaceTipRoot:TryChangePage("Tips", 0)
	elseif not IsNil(widget) then
		widget:SetActive(false)
	end

	self._worldRaceTipWidget = nil
	self._worldRaceTipRoot = nil
end

function WorldRaceRaceInfoUIComponent:_refreshMultiEvaluationDisplay()
	local evaluation = self._worldRaceEvaluation
	local _, arrowPage = self.rootUComponent:TryGetCurrentPage("Arrow")
	local widget
	local hasEvaluation = evaluation and Time.realSecondCache < evaluation.endTime
	local showFoldEvaluation = not self.isSingleWorldRace and hasEvaluation and arrowPage == 0 or false

	if showFoldEvaluation then
		self.tipsUComponent:TryChangePage("State", evaluation.positive and 0 or 1)
		ClientTextUtils.setText(self.textTagUSDFText, pg.getLocalizationText(evaluation.textId))
	end

	self.tipsUComponent:SetActive(showFoldEvaluation)

	if not hasEvaluation or arrowPage ~= 0 then
		self.evaluateUComponent:SetActive(false)
	end

	if hasEvaluation then
		if arrowPage == 0 then
			widget = self.evaluateUComponent
		elseif not IsNil(self._worldRaceMyRowRoot) then
			widget = self._worldRaceMyRowTips
		end
	end

	local isNewWidget = self._worldRaceTipWidget ~= widget

	if isNewWidget then
		self:_hideMultiEvaluationWidget()
	end

	if IsNil(widget) then
		return
	end

	self._worldRaceTipWidget = widget
	self._worldRaceTipRoot = widget ~= self.evaluateUComponent and self._worldRaceMyRowRoot or nil

	local text
	local tagRoot = self.tipsUComponent

	if widget == self.evaluateUComponent then
		text = self.evaluateInfoText
	else
		local objectReference = widget:GetComponent("ObjectReference")

		tagRoot = objectReference:GetRefValue("rootUComponent")

		tagRoot:TryChangePage("State", evaluation.positive and 0 or 1)

		text = objectReference:GetRefValue("tagUSDFText")
	end

	ClientTextUtils.setText(text, pg.getLocalizationText(evaluation.textId))

	if self._worldRaceTipRoot then
		self._worldRaceTipRoot:TryChangePage("Tips", 1)
	else
		widget:SetActive(true)
	end

	if isNewWidget then
		tagRoot:InvokeCallback(evaluation.positive and CS.XGUI.EInvokeTime.Custom1 or CS.XGUI.EInvokeTime.Custom2)
	end
end

function WorldRaceRaceInfoUIComponent:_clearMultiRankFeedback()
	self._worldRaceMyRank = nil
	self._worldRaceFirstTipAt = nil
	self._worldRaceNextTipAt = nil
	self._worldRaceEvaluation = nil

	self:_hideMultiEvaluationWidget()

	if self.evaluateUComponent then
		self.evaluateUComponent:SetActive(false)
	end

	if self.tipsUComponent then
		self.tipsUComponent:SetActive(false)
	end
end

function WorldRaceRaceInfoUIComponent:refreshStarBar()
	if not self.scoreUSDFText or not pg.me then
		return
	end

	local currentCount = math.max(0, tonumber(pg.me.racingGoldCoins) or 0)
	local phase = ActivityUtils.getOprActivityPhase(ActivityConst.EventType.OpenWorldRacing, pg.me)
	local maxLayerConfig = phase and WorldRacingData[phase] and WorldRacingData[phase].maxSpeedBuffLayer
	local maxCount = Utils.isTable(maxLayerConfig) and tonumber(maxLayerConfig[2]) or tonumber(maxLayerConfig)

	maxCount = math.max(0, maxCount or 0)

	ClientTextUtils.setText(self.scoreUSDFText, string.format("%d/%d", currentCount, maxCount))

	local previousCount = self._worldRaceStarCount

	self._worldRaceStarCount = currentCount

	if previousCount ~= nil and pg.space and pg.space.status == DungeonConst.STATUS.PLAYING and not IsNil(self.starRootUComponent) then
		if currentCount < previousCount then
			self.starRootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom2)
		elseif previousCount < currentCount then
			if maxCount > 0 and maxCount <= currentCount then
				self.starRootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
			else
				self.starRootUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Custom3)
			end
		end
	end
end

function WorldRaceRaceInfoUIComponent:onWorldRaceGoldCoinsChanged()
	self:refreshStarBar()
end

function WorldRaceRaceInfoUIComponent:_updateSingleGradeFeedback(grade)
	local now = Time.realSecondCache
	local previousGrade = self._worldRaceSingleGradeAt and self._worldRaceSingleGrade

	if previousGrade ~= grade then
		self._worldRaceSingleGrade = grade
		self._worldRaceSingleGradeAt = now
		self._worldRaceSingleKeepStage = 0

		if previousGrade then
			local improved = ClientActivityUtils.getWorldRaceRatingPageByGrade(grade) < ClientActivityUtils.getWorldRaceRatingPageByGrade(previousGrade)

			self:_showSingleEvaluation(improved and "SINGLE_RACE_EVALUATE_BREAK" or "SINGLE_RACE_EVALUATE_DEMOTE", improved)
		else
			self.evaluateUComponent:TryChangePage("Grade", 0)
		end
	elseif grade == "S" then
		local elapsed = now - self._worldRaceSingleGradeAt

		if elapsed >= 10 and self._worldRaceSingleKeepStage < 2 then
			self._worldRaceSingleKeepStage = 2

			self:_showSingleEvaluation("SINGLE_RACE_EVALUATE_S_KEEP_2", true)
		elseif elapsed >= 3 and self._worldRaceSingleKeepStage < 1 then
			self._worldRaceSingleKeepStage = 1

			self:_showSingleEvaluation("SINGLE_RACE_EVALUATE_S_KEEP_1", true)
		end
	end
end

function WorldRaceRaceInfoUIComponent:_showSingleEvaluation(textKey, positive)
	ClientTextUtils.setText(self.evaluateInfoText, pg.getLocalizationText(RacingConfigData[textKey]))
	self.evaluateUComponent:TryChangePage("Grade", 0)
	self.evaluateUComponent:TryChangePage("Grade", positive and 1 or 2)
end

function WorldRaceRaceInfoUIComponent:_clearSingleGradeFeedback()
	self._worldRaceSingleGrade = nil
	self._worldRaceSingleGradeAt = nil
	self._worldRaceSingleKeepStage = nil

	if self.evaluateUComponent then
		self.evaluateUComponent:TryChangePage("Grade", 0)
		self.evaluateUComponent:SetActive(false)
	end
end

function WorldRaceRaceInfoUIComponent:refreshRaceInfo(info)
	if not self._worldRaceViewReady then
		return
	end

	if self.isSingleWorldRace then
		self:_refreshPhaseVisible(info and info.status)

		local bestTime = info and info.bestTime or 0

		self.recordUSDFText:SetActive(bestTime > 0)

		if bestTime > 0 then
			local bestTimeText = ClientActivityUtils.formatWorldRaceTime(bestTime)

			ClientTextUtils.setText(self.recordUSDFText, string.format(ClientTextUtils.getGameString("RACING_BEST_RECORD"), bestTimeText))
		end

		local hasRating = info and info.status == DungeonConst.STATUS.PLAYING and info.hasRating

		if hasRating then
			local grade = info.grade

			self.evaluateS:SetActive(grade == "S")
			self.evaluateA:SetActive(grade == "A")
			self.evaluateB:SetActive(grade == "B")
			self:_updateSingleGradeFeedback(grade)
			self.evaluateUComponent:SetActive(true)

			local progress = grade == "S" and self.evaluateS or grade == "A" and self.evaluateA or self.evaluateB

			progress.minValue = 0
			progress.maxValue = 1
			progress.value = math.max(0, math.min(1, info.fillPercent or 0))
		else
			self:_clearSingleGradeFeedback()
			self.evaluateS:SetActive(false)
			self.evaluateA:SetActive(false)
			self.evaluateB:SetActive(false)
		end

		return
	end

	if not pg.space or pg.space.status ~= DungeonConst.STATUS.PLAYING then
		ClientTextUtils.setText(self.timeUSDFText, ClientActivityUtils.formatWorldRaceTime(info and info.elapsedTime or 0))
	end
end

function WorldRaceRaceInfoUIComponent:onWorldRaceSingleSnapshotChanged(snapshot)
	if self.isSingleWorldRace then
		self:refreshRaceInfo(snapshot)
	end
end

function WorldRaceRaceInfoUIComponent:onDestroy()
	self:_clearCakeTooltipTimer()

	if not IsNil(self.iconBtnUButton) then
		self.iconBtnUButton:RemoveLuaGamepadHotkey()

		self.iconBtnUButton.luaClick = nil
		self.iconBtnUButton.luaRenderTooltip = nil
		self.iconBtnUButton.luaTooltipPopup = nil

		self.iconBtnUButton:CloseTooltip()

		self.iconBtnUButton.tooltipTemplateUrl = ""
	end

	self.iconBtnUButton = nil
	self._cakeAutoTooltipTemplate = nil

	self:_clearMultiRankFeedback()

	self._worldRaceInfoAlive = false
	self._worldRaceViewReady = false

	self:killTimer(self._worldRaceTimeTimer)

	self._worldRaceTimeTimer = nil
	self._worldRaceElapsedText = nil

	self:killTimer(self._worldRaceDistanceTimer)

	self._worldRaceDistanceTimer = nil
	self._worldRaceRankingList = nil

	if self.rankingListUList then
		self.rankingListUList.luaRenderItem = nil
	end

	if self.btnArrowUButton then
		self.btnArrowUButton.luaClick = nil
	end

	self.arrowLongPressHandle = nil
	self.arrowKeyHotKeyContent = nil
	self.objectReference = nil
	self.rootUComponent = nil
	self.timeUSDFText = nil
	self.endTimeUSDFText = nil
	self.recordUSDFText = nil
	self.rankingUSDFText = nil
	self.rankingListUList = nil
	self.btnArrowUButton = nil
	self._worldRaceMyRowRoot = nil
	self._worldRaceMyRowTips = nil
	self.panelConductUWidget = nil
	self.paneEndUWidget = nil
	self.starBarUContainer = nil
	self.scoreUSDFText = nil
	self.starRootUComponent = nil
	self._worldRaceStarCount = nil
	self.evaluateUComponent = nil
	self.evaluateS = nil
	self.evaluateA = nil
	self.evaluateB = nil
	self.evaluateInfoText = nil
	self.tipsUComponent = nil
	self.textTagUSDFText = nil
	self._worldRaceSingleGrade = nil
	self._worldRaceSingleGradeAt = nil
	self._worldRaceSingleKeepStage = nil
	self.isSingleWorldRace = nil

	HudBaseComponent.onDestroy(self)
end

return WorldRaceRaceInfoUIComponent
