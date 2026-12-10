-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\EventStarWishCollection\\EventStarWishCollectionView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local ClientTextUtils = require("Utils.ClientTextUtils")
local EventStarWishCollectionView = Class.LightClass("EventStarWishCollectionView", UIView)

function EventStarWishCollectionView:findObjects()
	local reference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = reference:GetRefValue("btnBackUButton")
	self.titleUSDFText = reference:GetRefValue("titleUSDFText")
	self.curProgressUSDFText = reference:GetRefValue("curProgressUSDFText")
	self.listRewardUList = reference:GetRefValue("listRewardUList")
	self.txtPetTitleUSDFText = reference:GetRefValue("txtPetTitleUSDFText")
	self.badges = {}

	for index = 1, 9 do
		self.badges[index] = reference:GetRefValue("petIcon" .. index .. "UComponent")
	end
end

function EventStarWishCollectionView:showCollection(badges, count, rewards)
	ClientTextUtils.setText(self.titleUSDFText, pg.getGameString("XMAS_EVENT_WORLD_GALLERY_TIP"))
	ClientTextUtils.setText(self.txtPetTitleUSDFText, pg.getGameString("XMAS_EVENT_WORLD_GALLERY_PROGRESS"))
	ClientTextUtils.setText(self.curProgressUSDFText, tostring(count))

	for index, badge in ipairs(self.badges) do
		badge:TryChangePage("Hidden", badges[index] and 1 or 0)
	end

	self.listRewardUList:SetList(rewards)
end

return EventStarWishCollectionView
