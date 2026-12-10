-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\EventReturnItem.lua

local Class = require("Core.Framework.Class")
local BaseQueueItem = require("Guis.Panels.Tips.Items.BaseQueueItem")
local UIConst = require("Const.UIConst")
local GameEventData = require("Data.game_event_data")
local GameEventTypeData = require("Data.game_event_type_data")
local ActivityPopUtils = require("Utils.ActivityPopUtils")
local EventReturnItem = Class.LightClass("EventReturnItem", BaseQueueItem)

function EventReturnItem:onInit()
	self:setMaxLimit(1)
end

function EventReturnItem:onUpdate()
	local running = self:firstRunItem()

	if running and running.popVisible and not running.confirmed and not ActivityPopUtils.isInCdnPopTime(running.popConfig) then
		running.popVisible = false

		pg.global.ui:close(UIConst.UI_ID_EVENT_RETURN_POP)
	end

	if self:isQueueEmpty() or self:isReachTheLimit() then
		return
	end

	local data = self:dequeue()

	self:addRunItem(data)

	if not ActivityPopUtils.isInCdnPopTime(data.popConfig) then
		data.popSkipped = true

		self:finishPopup(data)

		return
	end

	pg.global.ui:open(UIConst.UI_ID_EVENT_RETURN_POP, data, nil, self:guardRunCallback(data, function()
		if data.confirmed then
			local eventTypeData = GameEventTypeData[GameEventData[data.eventId].eventType]

			pg.global.ui:open(UIConst.UI_ID_EVENT, {
				id = data.eventId,
				tabType = eventTypeData.tabType
			}, nil, self:guardRunCallback(data, function()
				self:finishPopup(data)
			end))
		else
			self:finishPopup(data)
		end
	end))
end

function EventReturnItem:finishPopup(data)
	local callback = data.popFinishCb

	data.popFinishCb = nil

	self:removeItem(data)

	if callback then
		callback(not data.popSkipped)
	end
end

function EventReturnItem:onClearRunningList(force)
	if not force then
		return
	end

	for index = #self.runList, 1, -1 do
		local data = self.runList[index]

		data.removing = true

		self:finishPopup(data)
	end

	pg.global.ui:close(UIConst.UI_ID_EVENT_RETURN_POP)
end

return EventReturnItem
