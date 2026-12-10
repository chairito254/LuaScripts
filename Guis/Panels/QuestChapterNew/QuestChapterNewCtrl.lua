-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestChapterNew\\QuestChapterNewCtrl.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local QuestChapterNewCtrl = Class.LightClass("QuestChapterNewCtrl", UICtrl)
local logger = LoggerManager.getLogger("QuestChapterNewCtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local TRACE_ACTION_NAME = "Bind/TrackOpenSpecial"
local TRACE_ACTION_PATH = "Hud/TrackOpenSpecial"

QuestChapterNewCtrl.OPEN_TYPE = {
	START = 0,
	FINISH = 1
}

local AUTO_CLOSE_TIME_START = 6.5
local AUTO_CLOSE_TIME_FINISH = 6
local TRACE_REFRESH_DELAY = 1

function QuestChapterNewCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function QuestChapterNewCtrl:addListener()
	function self.view.btnTraceUButton.luaClick(button, index, data)
		self:onClickTrace()
	end

	local exitBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.rootUComponent.gameObject, "QuestChapterNewCtrl")

	exitBinding.actionPath = "Common/Cancel"
	exitBinding.isVirtual = true

	function exitBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:onClosePanel()
		end
	end

	local traceBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.btnTraceUButton.gameObject, "QuestChapterNewTrace")

	traceBinding.actionPath = TRACE_ACTION_PATH
	traceBinding.isVirtual = true

	function traceBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:onClickTrace()
		end
	end
end

function QuestChapterNewCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if info ~= nil then
		self.chapterId = info.chapterId
		self.openType = info.openType or self.OPEN_TYPE.START
		self.showTrace = info.showTrace or false
		self.traceSectionId = info.traceSectionId
		self.showReward = info.showReward or false
		self.rewardSectionId = info.rewardSectionId
		self.closeCallback = info.closeCallback
	end

	self.hasClickedTrace = false

	if self:showPanel() then
		self:startAutoCloseTimer()
	end
end

function QuestChapterNewCtrl:startAutoCloseTimer()
	local autoCloseTime = self.openType == self.OPEN_TYPE.START and AUTO_CLOSE_TIME_START or AUTO_CLOSE_TIME_FINISH

	self:killTimer(self.autoCloseTimer)

	self.autoCloseTimer = self:startTimer(function()
		self.autoCloseTimer = nil

		self:onClosePanel()
	end, autoCloseTime)
end

function QuestChapterNewCtrl:showPanel()
	local chapterConfig = self.model:getChapterInfo(self.chapterId)

	if chapterConfig == nil then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("找不到对应的章节信息 chapterId = %s", tostring(self.chapterId))
		end

		self:dismiss()

		return false
	end

	self.view.rootUComponent:TryChangePage("TaskType", self.model:getChapterTaskType(self.chapterId))
	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString(self.openType == self.OPEN_TYPE.START and "QUEST_CHAPTER_OPEN" or "QUEST_CHAPTER_FINISH"))
	ClientTextUtils.setText(self.view.textNameUSDFText, pg.getLocalizationText(chapterConfig.chapterName))

	local catalog = self.model:getCatalogInfo(self.chapterId)

	ClientTextUtils.setText(self.view.textChapterUSDFText, catalog and pg.getLocalizationText(catalog.chapterTypeName) or "")

	if self.openType == self.OPEN_TYPE.START then
		self:setChapterStart(chapterConfig)
	else
		self:setChapterFinish(chapterConfig)
	end

	return true
end

function QuestChapterNewCtrl:setChapterStart(chapterConfig)
	self:setRewardVisible(false)
	self:playAniEvent(CS.XGUI.EInvokeTime.Custom1)
	pg.game.audio:triggerEvent("SFX_UI_Quest_ChapterStart")

	self.traceQuestId = self.showTrace and self.model:getSectionTraceQuestId(self.chapterId, self.traceSectionId) or nil

	if self.traceQuestId == nil then
		if self.showTrace and LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("开章配了显示快速追踪但取不到幕任务 chapterId = %s, sectionId = %s", tostring(self.chapterId), tostring(self.traceSectionId))
		end

		self:setTraceVisible(false)

		return
	end

	self:setTraceVisible(true)
	self:refreshTraceState()
end

function QuestChapterNewCtrl:setChapterFinish(chapterConfig)
	self:setTraceVisible(false)
	self:playAniEvent(CS.XGUI.EInvokeTime.Custom2)
	pg.game.audio:triggerEvent("SFX_UI_Quest_ChapterEnd")

	if not self.showReward then
		self:setRewardVisible(false)

		return
	end

	local rewardItems = self.model:getSectionRewardItems(self.chapterId, self.rewardSectionId)

	if #rewardItems == 0 then
		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("结章配了显示任务奖励但取不到奖励 chapterId = %s, sectionId = %s", tostring(self.chapterId), tostring(self.rewardSectionId))
		end

		self:setRewardVisible(false)

		return
	end

	self:setRewardVisible(true)

	function self.view.listRewardUList.luaRenderItem(button, index, data)
		button.templateKey = "normal"

		LuaUIUtils.renderRewards(button, index, data)
	end

	self.view.listRewardUList:SetList(rewardItems)
end

function QuestChapterNewCtrl:setTraceVisible(visible)
	self.view.btnTraceUButton:SetActive(visible)
	self.view.iconUImage:SetActive(visible)
	self.view.txtNameUSDFText:SetActive(visible)
	self.view.textTrackedUSDFText:SetActive(visible)
end

function QuestChapterNewCtrl:setRewardVisible(visible)
	self.view.listRewardUList:SetActive(visible)
end

function QuestChapterNewCtrl:playAniEvent(invokeTime)
	if self.view == nil or self.view.rootUComponent == nil then
		return
	end

	self.view.rootUComponent:InvokeCallback(invokeTime)
end

function QuestChapterNewCtrl:onClickTrace()
	if self.traceQuestId == nil or self.traceQuestId <= 0 then
		return
	end

	if self.hasClickedTrace then
		return
	end

	self.hasClickedTrace = true

	self.view.textTrackedUSDFText:SetActive(true)

	self.view.textTrackedUSDFText.renderOpacity = 0

	self.view.btnTraceUComponent:InvokeCallback(CS.XGUI.EInvokeTime.Click)
	QuestUtils.traceQuestWithoutNav(self.traceQuestId, true)
	self:killTimer(self.refreshTraceTimer)

	self.refreshTraceTimer = self:startTimer(function()
		self.refreshTraceTimer = nil

		self:refreshTraceState()
	end, TRACE_REFRESH_DELAY)
end

function QuestChapterNewCtrl:refreshTraceState()
	local isTracing = self.hasClickedTrace or QuestUtils.isCurQuestTracing(self.traceQuestId)

	ClientTextUtils.setText(self.view.textTrackedUSDFText, pg.getGameString("QUEST_CHAPTER_TRACKED"))
	self.view.textTrackedUSDFText:SetActive(isTracing)

	self.view.textTrackedUSDFText.renderOpacity = isTracing and 1 or 0

	self.view.txtNameUSDFText:SetActive(not isTracing)
	self.view.iconUImage:SetActive(not isTracing)

	if isTracing then
		return
	end

	ClientTextUtils.setText(self.view.txtNameUSDFText, pg.getGameString("QUEST_CHAPTER_TRACK"))
end

function QuestChapterNewCtrl:getTraceKeyText()
	if not pg.global.ui:runPlatformByPC() or pg.game.input:isUsingGamepad() then
		return nil
	end

	local path = pg.game.input.keyboardHotkeyManager:GetActionPath(TRACE_ACTION_NAME)

	if path == nil or path == "" then
		return nil
	end

	local key = path:match("([^/]+)$")

	if key == nil or key == "" then
		return nil
	end

	return (key:gsub("^%l", string.upper))
end

function QuestChapterNewCtrl:onClosePanel()
	self:killTimer(self.autoCloseTimer)

	self.autoCloseTimer = nil

	self:killTimer(self.refreshTraceTimer)

	self.refreshTraceTimer = nil

	self:dismiss()

	if self.closeCallback then
		self.closeCallback()
	end
end

function QuestChapterNewCtrl:onHide()
	self:killTimer(self.autoCloseTimer)

	self.autoCloseTimer = nil

	self:killTimer(self.refreshTraceTimer)

	self.refreshTraceTimer = nil
end

function QuestChapterNewCtrl:onDestroy()
	self:killTimer(self.autoCloseTimer)

	self.autoCloseTimer = nil

	self:killTimer(self.refreshTraceTimer)

	self.refreshTraceTimer = nil

	UICtrl.onDestroy(self)
end

return QuestChapterNewCtrl
