-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\HudDistanceConst.lua

local HudDistanceConst = {
	REFERENCE_HEIGHT = 1080,
	MAX_OFFSET = 50,
	MIN_OFFSET = -50,
	GROUPS = {
		{
			textKey = "HUD_DISTANCE_JOYSTICK",
			direction = 1,
			previewRef = "joystickUWidget",
			prefKey = "HudDistanceJoystick",
			key = "joystick"
		},
		{
			textKey = "HUD_DISTANCE_SKILL",
			direction = -1,
			previewRef = "skillUWidget",
			prefKey = "HudDistanceSkill",
			key = "skill"
		},
		{
			textKey = "HUD_DISTANCE_PET_LIST",
			direction = -1,
			previewRef = "petListUWidget",
			prefKey = "HudDistancePetList",
			key = "petList"
		}
	}
}

return HudDistanceConst
