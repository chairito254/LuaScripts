-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\ForbidUtils.lua

local NoticeDef = require("Common.NoticeDef")
local Utils = require("Common.Utils.Utils")
local PlayerForbidConst = require("Common.Const.PlayerForbidConst")
local ForbidUtils = {}

function ForbidUtils.checkList(player, forbidTypeList, forbidNoticeId)
	forbidNoticeId = forbidNoticeId or NoticeDef.ACCOUNT_FEATURE_RESTRICTED

	for _, forbidType in ipairs(forbidTypeList) do
		if player:isFeatureForbid(forbidType) then
			return false, forbidNoticeId, forbidType
		end
	end

	return true, NoticeDef.SUCCESS
end

function ForbidUtils.getDungeonForbidTypeList(sceneId)
	local forbidTypeList = {}
	local spaceType = Utils.getSpaceType(sceneId)

	if Utils.isRobEggSceneId(sceneId) then
		forbidTypeList[#forbidTypeList + 1] = PlayerForbidConst.PLAYER_SWITCH.PLAYER_ROB_EGG
	end

	if Utils.isWorldRacingDungeonScene(sceneId) then
		forbidTypeList[#forbidTypeList + 1] = PlayerForbidConst.PLAYER_SWITCH.PLAYER_RACING
	end

	if Utils.isPlayerDuelDungeonScene(sceneId) then
		forbidTypeList[#forbidTypeList + 1] = PlayerForbidConst.PLAYER_SWITCH.PLAYER_DUEL
	end

	if Utils.isSpaceBossRushDungeon(spaceType) then
		forbidTypeList[#forbidTypeList + 1] = PlayerForbidConst.PLAYER_SWITCH.PLAYER_BOSS_RUSH
	end

	if Utils.isSpaceRogueDungeon(spaceType) then
		forbidTypeList[#forbidTypeList + 1] = PlayerForbidConst.PLAYER_SWITCH.PLAYER_ROGUE
	end

	return forbidTypeList
end

function ForbidUtils.checkDungeonFeature(player, sceneId, forbidNoticeId)
	return ForbidUtils.checkList(player, ForbidUtils.getDungeonForbidTypeList(sceneId), forbidNoticeId)
end

return ForbidUtils
