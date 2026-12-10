-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\BTipArea\\CompletionPromptItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local ActivityConst = require("Common.Const.ActivityConst")
local GameEventData = require("Data.game_event_data")
local GameEventTypeData = require("Data.game_event_type_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientConst = require("Const.ClientConst")
local UIConst = require("Const.UIConst")
local Time = require("Core.Common.Time")
local ClientTextUtils = require("Utils.ClientTextUtils")
local SysConfigData = require("Data.sys_config_data")
local PetData = require("Data.pet_data")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local CompletionPromptItem = Class.LightClass("CompletionPromptItem", BaseQueueItem)

function CompletionPromptItem:onInit()
	self:setMaxLimit(1)

	self.uContainer = self.uWidget
end

function CompletionPromptItem:onUpdate()
	self:tryPopupItem()
	self:refreshRemainTime()
end

function CompletionPromptItem:isActivityOpen(data)
	if data and data.type == 2 then
		return true
	end

	return ActivityUtils.isOprActivityTabOpenByType(ActivityConst.EventType.PuppetCatch, pg.me)
end

function CompletionPromptItem:tryPopupItem()
	if self:isQueueEmpty() or self:isReachTheLimit() or not self:isActivityOpen(self:peek()) then
		return
	end

	self:setVisible(true)

	local data = self:dequeue()
	local duration = data.duration

	if type(duration) ~= "number" or duration <= 0 then
		duration = SysConfigData.LUCKYPET_TIP or 5
	end

	data.endTime = Time.realSecondCache + duration

	self:addRunItem(data)
	self:initUContainer(data)
end

function CompletionPromptItem:refreshRemainTime()
	if not self:isRunning() then
		return
	end

	local data = self.runList[1]

	if Time.realSecondCache < data.endTime then
		return
	end

	self:recycleToast(data)
end

function CompletionPromptItem:recycleToast(data, force)
	if NotNil(data.jumpHotKey) then
		data.jumpHotKey.enabled = false
		data.jumpHotKey.luaTrigger = nil
		data.jumpHotKey = nil
	end

	self:requestRecycle(data, force, CS.XGUI.EInvokeTime.Custom1)
end

function CompletionPromptItem:onClearRunningList(force)
	self:clearRecycleRunningList(force)
end

function CompletionPromptItem:initUContainer(data)
	if not self.uContainer:CheckURLLoaded() then
		self.uContainer:LoadDefaultUrlManually(self:guardRunCallback(data, function(loadedItem)
			if IsNil(loadedItem) or self.uContainer.content ~= loadedItem then
				return
			end

			self:renderItem(loadedItem, data)
		end))
	else
		self:renderItem(self.uContainer.content, data)
	end
end

function CompletionPromptItem:onClickJump(data, tabType)
	pg.global.ui:open(UIConst.UI_ID_EVENT, {
		id = data.eventId,
		tabType = tabType
	})
	self:clearRunningList(true)
end

function CompletionPromptItem:renderItem(item, data)
	local objectReference = item:GetComponent("ObjectReference")
	local textPointsUBaseText = objectReference:GetRefValue("textPointsUBaseText")
	local rootButton = objectReference:GetRefValue("rootButton")
	local taskNameUBaseText = objectReference:GetRefValue("taskNameUBaseText")
	local petNameUBaseText = objectReference:GetRefValue("petNameUBaseText")
	local bossTaskUImage = objectReference:GetRefValue("bossTaskUImage")
	local isWeeklyTask = data.type == 2
	local jumping = false
	local onClick = self:guardRunCallback(data, function()
		if data.overrideClick then
			data.overrideClick()

			return
		end

		local eventData = GameEventData[data.eventId]
		local tabType = eventData and GameEventTypeData[eventData.eventType] and GameEventTypeData[eventData.eventType].tabType

		if not tabType or jumping then
			return
		end

		jumping = isWeeklyTask

		if item:CheckHasEvent(CS.XGUI.EInvokeTime.Custom2) then
			item:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.Custom2, self:guardRunCallback(data, function()
				self:onClickJump(data, tabType)
			end, item))
		else
			self:onClickJump(data, tabType)
		end
	end, item)

	rootButton.luaClick = onClick

	local keyUWidget = objectReference:GetRefValue("keyUWidget")

	keyUWidget.visibility = isWeeklyTask and CS.XGUI.EVisibility.HitTestInvisible or CS.XGUI.EVisibility.Hidden

	if isWeeklyTask then
		local keyContent = keyUWidget:GetComponent("HotKeyContent")

		data.jumpHotKey = LuaUIUtils.bindHotKey(keyUWidget.gameObject, "Hud/HelpTipEnter", onClick, keyContent)

		if data.jumpHotKey then
			data.jumpHotKey.enabled = true
		end
	end

	ClientTextUtils.setText(textPointsUBaseText, data.hidePoints and "" or string.format("+%s", data.pointNum))

	local eventName = GameEventTypeData[ActivityConst.EventType.PuppetCatch].name

	ClientTextUtils.setText(taskNameUBaseText, pg.getLocalizationText(eventName))

	local petName = data.templateId and PetData[data.templateId] and PetData[data.templateId].name

	if data.overrideName then
		ClientTextUtils.setText(petNameUBaseText, data.overrideName)
	else
		ClientTextUtils.setText(petNameUBaseText, ClientTextUtils.concatByLanguage(pg.getLocalizationText(petName), pg.getGameString("LUCKYPET_FINISH")))
	end

	if data.overrideTitle then
		ClientTextUtils.setText(taskNameUBaseText, data.overrideTitle)
	end

	rootButton:TryChangePage("type", data.type or 0)

	bossTaskUImage.url = data.taskIcon or ""

	textPointsUBaseText:SetActive(not data.hidePoints)
end

function CompletionPromptItem:onRecycleFinished(data, reason)
	if not self:isQueueEmpty() then
		self:setVisible(false)
	end
end

return CompletionPromptItem
