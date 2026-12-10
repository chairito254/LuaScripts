-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\PlayerForbidConst.lua

local PlayerForbidConst = {}

PlayerForbidConst.PLAYER_SWITCH = {
	PLAYER_SPACE_FOLLOW = 13,
	PLAYER_ADD_FRIEND = 12,
	PLAYER_TEAM = 11,
	PLAYER_PET_EXCHANGE = 10,
	PLAYER_ROGUE = 9,
	PLAYER_BOSS_RUSH = 8,
	PLAYER_RACING = 7,
	PLAYER_ROB_EGG = 6,
	PLAYER_DUEL = 5,
	PLAYER_MEDIA_MARK = 4,
	PLAYER_CHAT = 3,
	CHANGE_PLAYER_SIGNATURE = 2,
	CHANGE_PLAYER_NAME = 1
}
PlayerForbidConst.CHECK_LIST = {
	TEAM = {
		PlayerForbidConst.PLAYER_SWITCH.PLAYER_TEAM
	},
	TEAM_SPACE_FOLLOW = {
		PlayerForbidConst.PLAYER_SWITCH.PLAYER_TEAM,
		PlayerForbidConst.PLAYER_SWITCH.PLAYER_SPACE_FOLLOW
	}
}
PlayerForbidConst.FORBID_END_TS = {
	PERMANENT = -1,
	UNFORBID = 0
}

function PlayerForbidConst.isValidPlayerSwitch(forbidType)
	return type(forbidType) == "number" and forbidType >= 1 and forbidType <= table.getCount(PlayerForbidConst.PLAYER_SWITCH)
end

return PlayerForbidConst
