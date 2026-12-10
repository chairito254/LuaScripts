-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\DouyinSidebarEntry\\DouyinSidebarEntryCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local CallbackHandler = require("Core.Common.CallbackHandler")
local DouyinSidebarEntryCtrl = Class.LightClass("DouyinSidebarEntryCtrl", UICtrl)

function DouyinSidebarEntryCtrl:addListener()
	self.view.widget.useSafeArea = true

	local entryUButton = self.view.entryUButton

	entryUButton.draggable = true
	entryUButton.useParentBounds = true
	entryUButton.enabledDraggingClick = false
	entryUButton.luaClick = CallbackHandler(self, "onClickEntry")
end

function DouyinSidebarEntryCtrl:onClickEntry()
	pg.game.douyin:onSidebarEntryClick()
end

return DouyinSidebarEntryCtrl
