-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventCollaborateCard\\EventCollaborateCardView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local EventCollaborateCardView = Class.LightClass("EventCollaborateCardView", UIView)

function EventCollaborateCardView:findObjects()
	UIView.findObjects(self)

	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.imgUImage = self.objectReference:GetRefValue("imgUImage")
	self.buttonCloseUButton = self.objectReference:GetRefValue("buttonCloseUButton")
	self.defaultImageUrl = self.imgUImage.defaultImageUrl
end

function EventCollaborateCardView:renderCard(imageUrl)
	if self.displayImageUrl ~= imageUrl then
		self.imgUImage.url = imageUrl or self.defaultImageUrl
		self.displayImageUrl = imageUrl
	end
end

return EventCollaborateCardView
