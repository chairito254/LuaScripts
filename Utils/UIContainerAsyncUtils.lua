-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\UIContainerAsyncUtils.lua

local UIContainerAsyncUtils = {}
local refreshVersions = setmetatable({}, {
	__mode = "k"
})

function UIContainerAsyncUtils.load(container, url, isValid, onReady, onFailed)
	if IsNil(container) or not isValid() then
		return
	end

	local version = (refreshVersions[container] or 0) + 1

	refreshVersions[container] = version

	if container.forceSyncLoad then
		if NotNil(container.content) then
			container:DestroyContent()
		end

		container.forceSyncLoad = false
	end

	local callbackRan = false

	local function callback(content)
		callbackRan = true

		if IsNil(container) or refreshVersions[container] ~= version then
			return
		end

		if IsNil(content) or container.content ~= content then
			if onFailed and isValid() then
				onFailed()
			end

			return
		end

		if not isValid() then
			content.gameObject:SetActiveEx(false)

			return
		end

		onReady(content)
	end

	local ok, result

	if onFailed then
		if url == nil then
			ok, result = pcall(container.LoadDefaultUrlManually, container, callback)
		else
			ok, result = pcall(container.SetUrlWithCallback, container, url, callback)
		end

		if not ok then
			if not callbackRan and refreshVersions[container] == version and isValid() then
				onFailed()
			end

			error(result, 0)
		end
	elseif url == nil then
		container:LoadDefaultUrlManually(callback)
	else
		container:SetUrlWithCallback(url, callback)
	end
end

function UIContainerAsyncUtils.hide(container)
	if IsNil(container) then
		return
	end

	refreshVersions[container] = (refreshVersions[container] or 0) + 1

	if NotNil(container.content) then
		container.content.gameObject:SetActiveEx(false)
	elseif not container.forceSyncLoad then
		container:DestroyContent()
	end
end

return UIContainerAsyncUtils
