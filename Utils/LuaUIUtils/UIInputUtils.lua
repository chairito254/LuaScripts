-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LuaUIUtils\\UIInputUtils.lua

local logger = require("Core.Log.LoggerManager").getLogger("LuaUIUtils")
local TimerManager = require("Core.Timer.TimerManager")

return function(LuaUIUtils)
	function LuaUIUtils.loadGamepadProgress(owner, container, callback, canLoad)
		owner.gamepadProgressRequests = owner.gamepadProgressRequests or {}

		if not owner.gamepadProgressRequests[container] then
			owner.gamepadProgressRequests[container] = {
				callback = callback,
				canLoad = canLoad
			}
		end

		LuaUIUtils.refreshGamepadProgress(owner)
	end

	function LuaUIUtils.refreshGamepadProgress(owner)
		if not owner.view or not owner.gamepadProgressRequests then
			return
		end

		local isGamepad = pg.game.input:isUsingGamepad()

		for container, request in pairs(owner.gamepadProgressRequests) do
			local enabled = isGamepad and (not request.canLoad or request.canLoad(owner))

			container:SetActive(enabled)

			if enabled and not request.loaded and not request.loading then
				LuaUIUtils.requestGamepadProgress(owner, container, request)
			end
		end
	end

	function LuaUIUtils.requestGamepadProgress(owner, container, request)
		if container:CheckURLLoaded() then
			LuaUIUtils.onGamepadProgressLoaded(owner, container, request, container.content)

			return
		end

		request.loading = true

		container:LoadDefaultUrlManually(function(content)
			LuaUIUtils.onGamepadProgressLoaded(owner, container, request, content)
		end)
	end

	function LuaUIUtils.onGamepadProgressLoaded(owner, container, request, content)
		request.loading = false

		if not owner.view then
			return
		end

		if IsNil(content) then
			logger:error("Failed to load gamepad progress, component, url: ", owner.compName, container.defaultUrl)

			return
		end

		request.loaded = true

		container:SetActive(pg.game.input:isUsingGamepad() and (not request.canLoad or request.canLoad(owner)))

		local callback = request.callback

		request.callback = nil

		callback(content)
	end

	function LuaUIUtils.bindInputFieldGamepad(inputField, keyHotKeyContent, btnDeleteUButton)
		keyHotKeyContent.gameObject:SetActiveEx(false)

		function inputField.luaOnSelect()
			btnDeleteUButton:SetHotkeyForceHidden(false)
		end

		function inputField.luaOnDeSelect()
			btnDeleteUButton:SetHotkeyForceHidden(true)
		end

		function btnDeleteUButton.luaClick()
			local function refocusInputField()
				pg.global.navMgr:FocusItem(inputField)
				inputField:OnClickSimulate(true)
			end

			inputField.text = ""

			TimerManager.addNextFrameCb(refocusInputField)
		end

		btnDeleteUButton:SetActive(not string.isNilOrEmpty(inputField.text))
		btnDeleteUButton:SetHotkeyForceHidden(true)
	end
end
