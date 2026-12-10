-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Photo\\Component\\PhotoFuncCameraModeUIComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("PhotoFuncCameraModeUIComponent")
local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local PhotoFuncCameraModeUIComponent = Class.LightClass("PhotoFuncCameraModeUIComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")
local MessageName = require("Const.MessageName")
local Utils = require("Common.Utils.Utils")

PhotoFuncCameraModeUIComponent.messages = {
	[MessageName.SCREEN_RESOLUTION_UPDATE] = {
		"refreshPortraitArea",
		true
	}
}
PhotoFuncCameraModeUIComponent.CameraModeIds = {
	WideAngle = 1,
	FreeCamera = 0,
	FishEye = 2
}
PhotoFuncCameraModeUIComponent.CameraModes = {
	{
		label = "PHOTO_FREE_CAMERA",
		checkShow = "isShowCameraMode",
		cameraModeId = PhotoFuncCameraModeUIComponent.CameraModeIds.FreeCamera
	},
	{
		label = "PHOTO_WIDE_ANGLE",
		checkShow = "isShowCameraMode",
		cameraModeId = PhotoFuncCameraModeUIComponent.CameraModeIds.WideAngle
	},
	{
		label = "PHOTO_FISH_EYE_CAMERA",
		checkShow = "isShowCameraMode",
		cameraModeId = PhotoFuncCameraModeUIComponent.CameraModeIds.FishEye
	},
	{
		selected = false,
		label = "PHOTO_PORTRAIT_MODE",
		isPortraitMode = true
	},
	{
		selected = false,
		label = "PHOTO_GRID",
		isReferenceLine = true
	}
}

function PhotoFuncCameraModeUIComponent:onCtor(info)
	if not info then
		return
	end

	self.preset = info.preset
end

function PhotoFuncCameraModeUIComponent:findObjects()
	self.photoCameraZoomUpdateCurve = pg.global.cameraMgr.vcManager:GetPhotoCameraZoomUpdateCurve()
	self.photoCameraZoomUpdateCurveWildAngle = pg.global.cameraMgr.vcManager:GetPhotoCameraZoomUpdateCurveWideAngle()
	self.photoCameraZoomUpdateCurveFishEye = pg.global.cameraMgr.vcManager:GetPhotoCameraZoomUpdateCurveFishEye()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.scrollRectUScrollRect = self.objectReference:GetRefValue("scrollRectUScrollRect")
	self.btnArrowLeftUButton = self.objectReference:GetRefValue("btnArrowLeftUButton")
	self.btnArrowRightUButton = self.objectReference:GetRefValue("btnArrowRightUButton")

	local objectReference = self.scrollRectUScrollRect.content.transform:GetComponent("ObjectReference")

	self.cameraModeUList = objectReference:GetRefValue("cameraModeUList")
end

function PhotoFuncCameraModeUIComponent:initView()
	self:initPhotoCameraMode()
end

function PhotoFuncCameraModeUIComponent:onRefreshPhotoType()
	if not self.ctrl:isShowCameraMode() then
		return
	end
end

function PhotoFuncCameraModeUIComponent:onDestroy()
	self.scrollRectUScrollRect:UnRegisterToScrollEvent(self.funcListScroll)
	UIComponent.onDestroy(self)
end

function PhotoFuncCameraModeUIComponent:initPhotoCameraMode()
	self.btnArrowLeftUButton:SetActive(false)
	self.btnArrowRightUButton:SetActive(false)

	function self.funcListScroll(Vec2)
		self:onListScroll(Vec2)
	end

	self.scrollRectUScrollRect:RegisterToScrollEvent(self.funcListScroll)

	self.showReferenceLine = false

	self.model:setCameraMode(self.CameraModeIds.FreeCamera)
	self:refreshReferenceLine()

	function self.cameraModeUList.luaRenderItem(button, index, data)
		if data.isPortraitMode then
			button.buttonType = CS.XGUI.EButtonType.Default

			button:SetSelected(self.model.isPortraitMode)
		elseif data.isReferenceLine then
			button.buttonType = CS.XGUI.EButtonType.Default

			button:SetSelected(self.showReferenceLine)
		else
			button:TryChangePage("CameraMode", data.cameraModeId)
		end

		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

		ClientTextUtils.setText(txtNameUBaseText, pg.getGameString(data.label))
		button:SetActive(data.isPortraitMode or data.isReferenceLine or self.ctrl:isShowCameraMode())
	end

	function self.cameraModeUList.luaClick(button, data)
		if data.isPortraitMode then
			self:setPortraitMode(not self.model.isPortraitMode)
			button:SetSelected(self.model.isPortraitMode)

			return
		end

		if data.isReferenceLine then
			self.showReferenceLine = not self.showReferenceLine

			self:refreshReferenceLine()
			button:SetSelected(self.showReferenceLine)
			self.ctrl:showParamTip(1, pg.getGameString(data.label), pg.getGameString(self.showReferenceLine and "PHOTO_SHOW" or "PHOTO_HIDE"))

			return
		end

		self.model:setCameraMode(data.cameraModeId)
		self:setFov(self.view.zoom.value)
		self.ctrl:showParamTip(1, pg.getGameString("PHOTO_LENS"), pg.getGameString(data.label))
	end

	self:applyPreset(self.preset)
end

function PhotoFuncCameraModeUIComponent:refreshUI()
	self.cameraModeUList:SetList(self.CameraModes)
	self:onListScroll(self.scrollRectUScrollRect.normalizedScrollPosition)

	if not self.haveRefreshed then
		self.haveRefreshed = true
	end

	local mode = self.model:getCameraMode()

	if mode == self.CameraModeIds.FreeCamera then
		self.cameraModeUList:SelectItem(0)
	elseif mode == self.CameraModeIds.WideAngle then
		self.cameraModeUList:SelectItem(1)
	elseif mode == self.CameraModeIds.FishEye then
		self.cameraModeUList:SelectItem(2)
	else
		self.cameraModeUList:SelectItem(0)
	end
end

function PhotoFuncCameraModeUIComponent:applyPreset(preset)
	self:applyCameraModePreset(preset)
end

function PhotoFuncCameraModeUIComponent:refreshReferenceLine()
	local isPortraitMode = self.model.isPortraitMode == true

	self.view.referenceLineUWidget:SetActive(self.showReferenceLine and not isPortraitMode)
	self.view.portraitReferenceLineRectTransform.gameObject:SetActiveEx(self.showReferenceLine and isPortraitMode)
end

function PhotoFuncCameraModeUIComponent:setPortraitMode(isPortraitMode)
	self.model.isPortraitMode = isPortraitMode == true

	self.view.rootComponent:TryChangePage("SceneState", self.model.isPortraitMode and 1 or 0)
	self:refreshReferenceLine()
	self:refreshPortraitArea()

	local lens = self.ctrl.funcComps and self.ctrl.funcComps[self.ctrl.Funcs.Lens]

	if lens then
		lens:refreshDofRangeUIViewSize()
	end
end

function PhotoFuncCameraModeUIComponent:refreshPortraitArea()
	if not self.model.isPortraitMode then
		return
	end

	Utils.updatePhotoPortraitArea(self.view.portraitAreaRectTransform)
	self:startFrameTimer(function()
		if self.model.isPortraitMode then
			Utils.updatePhotoPortraitArea(self.view.portraitAreaRectTransform)
		end
	end, 2)
end

function PhotoFuncCameraModeUIComponent:applyCameraModePreset(preset)
	if preset and preset.photoCameraMode then
		if type(preset.photoCameraMode) == "userdata" then
			self.model:setCameraMode(preset.photoCameraMode:GetHashCode())
		else
			self.model:setCameraMode(tonumber(preset.photoCameraMode))
		end
	end

	self:setFov(self.view.zoom.value)
	self:setPortraitMode(type(preset) == "table" and preset.isPortraitMode == true)

	if self.haveRefreshed then
		self:refreshUI()
	end
end

function PhotoFuncCameraModeUIComponent:saveToPreset(preset)
	preset.photoCameraMode = self.model:getCameraMode()
	preset.isPortraitMode = self.model.isPortraitMode
end

function PhotoFuncCameraModeUIComponent:refreshPhotoCameraMode()
	self.cameraModeUList:SetList(self.CameraModes)
	self:onListScroll(self.scrollRectUScrollRect.normalizedScrollPosition)
end

function PhotoFuncCameraModeUIComponent:setFov(value)
	local cameraMode = self.model:getCameraMode()

	pg.game.camera.photoCameraMode.cameraMode:EnableFishEye(cameraMode == self.CameraModeIds.FishEye)

	if cameraMode == self.CameraModeIds.FreeCamera then
		value = self.photoCameraZoomUpdateCurve:Evaluate(value)
	elseif cameraMode == self.CameraModeIds.WideAngle then
		value = self.photoCameraZoomUpdateCurveWildAngle:Evaluate(value)
	elseif cameraMode == self.CameraModeIds.FishEye then
		value = self.photoCameraZoomUpdateCurveFishEye:Evaluate(value)
	end

	pg.game.camera.photoCameraMode:zoom(value)
end

function PhotoFuncCameraModeUIComponent:refreshFishEyeEffect(photoType)
	if photoType == "Follow" then
		pg.game.camera.photoCameraMode.cameraMode:EnableFishEye(false)
	else
		local cameraMode = self.model:getCameraMode()

		pg.game.camera.photoCameraMode.cameraMode:EnableFishEye(cameraMode == self.CameraModeIds.FishEye)
	end
end

function PhotoFuncCameraModeUIComponent:onListScroll(Vec2)
	local needScrollable = self.scrollRectUScrollRect.needScrollable

	self.btnArrowLeftUButton:SetActive(needScrollable and Vec2.x > 0)
	self.btnArrowRightUButton:SetActive(needScrollable and Vec2.x < 1)
end

return PhotoFuncCameraModeUIComponent
