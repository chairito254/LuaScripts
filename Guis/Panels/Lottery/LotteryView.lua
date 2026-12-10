-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Lottery\\LotteryView.lua

local logger = require("Core.Log.LoggerManager").getLogger("LotteryView")
local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientCashShopUtils = require("Utils.ClientCashShopUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LotteryView = Class.LightClass("LotteryView", UIView)

function LotteryView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.greenUContainer = objectReference:GetRefValue("greenUContainer")
	self.redUContainer = objectReference:GetRefValue("redUContainer")
	self.rewardUContainer = objectReference:GetRefValue("rewardUContainer")
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.btnShowALLUI = objectReference:GetRefValue("btnShowALLUI")
	self.txtBack = objectReference:GetRefValue("txtBack")
	self.btnInfoUButton = objectReference:GetRefValue("btnInfoUButton")
	self.listCurrencyUList = objectReference:GetRefValue("listCurrencyUList")
	self.vXBlackScreenAnimation = objectReference:GetRefValue("vXBlackScreenAnimation")
	self.vXBlackScreenUWidget = NotNil(self.vXBlackScreenAnimation) and self.vXBlackScreenAnimation.transform:GetComponent("UWidget") or nil
	self._sceneBlackScreenToken = 0

	if NotNil(self.vXBlackScreenUWidget) then
		self.vXBlackScreenUWidget:SetActive(false)
	end

	self.loadingUContainer = objectReference:GetRefValue("loadingUContainer")

	if NotNil(self.loadingUContainer) then
		self.loadingUContainer.gameObject:SetActiveEx(false)
	end

	self.maskLeftUImage = objectReference:GetRefValue("maskLeftUImage")
	self.maskRightUImage = objectReference:GetRefValue("maskRightUImage")
	self.celestialUContainer = objectReference:GetRefValue("celestialUContainer")
	self.ChristmasUContainer = objectReference:GetRefValue("ChristmasUContainer")
	self.videoUContainer = objectReference:GetRefValue("videoUContainer")
end

function LotteryView:registerObjects()
	return
end

function LotteryView:onDestroy()
	ClientCashShopUtils.clearLotteryLoading(self)
	UIView.onDestroy(self)
end

function LotteryView:initView()
	self:setAllUIHidden(false)
	self:setLotteryContainerActive("greenUContainer", false)
	self:setLotteryContainerActive("redUContainer", false)
	self:setLotteryContainerActive("rewardUContainer", false)
	self:setEntranceVideoActive(false)
end

function LotteryView:setEntranceVideoActive(active)
	if NotNil(self.videoUContainer) then
		self.videoUContainer.gameObject:SetActiveEx(active)
	end

	if NotNil(self.btnShowALLUI) then
		local buttonTransform = self.btnShowALLUI.transform

		if active then
			if self._showAllUIOriginalSiblingIndex == nil then
				self._showAllUIOriginalSiblingIndex = buttonTransform:GetSiblingIndex()
			end

			buttonTransform:SetAsLastSibling()
		elseif self._showAllUIOriginalSiblingIndex ~= nil then
			buttonTransform:SetSiblingIndex(self._showAllUIOriginalSiblingIndex)

			self._showAllUIOriginalSiblingIndex = nil
		end
	end
end

function LotteryView:bindEntranceVideoPlayer(content)
	local contentWidget = content or self.videoUContainer.content
	local objectReference = NotNil(contentWidget) and contentWidget.transform:GetComponent("ObjectReference") or nil

	if NotNil(objectReference) then
		ClientTextUtils.setText(objectReference:GetRefValue("txtTips"), pg.getGameString("Left_Click_Close"))
	end

	self.videoPlayerUVideoPlayerX = NotNil(objectReference) and objectReference:GetRefValue("videoPlayerUVideoPlayerX") or nil
	self.videoBtnClose = NotNil(objectReference) and objectReference:GetRefValue("btnClose") or nil

	return NotNil(self.videoPlayerUVideoPlayerX)
end

function LotteryView:setEntranceVideoVisible(visible)
	local videoPlayer = self.videoPlayerUVideoPlayerX

	if IsNil(videoPlayer) then
		return
	end

	local color = videoPlayer.color

	videoPlayer.color = Color(color.r, color.g, color.b, visible and 1 or 0)
end

function LotteryView:setMaskColor(bannerMask)
	ClientCashShopUtils.setImageColorByHex(self.maskLeftUImage, bannerMask)
	ClientCashShopUtils.setImageColorByHex(self.maskRightUImage, bannerMask)
end

function LotteryView:setAllUIHidden(hidden)
	self.rootUComponent:TryChangePage("Display", hidden == true and 1 or 0)
end

function LotteryView:setSceneBlackScreenVisible(visible, loadingUI, sceneRes, onHidden, showImmediately, onHideStarted)
	if visible then
		self:_setLegacySceneBlackScreenVisible(true)
	end

	local showWidget

	if visible and NotNil(self.loadingUContainer) then
		if showImmediately and IsNil(self.entranceLoadingBackdrop) then
			local backdrop = CS.UnityEngine.GameObject("EntranceLoadingBackdrop", typeof(CS.UnityEngine.RectTransform))

			backdrop.layer = self.loadingUContainer.gameObject.layer

			local rect = backdrop.transform

			rect:SetParent(self.loadingUContainer.transform, false)
			rect:SetAsFirstSibling()

			rect.anchorMin = Vector2.zero
			rect.anchorMax = Vector2.one
			rect.offsetMin = Vector2.zero
			rect.offsetMax = Vector2.zero

			local group = backdrop:AddComponent(typeof(CS.UnityEngine.CanvasGroup))

			group.blocksRaycasts = false
			self.entranceLoadingBackdrop = backdrop:AddComponent(typeof(CS.UnityEngine.UI.Image))
			self.entranceLoadingBackdrop.color = CS.UnityEngine.Color.black
		end

		if NotNil(self.entranceLoadingBackdrop) then
			self.entranceLoadingBackdrop.enabled = showImmediately == true
		end

		if showImmediately then
			function showWidget(widget)
				widget.renderOpacity = 1
				self.entranceLoadingBackdrop.enabled = false
			end
		end
	end

	ClientCashShopUtils.setLotteryLoadingVisible(self, visible, loadingUI, function()
		self:_setLegacySceneBlackScreenVisible(false)

		if onHidden then
			onHidden()
		end
	end, sceneRes, function()
		if NotNil(self.vXBlackScreenUWidget) then
			self.vXBlackScreenUWidget:SetActive(false)
		end
	end, onHideStarted, showWidget)
end

function LotteryView:_setLegacySceneBlackScreenVisible(visible)
	if IsNil(self.vXBlackScreenUWidget) then
		return
	end

	self._sceneBlackScreenToken = self._sceneBlackScreenToken + 1

	local requestToken = self._sceneBlackScreenToken

	if visible then
		self.vXBlackScreenUWidget:SetActive(true)
		self.vXBlackScreenUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)

		return
	end

	if not self.vXBlackScreenUWidget.gameObject.activeSelf then
		return
	end

	if self.vXBlackScreenUWidget:CheckHasEvent(CS.XGUI.EInvokeTime.Hide) then
		self.vXBlackScreenUWidget:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.Hide, function()
			if self._sceneBlackScreenToken ~= requestToken or IsNil(self.vXBlackScreenUWidget) then
				return
			end

			self.vXBlackScreenUWidget:SetActive(false)
		end)
	else
		self.vXBlackScreenUWidget:SetActive(false)
	end
end

function LotteryView:setLotteryContainerActive(containerName, active)
	local container = self[containerName]

	if not container then
		logger:error("LotteryView 找不到配置的容器, containerName=%s", tostring(containerName))

		return false
	end

	container.gameObject:SetActiveEx(active)

	return true
end

function LotteryView:openMainContainer(mainContainerName, rewardContainerName)
	if rewardContainerName then
		self:setLotteryContainerActive(rewardContainerName, false)
	end

	return self:setLotteryContainerActive(mainContainerName, true)
end

function LotteryView:openRewardContainer(mainContainerName, rewardContainerName)
	if mainContainerName then
		self:setLotteryContainerActive(mainContainerName, false)
	end

	return self:setLotteryContainerActive(rewardContainerName, true)
end

return LotteryView
