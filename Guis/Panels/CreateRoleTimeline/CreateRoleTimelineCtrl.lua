-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CreateRoleTimeline\\CreateRoleTimelineCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local UISceneConst = require("GameApp.UIScene.UISceneConst")
local TimerManager = require("Core.Timer.TimerManager")
local lume = require("Core.Common.lume")
local Time = require("Core.Common.Time")
local GlobalData = require("Core.Client.GlobalData")
local ClientRepo = require("Core.Client.ClientRepo")
local Const = require("Common.Const.Const")
local LuaCSConst = require("Common.Const.LuaCSConst")
local ClientUtils = require("Utils.ClientUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AvatarUtils = require("Guis.Utils.AvatarUtils")
local MaintenanceHelper = require("Utils.Maintenance.MaintenanceHelper")
local AvatarPresetData = require("Data.avatar_preset_data")
local logger = require("Core.Log.LoggerManager").getLogger("CreateRoleTimeline")
local csSDKManager = CS.FunPlus.WorldX.SDK.SDKManager
local CreateRoleTimelineCtrl = Class.LightClass("CreateRoleTimelineCtrl", UICtrl)
local genderChoiceSeq = 0
local GENDER_BODY = {
	[1] = 21,
	[2] = 11
}

local function rollShowPinchButton(probability)
	probability = tonumber(probability) or 0

	if probability >= 10000 then
		return true
	end

	if probability <= 0 then
		return false
	end

	return probability >= math.random(1, 10000)
end

function CreateRoleTimelineCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.bodySelectionReported = false
	self.forcePresetKey = info and info.forcePresetKey
	self.isFeedTrial = info and info.isFeedTrial == true

	if info and info.showPinchButton ~= nil then
		self.showPinchButton = info.showPinchButton == true
	else
		local loginAgent = ClientRepo.loginAgent

		self.showPinchButton = rollShowPinchButton(loginAgent and loginAgent.loginProbability)
	end

	self.avatarCreateRoleScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_CREATE_ROLE_SCENE)

	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString("CHOOSE_YOUR_APPEARANCE"))
	ClientTextUtils.setText(self.view.leftDownTitleUSDFText, pg.getGameString("SCN_1"))

	if self.view.countDownUCountDown then
		self.view.countDownUCountDown:Play(120)
	end

	self:refreshPinchEntry(false)
end

function CreateRoleTimelineCtrl:addListener()
	function self.view.btn1UButton.luaClick()
		self:onGenderButtonClick(1)
	end

	function self.view.btn2UButton.luaClick()
		self:onGenderButtonClick(2)
	end

	function self.view.startPinchUButton.luaClick()
		self:onStartPinchClick()
	end

	function self.view.skipPinchUButton.luaClick()
		self:onSkipPinchClick()
	end
end

function CreateRoleTimelineCtrl:onHide()
	self.bodySelectionReported = false

	self:clearPreparedTimelineTransition()
	self.view.root:TryChangePage("State", 0)
	self:refreshPinchEntry(false)
end

function CreateRoleTimelineCtrl:onVisibleChange(visible)
	if visible and self.timelineScenePrepared then
		self.timelineScenePrepared = false

		if self.uiScene then
			self.uiScene:onCtrlVisibleChange(self.module, true)
		end

		return
	end

	UICtrl.onVisibleChangeUIScene(self, visible)
end

function CreateRoleTimelineCtrl:setForcePresetKey(forcePresetKey)
	self.forcePresetKey = forcePresetKey

	if not self.avatarCreateRoleScene then
		self.avatarCreateRoleScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_CREATE_ROLE_SCENE)
	end

	if self.avatarCreateRoleScene then
		self.avatarCreateRoleScene:playTimeline()
	end
end

function CreateRoleTimelineCtrl:preloadTimeline(forcePresetKey, isFeedTrial)
	if self:checkUIAssetReady() and not self:checkUIClosing() then
		return
	end

	if self._inloadUIScene and not self:checkUIAssetReady() then
		return
	end

	if self.view and self.view.widget.isClosing then
		self:closeImmediately()
	end

	self:hide()
	self:open({
		forcePresetKey = forcePresetKey,
		isFeedTrial = isFeedTrial == true,
		showPinchButton = self.showPinchButton
	}, function()
		local request = self.pendingTimelineRequest

		if request and not self:checkUIClosing() then
			self:showPreparedTimeline(request.forcePresetKey, request.isFeedTrial)
		end
	end, nil, nil, nil, true)
end

function CreateRoleTimelineCtrl:showPreparedTimeline(forcePresetKey, isFeedTrial)
	self.forcePresetKey = forcePresetKey
	self.isFeedTrial = isFeedTrial == true

	if not self:checkUIAssetReady() or self:checkUIClosing() then
		self:preloadTimeline(forcePresetKey, isFeedTrial)

		if not self:checkUIAssetReady() or self:checkUIClosing() then
			self.pendingTimelineRequest = {
				forcePresetKey = forcePresetKey,
				isFeedTrial = isFeedTrial
			}

			return
		end
	end

	self.pendingTimelineRequest = nil

	if self.preparingTimelineFirstFrame then
		return
	end

	if not self.avatarCreateRoleScene then
		self.avatarCreateRoleScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_CREATE_ROLE_SCENE)
	end

	local targetScene = self.avatarCreateRoleScene

	if not targetScene then
		self:show()

		return
	end

	local modelsLoaded = targetScene:arePreviewModelsLoaded()

	if modelsLoaded and not targetScene.enable then
		targetScene:onCtrlVisibleChange(self.module, true)
		pg.game.uiScene:switchToScene(self._uiSceneName, nil, nil, nil, self.module)
	end

	if not modelsLoaded or not targetScene.timelineAssetsPrepared or not targetScene:arePreviewModelsReady() then
		if not self.preparedTimelineWaitTimer then
			self.preparedTimelineWaitTimer = self:startTimer(function()
				self.preparedTimelineWaitTimer = nil

				if not self:checkUIClosing() and not targetScene.expire then
					self:showPreparedTimeline(self.forcePresetKey, self.isFeedTrial)
				end
			end, 0.05)
		end

		return
	end

	if self.preparedTimelineWaitTimer then
		self:killTimer(self.preparedTimelineWaitTimer)

		self.preparedTimelineWaitTimer = nil
	end

	self.preparingTimelineFirstFrame = true

	if not self.isFeedTrial and not pg.me then
		pg.global.sdkManager:reportLoadingStep("create_role_first_frame_prepare", "")
	end

	local activatePreparedTimeline = targetScene:prepareTimelineFirstFrame(function()
		if not self.isFeedTrial and not pg.me then
			pg.global.sdkManager:reportLoadingStep("create_role_first_frame_callback", "")
		end

		if self:checkUIClosing() then
			return
		end

		self.adapter:beginUISceneBlack()

		self.preparedTimelineBlackGuard = true

		self.adapter:blackFadeIn(0, false)

		self.preparedTimelineCutFrameId = TimerManager.addSpecificFrameCb(1, false, function()
			self.preparedTimelineCutFrameId = nil

			if self:checkUIClosing() then
				if self.preparedTimelineBlackGuard then
					self.preparedTimelineBlackGuard = false

					self.adapter:endUISceneBlack(0.1)
				end

				return
			end

			self.timelineScenePrepared = true

			self:show()
			targetScene:playPreparedTimeline()

			self.preparingTimelineFirstFrame = false
			self.preparedTimelineReleaseBlackFrameId = TimerManager.addSpecificFrameCb(2, false, function()
				self.preparedTimelineReleaseBlackFrameId = nil

				if self.preparedTimelineBlackGuard then
					self.preparedTimelineBlackGuard = false

					self.adapter:endUISceneBlack(0.1)
				end
			end)
		end)
	end)

	if not activatePreparedTimeline then
		self.preparingTimelineFirstFrame = false

		self:show()
		targetScene:playTimeline()

		return
	end

	activatePreparedTimeline()
end

function CreateRoleTimelineCtrl:isShowPinchButton()
	return self.showPinchButton == true
end

function CreateRoleTimelineCtrl:onGenderButtonClick(index)
	if not self:isShowPinchButton() then
		self:gotoAvatarMain(index)

		return
	end

	self.selectedGenderIndex = index

	self:applyGenderSelection()
	self:refreshPinchActionButtons()

	if not self.isFeedTrial and not self.bodySelectionReported then
		self.bodySelectionReported = true

		pg.global.sdkManager:reportPatchLoadingStep("gender_body_selected", "success", {
			show_pinch_button = true,
			gender_index = index
		})
	end
end

function CreateRoleTimelineCtrl:onStartPinchClick()
	if not self:canStartPinchAction() then
		return
	end

	self:gotoAvatarMain(self.selectedGenderIndex)
end

function CreateRoleTimelineCtrl:onSkipPinchClick()
	if not self:canStartPinchAction() or self._skippingPinch then
		return
	end

	self._skippingPinch = true

	self:refreshPinchActionButtons()
	self:enterGameWithDefaultPreset(self.selectedGenderIndex)
end

function CreateRoleTimelineCtrl:canStartPinchAction()
	return self:isShowPinchButton() and self.selectedGenderIndex ~= nil and not self._skippingPinch
end

function CreateRoleTimelineCtrl:applyGenderSelection()
	local selected = self.selectedGenderIndex
	local hasSelection = selected ~= nil

	self.view.btn1UButton:TryChangePage("Selected", selected == 1 and 1 or 0)
	self.view.btn2UButton:TryChangePage("Selected", selected == 2 and 1 or 0)
	self.view.root:TryChangePage("BtnSelect", hasSelection and 1 or 0)

	if hasSelection then
		self.view.startPinchUButton:TryChangePage("IconState", selected == 2 and 1 or 0)
	end
end

function CreateRoleTimelineCtrl:setPinchActionButtonState(button, enabled)
	if not button then
		return
	end

	button:TryChangePage("button", enabled and 0 or 4)

	button.visualInteractable = enabled
	button.interactable = enabled
end

function CreateRoleTimelineCtrl:refreshPinchActionButtons()
	local enabled = self:canStartPinchAction()

	self:setPinchActionButtonState(self.view.startPinchUButton, enabled)
	self:setPinchActionButtonState(self.view.skipPinchUButton, enabled)
end

function CreateRoleTimelineCtrl:refreshPinchEntry(showGenderPage)
	local view = self.view

	if not view or not view.startPinchUButton or not view.skipPinchUButton then
		return
	end

	local show = showGenderPage == true and self:isShowPinchButton()

	if not show then
		return
	end

	self:applyGenderSelection()
	self:refreshPinchActionButtons()
end

function CreateRoleTimelineCtrl:reportGenderChoice(index, resultType)
	if self.isFeedTrial then
		return
	end

	local sdk = pg.global.sdkManager

	sdk:reportLoadingStep("finish_gender_choose", "success", {
		gender_index = index,
		skip_pinch = resultType == 2 or nil
	})

	genderChoiceSeq = genderChoiceSeq + 1

	local fields = {
		gender_index = index,
		result_type = resultType,
		show_pinch_button = self:isShowPinchButton(),
		gender_choice_seq = genderChoiceSeq
	}

	sdk:reportPatchLoadingStep("gender_choose_result", "success", fields)

	return function(result, reason)
		if fields.reason then
			return
		end

		fields.reason = reason

		sdk:reportPatchLoadingStep("gender_choose_execute", result, fields)
	end
end

function CreateRoleTimelineCtrl:gotoAvatarMain(index)
	local reportExecuted = self:reportGenderChoice(index, self:isShowPinchButton() and 3 or 1)

	pg.global.ui:open(UIConst.UI_ID_AVATAR_MAIN, {
		forcePresetKey = self.forcePresetKey,
		fromCreateVideo = index,
		reportGenderChoiceExecuted = reportExecuted,
		isFeedTrial = self.isFeedTrial
	}, reportExecuted and function()
		reportExecuted("failed", "preset_view_not_opened")
	end, reportExecuted and function()
		reportExecuted("blocked", "preset_open_rejected")
	end)
end

function CreateRoleTimelineCtrl:getDefaultPresetKey(genderIndex)
	local body = GENDER_BODY[genderIndex]

	if not body then
		return nil
	end

	local list = {}

	for key, presetData in pairs(AvatarPresetData) do
		if presetData.body == body then
			list[#list + 1] = {
				presetKey = key,
				order = presetData.sort or 999
			}
		end
	end

	list = lume.sort(list, "order")

	return list[1] and list[1].presetKey
end

function CreateRoleTimelineCtrl:isNovicePackReady()
	if not pg.game.resourceDownload or not pg.game.resourceDownload:isXPartEnabled() then
		return true
	end

	local downloadArg = {
		KeyFrom = LuaCSConst.XPartConst.KeyRole2Novice,
		ToScene = LuaCSConst.XPartConst.SceneNovice
	}
	local downloadDetails = pg.game.resourceDownload:getPartDownloadDetailsByArg(downloadArg)

	for _, detail in ipairs(downloadDetails or {}) do
		if detail and detail.needDownload then
			return false
		end
	end

	return true
end

function CreateRoleTimelineCtrl:abortSkipPinch()
	self._skippingPinch = nil

	if self.view and not self:checkUIClosing() then
		self:refreshPinchActionButtons()
	end
end

function CreateRoleTimelineCtrl:applyDefaultPresetData(data)
	GlobalData.AvatarConfig = data.avatarConfig
	GlobalData.AvatarPresetKey = data.avatarPresetKey
	GlobalData.TemplateId = data.templateId
	pg.game.avatar.hairSelection = data.hairSelection or {}
	pg.game.avatar.hairCustomData = data.hairCustomData or {}

	pg.game.avatar:setFusionData()
	pg.game.avatar:recordHairSnapshotKey(nil)
end

function CreateRoleTimelineCtrl:reportSkipCreateRole(data)
	local presetData = AvatarPresetData[data.avatarPresetKey] or {}
	local startTime = pg.game.avatar.createRoleStartTime or Time.realSecondCache
	local createRoleSuccessParams = {
		use_fusion_face = 0,
		role_face_type = 1,
		role_gender = presetData.body or 0,
		create_time = math.max(0, Time.realSecondCache - startTime),
		role_preset = tostring(data.avatarPresetKey)
	}

	LuaUIUtils.sendCustomLog(Const.BILogName.CREATE_ROLE_SUCCESS, createRoleSuccessParams)
	pg.global.sdkManager:trackWeGame(Const.BILogName.CREATE_ROLE_SUCCESS, "success", require("json").encode(createRoleSuccessParams))

	pg.game.avatar.fusionUseCount = nil
	pg.game.avatar.createRoleStartTime = nil
end

function CreateRoleTimelineCtrl:enterGameWithDefaultPreset(genderIndex)
	local reportExecuted = self:reportGenderChoice(genderIndex, 2)
	local presetKey = self:getDefaultPresetKey(genderIndex)
	local data, err = presetKey and AvatarUtils.getCreatePlayerAppearanceData(presetKey)

	if not data then
		if reportExecuted then
			reportExecuted("failed", "default_appearance_unavailable")
		end

		logger:error("skip pinch preset data failed", presetKey, err)
		self:abortSkipPinch()

		return
	end

	if not self.isFeedTrial and not self:isNovicePackReady() then
		if reportExecuted then
			reportExecuted("blocked", "novice_pack_not_ready")
		end

		pg.global.showBubbleMessageRaw(pg.getGameString("RESOURCE_NOT_DOWNLOADED"))
		self:abortSkipPinch()

		return
	end

	if not self.isFeedTrial and not ClientUtils.isServerStartTimeReached() then
		if reportExecuted then
			reportExecuted("blocked", "server_not_open")
		end

		ClientUtils.tryWithLogErrorEx(MaintenanceHelper.requestMaintenanceStatus, UIConst.UI_ID_CREATE_ROLE_TIMELINE)
		self:abortSkipPinch()

		return
	end

	self:applyDefaultPresetData(data)

	local loading = pg.global.ui.avatarLoading
	local loadingInfo = {}

	self._skipLoadingInfo = loadingInfo

	loading:open(loadingInfo, function()
		if self._skipLoadingInfo ~= loadingInfo or loading._openInfo ~= loadingInfo or not loading.view or not loading:checkUIAssetReady() or loading:checkUIClosing() then
			if reportExecuted then
				reportExecuted("failed", "loading_view_unavailable")
			end

			if loading._openInfo == loadingInfo then
				pg.global.ui:closeImmediately(UIConst.UI_ID_AVATAR_LOADING)
			end

			self:abortSkipPinch()

			return
		end

		self._skipLoadingInfo = nil

		if self.isFeedTrial then
			local FeedLogin = require("GameApp.Feed.FeedLogin")

			if not FeedLogin.login(true) then
				pg.global.ui.avatarLoading:close()
				self:abortSkipPinch()
			end

			return
		end

		self:reportSkipCreateRole(data)

		local createRoleScene = pg.game.uiScene:getScene(UISceneConst.AVATAR_CREATE_ROLE_SCENE)

		if createRoleScene then
			createRoleScene:releaseForSnapshot()
		end

		pg.game.camera:resetUICameraBlendStack()
		pg.global.ui:closeAllUIPanel({
			[UIConst.UI_ID_TIPS] = true,
			[UIConst.UI_ID_AVATAR_LOADING] = true,
			[UIConst.UI_ID_TOPLOGO] = true
		})
		csSDKManager.PatchFlowSDKLog(20011, "LoginCreateRole", "", "")

		local arg = {
			KeyFrom = LuaCSConst.XPartConst.KeyRole2Novice,
			ToScene = LuaCSConst.XPartConst.SceneNovice
		}

		require("Core.Client.ClientRepo").loginAgent:loginImp(arg)

		if reportExecuted then
			reportExecuted("dispatched", "role_login_requested")
		end
	end)
end

function CreateRoleTimelineCtrl:clearPreparedTimelineTransition()
	self.pendingTimelineRequest = nil
	self.preparingTimelineFirstFrame = false
	self.timelineScenePrepared = false

	if self.preparedTimelineWaitTimer then
		self:killTimer(self.preparedTimelineWaitTimer)

		self.preparedTimelineWaitTimer = nil
	end

	if self.preparedTimelineCutFrameId then
		TimerManager.delFrameCb(self.preparedTimelineCutFrameId)

		self.preparedTimelineCutFrameId = nil
	end

	if self.preparedTimelineReleaseBlackFrameId then
		TimerManager.delFrameCb(self.preparedTimelineReleaseBlackFrameId)

		self.preparedTimelineReleaseBlackFrameId = nil
	end

	if self.preparedTimelineBlackGuard then
		self.preparedTimelineBlackGuard = false

		self.adapter:endUISceneBlack(0)
	end
end

function CreateRoleTimelineCtrl:onDestroy()
	self:clearPreparedTimelineTransition()

	self.avatarCreateRoleScene = nil

	UICtrl.onDestroy(self)
end

function CreateRoleTimelineCtrl:onTimelineFinished()
	local pageChanged = self.view.root:TryChangePage("State", 1)

	if not self.isFeedTrial and not pg.me then
		local sdk = pg.global.sdkManager
		local name = "create_role_gender_page"
		local result = pageChanged and "success" or "failed"
		local fields = {
			show_pinch_button = self:isShowPinchButton()
		}

		if rawget(CS.XPatch.XPatchSDKLogType, name) ~= nil then
			sdk:reportLoadingStep(name, result, fields)
		else
			sdk:reportPatchLoadingStep(name, result, fields)
		end
	end

	self._skippingPinch = nil

	self:refreshPinchEntry(true)

	local scene = self.avatarCreateRoleScene

	if scene and not scene.expire then
		for _, entity in pairs(scene:getAllEntities()) do
			local modelView = entity.eModel.modelModelView

			if NotNil(modelView) and NotNil(entity.eModel.modelRoot) then
				modelView:CloseBoneSpring(entity.eModel.modelRoot)
			end
		end
	end
end

return CreateRoleTimelineCtrl
