-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventCollaborateCard\\EventCollaborateCardCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local EventModel = require("Guis.Panels.Event.EventModel")
local EventCollaborateCardCtrl = Class.LightClass("EventCollaborateCardCtrl", UICtrl)

EventCollaborateCardCtrl.modelClz = EventModel

function EventCollaborateCardCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local config = self.model:getCollaborateActivityConfig(info and info.eventId)

	self.view:renderCard(config and config.designPic)
end

function EventCollaborateCardCtrl:addListener()
	function self.view.buttonCloseUButton.luaClick()
		self:onCloseClick()
	end
end

function EventCollaborateCardCtrl:onCloseClick()
	self:dismiss()
end

return EventCollaborateCardCtrl
