-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\Instrument\\ClientInstrumentPreviewEntity.lua

local class = require("Core.Framework.Class")
local ClientModelEntity = require("Entities.ClientModelEntity")
local ClientPrefabModelComponent = require("Entities.SpaceEntities.CommonComponent.ClientPrefabModelComponent")
local ClientEntityEditorComponent = require("Entities.SpaceEntities.Home.ClientEntityEditorComponent")
local ClientConst = require("Const.ClientConst")
local AddressDataConst = require("Const.AddressDataConst")
local ClientInstrumentPreviewEntity = class.Class("ClientInstrumentPreviewEntity", ClientModelEntity)
local Components = {
	ClientPrefabModelComponent,
	ClientEntityEditorComponent
}

class.AddComponents(ClientInstrumentPreviewEntity, Components)

function ClientInstrumentPreviewEntity:init(dict)
	local result = ClientInstrumentPreviewEntity.super.init(self, dict)

	self.resId = dict.resId
	self.previewValid = false

	return result
end

function ClientInstrumentPreviewEntity:getConfigData()
	return {
		layer = ClientConst.LayerDefine.LAYER_IGNORE_RAYCAST
	}
end

function ClientInstrumentPreviewEntity:refreshAppearance()
	ClientInstrumentPreviewEntity.super.refreshAppearance(self)

	if self.resId then
		self:loadPrefabModel(self.resId)
	end
end

function ClientInstrumentPreviewEntity:onPrefabModelLoaded()
	self:setPreviewValid(self.previewValid)
end

function ClientInstrumentPreviewEntity:setPreviewValid(isValid)
	self.previewValid = isValid == true

	if not self.isModelLoaded then
		return
	end

	local materialId = self.previewValid and AddressDataConst.HOMELAND_OUTLINE_GREEN or AddressDataConst.HOMELAND_OUTLINE_RED

	self:setEditorOutline(ClientConst.EntityEditorOutlinePriority.Edit, true, materialId)
end

function ClientInstrumentPreviewEntity:destroy()
	ClientInstrumentPreviewEntity.super.destroy(self)
end

return ClientInstrumentPreviewEntity
