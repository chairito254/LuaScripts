-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\QuestSectionAcceptItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local Time = require("Core.Common.Time")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local QuestSectionAcceptItem = Class.LightClass("QuestSectionAcceptItem", BaseQueueItem)
local DEFAULT_DURATION = 3
local AUDIO_EVENT_TASK_GET = "SFX_UI_Quest_TaskGet"

function QuestSectionAcceptItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function QuestSectionAcceptItem:onUpdate()
	self:tryPopupItem()
	self:refreshRemainTime()
end

function QuestSectionAcceptItem:tryPopupItem()
	if self:isQueueEmpty() or self:isReachTheLimit() then
		return
	end

	local data = self:dequeue()

	data.endTime = Time.realSecondCache + (data.duration or DEFAULT_DURATION)

	self:addRunItem(data)
	self:initUContainer(data)
end

function QuestSectionAcceptItem:onClearRunningList(force)
	self:clearRecycleRunningList(force)
end

function QuestSectionAcceptItem:refreshRemainTime()
	if not self:isRunning() then
		return
	end

	local data = self.runList[1]

	if Time.realSecondCache < data.endTime then
		return
	end

	self:recycleToast(data)
end

function QuestSectionAcceptItem:initUContainer(data)
	if not self.uContainer:CheckURLLoaded() then
		self.uContainer:LoadDefaultUrlManually(self:guardRunCallback(data, function(loadedItem)
			if IsNil(loadedItem) or self.uContainer.content ~= loadedItem then
				return
			end

			if data.removing or not self:isRunning() then
				return
			end

			self:renderItem(loadedItem, data)
		end))
	else
		self:renderItem(self.uContainer.content, data)
	end
end

function QuestSectionAcceptItem:renderItem(item, data)
	if IsNil(item) then
		return
	end

	local objectReference = item.transform:GetComponent("ObjectReference")
	local rootUComponent = objectReference:GetRefValue("rootUComponent")
	local textUSDFText = objectReference:GetRefValue("textUSDFText")
	local text1USDFText = objectReference:GetRefValue("text1USDFText")

	ClientTextUtils.setText(textUSDFText, pg.getGameString("QUEST_CHAPTER_ACCEPT"))
	ClientTextUtils.setText(text1USDFText, QuestUtils.getCurtainQuestName(data.questId))

	if NotNil(rootUComponent) then
		local taskType = QuestUtils.getTaskType(data.questId)

		rootUComponent:TryChangePage("TaskType", taskType.taskType)
	end

	pg.game.audio:triggerEvent(AUDIO_EVENT_TASK_GET)
end

function QuestSectionAcceptItem:hideById(id)
	local data = self:firstRunItem()

	if data and data.questId == id then
		self:recycleToast(data, true)
	end

	for i = #self.dataQueue, 1, -1 do
		if self.dataQueue[i].questId == id then
			table.remove(self.dataQueue, i)
		end
	end
end

function QuestSectionAcceptItem:onSceneUnload()
	self:clearRunningList()
end

return QuestSectionAcceptItem
