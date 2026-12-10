-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ChatPicturePreview\\ChatPicturePreviewCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ChatImageUtils = require("Guis.Utils.ChatImageUtils")
local ChatPicturePreviewCtrl = Class.LightClass("ChatPicturePreviewCtrl", UICtrl)

function ChatPicturePreviewCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	function self.view.btnCloseUButton.luaClick()
		self:close()
	end

	self:bindCloseButton(self.view.btnBackUButton)

	function self.view.btnLeftUButton.luaClick()
		self:selectImage(self.currentIndex - 1)
	end

	function self.view.btnRightUButton.luaClick()
		self:selectImage(self.currentIndex + 1)
	end

	function self.view.listDotUList.luaRenderItem(button, index)
		button:TryChangePage("State", index + 1 == self.currentIndex and 1 or 0)

		function button.luaClick()
			self:selectImage(index + 1)
		end
	end
end

function ChatPicturePreviewCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.images = info.images
	self.currentIndex = info.index

	self.view.listDotUList:SetList(self.images)
end

function ChatPicturePreviewCtrl:onShow()
	UICtrl.onShow(self)
	self:refreshImage()
end

function ChatPicturePreviewCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)

	if isReOpen and self:checkUIVisible() then
		self:refreshImage()
	end
end

function ChatPicturePreviewCtrl:selectImage(index)
	if index < 1 or index > #self.images or index == self.currentIndex then
		return
	end

	self.currentIndex = index

	self.view.listDotUList:RefreshList()
	self:refreshImage()
end

function ChatPicturePreviewCtrl:refreshImage()
	local count = #self.images

	self.view.btnLeftUButton:SetActive(count > 1)
	self.view.btnRightUButton:SetActive(count > 1)

	self.view.btnLeftUButton.interactable = self.currentIndex > 1
	self.view.btnRightUButton.interactable = count > self.currentIndex

	ChatImageUtils.release(self.imageRequest)

	self.imageRequest = ChatImageUtils.load(self.view.imageUImage, self.view.adaptationBoxUXAdaptionRect, self.images[self.currentIndex].url)
end

function ChatPicturePreviewCtrl:onHide()
	ChatImageUtils.release(self.imageRequest)

	self.imageRequest = nil

	UICtrl.onHide(self)
end

function ChatPicturePreviewCtrl:onDestroy()
	ChatImageUtils.release(self.imageRequest)

	self.imageRequest = nil

	UICtrl.onDestroy(self)
end

return ChatPicturePreviewCtrl
