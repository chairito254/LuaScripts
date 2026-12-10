-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\CommonComponent\\ClientPetAccessoryComponent.lua

local Class = require("Core.Framework.Class")
local ClientModelUtils = require("Utils.ClientModelUtils")
local ClientPetAccessoryComponent = Class.Component("ClientPetAccessoryComponent")

function ClientPetAccessoryComponent:start()
	return
end

function ClientPetAccessoryComponent:on_petJewelryInfo_Changed(old, new)
	self:reloadAccessory()
end

function ClientPetAccessoryComponent:Event_BeforeRefreshModels(modelView)
	self:applyPetAccesses(modelView)
end

function ClientPetAccessoryComponent:EVENT_IsInControlChange()
	self:refreshMergedFormPeripherals()
	self:refreshFootPrintVisible()
end

function ClientPetAccessoryComponent:EVENT_MergedFormPeripheralStateChange()
	self:refreshMergedFormPeripherals()
	self:refreshFootPrintVisible()
end

function ClientPetAccessoryComponent:Event_AfterRefreshModels(modelView)
	self:refreshMergedFormPeripherals()
	self:refreshFootPrintVisible()
end

function ClientPetAccessoryComponent:EVENT_OnAnimatorReady()
	self:refreshMergedFormPeripherals()
	self:refreshFootPrintVisible()
end

function ClientPetAccessoryComponent:refreshMergedFormPeripherals()
	if not self.checkPetInControl then
		return
	end

	local modelView = self.eModel and self.eModel.modelModelView

	if not modelView then
		return
	end

	if not self:checkPetInControl() then
		modelView:ClearMergedFormPeripheralAttachments()

		return
	end

	local master = self.getMasterEntity and self:getMasterEntity()

	if not master or master.isInLinkAnim then
		return
	end

	ClientModelUtils.addMergedFormPeripheralAttachments(self, modelView.modelInfo)
	modelView:EnsureMergedFormPeripheralAttachments()
end

function ClientPetAccessoryComponent:reloadAccessory(forceRefreshModel)
	if not self.eModel then
		return
	end

	if forceRefreshModel == nil then
		forceRefreshModel = false
	end

	local modelView = self.eModel.modelModelView

	self:applyPetAccesses(modelView)
	ClientModelUtils.refreshModels(self, modelView, forceRefreshModel)
end

function ClientPetAccessoryComponent:setTempJewelryInfo(jewelryInfo)
	self.tempJewelryInfo = jewelryInfo

	self:reloadAccessory()
end

function ClientPetAccessoryComponent:applyPetAccesses(modelView)
	modelView:InitAttachModel()
	modelView.modelInfo:RemoveAllAttach()

	self.appearanceEffectInfo = {}

	local height = 1.2

	if self.getPetHeight then
		height = self:getPetHeight()
	elseif self.getHeight then
		height = self:getHeight()
	end

	self.adjustHeight = height * 1.2

	local config = self.isBot and self:getConfigData()

	if config and config.accessory_config then
		for _, accessory in ipairs(config.accessory_config) do
			ClientModelUtils.addPetDefaultModelAttach(self, accessory[2], accessory[1])
		end
	elseif self.tempJewelryInfo then
		ClientModelUtils.showPetTempAccesses(self)
	else
		ClientModelUtils.showPetAccesses(self)
	end

	ClientModelUtils.addMergedFormPeripheralAttachments(self, modelView.modelInfo)
end

return ClientPetAccessoryComponent
