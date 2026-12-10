-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\MobileAddonBtnUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("MobileAddonBtnUIComponent")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local ClientConst = require("Const.ClientConst")
local MibileAddonBtnUIComponent = Class.LightClass("MibileAddonBtnUIComponent", HudBaseComponent)
local SysConfigData = require("Data.sys_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Const = require("Common.Const.Const")
local RedDotConst = require("Const.RedDotConst")
local MessageName = require("Const.MessageName")
local LuaUIUtils = require("Utils.LuaUIUtils")
local LevelData = require("Data.level_data")
local SandboxConst = require("Common.Const.SandboxConst")
local SysNoticeData = require("Data.sys_notice_data")
local NoticeDef = require("Common.NoticeDef")
local EventConst = require("Common.Const.EventConst")

MibileAddonBtnUIComponent.messages = {
	[MessageName.SCENE_LOADED] = {
		"refreshState",
		true
	}
}

function MibileAddonBtnUIComponent:onCtor(info)
	self:bindTeammateStateEvents()

	if info and info.isAutoLoad == false then
		self.messagesRegistered = true

		pg.global.ui:registerComponentMessages(self)
	end
end

function MibileAddonBtnUIComponent:onRootNodeLoaded(trans)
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
	self:refreshState()

	local layout = pg.global.ui.hudV2.RD

	if layout and layout.mobileSkill and layout.mobileSkill.transform then
		layout.mobileSkill:refreshRogueSkill()
	end

	for reason, hidden in pairs(self.hideState) do
		if hidden then
			self:tryHide(reason)
		end
	end
end

function MibileAddonBtnUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnPetExChangeUContainer = objectReference:GetRefValue("btnPetExChangeUContainer")
	self.skillAddonSpeicalUContainer = objectReference:GetRefValue("skillAddonSpeicalUContainer")
end

function MibileAddonBtnUIComponent:loadSkillAddonSpeical()
	return
end

function MibileAddonBtnUIComponent:addListeners()
	return
end

function MibileAddonBtnUIComponent:isInMultiDungeonScene()
	local levelData = pg.space and LevelData[pg.space.sceneId]

	return levelData and levelData.playerNumMax > 1 and levelData.isTemple == 1
end

function MibileAddonBtnUIComponent:initView()
	if not self:isInMultiDungeonScene() then
		return
	end

	local container = self.skillAddonSpeicalUContainer

	if self.skillAddonReference then
		container:SetActive(true)

		return
	end

	if self.specialButtonLoading then
		return
	end

	local view = self.view

	self.specialButtonLoading = true
	container.forceSyncLoad = false

	container:LoadDefaultUrlManually(function(widget)
		self.specialButtonLoading = false

		if IsNil(widget) or IsNil(container) or not self.view or self.view ~= view or self.skillAddonSpeicalUContainer ~= container or container.content ~= widget or not self:isInMultiDungeonScene() then
			return
		end

		self.skillAddonReference = widget:GetComponent("ObjectReference")
		self.txtNameUText = self.skillAddonReference:GetRefValue("txtNameUText")
		self.iconUImage = self.skillAddonReference:GetRefValue("iconUImage")
		self.btnNormalKeyBindingPro = self.skillAddonReference:GetRefValue("btnNormalKeyBindingPro")
		self.keyHotKeyContent = self.skillAddonReference:GetRefValue("keyHotKeyContent")
		self.specialUButton = self.skillAddonReference:GetRefValue("specialUButton")
		self.countDown = self.skillAddonReference:GetRefValue("countDown")

		ClientTextUtils.setText(self.txtNameUText, pg.getGameString("TEMPLE_SWITCH_VIEW"))

		self.iconUImage.url = "$UI_SkillIcon_People_Peep.png"

		self.keyHotKeyContent:SetHotKeyPaths("Raw/KeyNum5")

		function self.specialUButton.luaClick()
			self:switchTeammateView()
		end

		LuaUIUtils.bindFuncBtnHotKey(self.specialUButton.gameObject, "teammateView", "Raw/KeyNum5", function()
			self:switchTeammateView()
		end)
		container:SetActive(true)
	end)
end

function MibileAddonBtnUIComponent:refreshState()
	self:bindTeammateStateEvents()

	self.isInMultiDungeon = self:isInMultiDungeonScene()

	if not pg.space or not pg.space:isRogueEnv() then
		self.rogueSkillNeeded = false
	end

	local needed = self.isInMultiDungeon or self.rogueSkillNeeded == true

	if not self.transform then
		if needed then
			self:tryShowComponent()
		end

		return
	end

	if self.isInMultiDungeon then
		self:initView()
	else
		self.skillAddonSpeicalUContainer:SetActive(false)
	end

	if not self.rogueSkillNeeded then
		self.btnPetExChangeUContainer:SetActive(false)
	end

	self.uWidget:SetActive(needed == true)
end

function MibileAddonBtnUIComponent:bindTeammateStateEvents()
	if self.hasAddStateEvent or not pg.space then
		return
	end

	if pg.me and pg.me:isInTeam() then
		function self.onSetActionState(actionState)
			if pg.me.inTeammateView then
				for id, info in pairs(pg.me:getCurTeamInfo().membersInfo) do
					if info.entityId ~= pg.me.id then
						local target = pg.getEntity(info.entityId)

						if target:isControllingPet() then
							local pet = target:getCurPetEntity()

							if pet then
								target = pet
							end
						end

						pg.game.camera:setTargetPlayer(target, 0)
					end
				end
			end
		end

		for id, info in pairs(pg.me:getCurTeamInfo().membersInfo) do
			if info.entityId ~= pg.me.id then
				local other = pg.getEntity(info.entityId)

				if other ~= nil and other.eventEmitter ~= nil then
					self.hasAddStateEvent = true

					other.eventEmitter:addEventListener(EventConst.PLAYER_ACTION_STATE_CHANGED, self.onSetActionState)
				end

				break
			end
		end
	end
end

function MibileAddonBtnUIComponent:switchTeammateView()
	if self.inTeammateView then
		if pg.me:isControllingPet() then
			local pet = pg.me:getCurPetEntity()

			pg.game.camera:setTargetPlayer(pet, 0)
		else
			pg.game.camera:setTargetPlayer(pg.me, 0)
		end

		self.inTeammateView = false
		pg.me.inTeammateView = false

		if self.teammateViewTarget then
			self.teammateViewTarget:setLodTickEnable(Const.LOD_TICK_KEY.TEAMMATEVIEW, false)
		end

		pg.global.ui:show(UIConst.UI_ID_TIPS)
		pg.me:setPeepState(false)

		if self.lastInFixedCamera then
			pg.game.camera:cameraBlendToFixed(self.lastCameraPos, self.lastCameraRotation, self.lastCameraFov, 0)

			self.lastInFixedCamera = false
		end

		facade:sendMsgToUI(MessageName.DUNGEON_TEAMMATEVIEW_CHANGE)
		facade:sendLuaEvent(pg.me.id .. SandboxConst.COMMON_EVENT.TEAMATE_VIEW_CHANGE, false)
	elseif pg.me:isInTeam() then
		local teammateInScene = false

		for id, info in pairs(pg.me:getCurTeamInfo().membersInfo) do
			if info.entityId ~= pg.me.id then
				local other = pg.getEntity(info.entityId)

				teammateInScene = other ~= nil
			end
		end

		if teammateInScene then
			if pg.me.disableTeammateView then
				return
			end

			for id, info in pairs(pg.me:getCurTeamInfo().membersInfo) do
				if info.entityId ~= pg.me.id then
					local target = pg.getEntity(info.entityId)

					if target:isControllingPet() then
						local pet = target:getCurPetEntity()

						if pet then
							target = pet
						end
					end

					pg.game.camera:setTargetPlayer(target, 0)

					self.inTeammateView = true
					pg.me.inTeammateView = true

					target:setLodTickEnable(Const.LOD_TICK_KEY.TEAMMATEVIEW, true)

					self.teammateViewTarget = target
				end
			end

			pg.global.ui:hide(UIConst.UI_ID_TIPS)
			pg.me:setPeepState(true)

			if pg.game.camera.fixedCameraMode ~= nil then
				self.lastCameraPos = pg.game.camera.fixedCameraMode.lastPos
				self.lastCameraRotation = pg.game.camera.fixedCameraMode.lastRotation
				self.lastCameraFov = pg.game.camera.fixedCameraMode.lastFov

				pg.game.camera:cancelBlendToFixed(0, true)

				self.lastInFixedCamera = true
			end

			facade:sendMsgToUI(MessageName.DUNGEON_TEAMMATEVIEW_CHANGE)
			facade:sendLuaEvent(pg.me.id .. SandboxConst.COMMON_EVENT.TEAMATE_VIEW_CHANGE, true)
		else
			pg.global.ui.tips:showTextTip(pg.getLocalizationText(SysNoticeData[NoticeDef.TEMPLE_SEE_TEAMMATE_FAILED].text))
		end
	end
end

function MibileAddonBtnUIComponent:onDestroy()
	if self.inTeammateView then
		self:switchTeammateView()
	end

	if pg.me and pg.me:isInTeam() and self.hasAddStateEvent then
		self.hasAddStateEvent = false

		for id, info in pairs(pg.me:getCurTeamInfo().membersInfo) do
			if info.entityId ~= pg.me.id then
				local other = pg.getEntity(info.entityId)

				if other ~= nil and other.eventEmitter ~= nil then
					other.eventEmitter:removeEventListener(EventConst.PLAYER_ACTION_STATE_CHANGED, self.onSetActionState)
				end

				break
			end
		end
	end

	HudBaseComponent.onDestroy(self)
end

function MibileAddonBtnUIComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function MibileAddonBtnUIComponent:playHideAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

return MibileAddonBtnUIComponent
