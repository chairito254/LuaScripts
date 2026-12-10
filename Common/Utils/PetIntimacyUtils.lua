-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\PetIntimacyUtils.lua

local PetIntimacyLevelData = require("Data.pet_intimacy_level_data")
local PetIntimacyUtils = {}

function PetIntimacyUtils.getPetIntimacy(petInfo)
	return petInfo and petInfo.fetter or nil
end

function PetIntimacyUtils.syncLiveIntimacy(petInfo)
	local livePet = pg.me:getPetInfo(petInfo.id)

	if livePet then
		petInfo.fetter = livePet.fetter
	end
end

function PetIntimacyUtils.getSourceValue(rootMap, petId, sourceId)
	local sourceMap = rootMap and rootMap[petId]

	return sourceMap and (sourceMap[sourceId] or 0) or 0
end

function PetIntimacyUtils.getLevelByIntimacy(intimacy)
	intimacy = math.max(intimacy or 0, 0)

	local levelId = 0

	for id, data in ipairs(PetIntimacyLevelData) do
		if intimacy >= data.intimacy then
			levelId = id
		else
			break
		end
	end

	return levelId
end

function PetIntimacyUtils.getProgressInfo(petInfo)
	local intimacy = math.max(petInfo and petInfo.fetter or 0, 0)
	local levelId = PetIntimacyUtils.getLevelByIntimacy(intimacy)
	local levelData = PetIntimacyLevelData[levelId]
	local nextLevelData = PetIntimacyLevelData[levelId + 1]
	local nextLevelId = nextLevelData and levelId + 1
	local currentThreshold = levelData and levelData.intimacy or 0
	local nextThreshold = nextLevelData and nextLevelData.intimacy
	local progress = levelData and 1 or 0

	if nextThreshold then
		local range = nextThreshold - currentThreshold

		progress = range > 0 and (intimacy - currentThreshold) / range or 1
		progress = math.max(0, math.min(progress, 1))
	end

	return {
		intimacy = intimacy,
		levelId = levelId,
		levelData = levelData,
		nextLevelId = nextLevelId,
		nextLevelData = nextLevelData,
		currentThreshold = currentThreshold,
		nextThreshold = nextThreshold,
		progress = progress
	}
end

function PetIntimacyUtils.getFunctionUnlockLevelData(functionId)
	if not functionId then
		return nil
	end

	for levelId, levelData in ipairs(PetIntimacyLevelData) do
		local eventParams = levelData.unlockEventParams1

		if levelData.unlockEvent1 == "setFunctionUnlock" and eventParams and eventParams[1] == functionId and eventParams[2] == 1 then
			return levelId, levelData
		end
	end

	return nil
end

function PetIntimacyUtils.isFunctionUnlocked(petInfo, functionId)
	if not petInfo or not functionId then
		return false
	end

	local intimacy = math.max(petInfo.fetter or 0, 0)

	for _, levelData in ipairs(PetIntimacyLevelData) do
		if intimacy < levelData.intimacy then
			return false
		end

		local eventParams = levelData.unlockEventParams1

		if levelData.unlockEvent1 == "setFunctionUnlock" and eventParams and eventParams[1] == functionId and eventParams[2] == 1 then
			return true
		end
	end

	return false
end

return PetIntimacyUtils
