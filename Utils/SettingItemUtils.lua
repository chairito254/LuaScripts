-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\SettingItemUtils.lua

local SettingItemRules = require("Const.SettingItemRules")
local SettingItemUtils = {}

function SettingItemUtils.getParentFuncType(funcType)
	local rule = SettingItemRules[funcType]

	return rule and rule.parentFuncType
end

function SettingItemUtils.getVisibilityState()
	local state = {}
	local parentValues = {}

	for funcType, rule in pairs(SettingItemRules) do
		if rule.parentFuncType then
			local condition = rule.visibleWhen
			local visible = condition == nil
			local parentRule = SettingItemRules[rule.parentFuncType]

			if condition ~= nil and parentRule and parentRule.getValue then
				local parentValue = parentValues[rule.parentFuncType]

				if not parentValue then
					parentValue = {
						value = parentRule.getValue()
					}
					parentValues[rule.parentFuncType] = parentValue
				end

				if type(condition) == "function" then
					visible = not not condition(parentValue.value)
				else
					visible = parentValue.value == condition
				end
			end

			state[funcType] = visible
		end
	end

	return state
end

function SettingItemUtils.hasVisibilityChanged(previous, current)
	if not previous then
		return true
	end

	for funcType, visible in pairs(current) do
		if previous[funcType] ~= visible then
			return true
		end
	end

	for funcType in pairs(previous) do
		if current[funcType] == nil then
			return true
		end
	end

	return false
end

function SettingItemUtils.getVisibleItems(items, visibility, settingInfo2Id)
	local roots, children, indices = {}, {}, {}

	for index, item in ipairs(items) do
		indices[item] = index

		local parent = item.info and SettingItemUtils.getParentFuncType(item.info.funcType)

		if parent then
			children[parent] = children[parent] or {}

			table.insert(children[parent], item)
		else
			table.insert(roots, item)
		end
	end

	for _, siblings in pairs(children) do
		table.sort(siblings, function(a, b)
			local aOrder, bOrder = a.info.order or 10000, b.info.order or 10000

			if aOrder ~= bOrder then
				return aOrder < bOrder
			end

			local aId = settingInfo2Id and settingInfo2Id[a.info] or math.huge
			local bId = settingInfo2Id and settingInfo2Id[b.info] or math.huge

			if aId ~= bId then
				return aId < bId
			end

			return indices[a] < indices[b]
		end)
	end

	local visibleItems = {}

	local function appendItem(item)
		table.insert(visibleItems, item)

		local funcType = item.info and item.info.funcType

		for _, child in ipairs(children[funcType] or {}) do
			if visibility[child.info.funcType] then
				appendItem(child)
			end
		end
	end

	for _, item in ipairs(roots) do
		appendItem(item)
	end

	return visibleItems
end

function SettingItemUtils.formatValue(funcType, value)
	local rule = SettingItemRules[funcType]

	return tostring(value) .. (rule and rule.valueSuffix or "")
end

function SettingItemUtils.hasChanges(tab)
	for _, rule in pairs(SettingItemRules) do
		if rule.tab == tab and rule.hasChanges and rule.hasChanges() then
			return true
		end
	end

	return false
end

return SettingItemUtils
