-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PetAccessoryConfigUtils.lua

local TimerManager = require("Core.Timer.TimerManager")
local LoggerManager = require("Core.Log.LoggerManager")
local logger = LoggerManager.getLogger("PetAccessoryConfigUtils")
local PetAccessoryConfigUtils = {}
local pending = {}
local timerId

local function invoke(callback)
	local ok, result = xpcall(callback, debug.traceback)

	if not ok then
		logger:error("Pet accessory config callback failed: ", result)
	end

	return ok and result
end

local function stopWhenEmpty()
	if next(pending) == nil and timerId then
		TimerManager.removeTimer(timerId)

		timerId = nil
	end
end

function PetAccessoryConfigUtils.cancel(owner, key)
	local requests = pending[owner]

	if requests then
		if key == nil then
			pending[owner] = nil
		else
			requests[key] = nil

			if next(requests) == nil then
				pending[owner] = nil
			end
		end
	end

	stopWhenEmpty()
end

function PetAccessoryConfigUtils.finishPending(owner, key)
	local request = pending[owner] and pending[owner][key]

	if request and pgUtils.EnsurePetAccessoryConfigLoaded() then
		PetAccessoryConfigUtils.cancel(owner, key)

		if invoke(request.isValid) then
			invoke(request.callback)
		end
	end
end

local function flush()
	local ready = pgUtils.EnsurePetAccessoryConfigLoaded()
	local batch = {}

	for owner, requests in pairs(pending) do
		for key, request in pairs(requests) do
			batch[#batch + 1] = {
				owner = owner,
				key = key,
				request = request
			}
		end
	end

	for _, item in ipairs(batch) do
		local requests = pending[item.owner]

		if requests and requests[item.key] == item.request then
			local valid = invoke(item.request.isValid)

			if ready or not valid then
				PetAccessoryConfigUtils.cancel(item.owner, item.key)

				if ready and valid then
					invoke(item.request.callback)
				end
			end
		end
	end
end

function PetAccessoryConfigUtils.defer(owner, key, callback, isValid)
	PetAccessoryConfigUtils.cancel(owner, key)

	if pgUtils.EnsurePetAccessoryConfigLoaded() then
		return false
	end

	local requests = pending[owner] or {}

	pending[owner] = requests
	requests[key] = {
		callback = callback,
		isValid = isValid
	}

	if not timerId then
		timerId = TimerManager.addRepeatTimer(0, flush)
	end

	return true
end

return PetAccessoryConfigUtils
