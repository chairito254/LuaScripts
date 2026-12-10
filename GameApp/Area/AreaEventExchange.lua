-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Area\\AreaEventExchange.lua

local LuaCSharpArr = require("Utils.LuaCSharpArr")
local logger = require("Core.Log.LoggerManager").getLogger("AreaEventExchange")
local AreaEventExchange = {
	targets = {}
}

function AreaEventExchange.create(capacity)
	AreaEventExchange.capacity = capacity
	AreaEventExchange.array = LuaCSharpArr.New(1 + capacity * 3, 0)

	return AreaEventExchange.array:GetCSharpAccess()
end

function AreaEventExchange.register(target, entity)
	AreaEventExchange.targets[target] = entity
end

function AreaEventExchange.unregister(target)
	AreaEventExchange.targets[target] = nil
end

function AreaEventExchange.consume(count)
	assert(count >= 0 and count <= AreaEventExchange.capacity and count % 1 == 0, "Invalid area event count")

	local array = AreaEventExchange.array

	for i = 1, count do
		if AreaEventExchange.array ~= array then
			return
		end

		local slot = 2 + (i - 1) * 3
		local target, areaId, enter = array[slot], array[slot + 1], array[slot + 2]

		array[1] = i

		local entity = AreaEventExchange.targets[target]

		if entity then
			local method = enter == 1 and entity.enterArea or entity.exitArea
			local ok, err = pcall(method, entity, areaId)

			if not ok then
				logger:error("区域事件处理失败 target=%s areaId=%s: %s", target, areaId, tostring(err))
			end
		end
	end
end

function AreaEventExchange.destroy()
	local array = AreaEventExchange.array

	AreaEventExchange.array = nil
	AreaEventExchange.targets = {}

	if array then
		array:DestroyCSharpAccess()
	end
end

return AreaEventExchange
