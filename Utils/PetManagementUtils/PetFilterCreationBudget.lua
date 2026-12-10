-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PetManagementUtils\\PetFilterCreationBudget.lua

local Class = require("Core.Framework.Class")
local PetFilterCreationBudget = Class.LightClass("PetFilterCreationBudget")
local frameBudget = {
	count = 0,
	frame = -1,
	milliseconds = 0
}

local function clock()
	return CS.UnityEngine.Time.realtimeSinceStartupAsDouble
end

local function budget()
	local frame = CS.UnityEngine.Time.frameCount

	if frameBudget.frame ~= frame then
		frameBudget.frame = frame
		frameBudget.count = 0
		frameBudget.milliseconds = 0
	end

	return frameBudget
end

local function copy(data)
	local result = {}

	for key, value in pairs(data) do
		result[key] = value
	end

	return result
end

local function restore(staged, original)
	for key in pairs(staged) do
		staged[key] = nil
	end

	for key, value in pairs(original) do
		staged[key] = value
	end

	staged.tIndex = 0
end

function PetFilterCreationBudget:ctor(list, config)
	list:TryInit()

	self.list = list
	self.config = config or {}

	assert(list:GetTemplateCount() > (self.config.placeholderIndex or 2), "Pet filter placeholder template missing: deploy matching UI_Pb_PetManage and placeholder prefab")

	self.template = self.config.normalTemplate or list:GetTemplateItem(0)
	self.parent = list.content.transform
	self.supply = CS.XGUI.Tool.UPoolTool()

	self.supply:Init(list, 1)

	self.holding = {}
	self.original = {}
	self.staged = {}
	self.widgets = {}
	self.pooledWidgets = {}
	self.generation = 0
	self.enabled = false
	self.warmed = false
end

function PetFilterCreationBudget.isPending(data)
	return data and data._petFilterPending == true
end

function PetFilterCreationBudget:_releaseHolding()
	local holding = self.holding

	self.holding = {}

	for _, widget in ipairs(holding) do
		self:_returnWidget(widget)
	end
end

function PetFilterCreationBudget:_disableSupply()
	if self.supplyDisabled then
		return
	end

	self.supplyDisabled = true
	self.warmed = true

	if not self.supplyDestroyed then
		self.supplyDestroyed = true

		self.supply:OnDestroy()
	end

	self:_releaseHolding()
end

function PetFilterCreationBudget:_returnWidget(widget)
	if IsNil(widget) then
		return false
	end

	local supply = self.supply
	local temporary = self.supplyDestroyed

	if temporary then
		supply = CS.XGUI.Tool.UPoolTool()

		supply:Init(widget, 1)
	end

	supply:AddToBuffer(0, widget)
	supply:SetToPool(true, false)

	local accepted = NotNil(widget) and widget.transform.parent ~= self.parent

	if temporary then
		supply:OnDestroy()
	end

	if not accepted then
		self:_disableSupply()
	end

	return accepted
end

function PetFilterCreationBudget:_valid(generation)
	return not self.destroyed and not self.stopped and generation == self.generation
end

function PetFilterCreationBudget:_recordElapsed(started)
	local elapsed = math.max(0, (clock() - started) * 1000)

	budget().milliseconds = budget().milliseconds + elapsed
end

function PetFilterCreationBudget:setEnabled(enabled)
	enabled = enabled == true

	if self.enabled == enabled and not self.stopped then
		return
	end

	self.generation = self.generation + 1
	self.stopped = false
	self.focusIndex = nil
	self.enabled = enabled

	if self.enabled then
		self:_releaseHolding()
	end
end

function PetFilterCreationBudget:setData(data)
	self.generation = self.generation + 1

	self:_releaseHolding()

	self.original = {}
	self.staged = {}
	self.focusIndex = nil

	for index, item in ipairs(data) do
		self.original[index] = item

		local staged = copy(item)

		if not item.isEmpty then
			staged.tIndex = self.config.placeholderIndex or 2
			staged.isEmpty = true
			staged.disabled = true
			staged._petFilterPending = true
		end

		self.staged[index] = staged
	end

	self.offscreenPending = true

	self.list:SetList(self.staged)
end

function PetFilterCreationBudget:_settleOffscreen(first, last)
	self.offscreenPending = false

	for index, data in ipairs(self.staged) do
		local listIndex = index - 1

		if data._petFilterPending and (listIndex < first or last < listIndex) and not self.list:TryGetChildAt(listIndex) then
			restore(data, self.original[index])
		end
	end
end

function PetFilterCreationBudget:onPooled(widget)
	local record = self.widgets[widget]

	self.widgets[widget] = nil

	if not record then
		return
	end

	self.pooledWidgets[widget] = true
end

function PetFilterCreationBudget:bind(widget, data)
	if self.destroyed then
		return
	end

	self.pooledWidgets[widget] = nil

	if data and not data.isEmpty then
		self.widgets[widget] = {
			data = data,
			generation = self.generation
		}
	end
end

function PetFilterCreationBudget:updateElement(index, original)
	self.generation = self.generation + 1
	self.original[index + 1] = original

	local previous = self.staged[index + 1]

	if not previous then
		return
	end

	local updated = copy(original)
	local visible = self.list:TryGetChildAt(index)

	if visible and (previous.isEmpty or previous._petFilterPending) and not original.isEmpty then
		updated.tIndex = self.config.placeholderIndex or 2
		updated.isEmpty = true
		updated.disabled = true
		updated._petFilterPending = true
	elseif not original.isEmpty then
		updated.tIndex = 0
	end

	self.staged[index + 1] = updated

	self.list:SetElement(index, updated)
end

function PetFilterCreationBudget:requestFocus(index)
	self.focusIndex = index
end

function PetFilterCreationBudget:_canCreate()
	local current = budget()

	return current.count < (self.config.maxCreatesPerFrame or self.config.maxCreates or 10) and current.milliseconds < (self.config.budgetMs or self.config.maxMilliseconds or 5)
end

function PetFilterCreationBudget:_getSupply(allowCreate)
	if self.supplyDisabled then
		return nil, false
	end

	local generation = self.generation
	local parent = self.parent
	local hit, widget = self.supply:TryGetFromPool(0, self.template, parent)

	if not self:_valid(generation) then
		return widget, false
	end

	if hit then
		return widget, false
	end

	if not allowCreate or not self:_canCreate() then
		return nil, false
	end

	budget().count = budget().count + 1

	return self.supply:GetFromPool(0, self.template, parent), true
end

function PetFilterCreationBudget:_warm()
	if self.warmed then
		return
	end

	local generation = self.generation
	local target = self.config.prewarmCount or 10

	while target > #self.holding do
		local started = clock()
		local widget = self:_getSupply(true)

		if not self:_valid(generation) then
			self:_returnWidget(widget)
			self:_recordElapsed(started)

			return
		end

		if not widget then
			return
		end

		widget:SetActiveFastest(false)

		if not self:_valid(generation) then
			self:_returnWidget(widget)
			self:_recordElapsed(started)

			return
		end

		self.holding[#self.holding + 1] = widget

		self:_recordElapsed(started)
	end

	self.warmed = true

	self:_releaseHolding()
end

function PetFilterCreationBudget:tick()
	if self.destroyed or self.stopped then
		return
	end

	if not self.enabled then
		self:_warm()

		return
	end

	local generation = self.generation
	local valid, first, last = self.list:TryGetVisualRange()

	if not valid then
		return
	end

	if self.first ~= first or self.last ~= last then
		self.generation = self.generation + 1
		self.first = first
		self.last = last

		if self.focusIndex and (first > self.focusIndex or last < self.focusIndex) then
			self.focusIndex = nil
		end

		self.offscreenPending = true
	end

	if self.offscreenPending then
		self:_settleOffscreen(first, last)
	end

	generation = self.generation

	for index = first, last do
		local data = self.staged[index + 1]
		local exists, placeholder = self.list:TryGetChildAt(index)

		if exists and data and data._petFilterPending then
			placeholder.navForceNonInteractable = true

			local started = clock()
			local hasLocal = false

			for widget in pairs(self.pooledWidgets) do
				if IsNil(widget) or widget.transform.parent ~= self.parent or not widget.ignoreLayout then
					self.pooledWidgets[widget] = nil
				else
					hasLocal = true
				end
			end

			if not hasLocal then
				local widget = self:_getSupply(false)

				if not self:_valid(generation) then
					self:_returnWidget(widget)
					self:_recordElapsed(started)

					return
				end

				if widget and not self:_returnWidget(widget) then
					widget = nil

					self:_recordElapsed(started)

					started = clock()
				end

				if not self:_valid(generation) then
					self:_recordElapsed(started)

					return
				end

				if not widget then
					if not self:_canCreate() then
						self:_recordElapsed(started)

						break
					end

					budget().count = budget().count + 1
				end
			end

			local stillVisible, currentPlaceholder = self.list:TryGetChildAt(index)

			if not self:_valid(generation) or not stillVisible or currentPlaceholder ~= placeholder or self.staged[index + 1] ~= data or not data._petFilterPending then
				self:_recordElapsed(started)

				return
			end

			local real = copy(self.original[index + 1])

			real.tIndex = 0
			real._petFilterPending = nil
			self.staged[index + 1] = real

			self.list:SetElement(index, real)
			self:_recordElapsed(started)

			if not self:_valid(generation) then
				return
			end

			local rangeValid, currentFirst, currentLast = self.list:TryGetVisualRange()

			if not rangeValid or currentFirst ~= first or currentLast ~= last then
				return
			end

			local created, child = self.list:TryGetChildAt(index)

			if created then
				child.navForceNonInteractable = real.disabled == true

				self:bind(child, real)

				if self.focusIndex == index then
					self.focusIndex = nil

					if self.config.onFocusReady then
						self.config.onFocusReady(index, child)
					end

					if not self:_valid(generation) then
						return
					end
				end
			end
		end
	end
end

function PetFilterCreationBudget:stop()
	self.generation = self.generation + 1
	self.stopped = true
	self.enabled = false

	self:_releaseHolding()

	self.focusIndex = nil
end

function PetFilterCreationBudget:destroy()
	if self.destroyed then
		return
	end

	self.destroyed = true

	self:stop()

	if not self.supplyDestroyed then
		self.supplyDestroyed = true

		self.supply:OnDestroy()
	end

	self.widgets = {}
	self.pooledWidgets = {}
end

return PetFilterCreationBudget
