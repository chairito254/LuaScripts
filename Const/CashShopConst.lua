-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\CashShopConst.lua

local CashShopConst = {}

CashShopConst.CategoryType = {
	EXCHANGE = 6,
	ITEM = 5,
	AVATAR = 4,
	GIFTPACK = 3,
	MONTHLYCARD = 2,
	RECOMMEND = 1,
	TRADE_MARKET = 8,
	RECHARGE = 7
}
CashShopConst.BtnState = {
	PURCHASED = 4,
	LOCKED = 3,
	OBTAIN = 2,
	DIRECT_PURCHASED = 1,
	BUY = 0,
	SOLD_OUT = 5
}
CashShopConst.ShowModle = {
	Lottery = 6,
	FirstTopup = 5,
	BattlePass = 4,
	MonthCard = 3,
	PIC = 2,
	MODLE = 1
}
CashShopConst.BgType = {
	SPECIAL_SCENE = 3,
	MODLE = 1,
	IMAGE = 2
}
CashShopConst.DEFAULT_SPECIAL_SCENE_TIMELINE = "$P_TL_UIScene_Avatar_Girl_Set_G10035_Entrance.prefab"
CashShopConst.SceneBgType = {
	IMG_2D = 1,
	SPECIAL_3D = 3,
	SCENE_3D = 2
}
CashShopConst.GiftPackTabType = {
	Optional = 301,
	Additional = 305,
	Weekly = 303,
	Fix = 302
}
CashShopConst.ExchangeShopTabType = {
	Exchange = 602,
	Random = 601
}
CashShopConst.ShopShowType = {
	OPEN = 0,
	TRACK = 1
}
CashShopConst.ShopAvatarType = {
	NORMAL = 2,
	PROMINENT = 1
}
CashShopConst.CommodityAvatarType = {
	SUIT = 3000,
	ACCESSORY_PACKAGE = 4000
}
CashShopConst.AccessoryPreviewTarget = {
	FURNITURE = 2,
	PET = 1,
	PLAYER = 0
}
CashShopConst.SuitPowerType = {
	PLAYER_PET_TIPS = 4,
	PLAYER_PET_INTERACTION = 3,
	PET_IDLE = 2,
	FASHION_SWITCH = 1
}
CashShopConst.ShopItemType = {
	DETAILS = 1,
	NO_DETAILS = 2
}
CashShopConst.CommodityItemType = {
	CHAT_BUBBLE = 3,
	PANEL = 4,
	AVATAR = 2,
	AVATAR_FRAME = 1
}
CashShopConst.AppearanceModelType = {
	PET = 2,
	PLAYER = 1
}
CashShopConst.CardShopType = {
	BattlePass = 1,
	MonthCard = 0
}
CashShopConst.PetActionType = {
	CashShop = 3,
	BattlePassPurchase = 1,
	BattlePass = 2,
	CashShopBuy = 4
}

return CashShopConst
