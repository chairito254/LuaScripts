-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ActiveDungeon\\Component\\TeamMatchEntryComponent.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local ClientTextUtils = require("Utils.ClientTextUtils")
local TeamUtils = require("Utils.TeamUtils")
local AddressDataConst = require("Const.AddressDataConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local ConstData = require("Common.Const.Const")
local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local Const = require("Common.Const.Const")
local lume = require("Core.Common.lume")
local Time = require("Core.Common.Time")
local LevelData = require("Data.level_data")
local MatchConfigData = require("Data.match_data")
local MessageName = require("Const.MessageName")
local MatchConst = require("Common.Const.MatchConst")
local Utils = require("Common.Utils.Utils")
local NoticeDef = require("Common.NoticeDef")
local ClientConst = require("Const.ClientConst")
local AudioConst = require("Const.AudioConst")
local TimerManager = require("Core.Timer.TimerManager")
local HotkeyConst = require("Const.HotkeyConst")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local BossRushUtils = require("Utils.BossRushUtils")
local WorldRaceDungeonConst = require("Common.Const.WorldRaceDungeonConst")
local RobEggSeasonUtils = require("Common.Utils.RobEggSeasonUtils")

local function getChaosTicketConfig()
	local ticketConfig = require("Common.Const.ItemConst").ROBEGG_TICKET_CHAOS

	if not ticketConfig then
		return nil, 0
	end

	return next(ticketConfig)
end

local TeamMatchEntryComponent = Class.LightClass("TeamMatchEntryComponent", UIComponent)

TeamMatchEntryComponent.messages = {
	[MessageName.SYNC_TEAM_INFO] = {
		"onTeamInfoChanged",
		true
	},
	[MessageName.TEAM_MATCHED_STATUS_CHANGE] = {
		"onTeamMatchedStatusChange",
		true
	},
	[MessageName.TEAM_MATCH_START_TIME_CHANGE] = {
		"refreshTeamMatchStartTime"
	},
	[MessageName.TEAM_ENTER_MEMBER_AGREE_CHANGE] = {
		"onTeamMatchedConFirmChanged",
		true
	},
	[MessageName.TEAM_PUSH_GO_READY_ROOM] = {
		"onGoReadyRoomPush",
		true
	},
	[MessageName.TEAM_MATCH_ENTRY_INTERACTABLE_CHANGE] = {
		"refreshMatchEntryInteractable",
		true
	},
	[MessageName.WORLD_RACE_TRACK_PET_LIST_CHANGED] = {
		"onWorldRacingPrepareChanged",
		true
	},
	[MessageName.WORLD_RACE_SELECTED_BUFF_CHANGED] = {
		"onWorldRacingPrepareChanged",
		true
	},
	[MessageName.TEAM_LEADER_CHANGE] = {
		"onTeamLeaderChanged",
		true
	},
	[MessageName.GRAB_EGG_SEASON_CHANGED] = {
		"onRobEggSeasonChanged",
		true
	}
}

function TeamMatchEntryComponent:findObjects(content, data)
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.btnInvite = objectReference:GetRefValue("btnInvite")
	self.btnMatch = objectReference:GetRefValue("btnMatch")
	self.matchRayBoxRectTransform = objectReference:GetRefValue("matchRayBoxRectTransform")
	self.btnCancel = objectReference:GetRefValue("btnCancel")
	self.countDown = objectReference:GetRefValue("countDown")
	self.teamInviteUWidget = objectReference:GetRefValue("teamInviteUWidget")
	self.teamStateUWidget = objectReference:GetRefValue("teamStateUWidget")
	self.txtTeamMember = objectReference:GetRefValue("txtTeamMember")
	self.btnTeam = objectReference:GetRefValue("btnTeam")
	self.txtTips = objectReference:GetRefValue("txtTips")
	self.txtEnter = objectReference:GetRefValue("txtEnter")
	self.btnExitTeam = objectReference:GetRefValue("btnExitTeam")
	self.txtWaitingUSDFText = objectReference:GetRefValue("txtWaitingUSDFText")
	self.goStraightInUButton = objectReference:GetRefValue("goStraightInUButton")
	self.addTeammatesUButton = objectReference:GetRefValue("addTeammatesUButton")
	self.switchModeHotKeyContent = objectReference:GetRefValue("switchModeHotKeyContent")

	if self.isTeamRoomCtrl then
		self.btnRacingUButton = objectReference:GetRefValue("btnRacingUButton")
		self.racingTxtNameUBaseText = objectReference:GetRefValue("racingTxtNameUBaseText")
	end

	self.txtCancelUText = self.btnCancel.transform:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
end

function TeamMatchEntryComponent:addListener()
	if self.isTeamRoomCtrl then
		function self.btnRacingUButton.luaClick()
			self:openWorldRacingMap()
		end
	end

	function self.btnMatch.luaClick()
		self:onStartClick()
	end

	function self.btnCancel.luaClick()
		self:onCancelMatch()
	end

	function self.btnInvite.luaClick()
		self:onInviteMember()
	end

	if NotNil(self.btnExitTeam) then
		function self.btnExitTeam.luaClick()
			self:onBtnExitTeam()
		end
	end

	if NotNil(self.btnTeam) then
		function self.btnTeam.luaClick()
			pg.global.ui:open(UIConst.UI_ID_TEAM_ROOM)
		end
	end

	if NotNil(self.goStraightInUButton) then
		function self.goStraightInUButton.luaClick()
			self:setSelectedMatchType(self:getPrimaryMatchType())
		end
	end

	if NotNil(self.addTeammatesUButton) then
		function self.addTeammatesUButton.luaClick()
			self:setSelectedMatchType(MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER)
		end
	end

	self.btnCancel.gameObject:SetActiveEx(true)

	if NotNil(self.goStraightInUButton) then
		self.goStraightInUButton:SetGamepadAction(HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest, self.switchModeHotKeyContent.gameObject, function()
			if self.showCheck ~= 1 then
				return false
			end

			local primaryMatchType = self:getPrimaryMatchType()

			if self.selectedMatchType == MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER then
				self.selectedMatchType = primaryMatchType
			else
				self.selectedMatchType = MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER
			end

			self.goStraightInUButton:SetSelected(self.selectedMatchType == primaryMatchType)
			self.addTeammatesUButton:SetSelected(self.selectedMatchType == MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER)

			return false
		end)
	end
end

function TeamMatchEntryComponent:onCtor(info)
	self.dungeonType = info.dungeonType or Const.CUR_DUNGEON_TYPE.Dungeon
	self.isTeamRoomCtrl = self.ctrl and self.ctrl.className == "TeamRoomCtrl"

	local hardLv = info.hardLv or 0

	if info.dungeonType == Const.CUR_DUNGEON_TYPE.Egg and hardLv == 0 then
		hardLv = pg.global.ui.grabEggsMode.model:getSelectedDifLv()
	end

	self.initialDungeonId = info.dungeonId
	self.initialHardLv = hardLv

	self:updateDungeonMatchInfo(info.dungeonId, hardLv)

	self.showCheck = 0
	self.matchInteractable = true
end

function TeamMatchEntryComponent:onTeamLeaderChanged()
	if self.dungeonType == Const.CUR_DUNGEON_TYPE.Dungeon then
		if pg.me:isTeamLeader() then
			pg.me:serverMsg("RPC_CS_CheckTeamMemberCondition", self.initialDungeonId, 0)
		else
			self:refreshMatchTipsState()
		end
	end
end

function TeamMatchEntryComponent:onTeammateCheck(result)
	if self.matchInteractable then
		self.teammateLocked = not result

		self:refreshMatchTipsState()
		self.btnMatch:TryChangePage("button", result and 0 or 4)
	end
end

function TeamMatchEntryComponent:updateDungeonMatchInfo(dungeonId, hardLv, forceUpdate)
	if not self.isTeamRoomCtrl then
		dungeonId = self.initialDungeonId
		hardLv = self.initialHardLv
		forceUpdate = true
	end

	if forceUpdate or dungeonId then
		self.dungeonId = dungeonId
	end

	if hardLv ~= nil then
		self.hardLv = hardLv
	end

	self.dungeonConfig = self.dungeonId and LevelData[self.dungeonId]

	if self.dungeonConfig then
		self.dungeonType = self.dungeonConfig.fb_type or self.dungeonType
	end

	self.matchId = self.dungeonConfig and self.dungeonConfig.matchId
	self.matchCfg = self.matchId and MatchConfigData[self.matchId]
	self.canMatch = self.matchId and self.matchId ~= 0

	if not self.dungeonConfig then
		self.isAutoAddMembers = false
	end
end

function TeamMatchEntryComponent:initView()
	if pg.me:isInTeamDungeonScene() then
		self:hide()

		return
	else
		self:show()
	end

	ClientTextUtils.setText(self.txtCancelUText, pg.getGameString("CANCEL_MATCHING"))
	ClientTextUtils.setText(self.txtWaitingUSDFText, pg.getGameString("MATCHING"))
	self:setBtnName(self.btnInvite, "FAST_TEAM_INVITE")
	self:addListener()
	self:refreshView()
	self:startSeasonEntryTimer()
end

function TeamMatchEntryComponent:isRobEggSeasonEntryClosed()
	return (self.dungeonId == Const.ROB_EGG_SCENE_ID or self.dungeonId == Const.ROB_EGG_SCENE_CLIP_ID) and RobEggSeasonUtils.isEntryClosed()
end

function TeamMatchEntryComponent:isCancelPrepareAction()
	return self:isNeedPreEquipTeamRoomState() and not pg.me:isTeamLeader() and pg.me:isUidPrepare(pg.me.uid)
end

function TeamMatchEntryComponent:getRobEggSeasonEntryClosedText()
	if self:isRobEggSeasonEntryClosed() then
		return RobEggSeasonUtils.getEntryClosedText()
	end
end

function TeamMatchEntryComponent:checkRobEggSeasonEntry()
	if not self:isRobEggSeasonEntryClosed() then
		return true
	end

	local tip

	if self.teammateLocked then
		tip = pg.getGameString("TEMPLE_TEAMMATE_LOCKED_TIPS")
	elseif self:isTeamMemberCountOverflow() then
		tip = pg.getGameString("NUMBER_NOT_READY")
	else
		local disabledTip, seasonClosed = self:getDungeonDisableTip()

		tip = disabledTip or self:getRobEggSeasonEntryClosedText()

		if seasonClosed and self.isTeamRoomCtrl then
			local season = RobEggSeasonUtils.getCurrentSeasonInfo()

			if season and season.closeTime and season.closeTime > 0 then
				tip = pg.getFormatText(pg.getGameString("GRAB_EGG_SEASON_TEAM_ENTRY_CLOSED_TOAST"), math.ceil(season.closeTime / 60))
			end
		end
	end

	pg.global.showBubbleMessageRaw(tip, 3)
	self:refreshSeasonEntryState()

	return false
end

function TeamMatchEntryComponent:refreshSeasonEntryState()
	if self.isTeamRoomCtrl then
		self:refreshTeamRoomFrameMatchState()
	else
		self:refreshMatchModeState(self:getTeamMatchingInfo())
	end
end

function TeamMatchEntryComponent:startSeasonEntryTimer()
	if self.seasonEntryTimer then
		return
	end

	if not self.isTeamRoomCtrl and self.dungeonType ~= Const.CUR_DUNGEON_TYPE.Egg then
		return
	end

	self.lastSeasonEntryClosedText = nil
	self.seasonEntryTimer = self:startTimer(function()
		if not self:checkUIShow() then
			return
		end

		local entryClosedText = self:getRobEggSeasonEntryClosedText()

		if self.lastSeasonEntryClosedText ~= entryClosedText then
			self.lastSeasonEntryClosedText = entryClosedText

			self:refreshSeasonEntryState()
		end
	end, 1, true)
end

function TeamMatchEntryComponent:onShow()
	self:startSeasonEntryTimer()
	self:onRobEggSeasonChanged()
end

function TeamMatchEntryComponent:onRobEggSeasonChanged()
	if not self:checkUIShow() then
		return
	end

	if self.dungeonId ~= Const.ROB_EGG_SCENE_ID and self.dungeonId ~= Const.ROB_EGG_SCENE_CLIP_ID then
		return
	end

	self.lastSeasonEntryClosedText = self:getRobEggSeasonEntryClosedText()

	self:refreshSeasonEntryState()
end

function TeamMatchEntryComponent:onHide()
	if self.seasonEntryTimer then
		self:killTimer(self.seasonEntryTimer)

		self.seasonEntryTimer = nil
	end
end

function TeamMatchEntryComponent:setBtnName(button, name)
	if not button then
		return
	end

	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, pg.getGameString(name))
end

function TeamMatchEntryComponent:getSelectedMatchType()
	return self.selectedMatchType or self:getPrimaryMatchType()
end

function TeamMatchEntryComponent:shouldMatchMembers()
	return self:getSelectedMatchType() ~= MatchConst.MATCH_TEAM_MEMBER_TYPE.DIRECTLY_ENTER
end

function TeamMatchEntryComponent:setSelectedMatchType(matchType)
	if not self:isMatchTypeAvailable(matchType) then
		return
	end

	self.selectedMatchType = matchType

	local prefsKey = self:getMatchTypePrefsKey()

	if prefsKey then
		pg.global.prefsCacheUtils:setInt(prefsKey, matchType, ClientConst.CACHE_TYPE_FLAG.USER)
	end

	self:refreshMatchTypeButtons(false, true)
end

function TeamMatchEntryComponent:getMatchTypePrefsKey()
	if not self.dungeonId then
		return nil
	end

	return string.format("%s_%s", ClientConst.PrefKey.LastTeamMatchType, self.dungeonId)
end

function TeamMatchEntryComponent:getCachedMatchType()
	local prefsKey = self:getMatchTypePrefsKey()

	if not prefsKey then
		return nil
	end

	local matchType = pg.global.prefsCacheUtils:getInt(prefsKey, -1, ClientConst.CACHE_TYPE_FLAG.USER)

	return matchType >= 0 and matchType or nil
end

function TeamMatchEntryComponent:isMatchTypeAvailable(matchType)
	for _, data in ipairs(self.matchTypeOptions or EMPTY_TABLE) do
		if data.matchType == matchType then
			return true
		end
	end

	return false
end

function TeamMatchEntryComponent:hasAICooperate()
	local aiGroupId = self.dungeonConfig and self.dungeonConfig.aiGroupId

	return aiGroupId and (Utils.isTable(aiGroupId) and #aiGroupId > 0 or aiGroupId > 0)
end

function TeamMatchEntryComponent:getPrimaryMatchType()
	return self:hasAICooperate() and MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_BOT_ENTER or MatchConst.MATCH_TEAM_MEMBER_TYPE.DIRECTLY_ENTER
end

function TeamMatchEntryComponent:refreshMatchTypeButtons(inTeamMatching, canOperate)
	if self:isCreateTeamState() then
		self.matchTypeOptions = {}
	end

	inTeamMatching = inTeamMatching == true
	canOperate = canOperate ~= false
	self.matchTypeOptions = self.dungeonConfig and self:getTeamMatchTypeFunc() or {}

	if #self.matchTypeOptions == 0 then
		self.selectedMatchType = nil
		self.defaultMatchType = nil
	end

	if inTeamMatching then
		self.selectedMatchType = pg.me:isMatchPlayer() and MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER or self:getPrimaryMatchType()
	else
		local matchType = self:getCachedMatchType() or self.selectedMatchType or self.defaultMatchType or self:getPrimaryMatchType()

		self.selectedMatchType = self:isMatchTypeAvailable(matchType) and matchType or self.defaultMatchType
	end

	self.showCheck = not self:isWorldRacingTeamRoom() and not self:isCreateTeamState() and #self.matchTypeOptions > 1 and canOperate and not inTeamMatching and (not pg.me:isInTeam() or pg.me:isTeamLeader()) and 1 or 0

	self.rootUComponent:TryChangePage("MateType", self.showCheck)

	local canSelect = self.showCheck == 1 and canOperate and not inTeamMatching
	local primaryMatchType = self:getPrimaryMatchType()

	self:setBtnName(self.goStraightInUButton, self:hasAICooperate() and "MATCH_BOT_ENTER" or "DIRECTLY_ENTER")
	self:setBtnName(self.addTeammatesUButton, "ADDITION_TEAMMATES")

	if NotNil(self.goStraightInUButton) then
		self.goStraightInUButton.interactable = canSelect and self:isMatchTypeAvailable(primaryMatchType)
		self.goStraightInUButton.visualInteractable = self.goStraightInUButton.interactable

		self.goStraightInUButton:SetSelected(self.selectedMatchType == primaryMatchType)
	end

	if NotNil(self.addTeammatesUButton) then
		self.addTeammatesUButton.interactable = canSelect and self:isMatchTypeAvailable(MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER)
		self.addTeammatesUButton.visualInteractable = self.addTeammatesUButton.interactable

		self.addTeammatesUButton:SetSelected(self.selectedMatchType == MatchConst.MATCH_TEAM_MEMBER_TYPE.MATCH_MEMBER_ENTER)
	end
end

function TeamMatchEntryComponent:getAutoAddMembersType()
	return self.matchCfg and self.matchCfg.autoAddMembers or MatchConst.MATCH_ADD_MEM_TYPE.BAN_AUTO_ADD
end

function TeamMatchEntryComponent:refreshMatchModeState(inTeamMatching, canOperate, canStart)
	inTeamMatching = inTeamMatching == true
	canOperate = canOperate ~= false

	local seasonTipClickable

	if canStart == nil then
		canStart, seasonTipClickable = self:canMatchEntryStart(inTeamMatching)
	end

	self.rootUComponent:TryChangePage("MatchLock", inTeamMatching and 1 or 0)
	self.rootUComponent:TryChangePage("MatchState", inTeamMatching and 1 or 0)
	self:refreshWorldRacingEntry()
	self:refreshMatchButtonState(canStart, seasonTipClickable)
	self:refreshMatchTypeButtons(inTeamMatching, canOperate)
	self:refreshMatchTipsState()
end

function TeamMatchEntryComponent:refreshNormalView()
	if self.dungeonConfig == nil then
		return
	end

	self.isAutoAddMembers = false

	local _, maxCount = pg.me:isTeamMemberEnough(self.dungeonId)
	local playerNumMax, playerNumMin

	if self.canMatch then
		self.isAutoAddMembers = self:getAutoAddMembersType() == MatchConst.MATCH_ADD_MEM_TYPE.FORCE_AUTO_ADD
		self.isSingle = false
		playerNumMax = maxCount
		playerNumMin = self.matchCfg.membersCount and self.matchCfg.membersCount[1] or 1

		if self.teamInviteUWidget then
			self.teamInviteUWidget.gameObject:SetActiveEx(not pg.me:isInTeam())
		end

		if self.teamStateUWidget then
			self.teamStateUWidget.gameObject:SetActiveEx(pg.me:isInTeam())
		end
	else
		playerNumMax = self.dungeonConfig.playerNumMax
		playerNumMin = self.dungeonConfig.playerNumMin
		self.isSingle = playerNumMax == 1

		if playerNumMin > 1 then
			if self.teamInviteUWidget then
				self.teamInviteUWidget.gameObject:SetActiveEx(not pg.me:isInTeam())
			end

			if self.teamStateUWidget then
				self.teamStateUWidget.gameObject:SetActiveEx(pg.me:isInTeam())
			end
		else
			if self.teamInviteUWidget then
				self.teamInviteUWidget.gameObject:SetActiveEx(false)
			end

			if self.teamStateUWidget then
				self.teamStateUWidget.gameObject:SetActiveEx(false)
			end
		end
	end

	if pg.me:isInTeam() then
		local isMemberPass = pg.me:isLevelMemberPass(self.dungeonId)
		local txtCount = pg.me:isInTeam() and pg.me:getTeamMemberCount() or 1
		local txtMax = playerNumMax
		local content

		if isMemberPass then
			content = pg.getFormatText(pg.getGameString("TEAM_MEMBERS"), txtCount, txtMax)
		else
			content = pg.getFormatText(pg.getGameString("TEAM_MEMBERS"), string.format("<style=Item_Lack>%d</style>", txtCount), txtMax)
		end

		ClientTextUtils.setText(self.txtTeamMember, content)
	end
end

function TeamMatchEntryComponent:refreshEggView()
	self:refreshNormalView()
end

function TeamMatchEntryComponent:refreshView(dungeonId, hardLv)
	self:updateDungeonMatchInfo(dungeonId, hardLv)
	self:refreshNormalView()

	if self.matchStatus == Const.DUNGEON_CHANGE_STATUS.WaitChange and pg.me:isInTeam() and pg.me:isTeamLeader() and not pg.me:isInMatching() then
		self:onStartClick()

		self.matchStatus = nil
	end

	local inTeamMatching = self:getTeamMatchingInfo()

	self:refreshMatchModeState(inTeamMatching)
	self:onTeamInfoChanged()
	self:refreshTeamMatchStartTime()
end

function TeamMatchEntryComponent:getTeamMatchTypeFunc()
	local ret = {}
	local matchType = MatchConst.MATCH_TEAM_MEMBER_TYPE
	local dungeonConfig = self.dungeonConfig or {}
	local memberCount = pg.me:isInTeam() and pg.me:getTeamMemberCount() or 1
	local playerNumMin = self.matchCfg and self.matchCfg.membersCount and self.matchCfg.membersCount[1] or dungeonConfig.playerNumMin or 1
	local _, playerNumMax = pg.me:isTeamMemberEnough(self.dungeonId)

	playerNumMax = playerNumMax or dungeonConfig.playerNumMax or playerNumMin

	local hasAI = self:hasAICooperate()
	local primaryMatchType = self:getPrimaryMatchType()

	if not self.canMatch then
		ret[#ret + 1] = {
			matchType = primaryMatchType
		}
		self.defaultMatchType = primaryMatchType

		return ret
	end

	local addMembersType = self:getAutoAddMembersType()
	local canMatchMember = addMembersType == MatchConst.MATCH_ADD_MEM_TYPE.AUTO_ADD and memberCount < playerNumMax

	if addMembersType == MatchConst.MATCH_ADD_MEM_TYPE.FORCE_AUTO_ADD then
		ret[#ret + 1] = {
			matchType = matchType.MATCH_MEMBER_ENTER,
			label = pg.getGameString("ADDITION_TEAMMATES")
		}
		self.defaultMatchType = matchType.MATCH_MEMBER_ENTER

		return ret
	end

	if memberCount < playerNumMin and not hasAI then
		if canMatchMember then
			ret[#ret + 1] = {
				matchType = matchType.MATCH_MEMBER_ENTER,
				label = pg.getGameString("ADDITION_TEAMMATES")
			}
		end

		self.defaultMatchType = ret[1] and ret[1].matchType or matchType.DIRECTLY_ENTER

		return ret
	end

	if playerNumMin <= memberCount or hasAI then
		ret[#ret + 1] = {
			matchType = primaryMatchType
		}
	end

	if canMatchMember then
		ret[#ret + 1] = {
			matchType = matchType.MATCH_MEMBER_ENTER
		}
	end

	self.defaultMatchType = #ret > 1 and canMatchMember and matchType.MATCH_MEMBER_ENTER or ret[1] and ret[1].matchType

	return ret
end

function TeamMatchEntryComponent:isCreateTeamState()
	return self.ctrl and self.ctrl.className == "TeamRoomCtrl" and not pg.me:isInTeam()
end

function TeamMatchEntryComponent:isWorldRacingTeamRoom()
	return self.isTeamRoomCtrl and pg.me:isInTeam() and self.dungeonId ~= nil and Utils.isWorldRacingDungeonMultiScene(self.dungeonId)
end

function TeamMatchEntryComponent:refreshWorldRacingEntry()
	if not self.isTeamRoomCtrl then
		return
	end

	local isRacingRoom = self:isWorldRacingTeamRoom()

	self.rootUComponent:TryChangePage("Racing", isRacingRoom and 1 or 0)

	if not isRacingRoom then
		return
	end

	local prepared = ClientActivityUtils.getWorldRacePlayerPrepareLockReason(self.hardLv) == ClientActivityUtils.WORLD_RACE_TRACK_LOCK.NONE

	self.btnRacingUButton:TryChangePage("Colour", prepared and 0 or 1)
	ClientTextUtils.setText(self.racingTxtNameUBaseText, pg.getGameString(prepared and "OPEN_WORLD_RACING_CHANGE_TEAM" or "OPEN_WORLD_RACING_NOT_READY"))
end

function TeamMatchEntryComponent:getWorldRacingTeamRoomStartState()
	local LOCK = ClientActivityUtils.WORLD_RACE_TRACK_LOCK

	if ClientActivityUtils.getWorldRacePlayerPrepareLockReason(self.hardLv) ~= LOCK.NONE then
		return false
	end

	if not pg.me:isTeamLeader() then
		return false, pg.getGameString("OPEN_WORLD_RACING_ONLY_LEADER")
	end

	local lockReason = ClientActivityUtils.getWorldRaceTrackLockReason(self.hardLv, self.dungeonId, false)

	if lockReason ~= LOCK.NONE then
		return false, ClientActivityUtils.getWorldRaceTrackLockTip(lockReason, self.hardLv)
	end

	if self:isTeamMemberCountOverflow() then
		return false, pg.getGameString("NUMBER_NOT_READY")
	end

	return ClientActivityUtils.isWorldRaceTeamReady(self.hardLv)
end

function TeamMatchEntryComponent:openWorldRacingMap()
	if not self:isWorldRacingTeamRoom() then
		return
	end

	local activity = ClientActivityUtils.getWorldRaceActivity()
	local base = activity and activity.activityBase

	if not base or not base:isGoing() then
		pg.global.showBubbleMessage(NoticeDef.ERROR_ACTIVITY_NOT_OPEN)

		return
	end

	pg.global.ui:open(UIConst.UI_ID_WORLD_RACING_MAP, {
		fromTeamRoom = true,
		eventId = base.activityId,
		eventPhase = base.activityPhase,
		mode = WorldRaceDungeonConst.MODE.MULTI,
		trackId = self.hardLv
	})
end

function TeamMatchEntryComponent:onWorldRacingPrepareChanged(trackId)
	if self:isWorldRacingTeamRoom() and (trackId == nil or trackId == self.hardLv) then
		self:refreshTeamRoomFrameMatchState()
	end
end

function TeamMatchEntryComponent:isNeedPreEquipTeamRoomState()
	return self.ctrl and self.ctrl.model and self.ctrl.model.needPreEquip and self.ctrl.model:needPreEquip(self.dungeonConfig) and pg.me:isInTeam()
end

function TeamMatchEntryComponent:getWaitingReadyText()
	return pg.getFormatText(pg.getGameString("WAITING_READY"), pg.me:getPrepareCount(), pg.me:getTeamMemberCount())
end

function TeamMatchEntryComponent:getNeedPreEquipMatchEnterBtnName()
	if not self:isNeedPreEquipTeamRoomState() then
		return nil
	end

	if pg.me:isTeamLeader() then
		return pg.me:isAllPrepare() and pg.getGameString("TEAM_START_CHALLENGE") or self:getWaitingReadyText()
	end

	return pg.getGameString(pg.me:isUidPrepare(pg.me.uid) and "TEAM_CANCEL_READY" or "TEAM_READY")
end

function TeamMatchEntryComponent:refreshMatchEnterBtnName()
	ClientTextUtils.setText(self.txtEnter, self:getMatchEnterBtnName())
end

function TeamMatchEntryComponent:canMatchEntryStart(inTeamMatching)
	if self.extInfo.checkCanStart and not self.extInfo.checkCanStart() then
		return false
	end

	if inTeamMatching then
		return false
	end

	if self:isWorldRacingTeamRoom() then
		return self:getWorldRacingTeamRoomStartState()
	end

	if self:isTeamMemberCountOverflow() then
		return false
	end

	if self.dungeonId and Utils.isWorldRacingDungeonMultiScene(self.dungeonId) and not ClientActivityUtils.isWorldRaceTeamReady(self.hardLv) then
		return false
	end

	local canStart

	if self:isNeedPreEquipTeamRoomState() then
		canStart = self.dungeonConfig ~= nil and (not pg.me:isTeamLeader() or pg.me:isAllPrepare())
	elseif self:isCreateTeamState() then
		return not self:isRobEggSeasonEntryClosed()
	else
		canStart = not self.teammateLocked and self.dungeonConfig ~= nil and (not pg.me:isInTeam() or pg.me:isTeamLeader())
	end

	if canStart and self:isRobEggSeasonEntryClosed() and not self:isCancelPrepareAction() then
		if self.isTeamRoomCtrl and not self.teammateLocked then
			local _, seasonClosed = self:getDungeonDisableTip()

			return false, seasonClosed
		end

		return false
	end

	return canStart
end

function TeamMatchEntryComponent:isSinglePlayerDungeon()
	return self.dungeonConfig ~= nil and self.dungeonConfig.playerNumMax == 1
end

function TeamMatchEntryComponent:getRobEggPvpWarehouseBlockState()
	if not self:isNeedPreEquipTeamRoomState() or not self.ctrl or not self.ctrl.isRobEggPvpWarehouseSpaceInsufficient then
		return false
	end

	local warehouseSpaceInsufficient, bagCheckInfo = self.ctrl:isRobEggPvpWarehouseSpaceInsufficient()
	local isReadyOrStartAction

	if pg.me:isTeamLeader() then
		isReadyOrStartAction = pg.me:isAllPrepare()
	else
		isReadyOrStartAction = not pg.me:isUidPrepare(pg.me.uid)
	end

	return isReadyOrStartAction and warehouseSpaceInsufficient, bagCheckInfo
end

function TeamMatchEntryComponent:refreshMatchButtonState(canStart, seasonTipClickable)
	canStart = canStart == true

	local warehouseBlocked = self:getRobEggPvpWarehouseBlockState()
	local visualInteractable = canStart and not warehouseBlocked

	self.robEggPvpWarehouseBlocked = warehouseBlocked

	self:refreshMatchEnterBtnName()

	local button = self.btnMatch

	button.interactable = canStart or seasonTipClickable == true
	button.visualInteractable = visualInteractable

	button:TryChangePage("button", visualInteractable and 0 or 4)
	self.rootUComponent:TryChangePage("Colour", visualInteractable and 0 or 1)

	if button.interactable and not visualInteractable then
		TimerManager.addNextFrameCb(function()
			if not NotNil(button) or self.btnMatch ~= button or not button.interactable or button.visualInteractable then
				return
			end

			local rayBox = self.matchRayBoxRectTransform

			if NotNil(rayBox) then
				rayBox.gameObject:SetActiveEx(true)
			end
		end)
	end
end

function TeamMatchEntryComponent:isTeamMemberCountOverflow()
	if not self.dungeonConfig or not pg.me:isInTeam() or self:isSinglePlayerDungeon() then
		return false
	end

	local playerNumMax = self.dungeonConfig.playerNumMax

	return playerNumMax ~= nil and playerNumMax < pg.me:getTeamMemberCount()
end

function TeamMatchEntryComponent:getDungeonDisableTip()
	if not self.dungeonConfig then
		return nil
	end

	if self.dungeonId and Utils.isWorldRacingDungeonMultiScene(self.dungeonId) then
		local _, disabledTip = ClientActivityUtils.isWorldRaceTeamReady(self.hardLv)

		return disabledTip
	end

	if self.dungeonType == Const.CUR_DUNGEON_TYPE.Egg and self.dungeonId == ConstData.ROB_EGG_SCENE_ID and pg.global.ui.grabEggsMode and pg.global.ui.grabEggsMode.model then
		local state, reason = pg.global.ui.grabEggsMode.model:checkMatchCondition()

		if not state then
			return reason
		end
	end

	if self.dungeonType == Const.CUR_DUNGEON_TYPE.BOSSRush then
		if not BossRushUtils.checkIsOpen() then
			return BossRushUtils.getNotOpenTips()
		end

		local result, playerName, titleCondition = pg.me:checkLevelConditionTitle()

		if not result then
			return pg.me:getTitleTip(playerName, titleCondition)
		end
	end

	local seasonEntryClosedText = self:getRobEggSeasonEntryClosedText()
	local grabEggModel = pg.global.ui.grabEggsMode and pg.global.ui.grabEggsMode.model

	if seasonEntryClosedText and grabEggModel then
		local canEnter, result = grabEggModel:checkRobEggCanEnter(self.dungeonId, self.hardLv)

		if not canEnter then
			return grabEggModel:getLockTipFinalText(result, self.dungeonId)
		end
	end

	return seasonEntryClosedText, seasonEntryClosedText ~= nil
end

function TeamMatchEntryComponent:refreshMatchTipsState()
	local tip
	local isWarn = true

	if self:isWorldRacingTeamRoom() then
		local _, racingTip = self:getWorldRacingTeamRoomStartState()

		tip = racingTip
	elseif self:isCreateTeamState() then
		tip = nil
		isWarn = false
	elseif pg.me:isInTeam() and pg.me:isTeamLeader() and not self.dungeonConfig then
		tip = pg.getGameString("TEAM_ROOM_NO_TARGET_TIP")
	elseif pg.me:isInTeam() and not pg.me:isTeamLeader() and not self:isNeedPreEquipTeamRoomState() then
		tip = pg.getGameString("TEAM_ROOM_MEMBER_DISABLE_TIP")
	elseif self:isTeamMemberCountOverflow() then
		tip = pg.getGameString("NUMBER_NOT_READY")
	else
		tip = self:getDungeonDisableTip()

		if not tip and self.isAutoAddMembers then
			tip = pg.getGameString("ADDITION_TEAMMATES_AUTO")
			isWarn = false
		end
	end

	if pg.me:isTeamLeader() and self.teammateLocked then
		tip = pg.getGameString("TEMPLE_TEAMMATE_LOCKED_TIPS")
		isWarn = true
	end

	local showTip = tip ~= nil and tip ~= "" and not self:isTeamMatchingState()

	self.txtTips.gameObject:SetActiveEx(showTip)
	ClientTextUtils.setText(self.txtTips, tip or "")

	if showTip and isWarn then
		self.rootUComponent:TryChangePage("Colour", 1)
	else
		self.rootUComponent:TryChangePage("Colour", 0)
	end
end

function TeamMatchEntryComponent:createTeam()
	pg.me:createSingleTeam(0, 0)
end

function TeamMatchEntryComponent:hasEnoughRobEggChaosTicket()
	local isChaosMode = self.dungeonType == Const.CUR_DUNGEON_TYPE.Egg and self.dungeonId == Const.ROB_EGG_SCENE_CLIP_ID and self.hardLv == Const.DungeonDifficultLevel.CHAOS

	if not isChaosMode then
		return true
	end

	local ticketItemId, ticketCost = getChaosTicketConfig()

	if not ticketItemId then
		return true
	end

	return pg.me:getItemCountById(ticketItemId) >= (ticketCost or 0)
end

function TeamMatchEntryComponent:runWithTeamRoomInterceptConfirm(isCaptain, callback)
	if self.ctrl and self.ctrl.runWithInterceptConfirm then
		self.ctrl:runWithInterceptConfirm(isCaptain, callback)

		return
	end

	callback()
end

function TeamMatchEntryComponent:handleNeedPreEquipTeamRoomClick()
	if not self:isNeedPreEquipTeamRoomState() then
		return false
	end

	if self:getTeamMatchingInfo() then
		return true
	end

	if not self.dungeonConfig then
		return true
	end

	if pg.me:isTeamLeader() then
		return not pg.me:isAllPrepare()
	end

	if pg.me:isUidPrepare(pg.me.uid) then
		pg.me:cancelPrepareTeamDungeon()
	else
		if not self:hasEnoughRobEggChaosTicket() then
			pg.global.showBubbleMessageById(NoticeDef.ROB_EGG_LACK_TICKET)

			return true
		end

		if not self:checkRobEggSeasonEntry() then
			return true
		end

		pg.me:prepareTeamDungeon()
	end

	return true
end

function TeamMatchEntryComponent:startPlay()
	if self.dungeonConfig then
		if not self:isSinglePlayerDungeon() and not pg.me:isLevelMemberPass(self.dungeonId) then
			pg.global.showBubbleMessageRaw(pg.getGameString("NUMBER_NOT_READY"))

			return
		end

		if not self:checkRobEggSeasonEntry() then
			return
		end

		pg.me:applyTeamDungeon(self.dungeonId, self.hardLv)
	end
end

function TeamMatchEntryComponent:startEggMatch(matchType)
	local state, reason = pg.global.ui.grabEggsMode.model:checkMatchCondition()

	if not state then
		pg.global.showBubbleMessageRaw(reason, 3)

		return
	end

	if not self:checkRobEggSeasonEntry() then
		return
	end

	local isTeamMemberEnough, count = pg.me:isTeamMemberEnough(self.dungeonId)

	pg.me:startMatch(self.dungeonId, self.hardLv, isTeamMemberEnough and MatchConst.MATCH_TEAM_MEMBER_TYPE.DIRECTLY_ENTER or matchType)
end

function TeamMatchEntryComponent:startNormalMatch(matchType)
	if not pg.me:isLevelMemberPass(self.dungeonId, true) then
		pg.global.showBubbleMessageRaw(pg.getGameString("NUMBER_NOT_READY"))

		return
	end

	if self.dungeonType == Const.CUR_DUNGEON_TYPE.BOSSRush then
		local result, playerName, titleCondition = pg.me:checkLevelConditionTitle()

		if not result then
			pg.global.showBubbleMessageRaw(pg.me:getTitleTip(playerName, titleCondition))

			return
		end
	end

	if not self:checkRobEggSeasonEntry() then
		return
	end

	pg.me:startMatch(self.dungeonId, self.hardLv, matchType)
end

function TeamMatchEntryComponent:tryStartDungeon(matchType)
	self.matchStatus = pg.me:tryStartDungeon(self.dungeonId, self.hardLv)

	if self.matchStatus == Const.DUNGEON_CHANGE_STATUS.PASS then
		self:startMatch(matchType)
	end
end

function TeamMatchEntryComponent:startMatch(matchType)
	matchType = matchType or self:getSelectedMatchType()

	local isTeamMemberEnough, count = pg.me:isTeamMemberEnough(self.dungeonId)
	local isMatch = matchType ~= MatchConst.MATCH_TEAM_MEMBER_TYPE.DIRECTLY_ENTER

	if self.dungeonType == Const.CUR_DUNGEON_TYPE.Egg then
		if self.dungeonId == ConstData.ROB_EGG_SCENE_ID then
			self:startEggMatch(matchType)

			return
		end

		if isMatch and not isTeamMemberEnough then
			self:startNormalMatch(matchType)
		else
			self:startPlay()
		end
	else
		if isTeamMemberEnough or not isMatch then
			self:startPlay()

			return
		end

		self:startNormalMatch(matchType)
	end
end

function TeamMatchEntryComponent:onStartClick(singlePlayerConfirmed)
	if self:isCreateTeamState() then
		self:createTeam()

		return
	end

	if pg.me:isInTeam() and not pg.me:isTeamLeader() then
		pg.global.ui.tips:showTextTip(pg.getGameString("TEAM_ERROR_NOT_TEAM_LEADER"))

		return
	end

	if self:isWorldRacingTeamRoom() then
		if not self:getWorldRacingTeamRoomStartState() then
			self:refreshMatchModeState(false)

			return
		end
	elseif self.dungeonId and Utils.isWorldRacingDungeonMultiScene(self.dungeonId) and not ClientActivityUtils.isWorldRaceTeamReady(self.hardLv) then
		self:refreshMatchModeState(false)

		return
	end

	if pg.me:isInTeam() and lume.getMapLen(pg.me.teamInfo.playerInDungeon) > 0 then
		pg.global.ui.tips:showTextTip(pg.getGameString("TEAM_ERROR_HAS_PLAYER_IN_DUNGEON"))

		return
	end

	if not self:checkRobEggSeasonEntry() then
		return
	end

	self.matchStatus = pg.me:tryStartDungeon(self.dungeonId, self.hardLv)

	if self.matchStatus ~= Const.DUNGEON_CHANGE_STATUS.PASS then
		return
	end

	if not singlePlayerConfirmed and self:isSinglePlayerDungeon() and pg.me:isInTeam() and pg.me:getTeamMemberCount() > 1 then
		pg.global.showConfirmMsgRaw(pg.getGameString("HINT"), pg.getGameString("TEAM_SINGLE_DUNGEON_OVER_MEMBER_CONFIRM"), function()
			self:onStartClick(true)
		end)

		return
	end

	if self.dungeonId and Utils.isWorldRacingDungeonMultiScene(self.dungeonId) then
		pg.game.audio:playEvent(AudioConst.EVENT_WORLD_RACING_START_MATCH)
	end

	local matchType = self:getSelectedMatchType()
	local shouldMatchMembers = self:shouldMatchMembers()

	if not self.canMatch then
		self:startPlay()
	else
		local isTeamMemberEnough, count = pg.me:isTeamMemberEnough(self.dungeonId)

		if not shouldMatchMembers and not isTeamMemberEnough and (self.matchCfg.autoAddMembersPrompt or 0) > 0 then
			pg.global.showConfirmMsgRaw(pg.getGameString("WARNING"), string.format(pg.getGameString("AUTO_ADD_MEMBERS_CHECK"), count), function()
				self:startMatch(MatchConst.MATCH_TEAM_MEMBER_TYPE.DIRECTLY_ENTER)
			end, nil, nil, nil, nil, {
				okBtnDesc = self:getMatchEnterBtnName()
			})
		else
			self:startMatch(matchType)
		end
	end
end

function TeamMatchEntryComponent:onCancelMatch()
	if not pg.me:isInMatching() then
		return
	end

	if pg.me.matchState and pg.me.matchState == Const.PLAYER_MATCH_STATUS.MATCHED then
		pg.global.showBubbleMessageById(11115)

		return
	end

	if Utils.isWorldRacingDungeonMultiScene(pg.me:getMatchDungeonId()) then
		pg.game.audio:playEvent(AudioConst.EVENT_WORLD_RACING_CANCEL_MATCH)
	end

	pg.me:cancelTeamMatching()
end

function TeamMatchEntryComponent:onInviteMember()
	if pg.me:isInTeam() and not pg.me:isTeamLeader() then
		return
	end

	pg.global.ui:open(UIConst.UI_ID_DUNGEON_INVITE, {
		dungeonId = self.dungeonId,
		hardLv = self.hardLv
	})
end

function TeamMatchEntryComponent:onBtnExitTeam()
	pg.global.showConfirmMsgRaw(pg.getGameString("WARNING"), pg.getGameString("EXIT_TEAM_CONFIRM"), function()
		pg.me:leaveTeam()
	end)
end

function TeamMatchEntryComponent:isTeamMatchingState()
	local status = pg.me.matchState

	return status == Const.PLAYER_MATCH_STATUS.MATCH_DUNGEON or status == Const.PLAYER_MATCH_STATUS.MATCH_TEAM
end

function TeamMatchEntryComponent:getTeamMatchingInfo()
	local startTs = Time.secondCache
	local inTeamMatching = false
	local curDungeonId = pg.me:getMatchDungeonId()

	if curDungeonId == self.dungeonId then
		local teamInfo = pg.me:getShowTeamInfo()

		if self.dungeonType == Const.CUR_DUNGEON_TYPE.Egg and teamInfo.hardLv == self.hardLv then
			inTeamMatching = pg.me:isInEggMatching()
			startTs = pg.me.matchStartTime
		else
			inTeamMatching = (pg.me.matchState == Const.PLAYER_MATCH_STATUS.MATCH_DUNGEON or pg.me.matchState == Const.PLAYER_MATCH_STATUS.MATCH_TEAM) and not pg.me:isInEggMatching()
			startTs = pg.me.matchStartTime
		end
	end

	return inTeamMatching, startTs
end

function TeamMatchEntryComponent:onTeamMatchedStatusChange()
	self:refreshTeamRoomFrameMatchState()
	self:refreshTeamMatchStartTime()
end

function TeamMatchEntryComponent:refreshTeamMatchStartTime()
	if pg.me.matchStartTime == 0 then
		self.countDown:Stop()

		return
	end

	self.countDown.positiveTiming = true

	self.countDown:Play(math.max(0, Time.secondCache - pg.me.matchStartTime), 3600)
end

function TeamMatchEntryComponent:getMatchEnterBtnName()
	local needPreEquipBtnName = self:getNeedPreEquipMatchEnterBtnName()

	if needPreEquipBtnName then
		return needPreEquipBtnName
	end

	if self:isCreateTeamState() then
		return pg.getGameString("CREATE_TEAM")
	end

	return pg.getGameString("TEAM_START_CHALLENGE")
end

function TeamMatchEntryComponent:bindTeamRoomFrameStartButton()
	function self.btnMatch.luaClick()
		self:onTeamRoomFrameStartClick()
	end

	self:refreshTeamRoomFrameMatchState()
end

function TeamMatchEntryComponent:onTeamInfoChanged()
	local dungeonId = self.dungeonId
	local hardLv = self.hardLv

	if self.isTeamRoomCtrl then
		dungeonId = self.ctrl:getTeamRoomFrameDungeonId()
		hardLv = self.ctrl:getTeamRoomFrameHardLv()
	end

	if self:isTeamMatchingState() then
		self:updateDungeonMatchInfo(dungeonId, hardLv, true)
		self:refreshNormalView()
		self:refreshMatchModeState(self:getTeamMatchingInfo(), false, false)

		return
	end

	self:refreshTeamRoomFrameMatchEntryState(dungeonId, hardLv)
	self.btnExitTeam.gameObject:SetActiveEx(self.ctrl.className == "TeamRoomCtrl" and pg.me:isInTeam())
end

function TeamMatchEntryComponent:refreshTeamRoomFrameMatchEntryState(dungeonId, hardLv)
	if self:isTeamMatchingState() then
		return
	end

	if hardLv == nil then
		local teamInfo = pg.me:getCurTeamInfo()

		hardLv = teamInfo and teamInfo.hardLv or self.hardLv
	end

	self:updateDungeonMatchInfo(dungeonId, hardLv or 0, true)
	self:refreshNormalView()

	local hasTarget = self.dungeonConfig ~= nil
	local canOperate = hasTarget and (not pg.me:isInTeam() or pg.me:isTeamLeader())

	self:refreshMatchModeState(false, canOperate)
end

function TeamMatchEntryComponent:refreshTeamRoomFrameMatchState()
	if self.isTeamRoomCtrl then
		self:updateDungeonMatchInfo(self.ctrl:getTeamRoomFrameDungeonId(), self.ctrl:getTeamRoomFrameHardLv(), true)
	end

	self:refreshNormalView()

	local hasTarget = self.dungeonConfig ~= nil
	local inTeamMatching = hasTarget and self:isTeamMatchingState()
	local canOperate = hasTarget and (not pg.me:isInTeam() or pg.me:isTeamLeader())

	self:refreshMatchModeState(inTeamMatching, canOperate)
end

function TeamMatchEntryComponent:onTeamRoomFrameStartClick(interceptConfirmed)
	if self:isCreateTeamState() then
		self:createTeam()

		return
	end

	local isCancelPrepare = self:isCancelPrepareAction()

	if self.isTeamRoomCtrl and not isCancelPrepare and (self:getTeamMatchingInfo() or not self:checkRobEggSeasonEntry()) then
		return
	end

	if not interceptConfirmed and not isCancelPrepare then
		self:runWithTeamRoomInterceptConfirm(pg.me:isTeamLeader(), function()
			self:onTeamRoomFrameStartClick(true)
		end)

		return
	end

	if self:handleNeedPreEquipTeamRoomClick() then
		return
	end

	if not self.dungeonConfig then
		return
	end

	if pg.me:isInTeam() and not pg.me:isTeamLeader() then
		return
	end

	local inTeamMatching = self:getTeamMatchingInfo()

	if inTeamMatching then
		return
	end

	self:onStartClick()
end

function TeamMatchEntryComponent:onGoReadyRoomPush()
	local dungeonConfirms = {}

	if pg.me.dungeonMatchStatus == Const.DUNGEON_MATCH_STAGE.AGREE_ENTER then
		local teamId = pg.me:getCurTeamInfo().teamId
		local team = pg.me.matchReadyTeams[teamId]

		dungeonConfirms = team.confirmStatus or {}
	else
		dungeonConfirms = pg.me:getCurTeamInfo().dungeonConfirms or {}
	end

	for uid, status in pairs(dungeonConfirms) do
		if status == Const.TEAM_DUNGEON_CONFIRM.REFUSE then
			self:refreshMatchEntryInteractable(true)

			return
		end
	end

	self:refreshMatchEntryInteractable(false)
end

function TeamMatchEntryComponent:onTeamMatchedConFirmChanged()
	local dungeonConfirms = {}

	if pg.me.dungeonMatchStatus == Const.DUNGEON_MATCH_STAGE.AGREE_ENTER then
		local teamId = pg.me:getCurTeamInfo().teamId
		local team = pg.me.matchReadyTeams[teamId]

		dungeonConfirms = team.confirmStatus or {}
	else
		dungeonConfirms = pg.me:getCurTeamInfo().dungeonConfirms or {}
	end

	for uid, status in pairs(dungeonConfirms) do
		if status == Const.TEAM_DUNGEON_CONFIRM.REFUSE then
			self:refreshMatchEntryInteractable(true)

			return
		end
	end
end

function TeamMatchEntryComponent:refreshMatchEntryInteractable(interactable)
	interactable = interactable == true
	self.matchInteractable = interactable

	if self.gameObject.activeSelf == interactable then
		return
	end

	self.gameObject:SetActiveEx(interactable)
end

return TeamMatchEntryComponent
