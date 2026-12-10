-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Photo\\Component\\PhotoFuncHideUIComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientConst = require("Const.ClientConst")
local EventConst = require("Const.EventConst")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Utils = require("Common.Utils.Utils")
local PhotoFuncHideUIComponent = Class.LightClass("PhotoFuncHideUIComponent", UIComponent)

PhotoFuncHideUIComponent.messages = {
	[MessageName.ON_MODEL_REFRESHED] = {
		"onModelRefreshed",
		true
	}
}

function PhotoFuncHideUIComponent:onCtor()
	self.options = {
		{
			label = "PHOTO_HIDE_SELF_PLAYER",
			presetKey = "playerVisible",
			key = "selfPlayer"
		},
		{
			label = "PHOTO_HIDE_SELF_PET",
			presetKey = "petVisible",
			key = "selfPet"
		},
		{
			label = "PHOTO_HIDE_NPC",
			presetKey = "npcVisible",
			key = "npc"
		},
		{
			label = "PHOTO_HIDE_OTHER_PLAYER",
			presetKey = "otherPlayerVisible",
			key = "otherPlayer"
		},
		{
			label = "PHOTO_HIDE_WILD_PET",
			presetKey = "wildPetVisible",
			key = "wildPet"
		}
	}
	self.hiddenByKey = {}
	self.hiddenEntities = {}

	for _, data in ipairs(self.options) do
		data.selected = pg.global.prefsCacheUtils:getBool("PhotoHiddenUnits_" .. data.key, false, ClientConst.CACHE_TYPE_FLAG.USER)
		self.hiddenByKey[data.key] = data.selected == true
	end
end

function PhotoFuncHideUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.listUList = objectReference:GetRefValue("listUList")
end

function PhotoFuncHideUIComponent:initView()
	function self.listUList.luaRenderItem(button, index, data)
		button.buttonType = CS.XGUI.EButtonType.Default

		button:SetSelected(data.selected)

		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

		ClientTextUtils.setText(txtNameUBaseText, pg.getGameString(data.label))
	end

	function self.listUList.luaClick(button, data)
		self:setHidden(data, not data.selected, true)
		self:applyVisibility()
		button:SetSelected(data.selected)
		self.ctrl:showParamTip(1, pg.getGameString(data.label), pg.getGameString(data.selected and "PHOTO_HIDE" or "PHOTO_SHOW"))
	end

	function self.onEntityEnterSpace(entity)
		self:applyEntityVisibility(entity)
	end

	function self.onEntityLeaveSpace(entity)
		self:restoreEntityVisibility(entity)
	end

	self.entityEvents = pg.global.entityMgr.eventEmitter

	self.entityEvents:addEventListener(EventConst.ENTITY_ENTER_SPACE, self.onEntityEnterSpace)
	self.entityEvents:addEventListener(EventConst.ENTITY_LEAVE_SPACE, self.onEntityLeaveSpace)
	self:applyVisibility()
	self:refreshUI()
end

function PhotoFuncHideUIComponent:refreshUI()
	self.listUList:SetList(self.options)
end

function PhotoFuncHideUIComponent:getEntityKey(entity)
	if entity == pg.me then
		return "selfPlayer"
	end

	if entity.className == "ClientPhotoPetVirtualEntity" then
		return "selfPet"
	end

	if Utils.isNpc(entity) then
		if Utils.isPeopleNpc(entity) or Utils.isPetNpc(entity) then
			return "npc"
		end

		return
	end

	if Utils.isPlayer(entity) then
		return "otherPlayer"
	end

	if Utils.isPet(entity) then
		local master = entity:getMasterEntity()

		if entity.masterId == pg.me.id or master == pg.me then
			return "selfPet"
		end

		if Utils.isNpc(master) or Utils.isBotPet(entity) then
			return "npc"
		end

		return "otherPlayer"
	end

	if Utils.isPuppet(entity) then
		return "wildPet"
	end
end

function PhotoFuncHideUIComponent:applyEntityVisibility(entity)
	if self.ctrl.ctrl.isSnapshot then
		return
	end

	if not entity or entity.isDestroyed or not entity.setVisible then
		return
	end

	local key = self:getEntityKey(entity)

	if key and self.hiddenByKey[key] then
		entity:setVisible(ClientConst.MODEL_VISIBLE_KEY.PHOTO, false)

		self.hiddenEntities[entity] = true
	else
		self:restoreEntityVisibility(entity)
	end
end

function PhotoFuncHideUIComponent:restoreEntityVisibility(entity)
	if not self.hiddenEntities[entity] then
		return
	end

	if not entity.isDestroyed then
		entity:setVisible(ClientConst.MODEL_VISIBLE_KEY.PHOTO, true)
	end

	self.hiddenEntities[entity] = nil
end

function PhotoFuncHideUIComponent:applyVisibility()
	for _, entity in pairs(pg.getEntities()) do
		self:applyEntityVisibility(entity)
	end
end

function PhotoFuncHideUIComponent:onModelRefreshed(entityId)
	self:applyEntityVisibility(pg.getEntity(entityId))
end

function PhotoFuncHideUIComponent:setHidden(data, hidden, remember)
	data.selected = hidden == true
	self.hiddenByKey[data.key] = data.selected

	if remember then
		pg.global.prefsCacheUtils:setBoolImmediately("PhotoHiddenUnits_" .. data.key, data.selected, ClientConst.CACHE_TYPE_FLAG.USER)
		pg.global.prefsCacheUtils:save()
	end
end

function PhotoFuncHideUIComponent:applyPreset(preset)
	if type(preset) ~= "table" then
		return
	end

	for _, data in ipairs(self.options) do
		local visible = preset[data.presetKey]

		if visible ~= nil then
			self:setHidden(data, visible ~= true, false)
		end
	end

	self:applyVisibility()
	self:refreshUI()
end

function PhotoFuncHideUIComponent:saveToPreset(preset)
	for _, data in ipairs(self.options) do
		preset[data.presetKey] = not self.hiddenByKey[data.key]
	end
end

function PhotoFuncHideUIComponent:onDestroy()
	self.entityEvents:removeEventListener(EventConst.ENTITY_ENTER_SPACE, self.onEntityEnterSpace)
	self.entityEvents:removeEventListener(EventConst.ENTITY_LEAVE_SPACE, self.onEntityLeaveSpace)

	for entity in pairs(self.hiddenEntities) do
		self:restoreEntityVisibility(entity)
	end

	UIComponent.onDestroy(self)
end

return PhotoFuncHideUIComponent
