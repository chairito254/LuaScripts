-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\MusicListen\\MusicListenCtrl.lua

local Class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local EntityManager = require("Core.Common.EntityManager")
local MusicianConst = require("Common.Const.MusicianConst")
local MusicianMusicData = require("Data.musician_music_data")
local MusicListenCtrl = Class.LightClass("MusicListenCtrl", UICtrl)

MusicListenCtrl.messages = {
	[MessageName.MUSICIAN_PERFORMANCE_ACTIVITY_CHANGED] = {
		"onMusicianActivityChanged",
		true
	}
}

local TAB_ALL = 0
local TAB_FRIEND = 1
local TAB_SELF = 2
local TAB_DATA = {
	{
		name = "ALL",
		tIndex = TAB_ALL
	},
	{
		name = "FRIEND",
		tIndex = TAB_FRIEND
	},
	{
		name = "SELF",
		tIndex = TAB_SELF
	}
}

local function sortMusicListItem(left, right)
	if left.playerName == right.playerName then
		return left.uid < right.uid
	end

	return left.playerName < right.playerName
end

local function isSelfOnlyMusicList(musicList, musician)
	return #musicList == 1 and tostring(musicList[1].uid) == tostring(musician.uid)
end

function MusicListenCtrl:getLocalMusician()
	local musician = pg.me

	if not musician or not musician.getMusicianListenVolume then
		error("MusicListen local musician component is unavailable")
	end

	return musician
end

function MusicListenCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.currentTab = TAB_ALL
	self.accompanimentEnabled = true
	self.musicList = {}
	self.musicListBuildBuffer = {}
	self.musicListItemByUid = {}
	self.musicListBuildVersion = 0
	self.refreshingTabs = false

	ClientTextUtils.setText(self.view.titleUSDFText, pg.getGameString("MUSICAL_SETTING_TITLE"))
end

function MusicListenCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.currentTab = TAB_ALL
end

function MusicListenCtrl:onPostOpen(info, isReOpen)
	UICtrl.onPostOpen(self, info, isReOpen)
	self:refreshTabList()
	self:refreshPlaylist(true)
end

function MusicListenCtrl:addListener()
	local function closeFunc()
		self:close()
	end

	self.view.btnCloseUButton.luaClick = closeFunc
	self.view.btnCloseMinUButton.luaClick = closeFunc

	function self.view.listTabUList.luaRenderItem(button, _, data)
		self:renderTabItem(button, data)
	end

	function self.view.listTabUList.luaSelectedChanged(uList)
		self:onTabSelected(uList)
	end

	function self.view.playlistUList.luaRenderItem(button, _, data)
		self:renderPlaylistItem(button, data)
	end

	self.view.sliderUSlider.enableValueChangedCallback = true

	function self.view.sliderUSlider.luaValueChanged(value)
		self:onVolumeChanged(value)
	end

	function self.view.btnAccompanimentUButton.luaClick()
		self:onAccompanimentClicked()
	end

	function self.view.btnMuteAllUButton.luaClick()
		self:onMuteAllClicked()
	end
end

function MusicListenCtrl:onMusicianActivityChanged()
	if self:checkUIOpen() then
		self:refreshPlaylist()
	end
end

function MusicListenCtrl:refreshSettings()
	local musician = self:getLocalMusician()
	local muteAll = musician:isMusicianListenMuteAll()

	self.accompanimentEnabled = musician:isAccompanimentEnabled()

	local usePerformanceVolume = isSelfOnlyMusicList(self.musicList, musician)
	local volume

	if usePerformanceVolume then
		volume = musician:getMusicianPerformanceVolume()
	else
		volume = musician:getMusicianListenVolume()
	end

	self.view.sliderUSlider:SetValueWithoutCallback(self:percentToSlider(volume))
	ClientTextUtils.setText(self.view.textUSDFText, tostring(volume))
	ClientTextUtils.setText(self.view.txtAccompanimentUSDFText, pg.getGameString("MUSICAL_ACCOMPANIMENT"))
	ClientTextUtils.setText(self.view.txtMuteAllUSDFText, pg.getGameString("MUSICAL_STOP_ALL_MUSIC"))
	self:setButtonState(self.view.btnAccompanimentUButton, self.accompanimentEnabled)
	self:setButtonState(self.view.btnMuteAllUButton, muteAll)
end

function MusicListenCtrl:refreshTabList()
	self.refreshingTabs = true

	self.view.listTabUList:SetList(TAB_DATA)
	self.view.listTabUList:SelectItem(self.currentTab, false)

	self.refreshingTabs = false
end

function MusicListenCtrl:renderTabItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

	ClientTextUtils.setText(textNameUBaseText, ClientTextUtils.getGameString(data.name))
	button:TryChangePage("button", data.tIndex == self.currentTab and 5 or 0)

	function button.luaClick()
		self:selectTab(data.tIndex)
	end
end

function MusicListenCtrl:onTabSelected(uList)
	if self.refreshingTabs then
		return
	end

	local selectedItem = uList.selectedItem

	if selectedItem and selectedItem.tIndex ~= nil then
		self:selectTab(selectedItem.tIndex)

		return
	end

	self:selectTab(uList.selectedIndex or TAB_ALL)
end

function MusicListenCtrl:selectTab(tabIndex)
	self.currentTab = math.max(TAB_ALL, math.min(TAB_SELF, tonumber(tabIndex) or TAB_ALL))

	self:refreshTabList()
	self:refreshPlaylist()
end

function MusicListenCtrl:sliderToPercent(value)
	local minValue = tonumber(self.view.sliderUSlider.minValue) or 0
	local maxValue = tonumber(self.view.sliderUSlider.maxValue) or 1

	if maxValue <= minValue then
		return 0
	end

	local normalized = (tonumber(value) - minValue) / (maxValue - minValue)

	return math.floor(math.max(0, math.min(1, normalized)) * 100 + 0.5)
end

function MusicListenCtrl:percentToSlider(percent)
	local minValue = tonumber(self.view.sliderUSlider.minValue) or 0
	local maxValue = tonumber(self.view.sliderUSlider.maxValue) or 1

	return minValue + (maxValue - minValue) * math.max(0, math.min(100, percent)) / 100
end

function MusicListenCtrl:onVolumeChanged(value)
	local musician = self:getLocalMusician()
	local volume = self:sliderToPercent(value)

	if isSelfOnlyMusicList(self.musicList, musician) then
		musician:setMusicianPerformanceVolume(volume)
	else
		musician:setMusicianListenVolume(volume)
	end

	self:refreshSettings()
end

function MusicListenCtrl:onAccompanimentClicked()
	local musician = self:getLocalMusician()

	musician:setAccompanimentEnabled(not musician:isAccompanimentEnabled())
	self:refreshSettings()
end

function MusicListenCtrl:onMuteAllClicked()
	local musician = self:getLocalMusician()

	musician:setMusicianListenMuteAll(not musician:isMusicianListenMuteAll())
	self:refreshPlaylist(true)
end

function MusicListenCtrl:setButtonState(button, enabled)
	button.isSelected = enabled

	button:TryChangePage("button", enabled and 5 or 0)
end

function MusicListenCtrl:isInCurrentTab(entity)
	if self.currentTab == TAB_SELF then
		return entity == pg.me
	end

	if self.currentTab == TAB_FRIEND then
		return pg.game.chat:checkFriendList(tostring(entity.uid))
	end

	return true
end

function MusicListenCtrl:getMusicName(info)
	if info.musicType == MusicianConst.MUSIC_TYPE.SYSTEM then
		local config = MusicianMusicData[tonumber(info.musicId)]

		if config then
			return ClientTextUtils.getLocalizationText(config.name or tostring(info.musicId))
		end
	end

	if info.musicId ~= "" then
		return tostring(info.musicId)
	end

	if info.musicPath ~= "" then
		return tostring(info.musicPath)
	end

	return ""
end

function MusicListenCtrl:buildMusicList()
	local result = self.musicList
	local nextList = self.musicListBuildBuffer
	local previousCount = #result
	local resultCount = 0
	local hasChanged = false

	self.musicListBuildVersion = self.musicListBuildVersion + 1

	local buildVersion = self.musicListBuildVersion

	for index = #nextList, 1, -1 do
		nextList[index] = nil
	end

	local musician = self:getLocalMusician()
	local localUid = tostring(musician.uid)
	local muteAll = musician:isMusicianListenMuteAll()

	for _, uid in ipairs(musician:getMusicianActivityUidList()) do
		local entity

		if tostring(uid) == localUid then
			entity = musician
		else
			entity = EntityManager.getPlayerByUid(uid)
		end

		local info = entity and entity.musicianPerformanceInfo
		local isEligible = info and info.instrumentId > 0 and info.performanceState ~= MusicianConst.PLAY_STATE.IDLE and info.musicType ~= MusicianConst.MUSIC_TYPE.NONE

		if entity and isEligible and self:isInCurrentTab(entity) then
			resultCount = resultCount + 1

			local item = self.musicListItemByUid[uid]

			if not item then
				item = {}
				self.musicListItemByUid[uid] = item
			end

			local musicName = self:getMusicName(info)
			local playerName = entity.playerName or uid
			local muted = muteAll or musician:isMusicianUidMuted(uid)
			local itemChanged = item.musicName ~= musicName or item.playerName ~= playerName or item.muted ~= muted

			if itemChanged then
				hasChanged = true
			end

			item.uid = uid
			item.musicName = musicName
			item.playerName = playerName
			item.muted = muted
			item.musicListBuildVersion = buildVersion
			nextList[resultCount] = item
		end
	end

	for uid, item in pairs(self.musicListItemByUid) do
		if item.musicListBuildVersion ~= buildVersion then
			self.musicListItemByUid[uid] = nil
		end
	end

	if previousCount ~= resultCount then
		hasChanged = true
	end

	table.sort(nextList, sortMusicListItem)

	if not hasChanged then
		for index = 1, resultCount do
			if result[index] ~= nextList[index] then
				hasChanged = true

				break
			end
		end
	end

	if not hasChanged then
		return result, false
	end

	for index = 1, resultCount do
		result[index] = nextList[index]
	end

	for index = resultCount + 1, previousCount do
		result[index] = nil
	end

	return result, hasChanged
end

function MusicListenCtrl:loadMmlResource(musicPath, callback)
	if callback then
		callback(false, nil, 0)
	end

	return false
end

function MusicListenCtrl:refreshPlaylist(forceRefresh)
	local musicList, hasChanged = self:buildMusicList()

	self.musicList = musicList

	self:refreshSettings()

	if forceRefresh ~= true and not hasChanged then
		return
	end

	self.view.playlistUList:SetList(self.musicList)
end

function MusicListenCtrl:renderPlaylistItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local textMusicUSDFText = objectReference:GetRefValue("textMusicUSDFText")
	local textPlayerUSDFText = objectReference:GetRefValue("textPlayerUSDFText")
	local btnSwitchUButton = objectReference:GetRefValue("btnSwitchUButton")

	ClientTextUtils.setText(textMusicUSDFText, data.musicName)
	ClientTextUtils.setText(textPlayerUSDFText, data.playerName)
	self:setButtonState(btnSwitchUButton, not data.muted)

	function btnSwitchUButton.luaClick()
		local musician = self:getLocalMusician()

		if musician:isMusicianListenMuteAll() then
			local selectedUid = tostring(data.uid)
			local mutedUidSet = {}

			for _, uid in ipairs(musician:getMusicianMutedUidList()) do
				if tostring(uid) ~= selectedUid then
					mutedUidSet[tostring(uid)] = true
				end
			end

			for _, uid in ipairs(musician:getMusicianActivityUidList()) do
				if tostring(uid) ~= selectedUid then
					mutedUidSet[tostring(uid)] = true
				end
			end

			local mutedUidList = {}

			for uid in pairs(mutedUidSet) do
				mutedUidList[#mutedUidList + 1] = uid
			end

			musician:setMusicianMutedUidList(mutedUidList)
			self:setButtonState(btnSwitchUButton, true)
			musician:setMusicianListenMuteAll(false)
		else
			musician:setMusicianUidMuted(data.uid, not data.muted)
		end

		self:refreshPlaylist(true)
	end
end

function MusicListenCtrl:onDestroy()
	if self.view then
		self.view.btnCloseUButton.luaClick = nil
		self.view.listTabUList.luaRenderItem = nil
		self.view.listTabUList.luaSelectedChanged = nil
		self.view.playlistUList.luaRenderItem = nil
		self.view.sliderUSlider.luaValueChanged = nil
		self.view.btnAccompanimentUButton.luaClick = nil
		self.view.btnMuteAllUButton.luaClick = nil
	end

	self.musicList = nil
	self.musicListBuildBuffer = nil
	self.musicListItemByUid = nil
	self.musicListBuildVersion = nil

	UICtrl.onDestroy(self)
end

return MusicListenCtrl
