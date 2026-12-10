-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventReturnPop\\EventReturnPopCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local EventReturnPopCtrl = Class.LightClass("EventReturnPopCtrl", UICtrl)

function EventReturnPopCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.popData = info
	info.confirmed = false

	if not ActivityPopUtils.isInCdnPopTime(info.popConfig) then
		info.popSkipped = true

		self:dismiss()

		return
	end

	info.popVisible = true

	if self.view.titleUSDFText then
		ClientTextUtils.setText(self.view.titleUSDFText, pg.getGameString("RETURN_TITLE"))
	end

	if self.view.textUSDFText then
		local mailText = string.gsub(pg.getGameString("RETURN_MAIL_TEXT"), "s%%", "%%s", 1)

		ClientTextUtils.setText(self.view.textUSDFText, string.format(mailText, pg.me.playerName))
	end

	if self.view.nameUSDFText then
		ClientTextUtils.setText(self.view.nameUSDFText, pg.getGameString("RETURN_MAIL_SENDER"))
	end

	if self.view.btnUButton.title then
		ClientTextUtils.setText(self.view.btnUButton.title, pg.getGameString("GO_ACTIVITY"))
	end

	if info.popShownCb then
		info.popShownCb()
	end
end

function EventReturnPopCtrl:addListener()
	function self.view.btnUButton.luaClick()
		self:onConfirm()
	end
end

function EventReturnPopCtrl:onConfirm()
	if self:checkUIClosing() then
		return
	end

	self.popData.confirmed = true

	self:dismiss()
end

return EventReturnPopCtrl
