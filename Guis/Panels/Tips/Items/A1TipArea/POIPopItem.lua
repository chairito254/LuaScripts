-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\POIPopItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Time = require("Core.Common.Time")
local ClientTextUtils = require("Utils.ClientTextUtils")
local Const = require("Common.Const.Const")
local AddressDataConst = require("Const.AddressDataConst")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local POIPopItem = Class.LightClass("POIPopItem", BaseQueueItem)

POIPopItem.ROOT_ANIME_CONFIGS = {
	[0] = {
		container = "lowTipsUContainer",
		duration = 3.5
	},
	{
		container = "midTipsUContainer",
		duration = 4
	},
	{
		container = "highTipsUContainer",
		duration = 4.8
	}
}
POIPopItem.GM_SHOW_TYPES = {
	{
		1,
		0
	},
	{
		1,
		1
	},
	{
		0,
		1
	},
	{
		0,
		2
	},
	{
		2,
		1
	},
	{
		2,
		2
	}
}

function POIPopItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function POIPopItem:pushData(data)
	data.uniqueId = data.uniqueId or 0
	data.priority = data.priority or 0
	data.state = data.state or 0

	if self:checkCanPushStack(data) then
		self:enqueue(data)
	end
end

function POIPopItem:checkCanPushStack(data)
	if data.state == 1 then
		for _, v in ipairs(self.dataQueue) do
			if v.id == data.id and v.uniqueId == data.uniqueId and v.priority == data.priority then
				return false
			end
		end

		for _, v in ipairs(self.runList) do
			if v.id == data.id and v.uniqueId == data.uniqueId and v.priority == data.priority then
				return false
			end
		end

		local oldIndex = -1

		for i, v in ipairs(self.dataQueue) do
			if v.id == data.id and data.priority > v.priority then
				oldIndex = i

				break
			end
		end

		if oldIndex > 0 then
			table.remove(self.dataQueue, oldIndex)
		end
	end

	return true
end

function POIPopItem:onUpdate()
	self:tryPopupItem()
	self:refreshRemainTime()
end

function POIPopItem:checkCanPopup(data)
	local args = data.args

	if args.staticId and pg.game.map:getOperationTaskMarkStatus(args.staticId) == Const.MAP_MARK_STATUS_HIDE then
		return false
	end

	if args.isSuccess ~= nil or args.POIShowType[1] ~= 2 or not args.sceneId or not args.staticId then
		return true
	end

	local player = pg.me

	if not player or not player.space then
		return false
	end

	local map = pg.game.map
	local sceneId = map:convertSceneId(args.sceneId)

	if sceneId ~= map:convertSceneId(player.space.sceneId) then
		return false
	end

	local markInfo = map:getMarkInfo(args.staticId)

	if not markInfo then
		return false
	end

	return player:checkDistance(markInfo)
end

function POIPopItem:tryPopupItem()
	if self:isQueueEmpty() or self:isReachTheLimit() then
		return
	end

	local data = self:dequeue()

	while data and not self:checkCanPopup(data) do
		data = self:dequeue()
	end

	if not data then
		self:refreshRunState()

		return
	end

	data.animationEndTime = nil
	data.pendingOutAnimation = nil
	data.endTime = Time.realSecondCache + (data.duration or 8)

	self:addRunItem(data)
	self:initUContainer(data)
end

function POIPopItem:onClearRunningList(force)
	self:clearRecycleRunningList(force)
end

function POIPopItem:refreshRemainTime()
	if not self:isRunning() then
		return
	end

	local data = self.runList[1]

	if data.animationEndTime and Time.unscaledTime >= data.animationEndTime or Time.realSecondCache > data.endTime then
		self:recycleToast(data)

		return
	end

	local animation = data.pendingOutAnimation

	if IsNil(animation) then
		return
	end

	local remainTime = data.endTime - Time.realSecondCache

	if data.animationEndTime then
		remainTime = math.min(remainTime, data.animationEndTime - Time.unscaledTime)
	end

	local clip = animation.clip

	if remainTime > 0 and remainTime <= clip.length then
		UIUtils.PlayAnimation(animation, clip.name)

		data.pendingOutAnimation = nil
	end
end

function POIPopItem:initUContainer(data)
	self.uContainer:SetUrlWithCallback(AddressDataConst.UI_TOAST_POIPop, self:guardRunCallback(data, function(content)
		if IsNil(content) or self.uContainer.content ~= content then
			return
		end

		if self.cachedContent ~= content then
			self.cachedContent = content
			self.currentContainer = nil
			self.textDefaults = {}
		end

		self:renderItem(content, data)
	end))
end

function POIPopItem:onRecycleCleanup(data, target, reason)
	data.animationEndTime = nil
	data.pendingOutAnimation = nil

	if IsNil(self.uContainer) or self.uContainer.content ~= target then
		return
	end

	if reason ~= TipAreaConst.RECYCLE_REASON.NORMAL then
		self:releaseContent()
	elseif NotNil(target) then
		target:SetActiveFastest(false)

		if NotNil(target.anim) then
			target.anim:Stop()
		end

		self:refreshBattleWarning(target, data, 0)
	end
end

function POIPopItem:releaseContent()
	self.cachedContent = nil
	self.currentContainer = nil
	self.textDefaults = nil

	if NotNil(self.uContainer) then
		self.uContainer:DestroyContent()
	end
end

function POIPopItem:setContentText(widget, text)
	if not widget then
		return
	end

	if self.textDefaults[widget] == nil then
		self.textDefaults[widget] = widget.text
	end

	if text == nil then
		text = self.textDefaults[widget]
	end

	if string.isNilOrEmpty(text) then
		text = " "
	end

	ClientTextUtils.setText(widget, pg.getLocalizationText(text))
end

function POIPopItem:renderItem(item, data)
	item:SetActiveFastest(false)
	item:SetActive(true)

	local objectReference = item.transform:GetComponent("ObjectReference")
	local container = objectReference:GetRefValue(POIPopItem.ROOT_ANIME_CONFIGS[data.args.POIShowType[2]].container)

	if self.currentContainer ~= container then
		if NotNil(self.currentContainer) then
			self.currentContainer:SetActiveFastest(false)
		end

		self.currentContainer = container

		container:SetActiveFastest(true, true)
	end

	container:LoadDefaultUrlManually(self:guardRunCallback(data, function(content)
		if IsNil(content) or container.content ~= content then
			return
		end

		self:renderContent(item, content, data)
	end, item))
end

function POIPopItem:renderContent(item, content, data)
	local objectReference = item.transform:GetComponent("ObjectReference")
	local root = objectReference:GetRefValue("root")
	local txtTitleExploreUSDFText = objectReference:GetRefValue("txtTitleExploreUSDFText")
	local txtTitleDecryptUSDFText = objectReference:GetRefValue("txtTitleDecryptUSDFText")
	local txtTitleDecryptFailUSDFText = objectReference:GetRefValue("txtTitleDecryptFailUSDFText")
	local txtTitleBattleUSDFText = objectReference:GetRefValue("txtTitleBattleUSDFText")
	local txtTitleExploreFailUSDFText = objectReference:GetRefValue("txtTitleExploreFailUSDFText")
	local txtTitleBattleFailUSDFText = objectReference:GetRefValue("txtTitleBattleFailUSDFText")
	local funcBtn = objectReference:GetRefValue("funcBtn")
	local args = data.args
	local grade = args.POIShowType[2]
	local contentReference = content:GetComponent("ObjectReference")
	local iconTipsUImage = contentReference:GetRefValue("iconTipsUImage")
	local txtDiscriptUSDFText = contentReference:GetRefValue("txtDiscriptUSDFText")
	local txtCompleteUSDFText, txtFailUSDFText

	if grade < 2 then
		txtCompleteUSDFText = contentReference:GetRefValue("txtCompleteUSDFText")
		txtFailUSDFText = contentReference:GetRefValue("txtFailUSDFText")
	end

	local txtLevelUSDFText, listUList

	if grade > 0 then
		txtLevelUSDFText = contentReference:GetRefValue("txtLevelUSDFText")
		listUList = contentReference:GetRefValue("listUList")
	end

	if grade == 2 then
		contentReference:GetRefValue("vXIconTipsUImage").url = args.POIIcon
	end

	local combine = {
		[0] = {
			[0] = {},
			{
				icon = iconTipsUImage,
				title = txtTitleExploreUSDFText,
				subTitle = txtDiscriptUSDFText,
				complete = txtCompleteUSDFText,
				fail = txtFailUSDFText,
				failTitle = txtTitleExploreFailUSDFText
			},
			{
				icon = iconTipsUImage,
				title = txtTitleExploreUSDFText,
				subTitle = txtDiscriptUSDFText,
				complete = txtDiscriptUSDFText,
				fail = txtDiscriptUSDFText,
				failTitle = txtTitleExploreFailUSDFText
			}
		},
		{
			[0] = {
				icon = iconTipsUImage,
				title = txtTitleDecryptUSDFText,
				subTitle = txtDiscriptUSDFText,
				complete = txtCompleteUSDFText,
				fail = txtFailUSDFText,
				failTitle = txtTitleDecryptFailUSDFText
			},
			{
				icon = iconTipsUImage,
				title = txtTitleDecryptUSDFText,
				subTitle = txtDiscriptUSDFText,
				complete = txtCompleteUSDFText,
				fail = txtFailUSDFText,
				failTitle = txtTitleDecryptFailUSDFText
			},
			{}
		},
		{
			[0] = {},
			{
				icon = iconTipsUImage,
				title = txtTitleBattleUSDFText,
				complete = txtCompleteUSDFText,
				fail = txtFailUSDFText,
				level = txtLevelUSDFText,
				elementList = listUList,
				failTitle = txtTitleBattleFailUSDFText
			},
			{
				icon = iconTipsUImage,
				title = txtTitleBattleUSDFText,
				level = txtLevelUSDFText,
				elementList = listUList,
				failTitle = txtTitleBattleFailUSDFText
			}
		}
	}
	local config = combine[args.POIShowType[1]][grade]

	if not config then
		return
	end

	root:TryChangePage("Type", args.POIShowType[1])
	root:TryChangePage("Grade", args.POIShowType[2])
	root:TryChangePage("BattleWarning", 0)

	if args.POIShowType[1] == 2 then
		pg.game.audio:triggerEvent("SFX_UI_POI_CombatArea")
	else
		pg.game.audio:triggerEvent("SFX_UI_POI_EnterArea")
	end

	local state = args.isSuccess == nil and 0 or args.isSuccess and 2 or 1

	root:TryChangePage("State", state)

	if args.isSuccess ~= nil then
		pg.game.audio:stopEvent("SFX_UI_POI_CombatArea")
		pg.game.audio:stopEvent("SFX_UI_POI_EnterArea")

		if args.isSuccess then
			pg.game.audio:triggerEvent("SFX_UI_POI_MissionAccomplished")
		else
			pg.game.audio:triggerEvent("SFX_UI_POI_TaskFailed")
		end
	end

	if grade == 1 then
		local isEntering = args.isSuccess == nil
		local isBattle = args.POIShowType[1] == 2

		txtDiscriptUSDFText:SetActive(isEntering and not isBattle)
		txtLevelUSDFText:SetActive(isEntering and isBattle)
		listUList:SetActive(isEntering and isBattle)
	end

	local fightType

	if UNITY_EDITOR and data.GMMode then
		fightType = data.gmFightType
	elseif args.sceneId and args.staticId then
		fightType = pg.game.map:isPOIPopupBelongsToFightType(args.sceneId, args.staticId)
	end

	for k, v in pairs(config) do
		if k == "icon" then
			v.url = args.POIIcon or nil
		end

		if k == "title" and args.isSuccess == nil then
			self:setContentText(v, args.title)
		end

		if k == "subTitle" and args.isSuccess == nil then
			self:setContentText(v, args.subTitle)
		end

		if k == "complete" and args.isSuccess == true then
			self:setContentText(v, args.completeText or v == config.subTitle and args.subTitle or nil)
		end

		if k == "fail" and args.isSuccess == false then
			self:setContentText(v, args.failText or v == config.subTitle and args.subTitle or nil)
		end

		if k == "title" and args.isSuccess == true then
			self:setContentText(v, args.completeTitle or args.title)
		end

		if k == "failTitle" and args.isSuccess == false then
			self:setContentText(v, args.failTitle)
		end

		if k == "level" then
			local idInType = fightType[5]
			local entityId = fightType[4]
			local refreshLevel = self:guardRunCallback(data, function(level)
				if entityId then
					pg.game.map.puppetStaticIdInitRecord[entityId] = level
				end

				if level then
					ClientTextUtils.setText(v, ClientTextUtils.formatLevelColor(pg.me.level, level, ClientTextUtils.formatShortLevel(level)))
				else
					ClientTextUtils.setText(v, pg.getGameString("LEVEL_NOT_VALID"))
				end

				local threatState = LuaUIUtils.getThreatLevelState(level)

				if threatState == "dangerous" then
					self:refreshBattleWarning(item, data, 1)
				elseif threatState == "veryDangerous" then
					self:refreshBattleWarning(item, data, 2)
				else
					self:refreshBattleWarning(item, data, 0)
				end
			end, item)

			if UNITY_EDITOR and data.GMMode then
				refreshLevel(data.gmLevel)
			else
				LuaUIUtils.requestMapPuppetLevel(idInType, refreshLevel)
			end
		end

		if k == "elementList" and fightType[3] then
			v.luaRenderItem = self:guardRunCallback(data, function(button, _, data1)
				LuaUIUtils.setElementButtonNew(button, data1.elementId)
			end, item)

			v:SetList(fightType[3])
		end
	end

	if args.POIMusic then
		pg.game.audio:playEvent(args.POIMusic)
	end

	if args.customFunc then
		funcBtn:SetActive(true)

		funcBtn.luaClick = self:guardRunCallback(data, function()
			args.customFunc.luaFunc()
		end, item)

		ClientTextUtils.setText(funcBtn.title, args.customFunc.desc)

		local keyBind = funcBtn:GetComponent("KeyBindingPro")

		keyBind.actionPath = args.customFunc.actionPath
	else
		funcBtn.luaClick = nil

		funcBtn:SetActive(false)
	end

	local contentAnimation = objectReference:GetRefValue("contentAnimation")

	contentAnimation:Stop()
	UIUtils.SampleAnimation(contentAnimation, 0, contentAnimation.clip.name)

	data.pendingOutAnimation = contentAnimation

	self:playRootAnime(item, grade, data)
	item:SetActiveFastest(true, true)
end

function POIPopItem:refreshBattleWarning(item, data, warningState)
	local objectReference = item.transform:GetComponent("ObjectReference")
	local root = objectReference:GetRefValue("root")
	local container = objectReference:GetRefValue("battleWarningTipsUContainer")

	if warningState == 0 then
		root:TryChangePage("BattleWarning", 0)
		container:SetActiveFastest(false)

		if NotNil(container.content) and NotNil(container.content.anim) then
			container.content.anim:Stop()
		end

		return
	end

	container:LoadDefaultUrlManually(self:guardRunCallback(data, function(content)
		if IsNil(content) or container.content ~= content then
			return
		end

		container:SetActiveFastest(true, true)
		root:TryChangePage("BattleWarning", warningState)
	end, item))
end

function POIPopItem:playRootAnime(item, grade, data)
	local config = POIPopItem.ROOT_ANIME_CONFIGS[grade]
	local commonAnimation = item.anim

	commonAnimation:Stop()
	UIUtils.PlayAnimation(commonAnimation, commonAnimation.clip.name)

	local duration = config.duration

	if data.args.isSuccess ~= nil then
		duration = math.min(duration, POIPopItem.ROOT_ANIME_CONFIGS[1].duration)
	end

	data.animationEndTime = Time.unscaledTime + duration
end

function POIPopItem:onSceneUnload()
	self:clearDataQueue()
	self:clearRunningList(true)
	self:releaseContent()
end

function POIPopItem:onDestroy()
	BaseQueueItem.onDestroy(self)
	self:releaseContent()
end

function POIPopItem:GMPushData(data)
	local param = data.param or 0
	local state = math.floor(param / 10)
	local showType = POIPopItem.GM_SHOW_TYPES[param % 10 + 1]

	if param < 0 or param % 1 ~= 0 or state > 2 or not showType then
		return
	end

	data.duration = data.duration or 5
	data.args = {
		POIIcon = "$UI_Icon_POI_Decrypt_TimeLimited.png",
		title = "POI测试 " .. param,
		subTitle = state == 0 and "子容器加载测试" or state == 1 and "完成" or "失败",
		completeText = state == 1 and "完成" or nil,
		failText = state == 2 and "失败" or nil,
		POIShowType = {
			showType[1],
			showType[2]
		}
	}

	if state > 0 then
		data.args.isSuccess = state == 1
	end

	data.gmFightType = nil
	data.gmLevel = nil

	if showType[1] == 2 then
		data.gmLevel = (pg.me.maxPreparedPetLevel or pg.me.level) + (showType[2] == 1 and 3 or 5)
		data.gmFightType = {
			true,
			data.gmLevel,
			{
				{
					elementId = "Fire"
				},
				{
					elementId = "Water"
				}
			}
		}
	end
end

return POIPopItem
