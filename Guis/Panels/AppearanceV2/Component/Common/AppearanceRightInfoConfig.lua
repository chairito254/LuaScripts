-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearanceRightInfoConfig.lua

local AppearanceRightInfoConfig = {}

AppearanceRightInfoConfig.TEXT_KEY = {
	playerPetPrivilege = "",
	cropTab = "APPEARANCE_CUT",
	peripherals = "",
	detailsTab = "CONSOLE_BAR_DETAILS",
	belongingSuit = "OUTFIT_SET_TITLE",
	suitContents = "APPEARANCE_CLOTHES",
	accessorySlotsFull = "",
	confirmSuitReplace = "SEC_COMFIRM_SUIT",
	unequipExtras = "REMOVE_SOME_SUIT",
	previewSuit = "PREVIEW_SUIT",
	wearSuit = "WEAR_SUIT"
}
AppearanceRightInfoConfig.FALLBACK_TEXT = {
	peripherals = "周边",
	playerPetPrivilege = "人宠特权"
}

function AppearanceRightInfoConfig.getText(name)
	local key = AppearanceRightInfoConfig.TEXT_KEY[name]

	if key and key ~= "" then
		return pg.getGameString(key)
	end

	return AppearanceRightInfoConfig.FALLBACK_TEXT[name] or ""
end

return AppearanceRightInfoConfig
