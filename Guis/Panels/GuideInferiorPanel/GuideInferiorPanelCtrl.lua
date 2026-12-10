-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GuideInferiorPanel\\GuideInferiorPanelCtrl.lua

local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local ClientTextUtils = require("Utils.ClientTextUtils")
local GuideUtils = require("Utils.GuideUtils")
local TimerManager = require("Core.Timer.TimerManager")
local GuideInferiorPanelCtrl = Class.LightClass("GuideInferiorPanelCtrl", UICtrl)
local PREFAB_URL = "$UI_Node_Guide_Inferior.prefab"
local GAMEPAD_ACTION = "Hud/OpenTeam"

function GuideInferiorPanelCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self:clearInferiorGuide()
	self:setIsModel(false)

	self.inferiorInfo = info

	local floating = info.groupDirectionMethod == Const.GUIDE_DIRECTION_TYPE.GUIDE_PORINT_TYPE_CONTROL
	local container = self.view.inferiorContainer
	local parentRect = floating and self.view.floatingNodeRect or self.view.fixedNodeRect
	local containerRect = container.rectTransform

	containerRect:SetParent(parentRect, false)

	containerRect.anchorMin = Vector2(0.5, 0.5)
	containerRect.anchorMax = Vector2(0.5, 0.5)
	containerRect.pivot = Vector2(0.5, 0.5)
	containerRect.localScale = Vector3.one
	containerRect.anchoredPosition3D = Vector3.zero
	containerRect.localPosition = Vector3.zero

	self.view.fixedNodeRect.gameObject:SetActiveEx(not floating)
	self.view.floatingNodeRect.gameObject:SetActiveEx(floating)
	container:SetUrlWithCallback(PREFAB_URL, function(content)
		if self.inferiorInfo ~= info or IsNil(content) then
			return
		end

		content.renderOpacity = 0
		content.enabledConstrainToScreen = false

		local rect = content.rectTransform

		rect.localScale = Vector3.one
		rect.pivot = Vector2(0.5, 0.5)
		rect.anchoredPosition3D = Vector3.zero
		rect.localPosition = Vector3.zero

		local objectReference = content:GetComponent("ObjectReference")
		local textName = objectReference:GetRefValue("textName")
		local textContent = objectReference:GetRefValue("textContent")
		local textTips = objectReference:GetRefValue("textTips")
		local closeBtn = objectReference:GetRefValue("closeBtn")
		local keyHotKeyContent = objectReference:GetRefValue("keyHotKeyContent")

		ClientTextUtils.setText(textName, pg.getLocalizationText(info.groupName, {
			iconSuffix = Const.TMP_FONT_RES_SUFFIX.DARK
		}))
		ClientTextUtils.setText(textContent, pg.getLocalizationText(info.groupMsg, {
			iconSuffix = Const.TMP_FONT_RES_SUFFIX.DARK
		}))
		ClientTextUtils.setText(textTips, pg.getLocalizationText(pg.getGameString("START_GROUP_GUIDE"), {
			iconSuffix = Const.TMP_FONT_RES_SUFFIX.DARK
		}))

		function closeBtn.luaClick()
			if self.inferiorInfo == info and info.onStartGuide then
				info.onStartGuide(info.guideId)
			end
		end

		closeBtn:SetGamepadAction(GAMEPAD_ACTION, keyHotKeyContent.gameObject)
		TimerManager.addNextFrameCb(function()
			if self.inferiorInfo ~= info or IsNil(content) then
				return
			end

			if floating then
				local target = info.targetBtnTrans

				if IsNil(target) then
					target = GuideUtils.getFocusTarget(info.groupDirectionParams)
				end

				if IsNil(target) then
					pg.game.guide:closeInferiorGuide(info.guideId)

					return
				end

				self:positionFloatingGuide(content, target, info.groupOrientation)
			else
				containerRect.anchoredPosition3D = Vector3.zero
				containerRect.localPosition = Vector3.zero
			end

			content.renderOpacity = 1
		end)
	end)
end

function GuideInferiorPanelCtrl:positionFloatingGuide(content, target, orientation)
	local containerRect = self.view.inferiorContainer.rectTransform
	local proxyObject = CS.UnityEngine.GameObject("GuideInferiorPopupProxy", typeof(CS.UnityEngine.RectTransform))

	proxyObject.layer = self.view.gameObject.layer

	local proxyRect = proxyObject.transform

	proxyRect:SetParent(containerRect.parent, false)

	proxyRect.localScale = containerRect.localScale
	self.popupProxy = proxyObject:AddComponent(typeof(CS.XGUI.UPopupForm))

	self.popupProxy:SetInstanceId("GuideInferiorPopup")
	self.popupProxy:SetAutoClose(false)
	self.popupProxy:SetModal(false)
	self.popupProxy:SetHierarchy(1, 0)

	local directions = {
		CS.XGUI.EPopupDirection.Up,
		CS.XGUI.EPopupDirection.Down,
		CS.XGUI.EPopupDirection.Left,
		CS.XGUI.EPopupDirection.Right
	}

	if self.popupProxy.SetPopupDirection ~= nil then
		self.popupProxy:SetPopupDirection(directions[orientation or 0] or CS.XGUI.EPopupDirection.AutoVertical)
	end

	CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(content)

	local rect = content.rectTransform

	proxyRect.pivot = rect.pivot
	proxyRect.sizeDelta = Vector2(rect.rect.width, rect.rect.height)

	self.popupProxy:OpenPopup(target, false)

	local targetCenter = proxyRect.rect.center
	local contentCenter = rect.rect.center
	local targetWorldCenter = proxyRect:TransformPoint(Vector3(targetCenter.x, targetCenter.y, 0))
	local contentWorldCenter = rect:TransformPoint(Vector3(contentCenter.x, contentCenter.y, 0))

	containerRect.position = containerRect.position + (targetWorldCenter - contentWorldCenter)
end

function GuideInferiorPanelCtrl:onHide()
	self:clearInferiorGuide()
	UICtrl.onHide(self)
end

function GuideInferiorPanelCtrl:onDestroy()
	self:clearInferiorGuide()
	UICtrl.onDestroy(self)
end

function GuideInferiorPanelCtrl:clearInferiorGuide()
	self.inferiorInfo = nil

	if NotNil(self.popupProxy) then
		self.popupProxy:ClosePopUpForm()
		CS.UnityEngine.Object.Destroy(self.popupProxy.gameObject)
	end

	self.popupProxy = nil
end

return GuideInferiorPanelCtrl
