-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsTalent\\GrabEggsTalentCtrl.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local AddressDataConst = require("Const.AddressDataConst")
local GameStringConfig = require("Data.gamestring_config_data")
local ItemUtils = require("Common.Utils.ItemUtils")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local GrabEggsRankUtils = require("Guis.Utils.GrabEggsRankUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RedDotConst = require("Const.RedDotConst")
local ItemConst = require("Common.Const.ItemConst")
local Const = require("Common.Const.Const")
local LuaUIUtils = require("Utils.LuaUIUtils")
local TimerManager = require("Core.Timer.TimerManager")
local TIP_STAGE = {
	max = 2,
	locked = 1,
	upgradeable = 0,
	unlockable = 0
}
local GROUP_TITLES = {
	"GRAB_EGG_TALENT_TITLE_1",
	"GRAB_EGG_TALENT_TITLE_2"
}
local COLUMN_SPACING = 350
local ELBOW_X_OFFSET = 6
local LINE_HEIGHT = 176
local ROUNDED_LINE_IMAGE = "$UI_Img_LineSegment.png"
local SQUARE_LINE_IMAGE = "$UI_Img_LineSegment3.png"
local LINE_CENTER_FROM_ROW_BOTTOM = 63
local ALL_TEXT = {
	TITLE_NAME = "GRAB_EGG_TALENT_TITLE",
	BROADCAST = "GRAB_EGG_TALENT_UNAVAILABLE",
	UNLOCK_PRENODE = "GRAB_EGG_TALENT_UNLOCK_PRENODE",
	FAIL_REASON_STATE = "GRAB_EGG_TALENT_FAIL_REASON_STATE",
	UNLOCK = "GRAB_EGG_TALENT_UNLOCK",
	FAIL_REASON_ITEM = "GRAB_EGG_TALENT_FAIL_REASON_ITEM",
	UNLOCK_COST = "GRAB_EGG_TALENT_UNLOCK_COST",
	FAIL_REASON_COIN = "GRAB_EGG_TALENT_FAIL_REASON_COIN"
}
local ITEM_TIP_PADDING = 32
local GrabEggsTalentCtrl = Class.LightClass("GrabEggsTalentCtrl", UICtrl)

GrabEggsTalentCtrl.messages = {
	[MessageName.GRAB_EGG_TALENT_UNLOCKED] = {
		"onTalentUnlocked",
		true
	},
	[MessageName.GRAB_EGG_TALENT_LEVEL_CHANGED] = {
		"onTalentLevelChanged",
		true
	},
	[MessageName.GRAB_EGG_RANK_CHANGED] = {
		"refreshUI",
		true
	},
	[MessageName.MONEY_COUNT_CHANGE] = {
		"refreshUI",
		true
	},
	[MessageName.ITEM_COUNT_MAP_CHANGE] = {
		"refreshUI",
		true
	}
}

function GrabEggsTalentCtrl:checkOpenExtra()
	if not pg.me or not pg.me:grabEgg_isTalentEntryUnlocked() then
		return false, pg.getGameString("GRAB_EGG_TALENT_ENTRY_LOCKED_TIP")
	end

	return true
end

function GrabEggsTalentCtrl:refreshUI()
	self:refreshAll()
	self.view.listUList:SetList(self.model:getRows())
end

function GrabEggsTalentCtrl:onTalentUnlocked(talentId)
	self:refreshUI()

	local slotItem = self:getVisibleSlotItem(talentId)

	if slotItem then
		slotItem.anim:Play("VX_Node_TalentTree_Item_Unlock")
	end
end

function GrabEggsTalentCtrl:onTalentLevelChanged(upgradedId)
	self:refreshUI()

	if not upgradedId then
		return
	end

	local slotItem = self:getVisibleSlotItem(upgradedId)

	if slotItem then
		slotItem:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
	end
end

function GrabEggsTalentCtrl:_setConsoleBarCheck(show)
	pg.global.navMgr:SetConsoleBarState("ConsolrBar_Talent_isCheck", show)
	pg.global.navMgr:UpdateHotkeyActivationState()
end

function GrabEggsTalentCtrl:onCreate(info)
	self._rowLines = {}
	self._focusTalentId = info and info[1]

	UICtrl.onCreate(self, info)
	self:refreshAll()
	self.view.widget:TryChangePage("Stage", 0)
	self:InitUI()
	self:_tryFocusTalent()
end

function GrabEggsTalentCtrl:getVisibleSlotItem(talentId)
	local rowIdx, col = self.model:getRowIndexByTalentId(talentId)

	if not rowIdx then
		return
	end

	local found, rowBtn = self.view.listUList:TryGetChildAt(rowIdx - 1)

	if not found or not rowBtn then
		return
	end

	local listSkillUList = rowBtn:GetComponent("ObjectReference"):GetRefValue("listSkillUList")
	local hasSlot, slotItem = listSkillUList:TryGetChildAt(col - 1)

	if hasSlot then
		return slotItem
	end
end

function GrabEggsTalentCtrl:_tryFocusTalent()
	local id = self._focusTalentId

	if not id then
		return
	end

	self._focusTalentId = nil

	local rowIdx = self.model:getRowIndexByTalentId(id)

	if not rowIdx then
		return
	end

	self.view.listUList:GoToIndex(rowIdx - 1, true)
	TimerManager.addNextFrameCb(function()
		local slotItem = self:getVisibleSlotItem(id)

		if slotItem and slotItem.enabledTooltip then
			slotItem:OpenTooltip()
		end
	end)
end

function GrabEggsTalentCtrl:InitUI()
	self:_setConsoleBarCheck(true)
end

function GrabEggsTalentCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	if self.view.btnInfoUButton then
		self.view.btnInfoUButton.enabledTooltip = false

		function self.view.btnInfoUButton.luaClick()
			pg.global.ui.tips:openRogPopTips(Const.COMMON_POPUP_TIP_ID.GRAB_EGG_TALENT_INFO)
		end
	end

	self:bindCloseButton(self.view.btnBackUButton)

	function self.view.listUList.luaRenderItem(button, index, rowData)
		self:renderTalentItem(button, index, rowData)
	end

	self.view.listUList:SetList(self.model:getRows())
	self:_setConsoleBarCheck(true)
end

function GrabEggsTalentCtrl:renderTalentItem(button, index, rowData)
	local listSkillUList = button:GetComponent("ObjectReference"):GetRefValue("listSkillUList")

	function listSkillUList.luaRenderItem(slotItem, _, slot)
		if self.selectedSlotItem == slotItem and self._selectedTalentId ~= slot.id then
			slotItem:CloseTooltip()
		end

		slotItem:TryChangePage("Empty", slot.empty and not slot.showThroughLine and 1 or 0)

		slotItem.enabledTooltip = not slot.empty
		slotItem.interactable = not slot.empty

		if slot.empty then
			slotItem:TryChangePage("MidLine", slot.throughLineLit and 1 or 0)
			slotItem:ClearRedDot()

			slotItem.luaRenderTooltip = nil

			return
		end

		self:renderSlotItem(slotItem, slot)
	end

	listSkillUList:SetList(rowData.slots)
	self:renderRowLines(button, listSkillUList, rowData)
end

function GrabEggsTalentCtrl:renderRowLines(button, listSkillUList, rowData)
	local cache = self._rowLines[button]

	if not cache then
		cache = {}
		self._rowLines[button] = cache
	end

	for key, item in pairs(cache) do
		if not rowData.lines[key] then
			item.gameObject:SetActiveEx(false)
		end
	end

	local parent = button.transform
	local incoming, outgoing, crossing = {}, {}, {}

	for _, line in pairs(rowData.lines) do
		if not line.through then
			incoming[line.to] = (incoming[line.to] or 0) + 1
			outgoing[line.from] = (outgoing[line.from] or 0) + 1

			for col = math.min(line.from, line.to) + 1, math.max(line.from, line.to) - 1 do
				crossing[col] = true
			end
		end
	end

	for key, line in pairs(rowData.lines) do
		local delta = line.to - line.from
		local item = cache[key]

		if not item then
			local address = delta == 0 and AddressDataConst.UI_TALENT_TREE_LINE_Mid or AddressDataConst.UI_TALENT_TREE_LINE_LEFT

			item = self.view:addPrefabWithPathSync(parent, address)
			item.image = item.gameObject:GetComponent("UImage")
			cache[key] = item
		end

		local rect = item.transform
		local x = (line.from - 3) * COLUMN_SPACING
		local found, slotItem = listSkillUList:TryGetChildAt(line.from - 1)

		if found then
			local slot = slotItem.transform
			local center = slot.rect.center
			local slotCenter = parent:InverseTransformPoint(slot:TransformPoint(Vector3(center.x, center.y, 0)))

			x = slotCenter.x - parent.rect.center.x
		end

		local anchor = Vector2(0.5, line.through and 0.5 or 0)

		rect.anchorMin = anchor
		rect.anchorMax = anchor

		if delta == 0 then
			local height = line.through and parent.rect.height - LINE_HEIGHT or LINE_HEIGHT

			rect.sizeDelta = Vector2(rect.sizeDelta.x, height)
		else
			local joinAtTarget = incoming[line.to] > 1 or outgoing[line.to] or crossing[line.to]
			local joinAtSource = outgoing[line.from] > 1 or incoming[line.from] or crossing[line.from]

			item.image.url = joinAtTarget and joinAtSource and SQUARE_LINE_IMAGE or ROUNDED_LINE_IMAGE
			item.image.flipType = joinAtTarget and not joinAtSource and CS.XGUI.ETransType.Both or CS.XGUI.ETransType.None
			x = x + (delta < 0 and ELBOW_X_OFFSET or -ELBOW_X_OFFSET)
			rect.localEulerAngles = Vector3(180, delta < 0 and 0 or -180, 0)
			rect.sizeDelta = Vector2(362 + (math.abs(delta) - 1) * COLUMN_SPACING, LINE_HEIGHT)
		end

		rect.anchoredPosition3D = Vector3(x, LINE_CENTER_FROM_ROW_BOTTOM, 0)
		item.image.colorCode = line.lit and "#527CD1" or "#ABB0C4"

		item.gameObject:SetActiveEx(true)
		rect:SetAsFirstSibling()
	end

	for key, line in pairs(rowData.lines) do
		if not line.lit then
			cache[key].transform:SetAsFirstSibling()
		end
	end
end

function GrabEggsTalentCtrl:renderSlotItem(slotItem, slot)
	local canAdvance = self.model.canAdvance(slot.id)

	slotItem:TryChangePage("Stage", pg.me:getTalentIsUnlockByTalentId(slot.id) and 1 or 0, true, true, false)
	slotItem:TryChangePage("Update", slot.level > 0 and canAdvance and 1 or 0)

	slotItem.isSelected = self.selectedSlotItem == slotItem

	local ref = slotItem:GetComponent("ObjectReference")

	ref:GetRefValue("iconUImage").url = slot.config.talentIcon

	ClientTextUtils.setText(ref:GetRefValue("progressUSDFText"), slot.level, "/", slot.maxLevel)

	local redDotPath = string.format(RedDotConst.RedDotPath.GRAB_EGG_MODE_TALENT_BTN_NODE, slot.id)

	pg.global.setRedDot(redDotPath, slotItem, canAdvance, RedDotConst.RedDotStyle.UP_HIGH)

	if self.selectedSlotItem == slotItem and NotNil(self._openTooltip) then
		self:renderTooltip(self._openTooltip, slot, slotItem)
	end

	function slotItem.luaTooltipPopup(_, flag)
		if flag then
			if self.selectedSlotItem and self.selectedSlotItem ~= slotItem then
				self.selectedSlotItem.isSelected = false
			end

			self._selectedTalentId = slot.id
			self.selectedSlotItem = slotItem

			self:_setConsoleBarCheck(false)
		else
			if self.selectedSlotItem == slotItem then
				self.selectedSlotItem = nil
				self._selectedTalentId = nil
				self._openTooltip = nil
			end

			if self.selectedSlotItem == nil then
				TimerManager.addNextFrameCb(function()
					if self.selectedSlotItem == nil then
						self:_setConsoleBarCheck(true)
					end
				end)
			end
		end

		slotItem.isSelected = flag
	end

	function slotItem.luaRenderTooltip(btn, cmp)
		self._openTooltip = cmp

		self:renderTooltip(cmp, slot, slotItem)
	end
end

function GrabEggsTalentCtrl:renderTooltip(tipPrefab, slot, slotItem)
	local ref = tipPrefab:GetComponent("ObjectReference")

	tipPrefab:TryChangePage("Frame", slot.tIndex - 1)
	tipPrefab:TryChangePage("Stage", TIP_STAGE[slot.state] or 0)

	local iconUImage = ref:GetRefValue("iconUImage")

	if iconUImage then
		iconUImage.url = slot.config.talentIcon
	end

	local iconUImage = ref:GetRefValue("iconConsumeUImage")

	if iconUImage then
		iconUImage.url = LuaUIUtils.getIconByItemId(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG)
	end

	ClientTextUtils.setText(ref:GetRefValue("skillNameUSDFText"), pg.getLocalizationText(slot.config.talentName))

	local before = slot.config.des1 and pg.getLocalizationText(slot.config.des1) or ""
	local after = slot.config.des2 and pg.getLocalizationText(slot.config.des2) or ""
	local detail = pg.getLocalizationText(slot.config.des, after)

	ClientTextUtils.setText(ref:GetRefValue("detailTextUSDFText"), detail)

	local levelUpContent = ref:GetRefValue("levelUpContent")

	levelUpContent.transform.parent.gameObject:SetActiveEx(slot.state ~= "max" and (before ~= "" or after ~= ""))
	ClientTextUtils.setText(levelUpContent:GetRefValue("txtName"), pg.getGameString("GRAB_EGG_TALENT_TIPS_1"))
	ClientTextUtils.setText(levelUpContent:GetRefValue("before"), before)
	ClientTextUtils.setText(levelUpContent:GetRefValue("next"), after)

	local txt
	local have = pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG)
	local need = slot.config.baseCost or 0

	if have < need then
		txt = string.format("<color=#F67574>%d</color>", need)
	else
		txt = need
	end

	local costText = slot.level > 0 and "HOMELAND_LEVEL_UPGRADE_COST" or ALL_TEXT.UNLOCK_COST

	ClientTextUtils.setText(ref:GetRefValue("textUSDFText"), pg.getGameString(costText))
	ClientTextUtils.setText(ref:GetRefValue("txtNameUSDFText"), pg.getGameString(slot.level > 0 and "GRAB_EGG_TALENT_TIPS_8" or ALL_TEXT.UNLOCK))

	local info = LuaUIUtils.getItemInfoById(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG)

	ClientTextUtils.setText(ref:GetRefValue("coinUSDFText"), pg.getLocalizationText(info.name))
	ClientTextUtils.setText(ref:GetRefValue("txtNumUSDFText"), txt)

	if slot.state == "locked" then
		local requirement = pg.getGameString(ALL_TEXT.UNLOCK_PRENODE)

		if slot.condition == "count" then
			requirement = pg.getFormatText(pg.getGameString("GRAB_EGG_TALENT_TIPS_6"), slot.learnedCount, slot.config.unlockNeedUseNum)
		elseif slot.condition == "rank" then
			local rank = slot.config.ranklevel
			local rankInfo = GrabEggsRankUtils.getRankInfo(rank[1], rank[2])
			local rankName = rank[2] == 1 and rankInfo.name or rankInfo.fullName

			requirement = pg.getFormatText(pg.getGameString("GRAB_EGG_TALENT_TIPS_7"), rankName)
		end

		ClientTextUtils.setText(ref:GetRefValue("UnlockedTextUSDFText"), requirement)
	end

	if slot.state == "max" then
		ClientTextUtils.setText(ref:GetRefValue("maxUSDFText"), pg.getGameString("GRAB_EGG_TALENT_TIPS_9"))
	end

	local itemList = ref:GetRefValue("listUList")

	if itemList then
		function itemList.luaRenderItem(item, _, data)
			LuaUIUtils.renderItem(item, data)

			function item.luaClick()
				self:_openTooltipCostItemTip(tipPrefab, data)
			end

			local numTxt = item:GetComponent("ObjectReference"):GetRefValue("txtNumUText")

			if numTxt then
				local have = ItemUtils.getItemCountByIdCanUse(pg.me, data.id)
				local need = data.num
				local txt

				if have < need then
					txt = string.format("<color=#F67574>%d</color>/%d", have, need)
				else
					txt = string.format("%d/%d", have, need)
				end

				ClientTextUtils.setText(numTxt, txt)
			end
		end

		local itemCostList = {}

		for i, pair in ipairs(slot.config.itemCost or EMPTY_TABLE) do
			itemCostList[i] = {
				sortingOrder = 30001,
				hierarchyMode = 1,
				id = pair[1],
				num = pair[2]
			}
		end

		local hasData = next(itemCostList) ~= nil

		itemList.transform.parent.gameObject:SetActiveEx(hasData and TIP_STAGE[slot.state] ~= 2)
		itemList:SetList(itemCostList)
	end

	self:_renderTooltipBtn(ref, slot, slotItem)
end

function GrabEggsTalentCtrl:_openTooltipCostItemTip(tipPrefab, data)
	if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_ITEM_TIP) then
		pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)

		return
	end

	pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
		autoHor = true,
		id = data.id,
		num = data.num,
		targetRect = tipPrefab,
		hierarchyMode = data.hierarchyMode,
		sortingOrder = data.sortingOrder,
		verAlign = CS.XGUI.EVerticalAlignment.Top,
		padding = ITEM_TIP_PADDING
	})
end

function GrabEggsTalentCtrl:_renderTooltipBtn(ref, slot, slotItem)
	local btnConfirm = ref:GetRefValue("btnConfirmUButton")

	btnConfirm.luaClick = nil
	btnConfirm.interactable = self.model.canAdvance(slot.id)

	if TIP_STAGE[slot.state] ~= 0 then
		return
	end

	function btnConfirm.luaClick()
		local ok, reason = self.model:tryAdvance(slot.id, slot.level)

		if ok then
			if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_ITEM_TIP) then
				pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)
			end

			slotItem:CloseTooltip()
			pg.game.audio:playEvent("SFX_UI_Unlock_Buff")
		else
			if reason == "state" then
				pg.global.showBubbleMessageRaw(pg.getGameString(ALL_TEXT.FAIL_REASON_STATE), 2)
			end

			if reason == "coin" then
				pg.global.showBubbleMessageRaw(pg.getGameString(ALL_TEXT.FAIL_REASON_COIN), 2)
			end

			if reason == "item" then
				pg.global.showBubbleMessageRaw(pg.getGameString(ALL_TEXT.FAIL_REASON_ITEM), 2)
			end
		end
	end
end

function GrabEggsTalentCtrl:refreshAll()
	ClientTextUtils.setText(self.view.tMPUSDFText, pg.getGameString(ALL_TEXT.TITLE_NAME))
	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString(ALL_TEXT.BROADCAST))

	for lineId, title in ipairs(GROUP_TITLES) do
		local learned, total = self.model:getLineProgress(lineId)

		self.view["text" .. lineId .. "USDFText"].textId = tostring(GameStringConfig[title].desc)

		local subText = self.view["text" .. lineId .. "SubUSDFText"]

		subText.supportRichText = true

		ClientTextUtils.setText(subText, pg.getFormatText("<b><style=Nml_L>{0}</style>/{1}</b>", learned, total))
	end

	if self.view.listCurrencyUList then
		LuaUIUtils.setTopCurrencyItemList(self.view.listCurrencyUList, nil, {
			ItemConst.ITEM_SPECIAL_MONEY_ROBEGG
		})
	end
end

function GrabEggsTalentCtrl:renderCurrencyItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local countUText = objectReference:GetRefValue("countUText")

	if iconUImage then
		iconUImage.url = LuaUIUtils.getIconByItemId(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG)
	end

	if countUText then
		ClientTextUtils.setText(countUText, pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG))
	end

	function button.luaClick()
		if pg.global.ui:checkUIShow(UIConst.UI_ID_COMMON_ITEM_TIP) then
			pg.global.ui:close(UIConst.UI_ID_COMMON_ITEM_TIP)

			return
		end

		pg.global.ui:open(UIConst.UI_ID_COMMON_ITEM_TIP, {
			autoHor = true,
			id = ItemConst.ITEM_SPECIAL_MONEY_ROBEGG,
			num = pg.me:getMoneyNum(ItemConst.ITEM_SPECIAL_MONEY_ROBEGG),
			targetRect = button
		})
	end
end

function GrabEggsTalentCtrl:refreshConsoleBarState()
	local noSelection = self.selectedSlotItem == nil

	pg.global.navMgr:SetConsoleBarState("ConsolrBar_Talent_isCheck", noSelection)
end

function GrabEggsTalentCtrl:onDestroy()
	self.view.listUList.luaRenderItem = nil
	self._rowLines = nil
	self._openTooltip = nil
	self._selectedTalentId = nil
	self.selectedSlotItem = nil

	pg.global.navMgr:SetConsoleBarState("ConsolrBar_Talent_isCheck", true)
	UICtrl.onDestroy(self)
end

return GrabEggsTalentCtrl
