-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\EntityTimer.lua

local Class = require("Core.Framework.Class")
local Lume = require("Core.Common.lume")
local AbilityConst = require("Common.Const.AbilityConst")
local CombatLogger = require("Common.Ability.CombatLogger")
local TICK = 0.016666666666666666
local taskPool = {}
local listPool = {}
local executeTasks = {}
local EntityTimer = Class.LiteClass("EntityTimer")

function EntityTimer:ctor(owner)
	self.owner = owner
	self.tasks = {}
	self.buckets = {}
	self.elapsed = 0
	self.cursor = 0
	self.idCounter = 0
end

function EntityTimer:update(deltaTime)
	self.elapsed = self.elapsed + deltaTime

	local target = math.floor(self.elapsed / TICK)
	local count = 0

	while target > self.cursor do
		self.cursor = self.cursor + 1

		local list = self.buckets[self.cursor]

		if list then
			self.buckets[self.cursor] = nil

			for i = 1, #list do
				local task = list[i]

				task.list = nil
				count = count + 1
				executeTasks[count] = task
			end

			Lume.clear(list)

			listPool[#listPool + 1] = list
		end
	end

	for i = 1, count do
		local task = executeTasks[i]

		executeTasks[i] = nil

		if task.isCancel then
			taskPool[#taskPool + 1] = task

			Lume.clear(task)
		else
			local func = task.func

			self.tasks[task.id] = nil

			local isOk, result = xpcall(func, debug.traceback)

			if not isOk then
				CombatLogger.error("call entity timer error", result)
			end

			taskPool[#taskPool + 1] = task

			Lume.clear(task)
			self.owner:removeAbilityTickReason(AbilityConst.ABILITY_TICK_REASONS.ENTITY_TIMER)
		end
	end
end

function EntityTimer:add(duration, callback)
	self.idCounter = self.idCounter + 1
	duration = duration or 0

	local due = self.elapsed + duration
	local index = math.floor(due / TICK)

	if index <= self.cursor then
		index = self.cursor + 1
	end

	local task = taskPool[#taskPool]

	if task then
		taskPool[#taskPool] = nil
	else
		task = {}
	end

	local list = self.buckets[index]

	if not list then
		list = listPool[#listPool]

		if list then
			listPool[#listPool] = nil
		else
			list = {}
		end

		self.buckets[index] = list
	end

	task.id = self.idCounter
	task.func = callback
	task.list = list
	task.due = due
	task.isCancel = false

	local pos = #list + 1

	while pos > 1 and due < list[pos - 1].due do
		pos = pos - 1
	end

	table.insert(list, pos, task)

	for i = pos, #list do
		list[i].slot = i
	end

	self.tasks[self.idCounter] = task

	self.owner:addAbilityTickReason(AbilityConst.ABILITY_TICK_REASONS.ENTITY_TIMER)

	return self.idCounter
end

function EntityTimer:remove(id)
	local task = self.tasks[id]

	if not task then
		return
	end

	self.tasks[id] = nil
	task.isCancel = true

	local list = task.list

	if list then
		local slot = task.slot

		table.remove(list, slot)

		for i = slot, #list do
			list[i].slot = i
		end

		taskPool[#taskPool + 1] = task

		Lume.clear(task)
	end

	self.owner:removeAbilityTickReason(AbilityConst.ABILITY_TICK_REASONS.ENTITY_TIMER)
end

function EntityTimer:clear()
	for id, task in pairs(self.tasks) do
		self.tasks[id] = nil

		if task.list then
			taskPool[#taskPool + 1] = task

			Lume.clear(task)
			self.owner:removeAbilityTickReason(AbilityConst.ABILITY_TICK_REASONS.ENTITY_TIMER)
		end
	end

	for index, list in pairs(self.buckets) do
		Lume.clear(list)

		listPool[#listPool + 1] = list
		self.buckets[index] = nil
	end
end

return EntityTimer
