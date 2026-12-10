-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetManagementTidyUp\\PetManagementTidyUpCtrl.lua

local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientConst = require("Const.ClientConst")
local Time = require("Core.Common.Time")
local NoticeDef = require("Common.NoticeDef")
local Const = require("Common.Const.Const")
local PetWarehouseConst = require("GameApp.PetManage.PetWarehouseConst")
local PetManagementTidyUpCtrl = Class.LightClass("PetManagementTidyUpCtrl", UICtrl)

PetManagementTidyUpCtrl.messages = {}

function PetManagementTidyUpCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.boxId = info.boxId or 1
	self.boxType = info.boxType or Const.PetBoxType.PET_BOX
	self.sortId = nil
	self.isDescending = true
	self.view.btnCurrentUButton.interactable = false
	self.view.btnAllUButton.interactable = false

	self:refreshTitle()
	self:setOptions()
	self:refreshExpiredTip()
end

function PetManagementTidyUpCtrl:expiredTipText()
	local key = "PET_BOX_EXPIRED_TIDY_TIP"
	local text = pg.getGameString(key) or key

	return text
end

function PetManagementTidyUpCtrl:refreshExpiredTip()
	local expired = self:hasExpiredBox(self.boxId) == true

	if self.view.root and NotNil(self.view.root) then
		self.view.root:TryChangePage("TipsExpired", expired and 1 or 0)
	end

	if expired and NotNil(self.view.expiredBoxTipUSDFText) then
		ClientTextUtils.setText(self.view.expiredBoxTipUSDFText, self:expiredTipText())
	end

	return expired
end

function PetManagementTidyUpCtrl:isWarehouseTidy()
	return self.boxType == Const.PetBoxType.WAREHOUSE_PET_BOX
end

function PetManagementTidyUpCtrl:getTitleTextKey()
	if self:isWarehouseTidy() then
		return PetWarehouseConst.PetWarehouseText.TIDY_TITLE
	end

	return "PET_TIDY_BACKPACK_PETMAP"
end

function PetManagementTidyUpCtrl:getOrganizeAllTextKey()
	if self:isWarehouseTidy() then
		return PetWarehouseConst.PetWarehouseText.ORGANIZE_ALL
	end

	return "ORGANIZE_ALL_BOX"
end

function PetManagementTidyUpCtrl:getInvalidTidyNoticeId()
	if self:isWarehouseTidy() then
		return PetWarehouseConst.PetWarehouseNotice.INVALID_CANT_TIDY_UP
	end

	return NoticeDef.INVALID_PET_BOX_CANT_TIDY_UP
end

function PetManagementTidyUpCtrl:refreshTitle()
	if not self.view or not self.view.textUSDFText then
		return
	end

	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString(self:getTitleTextKey()))
end

function PetManagementTidyUpCtrl:closePanel()
	pg.global.ui:close(UIConst.UI_ID_PET_MANAGEMENT_TIDY_UP)
end

function PetManagementTidyUpCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.view.btnCurrentUButton.luaClick()
		if self:hasExpiredBox(self.boxId) then
			pg.global.showBubbleMessageById(self:getInvalidTidyNoticeId())

			return
		end

		if self:hasManualLockedBox(self.boxId) then
			pg.global.showBubbleMessageRaw(pg.getGameString("ORGANIZE_LOCK_BOX"))

			return
		end

		self:tidyUp(self.boxId)
	end

	function self.view.btnAllUButton.luaClick()
		local skippedNoticeId

		if self:hasExpiredBox(0) or self:hasManualLockedBox(0) then
			skippedNoticeId = self:getInvalidTidyNoticeId()
		end

		self:tidyUp(0, skippedNoticeId)
	end
end

function PetManagementTidyUpCtrl:setOptions()
	function self.view.sortOptionList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtTypeUText = objectReference:GetRefValue("txtTypeUText")
		local btnSwitchUButton = objectReference:GetRefValue("btnSwitchUButton")

		ClientTextUtils.setText(txtTypeUText, data.name)

		button.isSelected = self.sortId == data.idx

		button:TryChangePage("button", self.sortId == data.idx and 5 or 0)
		btnSwitchUButton:TryChangePage("Sort", self.isDescending and 0 or 1)

		function button.luaClick()
			if self.sortId == data.idx then
				self.isDescending = not self.isDescending

				btnSwitchUButton:TryChangePage("Sort", self.isDescending and 0 or 1)
				self:checkBotButtonsStatus()

				return
			end

			self:deselectAllSortOptions()

			button.isSelected = true

			button:TryChangePage("button", 5)

			self.sortId = data.idx

			btnSwitchUButton:TryChangePage("Sort", self.isDescending and 0 or 1)
			self:checkBotButtonsStatus()
		end
	end

	self.view.sortOptionList:SetList(self.model:getOptionsInfo())
end

function PetManagementTidyUpCtrl:deselectAllSortOptions()
	local btns = self.view.sortOptionList:GetAllButtons()

	for i = 0, btns.Length - 1 do
		btns[i].isSelected = false

		btns[i]:TryChangePage("button", 0)
	end
end

function PetManagementTidyUpCtrl:checkBotButtonsStatus()
	local expired = self:refreshExpiredTip()

	if not self.sortId then
		self.view.btnCurrentUButton.interactable = false
		self.view.btnAllUButton.interactable = false

		return
	end

	self.view.btnCurrentUButton.interactable = not expired
	self.view.btnAllUButton.interactable = true
end

function PetManagementTidyUpCtrl:tidyUp(index, skippedNoticeId)
	if not self.sortId then
		return
	end

	local desc = ""
	local type = self.model:getOptionsInfo()[self.sortId + 1].name
	local order = self.isDescending and pg.getGameString("DESCENDING") or pg.getGameString("ASCENDING")

	if index == 0 then
		desc = string.format(pg.getGameString(self:getOrganizeAllTextKey()), type, order)
	else
		desc = string.format(pg.getGameString("ORGANIZE_BOX"), type, order, self.model:getBoxNameById(index, self.boxType))
	end

	local function sendAdjust()
		if pg.me then
			pg.me._pendingPetBoxTidyNoticeId = skippedNoticeId
		end

		pg.me:serverMsg("RPC_CS_PetBoxAutoAdjust", index, self.sortId, self.isDescending and 1 or 0, self.boxType)
	end

	local hintShowTs = pg.global.prefsCacheUtils:getInt("boxTidyUpHintHideFlagTs", 0, ClientConst.CACHE_TYPE_FLAG.USER)

	if hintShowTs + 86400 <= Time.secondCache then
		pg.global.showConfirmMsgRaw(string.format(pg.getGameString("TIDY_UP_TITLE"), type, order), desc, function()
			sendAdjust()

			if self.hintHideFlag then
				pg.global.prefsCacheUtils:setInt("boxTidyUpHintHideFlagTs", Time.secondCache, ClientConst.CACHE_TYPE_FLAG.USER)
				pg.global.prefsCacheUtils:save()
			end

			self:closePanel()
		end, nil, function()
			return
		end, nil, nil, {
			hint = true,
			hintDesc = string.format(pg.getGameString("DISABLE_HINT"), 1),
			hintCb = function(isSelected)
				if isSelected then
					self.hintHideFlag = true
				else
					self.hintHideFlag = nil
				end
			end
		})
	else
		sendAdjust()
		self:closePanel()
	end
end

function PetManagementTidyUpCtrl:getBoxMap()
	if self.boxType == Const.PetBoxType.WAREHOUSE_PET_BOX then
		return pg.me.warehousePetBoxMap
	end

	return pg.me.petBoxMap
end

function PetManagementTidyUpCtrl:hasExpiredBox(boxIndex)
	local petBoxMap = self:getBoxMap()

	if not petBoxMap then
		return false
	end

	local function isExpired(boxInfo)
		return boxInfo and boxInfo.isTempLocked and boxInfo:isTempLocked() == true
	end

	if boxIndex == 0 then
		for _, boxInfo in petBoxMap:items() do
			if isExpired(boxInfo) then
				return true
			end
		end

		return false
	end

	return isExpired(petBoxMap[boxIndex])
end

function PetManagementTidyUpCtrl:onDestroy()
	UICtrl.onDestroy(self)

	self.hintHideFlag = nil
end

function PetManagementTidyUpCtrl:hasManualLockedBox(boxIndex)
	local petBoxMap = self:getBoxMap()

	if not petBoxMap then
		return false
	end

	local function isLocked(boxInfo)
		if not boxInfo then
			return false
		end

		if boxInfo.isManualLocked then
			return boxInfo:isManualLocked() == true
		end

		if boxInfo.isLocked then
			return boxInfo:isLocked() == true
		end

		return false
	end

	if boxIndex == 0 then
		for _, boxInfo in petBoxMap:items() do
			if isLocked(boxInfo) then
				return true
			end
		end

		return false
	end

	return isLocked(petBoxMap[boxIndex])
end

return PetManagementTidyUpCtrl
