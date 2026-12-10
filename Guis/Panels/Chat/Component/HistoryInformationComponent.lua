-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Chat\\Component\\HistoryInformationComponent.lua

local UIComponent = require("Guis.Helper.UIComponent")
local Class = require("Core.Framework.Class")
local HistoryInformationComponent = Class.LightClass("HistoryInformationComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")

function HistoryInformationComponent:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.btnBgCloseUButton = self.objectReference:GetRefValue("btnBgCloseUButton")
	self.historyListUlist = self.objectReference:GetRefValue("historyListUlist")
	self.btnCloseUButton = self.objectReference:GetRefValue("btnCloseUButton")
end

function HistoryInformationComponent:initView()
	self.selectedMessageData = nil

	function self.btnCloseUButton.luaClick()
		self.view.panelUComponent:TryChangePage("ShowPopup", 0)
	end

	function self.btnBgCloseUButton.luaClick()
		self.view.panelUComponent:TryChangePage("ShowPopup", 0)
	end

	local closeCommonBind = KeyBindingPro.GetOrAddKeyBindingByName(self.btnCloseUButton.gameObject, "closeCommonBind")

	closeCommonBind.isVirtual = true
	closeCommonBind.priority = 1
	closeCommonBind.actionPath = "Common/ClosePanelCommon"

	function closeCommonBind.luaTrigger(inputInfo)
		self.btnCloseUButton.luaClick()
	end

	function self.historyListUlist.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
		local extraInfo = data.extraInfo

		if extraInfo and (extraInfo[Const.CHAT_EXTRA_TYPE.Item] or extraInfo[Const.CHAT_EXTRA_TYPE.PositionCard] or pg.game.chat:getPetCardSnapshot(extraInfo)) then
			ClientTextUtils.setText(txtNameUSDFText, pg.getFormatText(pg.getGameString("HYPER_LINK"), data.textContent))
		else
			ClientTextUtils.setText(txtNameUSDFText, pg.game.chat:filterLockedHelpLinks(data.textContent))
		end

		function button.luaClick(navConfirm)
			if navConfirm then
				return
			end

			local function sendSelected()
				self.selectedMessageData = data

				local text = data.originalPetText or data.textContent
				local subType = data.subType
				local extraInfo = data.extraInfo
				local curSelectedChannelData = self.view.channelListUList.selectedItem

				pg.game.chat:sendMessage(text, subType, curSelectedChannelData.type, curSelectedChannelData.channelId or curSelectedChannelData.playerId, extraInfo)
				self.btnCloseUButton.luaClick()
			end

			if data.needPetConfirm then
				pg.global.ui:open(UIConst.UI_ID_COMMON_CONFIRM, {
					title = pg.getGameString("WARNING"),
					desc = data.textContent,
					okCb = sendSelected
				})

				return
			end

			sendSelected()
		end
	end
end

function HistoryInformationComponent:refreshHistoryInformationList(selectedChannelId)
	self.view.panelUComponent:TryChangePage("ShowPopup", 1)

	local chatMessageListData = pg.game.chat:getVisibleChatMessageListData()
	local historyList = {}

	for _, data in pairs(chatMessageListData) do
		for _, msg in pairs(data) do
			if msg.tIndex == pg.game.chat.messageType.SelfPlayer then
				local alreadyHave = false

				for _, historyInfo in pairs(historyList) do
					if self:checkHistoryTextEqual(historyInfo, msg) then
						alreadyHave = true
						historyInfo.timeStamp = msg.timeStamp

						break
					end
				end

				if not alreadyHave then
					local textContent = msg.textContent
					local petLabel, petLevel

					if msg.subType == pg.game.chat.subMessageType.Audio then
						textContent = pg.game.chat:getAudioMessageText(msg)
					else
						textContent = pg.game.chat:getTextContentFromExtraInfo(msg.extraInfo) or textContent

						local pet = pg.game.chat:getPetCardSnapshot(msg.extraInfo)

						if pet then
							petLabel = textContent
							petLevel = tonumber(pet.level)
						end
					end

					table.insert(historyList, {
						textContent = textContent,
						originalPetText = msg.extraInfo and msg.extraInfo[Const.CHAT_EXTRA_TYPE.Pet] and msg.textContent,
						petLabel = petLabel,
						petLevel = petLevel,
						subType = msg.subType,
						timeStamp = msg.timeStamp,
						extraInfo = msg.extraInfo
					})
				end
			end
		end
	end

	local petLabelCount = {}

	for _, historyInfo in pairs(historyList) do
		local label = historyInfo.petLabel

		if label then
			petLabelCount[label] = (petLabelCount[label] or 0) + 1
		end
	end

	for _, historyInfo in pairs(historyList) do
		local label = historyInfo.petLabel

		if label and petLabelCount[label] > 1 then
			historyInfo.needPetConfirm = true

			if historyInfo.petLevel then
				historyInfo.textContent = ClientTextUtils.concatByLanguage(historyInfo.textContent, ClientTextUtils.formatShortLevel(historyInfo.petLevel))
			end
		end
	end

	local function sort(a, b)
		return a.timeStamp > b.timeStamp
	end

	table.sort(historyList, sort)
	self.historyListUlist:SetList(historyList)
end

function HistoryInformationComponent:checkHistoryTextEqual(msg1, msg2)
	local firstPet = msg1.extraInfo and msg1.extraInfo[Const.CHAT_EXTRA_TYPE.Pet]
	local secondPet = msg2.extraInfo and msg2.extraInfo[Const.CHAT_EXTRA_TYPE.Pet]

	if firstPet ~= nil or secondPet ~= nil then
		return firstPet == secondPet and msg1.subType == msg2.subType and (msg1.originalPetText or msg1.textContent) == (msg2.originalPetText or msg2.textContent)
	end

	if msg1.extraInfo and msg2.extraInfo then
		local text1 = msg1.subType == pg.game.chat.subMessageType.Audio and pg.game.chat:getAudioMessageText(msg1) or pg.game.chat:getTextContentFromExtraInfo(msg1.extraInfo) or msg1.textContent
		local text2 = msg2.subType == pg.game.chat.subMessageType.Audio and pg.game.chat:getAudioMessageText(msg2) or pg.game.chat:getTextContentFromExtraInfo(msg2.extraInfo) or msg2.textContent

		return text1 == text2
	end

	if msg1.textContent == msg2.textContent then
		return true
	end

	return false
end

return HistoryInformationComponent
