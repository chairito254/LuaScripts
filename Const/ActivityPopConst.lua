-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\ActivityPopConst.lua

local ActivityConst = require("Common.Const.ActivityConst")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local UIConst = require("Const.UIConst")
local ActivityPopConst = {}

ActivityPopConst.CooldownType = {
	Phase = 3,
	Daily = 2,
	Once = 1,
	None = 0,
	EveryLogin = 5,
	ReturnRound = 4
}
ActivityPopConst.CommercialTarget = {
	itemKey = "CommercialPop",
	areaType = TipAreaConst.AREAS.A1,
	cooldown = ActivityPopConst.CooldownType.None
}
ActivityPopConst.CommercialLoadTimeout = 30
ActivityPopConst.CommercialPrefsKey = "CommercialPop_%s_%s_%s"
ActivityPopConst.CommercialLogEvent = {
	BuyClick = "poup_buy_click",
	Close = "poup_close",
	Show = "poup_show",
	JumpSuccess = "poup_shop_jump_success"
}
ActivityPopConst.PopTarget = {
	MonthCardSelfie = {
		checker = "checkMonthCardSelfie",
		rank = -999,
		uiId = UIConst.UI_ID_MONTHLY_CARD_SELFIE
	},
	[ActivityConst.EventType.PetSave] = {
		checker = "checkPetSave",
		legacy = true,
		cooldown = ActivityPopConst.CooldownType.Daily
	},
	[ActivityConst.EventType.SeasonActivity] = {
		itemKey = "EventSeason",
		checker = "checkSeasonActivity",
		areaType = TipAreaConst.AREAS.A1,
		cooldown = ActivityPopConst.CooldownType.Phase
	},
	[ActivityConst.EventType.Return] = {
		itemKey = "EventReturn",
		checker = "checkReturnActivity",
		areaType = TipAreaConst.AREAS.A1,
		cooldown = ActivityPopConst.CooldownType.ReturnRound
	}
}

return ActivityPopConst
