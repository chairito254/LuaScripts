-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrowthGiftSelect\\GrowthGiftSelectModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local Const = require("Common.Const.Const")
local ItemConst = require("Common.Const.ItemConst")
local Utils = require("Common.Utils.Utils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local EventGrowthGiftData = require("Data.event_growth_gitf_data")
local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local DropData = require("Data.drop_data")
local DropGroupData = require("Data.drop_group_data")
local GameEventData = require("Data.game_event_data")
local PetPrototypeData = require("Data.pet_prototype_data")
local PetHatchEggData = require("Data.pet_hatch_egg_data")
local GrowthGiftSelectModel = Class.LightClass("GrowthGiftSelectModel", UIModel)

GrowthGiftSelectModel.FormType = {
	Prismana = 1,
	Normal = 0
}

function GrowthGiftSelectModel:setReplaceInfo(info)
	self.replaceActCfg = info and info.replaceActCfg
	self.replaceActData = info and info.replaceActData
	self.replaceRequest = info and info.replaceRequest
end

function GrowthGiftSelectModel:getActPhase(eventId)
	local eventData = eventId and GameEventData[eventId]

	return eventData and eventData.phase
end

function GrowthGiftSelectModel:getActCfg(eventId)
	if self.replaceActCfg then
		return self.replaceActCfg
	end

	local phase = self:getActPhase(eventId)

	return phase and EventGrowthGiftData[phase]
end

function GrowthGiftSelectModel:getActivityData()
	if self.replaceActData then
		return self.replaceActData
	end

	return ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.GrowthGift)
end

function GrowthGiftSelectModel:requestChooseEgg(eventId, dropId, callback)
	if self.replaceRequest then
		return self.replaceRequest(eventId, dropId, callback)
	end

	return pg.me:reqGrowthGiftChooseEgg(eventId, dropId, callback)
end

function GrowthGiftSelectModel.getRewardPetIdByDropGroupIds(groupIds)
	for _, groupId in ipairs(groupIds or {}) do
		local groupData = DropGroupData[groupId]

		for _, reward in ipairs(groupData or {}) do
			if reward.petId then
				return reward.petId
			end
		end
	end
end

function GrowthGiftSelectModel.getRewardPetIdByDropId(dropId)
	if not dropId then
		return nil
	end

	local rewardList = LuaUIUtils.getRewardItemByDropId(dropId)

	for _, reward in ipairs(rewardList) do
		if reward.petId then
			return reward.petId
		end

		if reward.id and PetPrototypeData[reward.id] then
			return reward.id
		end
	end

	local dropCfg = DropData[dropId]
	local petDrop = dropCfg and dropCfg.petDrop and dropCfg.petDrop[1]

	if petDrop then
		return petDrop[1]
	end

	if dropCfg and dropCfg.dropType == ItemConst.DROP_TYPE_GROUP then
		return GrowthGiftSelectModel.getRewardPetIdByDropGroupIds(dropCfg.dropParam)
	end
end

function GrowthGiftSelectModel:getRewardPetId(dropId)
	if PetHatchEggData[dropId] then
		return GrowthGiftSelectModel.getRewardPetIdByEgg(dropId)
	end

	return GrowthGiftSelectModel.getRewardPetIdByDropId(dropId)
end

function GrowthGiftSelectModel.getRewardPetIdByEgg(eggId)
	local eggCfg = PetHatchEggData[eggId]

	if not eggCfg then
		return nil
	end

	return GrowthGiftSelectModel.getRewardPetIdByDropId(eggCfg.bonusId)
end

function GrowthGiftSelectModel:buildPrototypeEntry(petPrototypeId)
	if not petPrototypeId then
		return nil
	end

	local petId, prismanaPetId
	local protoData = PetPrototypeData[petPrototypeId]

	if protoData and protoData.formId == Const.FormName2Id.rainbow then
		local basePetId = Utils.getBasePetPrototypeId(petPrototypeId)

		prismanaPetId = petPrototypeId
		petId = basePetId > 0 and basePetId or nil
	end

	petId = petId or petPrototypeId

	return {
		listKey = petPrototypeId,
		rewardPetId = petPrototypeId,
		petId = petId,
		prismanaPetId = prismanaPetId,
		hasShine = protoData and protoData.useShinyModel == 1 or false
	}
end

function GrowthGiftSelectModel:buildRewardEntry(dropId)
	local reward = self:buildPrototypeEntry(self:getRewardPetId(dropId))

	if reward then
		reward.dropId = dropId
		reward.listKey = dropId
	end

	return reward
end

function GrowthGiftSelectModel:getRewardList(eventId)
	local actCfg = self:getActCfg(eventId)

	if not actCfg or not actCfg.canSelectPetEggs then
		return {}
	end

	local list = {}

	for _, dropId in ipairs(actCfg.canSelectPetEggs) do
		local reward = self:buildRewardEntry(dropId)

		if reward then
			list[#list + 1] = reward
		end
	end

	return list
end

function GrowthGiftSelectModel:getCollectionList(eventId)
	local actCfg = self:getActCfg(eventId)
	local rainbowPetIdMap = actCfg and actCfg.rainbowPetId

	if not rainbowPetIdMap or not next(rainbowPetIdMap) then
		return self:getRewardList(eventId)
	end

	local petPrototypeIds = {}

	for petPrototypeId, enabled in pairs(rainbowPetIdMap) do
		if enabled ~= 0 then
			petPrototypeIds[#petPrototypeIds + 1] = petPrototypeId
		end
	end

	table.sort(petPrototypeIds)

	local list = {}

	for _, petPrototypeId in ipairs(petPrototypeIds) do
		local pet = self:buildPrototypeEntry(petPrototypeId)

		if pet then
			list[#list + 1] = pet
		end
	end

	return list
end

function GrowthGiftSelectModel:findRewardByDropId(rewardList, dropId)
	if not rewardList or not dropId then
		return nil
	end

	for _, reward in ipairs(rewardList) do
		if reward.dropId == dropId then
			return reward
		end
	end

	return nil
end

function GrowthGiftSelectModel:getReceiveCondId(eventId)
	local actCfg = self:getActCfg(eventId)

	return actCfg and actCfg.canReceiveCond or 0
end

return GrowthGiftSelectModel
