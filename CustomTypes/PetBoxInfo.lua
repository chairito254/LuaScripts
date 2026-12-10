-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\PetBoxInfo.lua

local CustomDict = require("Core.PropertySync.CustomDict")
local Utils = require("Common.Utils.Utils")
local ClientTextUtils = Utils.checkClient() and require("Utils.ClientTextUtils")
local class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local PetBoxInfo = class.LiteClass("PetBoxInfo", CustomDict)

function PetBoxInfo:m_setCustomNameForDisplay(name)
	self:rawset("_rawCustomName", name)

	self._properties.customName = ClientTextUtils.removeRichText(name)

	return self._properties.customName
end

function PetBoxInfo:init(dict)
	local result = PetBoxInfo.super.init(self, dict)

	if ClientTextUtils then
		self:m_setCustomNameForDisplay(self.customName)
	end

	return result
end

function PetBoxInfo:roinit(name, value, owner, parent, fixed, aoiscopeForLazy)
	PetBoxInfo.super.roinit(self, name, value, owner, parent, fixed, aoiscopeForLazy)

	if ClientTextUtils and value.__bin_data == nil then
		self:m_setCustomNameForDisplay(self.customName)
	end
end

function PetBoxInfo:rochange(value)
	PetBoxInfo.super.rochange(self, value)

	if ClientTextUtils and value.customName ~= nil then
		self:m_setCustomNameForDisplay(value.customName)
	end
end

function PetBoxInfo:isManualLocked()
	return self.locked
end

function PetBoxInfo:isTempLocked()
	return self.tempStatus == Const.BOX_TEMP_LOCKED
end

function PetBoxInfo:isNeedUnlock()
	return self.tempStatus == Const.BOX_UNUSE_LOCKED
end

function PetBoxInfo:canManualMove()
	return not self:isTempLocked() and not self:isNeedUnlock()
end

function PetBoxInfo:isLocked()
	return self.locked or self.tempStatus == Const.BOX_TEMP_LOCKED or self.tempStatus == Const.BOX_UNUSE_LOCKED
end

function PetBoxInfo:addPet(index, petId)
	self[index] = petId
	self.count = self.count + 1
end

function PetBoxInfo:removePet(index)
	self[index] = nil
	self.count = self.count - 1
end

function PetBoxInfo:removeAll()
	for index, _ in self:items() do
		self[index] = nil
	end

	self.count = 0
end

return PetBoxInfo
