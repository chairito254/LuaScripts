-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeCampVote\\HomeCampVoteView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local HomeCampVoteView = Class.LightClass("HomeCampVoteView", UIView)

function HomeCampVoteView:findObjects()
	local refs = self.transform:GetComponent("ObjectReference")

	self.titleText = refs:GetRefValue("titleText")
	self.btnBackUButton = refs:GetRefValue("btnBackUButton")
	self.btnInfoUButton = refs:GetRefValue("btnInfoUButton")
	self.btnVoteUButton = refs:GetRefValue("btnVoteUButton")
	self.voteText = self.btnVoteUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	self.tabListUList = refs:GetRefValue("tabListUList")
	self.listTicketUList = refs:GetRefValue("listTicketUList")
	self.currencyUButton = refs:GetRefValue("currencyUButton")
	self.listCurrencyUList = refs:GetRefValue("listCurrencyUList")
	self.numSelectorUNumSelector = refs:GetRefValue("numSelectorUNumSelector")
	self.numSelectorUPopupForm = refs:GetRefValue("numSelectorUPopupForm")
	self.txtNumUSDFText = refs:GetRefValue("txtNumUSDFText")
	self.rankSlots = {
		refs:GetRefValue("rank1UComponent"),
		refs:GetRefValue("rank2UComponent"),
		refs:GetRefValue("rank3UComponent")
	}

	local rewardRefs = refs:GetRefValue("boxRewardUWidget"):GetComponent("ObjectReference")

	self.itemUButton = rewardRefs:GetRefValue("itemUButton")
	self.txtTipsUSDFText = rewardRefs:GetRefValue("txtTipsUSDFText")
	self.btnMoreUButton = rewardRefs:GetRefValue("btnMoreUButton")
	self.moreText = self.btnMoreUButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
end

return HomeCampVoteView
