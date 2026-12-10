-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarAndbook\\AvatarAndbookModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local RedDotConst = require("Const.RedDotConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemData = require("Data.item_data")
local PetData = require("Data.pet_data")
local StyleCollectionData = require("Data.style_collection_data")
local AvatarAndbookModel = Class.LightClass("AvatarAndbookModel", UIModel)

AvatarAndbookModel.ENTRY_ENABLED = false

function AvatarAndbookModel:getFashionScore()
	return pg.me and pg.me.fashionScore or 0
end

function AvatarAndbookModel:hasReceivedLevel(level)
	local activatedLevels = pg.me and pg.me.fashionCollectionActivatedLevels

	return activatedLevels ~= nil and activatedLevels[level] == true
end

function AvatarAndbookModel:canReceiveLevel(level)
	local config = StyleCollectionData[level]

	return pg.me ~= nil and config ~= nil and self:getFashionScore() >= config.needNum and not self:hasReceivedLevel(level)
end

function AvatarAndbookModel:getEntryRedDotStyle()
	if not self.ENTRY_ENABLED then
		return RedDotConst.RedDotStyle.NONE
	end

	for level, config in pairs(StyleCollectionData) do
		if (config.awardId or 0) > 0 and self:canReceiveLevel(level) then
			return RedDotConst.RedDotStyle.REWARD
		end
	end

	return RedDotConst.RedDotStyle.NONE
end

function AvatarAndbookModel:getLevelIds()
	local levelIds = {}

	for level in pairs(StyleCollectionData) do
		levelIds[#levelIds + 1] = level
	end

	table.sort(levelIds)

	return levelIds
end

function AvatarAndbookModel:getLevelDescription(config)
	if not config.text then
		return ""
	end

	local params = config.addNum or {}

	if type(params) ~= "table" then
		params = {
			params
		}
	end

	return pg.getLocalizationText(config.text, unpack(params))
end

function AvatarAndbookModel:getRewardData(awardId)
	if not awardId or awardId <= 0 then
		return nil
	end

	local rewards = LuaUIUtils.getRewardItemByDropId(awardId)
	local reward = rewards[1]

	if not reward then
		return nil
	end

	local iconUrl, quality

	if reward.type == 1 then
		local petConfig = PetData[reward.petId]

		iconUrl = petConfig and LuaUIUtils.getPetIcon(petConfig.iconName, LuaUIUtils.PET_ICON, reward.label) or ""
		quality = reward.label or 0
	else
		local itemConfig = ItemData[reward.id]

		iconUrl = reward.iconUrl or LuaUIUtils.getIconByItemId(reward.id, nil, true)
		quality = itemConfig and itemConfig.quality or 0
	end

	return {
		iconUrl = iconUrl,
		quality = quality,
		num = reward.num or 1,
		tipData = reward
	}
end

function AvatarAndbookModel:getViewData()
	local levelIds = self:getLevelIds()
	local score = self:getFashionScore()
	local level = 0
	local currentIndex = 0
	local currentThreshold = 0
	local nextThreshold

	for index, levelId in ipairs(levelIds) do
		local config = StyleCollectionData[levelId]

		if score >= config.needNum then
			level = levelId
			currentIndex = index
			currentThreshold = config.needNum
		else
			nextThreshold = config.needNum

			break
		end
	end

	local progress = #levelIds > 0 and 1 or 0
	local remaining = 0

	if nextThreshold then
		remaining = math.max(0, nextThreshold - score)

		local interval = nextThreshold - currentThreshold

		progress = interval > 0 and math.min(1, math.max(0, (score - currentThreshold) / interval)) or 0
	end

	local title = pg.getGameString("AVATAR_ANDBOOK_LEVEL")
	local tips = nextThreshold and ClientTextUtils.getFormatText(pg.getGameString("AVATAR_ANDBOOK_DES_1"), remaining) or ""
	local levels = {}

	for _, levelId in ipairs(levelIds) do
		local config = StyleCollectionData[levelId]

		levels[#levels + 1] = {
			level = levelId,
			needNum = config.needNum,
			title = title,
			description = self:getLevelDescription(config),
			isCurrent = levelId == level,
			hasReward = (config.awardId or 0) > 0,
			hasReceived = self:hasReceivedLevel(levelId),
			canReceive = (config.awardId or 0) > 0 and self:canReceiveLevel(levelId),
			reward = self:getRewardData(config.awardId)
		}
	end

	return {
		title = title,
		score = score,
		level = level,
		progress = progress,
		tips = tips,
		description = pg.getGameString("AVATAR_ANDBOOK_DES_2"),
		levels = levels,
		initialIndex = math.max(0, currentIndex - 1)
	}
end

return AvatarAndbookModel
