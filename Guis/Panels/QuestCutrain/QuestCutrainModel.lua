-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\QuestCutrain\\QuestCutrainModel.lua

local UIModel = require("Guis.UIModel")
local Class = require("Core.Framework.Class")
local QuestCutrainModel = Class.LightClass("QuestCutrainModel", UIModel)
local QuestMainData = require("Data.quest_main")
local QuestChapterData = require("Data.quest_chapter")
local QuestCatalogData = require("Data.quest_catalog")
local QuestUtils = require("GameApp.Quest.QuestUtils")

function QuestCutrainModel:getChapterSectionId(questId)
	local chapterId, sectionId = QuestUtils.getQuestGroupChapterInfo(questId)

	if chapterId == nil or chapterId == 0 or sectionId == nil or sectionId == 0 then
		return nil, nil
	end

	return chapterId, sectionId
end

function QuestCutrainModel:getSectionInfo(chapterId, sectionId)
	local sections = QuestMainData[chapterId]

	return sections and sections[sectionId] or nil
end

function QuestCutrainModel:getCatalogInfo(chapterId)
	local chapterConfig = QuestChapterData[chapterId]

	if chapterConfig == nil or chapterConfig.listId == nil then
		return nil
	end

	return QuestCatalogData[chapterConfig.listId]
end

function QuestCutrainModel:getSectionRewardItems(chapterId, sectionId)
	local sectionConfig = self:getSectionInfo(chapterId, sectionId)
	local questGroupId = sectionConfig and sectionConfig.questGroupId or nil

	if questGroupId == nil or questGroupId <= 0 then
		return {}
	end

	return QuestUtils.getQuestMarkRewardTable(questGroupId)
end

return QuestCutrainModel
