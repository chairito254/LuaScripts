-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\CommercialPopItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local ActivityPopConst = require("Const.ActivityPopConst")
local CdnCacheConst = require("Const.CdnCacheConst")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local LotteryUtils = require("Utils.LotteryUtils")
local Time = require("Core.Common.Time")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemSourceData = require("Data.item_source_data")
local UIConst = require("Const.UIConst")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("CommercialPopItem")
local GLASS_SUIT_QUALITY = 6
local CommercialPopItem = Class.LightClass("CommercialPopItem", BaseQueueItem)

function CommercialPopItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function CommercialPopItem:onUpdate()
	local running = self:firstRunItem()

	if running then
		if running.removing or self:recycleIfIneligible(running, true) then
			return
		end

		if running.loadDeadline and Time.realSecondCache >= running.loadDeadline then
			self:failPopup(running, "容器加载超时")
		else
			if NotNil(running.bannerImage) then
				self:refreshBanner(running)
			end

			self:refreshCountdown(running)
		end

		return
	end

	if self:isQueueEmpty() then
		return
	end

	local data = self:dequeue()

	data.ownerUid = pg.me and pg.me.uid

	self:addRunItem(data)

	if self:recycleIfIneligible(data) then
		return
	end

	data.loadDeadline = Time.realSecondCache + ActivityPopConst.CommercialLoadTimeout

	if IsNil(self.uContainer) or type(data.containerFrame) ~= "string" or string.isNilOrEmpty(data.containerFrame) then
		self:failPopup(data, "缺少外层容器或 containerFrame 配置")

		return
	end

	self:loadContainer(self.uContainer, data, function(content)
		self:loadSelectedContainer(content, data)
	end)
end

function CommercialPopItem:refreshBanner(data)
	local image = data.bannerImage
	local config = data.popConfig
	local player = pg.me

	if not data.ownerUid and player then
		data.ownerUid = player.uid
	end

	local url, field

	if player and player.uid == data.ownerUid then
		url, field = ActivityPopUtils.getCommercialBanner(config)
	end

	if data.bannerUrl == url then
		return
	end

	data.bannerUrl = url
	data.bannerRequestId = (data.bannerRequestId or 0) + 1

	local requestId = data.bannerRequestId

	image:SetActive(false)

	image.url = ""
	image.sprite = nil

	self:releaseBannerSprite(data.bannerSprite)

	data.bannerSprite = nil

	if not url then
		return
	end

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("@ActivityPop BannerTrace request key=%s body=%s templateId=%s avatarPresetKey=%s field=%s url=%s", tostring(config.cdnKey), tostring(player.body), tostring(player.templateId), tostring(player.avatarPresetKey), field, url)
	end

	local function onLoaded(sprite)
		if not self:isPopupValid(data) or IsNil(image) or data.bannerRequestId ~= requestId or not pg.me or pg.me.uid ~= data.ownerUid then
			self:releaseBannerSprite(sprite)

			return
		end

		if ActivityPopUtils.getCommercialBanner(config) ~= url then
			self:releaseBannerSprite(sprite)
			self:refreshBanner(data)

			return
		end

		if IsNil(sprite) or IsNil(sprite.texture) then
			logger:warn("@ActivityPop CDN 图片加载失败，保留拍脸提示 url=%s", url)

			return
		end

		data.bannerSprite = sprite
		image.sprite = sprite

		image:SetActive(true)

		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("@ActivityPop BannerTrace applied key=%s body=%s field=%s url=%s", tostring(config.cdnKey), tostring(pg.me.body), field, url)
		end
	end

	local ok, err

	if UIUtils.SetTextureByUrlWithDiskCache ~= nil then
		ok, err = pcall(UIUtils.SetTextureByUrlWithDiskCache, url, CdnCacheConst.GROUP.UI, onLoaded, CdnCacheConst.UI_ROOT)
	else
		ok, err = pcall(UIUtils.SetTextureByUrl, url, onLoaded)
	end

	if not ok then
		logger:warn("@ActivityPop CDN 图片加载异常 url=%s reason=%s", url, tostring(err))
	end
end

function CommercialPopItem:releaseBannerSprite(sprite)
	if NotNil(sprite) and NotNil(sprite.texture) and pg.global and pg.global.uiMgr then
		pg.global.uiMgr:ReleaseTexture2D(sprite.texture)
	end
end

function CommercialPopItem:isPopupValid(data)
	return not self.__recycleDestroying and not data.removing and self:hasRecycleData(data)
end

function CommercialPopItem:recycleIfIneligible(data, throttleItemCheck)
	local config = data.popConfig

	if ActivityPopUtils.isInCdnPopTime(config) then
		if not config or not config.checkItems then
			return false
		end

		if throttleItemCheck and data.nextItemCheck and Time.realSecondCache < data.nextItemCheck then
			return false
		end

		data.nextItemCheck = Time.realSecondCache + 1

		if not ActivityPopUtils.hasAllCommercialCheckItems(config.checkItems) then
			return false
		end
	end

	data.dismissedByConfig = true

	self:recycleToast(data, true)

	return true
end

function CommercialPopItem:loadContainer(container, data, onReady)
	if not self:isPopupValid(data) then
		return
	end

	if IsNil(container) then
		self:failPopup(data, "容器不存在")

		return
	end

	local request = {
		container = container
	}

	data.pendingContainerLoad = request

	local ok, err = pcall(function()
		if container.forceSyncLoad then
			if NotNil(container.content) then
				container:DestroyContent()
			end

			container.forceSyncLoad = false
		end

		container:LoadDefaultUrlManually(function(content)
			if data.pendingContainerLoad ~= request or not self:isPopupValid(data) then
				return
			end

			data.pendingContainerLoad = nil

			if IsNil(container) or IsNil(content) or container.content ~= content then
				self:failPopup(data, "容器未能加载内容")

				return
			end

			local ready, reason = pcall(onReady, content)

			if not ready then
				self:failPopup(data, reason)
			end
		end)
	end)

	if not ok and data.pendingContainerLoad == request then
		self:failPopup(data, err)
	end
end

function CommercialPopItem:isTransformUnderRoot(transform, root)
	if IsNil(root) then
		return false
	end

	while NotNil(transform) do
		if transform == root then
			return true
		end

		transform = transform.parent
	end

	return false
end

function CommercialPopItem:loadSelectedContainer(content, data)
	local objectReference = content:GetComponent("ObjectReference")
	local container = NotNil(objectReference) and objectReference:GetRefValue(data.containerFrame) or nil

	if IsNil(container) or IsNil(container:GetComponent("UContainer")) then
		self:failPopup(data, "containerFrame 引用不是有效容器：" .. data.containerFrame)

		return
	end

	local containers = content:GetComponentsInChildren(typeof(CS.XGUI.UContainer), true)

	for index = 0, containers.Length - 1 do
		local candidate = containers[index]

		if candidate == container or self:isTransformUnderRoot(container.transform, candidate.transform) then
			candidate:SetActive(true)
		elseif not self:isTransformUnderRoot(candidate.transform, container.transform) then
			candidate:SetActive(false)
		end
	end

	data.contentContainer = container

	self:loadContainer(container, data, function(item)
		self:renderItem(item, data)
	end)
end

function CommercialPopItem:renderItem(item, data)
	if not ActivityPopUtils.canShowMonthCardOrCommercialPopInCurrentScene() then
		self:recycleToast(data, true)

		return
	end

	if self:recycleIfIneligible(data) then
		return
	end

	local objectReference = item:GetComponent("ObjectReference")
	local closeButton = NotNil(objectReference) and objectReference:GetRefValue("btnClose") or nil
	local closeButton2 = NotNil(objectReference) and objectReference:GetRefValue("btnClose2") or nil
	local config = data.popConfig or {}

	if NotNil(objectReference) then
		self:refreshGlassLabel(objectReference:GetRefValue("labelGlassUWidget"), config)
		ClientTextUtils.setText(objectReference:GetRefValue("txtBtnGo"), ClientTextUtils.getGameString("POP_BTN_GO"))

		if config.title ~= nil then
			ClientTextUtils.setText(objectReference:GetRefValue("txtTitle"), config.title)
		end

		if config.content ~= nil then
			ClientTextUtils.setText(objectReference:GetRefValue("txtTips"), config.content)
		end
	end

	local close = self:guardRunCallback(data, function()
		self:recycleToast(data, false)
	end)
	local closeClick = self:guardRunCallback(data, function()
		self:onCloseClicked(data)
	end)

	if NotNil(closeButton) then
		closeButton.luaClick = closeClick
	end

	if NotNil(closeButton2) then
		closeButton2.luaClick = closeClick
	end

	if IsNil(closeButton) and IsNil(closeButton2) and type(config.onReady) ~= "function" then
		self:failPopup(data, "内容没有关闭按钮，也没有业务初始化回调")

		return
	end

	if not self:renderBanner(objectReference, data) then
		return
	end

	local countDownRef = NotNil(objectReference) and objectReference:GetRefValue("timeUCountDown") or nil

	if NotNil(countDownRef) then
		if config.Type == 3 then
			countDownRef:SetActive(false)
		else
			data.countDown = countDownRef:GetComponent("UCountDown")

			self:refreshCountdown(data)
		end
	end

	local goButton = NotNil(objectReference) and objectReference:GetRefValue("btnGo") or nil

	if NotNil(goButton) then
		local canJump = ActivityPopUtils.isValidJumpId(config.buttonJump)

		goButton:SetActive(canJump)

		goButton.luaClick = canJump and self:guardRunCallback(data, function()
			self:onGoClicked(data)
		end) or nil
	end

	data.loadDeadline = nil
	data.popShown = true
	data.modalSet = true

	self.owner.owner.ctrl:componentSetIsModel("CommercialPop", true)

	if type(config.onReady) == "function" then
		config.onReady(item, data, close)
	end

	if data.popShownCb then
		local onShown = data.popShownCb

		data.popShownCb = nil

		onShown()
	end

	if not data.popShowReported then
		data.popShowReported = true

		ActivityPopUtils.reportCommercialPop(ActivityPopConst.CommercialLogEvent.Show, config)
	end
end

function CommercialPopItem:refreshGlassLabel(label, config)
	if IsNil(label) then
		return
	end

	if config.Type == 2 and LotteryUtils.getFeaturedSuitQuality(config.moduleId) == GLASS_SUIT_QUALITY then
		local refs = label:GetComponent("ObjectReference")
		local text = NotNil(refs) and refs:GetRefValue("textUSDFText") or nil

		if NotNil(text) then
			ClientTextUtils.setText(text, ClientTextUtils.getGameString("LOTTERY_REWARD_RARITY_6"))
			label:SetActive(true)

			return
		end
	end

	label:SetActive(false)
end

function CommercialPopItem:refreshCountdown(data)
	if not self:isPopupValid(data) or IsNil(data.countDown) then
		return
	end

	if data.countDownRefreshTime and Time.realSecondCache < data.countDownRefreshTime then
		return
	end

	data.countDownRefreshTime = Time.realSecondCache + 1

	local endTime = ActivityPopUtils.getCommercialEndTime(data.popConfig or {})

	if endTime and endTime > Time.getSecond() then
		data.countDown:SetActive(true)
		LuaUIUtils.setCountDownTime(data.countDown, endTime, UIConst.TimeType.Short)
	else
		data.countDown:Stop()
		data.countDown:SetActive(false)
	end
end

function CommercialPopItem:renderBanner(objectReference, data)
	local config = data.popConfig or {}

	if (not config.boyBanner or not config.girlBanner) and not config.avatarBanner then
		return true
	end

	local image = NotNil(objectReference) and objectReference:GetRefValue("imgBG") or nil

	if IsNil(image) then
		logger:warn("@ActivityPop 配置了背景图，但内容未导出 imgBG")

		return true
	end

	image:SetActive(false)

	data.bannerImage = image

	self:refreshBanner(data)

	return true
end

function CommercialPopItem:onCloseClicked(data)
	if not self:isPopupValid(data) or data.popAction or self:recycleIfIneligible(data) then
		return
	end

	data.popAction = "close"

	ActivityPopUtils.reportCommercialPop(ActivityPopConst.CommercialLogEvent.Close, data.popConfig)
	self:recycleToast(data, false)
end

function CommercialPopItem:onGoClicked(data)
	if not self:isPopupValid(data) or data.popAction or self:recycleIfIneligible(data) then
		return
	end

	local config = data.popConfig or {}

	if not ActivityPopUtils.isValidJumpId(config.buttonJump) then
		return
	end

	if not pg or not pg.me then
		logger:error("@ActivityPop 当前玩家不可用，无法执行拍脸跳转")

		return
	end

	data.popAction = "go"

	ActivityPopUtils.reportCommercialPop(ActivityPopConst.CommercialLogEvent.BuyClick, config)

	data.jumpContext = ActivityPopUtils.getCommercialJumpContext(config)
	data.jumpOnClose = config.buttonJump

	self:recycleToast(data, false)
end

function CommercialPopItem:executeJump(jump, context)
	local source = ItemSourceData[jump]

	if not source then
		logger:error("@ActivityPop 来源表未配置 buttonJump=%s", jump)

		return
	end

	LuaUIUtils.clueSeek(source, nil, nil, jump, context)
end

function CommercialPopItem:failPopup(data, reason)
	if not self:isPopupValid(data) then
		return
	end

	logger:error("@ActivityPop 商业化拍脸展示失败 containerFrame=%s reason=%s", tostring(data.containerFrame), tostring(reason))

	data.popShown = false

	self:recycleToast(data, true)
end

function CommercialPopItem:onClearRunningList(force)
	self:clearRecycleRunningList(force)
end

function CommercialPopItem:hide()
	self:clearAllData(true)
end

function CommercialPopItem:onSceneUnload()
	self:hide()
end

function CommercialPopItem:onRecycleStarted(data, target)
	data.bannerRequestId = (data.bannerRequestId or 0) + 1

	if NotNil(data.bannerImage) then
		data.bannerImage.sprite = nil
	end

	data.bannerImage = nil

	self:releaseBannerSprite(data.bannerSprite)

	data.bannerSprite = nil

	if NotNil(data.countDown) then
		data.countDown:Stop()
	end

	data.countDown = nil
	data.countDownRefreshTime = nil

	local request = data.pendingContainerLoad

	data.pendingContainerLoad = nil

	if request and NotNil(request.container) then
		local ok, err = pcall(request.container.DestroyContent, request.container)

		if not ok then
			logger:error("@ActivityPop 取消容器加载失败：%s", tostring(err))
		end
	end

	data.loadDeadline = nil
end

function CommercialPopItem:onRecycleFinished(data, reason)
	if NotNil(data.bannerImage) then
		data.bannerImage.sprite = nil
	end

	data.bannerImage = nil

	self:releaseBannerSprite(data.bannerSprite)

	data.bannerSprite = nil

	local shown = data.popShown == true and (data.dismissedByConfig or not self:isRecycleCancelled(reason))
	local finish = data.popFinishCb

	data.popFinishCb = nil
	data.popShownCb = nil
	data.contentContainer = nil

	if data.modalSet then
		data.modalSet = nil

		self.owner.owner.ctrl:componentSetIsModel("CommercialPop", false)
	end

	local jump = data.jumpOnClose
	local jumpContext = data.jumpContext

	data.jumpOnClose = nil
	data.jumpContext = nil

	if shown and jump and pg and pg.me then
		local ok, err = pcall(self.executeJump, self, jump, jumpContext)

		if not ok then
			logger:error("@ActivityPop 商业化拍脸跳转异常：%s", tostring(err))
		end
	end

	local config = data.popConfig or {}

	if type(config.onClosed) == "function" then
		local ok, err = pcall(config.onClosed, shown)

		if not ok then
			logger:error("@ActivityPop 商业化拍脸关闭回调异常：%s", tostring(err))
		end
	end

	if finish then
		finish(shown)
	end
end

return CommercialPopItem
