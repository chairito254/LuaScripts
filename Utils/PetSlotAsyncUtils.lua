-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PetSlotAsyncUtils.lua

local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local PetSlotAsyncUtils = {}
local pending = setmetatable({}, {
	__mode = "k"
})

function PetSlotAsyncUtils.isPending(container)
	return pending[container] ~= nil
end

function PetSlotAsyncUtils.cancel(containers)
	for _, container in pairs(containers or {}) do
		if pending[container] then
			pending[container] = nil

			if NotNil(container) then
				container:DestroyContent()
			end
		end
	end
end

function PetSlotAsyncUtils.load(container, url, isCurrent, onReady, onFailed)
	if IsNil(container) or not isCurrent() then
		return
	end

	local request = pending[container]

	if request and request.url == url then
		request.isCurrent, request.onReady, request.onFailed = isCurrent, onReady, onFailed

		return
	end

	if not request and not container.forceSyncLoad and container:CheckURLLoaded(url) then
		onReady(container.content)

		return
	end

	request = {
		url = url,
		isCurrent = isCurrent,
		onReady = onReady,
		onFailed = onFailed
	}
	pending[container] = request

	UIContainerAsyncUtils.load(container, url, function()
		return pending[container] == request
	end, function(content)
		pending[container] = nil

		if not request.isCurrent() then
			container:DestroyContent()

			return
		end

		request.onReady(content)
	end, function()
		pending[container] = nil

		if request.onFailed and request.isCurrent() then
			request.onFailed()
		end
	end)
end

return PetSlotAsyncUtils
