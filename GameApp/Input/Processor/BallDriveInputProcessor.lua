-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Input\\Processor\\BallDriveInputProcessor.lua

local ClientConst = require("Const.ClientConst")
local EventConst = require("Common.Const.EventConst")
local HotkeyConst = require("Const.HotkeyConst")
local ClientUtils = require("Utils.ClientUtils")
local Utils = require("Common.Utils.Utils")
local Class = require("Core.Framework.Class")
local BaseInputProcessor = require("GameApp.Input.Processor.BaseInputProcessor")
local ConflictTypes = require("Common.ConflictTypes")
local Timer = require("Core.Timer.Timer")
local ClientCaptureUtils = require("Utils.ClientCaptureUtils")
local UIConst = require("Const.UIConst")
local BallDriveInputProcessor = Class.LightClass("BallDriveInputProcessor", BaseInputProcessor)

function BallDriveInputProcessor:onInit()
	BaseInputProcessor.onInit(self)
end

function BallDriveInputProcessor:handleActionTriggered(inputInfo, actionName, phaseId, blocked, x, y)
	if actionName ~= "Move" then
		return BaseInputProcessor.handleActionTriggered(self, inputInfo, actionName, phaseId, blocked, x, y)
	end

	if not pg.game.input.ballDriveInputEnabled then
		return true
	end

	local ui = pg.global.ui:tryGetCtrlByUid(UIConst.UI_ID_BIG_WHITE_BALL)

	if phaseId == HotkeyConst.INPUT_PHASE_ID.Canceled then
		pg.global.eventEmitter:emit(EventConst.BALL_DRIVE_MOVE, 0, 0)
	elseif phaseId == HotkeyConst.INPUT_PHASE_ID.Performed and (not ui or not ui.isInCatch) then
		if blocked then
			x, y = 0, 0
		end

		pg.global.eventEmitter:emit(EventConst.BALL_DRIVE_MOVE, x, y)
	end

	return true
end

return BallDriveInputProcessor
