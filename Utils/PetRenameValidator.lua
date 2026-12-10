-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PetRenameValidator.lua

local PetIntimacyUtils = require("Common.Utils.PetIntimacyUtils")
local FunctionEnum = require("Data.function_unlock_enum")
local PetRenameValidator = {}

function PetRenameValidator.canRenamePet(petId, intimacy)
	local petInfo = petId and pg.me:getPetInfo(petId)

	if petInfo and intimacy ~= nil then
		petInfo = {
			fetter = intimacy
		}
	end

	return petInfo ~= nil and PetIntimacyUtils.isFunctionUnlocked(petInfo, FunctionEnum.PETRENAME)
end

function PetRenameValidator.showRenameLockedTip()
	local _, levelData = PetIntimacyUtils.getFunctionUnlockLevelData(FunctionEnum.PETRENAME)

	pg.global.showBubbleMessageRaw(pg.getLocalizationText(levelData.unlockEventTip1))
end

function PetRenameValidator.tryShowRenamePet(showRenameCallback, petId)
	if not PetRenameValidator.canRenamePet(petId) then
		PetRenameValidator.showRenameLockedTip()

		return false
	end

	showRenameCallback()

	return true
end

return PetRenameValidator
