-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\Component\\MapMarkFilterComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local MapMarkFilterComponent = Class.LightClass("MapMarkFilterComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")
local DefaultMapMarkData = require("Data.default_map_mark_data")
local AddressDataConst = require("Const.AddressDataConst")
local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")

function MapMarkFilterComponent:findObjects()
	self.objectReference = self.view.sortFloatUComponent.transform:GetComponent("ObjectReference")
	self.inputFieldUTMPInputField = self.objectReference:GetRefValue("inputFieldUTMPInputField")
	self.listNormalUList = self.objectReference:GetRefValue("listNormalUList")
	self.btnShowUButton = self.objectReference:GetRefValue("btnShowUButton")
	self.listSearchUList = self.objectReference:GetRefValue("listSearchUList")
	self.btnCloseUButton = self.objectReference:GetRefValue("btnCloseUButton")
	self.btnClose1UButton = self.objectReference:GetRefValue("btnClose1UButton")
	self.btnCleanUButton = self.objectReference:GetRefValue("btnCleanUButton")
	self.uIPbMapSortFilterAnimation = self.objectReference:GetRefValue("uIPbMapSortFilterAnimation")
	self.btnResetUButton = self.objectReference:GetRefValue("btnResetUButton")
	self.btnFilterUButton = self.view.btnFilterUButton
	self.simpleListTagUList = self.view.listTagUList

	local objectReference = self.btnShowUButton:GetComponent("ObjectReference")

	self.imgShowUImage = objectReference:GetRefValue("imgShowUImage")
end

function MapMarkFilterComponent:initView()
	function self.listNormalUList.luaRenderItem(button, index, data)
		self:renderNormalList(button, index, data)
	end

	function self.simpleListTagUList.luaRenderItem(button, index, data)
		self:renderSimpleTagList(button, index, data)
	end

	function self.listSearchUList.luaRenderItem(button, index, data)
		self:renderNormalList(button, index, data)
	end

	function self.btnResetUButton.luaClick()
		self:resetToDefault()
	end

	function self.btnFilterUButton.luaClick()
		self:openPanel()
	end

	function self.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.btnClose1UButton.luaClick()
		self:closePanel()
	end

	function self.btnShowUButton.luaClick()
		if pg.game.map.markFilterPreferences.showFinished then
			pg.game.map.markFilterPreferences.showFinished = false

			self.btnShowUButton:TryChangePage("Check", 0)

			self.imgShowUImage.url = AddressDataConst.MAP_SORT_SHOW_FINISHED_OFF

			self:doFilter()
		else
			pg.game.map.markFilterPreferences.showFinished = true

			self.btnShowUButton:TryChangePage("Check", 1)

			self.imgShowUImage.url = AddressDataConst.MAP_SORT_SHOW_FINISHED_ON

			self:doFilter()
		end
	end

	function self.inputFieldUTMPInputField.luaOnSelect(text)
		if string.isNilOrEmpty(text) then
			self:openSearchPage(false, text)
		else
			self:openSearchPage(true, text)
		end
	end

	function self.inputFieldUTMPInputField.luaOnDeSelect(text)
		if string.isNilOrEmpty(text) then
			self:openSearchPage(false, text)
		else
			self:openSearchPage(true, text)
		end
	end

	function self.inputFieldUTMPInputField.luaValueChanged(text)
		if string.isNilOrEmpty(text) then
			self:openSearchPage(false, text)
		else
			self:openSearchPage(true, text)
		end
	end

	function self.btnCleanUButton.luaClick()
		self.inputFieldUTMPInputField.text = ""

		self:openSearchPage(false, "")
	end
end

function MapMarkFilterComponent:openSearchPage(open, text)
	if open then
		self.view.sortFloatUComponent:TryChangePage("IsSearch", 1)

		self.searchedText = text

		self:refreshSearchList(self.searchedText)
	else
		self.view.sortFloatUComponent:TryChangePage("IsSearch", 0)

		self.searchedText = nil
	end
end

function MapMarkFilterComponent:openPanel()
	self.view.sortFilterUComponent.gameObject:SetActiveEx(false)
	self.ctrl:setChooseListActive(false)
	self.ctrl:renderMultiIconSelectBox(false)
	self.ctrl:releaseLocationPresetImg()
	self.view:setLocationInfoActive(false)
	self.view:setTaskPerformanceActive(false)
	self.ctrl:refreshMapLayerSwitchHotkeyVisible()
	self.view.fakeCustomMarkUButton.gameObject:SetActiveEx(false)

	self.panelOpened = true

	self.view.sortFloatUComponent.gameObject:SetActiveEx(true)
	self:refreshNormalList()
	self.btnShowUButton:TryChangePage("Check", pg.game.map.markFilterPreferences.showFinished and 1 or 0)

	if pg.game.map.markFilterPreferences.showFinished then
		self.imgShowUImage.url = AddressDataConst.MAP_SORT_SHOW_FINISHED_ON
	else
		self.imgShowUImage.url = AddressDataConst.MAP_SORT_SHOW_FINISHED_OFF
	end

	if string.isNilOrEmpty(self.inputFieldUTMPInputField.text) then
		self:openSearchPage(false, self.inputFieldUTMPInputField.text)
	else
		self:openSearchPage(true, self.inputFieldUTMPInputField.text)
	end
end

function MapMarkFilterComponent:closePanel()
	if not self.view then
		return
	end

	self.view.sortFilterUComponent.gameObject:SetActiveEx(true)
	self.view.sortFilterUComponent:InvokeCallback(CS.XGUI.EInvokeTime.User1)
	pg.game.map:saveEnabledMarkTypes()
	UIUtils.PlayAnimation(self.uIPbMapSortFilterAnimation, "VX_Pb_Map_SortFilter_Out", function()
		self.view.sortFloatUComponent.gameObject:SetActiveEx(false)
	end)

	self.panelOpened = false

	if pg.game.map:checkDisabledTypeContains(self.ctrl.sceneId) then
		self.view.sortFilterUComponent:TryChangePage("Custom", 1)
	else
		self.view.sortFilterUComponent:TryChangePage("Custom", 0)
	end
end

function MapMarkFilterComponent:refreshNormalList()
	local data = self.model:getSortNormalListData(self.ctrl.sceneId)

	self.listNormalUList:SetList(data)
end

function MapMarkFilterComponent:refreshSimpleTagList()
	self.view.sortFilterUComponent:TryChangePage("Custom", pg.game.map:checkDisabledTypeContains(self.ctrl.sceneId) and 1 or 0)

	local data = self.model:getSortTagListData(self.ctrl.sceneId)

	self.simpleListTagUList:SetList(data)
end

function MapMarkFilterComponent:refreshSearchList(text)
	if not text then
		return
	end

	local data = self.model:getSearchListData(text, self.ctrl.sceneId)

	self.listSearchUList:SetList(data)
end

function MapMarkFilterComponent:renderSimpleTagList(button, index, data)
	if not self.ctrl then
		return
	end

	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local disabledGroups = pg.game.map.markFilterPreferences.disabledGroups
	local key = tostring(data.index)

	button:TryChangePage("select", disabledGroups[key] and 0 or 1)
	ClientTextUtils.setText(txtNameUSDFText, data.name)

	function button.luaClick()
		disabledGroups[key] = not disabledGroups[key] or nil

		self:refreshSimpleTagList()
		self:doTotalFilter()
		pg.game.map:saveEnabledMarkTypes()
	end
end

function MapMarkFilterComponent:renderNormalList(button, index, data)
	if data.tIndex == 0 then
		local objectReference = button:GetComponent("ObjectReference")
		local txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")

		ClientTextUtils.setText(txtTitleUSDFText, data.name)
	elseif data.tIndex == 1 then
		local objectReference = button:GetComponent("ObjectReference")
		local listItemUList = objectReference:GetRefValue("listItemUList")

		function listItemUList.luaRenderItem(button1, index1, data1)
			local objectReference1 = button1:GetComponent("ObjectReference")
			local iconUImage = objectReference1:GetRefValue("iconUImage")
			local txtNameUSDFText = objectReference1:GetRefValue("txtNameUSDFText")
			local txtNumUSDFText = objectReference1:GetRefValue("txtNumUSDFText")
			local numLayout = txtNumUSDFText.transform.parent

			if data1.active == 0 then
				button1:TryChangePage("Type", 2)
				button1:TryChangePage("select", 0)

				function button1.luaClick()
					pg.global.showBubbleMessageRaw(pg.getGameString("UNKNOWN_MAP_FILTER_MARK"))
				end
			else
				button1:TryChangePage("Type", 0)

				iconUImage.url = data1.icon

				ClientTextUtils.setText(txtNameUSDFText, data1.name)
				txtNumUSDFText.gameObject:SetActiveEx(false)

				if numLayout and numLayout.name == "NumLayout" then
					numLayout.gameObject:SetActiveEx(false)
				end

				local x = UIConst.MAP_CONST.SIZE_DELTA[data1.markLevel][1] * 0.85
				local y = UIConst.MAP_CONST.SIZE_DELTA[data1.markLevel][2] * 0.85
				local z = UIConst.MAP_CONST.SIZE_DELTA[data1.markLevel][3] * 0.85

				iconUImage.transform.localScale = Vector3(x, y, z)

				local map = pg.game.map
				local enabled = map:isMarkTypeEnabled(self.ctrl.sceneId, data1.configId)

				button1:TryChangePage("select", enabled and 1 or 0)

				function button1.luaClick()
					map.markFilterPreferences.types[tostring(data1.configId)] = not map:isMarkTypeEnabled(self.ctrl.sceneId, data1.configId)

					self:refreshNormalList()
					self:refreshSearchList(self.searchedText)
					self:doFilter()
				end
			end
		end

		local listData = {}
		local containsUnknown = 0
		local configCountData = pg.game.map.sceneMarkPointConfigCountData[self.ctrl.sceneId]

		for _, configId in pairs(data.categories) do
			local countInfo = configCountData and configCountData[configId]

			if countInfo then
				local active = countInfo.active or 0

				if active == 0 then
					containsUnknown = containsUnknown + 1
				else
					local t = {}

					t.name = pg.getLocalizationText(self.model:getNameByMarkType(configId))
					t.icon = self.model:getIconByMarkType(configId)
					t.active = active
					t.total = countInfo.total or 0
					t.configId = configId
					t.markLevel = DefaultMapMarkData[configId] and DefaultMapMarkData[configId].markLevel or 1
					listData[#listData + 1] = t
				end
			end
		end

		if containsUnknown > 0 then
			local t = {}

			t.active = 0
			listData[#listData + 1] = t
		end

		listItemUList:SetList(listData)
	end
end

function MapMarkFilterComponent:doFilter()
	if self.ctrl.loadVisibleMarks then
		self.ctrl:loadVisibleMarks()
	end

	local showTag = false

	for _, v in pairs(self.ctrl.markCaches) do
		if NotNil(v.button) then
			showTag = not pg.game.map:isEnabledByFilter(self.ctrl.sceneId, v.markConfigId, v.markStatus, v.spawnerId, {
				finishStateAlwaysShow = v.finishStateAlwaysShow
			}) and 1 or 0

			pg.game.map:setSceneMarkQuestPointDataFiler(v, showTag == 0)
			v.button:TryChangePage("MapFilterHide", not pg.game.map:isEnabledByFilter(self.ctrl.sceneId, v.markConfigId, v.markStatus, v.spawnerId, {
				finishStateAlwaysShow = v.finishStateAlwaysShow
			}) and 1 or 0)
		end
	end

	self:refreshQuestTagOrMark()

	if self.ctrl.markBubbleComponent then
		for key, v in pairs(self.ctrl.markBubbleComponent.bubbleMarksObjCaches) do
			local tableData = self.ctrl.markCaches[key]

			if NotNil(v.button) and tableData then
				v.button:TryChangePage("MapFilterHide", not pg.game.map:isEnabledByFilter(self.ctrl.sceneId, tableData.markConfigId, tableData.markStatus, tableData.spawnerId, {
					finishStateAlwaysShow = tableData.finishStateAlwaysShow
				}) and 1 or 0)
			end
		end
	end

	local minimap = pg.global.ui.hudV2 and pg.global.ui.hudV2.LU and pg.global.ui.hudV2.LU.minimapV2

	if minimap then
		minimap:updateMapFilter(minimap.sceneId)
	end
end

function MapMarkFilterComponent:doTotalFilter()
	if self.ctrl.loadVisibleMarks then
		self.ctrl:loadVisibleMarks()
	end

	for _, v in pairs(self.ctrl.markCaches) do
		if NotNil(v.button) then
			v.button.renderOpacity = pg.game.map:isEnabledByTotalFilter(self.ctrl.sceneId, v.markConfigId) and 1 or 0
		end
	end

	if self.ctrl.markBubbleComponent then
		for key, v in pairs(self.ctrl.markBubbleComponent.bubbleMarksObjCaches) do
			local tableData = self.ctrl.markCaches[key]

			if NotNil(v.button) and tableData then
				v.button.renderOpacity = pg.game.map:isEnabledByTotalFilter(self.ctrl.sceneId, tableData.markConfigId) and 1 or 0
			end
		end
	end

	self:refreshQuestTagOrMark()

	local minimap = pg.global.ui.hudV2 and pg.global.ui.hudV2.LU and pg.global.ui.hudV2.LU.minimapV2

	if minimap then
		minimap:updateTotalFilter(minimap.sceneId)
	end
end

function MapMarkFilterComponent:refreshQuestTagOrMark()
	for _, cache in pairs(self.ctrl.markCaches) do
		if cache.questId and NotNil(cache.button) then
			local hostId = pg.game.map:isContainMarkSpawnerId(cache.questId, cache.objId)

			if hostId then
				self.ctrl:refreshMarkVisibility(hostId)
			end

			self.ctrl:updateQuestTagHost(cache)
		end
	end
end

function MapMarkFilterComponent:resetToDefault()
	pg.game.map.markFilterPreferences.types = {}

	self:refreshNormalList()
	self:refreshSearchList(self.searchedText)
	self:doFilter()
end

function MapMarkFilterComponent:onDestroy()
	if self.panelOpened and self.ctrl then
		pg.game.map:saveEnabledMarkTypes()
	end

	UIComponent.onDestroy(self)
end

return MapMarkFilterComponent
