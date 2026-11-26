-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceRightInfoConfig.lua

local AppearanceRightInfoConfig = {}

AppearanceRightInfoConfig.TEXT_KEY = {
	cropTab = "APPEARANCE_CUT",
	playerPetPrivilege = "",
	detailsTab = "CONSOLE_BAR_DETAILS",
	belongingSuit = "",
	peripherals = "",
	suitContents = "APPEARANCE_CLOTHES",
	accessorySlotsFull = "",
	confirmSuitReplace = "SEC_COMFIRM_SUIT",
	unequipExtras = "REMOVE_SOME_SUIT",
	previewSuit = "PREVIEW_SUIT",
	wearSuit = "WEAR_SUIT"
}
AppearanceRightInfoConfig.FALLBACK_TEXT = {
	playerPetPrivilege = "人宠特权",
	peripherals = "周边",
	belongingSuit = "所属套装"
}

function AppearanceRightInfoConfig.getText(name)
	local key = AppearanceRightInfoConfig.TEXT_KEY[name]

	if key and key ~= "" then
		return pg.getGameString(key)
	end

	return AppearanceRightInfoConfig.FALLBACK_TEXT[name] or ""
end

return AppearanceRightInfoConfig
