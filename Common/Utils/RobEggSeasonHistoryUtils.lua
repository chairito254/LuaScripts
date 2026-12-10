-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\RobEggSeasonHistoryUtils.lua

local json = require("json")
local RobEggSeasonHistoryUtils = {}
local SEASON_FIELDS = {
	{
		"rob_egg_cnt",
		"participationCount",
		"count"
	},
	{
		"rob_egg_evacuate_cnt",
		"evacuationCount",
		"count"
	},
	{
		"rob_egg_evacuate_ratio",
		"evacuationRatio",
		"ratio"
	},
	{
		"total_profit",
		"totalProfit",
		"number"
	},
	{
		"grade_ratio",
		"gradeRatio",
		"ratio"
	}
}
local PET_FIELDS = {
	{
		"report_count",
		"reportCount",
		"count"
	},
	{
		"report_success_count",
		"reportSuccessCount",
		"count"
	},
	{
		"rate",
		"rate",
		"ratio"
	},
	{
		"total_profit",
		"totalProfit",
		"number"
	}
}
local MERGED_PVP_FIELDS = {
	{
		"pvp_report_count",
		"reportCount",
		"count"
	},
	{
		"pvp_success_count",
		"reportSuccessCount",
		"count"
	},
	{
		"pvp_rate",
		"rate",
		"ratio"
	}
}
local MERGED_PVE_FIELDS = {
	{
		"pve_report_count",
		"reportCount",
		"count"
	},
	{
		"pve_success_count",
		"reportSuccessCount",
		"count"
	},
	{
		"pve_rate",
		"rate",
		"ratio"
	},
	{
		"pve_total_profit",
		"totalProfit",
		"number"
	}
}

local function problem(code, field)
	return {
		code = code,
		field = field
	}
end

local function isFinite(value)
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function isCount(value)
	return isFinite(value) and value >= 0 and value == math.floor(value)
end

local function readMetrics(source, fields, defaultZero)
	local result = {}

	for _, spec in ipairs(fields) do
		local value = source[spec[1]]
		local kind = spec[3]

		if value == nil and defaultZero and kind ~= "ratio" then
			value = 0
		end

		if isFinite(value) and (kind ~= "count" or isCount(value)) and (kind ~= "ratio" or value >= 0 and value <= 1) then
			result[spec[2]] = value
		end
	end

	return result
end

local function readPetMetrics(source, fields, participationField)
	local stats = readMetrics(source, fields, source[participationField] == 0)

	if stats.reportSuccessCount ~= nil and stats.reportCount ~= nil and stats.reportSuccessCount > stats.reportCount then
		stats.reportSuccessCount = nil
	end

	return stats
end

local function arrayLength(value)
	if type(value) ~= "table" then
		return
	end

	local count, maximum = 0, 0

	for key in pairs(value) do
		if not isCount(key) or key == 0 then
			return
		end

		count = count + 1
		maximum = math.max(maximum, key)
	end

	if count == maximum then
		return count
	end
end

local function hasLossyArraySyntax(text)
	local depth, inString, escaped, previous = 0, false, false

	for index = 1, #text do
		local char = string.sub(text, index, index)

		if inString then
			if escaped then
				escaped = false
			elseif char == "\\" then
				escaped = true
			elseif char == "\"" then
				inString = false
				previous = char
			end
		elseif char == "\"" then
			inString = true
		elseif char == "[" or char == "{" then
			depth = depth + 1
			previous = char
		elseif char == "]" or char == "}" then
			if previous == "," then
				return true
			end

			depth = depth - 1
			previous = char
		elseif not string.match(char, "%s") then
			if depth == 1 and string.sub(text, index, index + 3) == "null" then
				return true
			end

			previous = char
		end
	end

	return false
end

RobEggSeasonHistoryUtils.hasLossyArraySyntax = hasLossyArraySyntax

local function normalizePets(value, field)
	if value == nil then
		return
	end

	if type(value) == "string" then
		if not string.match(value, "^%s*%[") or hasLossyArraySyntax(value) then
			return nil, problem("invalid_pet_list", field)
		end

		local ok, decoded = pcall(json.decode, value)

		if not ok then
			return nil, problem("invalid_json", field)
		end

		value = decoded
	end

	local length = arrayLength(value)

	if length == nil then
		return nil, problem("invalid_pet_list", field)
	end

	local result, seen, order = {}, {}, {}

	for index = 1, length do
		local source = value[index]
		local prefix = string.format("%s[%d].", field, index)

		if type(source) ~= "table" then
			return nil, problem("invalid_pet", field .. "[" .. index .. "]")
		end

		local petId = source.pet_id
		local templateId = field == "first_5_pet_pvp" and isCount(petId) and petId > 0 and petId or nil

		if not templateId and (type(petId) ~= "string" or petId == "") then
			return nil, problem("invalid_pet_id", prefix .. "pet_id")
		end

		if seen[petId] then
			return nil, problem("duplicate_pet_id", prefix .. "pet_id")
		end

		if not isCount(source.ranked) or source.ranked == 0 then
			return nil, problem("invalid_pet_rank", prefix .. "ranked")
		end

		local pet

		if templateId then
			pet = {
				templateId = templateId,
				pvp = readPetMetrics(source, MERGED_PVP_FIELDS, "pvp_report_count"),
				pve = readPetMetrics(source, MERGED_PVE_FIELDS, "pve_report_count")
			}
		else
			pet = readPetMetrics(source, PET_FIELDS, "report_count")
		end

		pet.petId = petId
		pet.rank = source.ranked
		seen[petId] = true
		order[pet] = index
		result[#result + 1] = pet
	end

	table.sort(result, function(left, right)
		if left.rank ~= right.rank then
			return left.rank < right.rank
		end

		return order[left] < order[right]
	end)

	return result
end

function RobEggSeasonHistoryUtils.normalizeSeasonRecord(source, expectedUid)
	if type(source) ~= "table" then
		return nil, problem("invalid_record", "record")
	end

	if type(source.uid) ~= "string" or source.uid == "" then
		return nil, problem("invalid_uid", "uid")
	end

	if expectedUid ~= nil and source.uid ~= expectedUid then
		return nil, problem("uid_mismatch", "uid")
	end

	local season = type(source.stage) == "string" and string.match(source.stage, "^season([1-9]%d*)$")
	local seasonId = season and tonumber(season)

	if not isCount(seasonId) or seasonId < 1 or seasonId > 9007199254740991 then
		return nil, problem("invalid_stage", "stage")
	end

	local result = readMetrics(source, SEASON_FIELDS)

	if result.evacuationCount ~= nil and result.participationCount ~= nil and result.evacuationCount > result.participationCount then
		result.evacuationCount = nil
	end

	local pvpPets, pvpError = normalizePets(source.first_5_pet_pvp, "first_5_pet_pvp")

	if pvpError then
		return nil, pvpError
	end

	local pvePets, pveError = normalizePets(source.first_5_pet_pve, "first_5_pet_pve")

	if pveError then
		return nil, pveError
	end

	result.uid = source.uid
	result.stage = source.stage
	result.seasonId = seasonId

	if type(source.grade_id) == "string" then
		local bigRank, smallRank = string.match(source.grade_id, "^([1-9]%d*)%-([1-9]%d*)$")

		bigRank, smallRank = tonumber(bigRank), tonumber(smallRank)

		if isCount(bigRank) and isCount(smallRank) then
			result.bigRank, result.smallRank = bigRank, smallRank
		end
	end

	local rankScore = tonumber(source.grade_num)

	if isCount(rankScore) then
		result.rankScore = rankScore
	end

	result.pvpPets = pvpPets
	result.pvePets = pvePets
	result.petsById = {}
	result.petCount = 0

	for mode, pets in pairs({
		pvp = pvpPets,
		pve = pvePets
	}) do
		for _, pet in ipairs(pets) do
			local entry = result.petsById[pet.petId]

			if not entry then
				entry = {
					petId = pet.petId
				}
				result.petsById[pet.petId] = entry
				result.petCount = result.petCount + 1
			end

			if pet.templateId then
				entry.templateId, entry.pvp, entry.pve = pet.templateId, pet.pvp, pet.pve
			else
				entry[mode] = pet
			end
		end
	end

	return result
end

return RobEggSeasonHistoryUtils
