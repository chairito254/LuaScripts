-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\HudMusicianComponent.lua

local MessageName = require("Const.MessageName")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local Class = require("Core.Framework.Class")
local HotkeyConst = require("Const.HotkeyConst")
local UIComponent = require("Guis.Helper.UIComponent")
local HudActionRegistry = require("Guis.Panels.HudV2.HudActionRegistry")
local HudMusicianComponent = Class.LightClass("HudMusicianComponent", UIComponent)
local MUSIC_HUD_HIDE_REASON = "MusicMode"
local MUSIC_LEFT_DOWN_HUD_HIDE_REASON = "MusicMainLeftDown"
local MUSIC_AUTO_PLAY_BALL_HIDE_REASON = "MusicMainAutoPlayBall"
local MUSIC_LEFT_DOWN_HUD_COMPONENTS = {
	HudSplicingCfg.LayoutName.LD
}
local MUSIC_HUD_COMPONENTS = {
	HudSplicingCfg.componentName.miniMapV2,
	HudSplicingCfg.componentName.aiHelperLit,
	HudSplicingCfg.componentName.team,
	HudSplicingCfg.componentName.quitBtn,
	HudSplicingCfg.componentName.formulaTracking,
	HudSplicingCfg.componentName.bossRushInfo,
	HudSplicingCfg.componentName.TowerInfo,
	HudSplicingCfg.componentName.temperature,
	HudSplicingCfg.componentName.chatBullet,
	HudSplicingCfg.componentName.funcList,
	HudSplicingCfg.componentName.petList,
	HudSplicingCfg.componentName.mobilePetList,
	HudSplicingCfg.componentName.skillRD,
	HudSplicingCfg.componentName.carryEntOperate,
	HudSplicingCfg.componentName.exploreBtn,
	HudSplicingCfg.componentName.aim,
	HudSplicingCfg.componentName.aimSense,
	HudSplicingCfg.componentName.interactGesture,
	HudSplicingCfg.componentName.hp,
	HudSplicingCfg.componentName.mobileHpFuse,
	HudSplicingCfg.componentName.npcDuelInCombat,
	HudSplicingCfg.componentName.playerDuelInCombat,
	HudSplicingCfg.componentName.robEggSprite,
	HudSplicingCfg.componentName.aimMobile,
	HudSplicingCfg.componentName.interactSign,
	HudSplicingCfg.componentName.mobileCarryEntOperate,
	HudSplicingCfg.componentName.switchMode,
	HudSplicingCfg.componentName.focusFrame,
	HudSplicingCfg.componentName.mobileSkill,
	HudSplicingCfg.componentName.mobile3C,
	HudSplicingCfg.componentName.mobileBallBtn,
	HudSplicingCfg.componentName.mobileExplore,
	HudSplicingCfg.componentName.mobileAddonBtn
}

HudMusicianComponent.messages = {
	[MessageName.MUSICIAN_PERFORMANCE_STATE_CHANGED] = {
		"onMusicianPerformanceStateChanged",
		true
	},
	[MessageName.MUSICIAN_PERFORMANCE_ACTIVITY_CHANGED] = {
		"onMusicianActivityChanged",
		true
	}
}

function HudMusicianComponent:onCtor()
	self._musicButton = nil
	self._musicButtonContainer = nil
	self._musicButtonLoadingContainer = nil
	self._musicButtonVisible = nil
	self._musicButtonVisibleContainer = nil
	self._musicModeActive = false
	self._musicAutoPlayActive = false
end

function HudMusicianComponent:getMusicButton()
	return self._musicButton
end

function HudMusicianComponent:onHudOpen()
	self:bindMusicButton()
	self:refreshMusicButtonVisible()

	if self._musicModeActive ~= true then
		return
	end

	self:applyMusicHudState()
end

function HudMusicianComponent:bindMusicButton()
	local layoutComponent = self.ctrl and self.ctrl.LD
	local container = layoutComponent and layoutComponent.btnMusicUContainer

	if not container then
		return
	end

	if self._musicButtonContainer ~= container then
		if self._musicButton then
			self._musicButton.luaClick = nil

			self._musicButton:SetPCAction("")

			self._musicButton = nil
		end

		self._musicButtonContainer = container
		self._musicButtonLoadingContainer = nil
	end

	if self._musicButton then
		return
	end

	local function bindContent(content)
		if self._musicButtonContainer ~= container or not content then
			return
		end

		local button = content:GetComponent("UButton")

		if not button then
			local objectReference = content:GetComponent("ObjectReference")

			if objectReference then
				button = objectReference:GetRefValue("btnMusicUButton")
			end
		end

		if not button then
			return
		end

		self._musicButton = button

		local hotKeyContent = button:GetComponent("ObjectReference"):GetRefValue("keyHotKeyContent")

		local function openMusicListen()
			if layoutComponent and layoutComponent.executeHudAction then
				layoutComponent:executeHudAction(HudActionRegistry.ACTION_ID.MUSIC)
			end
		end

		button.luaClick = openMusicListen

		button:SetPCAction(HotkeyConst.INPUT_MAP_ACTION_KEY.OpenMusic, hotKeyContent and hotKeyContent.gameObject or nil, function()
			openMusicListen()

			return false
		end)

		if hotKeyContent then
			hotKeyContent:SetHotKeyPaths(HotkeyConst.INPUT_MAP_ACTION_KEY.OpenMusic)
		end
	end

	if container:CheckURLLoaded() then
		bindContent(container.content)

		if layoutComponent and layoutComponent.refreshBottomGamepadState then
			layoutComponent:refreshBottomGamepadState()
		end
	elseif self._musicButtonLoadingContainer ~= container then
		self._musicButtonLoadingContainer = container

		container:LoadDefaultUrlManually(function(content)
			if not self.ctrl or self._musicButtonContainer ~= container then
				return
			end

			if self._musicButtonLoadingContainer == container then
				self._musicButtonLoadingContainer = nil
			end

			bindContent(content)
			self:refreshMusicButtonVisible()

			if self.ctrl and layoutComponent and layoutComponent.refreshBottomGamepadState then
				layoutComponent:refreshBottomGamepadState()
			end
		end)
	end
end

function HudMusicianComponent:refreshMusicButtonVisible()
	local ctrl = self.ctrl
	local layoutComponent = ctrl and ctrl.LD
	local musicContainer = layoutComponent and layoutComponent.btnMusicUContainer

	if not musicContainer then
		return
	end

	local hasMusicianPlaying = HudActionRegistry.hasMusicActivity()
	local visible = hasMusicianPlaying or self._musicAutoPlayActive == true

	self:bindMusicButton(visible)

	local isVisibleStateUnchanged = self._musicButtonVisibleContainer == musicContainer and self._musicButtonVisible == visible

	if isVisibleStateUnchanged then
		return
	end

	self._musicButtonVisibleContainer = musicContainer
	self._musicButtonVisible = visible

	musicContainer:SetActive(visible)

	if layoutComponent and layoutComponent.refreshBottomGamepadState then
		layoutComponent:refreshBottomGamepadState()
	end
end

function HudMusicianComponent:onMusicianActivityChanged()
	self:refreshMusicButtonVisible()
end

function HudMusicianComponent:onMusicianPerformanceStateChanged(info)
	self._musicModeActive = info ~= nil and info.isMusicianPerformanceActive == true
	self._musicAutoPlayActive = info ~= nil and info.isAutoPlay == true

	self:applyMusicHudState()
	self:refreshMusicButtonVisible()
end

function HudMusicianComponent:isMusicianPerformanceActive()
	return self._musicModeActive == true
end

function HudMusicianComponent:applyMusicHudState()
	if self._musicModeActive then
		self.ctrl:hideBaseComponentsWithState(MUSIC_HUD_COMPONENTS, MUSIC_HUD_HIDE_REASON)
	else
		self.ctrl:restoreBaseComponentsState(MUSIC_HUD_HIDE_REASON)
	end

	local shouldHideLeftDownHud = self._musicModeActive == true and self._musicAutoPlayActive ~= true

	if shouldHideLeftDownHud then
		self.ctrl:hideBaseComponentsWithState(MUSIC_LEFT_DOWN_HUD_COMPONENTS, MUSIC_LEFT_DOWN_HUD_HIDE_REASON)
	else
		self.ctrl:restoreBaseComponentsState(MUSIC_LEFT_DOWN_HUD_HIDE_REASON)
	end

	self:applyAutoPlayBallState()
end

function HudMusicianComponent:applyAutoPlayBallState()
	local layoutComponent = self.ctrl and self.ctrl.LD

	if not layoutComponent then
		return
	end

	local shouldHideBall = self._musicModeActive == true and self._musicAutoPlayActive == true

	if not shouldHideBall and layoutComponent.refreshInteractGestureBtnState then
		layoutComponent:refreshInteractGestureBtnState()
	end

	local ballComponent = layoutComponent.ball

	if not ballComponent then
		return
	end

	if shouldHideBall then
		ballComponent:tryHide(MUSIC_AUTO_PLAY_BALL_HIDE_REASON)

		if layoutComponent.uWidget then
			layoutComponent.uWidget:TryChangePage("LocState", 1)
		end

		return
	end

	ballComponent:tryShow(MUSIC_AUTO_PLAY_BALL_HIDE_REASON)

	if ballComponent._visible then
		ballComponent:refreshUIVisible()
	elseif layoutComponent.uWidget then
		layoutComponent.uWidget:TryChangePage("LocState", 1)
	end
end

function HudMusicianComponent:onDestroy()
	if self._musicButton then
		self._musicButton.luaClick = nil

		self._musicButton:SetPCAction("")

		self._musicButton = nil
	end

	self._musicButtonContainer = nil
	self._musicButtonLoadingContainer = nil
	self._musicButtonVisibleContainer = nil
	self._musicButtonVisible = nil
	self._musicModeActive = nil
	self._musicAutoPlayActive = nil

	UIComponent.onDestroy(self)
end

return HudMusicianComponent
