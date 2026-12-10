-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\BILoggerTableKeyStringify.lua

local function stringifyKeys(value)
	if type(value) ~= "table" then
		return value
	end

	local result = {}

	if #value > 0 then
		for index, item in ipairs(value) do
			result[index] = stringifyKeys(item)
		end
	else
		for key, item in pairs(value) do
			if type(key) == "number" then
				key = tostring(key)
			elseif tonumber(key) and tonumber(key) == math.floor(tonumber(key)) then
				key = tostring(math.floor(tonumber(key)))
			end

			result[key] = item
		end
	end

	return result
end

return stringifyKeys
