-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Chat\\Component\\ChatComponentOfAI.lua

local ChatComponent = require("Guis.Panels.Chat.Component.ChatComponent")
local AIChatSession = require("GameApp.Chat.AIChatSession")
local ClientTextUtils = require("Utils.ClientTextUtils")
local TimerManager = require("Core.Timer.TimerManager")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local SysConfigData = require("Data.sys_config_data")
local VoiceInputTooltip = require("Guis.Panels.Chat.Component.VoiceInputTooltip")
local ChatImageUtils = require("Guis.Utils.ChatImageUtils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local AI_QUERY_HISTORY_HIDE_DELAY = 0.3

local function isBlankText(text)
	return string.isNilOrEmpty(text) or not string.find(text, "%S")
end

local function clearImageRequest(requests, item)
	local binding = requests[item]

	if binding then
		ChatImageUtils.detach(binding.request, binding.image)

		requests[item] = nil
	end
end

function ChatComponent:clearAIAnswerImages(button)
	if not self.aiImageRequests then
		return
	end

	local requests = self.aiImageRequests[button]

	if requests then
		for item in pairs(requests) do
			clearImageRequest(requests, item)
		end

		self.aiImageRequests[button] = nil
	end
end

function ChatComponent:clearAIImages()
	if self.aiImageRequests then
		for button in pairs(self.aiImageRequests) do
			self:clearAIAnswerImages(button)
		end
	end

	if self.aiImageCache then
		for _, request in pairs(self.aiImageCache) do
			ChatImageUtils.release(request)
		end

		self.aiImageCache = nil
	end
end

function ChatComponent:isAIChat()
	return self.ctrl.curTabType == pg.game.chat.tabType.AI
end

function ChatComponent:initAIVoiceInput()
	self.aiVoiceInputTooltip = VoiceInputTooltip.new(self, self.view.btnVoiceAIUButton, function()
		local session = pg.game.chat.aiChat

		if not self:isAIChat() or session.pending then
			return
		end

		local trackKey = session.trackKey

		self:hideAIQueryHistory()

		return function(text)
			if not self:isAIChat() or not session:isCurrent(trackKey) then
				return
			end

			self.view.bottomSendUComponent:TryChangePage("Switch", 0)
			self:setChatInputTextSilent(ClientTextUtils.getValidName(text, AIChatSession.QUERY_LIMIT))
			self:hideAIQueryHistory()
		end
	end)
end

function ChatComponent:openAIChat()
	self:clearAIImages()
	pg.game.chat.aiChat:open()
	self.ctrl:startAIChatVisit()

	local aiName = pg.getGameString("AI_NAME")

	self:resetBottomInputState()
	self:resetCurrentPageTranslationState()

	self.curSelectedChannelId = nil
	self.curSelectedChannelType = nil
	self.needSetBottom = true

	self:resetNewMessageCount()
	self.view.secondTabRectTransform.gameObject:SetActiveEx(false)
	self.view.channelTipUWidget:SetActive(false)
	self.view.noMessageRectTransform.gameObject:SetActiveEx(false)
	self.view.topInfoRectTransform.gameObject:SetActiveEx(false)
	ClientTextUtils.setText(self.view.channelNameUText, aiName)
	ClientTextUtils.setText(self.view.txtNameChangeUSDFText, aiName)
	ClientTextUtils.setText(self.view.nameCoverUSDFText, aiName)
	self.view.bottomSendUComponent.gameObject:SetActiveEx(true)
	self.view.bottomSendUComponent:TryChangePage("Switch", 0)
	self.view.bottomSendUComponent:TryChangePage("Disable", 0)
	self.view.privateUComponent:TryChangePage("PrivateState", 0)
	self.view.chatUInputField:SetCharacterLimit(AIChatSession.QUERY_LIMIT * 2, true)
	self:setChatInputTextSilent("")
	pg.global.prefsCacheUtils:setString(pg.me.uid .. ClientConst.PrefKey.ChatChannelRecord, "v2|" .. pg.game.chat.tabType.AI .. "|")
	self:hideAIQueryHistory()
	self:refreshAIChat()
end

function ChatComponent:hideAIChat()
	self.ctrl:reportAIChatVisit()
	self:clearAIImages()
	self:hideAIQueryHistory()

	self.view.btnVoiceUButton.interactable = true

	self.view.chatUInputField:SetCharacterLimit((SysConfigData.CHAT_LIMIT_MAX or 50) * 2, true)
	self:setChatInputTextSilent("")
end

function ChatComponent:setChatInputTextSilent(text)
	self.suppressAIQueryHistory = true

	ClientTextUtils.setText(self.view.chatUInputField, text)

	self.suppressAIQueryHistory = false
end

function ChatComponent:sendAIInput()
	self.needSetBottom = true

	if pg.game.chat.aiChat:send(self.view.chatUInputField.text) then
		self.suppressAIQueryHistory = true

		ClientTextUtils.setText(self.view.chatUInputField, "")
		self:hideAIQueryHistory()
		self.view.chatUInputField:DeSelect()

		self.suppressAIQueryHistory = false
	end
end

function ChatComponent:refreshAIChat()
	if not self:isAIChat() then
		return
	end

	local session = pg.game.chat.aiChat

	if self.view.messageListUList.normalizedScrollPosition.y <= self.bottomViewHeight then
		self.needSetBottom = true
	end

	self.view.messageListUList:SetList(session.messages)
	self:checkSendButtonState()

	self.view.btnVoiceAIUButton.interactable = session.pending == nil
end

function ChatComponent:openAIImagePreview(answer, contentIndex)
	local images, selectedIndex = {}

	for i, content in ipairs(answer.content) do
		if content.tIndex == 2 then
			images[#images + 1] = {
				url = content.url
			}

			if i == contentIndex then
				selectedIndex = #images
			end
		end
	end

	if selectedIndex then
		pg.global.ui:open(UIConst.UI_ID_CHAT_PICTURE_PREVIEW, {
			images = images,
			index = selectedIndex
		})
	end
end

local function measureAIText(text)
	local width = text:GetTargetWidth()

	text:SetSizeX(width)
	text:SetSizeY(text:GetTargetHeight(width))
end

function ChatComponent:renderAIAnswer(button, data, layoutOnly)
	button:TryChangePage("Type", 8)
	button:TryChangePage("GroupOwner", 0)

	local objectReference = button:GetComponent("ObjectReference")
	local playerInfoUButton = objectReference:GetRefValue("playerInfoUButton")

	playerInfoUButton.luaClick = nil
	playerInfoUButton.interactable = false

	local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")
	local aiObjectReference = objectReference:GetRefValue("aiObjectReference")

	ClientTextUtils.setText(txtNameUBaseText, pg.getGameString("AI_NAME"))

	local listUList = aiObjectReference:GetRefValue("listUList")
	local btnUWidget = aiObjectReference:GetRefValue("btnUWidget")
	local btnLikeUButton = aiObjectReference:GetRefValue("btnLikeUButton")
	local btnFeedbackUButton = aiObjectReference:GetRefValue("btnFeedbackUButton")
	local txtFeedbackUSDFText = aiObjectReference:GetRefValue("txtFeedbackUSDFText")

	local function renderContent(item, index, content, measureOnly)
		local objectReference = item:GetComponent("ObjectReference")

		if content.tIndex == 2 then
			if layoutOnly or measureOnly then
				return
			end

			local imageUImage = objectReference:GetRefValue("imageUImage")
			local adaptationBoxUXAdaptionRect = objectReference:GetRefValue("adaptationBoxUXAdaptionRect")
			local btnUButton = objectReference:GetRefValue("btnUButton")

			function btnUButton.luaClick()
				self:openAIImagePreview(data, index + 1)
			end

			if not self.aiImageRequests then
				self.aiImageRequests = {}
			end

			if not self.aiImageCache then
				self.aiImageCache = {}
			end

			local requests = self.aiImageRequests[button]

			if not requests then
				requests = {}
				self.aiImageRequests[button] = requests
			end

			local cacheKey = data.msgId .. ":" .. index
			local request = self.aiImageCache[cacheKey]

			if request and request.url ~= content.url then
				ChatImageUtils.release(request)

				self.aiImageCache[cacheKey] = nil
				request = nil
			end

			local binding = requests[item]

			if not binding or binding.request ~= request then
				clearImageRequest(requests, item)

				if request then
					ChatImageUtils.bind(request, imageUImage, adaptationBoxUXAdaptionRect)
				else
					request = ChatImageUtils.load(imageUImage, adaptationBoxUXAdaptionRect, content.url)
					self.aiImageCache[cacheKey] = request
				end

				requests[item] = {
					request = request,
					image = imageUImage
				}
			end
		elseif content.tIndex == 3 then
			local listUList = objectReference:GetRefValue("listUList")

			function listUList.luaRenderItem(questionButton, _, question)
				local objectReference = questionButton:GetComponent("ObjectReference")
				local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

				ClientTextUtils.setText(txtNameUSDFText, question.text)
				measureAIText(txtNameUSDFText)

				objectReference:GetRefValue("btnClickUButton").luaClick = function()
					self.needSetBottom = true

					pg.game.chat.aiChat:send(question.text, question.trackKey)
				end
			end

			listUList:SetList(content.questions)
		else
			local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

			if content.richText == nil then
				local success, richText = pcall(UIUtils.HtmlToRichText, content.text)

				content.richText = success and richText or content.text
			end

			local displayText = pg.game.chat:filterLockedHelpLinks(content.richText)
			local hasHyperlink = not string.isNilOrEmpty(displayText) and string.find(string.lower(displayText), "<link=", 1, true) ~= nil

			txtNameUSDFText.disableTextLinkHotkey = not hasHyperlink

			LuaUIUtils.customSetText(txtNameUSDFText, displayText, hasHyperlink, nil, nil, "2")
			measureAIText(txtNameUSDFText)
		end
	end

	function listUList.luaDynamicRenderItem(item, index, content)
		renderContent(item, index, content, true)
	end

	listUList.luaRenderItem = renderContent

	function listUList.luaSetToPool(item)
		local requests = self.aiImageRequests and self.aiImageRequests[button]

		if requests then
			clearImageRequest(requests, item)
		end
	end

	listUList:SetList(data.content)

	local showAppraise = data.needAppraise == true and not data.failed and not data.waiting

	btnUWidget:SetActive(showAppraise)
	btnLikeUButton:SetActive(showAppraise)
	btnFeedbackUButton:SetActive(showAppraise)

	local session = pg.game.chat.aiChat

	btnLikeUButton.interactable = data.appraise == nil and session.pendingAppraise == nil
	btnFeedbackUButton.interactable = not data.feedbackSubmitted and session.pendingDislike == nil
	btnLikeUButton.isSelected = data.appraise == 1
	btnFeedbackUButton.isSelected = data.feedbackSubmitted == true

	function btnLikeUButton.luaClick()
		pg.game.chat.aiChat:appraise(data, 1)
	end

	function btnFeedbackUButton.luaClick()
		pg.global.ui:open(UIConst.UI_ID_CHAT_AI_FEEDBACK, {
			answer = data
		})
	end

	ClientTextUtils.setText(txtFeedbackUSDFText, pg.getGameString("CHAT_AI_FEEDBACK"))

	if not layoutOnly then
		CS.XGUI.LayoutMgr.ForceRebuildLayoutImmediate(button)

		local hasAssociationalWord = false

		for _, content in ipairs(data.content) do
			if content.tIndex == 3 then
				hasAssociationalWord = true

				break
			end
		end

		local focusRoot = listUList.transform.parent:GetComponent("UButton")

		if focusRoot then
			focusRoot.navForceNonInteractable = hasAssociationalWord
		end
	end
end

function ChatComponent:cancelAIQueryHistoryHide()
	if self.aiHistoryPointerFrame then
		TimerManager.delFrameCb(self.aiHistoryPointerFrame)

		self.aiHistoryPointerFrame = nil
	end

	if self.aiQueryHistoryHideTimer then
		self:killTimer(self.aiQueryHistoryHideTimer)

		self.aiQueryHistoryHideTimer = nil
	end
end

function ChatComponent:hideAIQueryHistory()
	self.aiQueryHistoryWanted = false

	self:cancelAIQueryHistoryHide()

	if self.view and self.view.aITextTipsUContainer then
		self.view.aITextTipsUContainer:SetActive(false)
	end

	self:refreshAIHistoryState()
end

function ChatComponent:scheduleHideAIQueryHistory()
	self:cancelAIQueryHistoryHide()

	self.aiQueryHistoryHideTimer = self:startTimer(function()
		self.aiQueryHistoryHideTimer = nil

		self:hideAIQueryHistory()
	end, AI_QUERY_HISTORY_HIDE_DELAY)
end

local function getHistoryPointerPosition(pressOnly)
	local input = pg.global.inputMgr
	local touches = input:GetTouchCount()

	if touches > 0 then
		for i = 0, touches - 1 do
			if not pressOnly or input:GetTouchPhase(i) == 0 then
				return input:GetTouchPosition(i)
			end
		end
	elseif not pressOnly or input:GetMouseButtonDown(0) then
		local pos = UnityInput.mousePosition

		return Vector2(pos.x, pos.y)
	end
end

function ChatComponent:onAIInputDeselected()
	if self.suppressAIQueryHistory or not self:isAIChat() then
		return
	end

	local pos = getHistoryPointerPosition(false)
	local historyRect = self.view.aITextTipsUContainer.rectTransform

	if self.aiQueryHistoryWanted and not pg.game.input:isUsingGamepad() and pos and pg.global.uiMgr:RectangleContainsScreenPoint(historyRect, pos) then
		self:cancelAIQueryHistoryHide()

		self.aiHistoryPointerFrame = TimerManager.addRepeatNextFrameCb(function()
			local nextPress = getHistoryPointerPosition(true)

			if nextPress and not pg.global.uiMgr:RectangleContainsScreenPoint(historyRect, nextPress) and not pg.global.uiMgr:RectangleContainsScreenPoint(self.view.chatUInputField.rectTransform, nextPress) then
				self:hideAIQueryHistory()
			end
		end)

		return
	end

	self:scheduleHideAIQueryHistory()
end

function ChatComponent:onAIInputChanged(text)
	if self.suppressAIQueryHistory or not self:isAIChat() then
		return
	end

	if not isBlankText(text) then
		self:hideAIQueryHistory()
	end
end

function ChatComponent:onAIInputClicked()
	if self.suppressAIQueryHistory or not self:isAIChat() or not isBlankText(self.view.chatUInputField.text) then
		return
	end

	local history = pg.game.chat.aiChat:getQueryHistory()

	if #history == 0 then
		self:hideAIQueryHistory()

		return
	end

	self:cancelAIQueryHistoryHide()

	self.aiQueryHistoryWanted = true

	self.view.aITextTipsUContainer:SetActive(true)
	self:refreshAIHistoryState()
	self:ensureAIQueryHistoryContent(function()
		if not self.view or not self.aiQueryHistoryWanted or not self:isAIChat() then
			return
		end

		self:renderAIQueryHistory(pg.game.chat.aiChat:getQueryHistory())
	end)
end

function ChatComponent:ensureAIQueryHistoryContent(callback)
	if self.aiQueryHistoryRefs then
		callback()

		return
	end

	self.aiQueryHistoryLoadCallback = callback

	if self.aiQueryHistoryLoading then
		return
	end

	self.aiQueryHistoryLoading = true

	local container = self.view.aITextTipsUContainer

	local function onLoaded(content)
		self.aiQueryHistoryLoading = false

		local pendingCallback = self.aiQueryHistoryLoadCallback

		self.aiQueryHistoryLoadCallback = nil

		if not self.view or not content or not pendingCallback then
			return
		end

		if not self.aiQueryHistoryRefs then
			local objectReference = content.transform:GetComponent("ObjectReference")
			local list = objectReference:GetRefValue("listUList")
			local deleteButton = objectReference:GetRefValue("btnDeleteUButton")
			local deleteKeyContent = objectReference:GetRefValue("deleteHotKeyContent")
			local titleText = objectReference:GetRefValue("textTitleUSDFText")

			ClientTextUtils.setText(titleText, pg.getGameString("CHAT_AI_HISTORY_TITLE"))

			function deleteButton.luaClick()
				if pg.game.input:isUsingGamepad() and not self:isAIHistoryModal() then
					self:tryEnterAIHistoryModal()

					return
				end

				pg.game.chat.aiChat:clearQueryHistory()
				self:hideAIQueryHistory()
			end

			function list.luaRenderItem(button, _, data)
				local itemReference = button:GetComponent("ObjectReference")

				ClientTextUtils.setText(itemReference:GetRefValue("txtNameUSDFText"), data.text)

				function button.luaClick()
					self:sendAIQueryHistory(data.text)
				end
			end

			self.aiQueryHistoryRefs = {
				list = list,
				deleteButton = deleteButton,
				deleteKeyContent = deleteKeyContent
			}

			self:bindGamepadCancelModal()
		end

		pendingCallback()
	end

	if container:CheckURLLoaded() then
		onLoaded(container.content)
	else
		container:LoadDefaultUrlManually(onLoaded)
	end
end

function ChatComponent:renderAIQueryHistory(history)
	if #history == 0 then
		self:hideAIQueryHistory()

		return
	end

	local listData = {}

	for i = 1, #history do
		listData[i] = {
			text = history[i]
		}
	end

	self.aiQueryHistoryRefs.list:SetList(listData)
	self:refreshAIHistoryState()
end

function ChatComponent:sendAIQueryHistory(text)
	self:hideAIQueryHistory()

	self.needSetBottom = true

	if pg.game.chat.aiChat:send(text) then
		self:setChatInputTextSilent("")
	end
end

function ChatComponent:tryEnterAIHistoryModal()
	if not self:isAIChat() or IsNil(self.aiQueryHistoryRefs) then
		return true
	end

	local container = self.view.aITextTipsUContainer

	if IsNil(container) or not container.gameObject.activeSelf then
		return true
	end

	local navMgr = pg.global.navMgr
	local list = self.aiQueryHistoryRefs.list

	if IsNil(list) or navMgr:IsFocusInNavGroupOf(list) then
		return true
	end

	self:cancelAIQueryHistoryHide()

	self.suppressAIQueryHistory = true

	self.view.chatUInputField:DeSelect()

	self.suppressAIQueryHistory = false

	navMgr:PushFocusNavGroupOf(list)
	self:refreshAIHistoryState()

	return false
end

function ChatComponent:isAIHistoryModal()
	local refs = self.aiQueryHistoryRefs

	if IsNil(refs) or not pg.global.navMgr then
		return false
	end

	return pg.global.navMgr:IsFocusInNavGroupOf(refs.list)
end

function ChatComponent:bindGamepadCancelModal()
	if self.aiHistoryCancelBind or IsNil(self.view.widget) then
		return
	end

	local bind = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "aiHistoryCancelBind")

	bind.isVirtual = true
	bind.actionPath = "Raw/GamepadButtonEast"

	function bind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and self:isAIHistoryModal() then
			self.aiHistoryCancelConsumed = true

			self:cancelAIQueryHistoryHide()

			self.suppressAIQueryHistory = true

			pg.global.navMgr:PopFocusGroup()

			self.suppressAIQueryHistory = false

			self.ctrl:tryFocusChatInputField(true)
			self:refreshAIHistoryState()

			return false
		end

		if self.aiHistoryCancelConsumed then
			if inputInfo.phase == "Canceled" then
				self.aiHistoryCancelConsumed = false
			end

			return false
		end

		return true
	end

	self.aiHistoryCancelBind = bind
end

function ChatComponent:refreshAIHistoryState()
	self:refreshConsoleBarState()
	self:refreshAIHistoryDeleteKey()
end

function ChatComponent:refreshConsoleBarState()
	if not self.view or not pg.global.navMgr then
		return
	end

	local inModal = self:isAIHistoryModal()
	local showDetail = self:isAIChat() and self.aiQueryHistoryWanted == true and not IsNil(self.aiQueryHistoryRefs) and not inModal

	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_AIHistoryDetail", showDetail == true)
	CS.XGUI.Navigation.ConsoleBar.SetStateForAll("ConsoleBar_AIHistoryModal", inModal == true)
end

function ChatComponent:refreshAIHistoryDeleteKey()
	local refs = self.aiQueryHistoryRefs

	if IsNil(refs) or not pg.game.input:isUsingGamepad() then
		return
	end

	LuaUIUtils.setUIViewVisible(refs.deleteKeyContent, self:isAIHistoryModal())
end

return ChatComponent
