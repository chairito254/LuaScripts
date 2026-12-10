-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\PetJewelryInfo.lua

local class = require("Core.Framework.Class")
local CustomDict = require("Core.PropertySync.CustomDict")
local Utils = require("Common.Utils.Utils")
local ClientTextUtils = Utils.checkClient() and require("Utils.ClientTextUtils")
local PetJewelryInfo = class.LiteClass("PetJewelryInfo", CustomDict)

local function stripCustomName(self, customName)
	if ClientTextUtils and type(self._properties) ~= "userdata" then
		customName = customName or self.customName

		if customName ~= nil then
			self._properties.customName = ClientTextUtils.removeRichText(customName)
		end
	end
end

function PetJewelryInfo:init(dict)
	local result = PetJewelryInfo.super.init(self, dict)

	if ClientTextUtils then
		stripCustomName(self, self.customName)
	end

	return result
end

function PetJewelryInfo:roinit(name, value, owner, parent, fixed, aoiscopeForLazy)
	PetJewelryInfo.super.roinit(self, name, value, owner, parent, fixed, aoiscopeForLazy)
	stripCustomName(self)
end

function PetJewelryInfo:rochange(value)
	local customName = value.customName

	PetJewelryInfo.super.rochange(self, value)

	if customName ~= nil then
		stripCustomName(self, customName)
	end
end

return PetJewelryInfo
