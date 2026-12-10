-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\MobileExploreUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("MobileExploreUIComponent")
local Class = require("Core.Framework.Class")
local HudDistanceUIComponent = require("Guis.Helper.HudDistanceUIComponent")
local HudDistanceConst = require("Const.HudDistanceConst")
local MessageName = require("Const.MessageName")
local Utils = require("Common.Utils.Utils")
local AbilityUIUtils = require("Utils.AbilityUIUtils")
local AbilityConst = require("Common.Const.AbilityConst")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local ClientConst = require("Const.ClientConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarData = require("Data.avatar_data")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local AddressDataConst = require("Const.AddressDataConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Const = require("Common.Const.Const")
local SceneData = require("Data.scene_data")
local MobileExploreUIComponent = Class.LightClass("MobileExploreUIComponent", HudBaseComponent)

MobileExploreUIComponent.messages = {
	[MessageName.SCENE_LOADED] = {
		"refreshSkillList",
		true
	},
	[MessageName.CHARACTER_STATE_CHANGED] = {
		"refreshSkillList",
		true
	},
	[MessageName.ON_CONTROL_ENT_CHANGED] = {
		"refreshSkillList",
		true
	},
	[MessageName.PLAYER_COMBAT_STATUS_UPDATE] = {
		"onCombatStatusChange",
		true
	},
	[MessageName.MODULE_ENABLE_CHANGED] = {
		"onModuleEnableChanged",
		true
	}
}

function MobileExploreUIComponent:onCtor(info)
	if info and info.isAutoLoad == false then
		self.messagesRegistered = true

		pg.global.ui:registerComponentMessages(self)
	end
end

function MobileExploreUIComponent:onRootNodeLoaded(trans)
	self._resLoading = false

	if not self.view then
		return
	end

	if IsNil(trans) then
		logger:error("Failed to load HUD component, component, parent: ", self.compName, self.extInfo and self.extInfo.parentTrans)

		return
	end

	if self.messagesRegistered then
		pg.global.ui:unRegisterComponentMessages(self)

		self.messagesRegistered = false
	end

	HudBaseComponent.onRootNodeLoaded(self, trans)

	for reason, hidden in pairs(self.hideState) do
		if hidden then
			self:tryHide(reason)
		end
	end
end

function MobileExploreUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btn1UButton = objectReference:GetRefValue("btn1UButton")
	self.btn2UButton = objectReference:GetRefValue("btn2UButton")
	self.exploreBtnRefs = {
		{
			textKey = "HUD_FLOAT_BUTTON_DOWN",
			button = self.btn1UButton,
			iconUrl = AddressDataConst.EXPORE_SKILL_FLY_DROP
		},
		{
			textKey = "HUD_FLOAT_BUTTON_UP",
			button = self.btn2UButton,
			iconUrl = AddressDataConst.EXPORE_SKILL_FLY_RISE
		}
	}

	for _, ref in ipairs(self.exploreBtnRefs) do
		local buttonReference = ref.button:GetComponent("ObjectReference")

		ref.text = buttonReference:GetRefValue("txtNameUText")
		ref.icon = buttonReference:GetRefValue("iconUImage")
	end

	self.exploreButtonsVisible = nil
	self.exploreButtonsInteractable = nil
end

function MobileExploreUIComponent:initView()
	self.hudDistanceComponent = HudDistanceUIComponent.new(self, self.transform, {
		group = HudDistanceConst.GROUPS[2]
	})
	self.btn1UButton.luaPress = MobileExploreUIComponent.onDownPress
	self.btn1UButton.luaRelease = MobileExploreUIComponent.onDownRelease
	self.btn2UButton.luaPress = MobileExploreUIComponent.onUpPress
	self.btn2UButton.luaRelease = MobileExploreUIComponent.onUpRelease

	self:refreshSkillList()
end

function MobileExploreUIComponent.onDownPress()
	pg.pawn:beginStraightDown()
end

function MobileExploreUIComponent.onDownRelease()
	pg.pawn:endStraightDown()
end

function MobileExploreUIComponent.onUpPress()
	pg.pawn:beginStraightUp()
end

function MobileExploreUIComponent.onUpRelease()
	pg.pawn:endStraightUp()
end

function MobileExploreUIComponent:refreshSkillList()
	local visible = not not pg.game:checkModuleEnable(ClientConst.ModuleKey.Skill) and not not pg.me and not not pg.pawn and not not CharacterStateConst.isChildOfState(pg.pawn.characterState, CharacterStateConst.FLYING) and not not not pg.me:isInCombat()

	if not self.transform then
		if visible then
			self:tryShowComponent()
		end

		return
	end

	local interactable = false

	if visible then
		local playerSpace = pg.me and pg.me.space
		local curSceneCfg = playerSpace and SceneData[playerSpace.sceneId] or Const.CACHED_EMPTY_TABLE

		interactable = curSceneCfg.canFlyVerticalAndSprint == 1
	end

	local visibilityChanged = self.exploreButtonsVisible ~= visible

	for _, ref in ipairs(self.exploreBtnRefs) do
		local button = ref.button

		if visible then
			local text = pg.getGameString(ref.textKey)

			if ref.appliedText ~= text then
				ref.appliedText = text

				ClientTextUtils.setText(ref.text, text)
			end

			if ref.appliedIconUrl ~= ref.iconUrl then
				ref.appliedIconUrl = ref.iconUrl
				ref.icon.url = ref.iconUrl
			end

			if visibilityChanged then
				button:SetActive(true)
			end

			if visibilityChanged or self.exploreButtonsInteractable ~= interactable then
				button:TryChangePage("button", interactable and 0 or 4)

				button.interactable = interactable
			end
		elseif visibilityChanged then
			button:TryChangePage("button", 0)
			button:SetActive(false)
		end
	end

	self.exploreButtonsVisible = visible
	self.exploreButtonsInteractable = interactable
end

function MobileExploreUIComponent:onCombatStatusChange()
	self:refreshSkillList()
end

function MobileExploreUIComponent:onModuleEnableChanged(changeInfo)
	if changeInfo.moduleKey == ClientConst.ModuleKey.Skill and pg.pawn then
		self:refreshSkillList()
	end
end

function MobileExploreUIComponent:onDestroy()
	HudBaseComponent.onDestroy(self)
end

function MobileExploreUIComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function MobileExploreUIComponent:playHideAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

return MobileExploreUIComponent
