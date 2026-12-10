-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientFriendQueryConfig.lua

local ClientFriendQueryConfig = {
	queryPlayerInfo = {
		"playerName",
		"uid",
		"level",
		"starTitle",
		"online",
		"loginTime",
		"lastLogoutTime",
		"teamId",
		"teamMembers",
		"matchStatus",
		"showPetInfo",
		"headIcon",
		"headFrame",
		"newbieBuffLastTriggerTime",
		"userName",
		"homelandKey",
		"homelandHasTillableFacility",
		"avatarPresetKey",
		"avatarConfig",
		"curShow",
		"showSignature",
		"teamDungeonSceneId",
		"isWholeTitle",
		"showTitles",
		"showTitleExtra",
		"cardBackground",
		"fashionScore",
		"voiceSignature",
		"badgeShowMap",
		"chatBubble",
		"stableAttributesStr",
		"profilePhotographyStudioUid",
		"returnBuffActivityId"
	},
	queryPlayerNewbieBuff = {
		"newbieBuffLastTriggerTime",
		"returnBuffActivityId"
	},
	queryFriendTillableStateList = {
		"homelandHasTillableFacility"
	},
	queryDungeonInvitePlayerStateList = {
		"teamId",
		"teamMembers",
		"matchStatus",
		"teamDungeonSceneId"
	},
	queryBasicPlayerInfoList = {
		"uid",
		"playerName",
		"level",
		"headIcon",
		"headFrame",
		"newbieBuffLastTriggerTime",
		"returnBuffActivityId"
	},
	queryPersistentTipPlayerInfo = {
		"uid",
		"playerName"
	},
	getUserdataByUids = {
		"playerName",
		"level",
		"online",
		"starTitle",
		"loginTime",
		"lastLogoutTime",
		"teamId",
		"teamMembers",
		"matchStatus",
		"teamDungeonSceneId",
		"showPetInfo",
		"headIcon",
		"headFrame",
		"newbieBuffLastTriggerTime",
		"userName",
		"homelandKey",
		"returnBuffActivityId"
	},
	queryPlayerInfoByFuzzyName = {
		"playerName",
		"level",
		"online",
		"starTitle",
		"loginTime",
		"lastLogoutTime",
		"teamId",
		"teamMembers",
		"matchStatus",
		"showPetInfo",
		"headIcon",
		"headFrame",
		"newbieBuffLastTriggerTime",
		"userName",
		"homelandKey",
		"avatarPresetKey",
		"avatarConfig",
		"curShow",
		"stableAttributesStr",
		"returnBuffActivityId"
	}
}

return ClientFriendQueryConfig
