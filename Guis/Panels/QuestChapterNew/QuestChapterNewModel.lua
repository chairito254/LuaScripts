-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestChapterNew\\QuestChapterNewModel.lua

local UIModel = require("Guis.UIModel")
local Class = require("Core.Framework.Class")
local QuestChapterNewModel = Class.LightClass("QuestChapterNewModel", UIModel)
local QuestChapterData = require("Data.quest_chapter")
local QuestMainData = require("Data.quest_main")
local QuestCatalogData = require("Data.quest_catalog")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local QuestConst = require("Common.Const.QuestConst")

function QuestChapterNewModel:getChapterInfo(chapterId)
	return QuestChapterData[chapterId]
end

function QuestChapterNewModel:getSectionInfo(chapterId, sectionId)
	local sections = QuestMainData[chapterId]

	return sections and sections[sectionId] or nil
end

function QuestChapterNewModel:getCatalogInfo(chapterId)
	local chapterConfig = self:getChapterInfo(chapterId)

	if chapterConfig == nil or chapterConfig.listId == nil then
		return nil
	end

	return QuestCatalogData[chapterConfig.listId]
end

function QuestChapterNewModel:getSortedSections(chapterId)
	local sections = QuestMainData[chapterId]

	if sections == nil then
		return nil
	end

	local list = {}

	for sectionId, config in pairs(sections) do
		list[#list + 1] = {
			sectionId = sectionId,
			config = config
		}
	end

	if #list == 0 then
		return nil
	end

	table.sort(list, function(a, b)
		local sortA = a.config and a.config.sort or 0
		local sortB = b.config and b.config.sort or 0

		if sortA ~= sortB then
			return sortA < sortB
		end

		return a.sectionId < b.sectionId
	end)

	return list
end

function QuestChapterNewModel:getChapterShowQuestId(chapterId, sectionId)
	if sectionId ~= nil then
		local questId = self:getSectionTraceQuestId(chapterId, sectionId)

		if questId ~= nil then
			return questId
		end
	end

	local list = self:getSortedSections(chapterId)

	for _, item in ipairs(list or {}) do
		local questId = item.config and item.config.questGroupId

		if questId ~= nil and questId > 0 then
			return questId
		end
	end

	return nil
end

function QuestChapterNewModel:getQuestGroupTaskType(questId)
	if questId == nil or questId <= 0 then
		return nil
	end

	local showType = QuestUtils.getTaskType(questId)

	return showType and showType.taskType or nil
end

function QuestChapterNewModel:getChapterTaskType(chapterId, sectionId)
	local questId = self:getChapterShowQuestId(chapterId, sectionId)
	local taskType = self:getQuestGroupTaskType(questId)

	if taskType ~= nil then
		return taskType
	end

	local catalog = self:getCatalogInfo(chapterId)

	taskType = catalog and tonumber(catalog.taskType) or nil

	return taskType or QuestConst.QUEST_PAGE_STYLE.YELLOW
end

function QuestChapterNewModel:getSectionTraceQuestId(chapterId, sectionId)
	local sectionConfig = self:getSectionInfo(chapterId, sectionId)

	if sectionConfig == nil then
		return nil
	end

	local questGroupId = sectionConfig.questGroupId

	if questGroupId == nil or questGroupId <= 0 then
		return nil
	end

	return questGroupId
end

function QuestChapterNewModel:getSectionRewardItems(chapterId, sectionId)
	local questGroupId = self:getSectionTraceQuestId(chapterId, sectionId)

	if questGroupId == nil then
		return {}
	end

	return QuestUtils.getQuestMarkRewardTable(questGroupId)
end

return QuestChapterNewModel
