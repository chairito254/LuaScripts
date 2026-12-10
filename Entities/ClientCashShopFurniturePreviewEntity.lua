-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\ClientCashShopFurniturePreviewEntity.lua

local Class = require("Core.Framework.Class")
local ClientHomeFurnitureStoreEntity = require("Entities.SpaceEntities.Home.ClientHomeFurnitureStoreEntity")
local ClientAnimatorComponent = require("Entities.SpaceEntities.CommonComponent.ClientAnimatorComponent")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local ClientCashShopFurniturePreviewEntity = Class.Class("ClientCashShopFurniturePreviewEntity", ClientHomeFurnitureStoreEntity)

Class.AddComponents(ClientCashShopFurniturePreviewEntity, {
	ClientAnimatorComponent
})

function ClientCashShopFurniturePreviewEntity:needCreateAnimatorComponent()
	return self:getConfigData().previewInteractionEntry ~= nil
end

function ClientCashShopFurniturePreviewEntity:applyPreviewInteraction()
	local entry = self:getConfigData().previewInteractionEntry

	if not entry or not self.eModel or not self.modelReady then
		return
	end

	HomeLandUtils.applyHomeInteractionEntry(self, entry, true)
end

return ClientCashShopFurniturePreviewEntity
