-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\RacingDungeon\\RacingDungeonCtrl.lua

local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local Const = require("Common.Const.Const")
local SandboxConst = require("Common.Const.SandboxConst")
local Time = require("Core.Common.Time")
local CallbackHandler = require("Core.Common.CallbackHandler")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RacingEvaluateComponent = require("Guis.Panels.RacingDungeon.Component.RacingEvaluateComponent")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local ClientUtils = require("Utils.ClientUtils")
local LevelData = require("Data.level_data")
local RacingDungeonCtrl = Class.LightClass("RacingDungeonCtrl", UICtrl)

RacingDungeonCtrl.messages = {
	[MessageName.RACESAMPLE_PAUSE_TIMER] = {
		"PauseTimer",
		true
	},
	[MessageName.RACESAMPLE_RESUME_TIMER] = {
		"ResumeTimer",
		true
	},
	[MessageName.RACESAMPLE_RESTART] = {
		"Restart",
		true
	}
}

function RacingDungeonCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.view = self.view
	self.restartCount = 0
	self.hasReachS = false
	self.hasReachB = false
	self.evaluateComponent = RacingEvaluateComponent.new(self, nil, {
		needLoadRes = true
	})
	self.racingTimer = self:startTimer(function()
		self:onRacingTick()
	end, 0.1, true)
end

function RacingDungeonCtrl:addListener()
	local rawKeyboardF4 = KeyBindingPro.GetOrAddKeyBindingByName(self.view.container.gameObject, "rawKeyboardF4")

	rawKeyboardF4.isVirtual = true
	rawKeyboardF4.actionPath = "Raw/KeyboardF4"

	function rawKeyboardF4.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" and self.refRacingPlay and self.refRacingPlay.status == SandboxConst.RacingDungeonState.RACING then
			self:PauseTimer()
			ClientUtils.showConfirmRaw(pg.getGameString("PUZZLE_RETRY_TITLE"), pg.getGameString("PUZZLE_TELEPORT_RETRY"), function()
				self:Restart()
			end, nil, function()
				self:ResumeTimer()
			end)
		end
	end
end

function RacingDungeonCtrl:PauseTimer()
	self.refRacingPlay:serverMsg("RPC_CS_PauseRacingTimer", pg.me.id)

	if self.racingTimer then
		self:killTimer(self.racingTimer)

		self.racingTimer = nil
	end
end

function RacingDungeonCtrl:ResumeTimer()
	self.refRacingPlay:serverMsg("RPC_CS_ResumeRacingTimer", pg.me.id)

	self.racingTimer = self:startTimer(function()
		self:onRacingTick()
	end, 0.1, true)
end

function RacingDungeonCtrl:Restart()
	ClientUtils.showBlackScreen(2002)
	self.refRacingPlay:serverMsg("RPC_CS_RestartRacing", pg.me.id)
	self.refRacingPlay:restartRacing()

	self.racingTimer = self:startTimer(function()
		self:onRacingTick()
	end, 0.1, true)
	self.restartCount = self.restartCount + 1
end

function RacingDungeonCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.refRacingPlay = info.refRacingPlay

	self:initState()
end

function RacingDungeonCtrl:onDestroy()
	self.refRacingPlay = nil

	if self.finishTimer then
		self:killTimer(self.finishTimer)

		self.finishTimer = nil
	end

	if self.racingTimer then
		self:killTimer(self.racingTimer)

		self.racingTimer = nil
	end

	UICtrl.onDestroy(self)

	self.evaluateComponent = nil
end

function RacingDungeonCtrl:startCountDown()
	self:cancelFinishTimer()

	self.evaluateComponent.pendingGradePage = nil
	self.evaluateComponent.pendingGradeText = nil

	self.view:showCountDown(self, self.refRacingPlay.countdown)
	pg.game.audio:triggerEvent("SFX_UI_RacingGame_321GO")
end

function RacingDungeonCtrl:onRacingTick()
	if not self.refRacingPlay then
		return
	end

	if self.refRacingPlay.status == SandboxConst.RacingDungeonState.RACING then
		if self.evaluateComponent then
			self.evaluateComponent:updateRacingEvaluate()
		end

		if self.view.countDownText then
			ClientTextUtils.setText(self.view.countDownText, self:getTotalTimeText(Time.secondCache - self.refRacingPlay.startTime))
		end
	end
end

function RacingDungeonCtrl:onStageChange(curStage)
	self.curStage = curStage

	if not self.view then
		return
	end

	if curStage > 0 then
		self:cancelFinishTimer()

		local container = self.view.beginContainerUContainer

		if self.view:selectContent(container) or not self.view.countDownText then
			self.view:loadContent(self, container, self.onBeginContentLoaded)
		end
	end

	self:onRacingTick()
end

function RacingDungeonCtrl:onBeginContentLoaded(content)
	local view = self.view

	if not view.countDownText then
		view:bindBeginContent(content)
		self.evaluateComponent:bindView(view.evaluateWidget)
	end

	if view.activeContainer ~= view.beginContainerUContainer then
		return
	end

	view:showBeginContent()
	self.evaluateComponent:refreshView()
	ClientTextUtils.setText(view.countDownText, self:getTotalTimeText(Time.secondCache - self.refRacingPlay.startTime))
end

function RacingDungeonCtrl:initState()
	if not self.refRacingPlay then
		return
	end

	if self.refRacingPlay.status == SandboxConst.RacingDungeonState.RACING then
		self:onStageChange(self.refRacingPlay.curStage)
	end
end

function RacingDungeonCtrl:getTotalTimeText(totalTime)
	if not totalTime then
		return ""
	end

	return LuaUIUtils.getCountDownFormateText(totalTime)
end

function RacingDungeonCtrl:onFinishRacing(totalTime)
	if not self.refRacingPlay then
		return
	end

	local finalStage = self.refRacingPlay.curStage
	local finalScore = "S"

	if finalStage <= 1 then
		self.finishMedal = 0
	elseif finalStage <= 2 then
		self.finishMedal = 1
		finalScore = "A"
	else
		self.finishMedal = 2
		finalScore = "B"
	end

	local sceneId = pg.me.space.sceneId

	LuaUIUtils.sendCustomLog(Const.BILogName.EVENT_RACING_TEMPLE, {
		RacingTemple_ID = LevelData[sceneId].dungeonId,
		RacingTemple_SuccessTime = totalTime,
		RacingTemple_Score = finalScore,
		RacingTemple_Restart = self.restartCount,
		RacingTemple_ScoreS = self.hasReachS,
		RacingTemple_ScoreB = self.hasReachB
	})

	self.finishTimeText = self:getTotalTimeText(totalTime)

	self:cancelFinishTimer()

	local container = self.view.finishContainerUContainer

	self.view:selectContent(container)
	self.view:loadContent(self, container, self.onFinishContentLoaded)
end

function RacingDungeonCtrl:onFinishContentLoaded(content)
	local view = self.view

	if view.activeContainer ~= view.finishContainerUContainer then
		return
	end

	view:bindFinishContent(content)
	view.finishWidget:TryChangePage("Medal", self.finishMedal)
	ClientTextUtils.setText(view.resultText1, self.finishTimeText)
	ClientTextUtils.setText(view.resultText2, self.finishTimeText)
	ClientTextUtils.setText(view.resultText3, self.finishTimeText)
	view:showFinishContent()

	self.finishTimer = self:startTimer(CallbackHandler(self, "onFinishDisplayEnd"), 5)

	pg.game.audio:triggerEvent("SFX_UI_RacingGame_Settlement")
end

function RacingDungeonCtrl:cancelFinishTimer()
	if self.finishTimer then
		self:killTimer(self.finishTimer)

		self.finishTimer = nil
	end
end

function RacingDungeonCtrl:onFinishDisplayEnd()
	self.finishTimer = nil

	self.view:selectContent(nil)
end

return RacingDungeonCtrl
