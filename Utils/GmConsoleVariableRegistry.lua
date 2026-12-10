-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\GmConsoleVariableRegistry.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local LoggerManager = require("Core.Log.LoggerManager")
local TimerManager = require("Core.Timer.TimerManager")
local json = require("json")
local GmMapFogUtils = require("Utils.GmMapFogUtils")
local logger = LoggerManager.getLogger("GmConsoleVariableRegistry")
local Manager = CS.FunPlus.WorldX.DebugTools.XConsoleVariableManager
local Registry = {
	initialized = false,
	variables = {},
	registeredNames = {},
	registeredEndpoints = {}
}

local function safeCall(defaultValue, func, ...)
	if func == nil then
		return defaultValue
	end

	local ok, value = pcall(func, ...)

	if not ok then
		logger:error("GM ConsoleVariable callback failed: %s", tostring(value))

		return defaultValue
	end

	if value == nil then
		return defaultValue
	end

	return value
end

local function parseBoolean(value)
	if type(value) == "boolean" then
		return value
	end

	if type(value) == "number" then
		return value ~= 0
	end

	value = string.lower(tostring(value or ""))

	return value == "1" or value == "true" or value == "on" or value == "yes"
end

local function convertValue(value, paramType, defaultValue)
	if value == nil or value == "" then
		value = defaultValue
	end

	if paramType == "number" then
		return tonumber(value)
	end

	if paramType == "boolean" then
		return parseBoolean(value)
	end

	if value == nil then
		return ""
	end

	return tostring(value)
end

local function decodePayload(rawValue)
	if type(rawValue) ~= "string" or rawValue == "" then
		return rawValue
	end

	local first = string.sub(rawValue, 1, 1)

	if first ~= "{" and first ~= "[" then
		return rawValue
	end

	local ok, value = pcall(json.decode, rawValue)

	if ok then
		return value
	end

	logger:error("Invalid GM ConsoleVariable JSON: %s", rawValue)

	return rawValue
end

local function getPayloadValue(payload, param, index)
	if type(payload) ~= "table" then
		return index == 1 and payload or nil
	end

	if payload[index] ~= nil then
		return payload[index]
	end

	local key = param.cvarKey or param.saveKey

	if key and payload[key] ~= nil then
		return payload[key]
	end

	key = param.name or param.label

	if key and payload[key] ~= nil then
		return payload[key]
	end

	return nil
end

local function buildInputs(item, rawValue)
	local payload = decodePayload(rawValue)
	local params = item.subItems or {}
	local inputs = {}

	if #params == 0 then
		inputs[0] = convertValue(payload, item.paramType, item.defaultValue)

		return inputs
	end

	if type(payload) == "table" and payload.params ~= nil then
		payload = payload.params
	end

	for index, param in ipairs(params) do
		local value = getPayloadValue(payload, param, index)

		inputs[index - 1] = convertValue(value, param.paramType, param.defaultValue)
	end

	return inputs
end

local StyleRules = {
	["1:1"] = "choice",
	["1:0"] = "bool",
	["0"] = "scalar",
	["7"] = "scalar",
	["6"] = "slider",
	["4"] = "choice_with_params",
	["3"] = "input",
	["2"] = "input",
	["1:2"] = "action"
}
local BoolCompatibleStyles = {
	[0] = true,
	true,
	true
}
local ExcludedFunctions = {
	execGmCmd = true,
	execGmCmd2 = true
}

local function snakeCase(value)
	value = tostring(value or "")
	value = string.gsub(value, "([a-z0-9])([A-Z])", "%1_%2")
	value = string.gsub(value, "[^%w]+", "_")
	value = string.gsub(value, "_+", "_")
	value = string.gsub(value, "^_", "")
	value = string.gsub(value, "_$", "")

	return string.lower(value)
end

local function resolveKind(item)
	if item.cvarKind ~= nil then
		return item.cvarKind
	end

	if item.checkFunc and BoolCompatibleStyles[item.style] then
		return "bool"
	end

	local styleKey = tostring(item.style)

	if item.style == 1 then
		styleKey = styleKey .. ":" .. tostring(item.subStyle)
	end

	return StyleRules[styleKey] or item.func and "input" or nil
end

local function buildVariableName(item, namespace, funcName)
	if item.cvarName then
		return item.cvarName
	end

	local name = (item.cvarNamespace or namespace) .. "." .. snakeCase(funcName)

	if item.funcParam ~= nil then
		name = name .. "." .. snakeCase(item.funcParam)
	end

	return name
end

local function resolveHelp(item, funcName)
	local help = tostring(item.cvarHelp or item.label or funcName)

	if pg == nil or pg.getGameString == nil then
		return help
	end

	return tostring(safeCall(help, pg.getGameString, help))
end

local function describeItem(gm, item, namespace)
	local funcName = item.consoleFunc or item.func or item.fun

	if funcName == "emptyFunc" then
		return {
			kind = "container",
			item = item
		}
	end

	if funcName == nil or funcName == "" or ExcludedFunctions[funcName] then
		return {
			kind = "excluded",
			item = item,
			funcName = funcName
		}
	end

	return {
		item = item,
		kind = resolveKind(item),
		funcName = funcName,
		endpoint = tostring(funcName) .. "|" .. tostring(item.funcParam or ""),
		name = buildVariableName(item, namespace, funcName),
		help = resolveHelp(item, funcName),
		execute = gm[funcName],
		read = item.checkFunc and gm[item.checkFunc] or nil,
		readValue = item.getValueFunc and gm[item.getValueFunc] or nil,
		readSelection = item.selectedFun and gm[item.selectedFun] or nil,
		loadOptions = item.dataFunc and gm[item.dataFunc] or nil
	}
end

local KindsRequiringOptions = {
	choice = true,
	choice_with_params = true
}

local function validateDescriptor(descriptor)
	if descriptor.execute == nil then
		return false, string.format("GM ConsoleVariable function is missing: %s", tostring(descriptor.funcName))
	end

	if KindsRequiringOptions[descriptor.kind] and descriptor.loadOptions == nil then
		return false, string.format("GM ConsoleVariable data function is missing: %s (%s)", tostring(descriptor.item.dataFunc), tostring(descriptor.funcName))
	end

	if descriptor.kind == nil then
		return false, string.format("Unsupported GM ConsoleVariable item: %s (%s)", descriptor.help, tostring(descriptor.funcName))
	end

	return true
end

local function resolveOptions(descriptor)
	return safeCall({}, descriptor.loadOptions)
end

local function findOption(options, rawValue)
	local expected = tostring(rawValue or "")

	for index, option in ipairs(options) do
		if tostring(option.value) == expected or tostring(option.id) == expected or tostring(option.label) == expected or tostring(index - 1) == expected then
			return option
		end
	end

	return nil
end

local function optionValue(option, fallback)
	return tostring(option.value or option.id or option.label or fallback or "")
end

local function hasDependencies(descriptor)
	for _, path in ipairs(descriptor.item.cvarRequires or EMPTY_TABLE) do
		local dependency = pg

		for field in string.gmatch(path, "[^.]+") do
			dependency = dependency[field]

			if IsNil(dependency) then
				return false
			end
		end
	end

	return true
end

local function bindBool(context, descriptor)
	local cachedValue = false

	return Manager.RegisterBoolRef(context.owner, descriptor.name, function()
		if hasDependencies(descriptor) then
			cachedValue = safeCall(cachedValue, descriptor.read)
		end

		return cachedValue
	end, function(value)
		if not hasDependencies(descriptor) then
			return
		end

		cachedValue = value

		safeCall(nil, descriptor.execute, value)
	end, descriptor.help)
end

local function bindSlider(context, descriptor)
	local item = descriptor.item
	local cachedValue = tonumber(item.defaultValue) or tonumber(item.minValue) or 0

	local function getValue()
		if hasDependencies(descriptor) then
			cachedValue = tonumber(safeCall(cachedValue, descriptor.readValue, item.funcParam)) or cachedValue
		end

		return cachedValue
	end

	local function setValue(value)
		if not hasDependencies(descriptor) then
			return
		end

		cachedValue = value

		safeCall(nil, descriptor.execute, value, item.funcParam)
	end

	if tonumber(item.step) == 1 then
		return Manager.RegisterIntRef(context.owner, descriptor.name, getValue, setValue, descriptor.help)
	end

	return Manager.RegisterFloatRef(context.owner, descriptor.name, getValue, setValue, descriptor.help)
end

local function bindChoice(context, descriptor)
	local cachedValue = ""

	local function getValue(_)
		if descriptor.readSelection and hasDependencies(descriptor) then
			local selectedIndex = tonumber(safeCall(-1, descriptor.readSelection))
			local option = selectedIndex and resolveOptions(descriptor)[selectedIndex + 1]

			if option then
				cachedValue = optionValue(option)
			end
		end

		return cachedValue
	end

	local function setValue(value)
		if not hasDependencies(descriptor) then
			return
		end

		local option = findOption(resolveOptions(descriptor), value)

		if option == nil then
			logger:error("GM ConsoleVariable %s cannot resolve option: %s", descriptor.name, tostring(value))

			return
		end

		cachedValue = optionValue(option, value)

		safeCall(nil, descriptor.execute, option)
	end

	return Manager.RegisterStringRef(context.owner, descriptor.name, getValue, setValue, descriptor.help)
end

local function bindAction(context, descriptor)
	local cachedValue = ""

	return Manager.RegisterStringRef(context.owner, descriptor.name, function(_)
		return cachedValue
	end, function(value)
		cachedValue = value

		safeCall(nil, descriptor.execute)
	end, descriptor.help .. "; write any value to execute")
end

local function bindInput(context, descriptor)
	local cachedValue = tostring(descriptor.item.defaultValue or "")

	return Manager.RegisterStringRef(context.owner, descriptor.name, function(_)
		return cachedValue
	end, function(value)
		cachedValue = value

		safeCall(nil, descriptor.execute, buildInputs(descriptor.item, value))
	end, descriptor.help .. "; value or JSON payload")
end

local function bindScalar(context, descriptor)
	local item = descriptor.item
	local cachedValue = tostring(item.defaultValue or "")

	return Manager.RegisterStringRef(context.owner, descriptor.name, function(_)
		return cachedValue
	end, function(value)
		cachedValue = value

		safeCall(nil, descriptor.execute, convertValue(value, item.paramType, item.defaultValue))
	end, descriptor.help .. "; scalar value")
end

local function bindChoiceWithParams(context, descriptor)
	local cachedValue = ""

	return Manager.RegisterStringRef(context.owner, descriptor.name, function(_)
		return cachedValue
	end, function(value)
		cachedValue = value

		local payload = decodePayload(value)
		local selectedValue = type(payload) == "table" and (payload.value or payload.id or payload.selection) or payload
		local option = findOption(resolveOptions(descriptor), selectedValue)

		if option == nil then
			logger:error("GM ConsoleVariable %s cannot resolve list item: %s", descriptor.name, tostring(selectedValue))

			return
		end

		safeCall(nil, descriptor.execute, option, buildInputs(descriptor.item, payload))
	end, descriptor.help .. "; scalar selection or JSON {\"value\":...,\"params\":[...]}")
end

local Binders = {
	bool = bindBool,
	slider = bindSlider,
	choice = bindChoice,
	action = bindAction,
	input = bindInput,
	scalar = bindScalar,
	choice_with_params = bindChoiceWithParams
}
local registerItem

local function registerChildren(context, item, namespace, counters)
	for _, subItem in ipairs(item.subItems or EMPTY_TABLE) do
		if subItem.func or subItem.fun or subItem.consoleFunc then
			registerItem(context, subItem, namespace, counters)
		end
	end
end

function registerItem(context, item, namespace, counters)
	local descriptor = describeItem(context.gm, item, namespace)

	if descriptor.kind == "excluded" then
		counters.skipped = counters.skipped + 1

		return
	end

	if descriptor.kind == "container" then
		registerChildren(context, item, namespace, counters)

		return
	end

	if Registry.registeredEndpoints[descriptor.endpoint] or Registry.registeredNames[descriptor.name] then
		counters.duplicates = counters.duplicates + 1

		return
	end

	local valid, validationError = validateDescriptor(descriptor)

	if not valid then
		counters.failed = counters.failed + 1

		logger:error("%s", validationError)

		return
	end

	local binder = Binders[descriptor.kind]

	if binder == nil then
		counters.failed = counters.failed + 1

		logger:error("Unsupported GM ConsoleVariable kind: %s (%s)", tostring(descriptor.kind), descriptor.name)

		return
	end

	local variable = binder(context, descriptor)

	if variable == nil then
		counters.failed = counters.failed + 1

		logger:error("GM ConsoleVariable registration returned nil: %s (%s)", descriptor.name, descriptor.kind)

		return
	end

	Registry.variables[#Registry.variables + 1] = variable
	Registry.registeredNames[descriptor.name] = true
	Registry.registeredEndpoints[descriptor.endpoint] = true
	counters.registered = counters.registered + 1

	registerChildren(context, item, namespace, counters)
end

local function newCounters()
	return {
		skipped = 0,
		failed = 0,
		registered = 0,
		duplicates = 0
	}
end

local function registerGroups(gm, owner, counters)
	local context = {
		gm = gm,
		owner = owner
	}

	for index = 3, #gm.gmFuncMap do
		local group = gm.gmFuncMap[index]

		if group.isServerGm then
			counters.skipped = counters.skipped + #(group.funcList or {})
		else
			local namespace = group.cvarNamespace or "gm.client"

			for _, item in ipairs(group.funcList or EMPTY_TABLE) do
				registerItem(context, item, namespace, counters)
			end
		end
	end
end

function Registry.dispose()
	GmMapFogUtils.dispose()

	if Registry.retryTimerId ~= nil then
		TimerManager.removeTimer(Registry.retryTimerId)

		Registry.retryTimerId = nil
	end

	for _, variable in ipairs(Registry.variables) do
		pcall(function()
			variable:Dispose()
		end)
	end

	Registry.variables = {}
	Registry.registeredNames = {}
	Registry.registeredEndpoints = {}
	Registry.initialized = false
end

function Registry.init(gm)
	Registry.dispose()
	GmMapFogUtils.start()

	local counters = newCounters()

	if Manager == nil or Manager.GetGlobalOwner == nil then
		counters.failed = 1

		logger:error("XConsoleVariableManager is unavailable; regenerate Lua bindings")

		return counters
	end

	registerGroups(gm, Manager.GetGlobalOwner(), counters)

	Registry.initialized = true

	logger:info("GM ConsoleVariable registration: registered=%d duplicate=%d skipped=%d failed=%d", counters.registered, counters.duplicates, counters.skipped, counters.failed)

	return counters
end

function Registry.start(gm)
	local renderReady = gm.handleRenderSetting()
	local counters = Registry.init(gm)

	if renderReady then
		return counters
	end

	Registry.retryTimerId = TimerManager.addRepeatTimer(1, function()
		if gm.handleRenderSetting() then
			Registry.init(gm)
		end
	end)

	return counters
end

return Registry
