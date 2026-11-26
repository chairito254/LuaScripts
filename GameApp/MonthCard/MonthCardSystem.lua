-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\MonthCard\\MonthCardSystem.lua

local Class = require("Core.Framework.Class")
local SystemBase = require("GameApp.Core.SystemBase")
local MonthCardConst = require("GameApp.MonthCard.MonthCardConst")
local MonthCardUtils = require("GameApp.MonthCard.MonthCardUtils")
local MessageName = require("Const.MessageName")
local UIConst = require("Const.UIConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("MonthCardSystem")
local MonthCardSystem = Class.LightClass("MonthCardSystem", SystemBase)

function MonthCardSystem:getMessageBindMap()
	return {
		[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = "activityDayUpdate",
		[MessageName.QUEST_ON_STATE_CHANGE] = "onQuestStateChange"
	}
end

function MonthCardSystem:onCtor()
	return
end

function MonthCardSystem:onInit()
	return
end

function MonthCardSystem:onClear()
	self.dailyClaimInFlight = nil
end

function MonthCardSystem:onDestroy()
	self.dailyClaimInFlight = nil
end

function MonthCardSystem:onLogin()
	self.dailyClaimInFlight = nil
	self.dailyPopupPending = false
	self._dailyPopupShownThisSession = false
end

function MonthCardSystem:onPlayerEnterScene()
	self:tryShowDailyRewardPopup()
end

function MonthCardSystem:activityDayUpdate()
	self.dailyClaimInFlight = nil
	self.dailyPopupPending = false
	self._dailyPopupShownThisSession = false

	self:tryShowDailyRewardPopup()
	self:refreshDailyPopupQueue()
end

function MonthCardSystem:onQuestStateChange(data)
	if MonthCardUtils.isPreorderGuideTriggerMatched(data.questId, data.state) then
		self:tryShowPreorderGuide(false)
	end
end

function MonthCardSystem:requestClaimDailyReward()
	if self.dailyClaimInFlight or MonthCardUtils.getDailyRewardState() ~= MonthCardConst.DAILY_REWARD_STATE.AVAILABLE then
		return
	end

	local request = {}

	self.dailyClaimInFlight = request

	if not pg.me:monthCardReceiveDailyAward(request) then
		self:onDailyRewardClaimed(request, nil)
	end
end

function MonthCardSystem:requestClaimStoredReward()
	if not MonthCardUtils.hasStoredReward() then
		return
	end

	pg.me:monthCardReceiveStoreAward()
end

function MonthCardSystem:tryShowPreorderGuide(isManual)
	if not MonthCardUtils.isPreorderGuideEnabled() then
		return false
	end

	pg.global.ui:open(UIConst.UI_ID_GAME_PREORDER_GUIDE, {
		isManual = isManual ~= false
	})

	return true
end

function MonthCardSystem:reportPreorderWindow(actionType, uiId, isManual)
	LuaUIUtils.sendCustomLog("ui_window", {
		action_type = actionType,
		id = tostring(uiId),
		is_manual = isManual and 1 or 0
	})
end

function MonthCardSystem:openPreorderMonthCard()
	pg.global.ui:open(UIConst.UI_ID_BP_PERMIT, {
		fromPreorderGuide = true
	})
end

function MonthCardSystem:onConnected()
	if self.dailyClaimInFlight then
		self.dailyClaimInFlight = nil

		self:refreshDailyPopupQueue()
	end
end

function MonthCardSystem:onDailyRewardClaimed(request, code)
	if self.dailyClaimInFlight ~= request then
		return
	end

	self.dailyClaimInFlight = nil

	if code == 0 then
		self._dailyPopupShownThisSession = true
		self.dailyPopupPending = true
	end

	self:refreshDailyPopupQueue()
end

function MonthCardSystem:refreshDailyPopupQueue()
	local tips = pg.global.ui.tips

	if tips and tips.dispatcher then
		tips.dispatcher:refreshMonthCardPopup()
	end
end

function MonthCardSystem:tryShowDailyRewardPopup()
	if self._dailyPopupShownThisSession then
		return
	end

	if MonthCardUtils.getDailyRewardState() ~= MonthCardConst.DAILY_REWARD_STATE.AVAILABLE then
		return
	end

	local sceneId = pg.me and pg.me.space and pg.me.space.sceneId

	if MonthCardUtils.isDailyRewardPopupBlockedScene(sceneId) then
		return
	end

	self:requestClaimDailyReward()
end

return MonthCardSystem
