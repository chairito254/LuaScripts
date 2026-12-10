-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Loading\\LoadingSystem.lua

local Class = require("Core.Framework.Class")
local ClientConst = require("Const.ClientConst")
local SystemBase = require("GameApp.Core.SystemBase")
local LoadingSystem = Class.LightClass("LoadingSystem", SystemBase)

function LoadingSystem:applyRuntimeLoadingBudgets()
	pg.global.resMgr:SetSceneLoadingBudgets(ClientConst.RUNTIME_ASYNC_QUEUE_NUM_PER_FRAME, ClientConst.RUNTIME_INSTANTIATE_QUEUE_TOTAL_PER_FRAME, ClientConst.RUNTIME_ASSET_THREAD_PRIORITY, ClientConst.RUNTIME_INSTANTIATE_INTEGRATION_TIME_MS)
end

function LoadingSystem:applySceneLoadingBudgets()
	pg.global.resMgr:SetSceneLoadingBudgets(ClientConst.LOADING_ASYNC_QUEUE_NUM_PER_FRAME, ClientConst.LOADING_INSTANTIATE_QUEUE_TOTAL_PER_FRAME, ClientConst.LOADING_ASSET_THREAD_PRIORITY, ClientConst.LOADING_INSTANTIATE_INTEGRATION_TIME_MS)
end

function LoadingSystem:onInit()
	self:applyRuntimeLoadingBudgets()
end

function LoadingSystem:onClear()
	self:cancel()
end

function LoadingSystem:onDestroy()
	self:cancel()
end

function LoadingSystem:getMessageBindMap()
	return {}
end

function LoadingSystem:onCtor()
	self.current = nil
end

function LoadingSystem:begin(context)
	self:cancel()

	self.current = context
	self.curSceneId = context.sceneId
	context.blocking = true
	context.index = 0
end

function LoadingSystem:start(context, tasks, completed)
	if self.current ~= context or context.tasks then
		return
	end

	context.tasks = tasks
	context.completed = completed

	self:advance(context)
end

function LoadingSystem:advance(context)
	if self.current ~= context then
		return
	end

	context.index = context.index + 1

	local task = context.tasks[context.index]

	if not task then
		local completed = context.completed

		context.finished = true

		self:cancel()

		if completed then
			completed()
		end

		return
	end

	local index = context.index

	task:start(function()
		if self.current == context and context.index == index then
			self:advance(context)
		end
	end)
end

function LoadingSystem:cancel()
	local context = self.current

	if not context then
		return
	end

	self.current = nil
	context.completed = nil

	for _, task in ipairs(context.tasks or {}) do
		if task.cancel then
			task:cancel()
		end
	end

	if context.onCancel then
		context.onCancel()
	end
end

function LoadingSystem:setBlocking(context, blocking)
	if self.current == context then
		context.blocking = blocking
	end
end

function LoadingSystem:getProgress()
	local context = self.current

	if not context or not context.tasks then
		return 0
	end

	local total, progress = 0, 0

	for index, task in ipairs(context.tasks) do
		local weight = task.weight or 0

		total = total + weight

		if index < context.index then
			progress = progress + weight
		elseif index == context.index and task.getProgress then
			progress = progress + weight * math.max(0, math.min(1, task:getProgress() or 0))
		end
	end

	return total > 0 and progress / total or 0
end

function LoadingSystem:isFinished()
	return not self.current or not self.current.blocking
end

return LoadingSystem
