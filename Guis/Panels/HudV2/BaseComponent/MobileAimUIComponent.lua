-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\MobileAimUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("MobileAimUIComponent")
local Class = require("Core.Framework.Class")
local QuestUtils = require("GameApp.Quest.QuestUtils")
local Utils = require("Common.Utils.Utils")
local Const = require("Common.Const.Const")
local MessageName = require("Const.MessageName")
local TimerManager = require("Core.Timer.TimerManager")
local QuestConst = require("Common.Const.QuestConst")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local EventConst = require("Common.Const.EventConst")
local MobileAimUIComponent = Class.LightClass("MobileAimUIComponent", HudBaseComponent)

MobileAimUIComponent.messages = {
	[MessageName.SCENE_LOADED] = {
		"refreshAimBtnState",
		true
	},
	[MessageName.LOCKED_TARGET_CHANGE] = {
		"onLockedTargetChange",
		true
	},
	[MessageName.CATCH_MODE_CHANGE_UI] = {
		"onCatchModeChange",
		true
	},
	[MessageName.ON_SYSTEM_FUNCTION_UNLOCKED] = {
		"refreshAimBtnState",
		true
	},
	[MessageName.QUEST_ON_STATE_CHANGE] = {
		"onQuestStateChanged",
		true
	}
}

function MobileAimUIComponent:onCtor(info)
	if info and info.isAutoLoad == false then
		self.messagesRegistered = true

		pg.global.ui:registerComponentMessages(self)
	end
end

function MobileAimUIComponent:onRootNodeLoaded(trans)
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

function MobileAimUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.aimBtn = objectReference:GetRefValue("btnAimUButton")
	self.btnSwitchUButton = objectReference:GetRefValue("btnSwitchUButton")
	self.btnCancelUButton = objectReference:GetRefValue("btnCancelUButton")
end

function MobileAimUIComponent:initView()
	self:refreshAimBtnState()
	self:onCatchModeChange(pg.me and pg.me:isInCatchMode() or false)
	self:onLockedTargetChange()

	self.aimBtnForbid = false
	self.haveForceLockTarget = false

	function self.aimBtn.luaPress()
		self.aimBtnForbid = false

		if pg.game.controller.lockHelper.forceLockActorId ~= 0 then
			self.haveForceLockTarget = true

			local mobileSkill = pg.global.ui.hudV2.RD and pg.global.ui.hudV2.RD.mobileSkill

			if mobileSkill then
				mobileSkill:lockBtnPress()
			end
		else
			self.haveForceLockTarget = false
		end
	end

	function self.aimBtn.luaRelease()
		if self.aimBtnForbid then
			return
		end

		if pg.game.controller.lockHelper.forceLockActorId == 0 and not self.haveForceLockTarget then
			pg.game.controller.lockHelper:tryForceLockTargetWithFeedback()
		else
			self:cancelLock()
		end
	end

	function self.btnSwitchUButton.luaPress()
		self:switchBtnPress()
	end

	function self.btnCancelUButton.luaPress()
		self:cancelLock(true)
	end

	function self.aimBtn.luaUnhover()
		self.aimBtnForbid = true

		local lockComponent = pg.global.ui.hudV2.LD and pg.global.ui.hudV2.LD.focus

		if lockComponent and lockComponent.lockStrongUProgress then
			if lockComponent.lockStrongUProgress.value == 1 then
				return
			end

			lockComponent.lockStrongUProgress:ProgressToValue(0, nil)
		end

		if pg.game.input.skillInputProcessor.lockTargetTimer ~= nil then
			TimerManager.removeTimer(pg.game.input.skillInputProcessor.lockTargetTimer)

			pg.game.input.skillInputProcessor.lockTargetTimer = nil
		end
	end
end

function MobileAimUIComponent:switchBtnPress()
	local mobileSkill = pg.global.ui.hudV2.RD and pg.global.ui.hudV2.RD.mobileSkill
	local page = 0

	if mobileSkill and mobileSkill.uWidget then
		local _, p = mobileSkill.uWidget:TryGetCurrentPage("Synopsis")

		page = p or 0
	end

	if page == 2 then
		if pg.game.controller ~= nil then
			pg.global.eventEmitter:emit(EventConst.LOCK_ENITY_MSG, "switch", self)
		end
	else
		pg.game.input.skillInputProcessor:handleLockTargetActionPerformed()
		pg.game.input.skillInputProcessor:handleLockTargetActionCanceled()
	end
end

function MobileAimUIComponent:cancelLock(isPress)
	local mobileSkill = pg.global.ui.hudV2.RD and pg.global.ui.hudV2.RD.mobileSkill

	if mobileSkill and mobileSkill.uWidget then
		local _, page = mobileSkill.uWidget:TryGetCurrentPage("Synopsis")

		if page == 2 then
			return
		end
	end

	pg.game.controller.lockHelper:cancelLockTarget()
end

function MobileAimUIComponent:onQuestStateChanged(info)
	if info.questId == Const.AIM_TARGET_QUEST_ID and info.state == QuestConst.QUEST_STATE.COMPLETED then
		self:refreshAimBtnState()
	end
end

function MobileAimUIComponent:refreshAimBtnState()
	local isHomeland = pg.space and Utils.isHomeland(pg.space.spaceType)
	local visible = true

	if pg.space and Utils.isWorldRacingDungeonSpaceType(pg.space.spaceType) then
		visible = false
	end

	if not QuestUtils.isQuestFinished(Const.AIM_TARGET_QUEST_ID) then
		visible = false
	end

	if self.ctrl and self.ctrl.quickChat and self.ctrl.quickChat.gameObject and self.ctrl.quickChat.gameObject.activeSelf then
		visible = false
	end

	if not self.transform then
		local locked = pg.game.controller.lockHelper.forceLockActorId ~= 0

		if not isHomeland and (not pg.me or not pg.me:isInCatchMode()) and (visible or locked) then
			self:tryShowComponent()
		end

		return
	end

	if not self.aimBtn then
		return
	end

	self.uWidget:SetActiveQuickly(not isHomeland)

	self.aimBtn.renderOpacity = visible and 1 or 0
end

function MobileAimUIComponent:onLockedTargetChange()
	if not self.uWidget then
		self:refreshAimBtnState()

		return
	end

	local inCatchMode = false
	local mobileSkill = pg.global.ui.hudV2.RD and pg.global.ui.hudV2.RD.mobileSkill

	if mobileSkill and mobileSkill.uWidget then
		local _, page = mobileSkill.uWidget:TryGetCurrentPage("Synopsis")

		inCatchMode = page == 2
	end

	if not inCatchMode then
		local expand = pg.game.controller.lockHelper.forceLockActorId ~= 0 and 1 or 0

		self.uWidget:TryChangePage("expand", expand)
	end
end

function MobileAimUIComponent:onCatchModeChange(enable)
	if not self.uWidget then
		if not enable then
			self:refreshAimBtnState()
		end

		return
	end

	if self.uWidget then
		local showAim = not enable

		self.uWidget:SetActive(showAim)

		if showAim then
			local expand = pg.game.controller.lockHelper.forceLockActorId ~= 0 and 1 or 0

			self.uWidget:TryChangePage("expand", expand)
		end
	end
end

function MobileAimUIComponent:onDestroy()
	HudBaseComponent.onDestroy(self)
end

function MobileAimUIComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function MobileAimUIComponent:playHideAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

return MobileAimUIComponent
