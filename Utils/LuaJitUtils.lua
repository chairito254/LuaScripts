-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LuaJitUtils.lua

local ClientSwitch = require("Common.ClientSwitch")
local LuaJitUtils = {}

function LuaJitUtils.applyClientSwitch()
	if not UNITY_ANDROID then
		return false
	end

	local enabled = ClientSwitch.EnableLuaJit
	local status = LuaJitUtils.getLuaJitEnabled()

	if status ~= enabled then
		return LuaJitUtils.setLuaJitEnabled(enabled)
	end

	return true
end

function LuaJitUtils.getLuaJitEnabled()
	local jitLib = rawget(_G, "jit")
	local ok, enabled = pcall(jitLib.status)

	if not ok then
		return false
	end

	return enabled
end

function LuaJitUtils.setLuaJitEnabled(enabled)
	local jitLib = rawget(_G, "jit")
	local ok, actualEnabled = pcall(function()
		if enabled then
			jitLib.opt.start("maxtrace=12000", "maxmcode=40960")
			jitLib.on()
		else
			jitLib.off()
			jitLib.flush()
		end

		return jitLib.status()
	end)

	pg.global.ui.hudV2:showUIDAndVersion()

	return true
end

return LuaJitUtils
