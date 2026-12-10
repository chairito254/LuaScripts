-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Items\\A1TipArea\\WorldRaceFinishMoreItem.lua

local Class = require("Core.Framework.Class")
local WorldRaceFinishItem = require("Guis.Panels.Tips.Items.A1TipArea.WorldRaceFinishItem")
local ClientTextUtils = require("Utils.ClientTextUtils")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local FINISH_INTRO_EVENTS = {
	CS.XGUI.EInvokeTime.Custom1,
	CS.XGUI.EInvokeTime.Custom2,
	CS.XGUI.EInvokeTime.Custom3,
	CS.XGUI.EInvokeTime.Custom4
}
local WorldRaceFinishMoreItem = Class.LightClass("WorldRaceFinishMoreItem", WorldRaceFinishItem)

function WorldRaceFinishMoreItem:pushData(data)
	local currentData = self:firstRunItem() or self:peek()

	if currentData then
		return
	end

	self:enqueue(data)
end

function WorldRaceFinishMoreItem:onStart()
	local data = self:firstRunItem()

	if data and data.introFinished and data.introEvent and NotNil(self.rootUComponent) then
		self.rootUComponent:InvokeCallback(data.introEvent, true)
	end
end

function WorldRaceFinishMoreItem:onUpdate()
	self:tryPopupItem()
end

function WorldRaceFinishMoreItem:onClearRunningList(force)
	self:_finishIntro(self:firstRunItem())

	if force then
		self:clearRecycleRunningList(true)
	end
end

function WorldRaceFinishMoreItem:hide()
	self:clearAllData(true)
end

function WorldRaceFinishMoreItem:onSceneUnload()
	self:hide()
end

function WorldRaceFinishMoreItem:onRecycleStarted(data, target)
	self:_finishIntro(data)
end

function WorldRaceFinishMoreItem:_finishIntro(data)
	if not data then
		return
	end

	data.introFinished = true

	if not data.introTimer then
		return
	end

	self:killTimer(data.introTimer)

	data.introTimer = nil

	pg.global.ui.tips:setWorldRaceFinishIntroPlaying(false)
end

function WorldRaceFinishMoreItem:renderItem(item, data)
	local objectReference = item:GetComponent("ObjectReference")

	self.rootUComponent = objectReference:GetRefValue("rootUComponent")
	self.subUSDFText = objectReference:GetRefValue("subUSDFText")
	self.numUImage = objectReference:GetRefValue("numUImage")

	local rank = math.max(tonumber(data.rank) or 1, 1)
	local rankTextRef = rank <= 3 and "num" .. rank .. "USDFText" or "titleUSDFText"

	ClientTextUtils.setText(objectReference:GetRefValue(rankTextRef), pg.getGameString("RACING_SUFFIX_TOP_" .. rank))

	self.numUImage.url = string.format("$UI_Img_HUD_Racing_Ranking_Finish_Num%d.png", rank)

	self.rootUComponent:TryChangePage("State", math.min(rank - 1, 3))
	ClientTextUtils.setText(self.subUSDFText, pg.getGameString("RACING_FINISH_GAME_MULT"))

	local introEvent = FINISH_INTRO_EVENTS[math.min(rank, 4)]

	data.introEvent = introEvent

	if data.skipIntro or data.introFinished then
		self.rootUComponent:InvokeCallback(introEvent, true)

		data.introFinished = true

		return
	end

	self:_playFinishAudio("SFX_WorldRacing_MultiFinish")

	if not self.rootUComponent:CheckHasEvent(introEvent) then
		data.introFinished = true

		return
	end

	data.introTimer = self:startTimer(function()
		self:_finishIntro(data)
	end, TipAreaConst.RECYCLE_TIMEOUT)

	pg.global.ui.tips:setWorldRaceFinishIntroPlaying(true)
	self.rootUComponent:InvokeCallbackWithCallback(introEvent, function()
		self:_finishIntro(data)
	end)
end

return WorldRaceFinishMoreItem
