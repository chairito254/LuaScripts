-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\MatchUtils.lua

local Const = require("Common.Const.Const")
local MatchConst = require("Common.Const.MatchConst")
local LevelData = require("Data.level_data")
local MatchConfigData = require("Data.match_data")
local MatchRequirementData = require("Data.match_requirement_data")
local LanguageAssociateData = require("Data.language_associate_data")
local PlatformUtils = require("Common.Utils.PlatformUtils")
local MatchUtils = {}

function MatchUtils.getPlatformSetType(dungeonId)
	local matchConfig = MatchUtils.getMatchConfig(dungeonId) or {}

	return matchConfig.platformSetType or MatchConst.PLATFORM_SET_TYPE.NONE
end

function MatchUtils.getPlayerMatchPlatform(playerInfo)
	local identity = PlatformUtils.resolvePlayerIdentity(playerInfo)
	local family = PlatformUtils.normalizeFamily(identity.platformFamily)

	if not family and identity.platform then
		family = PlatformUtils.resolveRawPlatformFamily(identity.platform)
	end

	if playerInfo and PlatformUtils.normalizeAllowCrossNetwork(playerInfo) == false then
		return family or ""
	end

	if family == PlatformUtils.Family.Android or family == PlatformUtils.Family.Ios then
		return MatchConst.MATCH_PLATFORM.MOBILE
	end

	return MatchConst.MATCH_PLATFORM.NON_MOBILE
end

function MatchUtils.getTeamMatchPlatform(membersInfo, leaderUid)
	local leaderInfo = membersInfo and leaderUid and membersInfo[leaderUid]
	local leaderPlatform = MatchUtils.getPlayerMatchPlatform(leaderInfo)

	if leaderInfo and PlatformUtils.normalizeAllowCrossNetwork(leaderInfo) == false and leaderPlatform and leaderPlatform ~= "" then
		return leaderPlatform
	end

	local selectedHostUid, selectedHostPlatform

	for uid, playerInfo in pairs(membersInfo or {}) do
		local matchPlatform = MatchUtils.getPlayerMatchPlatform(playerInfo)

		if playerInfo and PlatformUtils.normalizeAllowCrossNetwork(playerInfo) == false and matchPlatform and matchPlatform ~= "" then
			local currentUid = tostring(uid)

			if not selectedHostUid or currentUid < selectedHostUid then
				selectedHostUid = currentUid
				selectedHostPlatform = matchPlatform
			end
		end
	end

	if selectedHostPlatform then
		return selectedHostPlatform
	end

	for _, playerInfo in pairs(membersInfo or {}) do
		if MatchUtils.getPlayerMatchPlatform(playerInfo) == MatchConst.MATCH_PLATFORM.NON_MOBILE then
			return MatchConst.MATCH_PLATFORM.NON_MOBILE
		end
	end

	return MatchConst.MATCH_PLATFORM.MOBILE
end

function MatchUtils.getMatchPlatform(playerInfo, matchBuildContext)
	if matchBuildContext and matchBuildContext.matchPlatform then
		return matchBuildContext.matchPlatform
	end

	if playerInfo and playerInfo.matchPlatform then
		return playerInfo.matchPlatform
	end

	return MatchUtils.getPlayerMatchPlatform(playerInfo)
end

function MatchUtils.isHostMatchPlatform(matchPlatform)
	return matchPlatform and matchPlatform ~= "" and matchPlatform ~= MatchConst.MATCH_PLATFORM.MOBILE and matchPlatform ~= MatchConst.MATCH_PLATFORM.NON_MOBILE
end

function MatchUtils.buildMatchHashKey(dungeonId, hardLv, playerInfo, matchBuildContext)
	assert(dungeonId ~= nil, "dungeonId is required")
	assert(hardLv ~= nil, "hardLv is required")

	local parts = {
		tostring(dungeonId),
		tostring(hardLv)
	}
	local matchPlatform = matchBuildContext and matchBuildContext.matchPlatform

	if MatchUtils.isHostMatchPlatform(matchPlatform) then
		parts[#parts + 1] = matchPlatform
	elseif playerInfo and PlatformUtils.normalizeAllowCrossNetwork(playerInfo) == false then
		parts[#parts + 1] = MatchUtils.getPlayerMatchPlatform(playerInfo)
	elseif MatchUtils.getPlatformSetType(dungeonId) == MatchConst.PLATFORM_SET_TYPE.FORCE_ISOLATE then
		parts[#parts + 1] = MatchUtils.getMatchPlatform(playerInfo, matchBuildContext)
	end

	return table.concat(parts, "_")
end

function MatchUtils.buildMatchHashKeyWithDungeonPlayId(dungeonPlayId, playerInfo, matchBuildContext)
	assert(dungeonPlayId ~= nil, "dungeonPlayId is required")

	local dungeonId, hardLv = MatchUtils.parseMatchHashKey(dungeonPlayId)

	return MatchUtils.buildMatchHashKey(dungeonId, hardLv, playerInfo, matchBuildContext)
end

function MatchUtils.parseMatchHashKey(key)
	local i = key:find("_", 1, true)

	if not i then
		return 0, 0, ""
	end

	local j = key:find("_", i + 1, true)
	local dungeonId = ToInt(key:sub(1, i - 1))

	if not j then
		local hardLv = ToInt(key:sub(i + 1))

		return dungeonId, hardLv, ""
	end

	local hardLv = ToInt(key:sub(i + 1, j - 1))
	local platformFamily = key:sub(j + 1)

	return dungeonId, hardLv, platformFamily
end

function MatchUtils.getDungeonHardKey(key)
	local i = string.find(key, "_", 1, true)

	if not i then
		return key
	end

	local j = string.find(key, "_", i + 1, true)

	if not j then
		return key
	end

	return string.sub(key, 1, j - 1)
end

function MatchUtils.getMatchConfigId(dungeonId)
	return LevelData[dungeonId].matchId or 0
end

function MatchUtils.getMatchConfig(dungeonId)
	local matchId = LevelData[dungeonId].matchId or 0

	return MatchConfigData[matchId]
end

function MatchUtils.getMatchRequirementsConfig(dungeonId)
	local matchConfig = MatchUtils.getMatchConfig(dungeonId) or {}
	local planId = matchConfig.campPlan or matchConfig.memberPlan or 0

	return MatchRequirementData[planId]
end

function MatchUtils.getMatchRequirementsConfigByMatchConfig(matchConfig)
	local planId = matchConfig.campPlan or matchConfig.memberPlan or 0

	return MatchRequirementData[planId]
end

function MatchUtils.isNeedConfirmForMatched(dungeonSceneId)
	local levelData = LevelData[dungeonSceneId]

	if not levelData then
		return true
	end

	local matchId = levelData.matchId or 0
	local matchConfig = MatchConfigData[matchId]

	if not matchConfig then
		return true
	end

	if matchConfig.type == Const.MATCH_CONFIG_TYPE.DUNGEON then
		return false
	end

	return true
end

function MatchUtils.getLanguageAssociateConfig(classInfo, matchClassScope)
	if matchClassScope ~= MatchConst.CLASS_MATCH_SCOPE[MatchConst.CLASS_MATCH_TYPE.COUNTRY] then
		return nil
	end

	local regionScope = MatchConst.CLASS_MATCH_SCOPE[MatchConst.CLASS_MATCH_TYPE.REGION]
	local uidRegionCode = math.floor(classInfo / regionScope)

	return LanguageAssociateData[uidRegionCode]
end

function MatchUtils.getMatchScopeKey(classInfo, matchClassScope)
	local matchScopeKey = math.floor(classInfo / matchClassScope)

	if matchClassScope == MatchConst.CLASS_MATCH_SCOPE[MatchConst.CLASS_MATCH_TYPE.COUNTRY] then
		local regionScope = MatchConst.CLASS_MATCH_SCOPE[MatchConst.CLASS_MATCH_TYPE.REGION]
		local languageCount = regionScope / matchClassScope
		local uidRegionCode = math.floor(matchScopeKey / languageCount)
		local uidLanguageCode = matchScopeKey % languageCount
		local languageAssociateConfig = MatchUtils.getLanguageAssociateConfig(classInfo, matchClassScope)
		local languageConfig = languageAssociateConfig and languageAssociateConfig[uidLanguageCode]
		local mainLanguageId = languageConfig and languageConfig.mainLanguageId or uidLanguageCode

		return uidRegionCode * languageCount + mainLanguageId
	end

	return matchScopeKey
end

return MatchUtils
