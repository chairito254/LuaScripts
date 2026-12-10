-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\NpcDuelPetRuleUtils.lua

local NoticeDef = require("Common.NoticeDef")
local PetData = require("Data.pet_data")
local ElementNameToId = require("Data.element_name_to_id")
local Utils = require("Common.Utils.Utils")
local NpcDuelPetRuleUtils = {}
local _elementIdByLowerName

function NpcDuelPetRuleUtils:normalizeValues(values)
	if not Utils.isTable(values) then
		return {
			values
		}
	end

	return values
end

function NpcDuelPetRuleUtils:resolveElementId(value)
	if type(value) == "number" then
		return value
	end

	if type(value) ~= "string" then
		return nil
	end

	if not _elementIdByLowerName then
		_elementIdByLowerName = {}

		for name, id in pairs(ElementNameToId) do
			if type(name) == "string" and name ~= "null" then
				_elementIdByLowerName[string.lower(name)] = tonumber(id) or 0
			end
		end
	end

	return _elementIdByLowerName[string.lower(value)]
end

function NpcDuelPetRuleUtils:parseRuleEntry(entry)
	if not Utils.isTable(entry) then
		return nil
	end

	local dimName = entry[1]

	if type(dimName) == "string" then
		return dimName, entry[2]
	end

	return nil
end

function NpcDuelPetRuleUtils:matchRuleDimension(templateId, petConfig, dimName, values)
	local matchers = {
		functionId = function(vals)
			return self:matchFunctionId(petConfig, vals)
		end,
		formId = function(vals)
			return self:matchNumberField(petConfig.formId, vals)
		end,
		stage = function(vals)
			return self:matchNumberField(petConfig.stage, vals)
		end,
		templateId = function(vals)
			return self:matchNumberField(templateId, vals)
		end,
		elementCount = function(vals)
			return self:matchNumberField(self:getPetElementCount(petConfig), vals)
		end,
		elementType = function(vals)
			return self:matchElementType(petConfig, vals)
		end
	}
	local matcher = matchers[dimName]

	if not matcher then
		return nil
	end

	return matcher(values)
end

function NpcDuelPetRuleUtils:matchFunctionId(petConfig, values)
	local petFunctionId = petConfig and petConfig.functionId

	if type(petFunctionId) ~= "string" then
		return false
	end

	for _, value in ipairs(self:normalizeValues(values)) do
		if type(value) == "string" and value == petFunctionId then
			return true
		end
	end

	return false
end

function NpcDuelPetRuleUtils:matchNumberField(petValue, values)
	local petNumber = tonumber(petValue)

	if not petNumber then
		return false
	end

	for _, value in ipairs(self:normalizeValues(values)) do
		if tonumber(value) == petNumber then
			return true
		end
	end

	return false
end

function NpcDuelPetRuleUtils:matchElementType(petConfig, values)
	local petElements = petConfig and petConfig.elementType

	if not Utils.isTable(petElements) then
		return false
	end

	for _, value in ipairs(self:normalizeValues(values)) do
		local elementId = self:resolveElementId(value)

		if elementId and petElements[tonumber(elementId)] then
			return true
		end
	end

	return false
end

function NpcDuelPetRuleUtils:getPetElementCount(petConfig)
	local petElements = petConfig and petConfig.elementType

	if not Utils.isTable(petElements) then
		return 0
	end

	local count = 0

	for _ in pairs(petElements) do
		count = count + 1
	end

	return count
end

function NpcDuelPetRuleUtils:isPetHitAnyRule(templateId, petConfig, rules, logger)
	for _, entry in ipairs(rules or {}) do
		local dimName, values = self:parseRuleEntry(entry)
		local hit = dimName and self:matchRuleDimension(templateId, petConfig, dimName, values)

		if hit == true then
			return true
		end

		if hit == nil and logger then
			logger:error("@npcduel pet battle rule unknown dimension dimName=%s entry=%s", tostring(dimName), tostring(entry))
		end
	end

	return false
end

function NpcDuelPetRuleUtils:isPetHitAllRules(templateId, petConfig, rules, logger)
	for _, entry in ipairs(rules or {}) do
		local dimName, values = self:parseRuleEntry(entry)
		local hit = dimName and self:matchRuleDimension(templateId, petConfig, dimName, values)

		if hit == false then
			return false
		end

		if hit == nil and logger then
			logger:error("@npcduel pet battle rule unknown dimension dimName=%s entry=%s", tostring(dimName), tostring(entry))
		end
	end

	return true
end

function NpcDuelPetRuleUtils:isPetAllowed(templateId, allowRules, banRules, logger)
	local petConfig = PetData[templateId]

	if not petConfig then
		return false
	end

	if self:isPetHitAnyRule(templateId, petConfig, banRules, logger) then
		return false
	end

	if not self:isPetHitAllRules(templateId, petConfig, allowRules, logger) then
		return false
	end

	return true
end

function NpcDuelPetRuleUtils:checkPetBattleRuleForNpcDuel(player, subNpcDuelConfig)
	local allowRules = subNpcDuelConfig and subNpcDuelConfig.petAllowRules or nil
	local banRules = subNpcDuelConfig and subNpcDuelConfig.petBanRules or nil

	if not allowRules and not banRules then
		return NoticeDef.SUCCESS
	end

	for _, petId in ipairs(player.petPrepareList or {}) do
		if petId and petId ~= "" then
			local petInfo = player:getPetInfo(petId)
			local templateId = petInfo and tonumber(petInfo.templateId) or nil

			if templateId and not self:isPetAllowed(templateId, allowRules, banRules, player.logger) then
				player.logger:info("@npcduel checkPetBattleRuleForNpcDuel failed, pet banned petId=%s templateId=%s npcDuelId=%s variantId=%s %s", tostring(petId), tostring(templateId), tostring(player.curNpcDuelId), tostring(player.curNpcDuelVariantId), player:repr())

				return NoticeDef.NpcDuel_PetBanned
			end
		end
	end

	return NoticeDef.SUCCESS
end

return NpcDuelPetRuleUtils
