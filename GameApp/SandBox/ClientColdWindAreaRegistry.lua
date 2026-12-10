-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\SandBox\\ClientColdWindAreaRegistry.lua

local AreaUtils = require("Common.Utils.ColdWindAreaUtils")
local Registry = {
	_nextEntityEntryOrder = 0,
	areasBySpace = {},
	subscriptions = {}
}

local function notify(space, key, context)
	local observers = {}

	for observer, entry in pairs(Registry.subscriptions) do
		if entry.space == space and entry.areaKey == key then
			observers[#observers + 1] = observer
		end
	end

	for _, observer in ipairs(observers) do
		local entry = Registry.subscriptions[observer]

		if entry and entry.space == space and entry.areaKey == key then
			observer:onColdWindPhaseChanged(context)
		end
	end
end

function Registry.registerArea(area)
	local space = area.sandbox.space
	local areas = Registry.areasBySpace[space]

	if not areas then
		areas = {}
		Registry.areasBySpace[space] = areas
	end

	areas[area.areaKey] = area

	Registry.notifyAreaChanged(area)
end

function Registry.unregisterArea(area)
	local space = area.sandbox.space
	local areas = Registry.areasBySpace[space]

	if areas and areas[area.areaKey] == area then
		areas[area.areaKey] = nil

		if next(areas) == nil then
			Registry.areasBySpace[space] = nil
		end

		notify(space, area.areaKey, nil)
	end
end

function Registry.allocateEntityEntryOrder()
	Registry._nextEntityEntryOrder = Registry._nextEntityEntryOrder + 1

	return Registry._nextEntityEntryOrder
end

function Registry.pickLatestAreaForEntity(space, actorId, entity, excludeArea)
	local areas = Registry.areasBySpace[space]

	if not areas or not entity then
		return
	end

	local picked, pickedOrder

	for _, area in pairs(areas) do
		if area ~= excludeArea and not area._destroying and area.localMembers and area.localMembers[actorId] == entity and area.memberEntryOrders and area.memberEntryOrders[actorId] ~= nil and type(area.getColdWindContext) == "function" then
			local context = area:getColdWindContext()

			if context ~= nil then
				local order = area.memberEntryOrders[actorId]

				if pickedOrder == nil or pickedOrder < order then
					picked, pickedOrder = area, order
				end
			end
		end
	end

	return picked
end

function Registry.getArea(space, sandboxId, levelItemId)
	local areas = Registry.areasBySpace[space]
	local area = areas and areas[AreaUtils.makeAreaKey(sandboxId, levelItemId)]

	if area and not area._destroying then
		return area
	end
end

function Registry.subscribe(space, sandboxId, levelItemId, observer)
	if not space or not observer then
		return
	end

	Registry.subscriptions[observer] = {
		space = space,
		areaKey = AreaUtils.makeAreaKey(sandboxId, levelItemId)
	}

	local area = Registry.getArea(space, sandboxId, levelItemId)

	observer:onColdWindPhaseChanged(area and area:getColdWindContext() or nil)
end

function Registry.unsubscribe(observer)
	Registry.subscriptions[observer] = nil
end

function Registry.notifyAreaChanged(area)
	local space = area.sandbox.space
	local areas = Registry.areasBySpace[space]

	if areas and areas[area.areaKey] == area then
		notify(space, area.areaKey, area:getColdWindContext())
	end
end

function Registry.clearSpace(space)
	local areas = Registry.areasBySpace[space]

	Registry.areasBySpace[space] = nil

	local observers = {}

	for observer, entry in pairs(Registry.subscriptions) do
		if entry.space == space then
			Registry.subscriptions[observer] = nil
			observers[#observers + 1] = observer
		end
	end

	if areas then
		for _, area in pairs(areas) do
			area:onRegionDetectionStopped()
		end
	end

	for _, observer in ipairs(observers) do
		observer:onColdWindPhaseChanged(nil)
	end
end

return Registry
