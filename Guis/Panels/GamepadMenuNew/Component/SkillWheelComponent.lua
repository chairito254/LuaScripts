-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GamepadMenuNew\\Component\\SkillWheelComponent.lua

local UIComponent = require("Guis.Helper.UIComponent")
local Class = require("Core.Framework.Class")
local AudioConst = require("Const.AudioConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local SkillWheelComponent = Class.LightClass("SkillWheelComponent", UIComponent)
local SKILL_ITEM_NUM = 4

function SkillWheelComponent:initView()
	self:clearWheels()
end

function SkillWheelComponent:clearWheels()
	self.skillWheels = {}
	self.selectedWheelIndex = nil
end

function SkillWheelComponent:initSkillWheel(button)
	local objectReference = button:GetComponent("ObjectReference")
	local menu = objectReference:GetRefValue("menu")
	local txtWheelUSDFText = objectReference:GetRefValue("txtWheelUSDFText")
	local battleNameUSDFText = objectReference:GetRefValue("battleNameUSDFText")
	local exploreNameUSDFText = objectReference:GetRefValue("exploreNameUSDFText")
	local battleUList = objectReference:GetRefValue("battleUList")
	local exploreUList = objectReference:GetRefValue("exploreUList")
	local forbiddenUSDFText = objectReference:GetRefValue("forbiddenUSDFText")
	local cell0UButton = objectReference:GetRefValue("cell0UButton")
	local cell1UButton = objectReference:GetRefValue("cell1UButton")
	local cell2UButton = objectReference:GetRefValue("cell2UButton")
	local cell3UButton = objectReference:GetRefValue("cell3UButton")

	ClientTextUtils.setText(txtWheelUSDFText, pg.getGameString("GAMEPADMENU_EXPLORESKILLS"))
	ClientTextUtils.setText(forbiddenUSDFText, pg.getGameString("SKILL_WHEEL_BATTLE_TIP"))
	ClientTextUtils.setText(battleNameUSDFText, pg.getGameString("ENTRY_COMBAT"))
	ClientTextUtils.setText(exploreNameUSDFText, pg.getGameString("ENTRY_EXPLORE"))

	menu.areaNum = SKILL_ITEM_NUM

	local entry = {
		button = button,
		wheel = menu,
		battleList = battleUList,
		exploreList = exploreUList,
		items = {
			cell0UButton,
			cell1UButton,
			cell2UButton,
			cell3UButton
		}
	}

	for index, item in ipairs(entry.items) do
		local itemReference = item:GetComponent("ObjectReference")

		ClientTextUtils.setText(itemReference:GetRefValue("numUText"), tostring(index))
	end

	table.insert(self.skillWheels, entry)

	local function renderSkill(skillButton, index, data)
		self:onRenderSkillGroup(skillButton, index, data)
	end

	battleUList.luaRenderItem = renderSkill
	exploreUList.luaRenderItem = renderSkill
	battleUList.visibility = CS.XGUI.EVisibility.HitTestInvisible
	exploreUList.visibility = CS.XGUI.EVisibility.HitTestInvisible

	function menu.onLuaWheelIndexChange(index)
		if not self.ctrl.isOpen or self.ctrl.curWheelListIndex ~= 2 then
			return
		end

		self:refreshSkill()

		if index ~= -1 then
			if pg.me:isInCombat() then
				pg.global.ui.tips:showTextTip(pg.getGameString("SKILL_WHEEL_BATTLE_TIP"))
			elseif not pg.game.controller:isInControlMainPlayer() then
				pg.global.ui.tips:showTextTip(pg.getGameString("SKILL_WHEEL_LINK_TIP"))
			end
		end

		pg.game.audio:triggerEvent(AudioConst.EVENT_GAMEPAD_MENU_SELECTED_CHANGED)
	end

	function menu.onLuaWheelSelect(index)
		if not self.ctrl.isOpen or self.ctrl.curWheelListIndex ~= 2 then
			return
		end

		self:selectGroup(self.selectedWheelIndex or index)
		self:resetWheel()
		self.ctrl:setMenuOpen(false)
	end

	self:refreshSkill()
end

function SkillWheelComponent:setWheelOffset(offset)
	if #self.skillWheels == 0 then
		return
	end

	self.skillWheels[1].wheel:SetWheelOffset(offset)
end

function SkillWheelComponent:resetWheel()
	self.selectedWheelIndex = nil

	for _, entry in ipairs(self.skillWheels) do
		entry.wheel:ResetWheel()
	end
end

function SkillWheelComponent:getSkillList(scheme)
	local skills = {}

	for index = 1, 2 do
		local abilityId = scheme and scheme.abilityIds[index]
		local skill = {
			isEmpty = abilityId == nil or abilityId == 0
		}

		if not skill.isEmpty then
			local abilityParamData = pg.global.abilityMgr:getAbilityParamData(abilityId)

			skill.icon = LuaUIUtils.getSkillIcon(abilityParamData.icon)
		end

		skills[index] = skill
	end

	return skills
end

function SkillWheelComponent:onRenderSkillGroup(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local skillIconUImage = objectReference:GetRefValue("skillIconUImage")

	skillIconUImage.url = data.icon or ""

	button:TryChangePage("Empty", data.isEmpty and 1 or 0)

	button.draggable = false
	button.navForceNonInteractable = true
end

function SkillWheelComponent:selectGroup(wheelIndex)
	if wheelIndex == nil or wheelIndex < 0 then
		return
	end

	local groupIndex = wheelIndex + 1
	local me = pg.me

	if groupIndex > SKILL_ITEM_NUM or not me.fightCustomAbilityIds[groupIndex] and not me.exploreCustomAbilityIds[groupIndex] then
		pg.global.ui.tips:showTextTip(pg.getGameString("WHEEL_EMPTY"))

		return
	end

	if me:isInCombat() then
		return
	end

	if not pg.game.controller:isInControlMainPlayer() then
		pg.global.ui.tips:showTextTip(pg.getGameString("SKILL_WHEEL_LINK_TIP"))

		return
	end

	if me:SKILL_ST() then
		pg.global.ui.tips:showTextTip(pg.getGameString("SKILL_WHEEL_USING_TIP"))

		return
	end

	me:switchToAbilityGroup(groupIndex)
end

function SkillWheelComponent:refreshSkill()
	if #self.skillWheels == 0 then
		return
	end

	local me = pg.me
	local inCombat = me:isInCombat()
	local currentGroupIndex = inCombat and me.fightCustomIndex or me.exploreCustomIndex
	local rawIndex = self.skillWheels[1].wheel.wheelIndex

	if self.ctrl.isOpen and self.ctrl.curWheelListIndex == 2 and rawIndex ~= -1 then
		self.selectedWheelIndex = rawIndex
	end

	local wheelIndex = self.ctrl.curWheelListIndex == 2 and rawIndex + 1 or -1
	local previewIndex = self.selectedWheelIndex and self.selectedWheelIndex + 1 or currentGroupIndex
	local battleSkills, exploreSkills

	for _, entry in ipairs(self.skillWheels) do
		entry.button:TryChangePage("Forbidden", inCombat and self.ctrl.curWheelListIndex == 2 and 1 or 0)

		for i, skillItem in ipairs(entry.items) do
			local exists = me.fightCustomAbilityIds[i] ~= nil or me.exploreCustomAbilityIds[i] ~= nil

			skillItem:TryChangePage("Empty", exists and 1 or 0)
			skillItem:TryChangePage("IsEquipped", exists and i == currentGroupIndex and 1 or 0)
			skillItem:TryChangePage("button", i == wheelIndex and 5 or 0)
		end

		if entry.previewIndex ~= previewIndex then
			battleSkills = battleSkills or self:getSkillList(me.fightCustomAbilityIds[previewIndex])
			exploreSkills = exploreSkills or self:getSkillList(me.exploreCustomAbilityIds[previewIndex])

			entry.battleList:SetList(battleSkills)
			entry.exploreList:SetList(exploreSkills)

			entry.previewIndex = previewIndex
		end
	end
end

return SkillWheelComponent
