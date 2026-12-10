-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestCutrain\\QuestCutrainCtrl.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local QuestCutrainCtrl = Class.LightClass("QuestCutrainCtrl", UICtrl)
local logger = LoggerManager.getLogger("QuestCutrainCtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local QuestConst = require("Common.Const.QuestConst")
local QuestCutrainModel = require("Guis.Panels.QuestCutrain.QuestCutrainModel")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local TimerManager = require("Core.Timer.TimerManager")

QuestCutrainCtrl.modelClz = QuestCutrainModel

local AUTO_CLOSE_TIME = 6.5
local TYPE_PAGE = {
	TEXT = 0,
	REWARD = 1
}
local AUDIO_EVENT_ACT_END = "SFX_UI_Quest_ActEnd"

function QuestCutrainCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function QuestCutrainCtrl:addListener()
	local exitBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.rootUComponent.gameObject, "QuestCutrainCtrl")

	exitBinding.actionPath = "Common/Cancel"
	exitBinding.isVirtual = true

	function exitBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:onClosePanel()
		end
	end
end

function QuestCutrainCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if info ~= nil then
		self.questId = info.questId
		self.showReward = info.showReward or false
		self.closeCallback = info.closeCallback
	end

	if self:showPanel() then
		self:startAutoCloseTimer()
	end
end

function QuestCutrainCtrl:startAutoCloseTimer()
	self:stopAutoCloseTimer()

	self.autoCloseTimerId = TimerManager.addTimer(AUTO_CLOSE_TIME, function()
		self.autoCloseTimerId = nil

		self:onClosePanel()
	end)
end

function QuestCutrainCtrl:stopAutoCloseTimer()
	if self.autoCloseTimerId ~= nil then
		TimerManager.removeTimer(self.autoCloseTimerId)

		self.autoCloseTimerId = nil
	end
end

function QuestCutrainCtrl:showPanel()
	local chapterId, sectionId = self.model:getChapterSectionId(self.questId)
	local sectionConfig = chapterId and self.model:getSectionInfo(chapterId, sectionId) or nil

	if sectionConfig == nil then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			logger:error("找不到任务所属的幕信息 questId = %s", tostring(self.questId))
		end

		self:dismiss()

		return false
	end

	self.chapterId = chapterId
	self.sectionId = sectionId

	local catalog = self.model:getCatalogInfo(chapterId)

	ClientTextUtils.setText(self.view.textChapterUSDFText, catalog and pg.getLocalizationText(catalog.chapterTypeName) or "")
	ClientTextUtils.setText(self.view.textTtileUSDFText, sectionConfig.sectionName and pg.getLocalizationText(sectionConfig.sectionName) or "")
	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString("QUEST_CHAPTER_FINISH"))

	if self.view.textTimeUSDFText and catalog then
		local state, color = self:getMainTypeStateAndColor(catalog.mainType)

		ClientTextUtils.setText(self.view.textTimeUSDFText, QuestUtils.getTimeIcon(color))
	end

	local taskType = QuestUtils.getCurSideQuestShowType(sectionConfig.questGroupId or self.questId)

	self.view.rootUComponent:TryChangePage("TaskType", taskType.taskType)
	self:setReward()
	pg.game.audio:triggerEvent(AUDIO_EVENT_ACT_END)

	return true
end

function QuestCutrainCtrl:getMainTypeStateAndColor(mainType)
	if mainType == QuestConst.MainType.Story then
		return 0, QuestConst.NUMBER_COLOR.YELLOW
	elseif mainType == QuestConst.MainType.Quest then
		return 1, QuestConst.NUMBER_COLOR.BLUE
	elseif mainType == QuestConst.MainType.Adventure then
		return 2, QuestConst.NUMBER_COLOR.GREEN
	elseif mainType == QuestConst.MainType.Clue then
		return 1, QuestConst.NUMBER_COLOR.BLUE
	end

	return 0, QuestConst.NUMBER_COLOR.YELLOW
end

function QuestCutrainCtrl:setReward()
	if not self.showReward then
		self:setRewardVisible(false)

		return
	end

	local rewardItems = self.model:getSectionRewardItems(self.chapterId, self.sectionId)

	if #rewardItems == 0 then
		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("结幕勾选了显示奖励但取不到奖励 questId = %s, chapterId = %s, sectionId = %s", tostring(self.questId), tostring(self.chapterId), tostring(self.sectionId))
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

function QuestCutrainCtrl:setRewardVisible(visible)
	self.view.rootUComponent:TryChangePage("Type", visible and TYPE_PAGE.REWARD or TYPE_PAGE.TEXT)
	self.view.listRewardUList:SetActive(visible)
end

function QuestCutrainCtrl:onClosePanel()
	self:stopAutoCloseTimer()
	self:dismiss()

	if self.closeCallback then
		self.closeCallback()
	end
end

function QuestCutrainCtrl:onHide()
	self:stopAutoCloseTimer()
end

function QuestCutrainCtrl:onDestroy()
	self:stopAutoCloseTimer()
	UICtrl.onDestroy(self)
end

return QuestCutrainCtrl
