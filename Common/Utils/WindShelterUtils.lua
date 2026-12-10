-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\WindShelterUtils.lua

local WindShelterUtils = {}

function WindShelterUtils.setShelterSource(entity, sourceId, enabled)
	if not entity or type(sourceId) ~= "string" or sourceId == "" then
		return
	end

	enabled = enabled == true

	if enabled then
		if entity.destroyed then
			return
		end

		entity.windShelterSources = entity.windShelterSources or {}
		entity.windShelterSources[sourceId] = true
	elseif entity.windShelterSources then
		entity.windShelterSources[sourceId] = nil

		if next(entity.windShelterSources) == nil then
			entity.windShelterSources = nil
		end
	end

	if type(entity.setColdWindShelterImmune) == "function" then
		entity:setColdWindShelterImmune(sourceId, enabled)
	end
end

function WindShelterUtils.isSheltered(entity)
	return entity ~= nil and entity.windShelterSources ~= nil and next(entity.windShelterSources) ~= nil
end

return WindShelterUtils
