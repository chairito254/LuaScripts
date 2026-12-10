-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarFacePresetSaving\\AvatarFacePresetSavingModel.lua

local Class = require("Core.Framework.Class")
local UIModel = require("Guis.UIModel")
local ItemUtils = require("Common.Utils.ItemUtils")
local AvatarFacePresetSavingModel = Class.LightClass("AvatarFacePresetSavingModel", UIModel)

function AvatarFacePresetSavingModel:setInfo(info)
	self.info = info or {}
	self.saveType = self.info.defaultSaveType == 2 and 2 or 1
	self.showSlots = self.info.showSlots == true
	self.selectedSlotId = nil
end

function AvatarFacePresetSavingModel:setSaveType(saveType)
	if saveType ~= 1 and saveType ~= 2 then
		return false
	end

	self.saveType = saveType

	return true
end

function AvatarFacePresetSavingModel:selectSlot(slotId)
	self.selectedSlotId = slotId
end

function AvatarFacePresetSavingModel:clearSelectedSlot()
	self.selectedSlotId = nil
end

function AvatarFacePresetSavingModel:getPrepared()
	local info = self.info or {}

	if info.getPrepared then
		return info.getPrepared(self.saveType)
	end

	local prepared = info.plans and info.plans[self.saveType]

	return prepared, info.errors and info.errors[self.saveType]
end

function AvatarFacePresetSavingModel:getSlots()
	local info = self.info or {}
	local slots, err

	if info.getSlots then
		slots, err = info.getSlots(self.saveType)
		slots = slots or {
			total = 0,
			used = 0,
			full = false,
			items = {}
		}
	else
		slots = {
			total = 0,
			used = 0,
			full = false,
			items = {}
		}
	end

	for _, item in ipairs(slots.items or {}) do
		item.isSelected = item.unlocked == true and self.selectedSlotId == item.slotId
	end

	return slots, err
end

function AvatarFacePresetSavingModel:getSelectedSlot()
	if not self.selectedSlotId then
		return nil
	end

	local slots = self:getSlots()

	for _, item in ipairs(slots.items or {}) do
		if item.slotId == self.selectedSlotId then
			if item.unlocked then
				return item
			end

			break
		end
	end

	self.selectedSlotId = nil

	return nil
end

function AvatarFacePresetSavingModel:prepareSlot(slotId)
	local info = self.info or {}

	if info.prepareSlot then
		return info.prepareSlot(self.saveType, slotId)
	end

	return nil, "invalid_preset_context"
end

function AvatarFacePresetSavingModel:getConsumeList()
	local info = self.info or {}
	local prepared = info.plans and info.plans[self.saveType] or info.drafts and info.drafts[self.saveType]
	local list = {}

	if prepared then
		for itemId, count in pairs(prepared.costs or {}) do
			if count > 0 then
				list[#list + 1] = {
					id = itemId,
					num = count,
					owned = pg.me == prepared.player and ItemUtils.getItemCountById(pg.me, itemId) or 0
				}
			end
		end
	end

	table.sort(list, function(left, right)
		return left.id < right.id
	end)

	return list
end

function AvatarFacePresetSavingModel:clear()
	self.info = nil
	self.saveType = nil
	self.showSlots = nil
	self.selectedSlotId = nil
end

return AvatarFacePresetSavingModel
