-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioEdit\\Component\\StudioFuncCameraModeUIComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local MessageName = require("Const.MessageName")
local Utils = require("Common.Utils.Utils")
local StudioFuncCameraModeUIComponent = Class.LightClass("StudioFuncCameraModeUIComponent", UIComponent)

StudioFuncCameraModeUIComponent.messages = {
	[MessageName.SCREEN_RESOLUTION_UPDATE] = {
		"refreshPortraitArea",
		true
	}
}
StudioFuncCameraModeUIComponent.CameraModes = {
	{
		cameraModeId = 0,
		label = "PHOTO_FREE_CAMERA"
	},
	{
		cameraModeId = 1,
		label = "PHOTO_WIDE_ANGLE"
	},
	{
		cameraModeId = 2,
		label = "PHOTO_FISH_EYE_CAMERA"
	},
	{
		selected = false,
		isPortraitMode = true,
		label = "PHOTO_PORTRAIT_MODE"
	}
}

function StudioFuncCameraModeUIComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.scrollRectUScrollRect = objectReference:GetRefValue("scrollRectUScrollRect")
	self.btnArrowLeftUButton = objectReference:GetRefValue("btnArrowLeftUButton")
	self.btnArrowRightUButton = objectReference:GetRefValue("btnArrowRightUButton")
	objectReference = self.scrollRectUScrollRect.content.transform:GetComponent("ObjectReference")
	self.cameraModeUList = objectReference:GetRefValue("cameraModeUList")
	self.cameraModeParamUList = objectReference:GetRefValue("cameraModeParamUList")
end

function StudioFuncCameraModeUIComponent:initView()
	self.btnArrowLeftUButton:SetActive(false)
	self.btnArrowRightUButton:SetActive(true)

	function self.funcListScroll(Vec2)
		self:onListScroll(Vec2)
	end

	self.scrollRectUScrollRect:RegisterToScrollEvent(self.funcListScroll)

	self.cameraModeParams = {
		{
			selected = false,
			label = "PHOTO_GRID",
			paramId = 0
		}
	}
	self.showReferenceLine = false

	self:refreshReferenceLine()

	function self.cameraModeUList.luaRenderItem(button, index, data)
		if data.isPortraitMode then
			button.buttonType = CS.XGUI.EButtonType.Default

			button:SetSelected(self.model.isPortraitMode)
		else
			button:TryChangePage("CameraMode", data.cameraModeId)
		end

		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

		ClientTextUtils.setText(txtNameUBaseText, pg.getGameString(data.label))
	end

	function self.cameraModeUList.luaClick(button, data)
		if data.isPortraitMode then
			self:setPortraitMode(not self.model.isPortraitMode)
			self.ctrl:recordHistoryStep("portrait_mode")

			return
		end

		if self.model:getCameraMode() == data.cameraModeId then
			return
		end

		self:setCameraMode(data.cameraModeId)
		self.ctrl:showParamTip(1, pg.getGameString("PHOTO_LENS"), pg.getGameString(data.label))
		self.ctrl:recordHistoryStep("camera_mode")
	end

	function self.cameraModeParamUList.luaRenderItem(button, index, data)
		button:TryChangePage("CameraModeParam", data.paramId)
	end

	function self.cameraModeParamUList.luaClick(button, data)
		self.showReferenceLine = not self.showReferenceLine
		data.selected = self.showReferenceLine

		self:refreshReferenceLine()
		self.ctrl:showParamTip(1, pg.getGameString(data.label), pg.getGameString(data.selected and "PHOTO_SHOW" or "PHOTO_HIDE"))
	end

	self:setCameraMode(self.model:getCameraMode())
	self:setPortraitMode(self.model.isPortraitMode)
end

function StudioFuncCameraModeUIComponent:onDestroy()
	self.scrollRectUScrollRect:UnRegisterToScrollEvent(self.funcListScroll)
	UIComponent.onDestroy(self)
end

function StudioFuncCameraModeUIComponent:refreshUI()
	self.cameraModeUList:SetList(self.CameraModes)
	self.cameraModeParamUList:SetList(self.cameraModeParams)
	self.cameraModeUList:SelectItem(self.model:getCameraMode())

	self.haveRefreshed = true
end

function StudioFuncCameraModeUIComponent:setCameraMode(cameraMode)
	cameraMode = tonumber(cameraMode) or self.model.CameraModeIds.FreeCamera

	if cameraMode ~= self.model.CameraModeIds.WideAngle and cameraMode ~= self.model.CameraModeIds.FishEye then
		cameraMode = self.model.CameraModeIds.FreeCamera
	end

	self.model:setCameraMode(cameraMode)
	PhotographyStudioUtils.applyCameraModeToCamera(self.ctrl:getPhotoCameraMode(), cameraMode, self.view.zoom.value)

	if self.haveRefreshed then
		self.cameraModeUList:SelectItem(cameraMode)
	end
end

function StudioFuncCameraModeUIComponent:refreshReferenceLine()
	local isPortraitMode = self.model.isPortraitMode == true

	self.view.referenceLineUWidget:SetActive(self.showReferenceLine and not isPortraitMode)
	self.view.portraitReferenceLineRectTransform.gameObject:SetActiveEx(self.showReferenceLine and isPortraitMode)
end

function StudioFuncCameraModeUIComponent:setPortraitMode(isPortraitMode)
	self.model.isPortraitMode = isPortraitMode == true

	self.view.rootComponent:TryChangePage("SceneState", self.model.isPortraitMode and 1 or 0)
	self:refreshReferenceLine()
	self:refreshPortraitArea()

	local lens = self.ctrl.funcComps[self.ctrl.Funcs.Lens]

	if lens then
		lens:refreshDofRangeUIViewSize()
	end

	if self.haveRefreshed then
		self:refreshUI()
	end
end

function StudioFuncCameraModeUIComponent:refreshPortraitArea()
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

function StudioFuncCameraModeUIComponent:applyPreset(preset)
	self:setCameraMode(preset and preset.photoCameraMode)
	self:setPortraitMode(preset and preset.isPortraitMode == true)
end

function StudioFuncCameraModeUIComponent:saveToPreset(preset)
	preset.photoCameraMode = self.model:getCameraMode()
	preset.isPortraitMode = self.model.isPortraitMode
end

function StudioFuncCameraModeUIComponent:onListScroll(Vec2)
	self.btnArrowLeftUButton:SetActive(Vec2.x > 0)
	self.btnArrowRightUButton:SetActive(Vec2.x < 1)
end

return StudioFuncCameraModeUIComponent
