-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ecs\\EcsMaterialConfig.lua

local EcsConfigData = require("Common.Data.ECS.ecs_config_data")
local EcsMaterialConfig = {}

EcsMaterialConfig.elementConfigs = {
	{
		"flammableId",
		"flammableConfigs"
	},
	{
		"wettableId",
		"wettableConfigs"
	},
	{
		"freezableId",
		"freezableConfigs"
	},
	{
		"conductiveId",
		"conductiveConfigs"
	},
	{
		"soilConfigId",
		"soilConfigs"
	}
}

function EcsMaterialConfig.threshold(materialId, state, index)
	local field = EcsMaterialConfig.elementConfigs[index]
	local tables = EcsConfigData.tables
	local material = tables.materialConfigs[materialId]

	if not field or not material then
		return 0
	end

	local id = 0

	for _, condition in ipairs(material.conditions) do
		if bit.band(condition.state, state) == condition.state then
			local override = condition.compCollection[field[1]]

			if override and override ~= 0 then
				id = override
			end
		end
	end

	local config = tables[field[2]][id]

	return config and config.threshold or 0
end

return EcsMaterialConfig
