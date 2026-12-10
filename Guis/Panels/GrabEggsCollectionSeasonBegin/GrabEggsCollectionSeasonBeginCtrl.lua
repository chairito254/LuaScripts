-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsCollectionSeasonBegin\\GrabEggsCollectionSeasonBeginCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local GrabEggsCollectionSeasonBeginCtrl = Class.LightClass("GrabEggsCollectionSeasonBeginCtrl", UICtrl)

function GrabEggsCollectionSeasonBeginCtrl:addListener()
	function self.view.button.luaClick()
		self:close()
	end

	self:bindCloseButton(self.view.button)
end

function GrabEggsCollectionSeasonBeginCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
	ClientTextUtils.setText(self.view.title, pg.getGameString("GrabEggsCollection_SeasonBegin_S2_Title"))
	ClientTextUtils.setText(self.view.desc, pg.getGameString("GrabEggsCollection_SeasonBegin_Desc"))
end

return GrabEggsCollectionSeasonBeginCtrl
