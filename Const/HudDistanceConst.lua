-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\HudDistanceConst.lua

local HudDistanceConst = {
	MIN_OFFSET = -50,
	REFERENCE_HEIGHT = 1080,
	MAX_OFFSET = 50,
	GROUPS = {
		{
			key = "joystick",
			direction = 1,
			textKey = "HUD_DISTANCE_JOYSTICK",
			previewRef = "joystickUWidget",
			prefKey = "HudDistanceJoystick"
		},
		{
			key = "skill",
			direction = -1,
			textKey = "HUD_DISTANCE_SKILL",
			previewRef = "skillUWidget",
			prefKey = "HudDistanceSkill"
		},
		{
			key = "petList",
			direction = -1,
			textKey = "HUD_DISTANCE_PET_LIST",
			previewRef = "petListUWidget",
			prefKey = "HudDistancePetList"
		}
	}
}

return HudDistanceConst
