-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\UIConst.lua

local UISceneConst = require("GameApp.UIScene.UISceneConst")
local AddressDataConst = require("Const.AddressDataConst")
local TipAreaConst = require("Guis.Panels.Tips.TipAreaConst")
local Const = require("Common.Const.Const")
local AudioConst = require("Const.AudioConst")
local UIConst = {
	UI_ID_Morphling = 1630,
	UI_ID_LOTTERY_SHARE_REWARD = 1647,
	UI_ID_LOTTERY_HISTORY = 1646,
	UI_ID_LOTTERY_RESULT = 1645,
	UI_ID_LOTTERY_REWARD_SHARE = 1644,
	UI_ID_LOTTERY_REWARD = 1643,
	UI_ID_LOTTERY_SHOP = 1642,
	UI_ID_LOTTERY_OTHER_REWARD = 1641,
	UI_ID_LOTTERY = 1640,
	UI_ID_BP_Get = 1619,
	UI_ID_GIFT_PACK_REWARD = 1618,
	UI_ID_BP_PURCHASE = 1617,
	UI_ID_BP_GIFT = 1616,
	UI_ID_BP_EXCHANGE = 1615,
	UI_ID_BUY_LV = 1614,
	UI_ID_BP_OBTAIN = 1613,
	UI_ID_BP_PERMIT = 1612,
	UI_ID_BP_CORE_REWARD = 1611,
	UI_ID_CASH_CART_DISCOUNT = 1609,
	UI_ID_PAYMENT_DEDUCT = 1608,
	UI_ID_CASH_SHOP_PENALTY_TIP = 1607,
	UI_ID_CASH_CART = 1606,
	UI_ID_CASH_CONFIRMATION_SCREEN = 1605,
	UI_ID_CASH_ACCESSORY_ADJUST = 1604,
	UI_ID_CASH_FILTER = 1603,
	UI_ID_CASH_SEARCH = 1602,
	UI_ID_CASH_GIFT = 1601,
	UI_ID_CASH_SHOP = 1600,
	UI_ID_FUNC_MENU_EXIT = 1501,
	UI_ID_PAUSE_PANEL = 1500,
	UI_ID_HOME_CAMP_CHOOSE_EXPLORE_AREA = 1422,
	HOME_CAR_CAM_DISPATCH_REWARDS = 1421,
	UI_ID_CAMP_MANAGER = 1420,
	UI_ID_HOME_CAMP_INVITE_CARD = 1408,
	UI_ID_HOMECAMP_STATION_SETTING = 1411,
	UI_ID_HOMECAMP_INVITE_FRIEND = 1410,
	UI_ID_STATION_BUFF_COUNTDOWN = 1407,
	UI_ID_HOME_STATION_MANAGE = 1406,
	UI_ID_HOME_CAR_BUFF_PANEL = 1405,
	UI_ID_CAMP_MOVE_LOADING = 1404,
	UI_ID_CAMP_VISIT = 1403,
	UI_ID_HOME_CAR_CAMP_SWITCH = 1402,
	UI_ID_HOME_CAR_NAME = 1401,
	UI_ID_HOME_CAR_MODIFY = 1400,
	UI_ID_FISHING_CAPTURE_CONTRACT = 1355,
	UI_ID_FISHING_CAPTURE_FAIL_RESULT = 1354,
	UI_ID_FISHING_CAPTURE_HISTORY = 1353,
	UI_ID_FISHING_CAPTURE_PURIFICATION = 1352,
	UI_ID_FISHING_CAPTURE_RESULT = 1351,
	UI_ID_FISHING_CAPTURE_MAIN = 1350,
	UI_ID_CATCH_ROGUE_RESULT = 1302,
	UI_ID_CATCH_ROGUE_PET_BAG = 1301,
	UI_ID_CATCH_ROGUE_ENTRY = 1300,
	UI_ID_LOGIN = 1,
	UI_ID_TOPLOGO = 3,
	UI_ID_TIPS = 4,
	UI_ID_HUD_MOBILE_OPERATE = 5,
	UI_ID_HUD_V2 = 2,
	UI_ID_PHOTO = 7,
	UI_ID_CAPTURE_BALL = 8,
	UI_ID_THROW_PANEL = 13,
	UI_ID_CRAWL = 19,
	UI_ID_DAMAGE_NUMBER = 9,
	UI_ID_INVENTORY = 10,
	UI_ID_REPORT = 11,
	UI_ID_AVATAR_LOADING = 12,
	UI_ID_LOADING = 17,
	UI_ID_BOTTOM_DIALOGUE = 18,
	UI_ID_MAP = 21,
	UI_ID_REPLACE_SKILL_POPUP = 22,
	UI_ID_QTE = 23,
	UI_ID_SKILL_POPUP = 24,
	UI_ID_PET_BALL = 25,
	UI_ID_PLAYER_ENHANCEMENT = 26,
	UI_ID_BOSS_TITLE = 27,
	UI_ID_COMMON_OBTAIN = 28,
	UI_ID_SHOP_MAIN = 29,
	UI_ID_COMMON_PET_TIP = 30,
	UI_ID_PET_RESEARCH_ILLUSTRATED_BOOK = 31,
	UI_ID_PET_RESEARCH_REWARD = 32,
	UI_ID_ILLUSTRATED_PET_DETAILS = 33,
	UI_ID_COMMON_ITEM_TIP = 34,
	UI_ID_COMMON_PLAYER_SKILL_TIP = 35,
	UI_ID_QUEST_PANEL = 36,
	UI_ID_MAP_AREA_FILTER = 37,
	UI_ID_INTERACT = 38,
	UI_ID_INTERACT_SECOND = 39,
	UI_ID_VIDEO = 40,
	UI_ID_MAKE_SKILL = 41,
	UI_ID_HELP = 42,
	UI_ID_COMMON_USE_CONFIRM = 43,
	UI_ID_COMMON_SELECT_USE = 44,
	UI_ID_BUFF_TIPS = 45,
	UI_ID_HATRED_ARROW_TIP = 46,
	UI_ID_BIG_WHITE_BALL = 47,
	UI_ID_TRAINING = 48,
	UI_ID_BOTTOM_PET_CHAT = 49,
	UI_ID_AVATAR = 52,
	UI_ID_COMMON_BUFF_INFO_TIP = 53,
	UI_ID_GAMEPAD_MENU = 54,
	UI_ID_GAME_COUNT_TIME = 55,
	UI_ID_PVP_BATTLE = 58,
	UI_ID_ROG_BUFF_SELECT = 59,
	UI_ID_PVP_MENU = 60,
	UI_ID_PVP_PET_SET = 61,
	UI_ID_CONFIG = 62,
	UI_ID_CONFIG_TOPPING = 63,
	UI_ID_PVP_CHOSE = 64,
	UI_ID_PVP_LOADING = 65,
	UI_ID_SETTING = 66,
	UI_ID_GAME_CUT_TO_BLACK = 67,
	UI_ID_SETTING_OPERATION = 68,
	UI_ID_MULTI_CHOOSE_CHEST = 521,
	UI_ID_CREATE_PLAYER_RENAME = 520,
	UI_ID_ROGUE_AUTO_UNLOCK_POPUP = 510,
	UI_ID_ROG_VENTURE_REWARD = 509,
	UI_ID_ROG_EVENT_VENTURE = 508,
	UI_ID_EXCHANGE_ITEM = 507,
	UI_ID_LEVEL_BREAKTHROUGH_TIP = 506,
	UI_ID_LEVEL_BREAKTHROUGH_RESULT = 505,
	UI_ID_LEVEL_BREAKTHROUGH = 504,
	UI_ID_ROG_EVENT_REVIVAL = 503,
	UI_ID_ROG_LEVEL_SELECT = 502,
	UI_ID_ROG_ULTIMATE_UPGRADE = 501,
	UI_ID_ROG_ULTIMATE_UNLOCK = 500,
	UI_ID_HOME_SEASON_STATION_CONSECRATE = 466,
	UI_ID_HOME_SEASON_STATION_BUILD = 465,
	UI_ID_HOME_BOOK_SEASON_SWITCH = 462,
	UI_ID_HOMELAND_FURNITURE_COMPLETE_CONFIRM = 464,
	UI_ID_HOMELAND_FURNITURE_COMPLETE = 463,
	UI_ID_PET_INTIMACY = 461,
	UI_ID_HOME_SEASON_PARTY = 460,
	UI_ID_HOME_SEASON_PREPARE = 459,
	UI_ID_HOME_SEASON_DAILY_TASK = 458,
	UI_ID_HOME_SEASON_CELEBRATION_START = 457,
	UI_ID_HOME_SEASON_CELEBRATION_INVITE = 456,
	UI_ID_HOME_SEASON_CELEBRATION_PREPARE = 455,
	UI_ID_HOME_SEASON_COLLECTIONCROP_DECOMPOSE = 454,
	UI_ID_HOME_SEASON_COLLECTIONCROP_DETAIL = 453,
	UI_ID_HOME_SEASON_COLLECTIONCROP = 452,
	UI_ID_HOME_SEASON_INTRO = 451,
	UI_ID_HOME_SEASON_MAIN_PAGE = 450,
	UI_ID_HOME_GASHAPON_RULE = 449,
	UI_ID_HOME_GASHAPON = 448,
	UI_ID_HOME_PET_APPEARANCE_ABILITY = 447,
	UI_ID_HOME_PET_ELEMENT_ABILITY = 446,
	UI_ID_HOME_BOOK_FURNITURE_DETAIL = 445,
	UI_ID_HOME_BOOK_CROP_DETAIL = 444,
	UI_ID_HOME_BOOK_SEASON = 443,
	UI_ID_HOME_BOOK_SCORE_POPUP = 442,
	UI_ID_HOME_BOOK_SCORE_REWARD = 441,
	UI_ID_HOMELAND_FURNITURE_COMPOSE_DETAIL = 440,
	UI_ID_HOMELAND_FURNITURE_DESIGN = 439,
	UI_ID_HOMELAND_AREA_MANAGE = 438,
	UI_ID_HOME_BOOK_FURNITURE_SET = 437,
	UI_ID_HOMELAND_LEVEL_UP_RESULT = 436,
	UI_ID_HOMELAND_PLOT_MANAGEMENT_NEW = 435,
	UI_ID_HOMELAND_PET_MANAGEMENT_NEW = 434,
	UI_ID_HOME_PLANTS_SEND = 433,
	UI_ID_HOME_PLANTS_MANUAL_DETAIL = 432,
	UI_ID_HOME_BOOK = 431,
	UI_ID_HOME_ORDER = 430,
	UI_ID_HOMELAND_MULTI_SELECT = 426,
	UI_ID_HOMELAND_PLAYER_EDITOR_SETTING = 425,
	UI_ID_HOMELAND_CAR_COMP_LEVEL_UP = 424,
	UI_ID_HOMELAND_CAR_LEVEL_UP = 423,
	UI_ID_PROP_SELECT = 422,
	UI_ID_PET_EVOLUTION = 421,
	UI_ID_HOMELAND_MAIN_PAGE = 419,
	UI_ID_HOME_MUSIC_PLAYER = 418,
	UI_ID_HOME_FACILITY_INFO_DETAIL = 417,
	UI_ID_HOMELAND_FURNITURE_STORE = 416,
	UI_ID_HOMELAND_EDITOR_SETTING = 415,
	UI_ID_HOMELAND_EDITOR_TOPLOGO = 414,
	UI_ID_PET_GIFT_TIPS_RECOMMEND = 413,
	UI_ID_HOMELAND_LEVEL_UP = 412,
	UI_ID_HOME_INVENTORY = 411,
	UI_ID_HOME_FACILITY_SET_PET = 410,
	UI_ID_HOME_FACILITY_INFO_TIP = 409,
	UI_ID_HOME_FACILITY_INFO = 408,
	UI_ID_HOMELAND_PET_ACTION = 407,
	UI_ID_HOME_SET_FORMULA = 406,
	UI_ID_HOME_PLATEINFO = 405,
	UI_ID_HOMELAND_MARKET = 404,
	UI_ID_HOMELAND_PET_EDITOR = 403,
	UI_ID_HOMELAND_PLACE_EDITOR = 402,
	UI_ID_HOMELAND_EDITOR = 401,
	UI_ID_PET_INHERITANCE_RESULT = 337,
	UI_ID_PET_INHERITANCE_CHOOSE = 336,
	UI_ID_PET_INHERITANCE_MAIN = 335,
	UI_ID_PLAYER_ASSESS = 334,
	UI_ID_PLAYER_LV_REWARD = 333,
	UI_ID_PET_CARRY_RECOMMEND = 330,
	UI_ID_SHOP_GIFT_RECEIVE = 329,
	UI_ID_LOADING_SHOW = 328,
	UI_ID_PET_CARRY_ASSIST_STRENGTH_RESULT = 327,
	UI_ID_PET_CARRY_ASSIST_STRENGTH = 326,
	UI_ID_PET_CHANGE_FORM_SMALL = 325,
	UI_ID_PET_CHANGE_FORM = 324,
	UI_ID_PET_GIFT_TIPS = 323,
	UI_ID_PET_SELECT_BOX = 322,
	UI_ID_PET_CARRY_STRENGTH_RESULT = 321,
	UI_ID_PET_CARRY_STRENGTH = 320,
	UI_ID_PET_VARIANT_RESULT = 317,
	UI_ID_PET_VARIANT_PROCESS = 316,
	UI_PHOTO_SHOW_TIP = 315,
	UI_ID_PET_TRAINING_NEW = 314,
	UI_ID_PET_EXCHANGE_TIP = 313,
	UI_ID_PET_EXCHANGE_COUNTDOWN = 312,
	UI_ID_PET_EXCHANGE_WAIT = 311,
	UI_ID_PET_EXCHANGE_SELECT = 310,
	UI_ID_QUEST_ARRIVAL_TIP = 307,
	UI_ID_CHARACTER_APPEARANCE = 306,
	UI_ID_GUIDE_MODE = 305,
	UI_ID_NPC_CALL_MULTIPLE = 304,
	UI_ID_TRAIN_PREFERENCE = 303,
	UI_ID_PET_DETAIL = 302,
	UI_ID_MARK_SHARE_BUBBLE = 301,
	UI_ID_BRANCH_LINE = 300,
	UI_ID_KNOWLEDGE_POPUP = 290,
	UI_ID_KNOWLEDGE_Details = 289,
	UI_ID_KNOWLEDGE_Entrance = 288,
	UI_ID_ARK_PARTY_CHOICE = 286,
	UI_ID_SOUND_GAME = 285,
	UI_ID_PETEVENT_SETTLEMENT = 284,
	UI_ID_PETEVENT_PETCHOICE = 283,
	UI_ID_COMMON_PANELLEFT_ITEM_SEL = 282,
	UI_ID_COMMON_PET_PREVIEW = 281,
	UI_ID_GAMEPLAY_PROGRESS = 280,
	UI_ID_ELEMENT_STRENGTHEN_DETAILS = 902,
	UI_ID_CATCHBOSS_NEW = 901,
	UI_ID_CHANGE_AVATAR = 279,
	UI_ID_CATCHBOSS = 278,
	UI_ID_ANNOUNCEMENT = 277,
	UI_ID_QUEST_COURSE = 276,
	UI_ID_SURVEY = 275,
	UI_ID_PET_TRAINING = 274,
	UI_ID_PET_SKILL = 273,
	UI_ID_PET_SKILL_REPLACE_QUICK = 272,
	UI_ID_PET_PROPERTY = 271,
	UI_ID_PVP_FRIEND = 270,
	UI_ID_DIALOGUE_SKIP = 263,
	UI_ID_PET_CONFIRM = 262,
	UI_ID_COMMON_CONFIRM = 261,
	UI_ID_PUZZLE = 260,
	UI_ID_PET_PROP_USE_RESULT = 255,
	UI_ID_INVENTORY_PET_PROP_USE = 254,
	UI_ID_INVENTORY_DECOMPOSE = 253,
	UI_ID_QR_CODE = 252,
	UI_ID_INVENTORY_ITEM_USE = 251,
	UI_ID_WORLD_RACE_MULTI_SETTLEMENT = 242,
	UI_ID_WORLD_RACE_SETTLEMENT = 241,
	UI_ID_RACING_DUNGEON = 240,
	UI_ID_SPECIAL_TRAIN_SECTION_UNLOCKED_WATER = 237,
	UI_ID_SPECIAL_TRAIN_CHAPTER_TIP_PANEL = 236,
	UI_ID_OPEN_SPECIAL_TRAIN_PANEL = 235,
	UI_ID_WORKSHOP_COVER_PRESET = 234,
	UI_ID_WORKSHOP_SAVE_PRESET = 233,
	UI_ID_WORKSHOP_COSTUME_STAIN = 232,
	UI_ID_WORKSHOP_DESIGN = 231,
	UI_ID_GAMEPAD_MENU_NEW = 230,
	UI_ID_HUD_SCREENSHOT_SHARING = 229,
	UI_ID_SHARE = 228,
	UI_ID_AVATAR_IMPORT_CONFIRM = 227,
	UI_ID_AVATAR_IMPORT = 226,
	UI_ID_APPEARANCE_V2 = 225,
	UI_ID_PLAYER_SKILL_FILTER = 220,
	UI_ID_PLAYER_RENAME = 210,
	UI_ID_PET_MANUAL_SHARE = 204,
	UI_ID_PET_OVERVIEW = 203,
	UI_ID_DUNGEON_INVITE = 201,
	UI_ID_FUNC_MENU_UNLOCK = 200,
	UI_ID_NPC_EVENT_CHAIN = 194,
	UI_ID_PIECES_ITEM_PANEL = 193,
	UI_ID_MOBILE_VEHICLE_INTERATION_PANEL = 196,
	UI_ID_VEHICLE_INTERATION_PANEL = 192,
	UI_ID_TOTEM_WORSHIP = 191,
	UI_ID_ITEM_VIEWER = 190,
	UI_ID_DIALOGUE_ID = 187,
	UI_ID_SHOP_ARK = 186,
	UI_ID_SHOP_TRANS = 185,
	UI_ID_WHITE_SCREEN = 184,
	UI_ID_PET_SELECTION_PANEL_NEW = 183,
	UI_ID_NATURAL_SELECTION_PANEL = 182,
	UI_ID_SCENE_SELECTION_PANEL = 181,
	UI_ID_LIVE_STREAMING = 180,
	UI_ID_BLACK_SCREEN_SKIP_PANEL = 179,
	UI_ID_COMMON_SKIP_PANEL = 178,
	UI_ID_PET_FERTILITY_HATCH_SCENE_HOST = 195,
	UI_ID_PET_FERTILITY_POPUP_CHOOSE_BALL = 188,
	UI_ID_PET_FERTILITY_CHOOSE_BALL = 177,
	UI_ID_PET_FERTILITY_INCUBATE_RESULT = 176,
	UI_ID_PET_FERTILITY_INCUBATE = 175,
	UI_ID_SUBTITLES_PANEL = 174,
	UI_ID_SKIP_PANEL = 173,
	UI_ID_SIMPLE_VIEW = 172,
	UI_ID_MARK_SHARE_VIEW_SIMPLE = 171,
	UI_ID_MARK_SHARE_EDIT = 170,
	UI_ID_MARK_SHARE_VIEW = 169,
	UI_ID_MAP_NOURISH = 168,
	UI_ID_PET_FERTILITY_HATCH_RESULT = 167,
	UI_ID_COMMON_CUSTOM_INFO_TIP = 166,
	UI_ID_PET_FERTILITY_RESULT_POP = 165,
	UI_ID_PET_FERTILITY_RULE = 164,
	UI_ID_PET_FERTILITY_RESULT = 163,
	UI_ID_PET_FERTILITY = 162,
	UI_ID_LOGO_PANEL = 161,
	UI_ID_DEVELOP_HINT_PANEL = 160,
	UI_ID_LEY_LINES_TREE_ACTIVITY = 155,
	UI_ID_GUIDE_INFERIOR_PANEL = 154,
	UI_ID_GUIDE_POPUP_PANEL = 151,
	UI_ID_GUIDE_PANEL = 150,
	UI_ID_GROW_GIFT_SELECT_FILTER = 153,
	UI_ID_GROW_GIFT_SELECT = 152,
	UI_ID_PET_SELECT = 149,
	UI_ID_EVENT = 148,
	UI_ID_PET_RESEARCH_FRONT_PAGE_V2 = 147,
	UI_ID_PET_REPORT = 146,
	UI_ID_PET_RESEARCH_LOADING = 145,
	UI_ID_PET_RESEARCH_PREVIEW_STAR_POPUP = 144,
	UI_ID_PET_RESEARCH_COUNTRY_PAGE = 143,
	UI_ID_TRAIT_POPUP_DETAIL = 142,
	UI_ID_QTE_TIMELINE = 141,
	UI_ID_PET_RESEARCH_FRONT_PAGE = 140,
	UI_ID_PET_RESEARCH_PET_REWARD = 139,
	UI_ID_ACCESS_PET_BOX = 138,
	UI_ID_PET_ACCESSORY_PRESET = 137,
	UI_ID_PET_ACCESSORY = 136,
	UI_ID_LEYLINE_TREE = 135,
	UI_ID_CLUE_SEEK_TIP = 134,
	UI_ID_SHOP_POSTER = 133,
	UI_ID_PLAYER_INFO_CARD = 132,
	UI_ID_QUEST_VLOG = 131,
	UI_ID_AI_ASSISTANT = 130,
	UI_ID_AVATAR_TIP = 129,
	UI_ID_TIME_SWITCH = 128,
	UI_ID_APPEARANCE_PREVIEW = 127,
	UI_ID_PET_FIRST_SHOW = 126,
	UI_ID_PET_TEAM_QUICK_SWITCH = 125,
	UI_ID_ALBUM_SINGLE_PHOTO = 124,
	UI_ID_DRAGON_BUS_BLACK_SCREEN = 123,
	UI_ID_ALBUM = 122,
	UI_ID_QUEST_CHAPTER = 121,
	UI_ID_PHOTO_SHOW = 120,
	UI_ID_AVATAR_PREVIEW = 119,
	UI_ID_COLOR_PICKER = 118,
	UI_ID_DIALOG_REVIEW = 117,
	UI_ID_PLOT_PHONE_CALL = 116,
	UI_ID_CREATE_PLAYER_PANEL = 115,
	UI_ID_PET_SELECTION_PANEL = 114,
	UI_ID_TOWER_FINAL = 113,
	UI_ID_TOWER_DEFEAT = 112,
	UI_ID_PET_RESEARCH_DETAIL_V2 = 111,
	UI_ID_TOWER_STAGE_INFO = 110,
	UI_ID_TOWER_BUFF_DETAIL = 109,
	UI_ID_TOWER_MAIN = 108,
	UI_ID_APPEARANCE_OUTFIT = 107,
	UI_ID_CHAIN_ATTACK = 106,
	UI_ID_PHOTO_IDENTIFY = 105,
	UI_PLAYER_RAISE_STAR = 104,
	UI_ID_PET_SKILL_LEARN = 103,
	UI_ID_TEAM_CHALLENGE_INVITE = 102,
	UI_ID_GAME_INSTANCE = 101,
	UI_ID_PET_LEVEL_UP = 100,
	UI_ID_APPEARANCE = 99,
	UI_ID_NPC_CALL = 98,
	UI_ID_PET_EVOLVE_PET_SHOW = 97,
	UI_ID_REPLACE_FEATURE_POPUP_PVP = 96,
	UI_ID_DEAD_PANEL = 95,
	UI_ID_COMMON_LONG_POPUP = 94,
	UI_ID_PET_EVOLVE_BRANCH_SELECT = 93,
	UI_ID_PET_RESEARCH_PROGRESS_REWARD = 91,
	UI_ID_PET_MANAGEMENT_FILTER = 90,
	UI_ID_PET_MANAGEMENT = 89,
	UI_ID_PET_RESEARCH_COUNTRY_PANEL_GIFT = 87,
	UI_ID_BLACK_SCREEN = 86,
	UI_ID_PET_RESEARCH = 85,
	UI_ID_COUNTRY_Ill_BOOK = 84,
	UI_ID_TEAM_ROOM = 83,
	UI_ID_PVP_FLOATING_WND = 82,
	UI_ID_FRIEND_INVITE_LIST = 81,
	UI_ID_ITEM_VIEW_POPUP = 80,
	UI_ID_DIALOGUE_DIALOG = 79,
	UI_ID_SETTING_KEY_ATTENTION_CONSOLE = 9009,
	UI_ID_SETTING_KEY_ATTENTION = 78,
	UI_ID_SETTING_KEY_REPLACE = 77,
	UI_ID_AVATAR_MAIN = 76,
	UI_ID_PLAYER_CARD = 75,
	UI_ID_ITEM_COMPOSITE_POPUP = 74,
	UI_ID_CHAT = 73,
	UI_ID_PVP_REWARD = 72,
	UI_ID_CHAT_PHOTOGRAPH = 189,
	UI_ID_REPLACE_SKILL_POPUP_PVP = 71,
	UI_ID_PICTURE = 70,
	UI_ID_FUNC_MENU = 69,
	UI_ID_RECOMMEND_PET = 1260,
	UI_ID_TOWER_SEASON_WEEKLY_REWARD = 1254,
	UI_ID_TOWER_DAILY_REWARD = 1253,
	UI_ID_TOWER_FAST_TRAIN = 1252,
	UI_ID_TOWER_EVENT_DIALOGUE = 1251,
	UI_ID_TOWER_WEEKLY_REWARD = 1250,
	UI_ID_DIRECT_PURCHASE_TIPS = 1212,
	UI_ID_DIRECT_PURCHASE = 1211,
	UI_ID_BOSS_RUSH_SEASON = 1210,
	UI_ID_BOSS_RUSH_BATTLE_DETAIL_RESULT = 1209,
	UI_ID_COMMON_TIP_INPUT = 1208,
	UI_ID_PET_SELECT_POPUP = 1207,
	UI_ID_BOSS_RUSH_REWARD = 1206,
	UI_ID_BOSS_RUSH_BUFF_SELECT = 1204,
	UI_ID_BOSS_RUSH_BATTLE_RESULT = 1203,
	UI_ID_BOSS_RUSH_CHALLENGE = 1202,
	UI_ID_BOSS_RUSH_ROUTE = 1201,
	UI_ID_BOSS_RUSH_MAIN = 1200,
	UI_ID_INTERACT_GESTURE = 1120,
	UI_ID_SPACE_FOLLOW_GIVE_CONFIRM = 1119,
	UI_ID_SPACE_FOLLOW_MEMBER = 1118,
	UI_ID_RANK_FILTER = 1124,
	UI_ID_RANK_REWARD = 1123,
	UI_ID_RANK_BASE = 1122,
	UI_ID_FRIEND_INTIMACY_EXPLAIN = 1121,
	UI_ID_FRIEND_INTIMACY = 1117,
	UI_ID_PLAY_FLUTE = 1116,
	UI_ID_COMMON_TEXT_INPUT = 1115,
	UI_ID_CHANGE_NAME = 1114,
	UI_ID_INFO_PLAYER_MAIN = 1113,
	UI_ID_INFO_PLAYER_CARD = 1112,
	UI_ID_BLACK_BG = 1199,
	UI_ID_BLACK_CHANGE = 1111,
	UI_ID_VOTING_FEATURE = 1110,
	UI_ID_WORLD_RACING_BUFF_CHOOSE = 1056,
	UI_ID_WORLD_RACING_PROP_DETAILS = 1055,
	UI_ID_WORLD_RACING_MAP = 1054,
	UI_ID_WORLD_RACING_LIMITED_REWARD = 1053,
	UI_ID_EVENT_TASK_PANEL = 1052,
	UI_ID_EVENT_PHOTO_RECOGNIZE = 1051,
	UI_ID_TOWER_SELECT_STYLE = 1048,
	UI_ID_TOWER_SETTLEMENT = 1047,
	UI_ID_SCREEN_EFFECT = 1046,
	UI_ID_TOWER_SELECT_PET = 1045,
	UI_ID_TOWER_LEVEL_DETAIL = 1044,
	UI_ID_TOWER_PAUSE = 1043,
	UI_ID_VITALITY_REDEEM = 1024,
	UI_ID_VITALITY_GOT = 1023,
	UI_ID_VITALITY_V0 = 1022,
	UI_ID_VITALITY = 1020,
	UI_ID_CHAIN_ATTACK_RESPOND = 1012,
	UI_ID_TARGET_ELEMENT_POPUP = 1011,
	UI_ID_RESTRAINT = 1010,
	UI_ID_TEAM_ROOM_DUNGEON_SELECT = 1000,
	UI_ID_GRAB_EGGS_SEASON_CHALLENGE = 814,
	UI_ID_GRAB_EGGS_SEASON_RANK_OVERVIEW = 813,
	UI_ID_GRAB_EGGS_SEASON_RANK_MAIN = 812,
	UI_ID_GRAB_EGGS_COLLECTION_DETAIL = 811,
	UI_ID_GRAB_EGGS_COLLECTION = 810,
	UI_ID_GRAB_EGGS_CALCINATION = 809,
	UI_ID_GRAB_EGGS_TALENT = 808,
	UI_ID_GRAB_EGGS_SEASONINFO_POPUP = 807,
	UI_ID_GRAB_EGGS_MODE = 806,
	UI_ID_GRAB_EGGS_SETTLEMENT_RANK = 805,
	UI_ID_GRAB_EGGS_SETTLEMENT = 804,
	UI_ID_GRAB_EGGS_OPEN_EYES = 803,
	UI_ID_GRAB_EGGS_RESULT = 802,
	UI_ID_GRAB_EGGS_BAG = 801,
	UI_ID_EVENT_AREA_ACTIVITY_REWARD = 756,
	UI_ID_EVENT_AREA_ACTIVITY = 755,
	UI_ID_EVENT_SCHOOL_GUIDE = 754,
	UI_Pb_Event_FriendPanel = 753,
	UI_Pb_Event_ResearchCenter = 752,
	UI_Pb_Event_EcologicalSurvey = 751,
	UI_ID_Event_PetSave_Manual = 750,
	UI_ID_ITEM_COMPOSITE_POPUP_SINGLE = 700,
	UI_ID_INFO_PLAYER_SHARE_DETAIL = 659,
	UI_ID_PHOTOGRAPHY_STUDIO_IMPORT = 658,
	UI_ID_VIP_JUMP_SCAN_CODE = 657,
	UI_ID_PHOTO_LIGHT_DIY = 656,
	UI_ID_PHOTOGRAPHY_INVITE = 655,
	UI_ID_PHOTOGRAPHY_STUDIO_EDIT = 654,
	UI_ID_PHOTO_SCAN_CODE = 653,
	UI_ID_PHOTO_DOWNLOAD_TEMPLATE = 652,
	UI_ID_PHOTO_SAVE_TEMPLATE = 651,
	UI_ID_PHOTO_LOGO = 650,
	UI_ID_BOSS_DUNGEON = 600,
	UI_ID_PET_MANAGEMENT_CARRYCONTACT = 552,
	UI_ID_PET_MANAGEMENT_UPSKILL_SUC = 551,
	UI_ID_PET_MANAGEMENT_UPSKILL = 550,
	UI_ID_FRIEND_GIFT_BUY = 534,
	UI_ID_MAIL = 533,
	UI_ID_FRIENDSHIP_UP = 532,
	UI_ID_FRIEND_GIFT = 531,
	UI_ID_PEEP_EXIT = 527,
	UI_ID_MAP_LOCATION = 526,
	UI_ID_PET_MANAGEMENT_RELEASE_REVIEW_CONFIRM = 525,
	UI_ID_PET_MANAGEMENT_RELEASE_REVIEW = 524,
	UI_ID_PET_MANAGEMENT_TIDY_UP = 523,
	UI_ID_QUIZ = 522,
	DEFAULT_CLOSE_AUDIO = "ui_sfx_normal_close",
	DEFAULT_OPEN_AUDIO = "ui_sfx_normal_open",
	INFOS_LAYER = "InfosLayer",
	POPUP_LAYER = "PopupLayer",
	PANEL_LAYER = "PanelLayer",
	SCENE_LAYER = "SceneLayer",
	DAMAGE_NUMBER_SRC_TYPE_BUFF = 3,
	DAMAGE_NUMBER_SRC_TYPE_SKILL = 2,
	DAMAGE_NUMBER_SRC_TYPE_NORMAL_ATK = 1,
	MAX_LIST_NUM = 4,
	NORMAL_PANEL_DEPTH_OFFSET = 13,
	HIGHEST_NORMAL_PANEL_DEPTH = 15000,
	MIDDLE_NORMAL_PANEL_DEPTH = 14000,
	LOWEST_NORMAL_PANEL_DEPTH = 12000,
	UI_PATH_PRE = "Guis.Panels.",
	MIN_SCALE_VALUE = 0.001,
	EPS = 0.001,
	UI_ID_GRAB_EGG_REPORT = 5023,
	UI_ID_PLAYER_DUEL_SETTLEMENT = 5020,
	UI_ID_FACE_PRESET_SAVING = 5018,
	UI_ID_PHOTOGRAPHY_STUDIO_SETTING = 5017,
	UI_ID_APPEARANCE_OUTFIT_SETTING = 5016,
	UI_ID_APPEARANCE_CONFLICT = 5015,
	UI_ID_HOME_CAMP_REPORT = 5014,
	UI_ID_ACCUSATION = 5013,
	UI_ID_DOUYIN_SIDEBAR_ENTRY = 9025,
	UI_ID_STANDBY = 9023,
	UI_ID_HUD_DISTANCE_SETTING = 9024,
	UI_ID_TAPTAP_STORE_EVALUATE = 9019,
	UI_ID_FEED_GAME_ENTRY = 9021,
	UI_ID_MAP_NOURISH_TRIBUTE = 9016,
	UI_ID_GAME_PREORDER_GUIDE = 9017,
	UI_ID_RESOURCE_CLEAN = 9015,
	UI_ID_TOOLTIP_SKILL_INFO_WITH_TITLE = 9014,
	UI_ID_VIETNAMESE_18_WARNING = 9013,
	UI_ID_TEXT_LINK = 9012,
	UI_ID_COMMON_INPUT = 9011,
	UI_ID_PET_TRANSMOG_BAPTIZE_TIP = 9010,
	UI_ID_PET_TRANSMOG_VIDEO = 9020,
	UI_ID_PET_TRANSMOG_ITEM_GET = 9008,
	UI_ID_PET_TRANSMOG_STAR_UPGRADE = 9007,
	UI_ID_PET_TRANSMOG_REPLACE = 9006,
	UI_ID_PET_TRANSMOG_SCHEME = 9005,
	UI_ID_PET_TRANSMOG = 9004,
	UI_ID_SIMPLE_TEXT_TIP = 9003,
	UI_ID_RESOURCE_DOWNLOAD = 9002,
	UI_ID_AGE_RATING = 9001,
	UI_ID_HEALTH_ADVICE = 9000,
	UI_ID_CREATE_ROLE_TIMELINE = 6000,
	UI_ID_PET_BALANCE_RESET = 5201,
	UI_ID_PET_MANAGEMENT_FREE = 5200,
	UI_ID_PET_SHINY_HISTORY = 5151,
	UI_ID_PET_SHINY = 5150,
	UI_ID_TRADE_MARKET_PET_REMOVE_DETAIL = 5119,
	UI_ID_TRADE_MARKET_PET_SELL_DETAIL = 5118,
	UI_ID_TRADE_MARKET_HISTORY_PET = 5117,
	UI_ID_TRADE_MARKET_HISTORY_GOODS = 5116,
	UI_ID_TRADE_MARKET_SELL_GOODS = 5115,
	UI_ID_TRADE_MARKET_PANIC_BUY = 5114,
	UI_ID_TRADE_MARKET_GOODS_DETAIL = 5113,
	UI_ID_TRADE_MARKET_HISTORY = 5112,
	UI_ID_TRADE_MARKET_PET_BUY_DETAIL = 5111,
	UI_ID_TRADE_MARKET_SELL_PET = 5110,
	UI_ID_LOGIN_SERVER_MAINTENANCE = 5102,
	UI_ID_SELECT_LANGUAGE = 5101,
	UI_ID_LOGIN_SELECT_SERVER = 5100,
	UI_ID_MONTHLY_CARD_REWARD = 5012,
	UI_ID_MONTHLY_CARD_SELFIE = 5011,
	UI_ID_QUICK_PAYMENT = 5001,
	UI_ID_PLAYER_ENHANCE_LOADING = 4303,
	UI_ID_PLAYER_BADGE_FIRST_UNLOCK = 4302,
	UI_ID_PLAYER_BADGE_OBTAIN = 4301,
	UI_ID_PLAYER_BADGE_DETAIL = 4300,
	UI_ID_FISHING_CAPTURE_TICKET_EXCHANGE = 4212,
	UI_ID_FISHING_CAPTURE_PETAL_SOURCE = 4211,
	UI_ID_LITTLE_FIRE_GARDEN_MANUAL = 4210,
	UI_ID_PET_DISPATCH_START_TIPS = 4202,
	UI_ID_PET_DISPATCH_SURVEY_COMPLETED = 4203,
	UI_ID_PET_DISPATCH_PET_SELECT = 4206,
	UI_ID_PET_DISPATCH_TASK = 4205,
	UI_ID_FRIEND_GROUP_SETUP = 4002,
	UI_ID_FRIEND_SETUP = 4001,
	UI_ID_INVITE_FRIEND = 4000,
	UI_ID_PET_RESONANCE_FINAL_BREAK = 3104,
	UI_ID_PET_RESONANCE_BREAK = 3103,
	UI_ID_PET_RECOMMEND_STRENGTH_POINT = 3102,
	UI_ID_PET_BATCH_STRENGTH_RULE = 3101,
	UI_ID_PET_BATCH_STRENGTH_POINT = 3100,
	UI_ID_INCUBATOR = 3000,
	UI_ID_NPC_DUEL_NAMEIN = 2141,
	UI_ID_NPC_DUEL_START = 2140,
	UI_DEATH_SPECTATE = 2130,
	UI_SPECIAL_ENERGY_BAR = 2121,
	UI_OCTOPUS_GASHAPON = 2120,
	UI_ID_AVATAR_FUSION = 2100,
	UI_ID_ROGUE_BOOK_MAIN = 1721,
	UI_ID_ROGUE_BOOK_ENTER = 1720,
	UI_ID_FISSURE_INFO = 1701,
	UI_ID_FISSURE_MAIN = 1700,
	UI_ID_COMMON_WAITING = 2001,
	UI_ID_NETWORK_DIAG = 2002,
	UI_ID_NET_LOADING = 2000,
	UI_ID_AVATAR_ANDBOOK = 1665,
	UI_ID_EVENT_RETURN_POP = 1673,
	UI_ID_EVENT_RETURN = 1672,
	UI_ID_EVENT_COLLABORATE_CARD = 1671,
	UI_ID_EVENT_COLLABORATE_TASK = 1670,
	UI_ID_EVENT_HALLLOWEEN_PERFUME_RESULT = 1664,
	UI_ID_EVENT_HALLLOWEEN_PERFUME_BLENDING = 1663,
	UI_ID_EVENT_HALLLOWEEN_COLLECTION = 1662,
	UI_ID_EVENT_HALLLOWEEN_TASK = 1661,
	UI_ID_EVENT_HALLLOWEEN = 1660,
	UI_ID_SEASON_HEAD_TIPS = 1655,
	UI_ID_SEASON_ACHIEVEMENT = 1653,
	UI_ID_SEASON_CALENDAR = 1652,
	UI_ID_SEASON_SHOP = 1651,
	UI_ID_SEASON_LOBBY = 1650
}

UIConst.PLATFORM_CONSOLE = {}
UIConst.WeatherState = {
	rain = 2,
	sun = 1,
	thunder = 4,
	snow = 3
}
UIConst.UI_ADAPTER_VISIBILITY_STATE = {
	VISIBLE = 1,
	UI_HIDE_KEEP_UI_SCENE = 4,
	UI_HIDE_FORCE = 3,
	PANEL_COVERED = 2
}
UIConst.UI_HIDE_KEY = {
	DIALOAGUE_GRAPH = 100020,
	HUD_BREAK_CTRL_BURST = 100021,
	HUD_BREAK_CTRL_TEMP = 100022,
	TOTEM_WORSHIP = 100023,
	CLIENT_EVENT = 200000,
	GM_OBSERVE = 130004,
	CARRY_ENT = 130003,
	PEEP = 130002,
	TOTEM_PUZZLE = 130001,
	MARK_SHARE_BUBBLE = 130000,
	PET_BALL_BREED = 120000,
	SHARE_SNAPSHOT = 110004,
	CREATE_APPEARANCE = 110003,
	APPEARANCE = 110002,
	PRESET_SNAPSHOT = 110001,
	CREATE_USER_SNAPSHOT = 110000,
	WORLD_RACE_SHOWCASE = 100041,
	WORLD_RACE_FINISH = 100040,
	HOME_CAMP_REPORT = 100039,
	SEASON_OPEN_TIP = 100038,
	HOMELAND_AUTO_REVIEW = 100037,
	HOMELAND_REPORT = 100036,
	PET_FERTILITY_CHOOSE_CUBE_SOURCE_JUMP = 100035,
	HOME_SEASON_CELEBRATION = 100034,
	DEAD_PANEL_MINI = 100033,
	BOSS_TITLE_DEAD = 100032,
	PET_TEAM_QUICK_SWITCH = 100031,
	PLAYER_INFO_CARD = 100030,
	AFK = 100029,
	PUPPET_DEATH_CAM_ANIM = 100028,
	SpecialTrain = 100027,
	QUEST_CHAPTER = 100026,
	PiecesItem = 100025,
	GROUP_SING = 100024,
	DIE = 100019,
	TAKE_PHOTO = 100018,
	PET_EVOLVE = 100017,
	ULTIMATE = 100016,
	SpecialItem = 100015,
	LEVEL = 100014,
	Skill = 100013,
	Dialogue = 100012,
	MINI_GAME = 100011,
	ARK_CAMP_ACTIVE = 100010,
	HUD_BREAK_CTRL = 100009,
	CLIENT_UTILS = 100008,
	CUTSCENE = 100007,
	QTE_CTRL = 100001
}
UIConst.UI_HIDE_KEY_CONFIGS = {
	[UIConst.UI_HIDE_KEY.TAKE_PHOTO] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.HOMELAND_REPORT] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.HOMELAND_AUTO_REVIEW] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.HOME_CAMP_REPORT] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.CREATE_USER_SNAPSHOT] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.PRESET_SNAPSHOT] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.CREATE_APPEARANCE] = {
		keepUIScene = true
	},
	[UIConst.UI_HIDE_KEY.SHARE_SNAPSHOT] = {
		keepUIScene = true
	}
}
UIConst.FuncUnlockType = {
	OpenUI = 1,
	OpenFuncMenu = 3,
	OpenUnlockGuide = 2
}
UIConst.FUNC_MENU_HIDE_TIP = {
	TipAreaConst.AREAS.TOP,
	TipAreaConst.AREAS.A1,
	TipAreaConst.AREAS.A1I,
	TipAreaConst.AREAS.A2,
	TipAreaConst.AREAS.CF,
	TipAreaConst.AREAS.C,
	TipAreaConst.AREAS.CI,
	TipAreaConst.AREAS.M,
	TipAreaConst.AREAS.MI,
	TipAreaConst.AREAS.PA2
}
UIConst.HOTKEY_OPACITY = 0.75
UIConst.UI_CONFIGS = {
	[UIConst.UI_ID_HEALTH_ADVICE] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_Login_Advice.prefab",
		module = "cnHealthAdvice",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_TOPLOGO] = {
		isPermanent = false,
		needRaycaster = false,
		hideByOutOfView = true
	},
	[UIConst.UI_ID_AGE_RATING] = {
		resID = "$UI_Pb_Login_AgeRating.prefab",
		module = "cnAgeRating",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOGIN] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_MARK_SHARE_VIEW] = {
		gamepadModel = true
	},
	[UIConst.UI_ID_HUD_V2] = {
		resID = "$UI_Pb_Hud.prefab",
		hideByOutOfView = true,
		module = "hudV2",
		platformSensitive = true,
		orderWidget = 0,
		ignore = true,
		syncLoad = true,
		uiType = UIConst.SCENE_LAYER,
		hotkeyOpacity = UIConst.HOTKEY_OPACITY
	},
	[UIConst.UI_ID_FEED_GAME_ENTRY] = {
		resID = "$UI_Pb_Event_TikTok_Game.prefab",
		orderWidget = 1,
		ignore = true,
		module = "feedGameEntry",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_STANDBY] = {
		resID = "$XGUI_RPanel/Popup/UI_Pb_Standby.prefab",
		blockCommonQuit = true,
		timeStop = 0,
		fullScreen = true,
		module = "standby",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY] = {
		resID = "$UI_Pb_Hud_Tiktok_Game_Join.prefab",
		blockCommonQuit = true,
		orderWidget = 1,
		ignore = true,
		fullScreen = false,
		isModel = false,
		module = "douyinSidebarEntry",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_HUD_MOBILE_OPERATE] = {
		resID = "$UI_Pb_Operate_Mobile.prefab",
		platformSensitive = true,
		orderWidget = -2,
		blockCommonQuit = true,
		module = "mobileOperate",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_MOBILE_VEHICLE_INTERATION_PANEL] = {
		resID = "$UI_Node_Hud_InteractionBtn.prefab",
		blockCommonQuit = true,
		orderWidget = 10,
		ignore = true,
		module = "MobileVehicleInteration",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_EVENT] = {
		resID = "$UI_Pb_Event.prefab",
		blackBgDuration = 1,
		fullScreen = true,
		module = "event",
		functionID = Const.FUNCTION_IDS.ACTIVITYCENTER,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_SELECT] = {
		resID = "$UI_Pb_Event_PetSelectPanel.prefab",
		fullScreen = true,
		module = "petSelect",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_GROW_GIFT_SELECT] = {
		resID = "$UI_Pb_Event_GrowthGift_Self.prefab",
		fullScreen = true,
		module = "growthGiftSelect",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.GROW_GIFT_SELECT_SCENE,
		uiSceneResId = AddressDataConst.UI_GROW_GIFT_SELECT_SCENE
	},
	[UIConst.UI_ID_GROW_GIFT_SELECT_FILTER] = {
		resID = "$UI_Pop_Event_Filter.prefab",
		module = "growthGiftSelectFilter",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LEY_LINES_TREE_ACTIVITY] = {
		resID = "$UI_Pop_Event_LeylinesTree_Activity.prefab",
		module = "leyLinesTreeActivity",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_MANAGEMENT] = {
		keepUISceneOnPanelCovered = true,
		deferUISceneLoad = true,
		blurBg = true,
		initRegister = true,
		blockCommonQuit = true,
		addBlackChange = {
			0.1,
			0.3
		},
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_MANAGEMENT_RELEASE_REVIEW] = {
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_MANAGEMENT_FILTER] = {
		initRegister = true
	},
	[UIConst.UI_ID_PLAYER_ENHANCEMENT] = {
		blockCommonQuit = true,
		fullScreen = true,
		bgm = "BGM_Panel_PlayerEnhancement",
		resID = "$UI_Pb_Personal_New.prefab",
		uiSceneName = UISceneConst.PLAYER_ENHANCE_SCENE,
		uiSceneResId = AddressDataConst.UI_SCENE_PLAYER_ENHANCE
	},
	[UIConst.UI_ID_MAP] = {
		disableVirtualMouseToggle = true,
		initRegister = 1,
		blackBgDuration = 1,
		blockCommonQuit = true
	},
	[UIConst.UI_ID_BUFF_TIPS] = {
		initRegister = true
	},
	[UIConst.UI_ID_HATRED_ARROW_TIP] = {
		needRaycaster = false,
		hideByOutOfView = true
	},
	[UIConst.UI_ID_LOADING] = {
		fullScreen = true,
		lockCursor = true,
		orderWidget = 1000,
		MutexDisplay = true,
		forceHideTips = true,
		needRaycaster = false,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_TAPTAP_STORE_EVALUATE] = {
		resID = "$UI_Popup_Panel_Long_Evaluate.prefab",
		fullScreen = true,
		module = "tapTapStoreEvaluate",
		uiType = UIConst.POPUP_LAYER,
		addBlurBg = {
			1
		}
	},
	[UIConst.UI_ID_LOADING_SHOW] = {
		lockCursor = true
	},
	[UIConst.UI_ID_AVATAR_LOADING] = {
		resID = "$UI_Pb_AvatarLoading.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		uiType = "InfosLayer",
		module = "avatarLoading",
		lockCursor = true,
		orderWidget = 99,
		MutexDisplay = true,
		syncLoad = true,
		bgm = "None",
		isModel = true
	},
	[UIConst.UI_ID_REPORT] = {
		blockCommonQuit = true,
		MutexDisplay = true,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CONFIG] = {
		orderWidget = 9999,
		isModel = true
	},
	[UIConst.UI_ID_CONFIG_TOPPING] = {
		orderWidget = 200000,
		hideByOutOfView = true
	},
	[UIConst.UI_PLAYER_RAISE_STAR] = {
		resID = "$UI_Pb_Hud_StarRise.prefab",
		fullScreen = true,
		module = "playerStarRaise",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CHAIN_ATTACK] = {
		resID = "$UI_Pb_QTE.prefab",
		orderWidget = -1.5,
		ignore = true,
		module = "chainAttack",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_PHOTO_SHOW_TIP] = {
		resID = "$UI_Pb_PopUp_ShowPhoto.prefab",
		orderWidget = 100,
		module = "photoTip",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_PET_EVOLUTION] = {
		orderWidget = 100,
		resID = "$UI_Pb_PetManagement_Cultivate.prefab",
		keepUISceneOnPanelCovered = true,
		module = "petEvolution",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_TRAINING_SCENE,
		uiSceneResId = AddressDataConst.UI_PET_MANAGEMENT_TRAINING_SCENE,
		uiSceneVisibleBypassUIHideKeys = {
			[UIConst.UI_HIDE_KEY.PET_EVOLVE] = true
		}
	},
	[UIConst.UI_ID_PET_MANAGEMENT_UPSKILL] = {
		resID = "$UI_Pb_PetSkill_ColoredGlaze.prefab",
		bgm = "BGM_UI_GrowthInterface",
		fullScreen = true,
		module = "petUpSkill",
		uiType = UIConst.PANEL_LAYER,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_PET_MANAGEMENT_UPSKILL_SUC] = {
		resID = "$UI_Pop_PetManage_SkillStrengthen.prefab",
		module = "petUpSkillSuc",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_MANAGEMENT_CARRYCONTACT] = {
		resID = "$UI_Pb_PetManage_CarryContact.prefab",
		bgm = "BGM_UI_GrowthInterface",
		fullScreen = true,
		module = "petCarryContact",
		uiType = UIConst.PANEL_LAYER,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_TIPS] = {
		blockCommonQuit = true,
		orderWidget = 9000,
		hideByOutOfView = true,
		resID = "$XGUI_RPanel/Popup/UI_Pb_TipsGene_Frame.prefab",
		hotkeyOpacityScopes = {
			questAreaUWidget = UIConst.HOTKEY_OPACITY,
			cFArea = UIConst.HOTKEY_OPACITY
		}
	},
	[UIConst.UI_ID_COMMON_PET_TIP] = {
		resID = "$UI_Node_PetInfo_Element_Tips.prefab",
		uiType = "InfosLayer",
		keepTextLinkOnOpen = true,
		module = "commonPetTip"
	},
	[UIConst.UI_ID_COMMON_ITEM_TIP] = {
		gamepadPass = true,
		gamepadModel = true,
		keepTextLinkOnOpen = true,
		resID = "$UI_Pb_PropInfoPanel.prefab"
	},
	[UIConst.UI_ID_CLUE_SEEK_TIP] = {
		gamepadPass = true,
		module = "CommonClueSeekTip",
		orderWidget = 100,
		ignore = true,
		resID = "$UI_Tips_ItemInfo.prefab",
		keepTextLinkOnOpen = true,
		gamepadModel = true,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_COMMON_PLAYER_SKILL_TIP] = {
		resID = "$UI_Node_SkillTree_InfoTip.prefab",
		keepTextLinkOnOpen = true,
		orderWidget = 98,
		ignore = true,
		uiType = "InfosLayer",
		module = "commonPlayerSkillTip"
	},
	[UIConst.UI_ID_QUEST_PANEL] = {
		blackBgDuration = 1
	},
	[UIConst.UI_ID_COMMON_BUFF_INFO_TIP] = {
		keepTextLinkOnOpen = true
	},
	[UIConst.UI_ID_COMMON_CUSTOM_INFO_TIP] = {
		keepTextLinkOnOpen = true
	},
	[UIConst.UI_ID_ITEM_COMPOSITE_POPUP] = {
		resID = "$UI_Pb_Inventory_Compound.prefab"
	},
	[UIConst.UI_ID_ITEM_COMPOSITE_POPUP_SINGLE] = {
		resID = "$UI_Pb_Popup_HomeManufacture.prefab",
		module = "itemCompositePopupSingle",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_DETAIL_V2] = {
		resID = "$UI_Pb_PetManual_Explore.prefab",
		fullScreen = 1,
		bgm = "BGM_UI_PetManual",
		module = "petResearchDetailV2",
		uiSceneName = UISceneConst.PET_RESEARCH_DETAIL_V3,
		uiSceneResId = AddressDataConst.UI_Handbook_Scene_3Day,
		uiType = UIConst.PANEL_LAYER,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_PET_RESEARCH_PET_REWARD] = {
		resID = "$UI_Pb_PetManual_ResearchProgress.prefab",
		fullScreen = true,
		bgm = "BGM_UI_PetManual",
		module = "petResearchPetReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_FRONT_PAGE] = {
		resID = "$UI_Pb_ElectronicManual.prefab",
		bgm = "BGM_UI_PetManual",
		module = "petResearchFrontPage",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_FRONT_PAGE_V2] = {
		resID = "$UI_Pb_ElectronicManual_New.prefab",
		bgm = "BGM_UI_PetManual",
		module = "petResearchFrontPageV2",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_COUNTRY_PAGE] = {
		resID = "$UI_Pb_ElectronicManual_NationalCollection.prefab",
		fullScreen = true,
		bgm = "BGM_UI_PetManual",
		module = "petResearchCountryPage",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTO] = {
		noBgmAttenuation = true,
		blockCommonQuit = true,
		resID = "$UI_Pb_PhotographNew.prefab"
	},
	[UIConst.UI_ID_ALBUM] = {
		resID = "$UI_Pb_PetManual_Album.prefab",
		fullScreen = true,
		module = "album",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ALBUM_SINGLE_PHOTO] = {
		resID = "$UI_Pb_PetManual_Album_ViewPhoto.prefab",
		fullScreen = true,
		module = "albumPhoto",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_FIRST_SHOW] = {
		resID = "$UI_Pb_Hud_PetFirst.prefab",
		fullScreen = false,
		blockCommonQuit = true,
		module = "firstPetShow",
		orderWidget = 100,
		ignore = true,
		uiType = UIConst.SCENE_LAYER,
		uiSceneName = UISceneConst.PET_FIRST_MEET,
		uiSceneResId = AddressDataConst.UI_First_Meet_Scene_Prefab,
		hideTipAreas = {
			TipAreaConst.AREAS.C,
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_PLAYER_RENAME] = {
		resID = "$UI_Pb_Pop_Personal_ToolTip.prefab",
		ignore = true,
		module = "playerRename",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INTERACT_SECOND] = {
		resID = "$UI_Pb_Interaction.prefab",
		hideByOutOfView = true,
		module = "interactSecond",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PLAYER_SKILL_FILTER] = {
		resID = "$UI_Node_Personal_Filter.prefab",
		ignore = true,
		module = "playerSkillFilter",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_PREVIEW_STAR_POPUP] = {
		resID = "$UI_Pop_CampCar_LevelRewards.prefab",
		ignore = true,
		module = "playerResearchStarPreview",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH_LOADING] = {
		resID = "$UI_Pb_ElectronicManual_LoadingPage.prefab",
		fullScreen = true,
		orderWidget = 1000,
		ignore = true,
		blockCommonQuit = true,
		module = "petResearchLoading",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_RESEARCH] = {
		bgm = "BGM_UI_PetManual",
		blackBgDuration = 1,
		blockCommonQuit = true,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_BOTTOM_DIALOGUE] = {
		blockCommonQuit = true,
		hideTipAreas = {
			TipAreaConst.AREAS.C,
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_PET_REPORT] = {
		resID = "$UI_Pb_PetManual_SubmitPetReport.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		enableMainCamera = true,
		module = "petReport",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_BOSS_DUNGEON] = {
		resID = "$UI_Pb_GameDungeonInfo.prefab",
		fullScreen = true,
		module = "activeDungeon",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISSURE_MAIN] = {
		resID = "$UI_Pb_GameMode_Fissure_Main.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "fissure",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISSURE_INFO] = {
		resID = "$UI_Pb_GameMode_Fissure_Buff_Pop.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "fissureInfo",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PVP_REWARD] = {
		blockCommonQuit = true,
		uiSceneName = UISceneConst.PVP_REWARD_SCENE,
		uiSceneResId = AddressDataConst.PVP_MAIN_REWARD
	},
	[UIConst.UI_ID_CHAT] = {
		disableVirtualMouseToggle = true,
		fullScreen = true,
		enableMainCamera = true,
		MutexDisplay = true
	},
	[UIConst.UI_ID_PVP_MENU] = {
		blockCommonQuit = true,
		uiSceneName = UISceneConst.PVP_TEAM_SCENE,
		uiSceneResId = AddressDataConst.PVP_MAIN_PET_NAME
	},
	[UIConst.UI_ID_TEAM_ROOM] = {
		hairLayerCount = 8,
		fullScreen = true,
		blockCommonQuit = true,
		addBlackChange = {
			0.1,
			0.3
		},
		uiSceneName = UISceneConst.TEAM_ROOM_SCENE,
		uiSceneResId = AddressDataConst.TeamRoomScene
	},
	[UIConst.UI_ID_PET_TRAINING_NEW] = {
		bgm = "BGM_UI_GrowthInterface",
		keepUISceneOnPanelCovered = true,
		uiSceneName = UISceneConst.PET_MANAGEMENT_TRAINING_SCENE2,
		uiSceneResId = AddressDataConst.UI_PET_MANAGEMENT_TRAINING_SCENE2
	},
	[UIConst.UI_ID_PET_INHERITANCE_MAIN] = {
		orderWidget = 1000,
		timeStop = 1,
		fullScreen = true,
		resID = "$UI_Pb_PetManage_InheritWait.prefab",
		module = "petInheritMain",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_INHERITANCE_MAIN_SCENE,
		uiSceneResId = AddressDataConst.PET_EXCHANGE_WAIT_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_INHERITANCE_CHOOSE] = {
		orderWidget = 1000,
		timeStop = 1,
		resID = "$UI_Pb_PetManage_Inherit_SelPet.prefab",
		module = "petInheritChoose",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_INHERITANCE_CHOOSE_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_INHERITANCE_RESULT] = {
		resID = "$UI_Pop_PetManage_Inherited.prefab",
		orderWidget = 1000,
		timeStop = 1,
		module = "petInheritResult",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_EVOLVE_PET_SHOW] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_Manual_Evolve_PetShowNew.prefab"
	},
	[UIConst.UI_ID_PVP_BATTLE] = {
		resID = "$UI_Pb_PVP.prefab"
	},
	[UIConst.UI_ID_PVP_CHOSE] = {
		blockCommonQuit = true,
		uiSceneName = UISceneConst.PVP_BP_SCENE,
		uiSceneResId = AddressDataConst.PVP_MAIN_CHOSE_BP
	},
	[UIConst.UI_ID_CREATE_PLAYER_PANEL] = {
		resID = "$UI_Pb_Avatar_Naming.prefab",
		isModel = true,
		fullScreen = false,
		module = "createPlayer",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTO_SHOW] = {
		resID = "$UI_Pb_Photography_VideoDetails.prefab",
		module = "photoShow",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CHAT_PHOTOGRAPH] = {
		resID = "$UI_Popup_Chat_Photograph_View.prefab",
		module = "chatPhotograph",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TRAIT_POPUP_DETAIL] = {
		resID = "$UI_Pb_Popup_HabitDetails.prefab",
		fullScreen = true,
		module = "traitPopupDetail",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SHOP_MAIN] = {
		orderWidget = 1000,
		fullScreen = true,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SHOP_TRANS] = {
		resID = "$UI_Pb_Shop_ARKTransition.prefab",
		orderWidget = 10001,
		module = "shopTrans",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_SHOP_ARK] = {
		resID = "$UI_Pb_Shop_ARK.prefab",
		orderWidget = 1000,
		fullScreen = true,
		module = "shopARK",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.AFK_SHOP_SCENE
	},
	[UIConst.UI_ID_TOWER_BUFF_DETAIL] = {
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FUNC_MENU_UNLOCK] = {
		resID = "$UI_Pb_Function_Unlock.prefab",
		module = "funcMenuUnlock",
		fullScreen = true,
		blockCommonQuit = true,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_DUNGEON_INVITE] = {
		resID = "$UI_Node_TeamRoom_InviteFloat.prefab",
		fullScreen = false,
		module = "dungeonInvite",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_OVERVIEW] = {
		resID = "$UI_Pb_PetManual_Overview.prefab",
		fullScreen = true,
		module = "petOverview",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_MANUAL_SHARE] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_PetManual_Share.prefab",
		needRaycaster = false,
		fullScreen = false,
		module = "petManualShare",
		gamepadPass = true,
		ignore = true,
		isModel = false,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PUZZLE] = {
		resID = "$UI_Pb_Jigsaw.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "puzzle",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_PLATEINFO] = {
		resID = "$UI_Pb_Home_PlateInfo.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandPlateInfo",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_COMMON_CONFIRM] = {
		resID = "$UI_Pb_Common_Tip_Warn.prefab",
		blockCommonQuit = true,
		timeStop = 1,
		fullScreen = true,
		module = "commonConfirm",
		orderWidget = 2000,
		syncLoad = true,
		enableMainCamera = true,
		isModel = true,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_DIALOGUE_SKIP] = {
		resID = "$UI_Pb_Dialogue_Skip.prefab",
		blockCommonQuit = true,
		timeStop = 1,
		fullScreen = true,
		module = "dialogueSkip",
		orderWidget = 2000,
		syncLoad = true,
		enableMainCamera = true,
		isModel = true,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_CONFIRM] = {
		orderWidget = 1000,
		ignore = true,
		resID = "$UI_Pop_PetSave_Confirm.prefab",
		module = "petConfirm",
		uiType = UIConst.INFOS_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_FUNC_MENU] = {
		fullScreen = false,
		resID = "$UI_Pb_FunMenu_New.prefab",
		forceShowTips = true,
		MutexDisplay = false,
		blockCommonQuit = true,
		hideTipAreas = UIConst.FUNC_MENU_HIDE_TIP
	},
	[UIConst.UI_ID_CHANGE_AVATAR] = {
		resID = "$UI_Pb_Popup_Menu_ChangeAvatar.prefab",
		module = "changeAvatar",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GAMEPLAY_PROGRESS] = {
		resID = "$UI_Pb_Popup_CommonInterobject_Countdown.prefab",
		ignore = true,
		module = "gameplayProgress",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_STATION_BUFF_COUNTDOWN] = {
		resID = "$UI_Pb_Popup_StationBuff_CountDown.prefab",
		ignore = true,
		module = "stationBuffCountDown",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_SOUND_GAME] = {
		resID = "$UI_Pb_Hud_GameMod_Music.prefab",
		ignore = true,
		module = "soundGame",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORKSHOP_DESIGN] = {
		resID = "$UI_Pb_Avatar_Design_Entrance.prefab",
		fullScreen = true,
		module = "workShopDesign",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORKSHOP_COSTUME_STAIN] = {
		resID = "$UI_Pb_Avatar_Dress_Design.prefab",
		fullScreen = true,
		module = "workShopCostumeStain",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORKSHOP_SAVE_PRESET] = {
		resID = "$UI_Pop_Avatar_Design_SaveData.prefab",
		fullScreen = true,
		module = "workShopSavePreset",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORKSHOP_COVER_PRESET] = {
		resID = "$UI_Pop_Avatar_Design_CoverData.prefab",
		fullScreen = true,
		module = "workShopCoverPreset",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_EXCHANGE_SELECT] = {
		resID = "$UI_Pb_PetExchange_Select.prefab",
		fullScreen = true,
		module = "petExchangeSelect",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_EXCHANGE_WAIT] = {
		resID = "$UI_Pb_PetExchange_Wait.prefab",
		fullScreen = true,
		blockCommonQuit = true,
		module = "petExchangeWait",
		uiSceneName = UISceneConst.PET_EXCHANGE_WAIT_SCENE,
		uiSceneResId = AddressDataConst.PET_EXCHANGE_WAIT_SCENE_Prefab,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_EXCHANGE_COUNTDOWN] = {
		resID = "$UI_Pb_Exchange_CountDown.prefab",
		blockCommonQuit = true,
		module = "petExchangeCountdown",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_EXCHANGE_TIP] = {
		gamepadPass = true,
		resID = "$UI_Node_PetExchange_Tips.prefab",
		keepTextLinkOnOpen = true,
		ignore = true,
		module = "petExchangeTip",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_VARIANT_PROCESS] = {
		resID = "$UI_Pb_MainClose.prefab",
		fullScreen = true,
		keepUISceneOnPanelCovered = true,
		module = "petVariantProcess",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_VARIANT_PROCESS_SCENE,
		uiSceneResId = AddressDataConst.PET_VARIANT_PROCESS_SCENE
	},
	[UIConst.UI_ID_PET_VARIANT_RESULT] = {
		resID = "$UI_Pb_Popup_Levelup_New.prefab",
		fullScreen = true,
		module = "petVariantResult",
		uiType = UIConst.PANEL_LAYER,
		addBlurBg = {
			1
		}
	},
	[UIConst.UI_ID_PET_GIFT_TIPS] = {
		gamepadPass = true,
		resID = "$UI_Node_Tip_PetCharInfo_Home.prefab",
		keepTextLinkOnOpen = true,
		ignore = true,
		module = "petGiftTips",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_GIFT_TIPS_RECOMMEND] = {
		resID = "$UI_Node_PetCharacter_Tips.prefab",
		keepTextLinkOnOpen = true,
		ignore = true,
		module = "petGiftTipsRecommend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GUIDE_PANEL] = {
		hideTipAreas = {
			TipAreaConst.AREAS.A1,
			TipAreaConst.AREAS.A2,
			TipAreaConst.AREAS.A1I,
			TipAreaConst.AREAS.B,
			TipAreaConst.AREAS.BI
		}
	},
	[UIConst.UI_ID_PROP_SELECT] = {
		resID = "$UI_Pop_Map_LeylinesTree_AddProp.prefab",
		module = "propSelectCom",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CAPTURE_BALL] = {
		resID = "$UI_Node_Hud_BallOpen.prefab",
		platformSensitive = true,
		ignore = true,
		module = "captureBall",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_THROW_PANEL] = {
		resID = "$UI_Pb_Hud_Panel_Throw.prefab",
		platformSensitive = true,
		ignore = true,
		module = "throwPanel",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_CRAWL] = {
		resID = "$UI_Node_Hud_CrawlPanel.prefab",
		platformSensitive = true,
		ignore = true,
		module = "crawl",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_QTE_TIMELINE] = {
		resID = "$UI_Pb_RapidClick.prefab",
		fullScreen = true,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "qteTimeline",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_AVATAR] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_AVATAR_MAIN] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_Avatar_PinchFace_Entrance.prefab",
		module = "avatarMain",
		keepUISceneOnPanelCovered = true,
		fullScreenKeepBgm = true,
		uiType = UIConst.PANEL_LAYER,
		addBlackChange = {
			0.1,
			0.3
		},
		uiSceneName = UISceneConst.AVATAR_SCENE,
		uiSceneResId = AddressDataConst.AVATAR_ACCESSORY_RES
	},
	[UIConst.UI_ID_APPEARANCE_PREVIEW] = {
		resID = "$UI_Pb_Appearance_Preview.prefab",
		fullScreen = true,
		module = "appearancePreview",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_AVATAR_TIP] = {
		resID = "$UI_Pop_Avatar_PinchFace_Save.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "avatarTip",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_ACCESSORY] = {
		resID = "$UI_Pb_Avatar_PetAccessories.prefab",
		fullScreen = true,
		module = "accessoryPet",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_ACCESSORY_PRESET] = {
		resID = "$UI_Pb_Avatar_Panel_Outfit.prefab",
		fullScreen = true,
		module = "accessoryPetPreset",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ACCESS_PET_BOX] = {
		resID = "$UI_Pb_Avatar_PetBox.prefab",
		fullScreen = true,
		module = "accessoryPetBox",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SKIP_PANEL] = {
		resID = "$UI_Pb_SkipPanel.prefab",
		blockCommonQuit = true,
		module = "SkipPanel",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_SUBTITLES_PANEL] = {
		resID = "$UI_Pb_Subtitles.prefab",
		isModel = false,
		ignore = true,
		syncLoad = true,
		module = "SubtitlesPanel",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_AVATAR_ANDBOOK] = {
		resID = "$UI_Popup_Avatar_Illustrated_Andbook.prefab",
		fullScreen = true,
		module = "AvatarAndbook",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_ITEM_VIEWER] = {
		resID = "$UI_Pb_ItemView.prefab",
		fullScreen = true,
		module = "itemViewer",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.ITEM_VIEWER_SCENE,
		uiSceneResId = AddressDataConst.ITEM_VIEWER_CONTAINER,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_PIECES_ITEM_PANEL] = {
		resID = "$UI_Pb_FragmentInfo.prefab",
		fullScreen = true,
		module = "PiecesItemTip",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_NPC_EVENT_CHAIN] = {
		resID = "$UI_Pb_Npc_ViewEvents.prefab",
		orderWidget = 10,
		fullScreen = true,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "QuestNpcEventChain",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_OPEN_SPECIAL_TRAIN_PANEL] = {
		resID = "$UI_Pb_Train_MainPanel.prefab",
		fullScreen = true,
		blockCommonQuit = true,
		module = "SpecialTrainNew",
		orderWidget = 10,
		enableMainCamera = true,
		uiSceneName = UISceneConst.PET_SPECIAL_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_SPECIAL_TRAIN_SCENE_Prefab,
		uiType = UIConst.PANEL_LAYER,
		functionID = Const.FUNCTION_IDS.SPECIALTRAIN,
		addBlackChange = {
			0.1,
			0.3
		}
	},
	[UIConst.UI_ID_SPECIAL_TRAIN_CHAPTER_TIP_PANEL] = {
		resID = "$UI_Pb_Train_ChapterTips.prefab",
		isModel = false,
		module = "SpecialTrainChapterTip",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SPECIAL_TRAIN_SECTION_UNLOCKED_WATER] = {
		isModel = false,
		resID = "$UI_Pb_SectionUnlocked_Water.prefab",
		fullScreen = true,
		module = "SpecialTrainSectionUnlocked",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INVENTORY_ITEM_USE] = {
		resID = "$UI_Pop_Inventory_ItemUse_New.prefab",
		fullScreen = true,
		module = "InventoryItemUse",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_QR_CODE] = {
		resID = "$UI_Pb_QRCode.prefab",
		fullScreen = true,
		module = "QRCode",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INVENTORY_DECOMPOSE] = {
		resID = "$UI_Pop_InventoryRecycle_Confirm.prefab",
		fullScreen = true,
		module = "InventoryDecompose",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INVENTORY_PET_PROP_USE] = {
		resID = "$UI_Pb_Inventory_UseProp.prefab",
		fullScreen = true,
		module = "InventoryPetPropUse",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PET_PROP_USE_RESULT] = {
		resID = "$UI_Pb_Popup_UseProp.prefab",
		fullScreen = true,
		module = "PetPropUseResult",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INVENTORY] = {
		blockCommonQuit = true,
		blurBg = true,
		enableMainCamera = true,
		resID = "$UI_Pb_Inventory_New.prefab",
		functionID = Const.FUNCTION_IDS.BAG
	},
	[UIConst.UI_ID_ELEMENT_STRENGTHEN_DETAILS] = {
		resID = "$UI_Pop_ElementStrengthen_Details.prefab",
		module = "elementStrengthenDetails",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_CHANGE_FORM] = {
		resID = "$UI_Pb_Popup_PetRaising.prefab",
		fullScreen = true,
		module = "PetChangeForm",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_CHANGE_FORM_SMALL] = {
		resID = "$UI_Pb_Popup_PetRaisingSmall.prefab",
		fullScreen = true,
		module = "PetChangeFormSmall",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PVP_FRIEND] = {
		resID = "$UI_Pb_Popup_PvpBattle_InviteFriends.prefab",
		fullScreen = true,
		module = "pvpFriend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_AI_ASSISTANT] = {
		resID = "$UI_Node_Guide_Plot.prefab",
		lockCursor = true,
		orderWidget = 10,
		blockCommonQuit = true,
		module = "aiAssistant",
		uiType = UIConst.SCENE_LAYER,
		hideTipAreas = {
			TipAreaConst.AREAS.B,
			TipAreaConst.AREAS.BI
		}
	},
	[UIConst.UI_ID_SURVEY] = {
		resID = "$UI_Pb_Popup_ResearchTime.prefab",
		fullScreen = true,
		module = "Survey",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_ANNOUNCEMENT] = {
		resID = "$UI_Pb_Popup_GameAnnouncement.prefab",
		fullScreen = true,
		blurBg = true,
		module = "announcement",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CATCHBOSS] = {
		resID = "$UI_Pb_CatchBoss.prefab",
		blockCommonQuit = true,
		orderWidget = 10,
		module = "catchBoss",
		uiType = UIConst.SCENE_LAYER,
		hideTipAreas = {
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_CATCHBOSS_NEW] = {
		resID = "$UI_Pb_CatchBoss_New.prefab",
		orderWidget = 10,
		module = "catchBossNew",
		uiType = UIConst.SCENE_LAYER,
		hideTipAreas = {
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_BRANCH_LINE] = {
		resID = "$UI_Pb_Popup_MapBranchList.prefab",
		orderWidget = 10,
		fullScreen = true,
		module = "branchLine",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PICTURE] = {
		isModel = true,
		resID = "$UI_Pb_Image.prefab",
		blockCommonQuit = true,
		module = "picture",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_PET_DETAIL] = {
		orderWidget = 30,
		fullScreen = true,
		syncLoad = true,
		resID = "$UI_Pb_Train_PetDetails.prefab",
		module = "PetDetailTip",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_TRAIN_PREFERENCE] = {
		resID = "$UI_Pb_Train_Preference.prefab",
		orderWidget = 20,
		fullScreen = true,
		module = "TrainPreference",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_NPC_CALL_MULTIPLE] = {
		resID = "$UI_Pb_AiCommunicate_PhoneCallMultiple.prefab",
		isModel = false,
		ignore = true,
		module = "NpcCallMultiple",
		uiType = UIConst.POPUP_LAYER,
		hideTipAreas = {
			TipAreaConst.EDGE_AREAS.Quest
		}
	},
	[UIConst.UI_ID_VITALITY] = {
		resID = "$UI_Pb_Popup_VitalityValue.prefab",
		isModel = true,
		ignore = true,
		module = "debugVitality",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_VITALITY_V0] = {
		resID = "$UI_Pb_Pop_EnergySystem.prefab",
		module = "vitalityV0",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_VITALITY_GOT] = {
		resID = "$UI_Pb_Pop_EnergySupplement.prefab",
		module = "vitalityGot",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_VITALITY_REDEEM] = {
		resID = "$UI_Pb_Popup_HomeManufacture.prefab",
		module = "vitalityRedeem",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GUIDE_MODE] = {
		resID = "$UI_Pb_GuideSettings.prefab",
		fullScreen = true,
		module = "GuideMode",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CHARACTER_APPEARANCE] = {
		resID = "$UI_Pb_NameIn.prefab",
		isModel = false,
		fullScreen = true,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "QuestCharacterAppearance",
		uiType = UIConst.PANEL_LAYER,
		openAudio = AudioConst.EVENT_CHARACTER_DEBUT
	},
	[UIConst.UI_ID_QUEST_ARRIVAL_TIP] = {
		resID = "$UI_Pb_Dynamic_Text.prefab",
		ignore = true,
		fullScreen = true,
		enableMainCamera = true,
		module = "QuestArrivalTip",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_DEAD_PANEL] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_Reborn_New.prefab"
	},
	[UIConst.UI_ID_APPEARANCE_V2] = {
		hairLayerCount = 8,
		keepUISceneOnPanelCovered = true,
		blockCommonQuit = true,
		addBlackChange = {
			0.1,
			0.3
		},
		uiSceneName = UISceneConst.AVATAR_SCENE,
		uiSceneResId = AddressDataConst.AVATAR_ACCESSORY_RES,
		uiSceneVisibleBypassUIHideKeys = {
			[UIConst.UI_HIDE_KEY.APPEARANCE] = true
		}
	},
	[UIConst.UI_ID_AVATAR_IMPORT] = {
		resID = "$UI_Node_Avatar_LoadData.prefab",
		fullScreen = true,
		module = "avatarImport",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_AVATAR_IMPORT_CONFIRM] = {
		resID = "$UI_Node_Avatar_LoadData_Confirrm.prefab",
		fullScreen = true,
		module = "avatarImportConfirm",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SHARE] = {
		resID = "$UI_Node_Photograph_PhotoShow.prefab",
		fullScreen = true,
		module = "share",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HUD_SCREENSHOT_SHARING] = {
		resID = "$UI_Popup_Hud_Screenshot_Sharing.prefab",
		fullScreen = true,
		module = "hudScreenshotSharing",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_FERTILITY_INCUBATE] = {
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_PetFertility_Incubate.prefab",
		module = "PetFertilityIncubate",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.SOUL_EGG_EVOLUTION_SCENE,
		uiSceneResId = AddressDataConst.UI_EVOLUTION_LIGHT_SCENE
	},
	[UIConst.UI_ID_PET_FERTILITY_INCUBATE_RESULT] = {
		resID = "$UI_Pb_PetFertility_Incubate_ResultGet.prefab",
		blockCommonQuit = true,
		isModel = false,
		module = "PetFertilityIncubateResult",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.SOUL_EGG_EVOLUTION_SCENE,
		uiSceneResId = AddressDataConst.UI_EVOLUTION_LIGHT_SCENE
	},
	[UIConst.UI_ID_PET_FERTILITY_CHOOSE_BALL] = {
		orderWidget = 1000,
		resID = "$UI_Pb_PetFerility_ChooseBall.prefab",
		module = "petFertilityChooseBall",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.SOUL_EGG_EVOLUTION_SCENE,
		uiSceneResId = AddressDataConst.UI_EVOLUTION_LIGHT_SCENE
	},
	[UIConst.UI_ID_PET_FERTILITY_POPUP_CHOOSE_BALL] = {
		resID = "$UI_Pb_Popup_PetFertility_ChooseBall.prefab",
		module = "petFertilityChooseBallPopup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_FERTILITY_HATCH_SCENE_HOST] = {
		resID = "$UI_Pb_MainClose.prefab",
		orderWidget = -2,
		ignore = true,
		isModel = false,
		module = "petFertilityHatchSceneHost",
		uiType = UIConst.SCENE_LAYER,
		uiSceneName = UISceneConst.SOUL_EGG_EVOLUTION_SCENE,
		uiSceneResId = AddressDataConst.UI_EVOLUTION_LIGHT_SCENE
	},
	[UIConst.UI_ID_COMMON_SKIP_PANEL] = {
		openAudio = "",
		isModel = false,
		orderWidget = 1000,
		ignore = true,
		resID = "$UI_Pb_CommonSkipPanel.prefab",
		blockCommonQuit = true,
		module = "CommonSkip",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_BLACK_SCREEN_SKIP_PANEL] = {
		resID = "$UI_Pb_BlackScreen_Skip.prefab",
		orderWidget = 2000,
		forceHideTips = true,
		fullScreen = true,
		module = "BlackScreenSkip",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_LIVE_STREAMING] = {
		resID = "$UI_Pb_LiveStreaming.prefab",
		blockCommonQuit = true,
		orderWidget = 9,
		fullScreen = true,
		enableMainCamera = true,
		module = "LiveStreaming",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_DIALOGUE_ID] = {
		resID = "$UI_Pb_Dialogue_ID.prefab",
		blockCommonQuit = true,
		orderWidget = 10000,
		ignore = true,
		module = "DialogueID",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_FERTILITY] = {
		resID = "$UI_Pb_PetFertility_Incubator.prefab",
		uiSceneName = UISceneConst.PET_BALL_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_BALL_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_ROG_ULTIMATE_UPGRADE] = {
		fullScreen = false,
		blockCommonQuit = true,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_ROG_ULTIMATE_UNLOCK] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_PET_SELECTION_PANEL_NEW] = {
		resID = "$UI_Pb_PetSelection_UI.prefab",
		fullScreen = true,
		noBgmAttenuation = true,
		module = "PetSelectionPanelNew",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_SKILL_REPLACE_QUICK] = {
		gamepadModel = true,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PLAYER_LV_REWARD] = {
		resID = "$UI_Pb_PersonalLevelUp.prefab",
		fullScreen = true,
		bgm = "BGM_Panel_PlayerEnhancement",
		module = "playerLvReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PLAYER_ASSESS] = {
		resID = "$UI_Tips_Assessment_Page_Popup.prefab",
		fullScreen = true,
		module = "playerAssess",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOMELAND_EDITOR] = {
		blockCommonQuit = true,
		allowNavWithMouse = true,
		fullScreen = true,
		resID = "$UI_Pb_Home_Editor.prefab",
		enableMainCamera = true,
		module = "homelandEditor",
		uiType = UIConst.PANEL_LAYER,
		openAudio = AudioConst.EVENT_HOME_ARCHITECTURE_MODEL
	},
	[UIConst.UI_ID_HOMELAND_PLACE_EDITOR] = {
		resID = "$UI_Pb_Home_Placement.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandPlacement",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_MULTI_SELECT] = {
		resID = "$UI_Pb_Home_MultipleChoice.prefab",
		allowNavWithMouse = true,
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandMultiSelect",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SET_FORMULA] = {
		resID = "$UI_Pb_Popup_HomeItemSet.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandSetFormula",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_FACILITY_INFO] = {
		resID = "$UI_Pb_Home_ItemInfo.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandFacilityInfo",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_FACILITY_INFO_TIP] = {
		resID = "$UI_Node_HomeItemState.prefab",
		keepTextLinkOnOpen = true,
		orderWidget = 98,
		ignore = true,
		module = "homelandFacilityInfoTip",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HOME_FACILITY_SET_PET] = {
		resID = "$UI_Pb_PetSelectPanel2.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandFacilitySelectPet",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_HOME_FACILITY_INFO_DETAIL] = {
		resID = "$UI_Node_HomeItemStateDetails.prefab",
		keepTextLinkOnOpen = true,
		orderWidget = 98,
		ignore = true,
		module = "homelandFacilityInfoDetail",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HOME_MUSIC_PLAYER] = {
		resID = "$UI_Pop_Home_MusicPlayer.prefab",
		isModel = true,
		fullScreen = false,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "homeMusicPlayer",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_GASHAPON] = {
		resID = "$UI_Pb_Home_EggMachine.prefab",
		isModel = true,
		fullScreen = false,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "homeGashapon",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_GASHAPON_RULE] = {
		resID = "$UI_Pop_Home_EggMachine.prefab",
		fullScreen = false,
		noBgmAttenuation = true,
		module = "homeGashaponRule",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOMELAND_PET_MANAGEMENT_NEW] = {
		resID = "$UI_Pb_Home_ManagePet.prefab",
		fullScreen = true,
		module = "homelandPetManageNew",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_HOMELAND_PLOT_MANAGEMENT_NEW] = {
		resID = "$UI_Pb_Home_ManagePlot.prefab",
		fullScreen = true,
		module = "homelandPlotManageNew",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_AREA_MANAGE] = {
		fullScreen = true,
		module = "homelandAreaManage",
		resID = AddressDataConst.HOME_UI_PANEL_AREA,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_FURNITURE_DESIGN] = {
		resID = "$UI_Pb_Home_FurnitureDesign.prefab",
		fullScreen = true,
		module = "homelandFurnitureDesign",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_FURNITURE_COMPOSE_DETAIL] = {
		resID = "$UI_Pb_Home_FurnitureCompose.prefab",
		fullScreen = true,
		module = "homelandFurnitureComposeDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_FURNITURE_COMPLETE] = {
		resID = "$UI_Pb_Home_FurnitureComplete.prefab",
		fullScreen = true,
		module = "homelandFurnitureComplete",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_FURNITURE_COMPLETE_CONFIRM] = {
		resID = "$UI_Pb_Home_FurnitureCompleteConfirm.prefab",
		isModel = true,
		fullScreen = false,
		module = "homelandFurnitureCompleteConfirm",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PVP_PET_SET] = {
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_HOME_INVENTORY] = {
		resID = "$UI_Pb_Home_WareHouse.prefab",
		fullScreen = true,
		module = "homelandInventory",
		uiType = UIConst.PANEL_LAYER,
		openAudio = AudioConst.EVENT_HOME_STOREHOUSE_OPEN
	},
	[UIConst.UI_ID_GAMEPAD_MENU] = {
		resID = "$UI_Node_Hud_Function_Console.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "gamepadMenu",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_GAMEPAD_MENU_NEW] = {
		resID = "$UI_Pb_Hud_Function_Wheel_Console.prefab",
		isModel = true,
		orderWidget = 8000,
		fullScreen = true,
		enableMainCamera = true,
		module = "gamepadMenuNew",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HOMELAND_PET_ACTION] = {
		resID = "$UI_Pb_Home_PetReport_In.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandPetAct",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_LEVEL_UP] = {
		resID = "$UI_Pb_Popup_Home_ItemUpGrade.prefab",
		fullScreen = true,
		module = "homelandLevelUp",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOMELAND_EDITOR_TOPLOGO] = {
		orderWidget = -1,
		syncLoad = true,
		module = "homelandEditorTopLogo",
		resID = AddressDataConst.HOME_EDITOR_TOPLOGO_PANEL,
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_HOMELAND_EDITOR_SETTING] = {
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandEditorSetting",
		resID = AddressDataConst.HOME_EDITOR_SETTING,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_PLAYER_EDITOR_SETTING] = {
		resID = "$UI_Pop_Home_SettingEdit.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "homelandPlayerEditorSetting",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_FURNITURE_STORE] = {
		resID = "$UI_Node_Home_FurnitureStore.prefab",
		addBlackChangeOnClose = true,
		module = "homelandFurnitureStore",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.FURNITURE_STORE_SCENE,
		uiSceneResId = AddressDataConst.ITEM_VIEWER_CONTAINER,
		addBlackChange = {
			0.1,
			0.5
		}
	},
	[UIConst.UI_ID_HOMELAND_MAIN_PAGE] = {
		resID = "$UI_Pb_Home_CampingCar_Main.prefab",
		fullScreen = true,
		keepUISceneOnPanelCovered = true,
		module = "homelandMainPage",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.HOME_CAR_SCENE,
		uiSceneResId = AddressDataConst.UI_HOME_CAR_SCENE,
		addBlackChange = {
			0.1,
			0.5
		}
	},
	[UIConst.UI_ID_HOMELAND_CAR_LEVEL_UP] = {
		resID = "$UI_Pb_Home_CampingCar_Expansion.prefab",
		fullScreen = true,
		module = "homeCarLevelUp",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.HOME_CAR_SCENE,
		uiSceneResId = AddressDataConst.UI_HOME_CAR_SCENE
	},
	[UIConst.UI_ID_HOMELAND_CAR_COMP_LEVEL_UP] = {
		resID = "$UI_Pb_Home_CampingCar_Levelup.prefab",
		fullScreen = true,
		module = "homeCarLevelUpComp",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.HOME_CAR_SCENE,
		uiSceneResId = AddressDataConst.UI_HOME_CAR_SCENE
	},
	[UIConst.UI_ID_HOME_ORDER] = {
		resID = "$UI_Pb_HomeOrder.prefab",
		fullScreen = true,
		module = "homeOrder",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK] = {
		resID = "$UI_Pb_HomeCollection_Main.prefab",
		fullScreen = true,
		keepUISceneOnPanelCovered = true,
		module = "homeBook",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.FURNITURE_STORE_SCENE,
		uiSceneResId = AddressDataConst.ITEM_VIEWER_CONTAINER
	},
	[UIConst.UI_ID_HOME_SEASON_COLLECTIONCROP] = {
		resID = "$UI_Pb_HomeCollection_SeasonMain.prefab",
		fullScreen = true,
		module = "homelandCollectionCrop",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_COLLECTIONCROP_DETAIL] = {
		resID = "$UI_Pb_HomeCollection_SeasonDetails.prefab",
		fullScreen = true,
		module = "homelandCollectionCropDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_COLLECTIONCROP_DECOMPOSE] = {
		resID = "$UI_Pop_HomeCollection_Decompose.prefab",
		fullScreen = true,
		module = "homelandCollectionCropDecompose",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_FURNITURE_SET] = {
		resID = "$UI_Pb_HomeCollection_FurnitureSet.prefab",
		fullScreen = true,
		module = "homeBookFurnitureSet",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_SCORE_REWARD] = {
		resID = "$UI_Pb_HomeCollection_ScoreReward.prefab",
		fullScreen = true,
		module = "homeBookScoreReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_SCORE_POPUP] = {
		resID = "$UI_Pop_HomeCollection_Score.prefab",
		fullScreen = true,
		module = "homeBookScorePopup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_SEASON] = {
		resID = "$UI_Pb_HomeCollection_Season.prefab",
		fullScreen = true,
		keepUISceneOnPanelCovered = true,
		module = "homeBookSeason",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.FURNITURE_STORE_SCENE,
		uiSceneResId = AddressDataConst.ITEM_VIEWER_CONTAINER
	},
	[UIConst.UI_ID_HOME_BOOK_SEASON_SWITCH] = {
		resID = "$UI_Pb_HomeCollection_SeasonSwitch.prefab",
		fullScreen = true,
		module = "homeBookSeasonSwitch",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_CROP_DETAIL] = {
		resID = "$UI_Pb_HomeCollection_DetailsCrop.prefab",
		fullScreen = true,
		module = "homeBookCropDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_BOOK_FURNITURE_DETAIL] = {
		resID = "$UI_Pb_HomeCollection_DetailsSuit.prefab",
		fullScreen = true,
		module = "homeBookFurnitureDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_PET_ELEMENT_ABILITY] = {
		resID = "$UI_Pop_Home_PetElementAbility.prefab",
		module = "homePetElementAbility",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_PET_APPEARANCE_ABILITY] = {
		resID = "$UI_Pop_Home_PetAppearanceAbility.prefab",
		module = "homePetAppearanceAbility",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_INTIMACY] = {
		resID = "$UI_Pb_Popup_PetIntimacy.prefab",
		isModel = true,
		orderWidget = 2001,
		module = "petIntimacy",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HOME_PLANTS_MANUAL_DETAIL] = {
		resID = "$UI_Pb_Home_PokedexDetails.prefab",
		module = "homePlantsManualDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_PLANTS_SEND] = {
		resID = "$UI_Pb_HomeCollection_Friendl_Popup.prefab",
		module = "homePlantsSend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOMECAMP_INVITE_FRIEND] = {
		resID = "$UI_Pop_Home_Station_InviteFriend.prefab",
		module = "homeCampInviteFriend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOMECAMP_STATION_SETTING] = {
		resID = "$UI_Pop_Home_StationSetting.prefab",
		module = "homeCampStationSetting",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_MAIN_PAGE] = {
		fullScreen = true,
		module = "homelandSeasonMainPage",
		resID = AddressDataConst.HOME_ID_SEASON_MAIN_PAGE,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_INTRO] = {
		fullScreen = true,
		module = "homelandSeasonIntro",
		resID = AddressDataConst.HOME_ID_SEASON_INTRO,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_CELEBRATION_PREPARE] = {
		resID = "$UI_Pop_Home_SeasonalEvent_HarvestInvite.prefab",
		module = "homelandSeasonCelebrationPrepare",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_CELEBRATION_INVITE] = {
		resID = "$UI_Pop_Home_Station_InviteFriend.prefab",
		module = "homelandSeasonCelebrationInvite",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_CELEBRATION_START] = {
		resID = "$UI_Pb_Hud_HomeSeasonalEvent_Tips.prefab",
		module = "homelandSeasonCelebrationStart",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_DAILY_TASK] = {
		resID = "$UI_Pb_Home_SeasonalEvent_Daily.prefab",
		fullScreen = true,
		module = "homelandSeasonDailyTask",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_PREPARE] = {
		resID = "$UI_Pb_Home_SeasonalEvent_Prepare.prefab",
		fullScreen = true,
		module = "homelandSeasonPrepare",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_PARTY] = {
		resID = "$UI_Pop_Home_SeasonalEvent_Harvest.prefab",
		module = "homelandSeasonParty",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_STATION_BUILD] = {
		resID = "$UI_Pb_HomeCollection_SeasonBuild.prefab",
		fullScreen = true,
		module = "homeSeasonStationBuild",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_SEASON_STATION_CONSECRATE] = {
		resID = "$UI_Pb_HomeCollection_Consecrate.prefab",
		fullScreen = true,
		module = "homeSeasonStationConsecrate",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TOWER_STAGE_INFO] = {
		resID = "$UI_Pb_Tower_PairView.prefab"
	},
	[UIConst.UI_ID_TOWER_PAUSE] = {
		resID = "$UI_Pb_PausePanel.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "towerPause",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PAUSE_PANEL] = {
		resID = "$UI_Pb_PausePanel.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "pausePanel",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FUNC_MENU_EXIT] = {
		resID = "$UI_Pop_FunMenu_Exit.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "funMenuExit",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CASH_SHOP] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop.prefab",
		module = "cashShop",
		keepUISceneOnPanelCovered = true,
		mobileHighQuality = true,
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		addBlackChange = {
			0.1,
			0.3
		},
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_CASH_GIFT] = {
		resID = "$UI_Pop_GiftDetails.prefab",
		module = "cashGift",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_SEARCH] = {
		resID = "$UI_Node_CashShop_SearchAppearance.prefab",
		module = "cashSearch",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_FILTER] = {
		resID = "$UI_Node_CashShop_FilterSort.prefab",
		module = "cashFilter",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_ACCESSORY_ADJUST] = {
		resID = "$UI_Pb_CashShop_Accessory.prefab",
		module = "cashShopAccessoryAdjust",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CASH_CONFIRMATION_SCREEN] = {
		resID = "$UI_Pb_Confirmation_Screen.prefab",
		module = "cashConfirmationScreen",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_CART] = {
		resID = "$UI_Pop_ManageCart.prefab",
		module = "cashCart",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_CART_DISCOUNT] = {
		resID = "$UI_Pop_ManageCart_Discount.prefab",
		module = "cashCartDiscount",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CASH_SHOP_PENALTY_TIP] = {
		resID = "$UI_Node_TextInfo.prefab",
		module = "cashShopPenaltyTip",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PAYMENT_DEDUCT] = {
		resID = "$UI_Pb_PaymentPanell_Deduct.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		forceHideOtherUI = true,
		module = "paymentDeduct",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_LOTTERY] = {
		resID = "$UI_Pb_Event_Lottery_Panel.prefab",
		fullScreen = true,
		module = "lottery",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.LOTTERY_SCENE
	},
	[UIConst.UI_ID_LOTTERY_OTHER_REWARD] = {
		resID = "$UI_Pb_Popup_Event_Lottery.prefab",
		module = "lotteryOtherReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOTTERY_SHOP] = {
		resID = "$UI_Pb_Event_Lottery_Shop.prefab",
		fullScreen = true,
		module = "lotteryShop",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_LOTTERY_REWARD] = {
		resID = "$UI_Pop_Event_Lottery_Reward.prefab",
		module = "lotteryReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOTTERY_REWARD_SHARE] = {
		resID = "$UI_Pop_Event_Lottery_Reward_Share.prefab",
		module = "lotteryRewardShare",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOTTERY_RESULT] = {
		resID = "$UI_Pb_Event_Lottery_Result.prefab",
		module = "lotteryResult",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOTTERY_HISTORY] = {
		resID = "$UI_Pop_Lottery_History.prefab",
		module = "lotteryHistory",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOTTERY_SHARE_REWARD] = {
		resID = "$UI_Pop_Lottery_Reward.prefab",
		module = "lotteryShareReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BP_PERMIT] = {
		resID = "$UI_Pb_BP_Permit_Panel.prefab",
		fullScreen = true,
		keepUISceneOnPanelCovered = true,
		module = "battlePass",
		functionID = Const.FUNCTION_IDS.BATTLEPASS,
		addBlackChange = {
			0.1,
			0.1
		},
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.BP_SCENE,
		uiSceneResId = AddressDataConst.BATTLE_PASS_RES
	},
	[UIConst.UI_ID_BP_EXCHANGE] = {
		resID = "$UI_Pb_BP_CashShop_Exchange.prefab",
		module = "bpExchange",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_BP_CORE_REWARD] = {
		resID = "$UI_Pb_BP_CoreReward.prefab",
		module = "coreReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BP_OBTAIN] = {
		resID = "$UI_Pb_BP_ObtainPanel.prefab",
		module = "bpObtain",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BUY_LV] = {
		resID = "$UI_Pop_PurchaseLevel.prefab",
		module = "bpBuyLv",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_BP_GIFT] = {
		resID = "$UI_Pop_BP_Gift.prefab",
		module = "bpGift",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BP_PURCHASE] = {
		resID = "$UI_Pb_BP_PurchasePage_Panel.prefab",
		fullScreen = true,
		module = "bpPurchase",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.BP_PURCHASE_SCENE,
		uiSceneResId = AddressDataConst.BATTLE_PASS_RES2
	},
	[UIConst.UI_ID_GIFT_PACK_REWARD] = {
		resID = "$UI_Pop_GiftPack.prefab",
		module = "giftPackReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BP_Get] = {
		resID = "$UI_Pb_Event_Get_Panel.prefab",
		module = "bpGet",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_Morphling] = {
		resID = "$UI_Pb_Hud_Morphling.prefab",
		ignore = true,
		module = "Morphling",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_SEASON_LOBBY] = {
		resID = "$UI_Pb_Event_Season.prefab",
		fullScreen = true,
		module = "SeasonLobby",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SEASON_SHOP] = {
		resID = "$UI_Pb_Event_Season_Shop.prefab",
		fullScreen = true,
		module = "seasonShop",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SEASON_CALENDAR] = {
		resID = "$UI_Pop_Event_Season_Overview.prefab",
		fullScreen = true,
		blurBg = true,
		module = "seasonCalendar",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SEASON_ACHIEVEMENT] = {
		resID = "$UI_Pb_Event_Season_Achievement.prefab",
		fullScreen = true,
		module = "seasonAchievement",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SEASON_HEAD_TIPS] = {
		resID = "$UI_Pop_Event_Season_Tips2.prefab",
		fullScreen = true,
		module = "SeasonHeadTips",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN] = {
		resID = "$UI_Pb_Event_Halloween_Room.prefab",
		fullScreen = true,
		module = "EventHalloween",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN_TASK] = {
		resID = "$UI_Pop_Event_Halloween.prefab",
		fullScreen = true,
		module = "EventHalloweenTask",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN_COLLECTION] = {
		resID = "$UI_Pb_Event_Halloween_Collection.prefab",
		fullScreen = true,
		module = "EventHalloweenCollection",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN_PERFUME_BLENDING] = {
		resID = "$UI_Pb_Event_Halloween_PlayGame.prefab",
		fullScreen = true,
		module = "EventHalloweenPerfumeBlending",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN_PERFUME_RESULT] = {
		resID = "$UI_Pb_Event_Halloween_Settlement.prefab",
		fullScreen = false,
		module = "EventHalloweenPerfumeResult",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_EVENT_COLLABORATE_TASK] = {
		resID = "$UI_Pb_Popup_Collaborate.prefab",
		isModel = true,
		module = "eventCollaborateTask",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_EVENT_COLLABORATE_CARD] = {
		resID = "$UI_Pop_Event_Collaborate_Card.prefab",
		isModel = true,
		module = "eventCollaborateCard",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_EVENT_RETURN] = {
		resID = "$UI_Pb_Event_Return_Panel.prefab",
		fullScreen = true,
		module = "EventReturn",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_RETURN_POP] = {
		resID = "$UI_Pop_Event_Return_Emil.prefab",
		isModel = true,
		blockCommonQuit = true,
		fullScreen = true,
		enableMainCamera = true,
		module = "EventReturnPop",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TOWER_LEVEL_DETAIL] = {
		resID = "$UI_Pb_Tower_LevelDetail_Frame.prefab",
		module = "towerLevelDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TOWER_WEEKLY_REWARD] = {
		resID = "$UI_Pb_Tower_WeeklyRewards.prefab",
		module = "towerWeeklyReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TOWER_SELECT_PET] = {
		resID = "$UI_Pb_Tower_Team_Modification.prefab",
		module = "towerSelectPet",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_TOWER_SETTLEMENT] = {
		resID = "$UI_Pb_Tower_Settlement.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "towerSettlement",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TOWER_SELECT_STYLE] = {
		resID = "$UI_Pb_Tower_StylePreselection.prefab",
		fullScreen = true,
		module = "towerSelectStyle",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_QUEST_VLOG] = {
		resID = "$UI_Pb_VlogShow.prefab",
		fullScreen = true,
		noBgmAttenuation = true,
		module = "QuestVlog",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_MAP_AREA_FILTER] = {
		resID = "$UI_Popup_Quest_Place_Filtrate.prefab",
		gamepadModel = true,
		module = "MapAreaFilter",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_TOWER_EVENT_DIALOGUE] = {
		resID = "$UI_Pb_Tower_Event_Dialogue.prefab",
		blockCommonQuit = true,
		module = "towerEventDialogue",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TOWER_FAST_TRAIN] = {
		resID = "$UI_Pb_Tower_Training_Pop.prefab",
		fullScreen = true,
		module = "towerFastTrain",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TOWER_DAILY_REWARD] = {
		resID = "$UI_Pb_Tower_DailyRewards.prefab",
		fullScreen = true,
		module = "towerDailyReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TOWER_SEASON_WEEKLY_REWARD] = {
		resID = "$UI_Pb_Tower_WeeklyRewards_New_All.prefab",
		module = "towerSeasonWeeklyReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_RECOMMEND_PET] = {
		resID = "$UI_Pb_Popup_Recommend_Aniimo.prefab",
		fullScreen = true,
		module = "recommendPet",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_CARRY_STRENGTH] = {
		resID = "$UI_Pb_PetManage_CarryStrengthen.prefab",
		fullScreen = true,
		bgm = "BGM_UI_GrowthInterface",
		module = "petCarryStrength",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_TRAINING_SCENE2,
		uiSceneResId = AddressDataConst.UI_PET_MANAGEMENT_TRAINING_SCENE2
	},
	[UIConst.UI_ID_PET_CARRY_STRENGTH_RESULT] = {
		resID = "$UI_Pop_PetManage_CarryStrengthen.prefab",
		fullScreen = true,
		module = "petCarryStrengthResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOMELAND_LEVEL_UP_RESULT] = {
		resID = "$UI_Pop_Home_LevelUp_Result.prefab",
		fullScreen = true,
		module = "homelandLevelUpResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_CARRY_ASSIST_STRENGTH] = {
		resID = "$UI_Pb_PetManage_CarryJewel_Compound.prefab",
		fullScreen = true,
		bgm = "BGM_UI_GrowthInterface",
		module = "petCarryAssistStrength",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_TRAINING_SCENE2,
		uiSceneResId = AddressDataConst.UI_PET_MANAGEMENT_TRAINING_SCENE2
	},
	[UIConst.UI_ID_PET_CARRY_ASSIST_STRENGTH_RESULT] = {
		resID = "$UI_Pop_PetManage_CarryJewelCompound.prefab",
		fullScreen = true,
		module = "petCarryAssistStrengthResult",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_CARRY_RECOMMEND] = {
		resID = "$UI_Pop_PetManagement_RecommendBatch.prefab",
		fullScreen = false,
		module = "petRecommendBatchCarry",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_SELECT_BOX] = {
		resID = "$UI_Pop_PetManage_CarryPetBox.prefab",
		fullScreen = true,
		module = "petSelectBox",
		uiType = UIConst.POPUP_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_PLAYER_INFO_CARD] = {
		isModel = false,
		fullScreen = true,
		resID = "$UI_Pb_PlayerInfoCard_Panel.prefab",
		enableMainCamera = true,
		module = "PlayerInfo",
		uiType = UIConst.POPUP_LAYER,
		uiSceneName = UISceneConst.MODEL_SCENE,
		uiSceneResId = AddressDataConst.UI_Model_Scene
	},
	[UIConst.UI_ID_INFO_PLAYER_CARD] = {
		isModel = false,
		resID = "$UI_Pb_InfoPlayer_Card_Panel.prefab",
		gamepadModel = true,
		blockCommonQuit = true,
		enableMainCamera = true,
		module = "infoPlayerCard",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_INFO_PLAYER_MAIN] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_InfoPlayer_Main.prefab",
		blockCommonQuit = true,
		module = "infoPlayerMain",
		keepUISceneOnPanelCovered = true,
		enableMainCamera = true,
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.AVATAR_SCENE,
		uiSceneResId = AddressDataConst.AVATAR_ACCESSORY_RES
	},
	[UIConst.UI_ID_CHANGE_NAME] = {
		resID = "$UI_Pb_Popup_Menu_ChangeName.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "changeName",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_COMMON_TEXT_INPUT] = {
		resID = "$UI_Pb_Popup_Menu_InputText.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "commonTextInput",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_COMMON_TIP_INPUT] = {
		resID = "$UI_Pb_Tips_Input.prefab",
		isModel = true,
		orderWidget = 3000,
		fullScreen = false,
		blockCommonQuit = true,
		module = "commonTipInput",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PLAY_FLUTE] = {
		resID = "$UI_Pb_SocialEncounter_SocialEncounter_Dizi.prefab",
		module = "playFlute",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_SELECT_POPUP] = {
		resID = "$UI_Pb_Chat_Pet_Share_Popup.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "petSelectPopup",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_MANAGEMENT_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.PET_MANAGEMENT_PREVIEW_SCENE_Prefab
	},
	[UIConst.UI_ID_FRIEND_INTIMACY] = {
		resID = "$UI_Popup_ChatFriend_Intimacy.prefab",
		module = "friendIntimacy",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FRIEND_INTIMACY_EXPLAIN] = {
		resID = "$UI_Pop_Likability_Gain_Explain.prefab",
		fullScreen = true,
		module = "FriendIntimacyExplain",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_RANK_BASE] = {
		resID = "$UI_Pb_Ranking.prefab",
		fullScreen = true,
		module = "RankBase",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_RANK_REWARD] = {
		resID = "$UI_Pop_Ranking_Reward.prefab",
		module = "RankReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_RANK_FILTER] = {
		resID = "$UI_Pop_Ranking_Filter.prefab",
		module = "RankFilter",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SPACE_FOLLOW_MEMBER] = {
		resID = "$UI_Popup_ChatFriend_Select.prefab",
		isModel = true,
		orderWidget = 2000,
		fullScreen = true,
		syncLoad = true,
		enableMainCamera = true,
		module = "spaceFollowMember",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_SPACE_FOLLOW_GIVE_CONFIRM] = {
		resID = "$UI_Popup_ChatFriend_Confurm.prefab",
		isModel = true,
		orderWidget = 2001,
		fullScreen = true,
		syncLoad = true,
		enableMainCamera = true,
		module = "spaceFollowGiveConfirm",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_INTERACT_GESTURE] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_EmoticonPanel.prefab",
		orderWidget = 20000,
		isModel = false,
		module = "interactGesture",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_SCREEN_EFFECT] = {
		resID = "$UI_Pb_Screen_Effect.prefab",
		ignore = true,
		initRegister = 1,
		module = "screenEffect",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_EXCHANGE_ITEM] = {
		resID = "$UI_Pb_Popup_HomeManufacture.prefab",
		module = "exchangeItem",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ROG_VENTURE_REWARD] = {
		resID = "$UI_Pb_Tower_Venture_Reward.prefab",
		module = "rogVentureReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_ROGUE_AUTO_UNLOCK_POPUP] = {
		resID = "$UI_Pop_Tower_Automatic_Unlock.prefab",
		blockCommonQuit = true,
		autoUnlockMaxDifficultyLabel = 2,
		fullScreen = true,
		module = "rogueAutoUnlockPopup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SHOP_GIFT_RECEIVE] = {
		resID = "$UI_Pb_CashShop_ReceiveGift.prefab",
		fullScreen = false,
		module = "shopGiftReceive",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_MODE] = {
		resID = "$UI_Pb_GameMod_GrabEggs_Copy.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggsMode",
		addBlackChange = {
			0.4,
			0.3
		},
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_BAG] = {
		resID = "$UI_Pb_BagSortPanel.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggBag",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_RESULT] = {
		resID = "$UI_Pb_GarbEggs_Result.prefab",
		fullScreen = true,
		module = "grabEggResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_OPEN_EYES] = {
		resID = "$UI_Pb_ShiftingEgg_OpenEye.prefab",
		fullScreen = true,
		module = "grabEggOpenEyes",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_SETTLEMENT] = {
		resID = "$UI_Pb_GrabEggs_Settlement.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggSettlement",
		addBlackChange = {
			0.1,
			0.3
		},
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_SETTLEMENT_RANK] = {
		resID = "$UI_Pb_GarbEggs_Season_Rank_Settlement.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggSettlementRank",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_SEASONINFO_POPUP] = {
		resID = "$UI_Pop_Season_Rank_Details.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggsSeasonInfo",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_TALENT] = {
		resID = "$UI_Pb_GarbEggs_TalentTree_Main.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggsTalent",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TEAM_ROOM_DUNGEON_SELECT] = {
		resID = "$UI_Popup_TeamRoom_PlayingMethod_Select.prefab",
		blockCommonQuit = true,
		module = "teamRoomDungeonSelect",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_CALCINATION] = {
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_GarbEggs_Calcination_Collectibles.prefab",
		module = "grabEggsCalcination",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CALCINATION_SCENE,
		uiSceneResId = AddressDataConst.UI_CALCINATION_SCENE
	},
	[UIConst.UI_ID_GRAB_EGGS_COLLECTION] = {
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_GrabEggs_Collection_Show.prefab",
		module = "grabEggsCollection",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.ILLUSTRATED_GUIDE_SCENE,
		uiSceneResId = AddressDataConst.UI_ILLUSTRATED_GUIDE_SCENE
	},
	[UIConst.UI_ID_GRAB_EGGS_COLLECTION_DETAIL] = {
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_GrabEggs_Collection_Show_Detail_Exhibition.prefab",
		module = "grabEggsCollectionDetail",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.ILLUSTRATED_GUIDE_C_SCENE,
		uiSceneResId = AddressDataConst.UI_ILLUSTRATED_GUIDE_C_SCENE
	},
	[UIConst.UI_ID_GRAB_EGGS_SEASON_RANK_MAIN] = {
		resID = "$UI_Pb_GarbEggs_Season_Rank_Main.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggsSeasonRankMain",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_SEASON_RANK_OVERVIEW] = {
		resID = "$UI_Pb_GarbEggs_Season_Rank_Reward.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "grabEggsSeasonRankOverview",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GRAB_EGGS_SEASON_CHALLENGE] = {
		resID = "$UI_Pb_GrabEggs_Season_Challenge.prefab",
		fullScreen = true,
		module = "grabEggsSeasonChallenge",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CREATE_PLAYER_RENAME] = {
		resID = "$UI_Pb_InputName.prefab",
		blockCommonQuit = true,
		module = "createPlayerRename",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ROG_BUFF_SELECT] = {
		blockCommonQuit = true,
		hideTipAreas = {
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_RACING_DUNGEON] = {
		ignore = true,
		blockCommonQuit = true
	},
	[UIConst.UI_ID_WORLD_RACE_SETTLEMENT] = {
		isModel = true,
		resID = "$UI_Pb_Racing_Settlement.prefab",
		blockCommonQuit = true,
		enableMainCamera = true,
		module = "worldRaceSettlement",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_WORLD_RACE_MULTI_SETTLEMENT] = {
		uiSceneResId = "$P_Racing_Scene.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_Racing_Settle.prefab",
		enableMainCamera = false,
		module = "worldRaceMultiSettlement",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.WORLD_RACE_SETTLEMENT_SCENE
	},
	[UIConst.UI_ID_BLACK_CHANGE] = {
		resID = "$UI_Pb_BlackChange.prefab",
		blockCommonQuit = true,
		orderWidget = 99999,
		ignore = true,
		isPermanent = true,
		hideByOutOfView = true,
		module = "blackChange",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_BLACK_BG] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_BlackBg.prefab",
		needRaycaster = false,
		isPermanent = true,
		module = "blackBg",
		orderWidget = 99999,
		ignore = true,
		syncLoad = true,
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_VOTING_FEATURE] = {
		resID = "$UI_Pb_VotingFeature.prefab",
		orderWidget = 10001,
		ignore = true,
		uiType = "InfosLayer",
		module = "votingFeature"
	},
	[UIConst.UI_ID_FRIEND_GIFT] = {
		resID = "$UI_Popup_ChatPanel_Gift.prefab",
		fullScreen = true,
		module = "friendGift",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FRIEND_GIFT_BUY] = {
		resID = "$UI_Pb_Pop_Chat_Buy.prefab",
		module = "friendGiftBuy",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FRIENDSHIP_UP] = {
		resID = "$UI_Pop_LikabilityUp.prefab",
		fullScreen = true,
		module = "friendshipUp",
		uiType = UIConst.POPUP_LAYER,
		uiSceneName = UISceneConst.MODEL_SCENE,
		uiSceneResId = AddressDataConst.UI_Model_Scene
	},
	[UIConst.UI_ID_MAIL] = {
		resID = "$UI_Pb_Email_System.prefab",
		fullScreen = true,
		module = "chatMail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTO_LOGO] = {
		resID = "$UI_Pb_PhotoLogo.prefab",
		isModel = false,
		ignore = true,
		module = "photoLogo",
		uiType = UIConst.POPUP_LAYER,
		hideTipAreas = {
			TipAreaConst.AREAS.C
		}
	},
	[UIConst.UI_ID_PHOTO_SAVE_TEMPLATE] = {
		resID = "$UI_Pb_Popup_SaveAsTemplate.prefab",
		module = "photoSaveTemplate",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PHOTO_DOWNLOAD_TEMPLATE] = {
		resID = "$UI_Pb_Template_Information.prefab",
		module = "photoDownloadTemplate",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_INFO_PLAYER_SHARE_DETAIL] = {
		resID = "$UI_Pb_Template_Information.prefab",
		module = "infoPlayerShareDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTO_SCAN_CODE] = {
		resID = "$UI_Pb_Template_Information_Use.prefab",
		module = "photoScanCode",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTOGRAPHY_STUDIO_EDIT] = {
		resID = "$UI_Pb_Photographic_Studio.prefab",
		isModel = false,
		blockCommonQuit = true,
		fullScreen = false,
		module = "PhotographyStudioEdit",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTOGRAPHY_INVITE] = {
		resID = "$UI_Pb_Pop_Photograph_Friend_Invite.prefab",
		module = "PhotographyStudioInvite",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PHOTO_LIGHT_DIY] = {
		resID = "$UI_Popup_Photograph_Diy.prefab",
		isModel = false,
		module = "photoLightDiy",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PHOTOGRAPHY_STUDIO_IMPORT] = {
		resID = "$UI_Avatar_Data_Storage.prefab",
		isModel = false,
		blockCommonQuit = true,
		fullScreen = false,
		module = "photographyStudioImport",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_VIP_JUMP_SCAN_CODE] = {
		resID = "$UI_Pb_Template_Information_Use.prefab",
		module = "vipJumpScanCode",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HELP] = {
		syncLoad = true,
		enableMainCamera = true
	},
	[UIConst.UI_ID_NETWORK_DIAG] = {
		resID = "$UI_Pop_Network_Diag.prefab",
		fullScreen = true,
		module = "networkDiag",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_NET_LOADING] = {
		resID = "$UI_Loading_CrazyWork.prefab",
		blockCommonQuit = true,
		orderWidget = 1900,
		fullScreen = true,
		isModel = true,
		enableMainCamera = true,
		module = "netLoading",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_COMMON_WAITING] = {
		resID = "$UI_Loading_CrazyWork.prefab",
		isModel = true,
		blockCommonQuit = true,
		fullScreen = true,
		disableVirtualMouseToggle = true,
		module = "commonWaiting",
		gamepadPass = false,
		orderWidget = 1899,
		syncLoad = true,
		enableMainCamera = true,
		gamepadModel = true,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_COMMON_USE_CONFIRM] = {
		fullScreen = false,
		hideTipAreas = {
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_TOWER_DEFEAT] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_NPC_CALL] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_BIG_WHITE_BALL] = {
		blockCommonQuit = true
	},
	[UIConst.UI_ID_QUIZ] = {
		forceShowTips = true,
		blockCommonQuit = true,
		hideTipAreas = {
			TipAreaConst.AREAS.CF
		},
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_MAP_LOCATION] = {
		syncLoad = true
	},
	[UIConst.UI_ID_ROG_EVENT_REVIVAL] = {
		enableMainCamera = true
	},
	[UIConst.UI_ID_PEEP_EXIT] = {
		resID = "$UI_Pb_Hud_Frame_Exit.prefab",
		ignore = true,
		module = "peepExit",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_RESOURCE_DOWNLOAD] = {
		resID = "$UI_Pb_Popup_ResourceDownload.prefab",
		module = "resourceDownload",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_RESOURCE_CLEAN] = {
		resID = "$UI_Pb_Popup_ResourceClean.prefab",
		module = "resourceClean",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_GAME_PREORDER_GUIDE] = {
		resID = "$UI_Pb_Popup_Abroad_Download.prefab",
		module = "gamePreorderGuide",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_MAP_NOURISH_TRIBUTE] = {
		resID = "$UI_Pb_Map_Tribute.prefab",
		orderWidget = 999,
		fullScreen = true,
		module = "nourishTribute",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_PHOTO_RECOGNIZE] = {
		resID = "$UI_Pb_Event_PhotoRecognition.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "eventPhotoRecognize",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_TASK_PANEL] = {
		resID = "$UI_Pop_Event_EarthVeins_Tasks.prefab",
		fullScreen = false,
		module = "eventTaskPanel",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_WORLD_RACING_LIMITED_REWARD] = {
		resID = "$UI_Pb_Limited_Time_Challenge.prefab",
		fullScreen = true,
		module = "worldRacingLimitedReward",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORLD_RACING_MAP] = {
		resID = "$UI_Pb_Map_Multiplayer_Racing.prefab",
		fullScreen = true,
		module = "worldRacingMap",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_WORLD_RACING_PROP_DETAILS] = {
		resID = "$UI_Pop_Racing_Prop_Details.prefab",
		module = "worldRacingPropDetails",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_WORLD_RACING_BUFF_CHOOSE] = {
		resID = "$UI_Pb_Racing_Buff_Choose.prefab",
		fullScreen = true,
		module = "worldRacingBuffChoose",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TARGET_ELEMENT_POPUP] = {
		resID = "$UI_Pb_Popup_ElementTarget.prefab",
		isModel = true,
		fullScreen = true,
		module = "targetElementPopup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CHAIN_ATTACK_RESPOND] = {
		resID = "$UI_Node_Hud_Coordination.prefab",
		fullScreen = false,
		blockCommonQuit = true,
		ignore = true,
		module = "chainAttackRespond",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_BOSS_RUSH_MAIN] = {
		resID = "$UI_Pb_BossMod_Main.prefab",
		fullScreen = true,
		noBgmAttenuation = true,
		module = "bossRushMain",
		keepUISceneOnPanelCovered = true,
		bgm = "BGM_TowerMultiplayer_Menu",
		addBlackChange = {
			0.1,
			0.3
		},
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.BOSS_RUSH_SCENE,
		uiSceneResId = AddressDataConst.UI_BOSS_RUSH_SCENE
	},
	[UIConst.UI_ID_BOSS_RUSH_CHALLENGE] = {
		resID = "$UI_Pb_BossMod_BossChallenge.prefab",
		fullScreen = false,
		noBgmAttenuation = true,
		bgm = "BGM_TowerMultiplayer_Menu",
		module = "bossRushChallenge",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.BOSS_RUSH_SCENE,
		uiSceneResId = AddressDataConst.UI_BOSS_RUSH_SCENE
	},
	[UIConst.UI_ID_BOSS_RUSH_BATTLE_RESULT] = {
		resID = "$UI_Pb_BossMod_ChallengeResult.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "bossRushBattleResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_BOSS_RUSH_BATTLE_DETAIL_RESULT] = {
		resID = "$UI_Pb_BossMod_ResultCard.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "bossRushBattleDetailResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_BOSS_RUSH_SEASON] = {
		resID = "$UI_Pb_Season_Schedule.prefab",
		fullScreen = false,
		noBgmAttenuation = true,
		bgm = "BGM_TowerMultiplayer_Menu",
		module = "bossRushSeason",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.BOSS_RUSH_SCENE,
		uiSceneResId = AddressDataConst.UI_BOSS_RUSH_SCENE
	},
	[UIConst.UI_ID_BOSS_RUSH_BUFF_SELECT] = {
		resID = "$UI_Pb_BossMod_BuffPanel.prefab",
		fullScreen = true,
		module = "bossRushBuffSelect",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BOSS_RUSH_ROUTE] = {
		resID = "$UI_Pop_BossMod_ChallengeRoute.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "bossRushRoute",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_BOSS_RUSH_REWARD] = {
		resID = "$UI_Pop_BossMod_RewardPanel.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "bossRushReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_DIRECT_PURCHASE] = {
		resID = "$UI_Pb_Popup_DirectPurchase.prefab",
		module = "directPurchase",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_DIRECT_PURCHASE_TIPS] = {
		gamepadPass = true,
		resID = "$UI_Node_DirectPurchase_Tips.prefab",
		keepTextLinkOnOpen = true,
		ignore = true,
		module = "directPurchaseTips",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_COMMON_PET_PREVIEW] = {
		resID = "$UI_Node_PetView.prefab",
		fullScreen = false,
		module = "petPreview",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CATCH_ROGUE_ENTRY] = {
		resID = "$UI_Pb_Tower_CatchPet.prefab",
		fullScreen = true,
		module = "catchRogueEntry",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_COMMON_PANELLEFT_ITEM_SEL] = {
		resID = "$UI_Node_PanelLeft_ItemSel.prefab",
		fullScreen = false,
		module = "commonLeftItemSel",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CATCH_ROGUE_PET_BAG] = {
		resID = "$UI_Pb_PetCatchBag.prefab",
		fullScreen = true,
		module = "catchRoguePetBag",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CATCH_ROGUE_RESULT] = {
		resID = "$UI_Pb_Tower_CatchPetResult.prefab",
		fullScreen = true,
		module = "catchRogueResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_MAIN] = {
		resID = "$UI_Pb_Event_GameDungeonInfo_BossCatch.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "fishingCapture",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_RESULT] = {
		resID = "$UI_Pb_Event_BossCatch_Result_Suc.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "fishingCaptureResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_PURIFICATION] = {
		resID = "$UI_Pb_Even_BossCatch_Purification.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		enableMainCamera = true,
		module = "fishingCapturePurification",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_HISTORY] = {
		resID = "$UI_Pop_BossCatch_History.prefab",
		module = "fishingCaptureHistory",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_FAIL_RESULT] = {
		resID = "$UI_Pb_Event_BossCatch_Result.prefab",
		blockCommonQuit = true,
		module = "fishingCaptureFailResult",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_CONTRACT] = {
		resID = "$UI_Pb_Even_BossCatch_Contract.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		noBgmAttenuation = true,
		enableMainCamera = true,
		module = "fishingCaptureContract",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PETEVENT_PETCHOICE] = {
		blockCommonQuit = true,
		resID = "$UI_Pb_PetEvent_PetChoice.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "vitalityPetChoice",
		addBlackChange = {
			0.1,
			0.3
		},
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PETEVENT_SETTLEMENT] = {
		blockCommonQuit = true,
		fullScreen = true,
		resID = "$UI_Pb_Event_Settlement.prefab",
		module = "vitalitySettlement",
		enableMainCamera = true,
		addBlackChange = {
			0.1,
			0.3
		},
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.VITALITY_SCENE,
		uiSceneResId = AddressDataConst.AVATAR_SCENE_VITALITY_CONTEST_LS
	},
	[UIConst.UI_ID_AVATAR_FUSION] = {
		resID = "$UI_Pb_Avatar_Fusion.prefab",
		blockCommonQuit = true,
		module = "avatarFusion",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ARK_PARTY_CHOICE] = {
		resID = "$UI_Node_Event_ArkParty.prefab",
		fullScreen = true,
		enableMainCamera = true,
		module = "arkPartyChoice",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_Event_PetSave_Manual] = {
		resID = "$UI_Pb_Event_ManualDetail.prefab",
		fullScreen = true,
		module = "eventPetSaveManual",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_Pb_Event_EcologicalSurvey] = {
		resID = "$UI_Pb_Event_EcologicalSurvey.prefab",
		fullScreen = true,
		module = "eventEcoTraceTask",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_Pb_Event_ResearchCenter] = {
		resID = "$UI_Pb_Event_ResearchCenterNew.prefab",
		fullScreen = true,
		module = "eventEcoTraceResearch",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_Pb_Event_FriendPanel] = {
		resID = "$UI_Pb_Event_FriendPanel.prefab",
		fullScreen = false,
		module = "eventFriend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_CAR_MODIFY] = {
		blockCommonQuit = true,
		fullScreen = true,
		module = "homeCarModify",
		resID = AddressDataConst.HOME_CAR_MODIFY_UI,
		uiSceneName = UISceneConst.HOME_CAR_SCENE,
		uiSceneResId = AddressDataConst.UI_HOME_CAR_SCENE,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_CAR_NAME] = {
		blockCommonQuit = true,
		module = "homeCarName",
		resID = AddressDataConst.HOME_CAR_NAME_UI,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_CAR_BUFF_PANEL] = {
		resID = "$UI_Pop_CampCar_BuffPanel.prefab",
		module = "homeCarBuffPanel",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_CAR_CAMP_SWITCH] = {
		fullScreen = true,
		module = "homeCarCampSwitch",
		resID = AddressDataConst.HOME_CAR_CAMP_SWITCH_UI,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_HOME_STATION_MANAGE] = {
		resID = "$UI_Pb_Home_Station.prefab",
		fullScreen = true,
		module = "homeStationManage",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CAMP_VISIT] = {
		module = "homeCampVisit",
		resID = AddressDataConst.HOME_CAR_CAMP_VISIT_UI,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_CAMP_MOVE_LOADING] = {
		module = "homeCampMoveLoading",
		orderWidget = 1001,
		MutexDisplay = true,
		fullScreen = true,
		blockCommonQuit = true,
		resID = AddressDataConst.HOME_CAR_CAMP_MOVE_LOADING,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_CAMP_MANAGER] = {
		fullScreen = true,
		module = "homeCampManager",
		resID = AddressDataConst.HOME_CAR_CAMP_MANAGER,
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.HOME_CAMP_RVPETS_SCENE,
		uiSceneResId = AddressDataConst.HOME_CAMP_RVPETS_SCENE_Prefab
	},
	[UIConst.HOME_CAR_CAM_DISPATCH_REWARDS] = {
		orderWidget = 999,
		fullScreen = true,
		module = "homeCampDispatchRewards",
		resID = AddressDataConst.HOME_CAR_CAM_DISPATCH_REWARDS,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_CAMP_CHOOSE_EXPLORE_AREA] = {
		resID = "$UI_Pop_Home_Delegation_ChooseArea.prefab",
		fullScreen = false,
		module = "homeCampChooseExploreArea",
		uiType = UIConst.POPUP_LAYER,
		uiSceneName = UISceneConst.HOME_CAMP_RVPETS_SCENE,
		uiSceneResId = AddressDataConst.HOME_CAMP_RVPETS_SCENE_Prefab
	},
	[UIConst.UI_ID_ROG_LEVEL_SELECT] = {
		resID = "$UI_Pb_Tower_SelectLevelNew.prefab"
	},
	[UIConst.UI_ID_INCUBATOR] = {
		resID = "$UI_Pop_Home_Incubator.prefab",
		fullScreen = false,
		module = "incubator",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_SCHOOL_GUIDE] = {
		resID = "$UI_Pb_Event_SchoolGuide.prefab",
		blackBgDuration = 1,
		fullScreen = true,
		module = "schoolGuide",
		functionID = Const.FUNCTION_IDS.SCHOOLGUIDE,
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_INVITE_FRIEND] = {
		resID = "$UI_Popup_Invite_Friend.prefab",
		fullScreen = false,
		module = "inviteFriend",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FRIEND_SETUP] = {
		resID = "$UI_Popup_ChatPanel_Friend_SetUp.prefab",
		fullScreen = false,
		module = "friendSetup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FRIEND_GROUP_SETUP] = {
		resID = "$UI_Popup_ChatPanel_Friend_GroupManagement.prefab",
		fullScreen = false,
		module = "friendGroupSetup",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_QUEST_CHAPTER] = {
		resID = "$UI_Pb_Quest_ChapterAppearEmptyPanel.prefab",
		MutexDisplay = false
	},
	[UIConst.UI_ID_PET_BATCH_STRENGTH_POINT] = {
		resID = "$UI_Pop_PetManagement_TalentPanel.prefab",
		fullScreen = false,
		module = "petBatchStrengthPoint",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_BATCH_STRENGTH_RULE] = {
		resID = "$UI_Pb_PetManagement_TalentInfoPanel.prefab",
		fullScreen = false,
		module = "petBatchSPointsRule",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_RECOMMEND_STRENGTH_POINT] = {
		resID = "$UI_Pop_PetManagement_AddInfoPanel.prefab",
		fullScreen = false,
		module = "petRecommendBatchAddPPoint",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_EVENT_AREA_ACTIVITY] = {
		resID = "$UI_Pb_Event_WaterArea_TaskList.prefab",
		fullScreen = true,
		module = "areaActivity",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_EVENT_AREA_ACTIVITY_REWARD] = {
		resID = "$UI_Pb_Event_WaterArea_Reward.prefab",
		fullScreen = false,
		module = "areaActivityReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_RESONANCE_BREAK] = {
		resID = "$UI_Pb_PetManagement_SceneStarUpgrade.prefab",
		fullScreen = true,
		module = "starUpBreak",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SIMPLE_TEXT_TIP] = {
		gamepadPass = true,
		orderWidget = 10,
		ignore = true,
		keepTextLinkOnOpen = true,
		module = "simpleTextTip",
		resID = AddressDataConst.UI_SIMPLE_TEXT_TIP,
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TOOLTIP_SKILL_INFO_WITH_TITLE] = {
		gamepadPass = true,
		orderWidget = 2000,
		ignore = true,
		keepTextLinkOnOpen = true,
		module = "tooltipSkillInfoWithTitle",
		resID = AddressDataConst.UI_TOOLTIP_SKILL_INFO_WITH_TITLE,
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_PET_RESONANCE_FINAL_BREAK] = {
		resID = "$UI_Pb_PetManagement_Cultivate_SceneStarUpgradeBig.prefab",
		fullScreen = true,
		module = "starUpFinalBreak",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_GUIDE_POPUP_PANEL] = {
		blockCommonQuit = true
	},
	[UIConst.UI_OCTOPUS_GASHAPON] = {
		resID = "$UI_Node_Hud_Octopus_Gashapon.prefab",
		fullScreen = false,
		ignore = true,
		module = "octopusGashapon",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_SPECIAL_ENERGY_BAR] = {
		resID = "$UI_Node_Hud_Special_Energy.prefab",
		fullScreen = false,
		blockCommonQuit = true,
		ignore = true,
		module = "specialEnergyBar",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_PET_DISPATCH_TASK] = {
		resID = "$UI_Pb_Event_ThemeMonth_ChooseSurvey_New.prefab",
		fullScreen = false,
		module = "petDispatchTask",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_DISPATCH_PET_SELECT] = {
		resID = "$UI_Pb_Event_ThemeMonth_List.prefab",
		fullScreen = false,
		module = "petDispatchPetSelect",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_DISPATCH_SURVEY_COMPLETED] = {
		resID = "$UI_Pop_Event_ThemeMonth_SurveyCompleted.prefab",
		fullScreen = false,
		module = "petDispatchSurveyCompleted",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_DISPATCH_START_TIPS] = {
		resID = "$UI_Pb_Event_ThemeMonth_Dispatch.prefab",
		fullScreen = false,
		module = "petDispatchStartTips",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LITTLE_FIRE_GARDEN_MANUAL] = {
		resID = "$UI_Pop_Event_TikTok.prefab",
		fullScreen = false,
		module = "littleFireGardenManual",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_PETAL_SOURCE] = {
		resID = "$UI_Pb_Event_BossCatchReward.prefab",
		fullScreen = true,
		module = "fishingCapturePetalSource",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_FISHING_CAPTURE_TICKET_EXCHANGE] = {
		resID = "$UI_Pb_Even_BossCatch_Create.prefab",
		fullScreen = true,
		module = "fishingCaptureTicketExchange",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_DEATH_SPECTATE] = {
		resID = "$UI_Pb_GrabEggs_Spectate.prefab",
		fullScreen = true,
		ignore = true,
		module = "spectate",
		uiType = UIConst.SCENE_LAYER
	},
	[UIConst.UI_ID_QUICK_PAYMENT] = {
		resID = "$UI_Pop_QuickPayment.prefab",
		blockCommonQuit = true,
		fullScreen = false,
		module = "quickPayment",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_MONTHLY_CARD_SELFIE] = {
		resID = "$UI_Pop_MonthlyCard_Selfie.prefab",
		fullScreen = true,
		module = "monthlyCardSelfie",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_MONTHLY_CARD_REWARD] = {
		resID = "$UI_Pop_MonthlyCard_Reward.prefab",
		fullScreen = false,
		module = "monthlyCardReward",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_NPC_DUEL_START] = {
		resID = "$UI_Pb_BattleRoom_Main2.prefab",
		fullScreen = true,
		module = "npcDuelStart",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.NPC_DUEL_START_PREVIEW_SCENE,
		uiSceneResId = AddressDataConst.NPC_DUEL_START_SCENE_Prefab
	},
	[UIConst.UI_ID_NPC_DUEL_NAMEIN] = {
		resID = "$UI_Pb_BattleRoom_NameIn.prefab",
		blockCommonQuit = true,
		fullScreen = false,
		module = "npcDuelNameIn",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_HOME_CAMP_INVITE_CARD] = {
		resID = "$UI_Pop_Home_Station_Invite.prefab",
		isModel = true,
		orderWidget = 2000,
		fullScreen = true,
		syncLoad = true,
		enableMainCamera = true,
		module = "homeCampInviteCard",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PLAYER_BADGE_DETAIL] = {
		resID = "$UI_Node_Personal_Badge_Details.prefab",
		fullScreen = false,
		module = "badgeDetail",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PLAYER_BADGE_OBTAIN] = {
		resID = "$UI_Node_Personal_Badge_Popup.prefab",
		forceHideOtherUI = true,
		enableMainCamera = true,
		module = "badgeObtain",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PLAYER_BADGE_FIRST_UNLOCK] = {
		resID = "$UI_Node_Personal_Badge_FristAcquire.prefab",
		module = "badgeUnlockShow",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PLAYER_ENHANCE_LOADING] = {
		resID = "$UI_Pb_Personal_LoadingPage.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "playerEnhanceLoading",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOGIN_SELECT_SERVER] = {
		resID = "$UI_Pb_Login_SelectServer.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "loginSelectServer",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SELECT_LANGUAGE] = {
		resID = "$XGUI_RPanel/Popup/UI_Pb_SelectLanguage.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "selectLanguage",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LOGIN_SERVER_MAINTENANCE] = {
		resID = "$UI_Pop_Login_ServerMaintenance.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "loginServerMaintenance",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_PetBaptize.prefab",
		module = "petTransmog",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_TRANSMOG_SCENE,
		uiSceneResId = AddressDataConst.REFINING_SCENE
	},
	[UIConst.UI_ID_PET_TRANSMOG_SCHEME] = {
		resID = "$UI_Pop_PetBaptize_TempPlan.prefab",
		fullScreen = false,
		module = "petTransmogScheme",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG_REPLACE] = {
		resID = "$UI_Pop_PetBaptize_PlanChange.prefab",
		fullScreen = false,
		module = "petTransmogReplace",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG_STAR_UPGRADE] = {
		resID = "$UI_Pop_PetBaptize_StarUpgrade.prefab",
		fullScreen = false,
		module = "petTransmogStarUpgrade",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG_ITEM_GET] = {
		resID = "$UI_Pop_PetBaptize_ItemGet.prefab",
		fullScreen = false,
		module = "petTransmogItemGet",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG_VIDEO] = {
		resID = "$UI_Pb_PetBaptize_Video.prefab",
		fullScreen = false,
		module = "petTransmogVideo",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_TRANSMOG_BAPTIZE_TIP] = {
		gamepadPass = true,
		ignore = true,
		orderWidget = 10,
		fullScreen = false,
		resID = "$UI_Tips_PetBaptize.prefab",
		keepTextLinkOnOpen = true,
		module = "petTransmogBaptizeTip",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_COMMON_INPUT] = {
		resID = "$UI_Pb_Common_Input.prefab",
		isModel = true,
		orderWidget = 3000,
		fullScreen = false,
		blockCommonQuit = true,
		module = "commonInput",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_TEXT_LINK] = {
		resID = "$UI_Pb_TextLink.prefab",
		isModel = true,
		orderWidget = 1800,
		fullScreen = true,
		disableTextLinkHotkey = true,
		enableMainCamera = true,
		module = "textLink",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_VIETNAMESE_18_WARNING] = {
		resID = "$UI_Pb_Vietnamese_18Warning.prefab",
		orderWidget = 100000,
		ignore = true,
		isPermanent = true,
		module = "vietnamese18Warning",
		uiType = UIConst.INFOS_LAYER
	},
	[UIConst.UI_ID_HUD_DISTANCE_SETTING] = {
		resID = "$UI_Node_Hud_Distance_Set_Pop.prefab",
		orderWidget = 1000,
		timeStop = 1,
		fullScreen = true,
		isModel = true,
		enableMainCamera = 1,
		module = "hudDistanceSetting",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_SETTING_KEY_ATTENTION] = {
		resID = "$UI_Pb_Pop_Setting_Attention_Console.prefab",
		isModel = true,
		module = "settingKeyAttention",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_SETTING_KEY_ATTENTION_CONSOLE] = {
		resID = "$UI_Pb_Pop_Setting_Attention_Console.prefab",
		isModel = true,
		module = "settingKeyAttentionConsole",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_LEYLINE_TREE] = {
		fullScreen = true
	},
	[UIConst.UI_ID_ACCUSATION] = {
		resID = "$UI_Pb_Popup_Report.prefab",
		module = "accusation",
		uiType = UIConst.POPUP_LAYER,
		hideTipAreas = {
			TipAreaConst.EDGE_AREAS.QuestArea,
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_HOME_CAMP_REPORT] = {
		resID = "$UI_Pb_Popup_Report_1.prefab",
		module = "homeCampReport",
		uiType = UIConst.POPUP_LAYER,
		hideTipAreas = {
			TipAreaConst.EDGE_AREAS.QuestArea,
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_GRAB_EGG_REPORT] = {
		resID = "$UI_Pb_Popup_Report_1.prefab",
		module = "grabEggReport",
		uiType = UIConst.POPUP_LAYER,
		hideTipAreas = {
			TipAreaConst.EDGE_AREAS.QuestArea,
			TipAreaConst.AREAS.CF
		}
	},
	[UIConst.UI_ID_PET_LEVEL_UP] = {
		gamepadModel = true
	},
	[UIConst.UI_ID_DAMAGE_NUMBER] = {
		needRaycaster = false
	},
	[UIConst.UI_ID_DEVELOP_HINT_PANEL] = {
		needRaycaster = false
	},
	[UIConst.UI_ID_TRADE_MARKET_SELL_PET] = {
		resID = "$UI_Pb_CashShop_AuctionHouse_SellPet.prefab",
		hairLayerCount = 8,
		fullScreen = true,
		module = "tradeMarketSellPet",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TRADE_MARKET_PET_BUY_DETAIL] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_PetDetail.prefab",
		module = "tradeMarketPetBuyDetail",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_HISTORY] = {
		resID = "$UI_Pb_CashShop_AuctionHouse_History.prefab",
		hairLayerCount = 8,
		fullScreen = true,
		module = "tradeMarketHistory",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TRADE_MARKET_GOODS_DETAIL] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_GoodsDetail.prefab",
		module = "tradeMarketGoodsDetail",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_PANIC_BUY] = {
		resID = "$UI_Pop_AuctionHouse_PanicBuying.prefab",
		blockCommonQuit = true,
		fullScreen = true,
		module = "tradeMarketPanicBuy",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_TRADE_MARKET_SELL_GOODS] = {
		resID = "$UI_Pb_CashShop_AuctionHouse_SellProps.prefab",
		fullScreen = true,
		module = "tradeMarketSellGoods",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_CREATE_ROLE_TIMELINE] = {
		hairLayerCount = 8,
		fullScreen = true,
		blockCommonQuit = true,
		resID = "$UI_Pb_Avatar_Video.prefab",
		module = "createRoleTimeline",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.AVATAR_CREATE_ROLE_SCENE,
		uiSceneResId = AddressDataConst.AVATAR_CREATE_ROLE_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_HISTORY_GOODS] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_HistoryPropsDetail.prefab",
		module = "tradeMarketHistoryGoods",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_HISTORY_PET] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_HistoryPetDetail.prefab",
		module = "tradeMarketHistoryPet",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_PET_SELL_DETAIL] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_PetDetail.prefab",
		module = "tradeMarketPetSellDetail",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_TRADE_MARKET_PET_REMOVE_DETAIL] = {
		hairLayerCount = 8,
		fullScreen = true,
		resID = "$UI_Pb_CashShop_AuctionHouse_PetDetail.prefab",
		module = "tradeMarketPetRemoveDetail",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.CASH_SCENE,
		uiSceneResId = AddressDataConst.CASH_SHOP_SCENE
	},
	[UIConst.UI_ID_ROGUE_BOOK_ENTER] = {
		resID = "$UI_Pb_Tower_Collection_Enter.prefab",
		fullScreen = true,
		module = "rogueBookEnter",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_ROGUE_BOOK_MAIN] = {
		resID = "$UI_Pb_Tower_Collection_Main.prefab",
		fullScreen = true,
		module = "rogueBook",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_APPEARANCE_CONFLICT] = {
		resID = "$UI_Popup_Avatar_Stuff.prefab",
		module = "appearanceConflict",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_APPEARANCE_OUTFIT_SETTING] = {
		resID = "$UI_Node_Avatar_Set.prefab",
		module = "appearanceOutfitSetting",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PHOTOGRAPHY_STUDIO_SETTING] = {
		resID = "$UI_Node_Avatar_Set.prefab",
		module = "photographyStudioSetting",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_PET_SHINY] = {
		resID = "$UI_Pb_PetManage_Shiny.prefab",
		module = "petShiny",
		uiType = UIConst.PANEL_LAYER,
		uiSceneName = UISceneConst.PET_SHINY_SCENE,
		uiSceneResId = AddressDataConst.UI_PET_SHINY_SCENE
	},
	[UIConst.UI_ID_PET_SHINY_HISTORY] = {
		resID = "$UI_Pop_PetManage_Shiny.prefab",
		module = "petShinyHistory",
		uiType = UIConst.POPUP_LAYER
	},
	[UIConst.UI_ID_FACE_PRESET_SAVING] = {
		resID = "$UI_Pb_Avatar_Face_Tip.prefab",
		fullScreen = true,
		module = "avatarFacePresetSaving",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_MANAGEMENT_FREE] = {
		resID = "$UI_Pb_PetManage_Free.prefab",
		module = "petManagementFree",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PLAYER_DUEL_SETTLEMENT] = {
		resID = "$UI_Pb_CasualSparring_Settlement.prefab",
		fullScreen = false,
		module = "playerDuelSettlement",
		uiType = UIConst.PANEL_LAYER
	},
	[UIConst.UI_ID_PET_BALANCE_RESET] = {
		resID = "$UI_Pb_PetManagement_Give_Tip.prefab",
		module = "petBalanceReset",
		uiType = UIConst.POPUP_LAYER
	}
}
UIConst.PLATFORM = {
	Mobile = bit.lshift(1, 0),
	Standalone = bit.lshift(1, 1),
	Console = bit.lshift(1, 2)
}
UIConst.UIState = {
	Loading = 1,
	Loaded = 2,
	None = 0
}
UIConst.UI_HIDE_DEFAULT_WHITELIST = {}
UIConst.RICH_TEXT_LINK_TYPE = {
	SURVEY = "webSurvey",
	WEB = "web",
	APPEAR_HELP = "appearHelp",
	HELP = "help",
	ITEM = "item",
	SOURCE = "source"
}
UIConst.RICH_TEXT_LINK_TYPE_EX = {
	BANSHU = 100
}
UIConst.UI_HIDE_FORCE_WHITELIST = {}
UIConst.DEFAULT_CLOSE_WHITELIST = {
	[UIConst.UI_ID_TIPS] = true
}
UIConst.DIALOGUE_UI_SET = {
	[UIConst.UI_ID_NPC_CALL] = true,
	[UIConst.UI_ID_AI_ASSISTANT] = true,
	[UIConst.UI_ID_BLACK_SCREEN] = true,
	[UIConst.UI_ID_DIALOG_REVIEW] = true,
	[UIConst.UI_ID_PLOT_PHONE_CALL] = true,
	[UIConst.UI_ID_BOTTOM_DIALOGUE] = true,
	[UIConst.UI_ID_WHITE_SCREEN] = true
}
UIConst.DIALOGUE_MODULE_PATH_PREFIX = "Guis.Panels.DialogueModule."
UIConst.UI_MODULE_PREFIX_PARSER = {
	[UIConst.UI_ID_NPC_CALL] = UIConst.DIALOGUE_MODULE_PATH_PREFIX,
	[UIConst.UI_ID_AI_ASSISTANT] = UIConst.DIALOGUE_MODULE_PATH_PREFIX,
	[UIConst.UI_ID_DIALOG_REVIEW] = UIConst.DIALOGUE_MODULE_PATH_PREFIX,
	[UIConst.UI_ID_BOTTOM_DIALOGUE] = UIConst.DIALOGUE_MODULE_PATH_PREFIX
}
UIConst.LEVEL_HIDE_UI_WHITE_LIST = {
	UIConst.UI_ID_SKIP_PANEL
}
UIConst.QUALITY = {
	ORANGE = 6,
	PURPLE = 4,
	BLUE = 3,
	GREEN = 2,
	WHITE = 1
}
UIConst.QUALITY_TO_NAME = {
	"white",
	"green",
	"blue",
	"purple",
	"orange",
	"orange"
}
UIConst.BossMechanismIconType = {
	MinMax = 2,
	Slider = 1,
	Stage = 3
}
UIConst.ITEM_STATE = {
	FULL = 1,
	LACK = 0,
	EXCHANGE = 2
}
UIConst.ITEM_INFO_STATE = {
	SHOP = 1,
	PROP = 0
}
UIConst.ITEM_STATE_COLOR = {
	[UIConst.ITEM_STATE.LACK] = "Item_Lack",
	[UIConst.ITEM_STATE.FULL] = "Item_Full",
	[UIConst.ITEM_STATE.EXCHANGE] = "Item_ExChange"
}
UIConst.DAMAGE_UI_TYPE_DESC = {
	NORMAL = "Normal",
	POWERFUL_STRIKE = "POWERFUL_STRIKE",
	WEAK = "Light",
	FROM_EQUIPMENT = "FROM_EQUIPMENT",
	NON_CRITICAL = "Basic",
	NORMAL_DISPLAY = "normal",
	DOT_DISPLAY = "DOT",
	PLAYER = "player",
	DAMAGE = "damage",
	EXCELLENT = "Heavy",
	HEAL = "heal",
	CRITICAL = "Critical",
	NON_BREAK = "nonbreak",
	BREAK = "break",
	NULL = "null",
	ENEMY = "enemy",
	PLAYER_PET = "playerPet"
}
UIConst.LOAD_STATE = {
	LOADED = 2,
	LOADING = 1,
	NONE = 0
}
UIConst.CD_LIMIT = 0.5
UIConst.UI_BREAK_CTRL_HIDE_WHITELIST = {
	[UIConst.UI_ID_CHAIN_ATTACK] = true,
	[UIConst.UI_ID_DAMAGE_NUMBER] = true
}
UIConst.SKILL_STATE = {
	NORMAL = 0,
	LACK_ENERGY = 1
}
UIConst.PET_SCENE_POSTITION = Vector3.New(10000, 0, 10000)
UIConst.PET_BALL_DROPPED_ITEM_TYPE = {
	FOOD = 1,
	BREED = 3,
	EXERCISE = 2
}
UIConst.NAME_STATE = {
	COMBAT = 1,
	DIALOGUE = 2,
	DIALOGUE_GRAPH = 4,
	None = 0
}
UIConst.HEALTH_STATE = {
	NAME = 0,
	TEAM_ONLY = 5,
	NONE = -1,
	PET_BLOOD = 4,
	BLOOD = 3,
	NAME_BLOOD = 2,
	NAME_INFO = 1
}
UIConst.TOPLOGO_NPC_STATE = {
	CLOSE = "Close",
	HIDE = "Hide",
	FAR = "Far"
}
UIConst.GIFT_TYPE = {
	HOME = 1,
	BATTLE = 2
}
UIConst.GIFT_SHOW_TYPE = {
	ABILITY = 2,
	GIFT = 1
}
UIConst.TOPLOGO_NPC_DIS = {
	NEAR = 2,
	HIDE = 0,
	FAR = 1
}
UIConst.PHOTO_TYPE = {
	DESC = 3,
	TIP = 2,
	BUBBLE = 1,
	HIDDEN = 5,
	IDENTIFY = 4
}
UIConst.LET_GO_STATE = {
	back = 1,
	stop = 3,
	go = 2
}
UIConst.QUESTION_MARK_TYPE = {
	GRAY = "Gray",
	ORANGE = "Orange",
	RED = "Red"
}
UIConst.TOPLOGO_VISIBLE_KEY = {
	PHOTO = 2,
	PET_REPORT = 1,
	DEFAULT = 0,
	MAIN_PET = 10,
	DIALOGUE_GRAPH_PLAYERHUB = 11,
	PHOTO_PANEL = 12,
	GROUP_SING = 3,
	DIALOGUE_GRAPH = 6,
	DIALOGUE = 4,
	CAPACITY_LIMIT = 9,
	RIDING_VEHICLE = 8,
	HOME_WORK_STATE = 7,
	PET_FERTILITY = 5
}
UIConst.MENU_EXIT_BTN_TYPE = {
	ReturnLogin = 4,
	ExitGame = 3,
	Unknown = 2,
	Cancel = 1,
	Confirm = 0
}
UIConst.TOPLOGO_COMPONENT = {
	SOCIAL = "social",
	CALL_FRIENDS = "callFriends",
	FACILITY = "facility",
	PHOTO = "photo",
	WORK_STATE = "workState",
	WATER_STORAGE = "waterStorage",
	VLOG = "vlog",
	SPACE_FOLLOW = "spaceFollow",
	TEAM_SPEECH = "teamSpeech",
	NPC = "npc",
	QUEST = "quest",
	ACTION_STATE = "actionState",
	COMBAT = "combat",
	INTERACT_SIGN = "interactSign",
	PET_EXCHANGE = "petExchange",
	PLAYERHUB = "playerHub",
	PET_CHAT = "petChat",
	ALERT = "alert",
	BUBBLE = "bubble",
	BATTLE_ROOM = "battleRoom",
	SHOW_TITLES = "showTitles",
	PET_LEVEL_UP = "petLevelUp",
	PLAYER_CHAT = "playerChat",
	WEAK = "weak",
	ICON = "icon",
	CHAT = "chat",
	GRAB_EGG_STATE = "grabEgg",
	TEAM_MATE = "teamMate",
	FOCUS = "focus",
	PET_FERTILITY = "petFertility"
}
UIConst.QUESTION_MARK_TIMEOUT = 4
UIConst.HUD_MODE = {
	BATTLE_HUD = 1,
	HUD = 0,
	PHOTO = 10,
	NPC_DUEL = 11,
	CATCH_ROGUE = 9,
	BOSS_RUSH = 8,
	IN_TEAM = 7,
	BOSS_DUNGEON = 6,
	COURSE = 5,
	HOMELAND = 4,
	TEMPLE = 3,
	ROGUE_DUNGEON = 2
}
UIConst.HUD_LEFT_PANEL_TYPE = {
	[UIConst.HUD_MODE.HUD] = 1,
	[UIConst.HUD_MODE.IN_TEAM] = 1,
	[UIConst.HUD_MODE.HOMELAND] = 0,
	[UIConst.HUD_MODE.PHOTO] = 0,
	[UIConst.HUD_MODE.ROGUE_DUNGEON] = 2,
	[UIConst.HUD_MODE.TEMPLE] = 2,
	[UIConst.HUD_MODE.COURSE] = 2,
	[UIConst.HUD_MODE.BOSS_DUNGEON] = 2,
	[UIConst.HUD_MODE.BOSS_RUSH] = 2,
	[UIConst.HUD_MODE.CATCH_ROGUE] = 2
}
UIConst.MAP_ZOOM_SOURCE = {
	BUTTON = "button",
	PINCH = "pinch",
	SLIDER = "slider",
	WHEEL = "wheel",
	GAMEPAD = "gamepad"
}
UIConst.MAP_CONST = {
	ZOOM_FOLLOW_TIME_CONSTANT = 0.03,
	PINCH_ZOOM_FULL_RANGE_SCREEN_RATIO = 0.5,
	GAMEPAD_ZOOM_DEADZONE = 0.3,
	GAMEPAD_ZOOM_FULL_RANGE_SECONDS = 0.5,
	MOUSE_WHEEL_ZOOM_FULL_RANGE_STEPS = 30,
	GAMEPAD_MOVE_PIXELS_PER_FRAME_AT_60_FPS = 40,
	FIXED_MAP_RECT_HEIGHT = 2700,
	FIXED_MAP_RECT_WIDTH = 4800,
	FIXED_MAP_HEIGHT = 4000,
	FIXED_MAP_WIDTH = 4000,
	MAX_CUSTOM_MARK_COUNT = 100,
	MAX_INTEGER = 999999999,
	MINIMAP_UI_RADIUS = 240,
	MINIMAP_AIM_CIRCLE_SCALE_COE = 0.5,
	PRELOAD_MAP_AIM_CIRCLE_COUNT = 5,
	MINIMAP_ICON_SCALE_COE = 0.7,
	PRELOAD_MAP_TRACK_MARK_COUNT = 5,
	PRELOAD_MAP_MARK_COUNT = 3,
	VIEWPORT_REFRESH_INTERVAL = 0.05,
	ZOOM_STAGE_HYSTERESIS = 0.05,
	GLOBAL_ZOOM_SNAP_RATIO = 0.01,
	VALID_SCENE = {
		100,
		3000
	},
	SIZE_DELTA = {
		{
			1,
			1,
			1
		},
		{
			1,
			1,
			1
		},
		{
			0.82,
			0.82,
			1
		},
		{
			0.7,
			0.7,
			1
		},
		{
			0.6,
			0.6,
			1
		},
		{
			0.6,
			0.6,
			1
		}
	}
}
UIConst.StopGameTimeUI = {
	UIConst.UI_ID_PLAYER_ENHANCEMENT,
	UIConst.UI_ID_INVENTORY,
	UIConst.UI_ID_PET_RESEARCH_ILLUSTRATED_BOOK,
	UIConst.UI_ID_MAP,
	UIConst.UI_ID_PET_BALL,
	UIConst.UI_ID_HELP,
	UIConst.UI_ID_QUEST_PANEL,
	UIConst.UI_ID_COMMON_OBTAIN,
	UIConst.UI_ID_PET_RESEARCH,
	UIConst.UI_ID_PET_MANAGEMENT,
	UIConst.UI_ID_PVP_MENU,
	UIConst.UI_ID_PVP_CHOSE,
	UIConst.UI_PLAYER_RAISE_STAR,
	UIConst.UI_ID_APPEARANCE,
	UIConst.UI_ID_TRAIT_POPUP_DETAIL,
	UIConst.UI_ID_PET_FERTILITY,
	UIConst.UI_ID_PET_FERTILITY_RESULT,
	UIConst.UI_ID_PET_FERTILITY_RULE,
	UIConst.UI_ID_PET_FERTILITY_RESULT_POP,
	UIConst.UI_ID_TIME_SWITCH,
	UIConst.UI_ID_PET_REPORT,
	UIConst.UI_ID_TOWER_PAUSE,
	UIConst.UI_ID_TOWER_SETTLEMENT,
	UIConst.UI_ID_FUNC_MENU_UNLOCK,
	UIConst.UI_ID_SHOP_MAIN,
	UIConst.UI_ID_CATCH_ROGUE_PET_BAG,
	UIConst.UI_ID_TOWER_DEFEAT,
	UIConst.UI_ID_CATCH_ROGUE_RESULT,
	UIConst.UI_ID_BOSS_RUSH_MAIN,
	UIConst.UI_ID_NPC_DUEL_START,
	UIConst.UI_ID_COMMON_CONFIRM,
	UIConst.UI_ID_DIALOGUE_SKIP,
	UIConst.UI_ID_CASH_SHOP
}
UIConst.FuncMenuId = {
	TimeDungeon = 141
}
UIConst.UITipPriority = {
	Mid_Lower_AI_Helper = 557,
	Mid_Lower_Under_Tip = 601,
	Edge_Quest = 830,
	Edge_Challenge = 831,
	Tip_Max = 999
}
UIConst.TopLogoEnterRange = 40
UIConst.TopLogoLodNearRange = 20
UIConst.TopLogoBorderRange = 5
UIConst.TopLogoViewportCullMinDist = 8
UIConst.TipMutBlackList = {
	UIConst.UI_ID_DIALOGUE_DIALOG
}
UIConst.BossCombatState = {
	Leaving = 2,
	InBattle = 1,
	Normal = 0
}
UIConst.RogueCloseUI = {
	UIConst.UI_ID_OPEN_SPECIAL_TRAIN_PANEL,
	UIConst.UI_ID_FUNC_MENU,
	UIConst.UI_ID_ROG_LEVEL_SELECT,
	UIConst.UI_ID_TOWER_LEVEL_DETAIL,
	UIConst.UI_ID_EVENT
}
UIConst.DungeonCloseUI = {
	UIConst.UI_ID_GAME_INSTANCE,
	UIConst.UI_ID_TEAM_ROOM
}
UIConst.AppearanceMask = {
	CLOTHES = 2,
	ACCESSORY = 1,
	MAKEUP = 4,
	HAIR = 3
}
UIConst.HANDBOOK_PAGE_IDX = {
	EVOLUTION = 2,
	TOPIC = 3,
	ABILITY = 1,
	SURVEY_FORM = 11,
	INTERACT = 10,
	FORM = 6,
	DISTRIBUTE = 5,
	ALBUM = 4,
	SURVEY = 0
}
UIConst.HOMECAR_MODE_IDX = {
	MAINPAGE = 1,
	MODIFYSKIN = 6,
	MODIFYTOP = 5,
	MODIFYSHAPE = 4,
	DECORATION = 3,
	UPGRADE = 2
}
UIConst.HOME_DESIGN_MODE = {
	SYSTEMDESIGN = 2,
	MYDESIGN = 1,
	CREATE = 4,
	SHAREDESIGN = 3
}
UIConst.HOME_COMPOSE_MODE = {
	COMBINATION = 1,
	PLAN = 2
}
UIConst.HOME_PLANTS_SEND_MODE = {
	HELP = 2,
	GIFT = 1
}
UIConst.CUSTOM_TEXT_REPLACE_PATTERN = {
	PLAYER_NAME = "#playerName#",
	PLAYER_GENDER = "#playerGender#",
	PLAYER_CHOOSE_TWIN_NAME = "#chosenTwinName#"
}
UIConst.PARSE_REPLACE_TEXT_MAP = {
	PLAYER_NAME = "parsePlayerName",
	PLAYER_GENDER = "parsePlayerGender",
	PLAYER_CHOOSE_TWIN_NAME = "parseChosenTwinPuppetName"
}
UIConst.INTERACT_TEXT_REPLACE_PATTERN = "#npcName#"
UIConst.SKILL_TYPE = {
	SPECIAL = 4,
	EXPLORE = 3,
	PASSIVE = 2,
	COMBATS = 1
}
UIConst.UI_HIDE_MATE_KEY = {
	ENABLE_FORCE_CHANGE_COMBAT_PET = "enableForceChangeCombatPet",
	CATCH_MODE = "CatchMode",
	QUSET_CHAPTER = "QuestChapter"
}
UIConst.DAMAGE_NUMBER_TYPE = {
	BOSS_CATCH1 = 16,
	NUMBER_RECOVER = 15,
	NUMBER_EP = 14,
	NUMBER_HIGH_POWERFUL = 13,
	NUMBER_HIGH_BREAK = 12,
	NUMBER_HIGH = 11,
	NUMBER_NORMAL_POWERFUL = 10,
	NUMBER_NORMAL_BREAK = 9,
	NUMBER_NORMAL = 8,
	NUMBER_LOW_POWERFUL = 7,
	NUMBER_LOW_BREAK = 6,
	NUMBER_LOW = 5,
	EXECUTE = 4,
	STATUS = 3,
	PUPPET_NUMBER = 2,
	PLAYER_NUMBER = 1,
	BOSS_CATCH3 = 18,
	BOSS_CATCH2 = 17
}
UIConst.INVENTORY_CARD = {
	CARD_EMPTY_IDX = 0,
	CARD_SLOT_IDX = 2,
	CARD_IDX = 1
}
UIConst.RTM_RTCROOM_TYPE = {
	INVALID_ROOM = 0,
	VIDEO_ROOM = 2,
	VOICE_ROOM = 1
}
UIConst.RTM_RTCP2P_TYPE = {
	INVALID = 0,
	VIDEO = 2,
	VOICE = 1
}
UIConst.RTM_RTCP2PEVENT = {
	CANCEL = 1,
	NoAnswer = 5,
	CLOSE = 2,
	REFUSE = 4,
	ACCEPT = 3
}
UIConst.RTM_RTCADMIN_COMMAND = {
	ALLOW_SENDING_AUDIO = 3,
	FORBID_SENDING_AUDIO = 2,
	DISMISS_ADMINISTRATOR = 1,
	APPOINT_ADMINISTRATOR = 0,
	CLOSE_OTHERS_MICRO_CAMERA = 7,
	CLOSE_OTHERS_MICRO_PHONE = 6,
	ALLOW_SENDING_VIDEO = 5,
	FORBID_SENDING_VIDEO = 4
}
UIConst.QUEST_COURSE_BLACK_LIST = {
	UIConst.UI_ID_FUNC_MENU
}
UIConst.RESIST_STATE = {
	HEAVY = 2,
	LIGHT = 0,
	NONE = 1
}
UIConst.PET_LIST_PET_STATE = {
	NORMAL = 0,
	CD = 2,
	DEAD = 1
}
UIConst.PET_CROWN_STATE = {
	SILVER = 1,
	GOLD = 2,
	NONE = 0
}
UIConst.EVENT_TAB_TYPE = {
	ACTIVITY = 1,
	SCHOOL_GUIDE = 3,
	DAILY = 2
}
UIConst.EVENT_WEEKWISH_PAGE_STATE = {
	BEGIN = 0,
	EGG_GET = 3,
	EGG_APPEAR = 2,
	PRAYERS = 1
}
UIConst.DESCRIPTION_ITEM_TYPE = {
	TAB_NAME = 5,
	ORDER_TEXT = 4,
	NORMAL_TEXT = 3,
	SUB_TITLE = 2,
	TITLE = 1
}
UIConst.DESCRIPTION_ITEM_TYPE_2_TINDEX = {
	[UIConst.DESCRIPTION_ITEM_TYPE.SUB_TITLE] = 0,
	[UIConst.DESCRIPTION_ITEM_TYPE.ORDER_TEXT] = 1,
	[UIConst.DESCRIPTION_ITEM_TYPE.NORMAL_TEXT] = 2
}
UIConst.DESCRIPTION_POP_UP_TYPE = {
	NO_BTN = 0,
	TAB_BTN = 3,
	HAVE_TAB = 2,
	HAVE_BTN = 1
}
UIConst.NEW_PET_BATTLE_TYPE = {
	BREAK = "BREAK",
	ENERGY = "ENERGY",
	SUP = "SUP",
	DPS = "DPS",
	HEAL = "HEAL"
}
UIConst.PET_FUNCTION_TEXT_MAP = {
	[UIConst.NEW_PET_BATTLE_TYPE.DPS] = "petFunctionTextDPS",
	[UIConst.NEW_PET_BATTLE_TYPE.SUP] = "petFunctionTextSUP",
	[UIConst.NEW_PET_BATTLE_TYPE.HEAL] = "petFunctionTextHEAL",
	[UIConst.NEW_PET_BATTLE_TYPE.BREAK] = "petFunctionTextBREAK",
	[UIConst.NEW_PET_BATTLE_TYPE.ENERGY] = "petFunctionTextENERGY"
}
UIConst.PET_FUNCTION_PAGE_INDEX_MAP = {
	[UIConst.NEW_PET_BATTLE_TYPE.DPS] = 4,
	[UIConst.NEW_PET_BATTLE_TYPE.SUP] = 0,
	[UIConst.NEW_PET_BATTLE_TYPE.HEAL] = 3,
	[UIConst.NEW_PET_BATTLE_TYPE.BREAK] = 2,
	[UIConst.NEW_PET_BATTLE_TYPE.ENERGY] = 1
}
UIConst.GRAB_EGG_BAG_TYPE = {
	EMPTY = 0,
	NEARBY_ITEM = 7,
	PLAYER_BAG = 5,
	DEATH_BOX_MONSTER = 4,
	DEATH_BOX_PLAYER = 3,
	RESOURCE_BOX = 2,
	INVENTORY = 1
}
UIConst.GRAB_EGG_ITEM_USE_TYPE = {
	CARRY = 0,
	CALCINATION = 8,
	SAFE_BOX = 7,
	REPAIR = 6,
	SPLIT = 5,
	DISCARD = 4,
	USE = 3,
	UNLOAD = 2,
	EQUIP = 1
}
UIConst.TOPLOGO_TEAM_MATE_STATE = {
	AID = 2,
	FALLEN = 1,
	NEAR_DEAD = 0
}
UIConst.BLOOD_BREAK_STATE = {
	STATE_BREAK = 0,
	STATE_BREAK_RECOVER = 1
}
UIConst.USE_BOSS_TITLE_V2 = true
UIConst.ROGUE_FROM_TYPE = {
	CATCH_ROGUE = 0,
	BOSS_RUSH = 1
}
UIConst.PET_SLOT_DISPLAY_TYPE = {
	TradeMarketPet = 3,
	Homeland = 2,
	TradeMarketPetOverview = 4,
	Normal = 1
}
UIConst.PET_SLOT_SUB_DISPLAY_TYPE = {
	Homeland_Camp = 2,
	Normal = 1
}
UIConst.HOMECAR_UPGRADE_TYPE = {
	Decoration = 2,
	HomeCar = 1
}
UIConst.AIR_WALL_TIP_TYPE = {
	A3Text = 1,
	Dialogue = 1,
	None = 0
}
UIConst.AIR_WALL_TIP_ID = {
	GRAB_EGG_PVP_AIR_WALL = 300401
}
UIConst.HOME_CAMP_UITYPE = {
	MANAGER = 0,
	DISPATCH = 1
}
UIConst.HOME_CAMP_DISPATCH_STATE = {
	Dispatching = 2,
	UnDispatch = 0,
	Finished = 3
}
UIConst.HOME_CAMP_MANAGER_PAGE_TYPE = {
	DispatchMgr = 1,
	CampMgr = 0
}
UIConst.HOME_CAMP_PETS_SLOT_MAXCNT = 3
UIConst.BLACK_SCREEN_ID = 161
UIConst.EvolveStatus = {
	CANNOT_EVOLVE = 0,
	CAN_EVOLVE_NOT_FIRST = 2,
	CAN_EVOLVE_FIRST = 1
}
UIConst.TimeType = {
	Full = 1,
	OneTime = 3,
	Short = 2
}
UIConst.TargetTimeType = {
	Long = 1,
	MonthDay = 3,
	Short = 2
}
UIConst.IOS_REVIEW_LOCK_FUNC = {
	ACTIVITYCENTER = 1,
	service = 1
}
UIConst.PetMgrTabType = {
	EXPLORE = 1,
	BATTLE = 0,
	WAREHOUSE = 2
}
UIConst.PetMgrTabType2Name = {
	[0] = "BATTLE",
	"EXPLORE",
	"WAREHOUSE"
}
UIConst.EventEcoTraceState = {
	UnLock = 0,
	Active = 2,
	Researching = 1
}
UIConst.STARCOMP_POS = {
	BEFORE = "before",
	MAX = "max",
	AFTER = "after",
	PETINFO = "petInfo"
}
UIConst.DISPLAY_RESIST_TIME = 3
UIConst.GlazeType = {
	Upgrade = 1,
	Upgraded = 2,
	None = 0
}
UIConst.GlazeSkillPos = {
	Before = "before",
	After = "after"
}
UIConst.SkillAtkType = {
	Physics = 1,
	Assist = 0,
	Magic = 2
}
UIConst.SkillAtkType2UITag = {
	[UIConst.SkillAtkType.Assist] = 2,
	[UIConst.SkillAtkType.Physics] = 0,
	[UIConst.SkillAtkType.Magic] = 1
}
UIConst.SkillAtkTypeTagStrKey = {
	[UIConst.SkillAtkType.Assist] = "PETSKILL_ASSIST",
	[UIConst.SkillAtkType.Physics] = "PETSKILL_PHYSICS",
	[UIConst.SkillAtkType.Magic] = "PETSKILL_MAGIC"
}
UIConst.DEFAULT_BLACK_CHANGE = {
	0.3,
	0.5
}
UIConst.CONSOLE_UI_SCENE_CAMERA_DELAY_FRAMES = 4
UIConst.UI_SCENE_PRESENTATION_MIN_WAIT_FRAMES = 2
UIConst.UI_SCENE_PRESENTATION_TIMEOUT_SECONDS = 0.5
UIConst.BLUR_BG_INCLUDE_UI = 0
UIConst.BLUR_BG_ONLY_SCENE = 1
UIConst.Pet_ProperDetail_SubDesType = {
	ElementResist = 3,
	ElementRestrain = 2,
	Info = 1,
	None = 0
}
UIConst.BLUR_TIMING = {
	AFTER_SHOW = 2,
	BEFORE_OPEN = 1,
	COMPONENT_DEFAULT = 0,
	MANUAL_RECAPTURE = 4,
	DELAY = 3
}
UIConst.BLUR_DEFAULT_TIMEOUT_FRAMES = 3
UIConst.BLUR_TARGET = {
	AUTO = 3,
	INCLUDE_UI = 2,
	SCENE_ONLY = 1,
	FOLLOW_PREFAB = 0
}
UIConst.UI_BLUR_CONFIGS = {
	[UIConst.UI_ID_EVENT] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.SCENE_ONLY
	},
	[UIConst.UI_ID_FRIENDSHIP_UP] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PET_MANAGEMENT] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.AUTO
	},
	[UIConst.UI_ID_PET_MANAGEMENT_RELEASE_REVIEW] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PET_MANAGEMENT_FREE] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PET_PROPERTY] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_TOWER_WEEKLY_REWARD] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PIECES_ITEM_PANEL] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PET_EXCHANGE_SELECT] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_ITEM_VIEWER] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_SEASON_CALENDAR] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_EVENT_HALLLOWEEN_TASK] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_HOME_SEASON_COLLECTIONCROP_DECOMPOSE] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_MAP_NOURISH_TRIBUTE] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_PLAYER_LV_REWARD] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	},
	[UIConst.UI_ID_COMMON_USE_CONFIRM] = {
		timing = UIConst.BLUR_TIMING.BEFORE_OPEN,
		target = UIConst.BLUR_TARGET.INCLUDE_UI
	}
}
UIConst.GAMEPAD_ONLY_SETTING_FUNC_TYPES = {
	holdToEnterCatchMode = true,
	gamepadCursorSpeed = true,
	gyroscopeRatio = true,
	rumbleRatio = true,
	gamepadRightStickDeadzone = true,
	gamepadLeftStickDeadzone = true,
	invertVerticalLook = true,
	invertHorizontalLook = true
}
UIConst.NON_GAMEPAD_ONLY_SETTING_FUNC_TYPES = {
	invertHorizontalLookMouse = true,
	invertVerticalLookMouse = true
}
UIConst.GAMEPAD_STICK_DEADZONE_MIN = 0.01
UIConst.GAMEPAD_STICK_DEADZONE_MAX = 90
UIConst.SAFE_AREA_MIN_INSET_SCREEN_RATIO = 1.7777777777777777
UIConst.SAFE_AREA_MIN_INSET_SCREEN_RATIO_TOLERANCE = 0.01
UIConst.SAFE_AREA_MIN_INSET_CHECK_INTERVAL = 0.2
UIConst.SAFE_AREA_MIN_INSET_STARTUP_REFRESH_COUNT = 30
UIConst.SAFE_AREA_MIN_INSET_SCREEN_CHANGE_REFRESH_COUNT = 2

return UIConst
