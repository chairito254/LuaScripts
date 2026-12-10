-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\ItemViewer\\ItemViewerCtrl.lua

local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ItemViewerCtrl = Class.LightClass("ItemViewerCtrl", UICtrl)
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local SCROLL_HINT_KEY = "ItemView_canScroll"
local FLIP_STICK_THRESHOLD = 0.65

ItemViewerCtrl.messages = {}

function ItemViewerCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
	self:initializeManagedBlur()
	pg.game.uiScene:switchToScene(UISceneConst.ITEM_VIEWER_SCENE, nil, nil, nil, self.module)

	self.itemViewerScene = pg.game.uiScene:getScene(UISceneConst.ITEM_VIEWER_SCENE)
	self.hintToken = 0
	self.flipStickReady = true
end

function ItemViewerCtrl:getManagedBlurEffect()
	return self.view and self.view.bgBlurUIBlurEffect
end

function ItemViewerCtrl:addListener()
	function self.view.btnClose.luaClick()
		self:onBtnSkip()
	end

	function self.view.btnFinish.luaClick()
		self:onBtnSkip()
	end

	function self.view.dotList.luaSelectedChanged(uList)
		self:onDotSelectChanged()
	end

	function self.view.btnPre.luaClick()
		self:onBtnPreItem()
	end

	function self.view.btnNext.luaClick()
		self:onBtnNxtItem()
	end

	function self.view.btnSwitch.luaClick()
		self:onBtnSwitchImage()
	end

	local exitBinding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.btnClose.gameObject, "closeBind")

	exitBinding.actionPath = "Common/Cancel"
	exitBinding.isVirtual = true

	function exitBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and not self:isUsingGamepad() then
			self:onBtnSkip()
		end
	end

	self:bindFlipStick()
end

function ItemViewerCtrl:onDestroy()
	self:clearModel3Content()
	pg.game.uiScene:switchOutScene(UISceneConst.ITEM_VIEWER_SCENE, true, nil, self.module)
	UICtrl.onDestroy(self)
end

function ItemViewerCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	if not info.knowledgeReportHandled then
		pg.me:reportShowContentKnowledge(info)
	end
end

function ItemViewerCtrl:checkCanOpen(showNotice, info)
	if info == nil or table.nums(info) == 0 then
		return false
	end

	local dataList = self.model:parseItemDataList(info)

	if #dataList == 0 then
		pg.global.showBubbleMessageRaw(pg.getGameString("ITEM_NO_CONTENT"), 3)

		return false
	end

	self.dataList = dataList

	return true
end

function ItemViewerCtrl:onDotSelectChanged()
	local dotButtons = self.view.dotList:GetAllButtons()

	for i = 0, dotButtons.Length - 1 do
		local dotBtn = dotButtons[i]
		local data = dotBtn.dataFromUList

		dotBtn:TryChangePage("State", data.selected and 1 or 0)
	end
end

function ItemViewerCtrl:onShow()
	self.itemViewerScene:setRawImage(self.view.modelRawImage)
	self.view.dotList:SetList(self.dataList)

	self.curSelectIndex = 1

	self:refreshItemView()
end

function ItemViewerCtrl:refreshItemView()
	local min = 1
	local max = #self.dataList

	if min > self.curSelectIndex then
		self.curSelectIndex = min
	end

	if max < self.curSelectIndex then
		self.curSelectIndex = max
	end

	self.view.dotList:SelectItem(self.curSelectIndex - 1)

	local itemData = self.dataList[self.curSelectIndex]

	if self.model3Item ~= itemData then
		self:clearModel3Content()
	end

	self.view.btnClose:SetActive(not self.model3ExitReady)
	self.view.rootComponent:TryChangePage("showLast", self:showsFinishButton(itemData) and 1 or 0)

	if string.isNilOrEmpty(itemData.tip) then
		self.view.rootComponent:TryChangePage("Tips", 0)
	else
		self.view.rootComponent:TryChangePage("Tips", 1)
		ClientTextUtils.setText(self.view.txtTips, itemData.tip)
	end

	self.view.rootComponent:TryChangePage("Type", itemData.mode)

	if itemData.mode ~= self.model.VIEWER_MODE.MODE2 then
		self.view.rootComponent:TryChangePage("HaveSwitch", 0)
	end

	if itemData.mode ~= self.model.VIEWER_MODE.MODE1 then
		self.view.imgBg:SetActive(false)
		self.itemViewerScene:hideCurModel()
		pg.game.uiScene:setMainSceneActive(true)
	end

	if itemData.mode == self.model.VIEWER_MODE.MODE1 then
		self.view.imgBg:SetActive(true)
		self.itemViewerScene:showModel(itemData)
		pg.game.uiScene:setMainSceneActive(true)
	elseif itemData.mode == self.model.VIEWER_MODE.MODE2 then
		if itemData.pictureFront and itemData.pictureBack then
			self.view.rootComponent:TryChangePage("HaveSwitch", 1)
		else
			self.view.rootComponent:TryChangePage("HaveSwitch", 0)
		end

		self.view.imgPic.url = itemData.pictureFront

		local rot = itemData.pictureRotationInit

		if rot and #rot >= 3 then
			self.view.picRect.localRotation = Quaternion.Euler(rot[1], rot[2], rot[3])
		else
			self.view.picRect.localRotation = Quaternion.Euler(0, 0, 0)
		end
	elseif itemData.mode == self.model.VIEWER_MODE.MODE3 then
		self:loadModel3Content(itemData)
	elseif itemData.mode == self.model.VIEWER_MODE.MODE4 then
		ClientTextUtils.setText(self.view.txtTitle, itemData.title)
		ClientTextUtils.setText(self.view.txtScroll.content, itemData.content)
	elseif itemData.mode == self.model.VIEWER_MODE.MODE5 then
		self:setModel5Info(itemData)
	end

	self.view.rootComponent:TryChangePage("showPre", min < self.curSelectIndex and 1 or 0)
	self.view.rootComponent:TryChangePage("showNxt", max > self.curSelectIndex and 1 or 0)
	self.view.dotList:SetActive(itemData.showPagePoint <= 0)
	self.view.btnClose:SetActive(not self.model3ExitReady)
	self:refreshGamepadPresentation()
end

function ItemViewerCtrl:inputDeviceChanged(device)
	UICtrl.inputDeviceChanged(self, device)

	if self.view == nil or self.dataList == nil or self.curSelectIndex == nil then
		return
	end

	self:refreshGamepadPresentation()
end

function ItemViewerCtrl:checkCommonQuit()
	return false
end

function ItemViewerCtrl:showsFinishButton(itemData)
	if itemData == nil or self.dataList == nil then
		return false
	end

	return self.curSelectIndex == #self.dataList and (itemData.showPagePoint or 0) <= 0
end

function ItemViewerCtrl:isUsingGamepad()
	return pg.game.input ~= nil and pg.game.input:isUsingGamepad()
end

function ItemViewerCtrl:refreshGamepadPresentation()
	local view, index = self.view, self.curSelectIndex
	local itemData = self.dataList[self.curSelectIndex]

	if itemData == nil then
		return
	end

	local waitScroll = self:isUsingGamepad() and (itemData.mode == self.model.VIEWER_MODE.MODE4 or itemData.mode == self.model.VIEWER_MODE.MODE5)

	if not waitScroll then
		self:setKeyListState(SCROLL_HINT_KEY, false)
		self:setKeyListVisible(false)

		return
	end

	self:setKeyListVisible(false)

	self.hintToken = (self.hintToken or 0) + 1

	local token = self.hintToken

	self:startFrameTimer(function()
		if self.hintToken ~= token or not self._isOpen or self.view ~= view or view._destroyed or self.curSelectIndex ~= index or self.dataList[index] ~= itemData then
			return
		end

		local scrollable = false

		if itemData.mode == self.model.VIEWER_MODE.MODE4 and self.view.txtScroll ~= nil then
			scrollable = self.view.txtScroll.needScrollable == true
		elseif itemData.mode == self.model.VIEWER_MODE.MODE5 and self.view.officialAccountUScrollRect ~= nil then
			scrollable = self.view.officialAccountUScrollRect.needScrollable == true
		end

		self:setKeyListState(SCROLL_HINT_KEY, scrollable)
		self:setKeyListVisible(scrollable)
	end, 1)
end

function ItemViewerCtrl:setKeyListVisible(visible)
	self.view.keyListUList:SetActive(visible == true)
end

function ItemViewerCtrl:setKeyListState(key, value)
	self.view.panelConsoleBar:SetState(key, value == true)
end

function ItemViewerCtrl:bindFlipStick()
	self.flipStickReady = true

	local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.rootComponent.gameObject, "itemViewerFlipStick")

	binding.actionPath = "Raw/GamepadLeftStickMove"
	binding.isVirtual = true

	function binding.luaTrigger(inputInfo)
		if inputInfo.phase ~= "Performed" then
			return
		end

		local button = self.view and self.view.btnSwitch

		if button == nil or not button.gameObject.activeInHierarchy then
			self.flipStickReady = true

			return
		end

		local stick = inputInfo.valueVec2

		if stick == nil or math.abs(stick.x) < FLIP_STICK_THRESHOLD then
			self.flipStickReady = true

			return
		end

		if not self.flipStickReady then
			return
		end

		self.flipStickReady = false

		self:onBtnSwitchImage()
	end
end

function ItemViewerCtrl:clearModel3Content()
	if not self.model3Item then
		return
	end

	self.model3Item = nil
	self.model3ExitReady = false

	local container = self.view and self.view.container

	if NotNil(container) then
		container:DestroyContent()
	end
end

function ItemViewerCtrl:loadModel3Content(itemData)
	local view = self.view

	if not view or view._destroyed or self:checkUIClosing() or self.model3Item == itemData then
		return
	end

	local container = view.container

	if IsNil(container) then
		return
	end

	self.model3Item = itemData

	UIContainerAsyncUtils.load(container, itemData.contentResId, function()
		return self.view == view and not view._destroyed and not self:checkUIClosing() and view.container == container and self.model3Item == itemData and self.dataList[self.curSelectIndex] == itemData
	end, function(content)
		if (itemData.useExitInPrefab or 0) <= 0 then
			return
		end

		self.model3ExitReady = self:bindModel3ExitButton(content)

		view.btnClose:SetActive(not self.model3ExitReady)
	end, function()
		self.model3Item = nil
	end)
end

function ItemViewerCtrl:bindModel3ExitButton(content)
	local containerRef = content:GetComponent("ObjectReference")
	local btnClose = containerRef and containerRef:GetRefValue("btnClose")

	if IsNil(btnClose) then
		error("ItemViewer MODE3 content requested a prefab exit button: " .. self.model3Item.contentResId)
	end

	function btnClose.luaClick()
		self:dismiss()
	end

	local exitBinding = KeyBindingPro.GetOrAddKeyBindingByName(btnClose.gameObject, "ItemViewerCtrlBg")

	exitBinding.actionPath = "Common/Cancel"
	exitBinding.isVirtual = true

	function exitBinding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and not self:isUsingGamepad() then
			btnClose.luaClick()
		end
	end

	return true
end

function ItemViewerCtrl:setModel5Info(itemData)
	local view, index = self.view, self.curSelectIndex

	if not self._isOpen or not view or view._destroyed or self.dataList[index] ~= itemData or itemData.mode ~= self.model.VIEWER_MODE.MODE5 then
		return
	end

	local container = view.officialAccountUContainer

	if container.forceSyncLoad then
		if NotNil(container.content) then
			container:DestroyContent()
		end

		container.forceSyncLoad = false
	end

	if IsNil(container.content) then
		view.officialAccountUScrollRect = nil
	end

	container:LoadDefaultUrlManually(function(content)
		if not self._isOpen or self.view ~= view or view._destroyed or self.curSelectIndex ~= index or self.dataList[index] ~= itemData or itemData.mode ~= self.model.VIEWER_MODE.MODE5 or IsNil(container) or IsNil(content) or container.content ~= content then
			return
		end

		view:bindOfficialAccount(content)
		self:applyModel5Info(itemData)
		self:refreshGamepadPresentation()
	end)
end

function ItemViewerCtrl:applyModel5Info(itemData)
	ClientTextUtils.setText(self.view.mode5TitleUBaseText, itemData.mode5Title)
	ClientTextUtils.setText(self.view.mode5NameUBaseText, itemData.mode5Name)
	ClientTextUtils.setText(self.view.mode5DateUBaseText, itemData.mode5Date)

	function self.view.mode5ContentUList.luaRenderItem(button, index, data)
		if data.tIndex == 0 then
			local objectReference = button:GetComponent("ObjectReference")
			local imgPicUImage = objectReference:GetRefValue("imgPicUImage")
			local listPicMultipleUList = objectReference:GetRefValue("listPicMultipleUList")
			local txtDetailsUBaseText = objectReference:GetRefValue("txtDetailsUBaseText")
			local multiImg = #data.mode5Imgs > 1
			local haveImgInfo = data.mode5ImgInfo ~= nil

			button:TryChangePage("Type", multiImg and 1 or 0)
			button:TryChangePage("HaveDetails", haveImgInfo and 1 or 0)

			if haveImgInfo then
				ClientTextUtils.setText(txtDetailsUBaseText, data.mode5ImgInfo)
			end

			if multiImg then
				function listPicMultipleUList.luaRenderItem(button2, index2, data2)
					local imageObjectReference = button2:GetComponent("ObjectReference")

					imageObjectReference:GetRefValue("imgPicUImage").url = data2.url
				end

				local imgData = {}

				for index, value in ipairs(data.mode5Imgs) do
					table.insert(imgData, {
						url = value
					})
				end

				listPicMultipleUList:SetList(imgData)
			elseif data.mode5Imgs[1] then
				imgPicUImage.url = data.mode5Imgs[1]
			end
		elseif data.tIndex == 1 then
			local textObjectReference = button:GetComponent("ObjectReference")

			ClientTextUtils.setText(textObjectReference:GetRefValue("txtContentUSDFText"), data.mode5TxtContent)
		end
	end

	local mode5Data = {
		{
			tIndex = 0,
			mode5Imgs = itemData.mode5Imgs,
			mode5ImgInfo = itemData.mode5ImgInfo
		},
		{
			tIndex = 1,
			mode5TxtContent = itemData.mode5TxtContent
		}
	}

	self.view.mode5ContentUList:SetList(mode5Data)
end

function ItemViewerCtrl:onBtnPreItem()
	self.curSelectIndex = self.curSelectIndex - 1

	self:refreshItemView()
end

function ItemViewerCtrl:onBtnNxtItem()
	self.curSelectIndex = self.curSelectIndex + 1

	self:refreshItemView()
end

function ItemViewerCtrl:onBtnSwitchImage()
	local itemData = self.dataList[self.curSelectIndex]

	if itemData.pictureFront ~= self.view.imgPic.url then
		self.view.imgPic.url = itemData.pictureFront
	else
		self.view.imgPic.url = itemData.pictureBack
	end
end

function ItemViewerCtrl:onBtnSkip()
	self:dismiss()
end

function ItemViewerCtrl:onHide()
	self:clearModel3Content()
end

return ItemViewerCtrl
