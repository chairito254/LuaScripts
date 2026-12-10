-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\SettingConst.lua

local SettingConst = {
	GAMEPAD_RUMBLE_MODE = {
		WWISE = 1,
		OFF = 3,
		RUMBLE = 2
	},
	KeyboardType = {
		Standard = 0,
		Thai = 1
	},
	KeyboardControlPaths = {
		["18"] = "o",
		["17"] = "n",
		["16"] = "m",
		["15"] = "l",
		["54"] = "comma",
		["14"] = "k",
		["55"] = "period",
		["13"] = "j",
		["12"] = "i",
		["11"] = "h",
		["10"] = "g",
		["9"] = "f",
		["8"] = "e",
		["56"] = "slash",
		["7"] = "d",
		["6"] = "c",
		["5"] = "b",
		["4"] = "a",
		["53"] = "backquote",
		["52"] = "quote",
		["51"] = "semicolon",
		["49"] = "backslash",
		["48"] = "rightBracket",
		["47"] = "leftBracket",
		["46"] = "equals",
		["45"] = "minus",
		["39"] = "0",
		["38"] = "9",
		["37"] = "8",
		["36"] = "7",
		["35"] = "6",
		["34"] = "5",
		["33"] = "4",
		["32"] = "3",
		["31"] = "2",
		["30"] = "1",
		["29"] = "z",
		["28"] = "y",
		["27"] = "x",
		["26"] = "w",
		["25"] = "v",
		["24"] = "u",
		["23"] = "t",
		["22"] = "s",
		["21"] = "r",
		["20"] = "q",
		["19"] = "p"
	},
	EDeviceProfileType = {
		IOSMid = "IOSMid",
		IOSHight = "IOSHight",
		IOSDefault = "IOSDefault",
		WindowsLow = "WindowsLow",
		WindowsMid = "WindowsMid",
		WindowsHigh = "WindowsHigh",
		WindowsDefault = "WindowsDefault",
		EditorMac = "EditorMac",
		EditorWindows = "EditorWindows",
		Default = "Default",
		PlayStation5 = "PlayStation5",
		PlayStation4 = "PlayStation4",
		PlayStationDefault = "PlayStationDefault",
		AndoridLow = "AndoridLow",
		AndroidMid = "AndroidMid",
		AndroidHigh = "AndroidHigh",
		AndroidDefault = "AndroidDefault",
		IOSLow = "IOSLow"
	},
	EntityCountLimitLow = {
		ClientPet = 15,
		ClientPlayer = 15,
		ClientEnvObject = 50,
		NPC = 15,
		ClientPuppet = 15
	},
	EntityCountLimitMiddle = {
		ClientPet = 50,
		ClientPlayer = 50,
		ClientEnvObject = 100,
		NPC = 50,
		ClientPuppet = 50
	},
	EntityCountLimitHigh = {
		ClientPet = 100,
		ClientPlayer = 100,
		ClientEnvObject = 200,
		NPC = 100,
		ClientPuppet = 100
	},
	EntityCountLimitType = {
		ClientPet = "ClientPet",
		ClientPlayer = "ClientPlayer",
		ClientEnvObject = "ClientEnvObject",
		NPC = "NPC",
		ClientPuppet = "ClientPuppet"
	}
}

SettingConst.EntityCountLimitLevel = {
	SettingConst.EntityCountLimitLow,
	SettingConst.EntityCountLimitMiddle,
	SettingConst.EntityCountLimitHigh
}

return SettingConst
