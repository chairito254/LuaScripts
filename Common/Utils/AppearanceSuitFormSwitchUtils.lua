-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AppearanceSuitFormSwitchUtils.lua

local AppearanceSuitFormSwitchUtils = {}

function AppearanceSuitFormSwitchUtils.isEnabled(switches, suitId)
	if not switches then
		return true
	end

	local enabled = switches[tostring(suitId)]

	if enabled ~= nil then
		return enabled
	end

	return switches.defaultEnabled ~= false
end

return AppearanceSuitFormSwitchUtils
