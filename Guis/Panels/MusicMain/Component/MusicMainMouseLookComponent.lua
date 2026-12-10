-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicMain\\Component\\MusicMainMouseLookComponent.lua

local Class = require("Core.Framework.Class")
local TimerManager = require("Core.Timer.TimerManager")
local HotkeyConst = require("Const.HotkeyConst")
local UIComponent = require("Guis.Helper.UIComponent")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local MusicMainMouseLookComponent = Class.LightClass("MusicMainMouseLookComponent", UIComponent)
local MUSIC_GAMEPAD_ZOOM_IN_PATH = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadLT
local MUSIC_GAMEPAD_ZOOM_OUT_PATH = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRT
local MUSIC_GAMEPAD_ZOOM_INTERVAL = 0.05

function MusicMainMouseLookComponent:ctor(parent, view)
	UIComponent.ctor(self, parent, view.transform)

	self.mouseLookActive = false
	self.musicMouseRightLookBind = nil
	self.musicViewAxisBind = nil
	self.musicCameraDragBind = nil
	self.musicShowCursorBlockBind = nil
	self.musicGamepadZoomInBind = nil
	self.musicGamepadZoomOutBind = nil
	self.musicGamepadZoomInTimer = nil
	self.musicGamepadZoomOutTimer = nil
end

function MusicMainMouseLookComponent:onOpen()
	self:enterMusicMouseLook()
end

function MusicMainMouseLookComponent:isMouseLookActive()
	return self.mouseLookActive
end

function MusicMainMouseLookComponent:enterMusicMouseLook()
	self.mouseLookActive = false

	self:bindMusicShowCursorBlock()
	self:bindMusicMouseLeftLook()
	self:bindMusicViewAxis()
	self:bindMusicMobileCameraDrag()
	self:bindMusicGamepadZoom()
	pg.global.ui:refreshLockCursor()
end

function MusicMainMouseLookComponent:exitMusicMouseLook()
	self.mouseLookActive = false

	pg.game.input:setViewAxis(0, 0)
	self:stopMusicGamepadZoom("musicGamepadZoomInTimer")
	self:stopMusicGamepadZoom("musicGamepadZoomOutTimer")
	self:unbindMusicShowCursorBlock()
	self:unbindMusicMouseLeftLook()
	self:unbindMusicViewAxis()
	self:unbindMusicMobileCameraDrag()
	self:unbindMusicGamepadZoom()
	pg.global.ui:refreshLockCursor()
end

function MusicMainMouseLookComponent:bindMusicShowCursorBlock()
	if self.musicShowCursorBlockBind then
		return
	end

	local bind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.transform.gameObject, "MusicShowCursorBlock")

	bind.isVirtual = true
	bind.priority = -1
	bind.actionPath = "Camera/ShowCursor"

	function bind.luaTrigger()
		return false
	end

	self.musicShowCursorBlockBind = bind
end

function MusicMainMouseLookComponent:bindMusicMouseLeftLook()
	if self.musicMouseRightLookBind then
		return
	end

	local bind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.transform.gameObject, "MusicMouseRightLook")

	bind.isVirtual = true
	bind.priority = -1
	bind.actionPath = "Raw/MouseLeft"

	function bind.luaTrigger(inputInfo)
		local isMobile = pg.global.ui:runPlatformByMobile()

		if inputInfo.phase == "Canceled" then
			self:setMusicMouseLookActive(false)

			return not isMobile
		end

		if isMobile then
			return false
		end

		if inputInfo.phase == "Performed" then
			self:setMusicMouseLookActive(true)
		end

		return true
	end

	self.musicMouseRightLookBind = bind
end

function MusicMainMouseLookComponent:bindMusicViewAxis()
	if self.musicViewAxisBind then
		return
	end

	local bind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.transform.gameObject, "MusicViewAxis")

	bind.isVirtual = true
	bind.priority = -1
	bind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.Camera_ViewAxis

	function bind.luaTrigger(inputInfo)
		if pg.global.ui:runPlatformByMobile() then
			return false
		end

		if not self.mouseLookActive and inputInfo.phase == "Performed" then
			pg.game.input:setViewAxis(0, 0)

			return false
		end

		return true
	end

	self.musicViewAxisBind = bind
end

function MusicMainMouseLookComponent:bindMusicMobileCameraDrag()
	if not pg.global.ui:runPlatformByMobile() then
		return
	end

	if self.musicCameraDragBind then
		return
	end

	local dragListener = self.view.cameraCtrlUWidget

	function dragListener.luaDragUpdate(x, y)
		if x ~= 0 or y ~= 0 then
			local camera = pg.game.camera
			local playerCameraMode = camera and camera.playerCameraMode

			if playerCameraMode then
				playerCameraMode:onManualViewInput()
			end

			pg.game.input:setViewAxisByFrameDeltaPixel(x, y)
		end
	end

	function dragListener.luaEndDrag()
		pg.game.input:setViewAxisByDeltaPixel(0, 0)
	end

	self.musicCameraDragBind = dragListener
end

function MusicMainMouseLookComponent:bindMusicGamepadZoom()
	if self.musicGamepadZoomInBind or self.musicGamepadZoomOutBind then
		return
	end

	self.musicGamepadZoomInBind = self:createMusicGamepadZoomBinding("MusicGamepadZoomIn", MUSIC_GAMEPAD_ZOOM_IN_PATH, -1, "musicGamepadZoomInTimer")
	self.musicGamepadZoomOutBind = self:createMusicGamepadZoomBinding("MusicGamepadZoomOut", MUSIC_GAMEPAD_ZOOM_OUT_PATH, 1, "musicGamepadZoomOutTimer")
end

function MusicMainMouseLookComponent:createMusicGamepadZoomBinding(name, actionPath, deltaZoom, timerKey)
	local bind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.transform.gameObject, name)

	bind.isVirtual = true
	bind.priority = -1
	bind.actionPath = actionPath

	function bind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:startMusicGamepadZoom(timerKey, deltaZoom)
		elseif inputInfo.phase == "Canceled" then
			self:stopMusicGamepadZoom(timerKey)
		end

		return true
	end

	return bind
end

function MusicMainMouseLookComponent:startMusicGamepadZoom(timerKey, deltaZoom)
	if self[timerKey] then
		return
	end

	local function zoomFunc()
		pg.game.camera:zoom(deltaZoom)
	end

	zoomFunc()

	self[timerKey] = TimerManager.addRepeatTimer(MUSIC_GAMEPAD_ZOOM_INTERVAL, zoomFunc)
end

function MusicMainMouseLookComponent:stopMusicGamepadZoom(timerKey)
	local timerId = self[timerKey]

	if not timerId then
		return
	end

	TimerManager.removeTimer(timerId)

	self[timerKey] = nil
end

function MusicMainMouseLookComponent:unbindMusicShowCursorBlock()
	if self.musicShowCursorBlockBind then
		self.musicShowCursorBlockBind.luaTrigger = nil
		self.musicShowCursorBlockBind = nil
	end
end

function MusicMainMouseLookComponent:unbindMusicMouseLeftLook()
	if self.musicMouseRightLookBind then
		self.musicMouseRightLookBind.luaTrigger = nil
		self.musicMouseRightLookBind = nil
	end
end

function MusicMainMouseLookComponent:unbindMusicViewAxis()
	if self.musicViewAxisBind then
		self.musicViewAxisBind.luaTrigger = nil
		self.musicViewAxisBind = nil
	end
end

function MusicMainMouseLookComponent:unbindMusicMobileCameraDrag()
	if not self.musicCameraDragBind then
		return
	end

	self.musicCameraDragBind.luaDragUpdate = nil
	self.musicCameraDragBind.luaEndDrag = nil
	self.musicCameraDragBind = nil
end

function MusicMainMouseLookComponent:unbindMusicGamepadZoom()
	if self.musicGamepadZoomInBind then
		self.musicGamepadZoomInBind.luaTrigger = nil
		self.musicGamepadZoomInBind = nil
	end

	if self.musicGamepadZoomOutBind then
		self.musicGamepadZoomOutBind.luaTrigger = nil
		self.musicGamepadZoomOutBind = nil
	end
end

function MusicMainMouseLookComponent:setMusicMouseLookActive(active)
	if self.mouseLookActive == active then
		return
	end

	self.mouseLookActive = active

	if not active then
		pg.game.input:setViewAxis(0, 0)
	end

	pg.global.ui:refreshLockCursor()
end

function MusicMainMouseLookComponent:onDestroy()
	self:exitMusicMouseLook()

	self.view = nil

	UIComponent.onDestroy(self)
end

return MusicMainMouseLookComponent
