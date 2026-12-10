-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\AimUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("AimUIComponent")
local Class = require("Core.Framework.Class")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local MessageName = require("Const.MessageName")
local ClientUtils, UIConst, HotkeyConst = require("Utils.ClientUtils"), require("Const.UIConst"), require("Const.HotkeyConst")
local AimUIComponent = Class.LightClass("AimUIComponent", HudBaseComponent)
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local AIM_STATE_NONE = 0
local AIM_STATE_SKILL = 1
local AIM_STATE_HOOK_CLAW = 2

AimUIComponent.messages = {
	[MessageName.ENTER_HOOK_SKILL_AIM] = {
		"onEnterHookSkillAim",
		true
	},
	[MessageName.LEAVE_HOOK_SKILL_AIM] = {
		"onLeaveHookSkillAim",
		true
	},
	[MessageName.ENTER_HOOK_NORMAL_STATE] = {
		"onEnterHookNormalState",
		true
	},
	[MessageName.ENTER_HOOK_FOCUS_STATE] = {
		"onEnterHookFocusState",
		true
	},
	[MessageName.INPUT_DEVICE_CHANGED] = {
		"refreshHookSkillGamepadInput",
		true
	}
}

function AimUIComponent:onCtor(info)
	self.aimState = AIM_STATE_NONE

	if info and info.isAutoLoad == false then
		self.messagesRegistered = true

		pg.global.ui:registerComponentMessages(self)
		self:initHookSkillGamepadPatch()
	end
end

function AimUIComponent:onRootNodeLoaded(trans)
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

function AimUIComponent:findObjects()
	return
end

function AimUIComponent:initView()
	self:initHookSkillGamepadPatch()

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.panelHookAimUContainer = objectReference:GetRefValue("panelHookAimUContainer")

	self:refreshAimView()
end

function AimUIComponent:refreshAimView()
	local aimState = self.aimState or AIM_STATE_NONE

	if not self.uWidget then
		if aimState ~= AIM_STATE_NONE then
			self:tryShowComponent()
		end

		return
	end

	self.uWidget:TryChangePage("AimState", aimState)

	if aimState == AIM_STATE_HOOK_CLAW then
		self:loadHookAimContent()
		self:tryChangeHookStage(self.hookStageIndex or 0)
	end
end

function AimUIComponent:loadHookAimContent()
	if self.panelHookAimUComponent or self.hookContentLoading then
		return
	end

	if self.panelHookAimUContainer:CheckURLLoaded() then
		self:onHookAimContentLoaded(self.panelHookAimUContainer.content)

		return
	end

	self.hookContentLoading = true

	self.panelHookAimUContainer:LoadDefaultUrlManually(function(content)
		self.hookContentLoading = false

		if not self.view then
			return
		end

		self:onHookAimContentLoaded(content)
	end)
end

function AimUIComponent:onHookAimContentLoaded(content)
	self.hookContentLoading = false

	if IsNil(content) then
		logger:error("Failed to load hook aim content, component, url: ", self.compName, self.panelHookAimUContainer.defaultUrl)

		return
	end

	local objectReference = content:GetComponent("ObjectReference")

	self.panelHookAimUComponent = objectReference:GetRefValue("panelHookAimUComponent")

	if IsNil(self.panelHookAimUComponent) then
		logger:error("Missing panelHookAimUComponent, component, url: ", self.compName, self.panelHookAimUContainer.defaultUrl)

		return
	end

	if self.hookAimActive then
		self:tryChangeHookStage(self.hookStageIndex or 0)
	end
end

function AimUIComponent:setIsInAim(isInAim, abilityId, movableAimMode)
	self.inAimAbilityId = abilityId
	self.isInAim = isInAim
	self.aimState = isInAim and AIM_STATE_SKILL or AIM_STATE_NONE

	self:setAimControlAndTip(isInAim, movableAimMode)
	self:refreshAimView()
end

function AimUIComponent:onEnterHookSkillAim()
	self.hookAimActive = true
	self.hookStageIndex = 0

	self:setAimControlAndTip(true)

	self.aimState = AIM_STATE_HOOK_CLAW

	self:refreshAimView()
end

function AimUIComponent:onLeaveHookSkillAim()
	self.hookAimActive = false

	self:setAimControlAndTip(false)

	self.aimState = AIM_STATE_NONE

	self:refreshAimView()
end

function AimUIComponent:setAimControlAndTip(isInSkillAim, movableAimMode)
	local isConsole = ClientUtils.getAdaptionPlatform() == UIConst.PLATFORM.Console

	self.isInSkillAim = isConsole and isInSkillAim
	self.aimMovableMode = ToBool(isInSkillAim) and ToBool(movableAimMode)
	pg.global.ui.tips.isAimUIVisible = isConsole and isInSkillAim

	self:refreshHookSkillGamepadInput()
	facade:SendMessageCommand(MessageName.REFRESH_SHORTCUT_KEY)
end

function AimUIComponent:onEnterHookNormalState()
	if self.hookAimActive == nil then
		self:onEnterHookSkillAim()
	end

	self:tryChangeHookStage(0)
end

function AimUIComponent:onEnterHookFocusState()
	if self.hookAimActive == nil then
		self:onEnterHookSkillAim()
	end

	self:tryChangeHookStage(1)
end

function AimUIComponent:tryChangeHookStage(stageIdx)
	self.hookStageIndex = stageIdx

	if not self.panelHookAimUComponent then
		return
	end

	local _, curIndex = self.panelHookAimUComponent:TryGetCurrentPage("stage")
	local pageChange = stageIdx ~= curIndex

	if pageChange then
		self.panelHookAimUComponent:TryChangePage("stage", stageIdx)
	end
end

function AimUIComponent:onDestroy()
	if NotNil(self.leftStickAimBinding) then
		self.leftStickAimBinding.actionPath = nil
		self.leftStickAimBinding.luaTrigger = nil
		self.leftStickAimBinding = nil
	end

	self.isInSkillAim = false

	self:refreshHookSkillGamepadInput()

	self.panelHookAimUComponent = nil

	self:setAimControlAndTip(false)
	HudBaseComponent.onDestroy(self)
end

function AimUIComponent:initHookSkillGamepadPatch()
	if self.leftStickAimBinding then
		return
	end

	local host = self.transform or self.extInfo.parentTrans
	local leftStickAimBinding = KeyBindingPro.GetOrAddKeyBindingByName(host.gameObject, "leftStickHookAim")

	self.leftStickAimBinding = leftStickAimBinding
	leftStickAimBinding.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLeftStickMove
	leftStickAimBinding.isVirtual = true
	leftStickAimBinding.priority = 1000000

	function leftStickAimBinding.luaTrigger(inputInfo)
		if not self.leftStickAimEnabled then
			return true
		end

		pg.game.input.cameraProcessor:handleViewAxisGamepadAction(inputInfo, HotkeyConst.INPUT_PHASE_ID[inputInfo.phase], inputInfo:GetValueVec2Ex())

		return false
	end
end

function AimUIComponent:refreshHookSkillGamepadInput()
	local enabled = ToBool(self.isInSkillAim) and not ToBool(self.aimMovableMode)

	if ToBool(self.leftStickAimEnabled) == enabled then
		return
	end

	local wasEnabled = self.leftStickAimEnabled

	self.leftStickAimEnabled = enabled

	pg.game.input:setInputActionEnabled(HotkeyConst.INPUT_MAP_ACTION_KEY.Move, not enabled, HotkeyConst.INPUT_BLOCK_FLAG.Skill)

	if enabled then
		pg.global.inputMgr:SetMoveAxis(0, 0, 0)
	elseif wasEnabled then
		pg.game.input.cameraProcessor:setViewAxis(0, 0)
	end
end

return AimUIComponent
