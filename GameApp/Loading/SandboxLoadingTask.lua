-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Loading\\SandboxLoadingTask.lua

local Class = require("Core.Framework.Class")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local SandboxConst = require("Common.Const.SandboxConst")
local ClientUtils = require("Utils.ClientUtils")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("SandboxLoadingTask")
local SandboxLoadingTask = Class.LightClass("SandboxLoadingTask")

SandboxLoadingTask.TIMEOUT = 3

function SandboxLoadingTask:ctor(space)
	self.space = space
	self.items = space.pendingInitialSandboxData
	self.operations = {}
	self.started = false
	self.finished = false
	self.progress = 0
	space.initialSandboxLoadingTask = self
end

function SandboxLoadingTask:start(completed)
	if self.started or self.finished then
		return
	end

	self.started = true
	self.completed = completed

	if not pg.me or pg.me.space ~= self.space then
		self:finish()

		return
	end

	self.streamingBudgetRaised = true

	appFacade.sandboxManager:ConfigureItemStreaming(SandboxConst.STREAM_LOAD_LOADING_BUDGET_US, SandboxConst.STREAM_LOAD_MIN_ITEMS_PER_FRAME, true)

	self.deadline = Time.realSecondCache + self.TIMEOUT
	self.timer = TimerManager.addRepeatTimer(0.1, function()
		self:checkComplete()
	end)
	self.dispatching = true

	ClientUtils.tryWithLogError(function()
		self.space:loadPendingInitialSandbox()
	end)

	for _, operation in ipairs(self.operations) do
		ClientUtils.tryWithLogError(operation)
	end

	self.operations = {}
	self.dispatching = false

	self:checkComplete()
end

function SandboxLoadingTask:checkComplete()
	if not self.started or self.finished or self.dispatching then
		return
	end

	if not pg.me or pg.me.space ~= self.space then
		self:finish()

		return
	end

	local total, ready = 0, 0

	for id in pairs(self.items) do
		total = total + 1

		local sandbox = self.space.sandboxes[id]

		if sandbox and (sandbox.ready or sandbox.enabled == false) then
			ready = ready + 1
		end
	end

	self.progress = total == 0 and 1 or ready / total

	if ready == total then
		self:finish()
	elseif Time.realSecondCache >= self.deadline then
		logger:error("Sandbox loading timed out; continue scene loading", self.space.sceneId, ready, total)
		self:finish()
	end
end

function SandboxLoadingTask:getProgress()
	return self.finished and 1 or self.progress
end

function SandboxLoadingTask:finish()
	local completed = self.completed

	self:stop()

	if completed then
		completed()
	end
end

function SandboxLoadingTask:stop()
	if self.streamingBudgetRaised then
		self.streamingBudgetRaised = nil

		appFacade.sandboxManager:ConfigureItemStreaming(SandboxConst.STREAM_LOAD_BUDGET_US, SandboxConst.STREAM_LOAD_MIN_ITEMS_PER_FRAME, false)
	end

	self.finished = true
	self.completed = nil

	if self.timer then
		TimerManager.removeTimer(self.timer)

		self.timer = nil
	end

	if self.space.initialSandboxLoadingTask == self then
		self.space.initialSandboxLoadingTask = nil
	end

	self.operations = {}
end

return SandboxLoadingTask
