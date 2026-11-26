-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\CommercialPopItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local ActivityPopConst = require("Const.ActivityPopConst")
local CdnCacheConst = require("Const.CdnCacheConst")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local Time = require("Core.Common.Time")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ItemSourceData = require("Data.item_source_data")
local UIConst = require("Const.UIConst")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("CommercialPopItem")
local CommercialPopItem = Class.LightClass("CommercialPopItem", BaseQueueItem)

function CommercialPopItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function CommercialPopItem:onUpdate()
	local running = self:firstRunItem()

	if running then
		if running.loadDeadline and Time.realSecondCache >= running.loadDeadline then
			self:failPopup(running, "容器加载超时")
		else
			self:refreshCountdown(running)
		end

		return
	end

	if self:isQueueEmpty() then
		return
	end

	local data = self:dequeue()

	self:addRunItem(data)

	data.loadDeadline = Time.realSecondCache + ActivityPopConst.CommercialLoadTimeout

	if IsNil(self.uContainer) or type(data.containerFrame) ~= "string" or string.isNilOrEmpty(data.containerFrame) then
		self:failPopup(data, "缺少外层容器或 containerFrame 配置")

		return
	end

	self:loadContainer(self.uContainer, data, function(content)
		self:loadSelectedContainer(content, data)
	end)
end

function CommercialPopItem:isPopupValid(data)
	return not self.__recycleDestroying and not data.removing and self:hasRecycleData(data)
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
	local objectReference = item:GetComponent("ObjectReference")
	local closeButton = NotNil(objectReference) and objectReference:GetRefValue("btnClose") or nil
	local closeButton2 = NotNil(objectReference) and objectReference:GetRefValue("btnClose2") or nil
	local config = data.popConfig or {}

	if NotNil(objectReference) then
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
		data.countDown = countDownRef:GetComponent("UCountDown")

		self:refreshCountdown(data)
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
	local url = ActivityPopUtils.getCommercialBanner(config)

	if not url then
		if config.boyBanner and config.girlBanner then
			self:failPopup(data, "展示时玩家性别尚未就绪")

			return false
		end

		return true
	end

	local image = NotNil(objectReference) and objectReference:GetRefValue("imgBG") or nil

	if IsNil(image) then
		self:failPopup(data, "配置了背景图，但内容未导出 imgBG")

		return false
	end

	image.url = ""

	image:SetTextureByUrlWithDiskCache(url, CdnCacheConst.GROUP.UI, CdnCacheConst.UI_ROOT)

	return true
end

function CommercialPopItem:onCloseClicked(data)
	if not self:isPopupValid(data) or data.popAction then
		return
	end

	data.popAction = "close"

	ActivityPopUtils.reportCommercialPop(ActivityPopConst.CommercialLogEvent.Close, data.popConfig)
	self:recycleToast(data, false)
end

function CommercialPopItem:onGoClicked(data)
	if not self:isPopupValid(data) or data.popAction then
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
	local shown = data.popShown == true and not self:isRecycleCancelled(reason)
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
