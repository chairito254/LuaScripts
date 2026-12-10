-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Tips\\Component\\LegacyPopupLoad.lua

local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local LegacyPopupLoad = {}

function LegacyPopupLoad.isCurrent(component, request)
	local ctrl = component.ctrl
	local view = component.view

	return request ~= nil and component.popupRequest == request and ctrl ~= nil and view ~= nil and ctrl.view == view and not view._destroyed and not ctrl:checkUIClosing()
end

function LegacyPopupLoad.present(component, content)
	local request = component.popupRequest

	if not LegacyPopupLoad.isCurrent(component, request) then
		return
	end

	if component.popupContent ~= content then
		component:registerObjectInner()

		component.popupContent = content
	end

	request.present(request)
end

function LegacyPopupLoad.open(component, present)
	local container = component.container

	if IsNil(container) then
		return
	end

	local request = {
		present = present
	}

	component.popupRequest = request

	if not LegacyPopupLoad.isCurrent(component, request) then
		component.popupRequest = nil

		return
	end

	if component.popupLoading then
		return
	end

	if container:CheckURLLoaded() then
		LegacyPopupLoad.present(component, container.content)

		return
	end

	component.popupLoading = request

	UIContainerAsyncUtils.load(container, nil, function()
		return component.popupLoading == request and component.container == container
	end, function(content)
		component.popupLoading = nil

		LegacyPopupLoad.present(component, content)
	end, function()
		component.popupLoading = nil
		component.popupRequest = nil
	end)
end

function LegacyPopupLoad.cancel(component)
	component.popupRequest = nil

	if component.popupLoading then
		component.popupLoading = nil

		local container = component.container

		if NotNil(container) then
			container:DestroyContent()
		end
	end
end

return LegacyPopupLoad
