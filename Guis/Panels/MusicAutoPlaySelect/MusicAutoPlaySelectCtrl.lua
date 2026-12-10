-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicAutoPlaySelect\\MusicAutoPlaySelectCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local MusicianConst = require("Common.Const.MusicianConst")
local musicData = require("Data.musician_music_data")
local musicDirData = require("Data.musician_music_dir_data")
local instrumentTypeData = require("Data.instrument_type_data")
local MusicAutoPlaySelectCtrl = Class.LightClass("MusicAutoPlaySelectCtrl", UICtrl)
local SORT_ASC = 1
local SORT_DESC = -1

function MusicAutoPlaySelectCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.openInfo = {}
	self.systemMusic = self:buildSystemMusic()
	self.categories = self:buildCategories()
	self.currentCategoryId = 0
	self.sortDirection = SORT_ASC
	self.selectedMusic = nil
	self.filteredMusic = {}
end

function MusicAutoPlaySelectCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.openInfo = info or {}

	self:setupStaticTexts()

	self.currentCategoryId = self.openInfo.categoryId or 0
	self.selectedMusic = self.openInfo.musicId

	self:refreshCategoryList()
	self:refreshSongList()
end

function MusicAutoPlaySelectCtrl:setupStaticTexts()
	local titleText = ClientTextUtils.getGameString("MUSICAL_MY_MUSIC_TITLE")
	local autoMusicText = ClientTextUtils.getGameString("MUSICAL_AUTO_MUSIC_BUTTON")

	ClientTextUtils.setText(self.view.titleText, titleText)
	ClientTextUtils.setText(self.view.btnComfirmText, autoMusicText)
	ClientTextUtils.setText(self.view.btnAutoText, autoMusicText)
end

function MusicAutoPlaySelectCtrl:addListener()
	function self.view.propListUList.luaRenderItem(button, _, data)
		self:renderCategoryItem(button, data)
	end

	function self.view.propListUList.luaSelectedChanged(uList)
		self:onCategorySelected(uList)
	end

	function self.view.propListUList.luaClick(button, data)
		self:onCategoryClicked(button, data)
	end

	function self.view.list1UList.luaRenderItem(button, _, data)
		self:renderSystemMusicItem(button, data)
	end

	function self.view.list1UList.luaSelectedChanged(uList)
		self:onMusicSelected(uList.selectedItem)
	end

	function self.view.list2UList.luaRenderItem(button, _, data)
		self:renderCustomMusicItem(button, data)
	end

	function self.view.btnComfirmUButton.luaClick()
		self:onClickAutoPlay()
	end

	function self.view.btnAutoUButton.luaClick()
		self:onClickAutoPlay()
	end

	function self.view.btnSortUButton.luaClick()
		self:onClickSort()
	end

	function self.view.searchUTMPInputField.luaValueChanged()
		self:refreshSongList()
	end

	function self.view.searchUTMPInputField.luaEndEdit()
		self:refreshSongList()
	end

	self:bindCloseButton()
end

function MusicAutoPlaySelectCtrl:buildSystemMusic()
	local musicList = {}

	for musicId, config in pairs(musicData) do
		local directory = musicDirData[config.contentsId]

		if not directory or not directory.instrument then
			error("MusicAutoPlaySelect music directory instrument is missing")
		end

		if not instrumentTypeData[directory.instrument] then
			error("MusicAutoPlaySelect instrument type configuration is missing")
		end

		musicList[#musicList + 1] = {
			isSystem = true,
			musicId = musicId,
			categoryId = directory.instrument,
			instrumentId = directory.instrument,
			name = ClientTextUtils.getLocalizationText(config.name or tostring(musicId)),
			length = tonumber(config.time) or 0,
			text = config.txt
		}
	end

	table.sort(musicList, function(left, right)
		return left.musicId < right.musicId
	end)

	return musicList
end

function MusicAutoPlaySelectCtrl:buildCategories()
	local categories = {
		{
			id = 0,
			text = ClientTextUtils.getGameString("ALL")
		}
	}
	local categoryMap = {}

	for _, music in ipairs(self.systemMusic) do
		categoryMap[music.categoryId] = true
	end

	local categoryIds = {}

	for categoryId in pairs(categoryMap) do
		categoryIds[#categoryIds + 1] = categoryId
	end

	table.sort(categoryIds)

	for _, categoryId in ipairs(categoryIds) do
		local config = instrumentTypeData[categoryId]

		if config then
			categories[#categories + 1] = {
				id = categoryId,
				textId = config.name
			}
		end
	end

	return categories
end

function MusicAutoPlaySelectCtrl:refreshCategoryList()
	self.isRefreshing = true

	self.view.propListUList:SetList(self.categories)

	self.isRefreshing = false
end

function MusicAutoPlaySelectCtrl:refreshSongList()
	if self.isRefreshing then
		return
	end

	local searchText = self:getSearchText()
	local musicList = {}
	local selectedExists = false

	for _, music in ipairs(self.systemMusic) do
		local inCategory = self.currentCategoryId == 0 or music.categoryId == self.currentCategoryId
		local inSearch = searchText == "" or string.find(string.lower(music.name), searchText, 1, true)

		if inCategory and inSearch then
			musicList[#musicList + 1] = music
			selectedExists = selectedExists or music.musicId == self.selectedMusic
		end
	end

	table.sort(musicList, function(left, right)
		if left.musicId == right.musicId then
			return false
		end

		if self.sortDirection == SORT_ASC then
			return left.musicId < right.musicId
		end

		return left.musicId > right.musicId
	end)

	if self.selectedMusic and not selectedExists then
		self.selectedMusic = nil
	end

	self.filteredMusic = musicList
	self.isRefreshing = true

	self.view.list1UList:SetList(musicList)
	self.view.list2UList:SetList({})

	self.isRefreshing = false

	self:refreshMusicItemStates()
	self:refreshConfirmButtonState()
	self:refreshSortText()
	self.view.btnSortUButton:TryChangePage("Sort", self.sortDirection == SORT_ASC and 0 or 1)
end

function MusicAutoPlaySelectCtrl:renderCategoryItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textComponent = objectReference:GetRefValue("txtNameUBaseText")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local bgUWidget = objectReference:GetRefValue("bgUWidget")

	if data.textId then
		ClientTextUtils.setTextWithId(textComponent, data.textId)
	else
		ClientTextUtils.setText(textComponent, data.text or "")
	end

	local isSelected = data.id == self.currentCategoryId

	iconUImage:SetActiveFastest(false)
	bgUWidget:SetActiveFastest(false)
	button:TryChangePage("button", isSelected and 5 or 0)

	button.isSelected = isSelected

	function button.luaClick()
		self:onCategoryClicked(button, data)
	end
end

function MusicAutoPlaySelectCtrl:renderSystemMusicItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textName = objectReference:GetRefValue("textMusicUSDFText")
	local textTime = objectReference:GetRefValue("textTimeUSDFText")
	local iconMusicUImage = objectReference:GetRefValue("iconMusicUImage")
	local instrumentConfig = instrumentTypeData[data.instrumentId]

	ClientTextUtils.setText(textName, data.name)
	ClientTextUtils.setText(textTime, self:formatTime(data.length))

	iconMusicUImage.url = instrumentConfig.icon

	button:TryChangePage("Type", 3)

	local isSelected = data.musicId == self.selectedMusic

	button:TryChangePage("button", isSelected and 5 or 0)

	button.isSelected = isSelected

	function button.luaClick()
		self:onMusicSelected(data)
	end
end

function MusicAutoPlaySelectCtrl:renderCustomMusicItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textName = objectReference:GetRefValue("textNameUSDFText")

	ClientTextUtils.setText(textName, data.name or "")
end

function MusicAutoPlaySelectCtrl:onCategorySelected(uList)
	self:onCategoryClicked(nil, uList.selectedItem)
end

function MusicAutoPlaySelectCtrl:onCategoryClicked(_, selectedItem)
	if self.isRefreshing then
		return
	end

	if not selectedItem then
		return
	end

	local categoryId = selectedItem.id or 0

	if categoryId == self.currentCategoryId then
		return
	end

	self.currentCategoryId = categoryId

	self:refreshCategoryButtonStates()
	self:refreshSongList()
end

function MusicAutoPlaySelectCtrl:refreshCategoryButtonStates()
	for index, category in ipairs(self.categories) do
		local success, button = self.view.propListUList:TryGetChildAt(index - 1)

		if success then
			local isSelected = category.id == self.currentCategoryId

			button:TryChangePage("button", isSelected and 5 or 0)

			button.isSelected = isSelected
		end
	end
end

function MusicAutoPlaySelectCtrl:onMusicSelected(data)
	if self.isRefreshing then
		return
	end

	self.selectedMusic = data and data.musicId or nil

	self:refreshSongList()
end

function MusicAutoPlaySelectCtrl:refreshMusicItemStates()
	for index, music in ipairs(self.filteredMusic) do
		local success, button = self.view.list1UList:TryGetChildAt(index - 1)

		if success then
			local isSelected = music.musicId == self.selectedMusic

			button:TryChangePage("button", isSelected and 5 or 0)

			button.isSelected = isSelected
		end
	end
end

function MusicAutoPlaySelectCtrl:refreshConfirmButtonState()
	local hasSelectedMusic = self.selectedMusic ~= nil

	self.view.btnComfirmUButton:TryChangePage("button", hasSelectedMusic and 0 or 4)

	self.view.btnComfirmUButton.interactable = hasSelectedMusic
	self.view.btnComfirmUButton.visualInteractable = hasSelectedMusic
end

function MusicAutoPlaySelectCtrl:onClickAutoPlay()
	self:selectMusic(true)
end

function MusicAutoPlaySelectCtrl:onClickSort()
	self.sortDirection = self.sortDirection == SORT_ASC and SORT_DESC or SORT_ASC

	self:refreshSongList()
end

function MusicAutoPlaySelectCtrl:selectMusic(openAutoPlay)
	local musicInfo = self:findMusic(self.selectedMusic)

	if not musicInfo then
		return
	end

	local player = self.openInfo.player or pg.me and pg.me.musicianPlayer
	local callback = self.openInfo.callback

	local function onMusicSelected(success)
		if success ~= true then
			return
		end

		if callback then
			callback(musicInfo)
		elseif player then
			player:setTextName(musicInfo.name)
			player:loadText(musicInfo.text or "", musicInfo.length)
		end

		if self.openInfo.returnToAutoPlay then
			self:close()

			return
		end

		if not openAutoPlay then
			self:close()

			return
		end

		local openInfo = {
			autoStart = true,
			player = player,
			musicId = musicInfo.musicId,
			name = musicInfo.name,
			textName = musicInfo.name,
			length = musicInfo.length,
			text = musicInfo.text,
			isSystem = musicInfo.isSystem == true,
			isSelfCreated = musicInfo.isSelfCreated == true,
			instrumentId = musicInfo.instrumentId,
			authorId = musicInfo.authorId,
			authorName = musicInfo.authorName,
			authorInfo = musicInfo.authorInfo,
			authorHeadIcon = musicInfo.authorHeadIcon,
			authorHeadFrame = musicInfo.authorHeadFrame
		}

		if self.openInfo.onAutoPlay then
			self.openInfo.onAutoPlay(openInfo)
			self:close()

			return
		end

		pg.global.ui:closeImmediately(UIConst.UI_ID_MUSIC_AUTO_PLAY_SELECT)
		pg.global.ui:open(UIConst.UI_ID_MUSIC_AUTO_PLAY, openInfo)
	end

	if pg.me then
		pg.me:selectMusicianMusic(MusicianConst.MUSIC_TYPE.SYSTEM, tostring(musicInfo.musicId), "", onMusicSelected)
	else
		onMusicSelected(true)
	end
end

function MusicAutoPlaySelectCtrl:bindCloseButton()
	local closeButton = self.view.popupObjectReference:GetRefValue("rightUpCornerCloseBtn")

	self.closeButton = closeButton

	if closeButton then
		function closeButton.luaClick()
			self:close()
		end
	end
end

function MusicAutoPlaySelectCtrl:findMusic(musicId)
	for _, music in ipairs(self.systemMusic) do
		if music.musicId == musicId then
			return music
		end
	end
end

function MusicAutoPlaySelectCtrl:getSearchText()
	local text = self.view.searchUTMPInputField.text or ""

	return string.lower(tostring(text))
end

function MusicAutoPlaySelectCtrl:getSavedMusicInfo()
	return 0, 0
end

function MusicAutoPlaySelectCtrl:refreshSortText()
	local savedCount, capacity = self:getSavedMusicInfo()
	local text = ClientTextUtils.getFormatText(pg.getGameString("MUSICAL_SAVED_SELF_MUSIC"), savedCount, capacity)

	ClientTextUtils.setText(self.view.btnSortUSDFText, text)
end

function MusicAutoPlaySelectCtrl:formatTime(seconds)
	local totalSeconds = math.floor(math.max(tonumber(seconds) or 0, 0))

	return string.format("%d:%02d", math.floor(totalSeconds / 60), totalSeconds % 60)
end

function MusicAutoPlaySelectCtrl:onDestroy()
	if self.view then
		self.view.propListUList.luaRenderItem = nil
		self.view.propListUList.luaSelectedChanged = nil
		self.view.propListUList.luaClick = nil
		self.view.list1UList.luaRenderItem = nil
		self.view.list1UList.luaSelectedChanged = nil
		self.view.list2UList.luaRenderItem = nil
		self.view.btnComfirmUButton.luaClick = nil
		self.view.btnAutoUButton.luaClick = nil
		self.view.btnSortUButton.luaClick = nil
		self.view.searchUTMPInputField.luaValueChanged = nil
		self.view.searchUTMPInputField.luaEndEdit = nil
	end

	if self.closeButton then
		self.closeButton.luaClick = nil
	end

	UICtrl.onDestroy(self)
end

return MusicAutoPlaySelectCtrl
