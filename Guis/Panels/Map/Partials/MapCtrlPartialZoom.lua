-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\Partials\\MapCtrlPartialZoom.lua

local UIConst = require("Const.UIConst")
local MapZoomHelper = require("Guis.Panels.Map.MapZoomHelper")
local Const = require("Common.Const.Const")

return function(MapCtrl)
	function MapCtrl:isMapZoomInputAllowed()
		if not self.view or not self.currentZoom or self.mapDragging then
			return false
		end

		if not self:checkUIVisible() or self:checkUIClosing() then
			return false
		end

		local tool = self.view.mapScroll.zoomTool

		return not tool.muteZoom and not tool.disableZoomWhileDragging
	end

	function MapCtrl:bindMapWheelInput()
		self.mapZoomGestureListener = CS.XGUI.EventSystems.GestureEventListener.Get(self.view.mapScroll.gameObject)
		self.mapZoomWheelCallback = self.mapZoomWheelCallback or function(eventData)
			local delta = eventData.scrollDelta.y

			if delta == 0 then
				return
			end

			local wheel = pg.global.inputMgr:GetMouseScrollDelta()

			delta = wheel * delta > 0 and wheel or math.clamp(delta, -1, 1)

			self:addMapWheelZoom(delta)
		end
		self.mapZoomGestureListener.onZoom = self.mapZoomWheelCallback
	end

	function MapCtrl:unbindMapWheelInput()
		if NotNil(self.mapZoomGestureListener) then
			self.mapZoomGestureListener.onZoom = nil
		end

		self.mapZoomGestureListener, self.mapZoomWheelCallback = nil
	end

	function MapCtrl:bindMapZoomControls()
		local slider = self.view.sliderFakeUSlider

		function slider.luaPress()
			self:stopMapZoom(true)
		end

		function slider.luaValueChanged(value)
			self:setMapSliderZoom(value)
		end

		function slider.luaRelease()
			if self.mapZoomSource == UIConst.MAP_ZOOM_SOURCE.SLIDER then
				self:flushMapViewRefresh()
			end
		end

		function self.view.btnAddUButton.luaClick()
			self:scrollMap(true)
		end

		function self.view.btnReduceUButton.luaClick()
			self:scrollMap(false)
		end

		self.view.mapScroll.zoomTool.luaEndScale = nil

		self:bindMapWheelInput()
	end

	function MapCtrl:syncMapZoomControls(syncInput)
		if not self.view or not self.currentZoom then
			return
		end

		local scales = self.view.scales

		if self.mapZoomSource ~= UIConst.MAP_ZOOM_SOURCE.SLIDER then
			self.view.sliderFakeUSlider:SetValueWithoutCallback(MapZoomHelper.getSliderValue(scales, self.currentZoom))
		end

		if syncInput then
			self:bindMapWheelInput()
		end
	end

	function MapCtrl:addMapWheelZoom(delta)
		if delta == 0 or self.touchStart2Fingers or not self:isMapZoomInputAllowed() or self.view.mapScroll.zoomTool.disableContinuesSlide then
			return
		end

		if not self:startMapZoom(UIConst.MAP_ZOOM_SOURCE.WHEEL) then
			return
		end

		if self.mapZoomWheelDirection and delta * self.mapZoomWheelDirection < 0 then
			self.mapZoomTargetLog = math.log(self.currentZoom)
		end

		self.mapZoomWheelDirection = delta

		local scales = self.view.scales
		local minimum, maximum = math.log(scales[1]), math.log(scales[#scales])
		local step = (maximum - minimum) / math.max(UIConst.MAP_CONST.MOUSE_WHEEL_ZOOM_FULL_RANGE_STEPS, 1)

		self.mapZoomTargetLog = math.clamp(self.mapZoomTargetLog + delta * step, minimum, maximum)
	end

	function MapCtrl:setMapSliderZoom(value)
		if self.touchStart2Fingers or not self:startMapZoom(UIConst.MAP_ZOOM_SOURCE.SLIDER) then
			return
		end

		value = math.clamp(value, 0, 1)
		self.mapZoomTargetZoom = MapZoomHelper.getSliderZoom(self.view.scales, value)
		self.mapZoomTargetLog = math.log(self.mapZoomTargetZoom)

		self.view.sliderFakeUSlider:SetValueWithoutCallback(value)
	end

	function MapCtrl:stepMapButtonZoom(direction)
		if self.touchStart2Fingers or not self:isMapZoomInputAllowed() then
			return
		end

		local zoom = self.currentZoom

		if self.mapZoomSource == UIConst.MAP_ZOOM_SOURCE.BUTTON and self.mapZoomButtonDirection == direction then
			zoom = self.mapZoomTargetZoom
		end

		local target = MapZoomHelper.getNextZoom(self.view.scales, zoom, direction)

		if not self:startMapZoom(UIConst.MAP_ZOOM_SOURCE.BUTTON) then
			return
		end

		self.mapZoomButtonDirection = direction
		self.mapZoomTargetZoom, self.mapZoomTargetLog = target, math.log(target)
	end

	function MapCtrl:startMapZoom(source)
		if not self:isMapZoomInputAllowed() or #self.view.scales < 2 then
			return false
		end

		if self.mapZoomSource and self.mapZoomSource ~= source then
			self:stopMapZoom(true)
		end

		self.mapZoomSource = source
		self.mapZoomTargetLog = self.mapZoomTargetLog or math.log(self.currentZoom)

		if not self.mapScaleTimer then
			self.mapScaleTimer = self:startTimer(function()
				self:updateMapZoom()
			end, 0, true)
		end

		return true
	end

	function MapCtrl:setGamepadMapZoom(stickY)
		local speed = MapZoomHelper.getStickSpeed(stickY, UIConst.MAP_CONST.GAMEPAD_ZOOM_DEADZONE)

		if speed == 0 then
			self:finishGamepadMapZoom()

			return
		end

		if not self:startMapZoom(UIConst.MAP_ZOOM_SOURCE.GAMEPAD) then
			return
		end

		if self.mapZoomStickSpeed and speed * self.mapZoomStickSpeed < 0 then
			self.mapZoomTargetLog = math.log(self.currentZoom)
		end

		self.mapZoomStickSpeed = speed
	end

	function MapCtrl:finishGamepadMapZoom()
		if self.mapZoomSource ~= UIConst.MAP_ZOOM_SOURCE.GAMEPAD then
			return
		end

		if pg.game.input:isUsingGamepad() and not self:isLocationDetailOpened() then
			self:snapMapZoomToGlobal()
		end

		self:stopMapZoom(true)
	end

	function MapCtrl:addMapPinchZoom(delta)
		if not self.touchStart2Fingers or delta == 0 or not self:startMapZoom(UIConst.MAP_ZOOM_SOURCE.PINCH) then
			return
		end

		if self.mapZoomPinchDirection and delta * self.mapZoomPinchDirection < 0 then
			self.mapZoomTargetLog = math.log(self.currentZoom)
			self.mapZoomPinchDelta = 0
		end

		self.mapZoomPinchDirection = delta
		self.mapZoomPinchDelta = (self.mapZoomPinchDelta or 0) + delta
	end

	function MapCtrl:consumeMapPinchZoom()
		local scales, config = self.view.scales, UIConst.MAP_CONST
		local minimum, maximum = math.log(scales[1]), math.log(scales[#scales])
		local shortSide = math.max(1, math.min(CS.UnityEngine.Screen.width, CS.UnityEngine.Screen.height))
		local delta = (self.mapZoomPinchDelta or 0) / shortSide / math.max(config.PINCH_ZOOM_FULL_RANGE_SCREEN_RATIO, 0.01)

		self.mapZoomTargetLog = math.clamp(self.mapZoomTargetLog + delta * (maximum - minimum), minimum, maximum)
		self.mapZoomPinchDelta = 0
	end

	function MapCtrl:snapMapZoomToGlobal()
		if not self.mapZoomTargetLog or not self:isMapZoomInputAllowed() then
			return
		end

		local scales = self.view.scales
		local hasGlobalStage = #self.view.mapLevelBreakdown == 4 and #self.view.scaleBasicTable == #scales
		local zoom = MapZoomHelper.snapGlobalMinimum(scales, self.currentZoom, self.mapZoomTargetLog, hasGlobalStage, UIConst.MAP_CONST.GLOBAL_ZOOM_SNAP_RATIO)

		if zoom ~= self.currentZoom then
			self:endScale(#scales, zoom, true)
		end
	end

	function MapCtrl:updateMapZoom()
		if not self.mapZoomSource then
			return
		end

		if not self:isMapZoomInputAllowed() then
			self:stopMapZoom(false)

			return
		end

		local frame = CS.UnityEngine.Time.frameCount

		if self.mapZoomLastFrame == frame then
			return
		end

		self.mapZoomLastFrame = frame

		local dt = math.min(CS.UnityEngine.Time.unscaledDeltaTime, 0.1)
		local scales, config = self.view.scales, UIConst.MAP_CONST
		local minimum, maximum = math.log(scales[1]), math.log(scales[#scales])
		local speed = 0

		if self.mapZoomSource == UIConst.MAP_ZOOM_SOURCE.GAMEPAD then
			if not pg.game.input:isUsingGamepad() or self:isLocationDetailOpened() then
				self:stopMapZoom(true)

				return
			end

			speed = (self.mapZoomStickSpeed or 0) * (maximum - minimum) / math.max(config.GAMEPAD_ZOOM_FULL_RANGE_SECONDS, 0.01)
		elseif self.mapZoomSource == UIConst.MAP_ZOOM_SOURCE.PINCH then
			self:consumeMapPinchZoom()
		end

		local current, target = MapZoomHelper.advance(math.log(self.currentZoom), self.mapZoomTargetLog, speed, dt, config.ZOOM_FOLLOW_TIME_CONSTANT, minimum, maximum)

		self.mapZoomTargetLog = target

		local zoom = math.exp(current)

		if current == target and self.mapZoomTargetZoom then
			zoom = self.mapZoomTargetZoom
		end

		if current == minimum then
			zoom = scales[1]
		end

		if current == maximum then
			zoom = scales[#scales]
		end

		local hasGlobalStage = #self.view.mapLevelBreakdown == 4 and #self.view.scaleBasicTable == #scales

		zoom = MapZoomHelper.snapGlobalMinimum(scales, zoom, target, hasGlobalStage, config.GLOBAL_ZOOM_SNAP_RATIO)

		if zoom == scales[1] then
			current = minimum
		end

		if zoom ~= self.currentZoom then
			local stage = MapZoomHelper.getStage(scales, zoom, self.curStage, hasGlobalStage, config.ZOOM_STAGE_HYSTERESIS)

			self:endScale(stage, zoom, true)
		end

		if self.mapZoomSource ~= UIConst.MAP_ZOOM_SOURCE.GAMEPAD and self.mapZoomSource ~= UIConst.MAP_ZOOM_SOURCE.PINCH and current == target then
			self:stopMapZoom(true)
		end
	end

	function MapCtrl:stopMapZoom(flush)
		local wasActive = self.mapZoomSource ~= nil

		if self.mapScaleTimer then
			self:killTimer(self.mapScaleTimer)

			self.mapScaleTimer = nil
		end

		self.mapZoomSource = nil
		self.mapZoomTargetLog = nil
		self.mapZoomTargetZoom = nil
		self.mapZoomWheelDirection = nil
		self.mapZoomButtonDirection = nil
		self.mapZoomStickSpeed = nil
		self.mapZoomPinchDelta = nil
		self.mapZoomPinchDirection = nil

		if wasActive and self.view and self.currentZoom then
			self:syncMapZoomControls(true)

			if flush then
				self:flushMapViewRefresh()
			end
		end
	end

	function MapCtrl:finishMapPinch(flush)
		self.touchStart2Fingers = false
		self.touchCount = 0
		self.mapDragging = false

		if self.view then
			self.view.mapScroll.zoomTool.disableZoomWhileDragging = false

			self.view.mapScroll:SetScrollDisabled(false)
			self.view.mapScroll:SetDragEventEnabled(true)
		end

		self:stopMapZoom(flush)
	end

	function MapCtrl:updateMarkZoomGeometry(info)
		if not self.currentZoom or not info or IsNil(info.gameObject) or not info.gameObject.activeSelf then
			return
		end

		local zoom = self.currentZoom

		info.recTrans:SetLocalScaleEx(1 / zoom, 1 / zoom, 1)

		if info.zoomGeometryRes ~= info.resObj then
			info.zoomGeometryRes = info.resObj
			info.zoomGlowTransform, info.zoomCircleTransform = nil

			if NotNil(info.resObj) then
				if info.type == Const.MAP_CONST.TYPE.LEYLINE_TREE_CREATE or info.type == Const.MAP_CONST.TYPE.ECO_TRACE then
					info.zoomGlowTransform = info.resObj:GetComponent("ObjectReference"):GetRefValue("imgGlowUImage").transform
				elseif info.circleRadius then
					local circle = info.resObj:GetComponent("ObjectReference"):GetRefValue("circleAreaTransform")

					info.zoomCircleTransform = circle and circle.transform
				end
			end
		end

		if info.zoomGlowTransform then
			info.zoomGlowTransform:SetLocalScaleEx(zoom, zoom, 1)
		end

		if info.zoomCircleTransform then
			local diameter = pg.game.map:calRadius(self.sceneId, info.circleRadius) * zoom * 2

			info.zoomCircleTransform.sizeDelta = Vector2(diameter, diameter)
		end
	end
end
