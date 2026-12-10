-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\InfoPlayerMain\\InfoPlayerMainCtrl.lua

local ClientUtils = require("Utils.ClientUtils")
local EntityManager = require("Core.Common.EntityManager")
local UICtrl = require("Guis.UICtrl")
local Class = require("Core.Framework.Class")
local InfoPlayerMainCtrl = Class.LightClass("InfoPlayerMainCtrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local Utils = require("Common.Utils.Utils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientConst = require("Const.ClientConst")
local FriendshipLevelData = require("Data.friendship_level_data")
local AvatarPresetData = require("Data.avatar_preset_data")
local Const = require("Common.Const.Const")
local EditComponent = require("Guis.Panels.InfoPlayerMain.Component.EditComponent")
local MessageName = require("Const.MessageName")
local AddressDataConst = require("Const.AddressDataConst")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local PlayerCollectData = require("Data.player_collect_data")
local UIConst = require("Const.UIConst")
local PlayerBadgeData = require("Data.player_badge_data")
local PhotographyStudioUtils = require("Utils.PhotographyStudioUtils")
local PhotographyStudioSettingService = require("Guis.Panels.PhotographyStudioSetting.PhotographyStudioSettingService")
local ShowTitleUtils = require("Utils.ShowTitleUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local InfoPlayerShowTitlesUIComponent = require("Guis.Panels.InfoPlayerMain.Component.InfoPlayerShowTitlesUIComponent")

InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID = "__profile_default_photography_studio__"
InfoPlayerMainCtrl.messages = {
	[MessageName.PLAYER_NAME_CHANGE] = {
		"refreshPlayerName",
		true
	},
	[MessageName.PLAYER_ICON_CHANGE] = {
		"refreshPlayerIconSelected",
		true
	},
	[MessageName.PLAYER_FRAME_CHANGE] = {
		"refreshPlayerIconSelected",
		true
	},
	[MessageName.PLAYER_TITLE_CHANGE] = {
		"refreshPlayerTitle",
		true
	},
	[MessageName.PLAYER_SHOW_SIGNATURE_CHANGE] = {
		"refreshShowSignature",
		true
	},
	[MessageName.PLAYER_CARD_BACKGROUND_CHANGE] = {
		"refreshPlayerCardBackground",
		true
	},
	[MessageName.PLAYER_BADGE_SHOW_MAP_CHANGED] = {
		"onBadgeShowMapChanged",
		true
	},
	[MessageName.ON_PROFILE_PHOTOGRAPHY_STUDIO_CHANGED] = {
		"onProfilePhotographyStudioUidChanged",
		true
	},
	[MessageName.ON_PHOTOGRAPHY_STUDIO_CHANGED] = {
		"onProfilePhotographyStudioMembersChanged",
		true
	},
	[MessageName.ON_PHOTOGRAPHY_STUDIO_CONTENT_CHANGED] = {
		"onProfilePhotographyStudioContentChanged",
		true
	}
}

function InfoPlayerMainCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.view.widget.visibility = CS.XGUI.EVisibility.Visible
	self.isDestroyed = false
	self.isClosing = false
	self.isHideMainUI = false
	self.shareCaptureRequest = nil
	self.info = info
	self.defaultEditTabIndex = info.defaultEditTabIndex or nil
	self.defaultTitleType = info.defaultTitleType
	self.friendTitleInfo = info.friendTitleInfo
	self.friendTitleQueryToken = nil
	self.resolvedFriendTitleName = nil
	self.profileShowTitlesUI = InfoPlayerShowTitlesUIComponent.new(self)

	if info.playerId == pg.me.uid then
		self.info.openType = ClientConst.PlayerInfoOpenType.Edit
	end

	if self.info.openType == ClientConst.PlayerInfoOpenType.Edit then
		local presetData = pg.game.avatar:getAvatarPresetData(pg.me.avatarPresetKey) or {}
		local templateId = presetData.templateId or 0

		self:setSelfPlayerInfo(info.playerId, pg.me.headIcon, pg.me.headFrame, pg.me.playerName, pg.me.userName, pg.me.homelandKey, true, pg.me.starTitle, pg.me.level, templateId, pg.me:isInTeam() and pg.me:getCurTeamInfo().teamId or "", pg.me.showSignature, pg.me.teamMembers or 1, pg.me.teamDungeonSceneId, pg.me.isWholeTitle, pg.me.showTitles, pg.me.showTitleExtra, pg.me.cardBackground, pg.me.avatarPresetKey, pg.me.avatarConfig, pg.me.curShow, pg.me.fashionScore, pg.me.badgeShowMap)

		local caughtNum = pg.me.petHandbookMap:getFormCountByIdAndStateMask(0, Const.PET_HBMSK_CATCHED) - 1

		self.playerInfo.caughtNum = math.max(caughtNum, 0)
		self.playerInfo.shinyCaughtNum = pg.me.petHandbookMap:getFormCountByIdAndStateMask(0, Const.PET_HBMSK_SHINY_CATCHED)
		self.playerInfo.rainbowCaughtNum = pg.me.petHandbookMap:getFormCountByIdAndStateMask(0, Const.PET_HBMSK_RAINBOW_CATCHED)
		self.playerInfo.silverCrownPetNum = pg.me.silverCrownPetNum
		self.playerInfo.goldCrownPetNum = pg.me.goldCrownPetNum
		self.playerInfo.profilePhotographyStudioUid = pg.me.profilePhotographyStudioUid
		self.playerInfo.jewelryLastInfos = pg.me.jewelryLastInfos

		self.view.rootUComponent:TryChangePage("Type", 1)
	else
		self.playerInfo = self.info.playerInfo

		self.view.rootUComponent:TryChangePage("Type", 0)
		LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
			openprofilepageNum = 1
		})
		LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
			profilepageUid = self.playerInfo.uid
		})
		LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
			profilepagefriendstate = self.playerInfo.isFriend
		})
		LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
			profilepagefriendlevel = pg.game.chat:getFriendship(self.playerInfo.uid)
		})
	end

	self.playerInfo.badgeShowMap = self.playerInfo.badgeShowMap or {}

	self:setPlayerInfo()

	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	self:refreshProfileAvatarScene()

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_FRIEND_GROUP_SETUP) then
		pg.global.ui.friendGroupSetup:hide()
	end

	if self.defaultEditTabIndex and self.info.openType == ClientConst.PlayerInfoOpenType.Edit then
		self:onEditButtonClick(self.defaultEditTabIndex)
	end

	local _h = InfoPlayerMainCtrl._platformHooks

	if _h and _h.onCreate then
		_h.onCreate(self)
	end
end

function InfoPlayerMainCtrl:onShow()
	if self.editComponent then
		self.editComponent:onShow()

		self.defaultEditTabIndex = nil
	end

	self:refreshProfileAvatarScene()
	self.view.topTitleUWidget.gameObject:SetActiveEx(false)
end

function InfoPlayerMainCtrl:onHide()
	self:clearProfileShowTitles()
end

function InfoPlayerMainCtrl:getConfiguredProfilePhotographyStudioUid()
	local studioUid = self.playerInfo and self.playerInfo.profilePhotographyStudioUid

	studioUid = self:isSelfProfileEditMode() and pg.me and pg.me.profilePhotographyStudioUid or studioUid

	if studioUid == nil or tostring(studioUid) == "" then
		return nil
	end

	return tostring(studioUid)
end

function InfoPlayerMainCtrl:getEffectiveProfilePhotographyStudioUid()
	local studioUid = self:getConfiguredProfilePhotographyStudioUid()

	if studioUid ~= nil then
		return studioUid
	end

	if self:isSelfProfileEditMode() then
		return PhotographyStudioUtils.getDefaultPhotographyStudioUid() or InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID
	end

	return InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID
end

function InfoPlayerMainCtrl:applyDefaultProfilePhotographyStudioPreview()
	if not self.avatarScene then
		return
	end

	self.previewStudioUid = InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID

	self:applyPhotographyStudioPreviewContent(InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID, {})
end

function InfoPlayerMainCtrl:restoreProfileAvatarScene()
	if self.isDestroyed or self.isClosing then
		return
	end

	pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.APPEARANCE)
	self:refreshProfileAvatarScene()
end

function InfoPlayerMainCtrl:isProfileEditing()
	local _, page = self.view.rootUComponent:TryGetCurrentPage("State")

	return page == 1
end

function InfoPlayerMainCtrl:shouldShowProfilePhotographyStudio()
	return not self:isProfileEditing() or self.editComponent and self.editComponent.selectedTabIndex == EditComponent.tabIndex.Circumstances
end

function InfoPlayerMainCtrl:shouldShowProfileShowTitles()
	return not self:isProfileEditing() or self.editComponent and self.editComponent.selectedTabIndex == EditComponent.tabIndex.Title
end

function InfoPlayerMainCtrl:clearProfileShowTitles()
	if self.profileShowTitlesUI then
		self.profileShowTitlesUI:hide()
	end
end

function InfoPlayerMainCtrl:refreshProfileShowTitles()
	local entity = self.entity

	if self.isHideMainUI or not self:shouldShowProfileShowTitles() or not self.avatarScene or self.avatarScene.expire or not entity or entity.destroyed or not entity.eModel then
		self:clearProfileShowTitles()

		return
	end

	local showTitles = self.playerInfo.showTitles
	local showTitleExtra = self.playerInfo.showTitleExtra
	local isWholeTitle = self.playerInfo.isWholeTitle
	local resolvedFriendTitleName = self.resolvedFriendTitleName
	local titleBarComponent = self.editComponent and self.editComponent.titleBarComponent

	if titleBarComponent and self:isProfileEditing() and self.editComponent.selectedTabIndex == EditComponent.tabIndex.Title then
		showTitles = titleBarComponent.previewShowTitles or showTitles
		showTitleExtra = titleBarComponent.previewShowTitleExtra or showTitleExtra

		if titleBarComponent.previewIsWholeTitle ~= nil then
			isWholeTitle = titleBarComponent.previewIsWholeTitle
		end

		resolvedFriendTitleName = nil
	end

	self.profileShowTitlesUI:show(entity, self.avatarScene.camera, showTitles, showTitleExtra, isWholeTitle, resolvedFriendTitleName)
end

function InfoPlayerMainCtrl:showProfileDefaultAvatarScene()
	if self.isDestroyed or self.isClosing then
		return
	end

	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	if not self.avatarScene or self.avatarScene.expire then
		return
	end

	self:clearProfileShowTitles()

	self.previewStudioUid = nil

	self.avatarScene:disableStudioFreeCamera()
	self.avatarScene:clearPhotographyStudioDisplayPreset()

	local bgRes, bgId = AvatarUtils.getCurSetBgRes(Const.APPEARANCE_BACKGROUND_TYPE.Player)

	self.avatarScene:setBackground(bgRes, bgId)
	PhotographyStudioUtils.clearReadonlyDIY(self.view, self.previewDIYObjs)

	self.previewDIYObjs = nil
	self.entity = nil
	self.entityManagedByAvatarScene = nil
	self.isProfileDefaultAvatarEntity = nil

	self.avatarScene:showAvatar(pg.game.avatar:getPresetKey(pg.me), function()
		if self.isDestroyed or self.isClosing or self:shouldShowProfilePhotographyStudio() then
			return
		end

		self.entity = self.avatarScene:getCurEntity()
		self.entityManagedByAvatarScene = true
		self.isProfileDefaultAvatarEntity = true

		self:refreshProfileShowTitles()
	end)
end

function InfoPlayerMainCtrl:showProfilePhotographyStudioScene()
	if self.isDestroyed or self.isClosing then
		return
	end

	self.avatarScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_SCENE)

	if not self.avatarScene or self.avatarScene.expire then
		return
	end

	if self:isSelfProfileEditMode() then
		self.playerInfo.profilePhotographyStudioUid = pg.me and pg.me.profilePhotographyStudioUid or self.playerInfo.profilePhotographyStudioUid
	end

	self:clearProfileShowTitles()

	if self.isProfileDefaultAvatarEntity or self.entity == nil then
		local appearanceEntity = self.avatarScene:getCurEntity()

		if appearanceEntity and appearanceEntity.eModel then
			appearanceEntity.eModel:SetActive(false)
		end
	end

	local studioUid = self:getEffectiveProfilePhotographyStudioUid()
	local circumstances = self.editComponent and self.editComponent.circumstancesComponent

	if circumstances and self:isProfileEditing() and self.editComponent.selectedTabIndex == EditComponent.tabIndex.Circumstances and pg.me:getStudioInfo(circumstances.selectedStudioUid) then
		studioUid = circumstances.selectedStudioUid
	end

	self.isProfileDefaultAvatarEntity = nil

	self:applyPhotographyStudioPreview(studioUid)
end

function InfoPlayerMainCtrl:refreshProfileAvatarScene()
	if self:shouldShowProfilePhotographyStudio() then
		self:showProfilePhotographyStudioScene()
	else
		self:showProfileDefaultAvatarScene()
	end
end

function InfoPlayerMainCtrl:prepareAppearanceScene()
	if self.isDestroyed or not self.avatarScene or self.avatarScene.expire then
		return
	end

	self:clearProfileShowTitles()

	local appearanceEntity = self.avatarScene:getCurEntity()

	self.previewStudioUid = nil

	self.avatarScene:disableStudioFreeCamera()
	self.avatarScene:clearPhotographyStudioDisplayPreset()

	if appearanceEntity and appearanceEntity.eModel then
		appearanceEntity.eModel:SetActive(false)
	end

	PhotographyStudioUtils.clearReadonlyDIY(self.view, self.previewDIYObjs)

	self.previewDIYObjs = nil

	if self.entityManagedByAvatarScene then
		self.entity = nil
		self.entityManagedByAvatarScene = nil
	elseif self.entity and self.entity.eModel then
		self.entity.eModel:SetActive(false)
	end
end

function InfoPlayerMainCtrl:isSelfProfileEditMode()
	return self.info.openType == ClientConst.PlayerInfoOpenType.Edit and tostring(self.playerInfo.uid) == tostring(pg.me.uid)
end

function InfoPlayerMainCtrl:selectPhotographyStudioBackground(studioUid)
	studioUid = studioUid and tostring(studioUid) or ""

	if not self:isSelfProfileEditMode() or studioUid ~= "" and not pg.me:getStudioInfo(studioUid) then
		return false
	end

	pg.me:reqChangeProfilePhotographyStudioUid(studioUid)

	return true
end

function InfoPlayerMainCtrl:buildProfilePhotographyStudioContent(content)
	local previewContent = Utils.deepCopyTable(content or {})

	previewContent.players = previewContent.players or {}

	local playerUid = tostring(self.playerInfo.uid)
	local mainData

	for uid, data in pairs(previewContent.players) do
		if tostring(uid) == playerUid then
			mainData = data

			break
		end
	end

	if type(mainData) ~= "table" then
		mainData = {}
		previewContent.players[playerUid] = mainData
	end

	local isSelf = self:isSelfProfileEditMode()
	local hasSavedOutfit = type(mainData.appearance) == "table" or type(mainData.curShow) == "table"
	local masterUid = self.profilePhotographyStudioInfo and self.profilePhotographyStudioInfo.masterUid or previewContent.masterUid
	local profileDisplay = previewContent.profileDisplay
	local useOwnerSettings = tostring(masterUid) == playerUid and type(profileDisplay) == "table"

	if (not isSelf or masterUid and tostring(masterUid) ~= playerUid) and next(mainData) then
		local model = mainData.model
		local hasLegacyModel = type(model) == "table" and (model.avatarPresetKey or model.templateId)

		if not mainData.avatarPresetKey and not mainData.templateId and not hasLegacyModel then
			mainData.avatarPresetKey = self.playerInfo.avatarPresetKey
			mainData.templateId = self.playerInfo.templateId
		end

		if type(mainData.curShow) == "table" and (type(mainData.appearance) ~= "table" or next(mainData.appearance) == nil) then
			local curShow = PhotographyStudioUtils.deserializeJsonSafeTable(mainData.curShow)

			mainData.appearance = PhotographyStudioUtils.serializeAppearanceFromCustomShow(curShow.customShow)
		end

		if not useOwnerSettings then
			return previewContent
		end
	end

	if not isSelf and useOwnerSettings then
		PhotographyStudioUtils.applyStudioOwnerDisplay(mainData, mainData, self.playerInfo, profileDisplay)

		return previewContent
	end

	local settings = isSelf and PhotographyStudioSettingService.getProfileDisplay() or nil

	if settings then
		settings.applyAppearance = hasSavedOutfit and settings.applyAppearance
	end

	local useStudioData = settings and (settings.applyAppearance or settings.applyMakeup or settings.applyFace)
	local outfit = PhotographyStudioUtils.buildStudioPreviewPlayerDataFromSegment(useStudioData and mainData or nil, self.playerInfo, settings)

	mainData.templateId = outfit.templateId
	mainData.avatarPresetKey = outfit.avatarPresetKey
	mainData.avatarConfig = outfit.avatarConfig
	mainData.curShow = outfit.curShow
	mainData.appearance = outfit.appearance
	mainData.jewelryLastInfos = outfit.jewelryLastInfos

	return previewContent
end

function InfoPlayerMainCtrl:applyPhotographyStudioPreview(studioUid)
	if self.isDestroyed or self.isClosing or not self:shouldShowProfilePhotographyStudio() then
		return
	end

	self.profilePhotographyStudioRequestSerial = (self.profilePhotographyStudioRequestSerial or 0) + 1

	local requestSerial = self.profilePhotographyStudioRequestSerial

	if studioUid == nil then
		studioUid = self:getEffectiveProfilePhotographyStudioUid()
	end

	if studioUid == nil or tostring(studioUid) == "" then
		self:applyDefaultProfilePhotographyStudioPreview()

		return
	end

	studioUid = tostring(studioUid)

	if studioUid == InfoPlayerMainCtrl.DEFAULT_PROFILE_PHOTOGRAPHY_STUDIO_UID then
		self:applyDefaultProfilePhotographyStudioPreview()

		return
	end

	if self:isSelfProfileEditMode() and not pg.me:getStudioInfo(studioUid) then
		studioUid = PhotographyStudioUtils.getDefaultPhotographyStudioUid()

		if not studioUid then
			self:applyDefaultProfilePhotographyStudioPreview()

			return
		end

		studioUid = tostring(studioUid)
	end

	local entity = self.entity
	local keepCurrentPreview = self.previewStudioUid == studioUid and self.profilePhotographyStudioInfo == pg.me:getStudioInfo(studioUid) and self.entityManagedByAvatarScene and entity and not entity.destroyed and tostring(entity.studioPlayerUid) == tostring(self.playerInfo.uid) and self.avatarScene and not self.avatarScene.expire and self.avatarScene:getCurEntity() == entity and tostring(self.avatarScene.currentPhotographyStudioUid) == studioUid

	self.previewStudioUid = studioUid

	if not keepCurrentPreview then
		local cached = pg.me:getCachedPhotographyStudioContent(studioUid)

		self:applyPhotographyStudioPreviewContent(studioUid, type(cached) == "table" and cached or {}, true)
	end

	pg.me:fetchStudioContent(studioUid, function(fetched, ok)
		if self.isDestroyed or self.isClosing or self.previewStudioUid ~= studioUid or self.profilePhotographyStudioRequestSerial ~= requestSerial then
			return
		end

		if ok then
			self:applyPhotographyStudioPreviewContent(studioUid, fetched or {})
		end
	end)
end

function InfoPlayerMainCtrl:applyPhotographyStudioPreviewContent(studioUid, content, cachedPreview)
	if self.isDestroyed or self.isClosing or self.previewStudioUid ~= studioUid or not self.avatarScene or not self:shouldShowProfilePhotographyStudio() then
		return
	end

	self.profilePhotographyStudioInfo = pg.me:getStudioInfo(studioUid)

	local isMember = self.profilePhotographyStudioInfo ~= nil

	if cachedPreview and not isMember then
		local common = type(content) == "table" and content.common

		content = {
			common = {
				backgroundId = type(common) == "table" and common.backgroundId or nil
			}
		}
	end

	content = self:buildProfilePhotographyStudioContent(content)

	local common, _, mainEntity = self.avatarScene:applyPhotographyStudioFullPreview(studioUid, content, {
		applyStudioOwnerDisplay = true,
		ignoreUnlock = true,
		useMainPlayerAsCurrent = true,
		mainPlayerUid = self.playerInfo.uid,
		showAllPlayers = not isMember
	})

	if mainEntity then
		if mainEntity.eModel and mainEntity.avatarManager then
			mainEntity.avatarManager:SetAvatarInstance(mainEntity.eModel)
		end

		if self.entity and not self.entityManagedByAvatarScene then
			ClientUtils.safeDestroy(self.entity)
		end

		self.entity = mainEntity
		self.entityManagedByAvatarScene = true
		self.isProfileDefaultAvatarEntity = nil
	end

	if NotNil(self.view.dIYPreviewRootRectTransform) then
		self.previewDIYObjs = PhotographyStudioUtils.renderReadonlyDIY(self.view, self.view.dIYPreviewRootRectTransform, common.diyInfo, self.previewDIYObjs, true)
	end

	self:refreshProfileShowTitles()
end

function InfoPlayerMainCtrl:onProfilePhotographyStudioMembersChanged()
	if self.previewStudioUid and self:shouldShowProfilePhotographyStudio() then
		local studioUid = self.previewStudioUid

		if self:isSelfProfileEditMode() and not pg.me:getStudioInfo(studioUid) then
			studioUid = self:getEffectiveProfilePhotographyStudioUid()
		end

		self:applyPhotographyStudioPreview(studioUid)
	end
end

function InfoPlayerMainCtrl:onProfilePhotographyStudioContentChanged(data)
	if type(data) ~= "table" or tostring(data.studioUid) ~= self.previewStudioUid or type(data.content) ~= "table" then
		return
	end

	self.profilePhotographyStudioRequestSerial = (self.profilePhotographyStudioRequestSerial or 0) + 1

	self:applyPhotographyStudioPreviewContent(self.previewStudioUid, data.content)
end

function InfoPlayerMainCtrl:onProfilePhotographyStudioUidChanged(studioUid)
	if not self:isSelfProfileEditMode() then
		return
	end

	self.playerInfo.profilePhotographyStudioUid = studioUid

	if self.editComponent and self.editComponent.circumstancesComponent then
		self.editComponent.circumstancesComponent:refreshPanel()
	end

	self:refreshProfileAvatarScene()
end

function InfoPlayerMainCtrl:addListener()
	function self.view.btnClose.luaClick()
		pg.game.speech:stopPlayAudioFile()

		local _, page = self.view.rootUComponent:TryGetCurrentPage("State")

		if page == 1 then
			self.view.rootUComponent:TryChangePage("State", 0)
			self:refreshProfileAvatarScene()

			if self.editComponent and self.editComponent.titleBarComponent then
				self.editComponent.titleBarComponent:clearTitlePreview(pg.me.isWholeTitle)
			end

			self:refreshPlayerTitle(true)
			self:sendCustomLogAfterEdit()
		else
			if pg.global.ui:checkUIOpen(UIConst.UI_ID_FRIEND_GROUP_SETUP) then
				pg.global.ui.friendGroupSetup:show()
			end

			self.isClosing = true

			if self.avatarScene and not self.avatarScene.expire and self.previewStudioUid then
				self.avatarScene:disableStudioFreeCamera()
			end

			self:close()

			if self.info.callBack then
				self.info.callBack()
			end
		end
	end

	self:bindHotKeyPerform("Common/Cancel", function()
		self.view.btnClose.luaClick()
	end, self.view.btnClose.gameObject)

	function self.view.panelInfoCopyButton.luaClick()
		local text = self.playerInfo.uid or ""

		UIUtils.ClipboardWriter(text)
		pg.global.ui.tips:showTextTip(pg.getGameString("GM_TIPS_COPY_SUCCESS"))
	end

	function self.view.btnAdd.luaClick()
		self:onAddButtonClick()
	end

	function self.view.btnEdit.luaClick()
		self:onEditButtonClick()
	end

	function self.view.btnChat.luaClick()
		self:onChatButtonClick()
	end

	function self.view.btnShare.luaClick()
		self:onShareButtonClick()
	end

	function self.view.btnConceal.luaClick()
		self:onBlockedButtonClick()
	end

	function self.view.panelInfoCollectList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
		local txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")
		local iconUImage = objectReference:GetRefValue("iconUImage")

		ClientTextUtils.setText(txtNameUSDFText, pg.getLocalizationText(data.name))
		ClientTextUtils.setText(txtNumUSDFText, data.value)

		iconUImage.url = data.res
		button.enabledTooltip = true
		button.tooltipMode = 1
		button.tooltipTemplateUrl = AddressDataConst.UI_TOOLTIP_SKILL_INFO_WITH_TITLE

		function button.luaRenderTooltip(_, popup)
			local objectReference = popup:GetComponent("ObjectReference")
			local txtTitle = objectReference:GetRefValue("txtTitle")
			local txtDesc = objectReference:GetRefValue("txtDesc")

			ClientTextUtils.setText(txtTitle, pg.getLocalizationText(data.name))
			ClientTextUtils.setText(txtDesc, pg.getLocalizationText(data.desc))
		end
	end

	function self.view.panelInfoBadgeUList.luaRenderItem(button, index, data)
		if data.badgeId > 0 then
			button:TryChangePage("Badge", 0)
			self:renderBadgeItem(button, index, data)
		else
			button.luaClick = nil

			button:TryChangePage("Badge", 1)
		end
	end
end

function InfoPlayerMainCtrl:renderBadgeItem(button, index, data)
	if data.badgeId > 0 then
		button:TryChangePage("Badge", 0)

		local objectReference = button:GetComponent("ObjectReference")
		local imageBadgeIconUImage = objectReference:GetRefValue("imageBadgeIconUImage")
		local cfgData = PlayerBadgeData[data.badgeId]

		imageBadgeIconUImage.url = cfgData.icon

		function button.luaClick()
			pg.global.ui.badgeDetail:open({
				badgeId = data.badgeId,
				playerId = self.playerInfo.uid,
				playerName = self.playerInfo.playerName
			})
		end
	else
		button:TryChangePage("Badge", 1)
	end
end

function InfoPlayerMainCtrl:sendCustomLogAfterEdit()
	local profilepagetitletype

	if self.playerInfo.isWholeTitle then
		profilepagetitletype = 4
	else
		local hasPrefix = self.playerInfo.showTitles[Const.SHOW_TITLE_TYPE.Prefix] or ShowTitleUtils.hasFriendPrefix(self.playerInfo.showTitleExtra)

		profilepagetitletype = hasPrefix and self.playerInfo.showTitles[Const.SHOW_TITLE_TYPE.Suffix] and 3 or not hasPrefix and 2 or (self.playerInfo.showTitles[Const.SHOW_TITLE_TYPE.Suffix] == nil or self.playerInfo.showTitles[Const.SHOW_TITLE_TYPE.Suffix] == "") and 1 or 0
	end

	LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
		profilepagetitletype = profilepagetitletype or 0
	})
	LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
		profilepagesigntype = self.playerInfo.showSignature and self.playerInfo.showSignature ~= "" and 1 or 0
	})
end

function InfoPlayerMainCtrl:setPlayerInfo()
	self:setPlayerBaseInfo()
	self:setPlayerClassInfo()
	self:refreshBottomButtons()
	self:refreshPlayerTitle(true)
	self:queryFriendShowTitleName()
end

function InfoPlayerMainCtrl:setPlayerBaseInfo()
	self:refreshPlayHead()

	local playerName = LuaUIUtils.getPlayerDisplayName(self.playerInfo.uid, self.playerInfo.playerName, true)
	local _h = InfoPlayerMainCtrl._platformHooks

	playerName = _h and _h.setPlayerBaseInfoName and _h.setPlayerBaseInfoName(self, playerName) or playerName

	ClientTextUtils.setText(self.view.panelInfoPlayerNameText, playerName)
	ClientTextUtils.setText(self.view.panelInfoLevelText, self.playerInfo.level or "")

	self.view.panelInfoEmblemImage.url = LuaUIUtils.getStarIcon(self.playerInfo.starTitle)

	if pg.game.chat:checkFriendList(self.playerInfo.uid) then
		local friendshipLevel = pg.game.chat:getFriendship(self.playerInfo.uid)

		self.view.panelInfoLikabilityImage:SetActive(true)

		self.view.panelInfoLikabilityImage.url = FriendshipLevelData[friendshipLevel] and FriendshipLevelData[friendshipLevel].levelIcon or ""
	else
		self.view.panelInfoLikabilityImage:SetActive(false)
	end

	if self.playerInfo.templateId == 3 then
		self.view.rootUComponent:TryChangePage("Gender", 1)
	elseif self.playerInfo.templateId == 4 then
		self.view.rootUComponent:TryChangePage("Gender", 0)
	else
		self.view.rootUComponent:TryChangePage("Gender", 2)
	end

	self.view.widget:TryChangePage("UIDState", string.isNilOrEmpty(self.playerInfo.uid) and 0 or 1)
	ClientTextUtils.setText(self.view.panelInfoUidText, string.format("UID: %s", self.playerInfo.uid))

	local playerSignText = ClientTextUtils.removeRichText(self.playerInfo.showSignature)

	playerSignText = playerSignText == "" and pg.getGameString("NO_PLAYER_SIGNATURE") or playerSignText
	playerSignText = _h and _h.setPlayerBaseInfoSign and _h.setPlayerBaseInfoSign(self, playerSignText) or playerSignText

	ClientTextUtils.setText(self.view.panelInfoPlayerSignText, playerSignText)

	if _h and _h.setPlayerBaseInfoOnlineID then
		_h.setPlayerBaseInfoOnlineID(self)
	end

	self.view.panelInfoCollectList:SetList(self:getCollectionData())

	if _h and _h.setPlayerBaseInfo then
		_h.setPlayerBaseInfo(self)
	end

	self:refreshBadgeList()
end

function InfoPlayerMainCtrl:getCollectionData()
	local collectionData = {}

	for _, collectData in ipairs(PlayerCollectData) do
		collectionData[#collectionData + 1] = {
			name = collectData.name,
			desc = collectData.desc,
			value = self.playerInfo[collectData.variable] or 0,
			res = collectData.res,
			isRare = collectData.isRare or 0
		}
	end

	return collectionData
end

function InfoPlayerMainCtrl:onBadgeShowMapChanged()
	if self.info.openType == ClientConst.PlayerInfoOpenType.Edit then
		self.playerInfo.badgeShowMap = pg.me.badgeShowMap or {}

		self:refreshBadgeList()
	end
end

function InfoPlayerMainCtrl:refreshBadgeList()
	local badgeData = {}
	local badgeShowMap = self.playerInfo.badgeShowMap

	for i = 1, Const.BADGE_SHOW_COUNT do
		local badgeId = badgeShowMap[i] or badgeShowMap[tostring(i)] or 0

		badgeData[#badgeData + 1] = {
			badgeId = badgeId
		}
	end

	self.view.panelInfoBadgeUList:SetList(badgeData)
end

function InfoPlayerMainCtrl:setPlayerClassInfo()
	self.view.rootUComponent:TryChangePage("ClassInfo", 0)
	ClientTextUtils.setText(self.view.panelInfoClassNumText, self.playerInfo.uid)
	ClientTextUtils.setText(self.view.panelInfoClassInfoText, pg.getFormatText(pg.getGameString("PLAYER_SESSION_CLASS_INFO"), Utils.getClass(self.playerInfo.uid)))
end

function InfoPlayerMainCtrl:refreshShowSignature()
	self.playerInfo.showSignature = pg.me.showSignature

	local playerSignText = ClientTextUtils.removeRichText(self.playerInfo.showSignature)

	playerSignText = playerSignText == "" and pg.getGameString("NO_PLAYER_SIGNATURE") or playerSignText

	local _h = InfoPlayerMainCtrl._platformHooks

	playerSignText = _h and _h.setPlayerBaseInfoSign and _h.setPlayerBaseInfoSign(self, playerSignText) or playerSignText

	ClientTextUtils.setText(self.view.panelInfoPlayerSignText, playerSignText)

	if self.editComponent then
		self.editComponent:refreshPlayerCard()
		self.editComponent.baseBarComponent:refreshEditBasicBarPanel()
	end
end

function InfoPlayerMainCtrl:refreshPlayerCardBackground()
	self.playerInfo.cardBackground = pg.me.cardBackground

	if self.editComponent then
		self.editComponent.cardBgBarComponent:onCardBackgroundChange()
	end
end

function InfoPlayerMainCtrl:refreshPlayHead()
	local data = {
		isEquip = false,
		isLock = false,
		showAvatar = true,
		showAvatarFrame = true,
		avatarIconId = self.playerInfo.headIcon,
		avatarFrameIconId = self.playerInfo.headFrame
	}

	LuaUIUtils.renderPlayerAvatar(self.view.panelInfoHeadButton, data)
end

function InfoPlayerMainCtrl:refreshBottomButtons()
	local objectReference = self.view.btnEdit:GetComponent("ObjectReference")
	local txtNameUBaseText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUBaseText, pg.getGameString("EDIT"))

	local addObjRef = self.view.btnAdd:GetComponent("ObjectReference")
	local txtAddUBaseText = addObjRef:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtAddUBaseText, pg.getGameString("ADD_FRIEND"))

	if pg.game.chat:checkFriendList(self.playerInfo.uid) then
		self.view.btnAdd:SetActive(false)
	else
		self.view.btnChat:SetActive(false)
	end

	self.view.btnShare:SetActive(true)
	self.view.btnConceal:SetActive(true)
end

function InfoPlayerMainCtrl:onAddButtonClick()
	pg.game.chat:applyFriend(self.playerInfo.uid, pg.game.chat.AddFriendSource.PlayerCard)
	LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_PROFILE_PAGE, {
		profilepageclickaddFriend = 1
	})
end

function InfoPlayerMainCtrl:onChatButtonClick()
	pg.global.ui.chat:createNewChat(nil, self.playerInfo.uid)
end

function InfoPlayerMainCtrl:onShareButtonClick()
	if self.shareCaptureRequest then
		return
	end

	local request = {}

	self.shareCaptureRequest = request

	local function restoreCapture()
		if request.restored then
			return
		end

		request.restored = true

		pg.global.ui:restoreAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO)
	end

	request.restore = restoreCapture

	pg.global.ui:hideAllUIByCustomKey(UIConst.UI_HIDE_KEY.TAKE_PHOTO, {}, 5)

	local function onCaptureFinished(sprite)
		if self.shareCaptureRequest ~= request then
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		restoreCapture()

		self.shareCaptureRequest = nil

		if self.isDestroyed or not self:checkUIOpen() or not NotNil(sprite) then
			if NotNil(sprite) then
				pg.global.mobileCameraMgr:DestroySpriteTexture(sprite)
			end

			return
		end

		pg.global.ui:open(UIConst.UI_ID_INFO_PLAYER_SHARE_DETAIL, {
			sprite = sprite
		})
	end

	pg.global.mobileCameraMgr:CaptureScreenDelaySave(onCaptureFinished)
end

function InfoPlayerMainCtrl:onBlockedButtonClick()
	self.isHideMainUI = not self.isHideMainUI

	self.view.rootUComponent:TryChangePage("Conceal", self.isHideMainUI and 1 or 0)
	self:refreshProfileShowTitles()
end

function InfoPlayerMainCtrl:onEditButtonClick(defaultEditTabIndex)
	self.view.rootUComponent:TryChangePage("State", 1)

	if self.editComponent == nil then
		self.editComponent = EditComponent.new(self, self.view.panelEditWidget, {
			playerInfo = self.playerInfo,
			defaultTabIndex = defaultEditTabIndex,
			defaultTitleType = self.defaultTitleType,
			friendTitleInfo = self.friendTitleInfo
		})
	else
		local circumstances = self.editComponent.circumstancesComponent

		if circumstances then
			circumstances.selectedStudioUid = nil
		end

		self.editComponent:setTabList()
		self.editComponent:setDefaultTabIndex(defaultEditTabIndex, self.defaultTitleType)
	end
end

function InfoPlayerMainCtrl:refreshPlayerName(playerId)
	local playerInfo = self.playerInfo

	if playerInfo == nil or playerInfo.uid == nil or pg.me == nil then
		return
	end

	if Utils.isTable(playerId) then
		playerId = playerId.playerId or playerId.uid
	end

	local shownUid = playerInfo.uid
	local isSelfPage = tostring(shownUid) == tostring(pg.me.uid)
	local hasPlayerId = playerId ~= nil and playerId ~= ""

	if hasPlayerId then
		if tostring(playerId) ~= tostring(shownUid) then
			return
		end
	elseif not isSelfPage then
		return
	end

	local playerName

	if isSelfPage then
		playerName = pg.me.playerName
	else
		local player = EntityManager.getEntityByUid(shownUid)

		if player ~= nil and player.playerName ~= nil then
			playerName = player.playerName
		else
			local cachedPlayerInfo = pg.game.chat and pg.game.chat:getPlayerInfo(shownUid)

			if cachedPlayerInfo ~= nil then
				playerName = cachedPlayerInfo.playerName
			end
		end
	end

	if playerName == nil then
		return
	end

	playerInfo.playerName = playerName
	playerName = ClientTextUtils.removeRichText(playerName)

	local _h = InfoPlayerMainCtrl._platformHooks

	playerName = _h and _h.refreshPlayerName and _h.refreshPlayerName(self, playerName) or playerName

	ClientTextUtils.setText(self.view.panelInfoPlayerNameText, playerName)

	if self.editComponent then
		self.editComponent:refreshPlayerCard()
		self.editComponent.baseBarComponent:refreshEditBasicBarPanel()
	end
end

function InfoPlayerMainCtrl:refreshPlayerIconSelected()
	self.playerInfo.headIcon = pg.me.headIcon
	self.playerInfo.headFrame = pg.me.headFrame

	self:refreshPlayHead()

	if self.editComponent then
		self.editComponent:refreshPlayCardHead()
		self.editComponent.headBarComponent:onPlayerIconChange()
	end
end

function InfoPlayerMainCtrl:checkShowTitlesValid()
	return true
end

function InfoPlayerMainCtrl:refreshPlayerTitle(isOriginal)
	if not isOriginal and self:isSelfProfileEditMode() then
		self.playerInfo.isWholeTitle = pg.me.isWholeTitle
		self.playerInfo.showTitles = pg.me.showTitles
		self.playerInfo.showTitleExtra = pg.me.showTitleExtra
		self.resolvedFriendTitleName = nil
	end

	self:renderPlayerTitle()
end

function InfoPlayerMainCtrl:renderPlayerTitle()
	local showTitles = self.playerInfo.showTitles or {}
	local titleText = ShowTitleUtils.getShowTitleText(showTitles, self.playerInfo.showTitleExtra, self.playerInfo.isWholeTitle, self.resolvedFriendTitleName)

	ClientTextUtils.setText(self.view.panelDesignationText, titleText)

	if self.editComponent and self.editComponent.titleBarComponent then
		self.editComponent.titleBarComponent:onShowTitlesChange()
	end

	self:refreshProfileShowTitles()
end

function InfoPlayerMainCtrl:queryFriendShowTitleName()
	local showTitleExtra = self.playerInfo.showTitleExtra
	local friendUid = ShowTitleUtils.getFriendPrefixInfo(showTitleExtra)

	self.friendTitleQueryToken = nil
	self.resolvedFriendTitleName = nil

	if string.isNilOrEmpty(friendUid) then
		return
	end

	local token = {}
	local ownerView = self.view
	local playerUid = tostring(self.playerInfo.uid)

	self.friendTitleQueryToken = token

	pg.game.chat:queryFriendShowTitleName(friendUid, function(isSuccess, playerName)
		if not self:isFriendShowTitleQueryValid(token, ownerView, playerUid, friendUid) then
			return
		end

		if isSuccess then
			self.resolvedFriendTitleName = playerName

			self:renderPlayerTitle()
		end
	end)
end

function InfoPlayerMainCtrl:isFriendShowTitleQueryValid(token, ownerView, playerUid, friendUid)
	local currentExtra = self.playerInfo and self.playerInfo.showTitleExtra
	local currentFriendUid = ShowTitleUtils.getFriendPrefixInfo(currentExtra)

	return not self.isDestroyed and not self.isClosing and self.friendTitleQueryToken == token and self.view == ownerView and tostring(self.playerInfo and self.playerInfo.uid or "") == playerUid and currentFriendUid == friendUid
end

function InfoPlayerMainCtrl:setSelfPlayerInfo(uid, icon, headFrame, name, userName, homelandKey, online, starTitle, level, templateId, teamId, showSignature, teamMembers, teamDungeonSceneId, isWholeTitle, showTitles, showTitleExtra, cardBackground, avatarPresetKey, avatarConfig, curShow, fashionScore, badgeShowMap)
	self.playerInfo = {}
	self.playerInfo.uid = uid
	self.playerInfo.headIcon = icon > 0 and icon or 1
	self.playerInfo.headFrame = headFrame > 0 and headFrame or 1
	self.playerInfo.playerName = name
	self.playerInfo.userName = userName
	self.playerInfo.homelandKey = homelandKey
	self.playerInfo.starTitle = starTitle
	self.playerInfo.online = online
	self.playerInfo.isFriend = pg.game.chat:checkFriendList(uid)
	self.playerInfo.level = level
	self.playerInfo.templateId = templateId
	self.playerInfo.teamId = teamId
	self.playerInfo.showSignature = showSignature
	self.playerInfo.teamMembers = teamMembers
	self.playerInfo.teamDungeonSceneId = teamDungeonSceneId
	self.playerInfo.isWholeTitle = isWholeTitle
	self.playerInfo.showTitles = showTitles
	self.playerInfo.showTitleExtra = showTitleExtra
	self.playerInfo.cardBackground = cardBackground
	self.playerInfo.avatarPresetKey = avatarPresetKey
	self.playerInfo.avatarConfig = avatarConfig
	self.playerInfo.curShow = curShow
	self.playerInfo.fashionScore = fashionScore
	self.playerInfo.badgeShowMap = badgeShowMap
end

function InfoPlayerMainCtrl:onDestroy()
	self.isDestroyed = true

	if self.shareCaptureRequest then
		self.shareCaptureRequest.restore()

		self.shareCaptureRequest = nil
	end

	if self.profileShowTitlesUI then
		self.profileShowTitlesUI:destroy()

		self.profileShowTitlesUI = nil
	end

	self.friendTitleQueryToken = nil
	self.resolvedFriendTitleName = nil

	local _h = InfoPlayerMainCtrl._platformHooks

	if _h and _h.onDestroy then
		_h.onDestroy(self)
	end

	PhotographyStudioUtils.clearReadonlyDIY(self.view, self.previewDIYObjs)

	self.previewDIYObjs = nil

	if self.entity and not self.entityManagedByAvatarScene then
		ClientUtils.safeDestroy(self.entity)
	end

	self.entity = nil
	self.entityManagedByAvatarScene = nil
	self.avatarScene = nil
	self.editComponent = nil

	UICtrl.onDestroy(self)
end

function InfoPlayerMainCtrl:refreshConsoleBarState()
	if CS.XGUI.Navigation.NavManager.Instance then
		local showEdit = self.tabIndex == 1

		CS.XGUI.Navigation.ConsoleBar.SetStateForAll("UI_Pb_InfoPlayer_MainEdit", showEdit)
	end
end

return InfoPlayerMainCtrl
