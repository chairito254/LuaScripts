-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarImportConfirm\\AvatarImportConfirmCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("AvatarImportConfirmCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AvatarShareService = require("Guis.Utils.AvatarShareService")
local AvatarImportConfirmCtrl = Class.LightClass("AvatarImportConfirmCtrl", UICtrl)

AvatarImportConfirmCtrl.messages = {}

function AvatarImportConfirmCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	if info then
		self.confirmCb = info.confirmCb
		self.cancelCb = info.cancelCb
		self.customData = info.customData
		self.shareType = info.shareType or info.customData and info.customData.shareType

		ClientTextUtils.setText(self.view.idUBaseText, info.id or "")
		ClientTextUtils.setText(self.view.nameUBaseText, info.name or "")
	end

	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	local titleKey = "AVATAR_IMPORT_TITLE"

	if self.shareType == AvatarShareService.SHARE_TYPE.HAIR then
		titleKey = "HAIR_IMPORT_TITLE"
	elseif self.shareType == AvatarShareService.SHARE_TYPE.CLOTHES then
		titleKey = "STAIN_IMPORT_TITLE"
	end

	ClientTextUtils.setText(self.view.titleUSDFText, pg.getGameString(titleKey))
end

function AvatarImportConfirmCtrl:closePanel()
	self:clearConfirmRequest()
	print("[ClothesShare] AvatarImportConfirmCtrl.closePanel cancelCb=" .. tostring(self.cancelCb ~= nil))

	local cancelCb = self.cancelCb

	self.cancelCb = nil

	if cancelCb then
		cancelCb()
	end

	UICtrl.closePanel(self)
end

function AvatarImportConfirmCtrl:clearConfirmRequest()
	local request = self._confirmRequest

	self._confirmRequest = nil

	if request and request.cleanup then
		request.cleanup()
	end
end

function AvatarImportConfirmCtrl:confirmImport()
	if self._confirmRequest or not self.confirmCb then
		return
	end

	local request = {
		view = self.view
	}

	self._confirmRequest = request

	local function isCurrent()
		return self._confirmRequest == request and self.view == request.view and self:checkUIOpen() and (not self.view.widget or not self.view.widget.isClosing)
	end

	local cleanup = self.confirmCb(function(success)
		if not isCurrent() then
			return
		end

		self:clearConfirmRequest()

		if success then
			self.cancelCb = nil

			self:dismiss()
		end
	end, function()
		if isCurrent() then
			self:closePanel()
		end
	end, isCurrent)

	if self._confirmRequest == request then
		request.cleanup = cleanup
	elseif cleanup then
		cleanup()
	end
end

function AvatarImportConfirmCtrl:addListener()
	function self.view.cancelUButton.luaClick()
		self:closePanel()
	end

	function self.view.confirmUButton.luaClick()
		self:confirmImport()
	end
end

function AvatarImportConfirmCtrl:onDestroy()
	self:clearConfirmRequest()
	UICtrl.onDestroy(self)
end

function AvatarImportConfirmCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	self.avatarScene:addCameraZoomKeyBinding(self.view.gameObject)
end

function AvatarImportConfirmCtrl:onShow()
	return
end

function AvatarImportConfirmCtrl:onHide()
	return
end

function AvatarImportConfirmCtrl:onVisibleChange(visible)
	if visible then
		self.avatarScene:registerGesture(self.uid, {
			maskRayBoxTrans = self.view.maskRayBoxTrans
		})

		if self.shareType == AvatarShareService.SHARE_TYPE.CLOTHES then
			local stainCtrl = pg.global.ui and pg.global.ui.workShopCostumeStain

			if stainCtrl and stainCtrl.model then
				stainCtrl.model:initAvatarSceneData(true)
			else
				self.avatarScene:setAvatarCameraModeFar()
			end
		else
			self.avatarScene:setAvatarCameraModeCloseHead()
		end
	else
		self.avatarScene:unRegisterGesture(self.uid)
	end
end

return AvatarImportConfirmCtrl
