-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ecs\\EcsPrefabConfig.lua

local EcsPrefabConfig = {
	catalog = require("Common.Data.ECS.ecs_prefabs_data")
}

function EcsPrefabConfig.get(key)
	if EcsPrefabConfig.catalog.schemaVersion ~= 3 or type(key) ~= "number" or key <= 0 or key > 4294967295 or key ~= math.floor(key) then
		return nil
	end

	return EcsPrefabConfig.catalog.prefabs[key]
end

function EcsPrefabConfig.normalizeResourceId(value)
	if type(value) ~= "string" or value == "" then
		return nil
	end

	value = string.lower(value)

	if string.sub(value, 1, 1) ~= "$" then
		value = "$" .. value
	end

	if string.sub(value, -7) ~= ".prefab" then
		value = value .. ".prefab"
	end

	return value
end

function EcsPrefabConfig.keyForResource(resourceId)
	local catalog = EcsPrefabConfig.catalog
	local resource = EcsPrefabConfig.normalizeResourceId(resourceId)
	local key = resource and catalog.resources and catalog.resources[resource]

	if EcsPrefabConfig.get(key) then
		return key
	end
end

function EcsPrefabConfig.keyForConfig(config)
	if type(config) ~= "table" then
		return nil
	end

	return EcsPrefabConfig.keyForResource(config.prefabResID or config.resId or config.model)
end

function EcsPrefabConfig.keyForBinding(kind, configId)
	local bindings = EcsPrefabConfig.catalog.bindings
	local key = bindings and bindings[kind] and bindings[kind][configId]

	if EcsPrefabConfig.get(key) then
		return key
	end
end

function EcsPrefabConfig.createInfo(key, syncObject)
	if not EcsPrefabConfig.get(key) then
		return nil
	end

	return {
		key = key,
		syncObject = syncObject
	}
end

function EcsPrefabConfig.findComponent(key, kind, componentId)
	local config = EcsPrefabConfig.get(key)

	for _, part in ipairs(config and config.parts or {}) do
		if part.kind == kind and part.componentId == componentId then
			return part
		end
	end
end

function EcsPrefabConfig.findPart(key, kind, node, componentIndex)
	local config = EcsPrefabConfig.get(key)

	for _, part in ipairs(config and config.parts or {}) do
		if part.kind == kind and part.node == node and part.componentIndex == componentIndex then
			return part
		end
	end
end

return EcsPrefabConfig
