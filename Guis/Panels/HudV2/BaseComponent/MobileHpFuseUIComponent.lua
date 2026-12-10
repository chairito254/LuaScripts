-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\MobileHpFuseUIComponent.lua

local UIConst = require("Const.UIConst")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetData = require("Data.pet_data")
local BuffUIUtils = require("Utils.BuffUIUtils")
local SysConfigData = require("Data.sys_config_data")
local ClientConst = require("Const.ClientConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local HpUIComponent = require("Guis.Panels.HudV2.BaseComponent.HpUIComponent")
local Class = require("Core.Framework.Class")
local HudDistanceUIComponent = require("Guis.Helper.HudDistanceUIComponent")
local HudDistanceConst = require("Const.HudDistanceConst")
local MobileHpFuseUIComponent = Class.LightClass("MobileHpFuseUIComponent", HpUIComponent)
local Utils = require("Common.Utils.Utils")
local MessageName = require("Const.MessageName")
local TimerManager = require("Core.Timer.TimerManager")
local ClientUtils = require("Utils.ClientUtils")
local FUSE_STATE = "FuseState"
local FUSE_TEXT_KEYS = {
	[0] = "LINK",
	"UNLINK",
	"TEMPORARY_LINK",
	"EXIT_TEMPORARY_LINK"
}

function MobileHpFuseUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.panel = objectReference:GetRefValue("panel")
	self.possessedBtn = objectReference:GetRefValue("btnHeadUButton")
	self.fuseText = objectReference:GetRefValue("fuseText")
	self.hPFuseUContainer = objectReference:GetRefValue("hPFuseUContainer")
	self.petTip = objectReference:GetRefValue("petTip")
	self.disconnectNode = objectReference:GetRefValue("disconnectNode")

	if IsNil(self.disconnectNode) then
		local disconnectTransform = self.transform:Find("VXNode/Disconnect")

		if not IsNil(disconnectTransform) then
			self.disconnectNode = disconnectTransform:GetComponent("UContainer")
		end
	end
end

function MobileHpFuseUIComponent:initView()
	self.hudDistanceComponent = HudDistanceUIComponent.new(self, self.possessedBtn.transform, {
		group = HudDistanceConst.GROUPS[2]
	})
	self.petTipHudDistanceComponent = HudDistanceUIComponent.new(self, self.petTip.transform, {
		group = HudDistanceConst.GROUPS[2]
	})
	self.visibleData = self.visibleData or {}

	if pg.me and pg.me.inTeammateView then
		self.visibleData.teammateView = false
	else
		self.visibleData.teammateView = nil
	end

	function self.possessedBtn.luaPress()
		self:shapeShifting()
	end

	self.hPFuseUContainer.defaultUrl = "$UI_Node_HUD_HP.prefab"

	if not self.hPFuseUContainer:CheckURLLoaded() then
		self.hPFuseUContainer:LoadDefaultUrlManually(function(content)
			self:onHealBarLoaded(content)
		end)
	else
		self:onHealBarLoaded(self.hPFuseUContainer.content)
	end

	self:preRefreshFuseBtn()

	self.buffDisappearHintTimer = {}

	self:tryConsumeQuickEnterControlMode()
end

function MobileHpFuseUIComponent:onTeammateViewChange()
	MobileHpFuseUIComponent.super.onTeammateViewChange(self)
	self:setFuseBtnVisible("teammateView", not pg.me.inTeammateView)
end

function MobileHpFuseUIComponent:onHealBarLoaded(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.rootComponent = objectReference:GetRefValue("rootComponent")
	self.myHp = objectReference:GetRefValue("myHp")
	self.myHpText = objectReference:GetRefValue("myHpText")
	self.myShield = objectReference:GetRefValue("myShield")
	self.buffUList = objectReference:GetRefValue("buffUList")
	self.epListUList = objectReference:GetRefValue("epListUList")
	self.breakUHealthbar = objectReference:GetRefValue("breakUHealthbar")
	self.breakUCountDown = objectReference:GetRefValue("breakUCountDown")
	self.bloodUComponent = objectReference:GetRefValue("bloodUComponent")
	self.changeBossHpUContainer = objectReference:GetRefValue("changeBossHpUContainer")
	self.barDeadHPUHealthbar = objectReference:GetRefValue("barDeadHPUHealthbar")
	self.normalUWidget = objectReference:GetRefValue("normalUWidget")
	self.breakCountDown = objectReference:GetRefValue("breakUCountDown")
	self.vxCountdownAnimation = objectReference:GetRefValue("vxCountdownAnimation")
	self.breakInAnimation = objectReference:GetRefValue("breakInAnimation")
	self.breakCountDownBarBreak = objectReference:GetRefValue("barBreakUHealthbar")
	self.oneBallEpValue = SysConfigData.EP_VALUE_PER_BALL or 1
	self.epBalls = {}
	self.specialTempEpBalls = {}
	self.finalEpBalls = {}
	self.dirtyEpIndex = {}
	self.specialTempEpBallBuffData = {}

	function self.buffUList.luaRenderItem(button, index, data)
		BuffUIUtils.setBuffInfo(button, data)
	end

	function self.buffUList.luaClick(button, data)
		local info = data

		info.targetRect = button
		info.autoVer = true

		pg.global.ui:open(UIConst.UI_ID_COMMON_BUFF_INFO_TIP, info)
	end

	if self.epListUList then
		function self.epListUList.luaRenderItem(button, index, data)
			button:TryChangePage("state", data.state)

			button:GetComponent("ObjectReference"):GetRefValue("progressUImage").fillAmount = data.progress
		end
	end

	self.hpMaxLimitComp:onBind(objectReference)
	self:refreshStatusVisible(true)
	self:initFuseState()
	self:refreshStatus()
	self:onExtraTempPetStateChange()

	if pg.me and pg.me.EXTRA_TEMP_PET_ST and pg.me:EXTRA_TEMP_PET_ST() then
		self:refreshEpBoss()
	end

	if Utils.isPlayer(pg.pawn) then
		self:onControlChanged(false)
	else
		self:onControlChanged(true)
	end
end

function MobileHpFuseUIComponent:refreshFuseText(isControllingPet)
	self:refreshFuseState(isControllingPet)
end

function MobileHpFuseUIComponent:refreshFuseBtnVisible(forceRefreshFuse)
	MobileHpFuseUIComponent.super.refreshFuseBtnVisible(self, forceRefreshFuse)
	LuaUIUtils.setUIVisible(self.fuseText, self.fuseBtnVisible)
	LuaUIUtils.setUIVisible(self.disconnectNode, self.fuseBtnVisible)
end

function MobileHpFuseUIComponent:refreshFuseState(isControllingPet)
	if not self.panel then
		return
	end

	self:refreshStatusVisible()

	local player = pg.me
	local isQuickLink = player and player:isQuickLinkControlling()

	if isControllingPet == nil then
		isControllingPet = player and player:isControllingEgg() or pg.pawn and not Utils.isPlayer(pg.pawn)
	end

	local page = self.petTipPromptVisible and 2 or isQuickLink and 3 or isControllingPet and 1 or 0

	self.panel:TryChangePage(FUSE_STATE, page)
	ClientTextUtils.setText(self.fuseText, pg.getGameString(FUSE_TEXT_KEYS[page]))

	if page == 3 then
		self:refreshDisconnectPetIcon()
	else
		self.disconnectNodeRequest = nil
		self.imgIcon = nil
	end
end

function MobileHpFuseUIComponent:refreshDisconnectPetIcon()
	local container = self.disconnectNode
	local player = pg.me

	if IsNil(container) or not player or not player:isQuickLinkControlling() then
		return
	end

	local loading = self.disconnectNodeRequest

	if loading and loading.container == container and loading.player == player then
		return
	end

	local request = {
		container = container,
		player = player
	}

	self.disconnectNodeRequest = request

	container:SetUrlWithCallback("$UI_Node_FuseBtnPanel_Disconnect.prefab", function(go)
		if self.disconnectNodeRequest ~= request then
			return
		end

		self.disconnectNodeRequest = nil

		if self.disconnectNode ~= container or pg.me ~= player or IsNil(go) or self.petTipPromptVisible or not player:isQuickLinkControlling() then
			return
		end

		self:refreshStatusVisible()

		local objectReference = go.transform:GetComponent("ObjectReference")
		local button = objectReference:GetRefValue("btnDisconnect")

		function button.luaPress()
			if self.disconnectNode == container and pg.me == player and not self.petTipPromptVisible and player:isQuickLinkControlling() then
				self:shapeShifting()
			end
		end

		local petInfo = player:getPetInfo(player:getQuickLinkPetId())
		local petData = petInfo and PetData[petInfo.templateId]

		if not petData then
			return
		end

		self.imgIcon = objectReference:GetRefValue("imgIcon")

		if not IsNil(self.imgIcon) then
			local image = self.imgIcon:GetComponent("UImage")

			image.url = LuaUIUtils.getPetIcon(petData.iconName, LuaUIUtils.PET_ICON, petInfo.label, petInfo.gender)
		end
	end)
end

function MobileHpFuseUIComponent:onCombatPetChange()
	MobileHpFuseUIComponent.super.onCombatPetChange(self)

	if not self:isHomeLand() then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.User1)

		local curPetEntity = pg.me:getCurPetEntity()
		local bloodUComponentVisible = ToBool(curPetEntity) and not pg.me:EXTRA_TEMP_PET_ST()

		if self.bloodUComponent and self.bloodUComponentVisible ~= bloodUComponentVisible then
			self.bloodUComponentVisible = bloodUComponentVisible

			LuaUIUtils.setUIVisible(self.bloodUComponent, bloodUComponentVisible)
		end

		self:setEpListVisible(bloodUComponentVisible)
	end
end

function MobileHpFuseUIComponent:triggerSwitchFailedEffect()
	return
end

function MobileHpFuseUIComponent:refreshCanCombine()
	if not self.rootComponent then
		return
	end

	if not pg.game:checkModuleEnable(ClientConst.ModuleKey.PetLink) then
		self.rootComponent:TryChangePage("canCombine", 2)

		return
	end

	if not self:isHomeLand() then
		self.rootComponent:TryChangePage("canCombine", 0)
	else
		local canCombine = self.canSwitch and pg.me:checkPetControlUnlock()

		self.rootComponent:TryChangePage("canCombine", canCombine and 0 or 1)
	end
end

function MobileHpFuseUIComponent:hideQuickLinkPromptAnim(result)
	self:_killQuickLinkProgressAnim()
end

function MobileHpFuseUIComponent:exitQuickLinkRunningAnim()
	self.petTipPromptVisible = false

	self:refreshFuseState()
end

function MobileHpFuseUIComponent:showQuickLinkPromptAnim(info)
	local button = info.oc:GetComponent("UButton")

	function button.luaPress()
		self:shapeShifting()
	end

	self.petTipPromptVisible = true

	self:refreshFuseState()
end

function MobileHpFuseUIComponent:cancelQuickLinkOnTimeoutAnim()
	self.petTipPromptVisible = false

	self:refreshFuseState()
end

function MobileHpFuseUIComponent:killQuickLinkOnCombatAnim()
	self:_killQuickLinkProgressAnim()
end

function MobileHpFuseUIComponent:_killQuickLinkProgressAnim()
	if self.petTip.content then
		local objectReference = self.petTip.content.transform:GetComponent("ObjectReference")
		local progress = objectReference:GetRefValue("progress")

		progress:KillProcessAnim()
	end

	self.petTipPromptVisible = false

	self:refreshFuseState()
end

function MobileHpFuseUIComponent:onInteractGestureStateChanged()
	if pg.game.social.interactGestureComponent:checkInteractGesturePlaying() then
		self:hide()
	else
		self:show()
	end
end

function MobileHpFuseUIComponent:onDestroy()
	self.disconnectNodeRequest = nil
	self.imgIcon = nil
	self.petTipPromptVisible = nil

	MobileHpFuseUIComponent.super.onDestroy(self)

	if self.teammateViewTimer then
		TimerManager.removeTimer(self.teammateViewTimer)

		self.teammateViewTimer = nil
	end
end

function MobileHpFuseUIComponent:playShowAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function MobileHpFuseUIComponent:playHideAnim()
	if self.uWidget then
		self.uWidget:InvokeCallback(CS.XGUI.EInvokeTime.Hide)
	end
end

function MobileHpFuseUIComponent:preRefreshFuseBtn()
	LuaUIUtils.setUIVisible(self.possessedBtn, false)
end

return MobileHpFuseUIComponent
