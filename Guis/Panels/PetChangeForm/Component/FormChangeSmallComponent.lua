-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetChangeForm\\Component\\FormChangeSmallComponent.lua

local Class = require("Core.Framework.Class")
local Utils = require("Common.Utils.Utils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local PetData = require("Data.pet_data")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local NoticeDef = require("Common.NoticeDef")
local ClientUtils = require("Utils.ClientUtils")
local UIComponent = require("Guis.Helper.UIComponent")
local FormChangeSmallComponent = Class.LightClass("FormChangeSmallComponent", UIComponent)

function FormChangeSmallComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.txtWarningUBaseText = self.objectReference:GetRefValue("txtWarningUBaseText")
	self.rewardItemUButton = self.objectReference:GetRefValue("rewardItemUButton")
	self.avatar1 = self.objectReference:GetRefValue("avatar1")
	self.avatar2 = self.objectReference:GetRefValue("avatar2")
	self.cancelBtn = self.objectReference:GetRefValue("btnCancelUButton")
	self.confirmBtn = self.objectReference:GetRefValue("btnConfirmUButton")
	self.btnCloseUButton = self.objectReference:GetRefValue("btnCloseUButton")

	local avatar2ObjectReference = self.avatar2:GetComponent("ObjectReference")

	self.btnSreachUButton = avatar2ObjectReference:GetRefValue("btnSreachUButton")
	self.btnTriangleUButton = avatar2ObjectReference:GetRefValue("btnTriangleUButton")
end

function FormChangeSmallComponent:initView()
	function self.cancelBtn.luaClick()
		self.ctrl:dismiss()
	end

	function self.confirmBtn.luaClick()
		self:onClickConfirm()
	end

	function self.btnSreachUButton.luaClick()
		self:hide()
		pg.global.ui:open(UIConst.UI_ID_PET_DETAIL, {
			templateId = self._targetTemplateId
		}, nil, function()
			self:show()
		end)
	end

	function self.btnTriangleUButton.luaClick()
		self.ctrl:tryChangePopupState(1)
	end

	function self.btnCloseUButton.luaClick()
		self.ctrl:dismiss()
	end
end

function FormChangeSmallComponent:getConfirmTitle()
	return pg.getGameString("CHANGE_FORM")
end

function FormChangeSmallComponent:onClickConfirm()
	local res, _, resList, replacedInfo = self.model:getRealCostData(self._targetTemplateId)

	if not res then
		local itemInfo = self.model:getNeedItemByTemplateId(self._targetTemplateId)
		local ownNum = itemInfo and itemInfo.ownNum + itemInfo.altOwnNum or 0
		local needNum = itemInfo and itemInfo.needNum or 0

		if itemInfo and ClientUtils.getConsumeShortageKind(itemInfo.id, needNum, ownNum) == "locked" then
			pg.global.showBubbleMessageById(NoticeDef.ITEM_LOCKED)
		else
			pg.global.showBubbleMessageRaw(pg.getGameString("ITEM_NUM_LESS"))
		end

		return
	end

	local canChangeForm = Utils.petCanChangeForm(pg.me, self._fromTemplateId, self._targetTemplateId) ~= false

	if not canChangeForm then
		pg.global.showBubbleMessageById(NoticeDef.PET_FORM_CHANGE_PET_INVALID)

		return
	end

	local function doChangeForm()
		self:requestChangeForm()
	end

	local function confirmAfterReplace()
		local pet = self._petInfo and (pg.me:getPetInfo(self._petInfo.id) or self._petInfo)

		if Utils.isTable(pet) and Utils.isLabelDark(pet.label) then
			pg.global.showConfirmMsgRaw(pg.getGameString("IMPORTANT_NOTICE_TITLE"), self:getChangeFormConfirmTip(), doChangeForm)

			return
		end

		doChangeForm()
	end

	if Utils.isTable(replacedInfo) and not Utils.tableIsEmptyOrNil(replacedInfo) then
		pg.game.petManage:openUniversalItemConvertTip(replacedInfo, confirmAfterReplace)

		return
	end

	pg.global.ui.commonUseConfirm:open({
		title = self:getConfirmTitle(),
		tipTop = self:getChangeFormConfirmTip(),
		data = resList,
		confirmCb = doChangeForm,
		cancelCb = function()
			return
		end
	})
end

function FormChangeSmallComponent:getChangeFormConfirmTip()
	local tipTop
	local pet = self._petInfo and (pg.me:getPetInfo(self._petInfo.id) or self._petInfo)

	if pet and Utils.isLabelDark(pet.label) then
		tipTop = pg.getGameString("PET_DARK_DISAPPEAR_CONVERT_DESC")
	else
		tipTop = pg.getGameString("ACCESSORY_UNLOCK_DESC")
	end

	return tipTop
end

function FormChangeSmallComponent:requestChangeForm()
	pg.me:serverMsg("RPC_CS_StartChangeForm", self._petInfo.id, self._targetTemplateId)
	self.ctrl:dismiss()
end

function FormChangeSmallComponent:onDestroy()
	UIComponent.onDestroy(self)
end

function FormChangeSmallComponent:setChangeFormTarget(templateId, itemId)
	self._targetTemplateId = templateId
	self._curItemId = itemId
end

function FormChangeSmallComponent:setInfo(petInfo, itemId)
	self._petInfo = petInfo
	self._fromTemplateId = petInfo.templateId
	self._curItemId = itemId

	self:refreshInfo()
end

function FormChangeSmallComponent:refreshInfo()
	self:refreshAvatar()
	self:refreshItem()
end

function FormChangeSmallComponent:refreshAvatar()
	for i = 1, 2 do
		local root = self["avatar" .. i]
		local objectReference = root:GetComponent("ObjectReference")
		local iconUImage = objectReference:GetRefValue("iconUImage")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")
		local txtLockTipsUSDFText = objectReference:GetRefValue("txtLockTipsUSDFText")
		local formItemUWidget = objectReference:GetRefValue("formItemUWidget")

		if i == 1 then
			local pData = PetData[self._fromTemplateId]

			root:TryChangePage("State", 0)

			iconUImage.url = LuaUIUtils.getPetIcon(pData.iconName, LuaUIUtils.PET_ICON, self._petInfo.label, self._petInfo.gender)

			ClientTextUtils.setText(txtNameUBaseText, LuaUIUtils.getPetFormName(self._fromTemplateId))
			LuaUIUtils.renderFormItem(formItemUWidget, self._fromTemplateId)

			local UButton = formItemUWidget:GetComponent("UButton")

			LuaUIUtils.setPetTagLabelToolTip(UButton, LuaUIUtils.getPetTagInfo(self._fromTemplateId, self._petInfo.label, self.bodySizeType, self.shinyStyle))
		else
			local pData = PetData[self._targetTemplateId]

			iconUImage.url = LuaUIUtils.getPetIcon(pData.iconName, LuaUIUtils.PET_ICON)

			ClientTextUtils.setText(txtNameUBaseText, LuaUIUtils.getPetFormName(self._targetTemplateId))

			if self._isMagic then
				if Utils.petHasDemonicAvatar(self._targetTemplateId) then
					root:TryChangePage("State", 1)
				else
					root:TryChangePage("State", 2)
					ClientTextUtils.setText(txtLockTipsUSDFText, pg.getGameString("BLACK_SHINY_NOT_OPEN"))
				end
			else
				root:TryChangePage("State", 1)
			end

			LuaUIUtils.renderFormItem(formItemUWidget, self._targetTemplateId)

			local UButton = formItemUWidget:GetComponent("UButton")

			LuaUIUtils.setPetTagLabelToolTip(UButton, LuaUIUtils.getPetTagInfo(self._targetTemplateId, self._petInfo.label, self.bodySizeType, self.shinyStyle))
		end
	end
end

function FormChangeSmallComponent:refreshItem()
	local itemInfo = self.model:getNeedItemByTemplateId(self._targetTemplateId)

	if not itemInfo then
		return
	end

	itemInfo.num = itemInfo.ownNum + itemInfo.altOwnNum

	LuaUIUtils.renderRewardItem(self.rewardItemUButton, itemInfo, nil, nil, nil, nil, function()
		self.ctrl:dismiss()
	end)

	local objectReference = self.rewardItemUButton:GetComponent("ObjectReference")
	local txtNumUText = objectReference:GetRefValue("txtNumUText")
	local ownNum = itemInfo.ownNum + itemInfo.altOwnNum
	local usesAlternative = itemInfo.ownNum < itemInfo.needNum and itemInfo.altOwnNum > 0
	local preferredState = usesAlternative and UIConst.ITEM_STATE.EXCHANGE or UIConst.ITEM_STATE.FULL

	LuaUIUtils.renderConsumeText(txtNumUText, ownNum, itemInfo.needNum, preferredState)

	if usesAlternative then
		self.rewardItemUButton:TryChangePage("Exchange", 1)
	else
		self.rewardItemUButton:TryChangePage("Exchange", 0)
	end

	local btnSwitchUContainer = LuaUIUtils.safeGetRefValue(objectReference, "btnSwitchUContainer")

	if btnSwitchUContainer then
		btnSwitchUContainer:SetActive(usesAlternative)

		if usesAlternative and not btnSwitchUContainer:CheckURLLoaded() then
			btnSwitchUContainer:LoadDefaultUrlManually()
		end
	end

	LuaUIUtils.refreshConsumeItemLock(self.rewardItemUButton, itemInfo.id, itemInfo.needNum, ownNum)

	function self.rewardItemUButton.luaClick()
		LuaUIUtils.toggleConsumeItemTip(self.rewardItemUButton, itemInfo.id, ownNum, function()
			self:refreshInfo()
		end)
	end

	local warnText = ""
	local canChange = self:canChangeMagic()

	if not itemInfo.res then
		if canChange then
			if ClientUtils.getConsumeShortageKind(itemInfo.id, itemInfo.needNum, ownNum) == "locked" then
				warnText = pg.getGameString("CONSUME_ITEM_LOCKED")
			else
				warnText = pg.getGameString("ITEM_NUM_LESS")
			end
		end

		self.confirmBtn.visualInteractable = false
	else
		self.confirmBtn.visualInteractable = canChange
	end

	ClientTextUtils.setText(self.txtWarningUBaseText, warnText)
end

function FormChangeSmallComponent:getFromTemplateId()
	return self._fromTemplateId
end

function FormChangeSmallComponent:canChangeMagic()
	if self._isMagic == true then
		return Utils.petHasDemonicAvatar(self._targetTemplateId)
	else
		return true
	end
end

function FormChangeSmallComponent:onHide()
	if self.view.blurPopUWidget then
		self.view.blurPopUWidget:SetActiveFastest(false)
	end
end

function FormChangeSmallComponent:onShow()
	if self.view.blurPopUWidget then
		self.view.blurPopUWidget:SetActiveFastest(true)
	end
end

return FormChangeSmallComponent
