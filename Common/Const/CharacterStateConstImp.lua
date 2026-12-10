-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\CharacterStateConstImp.lua

local CharacterStateConst = {
	[0] = {
		name = "NONE"
	},
	{
		isStateMachine = true,
		name = "LOCOMOTION",
		parent = 0
	},
	{
		isStateMachine = true,
		name = "SPEEDBURST",
		parent = 1
	},
	{
		parent = 2,
		name = "SPEEDBURSTLOOP"
	},
	{
		parent = 1,
		name = "IDLE"
	},
	{
		parent = 1,
		name = "RUN"
	},
	{
		parent = 1,
		name = "DASH"
	},
	{
		parent = 1,
		name = "WALK"
	},
	{
		parent = 1,
		name = "SPRINT"
	},
	{
		parent = 1,
		name = "TURN"
	},
	{
		isStateMachine = true,
		name = "AIRING",
		parent = 0
	},
	{
		parent = 10,
		name = "FALL"
	},
	{
		parent = 10,
		name = "GROUNDFALL"
	},
	{
		parent = 10,
		name = "JUMP"
	},
	{
		parent = 10,
		name = "JUMPINRUN"
	},
	{
		isStateMachine = true,
		name = "CLIMBING",
		parent = 0
	},
	{
		parent = 15,
		name = "CLIMBIDLE"
	},
	{
		parent = 15,
		name = "CLIMBMOVE"
	},
	{
		parent = 15,
		name = "CLIMBON"
	},
	{
		parent = 15,
		name = "CLIMBOFF"
	},
	{
		isStateMachine = true,
		name = "FLYING",
		parent = 0
	},
	{
		parent = 20,
		name = "FLYHOVER"
	},
	{
		parent = 20,
		name = "FLYMOVE"
	},
	{
		parent = 20,
		name = "FLYRISE"
	},
	{
		parent = 20,
		name = "FLYENDGRAB"
	},
	{
		parent = 20,
		name = "FLYSTARTGRAB"
	},
	{
		isStateMachine = true,
		name = "GLIDING",
		parent = 0
	},
	{
		parent = 26,
		name = "GLIDEIDLE"
	},
	{
		parent = 26,
		name = "GLIDEMOVE"
	},
	{
		parent = 26,
		name = "GLIDESTART"
	},
	{
		isStateMachine = true,
		name = "SWIMMING",
		parent = 0
	},
	{
		parent = 30,
		name = "SWIMIDLE"
	},
	{
		parent = 30,
		name = "SWIMFASTMOVE"
	},
	{
		parent = 30,
		name = "SWIMMOVE"
	},
	{
		parent = 30,
		name = "SWIMJUMP"
	},
	{
		isStateMachine = true,
		name = "SNEAK",
		parent = 0
	},
	{
		parent = 35,
		name = "SNEAKIDLE"
	},
	{
		parent = 35,
		name = "SNEAKMOVE"
	},
	{
		isStateMachine = true,
		name = "MIMICRY",
		parent = 0
	},
	{
		parent = 38,
		name = "MIMICRYIDLE"
	},
	{
		isStateMachine = true,
		name = "GROUND",
		parent = 0
	},
	{
		parent = 40,
		name = "GROUNDIDLE"
	},
	{
		parent = 40,
		name = "GROUNDWALK"
	},
	{
		parent = 40,
		name = "AIR2GROUND"
	},
	{
		isStateMachine = true,
		name = "SKATEBOARD",
		parent = 0
	},
	{
		parent = 44,
		name = "SKATEBOARDMOVE"
	},
	{
		isStateMachine = true,
		name = "SWIMMIMICRY",
		parent = 0
	},
	{
		parent = 46,
		name = "SWIMMIMICRYIDLE"
	},
	{
		isStateMachine = true,
		name = "SPECIALMOVE",
		parent = 0
	},
	{
		parent = 48,
		name = "SPECIALMOVEFORWARD"
	},
	{
		parent = 48,
		name = "SPECIALMOVEIDLE"
	},
	{
		isStateMachine = true,
		name = "MOUNTING",
		parent = 0
	},
	{
		parent = 51,
		name = "MOUNT"
	},
	{
		parent = 51,
		name = "MOUNTSPECIAL"
	},
	{
		parent = 51,
		name = "MOUNTENTER"
	},
	{
		parent = 51,
		name = "MOUNTEXIT"
	},
	{
		isStateMachine = true,
		name = "STORYBEHAVIOR",
		parent = 0
	},
	{
		parent = 56,
		name = "STORYTURN"
	},
	{
		isStateMachine = true,
		name = "HIDEMIMICRY",
		parent = 0
	},
	{
		parent = 58,
		name = "HIDEMIMICRYIDLE"
	},
	{
		isStateMachine = true,
		name = "STATICSPAWN",
		parent = 0
	},
	{
		parent = 60,
		name = "STATICSPAWNIDLE"
	},
	{
		isStateMachine = true,
		name = "PERFORM",
		parent = 0
	},
	{
		parent = 62,
		name = "PERFORMSTART"
	},
	{
		parent = 62,
		name = "PERFORMLOOP"
	},
	{
		parent = 62,
		name = "PERFORMEND"
	},
	{
		isStateMachine = true,
		name = "STATICLOCOMOTION",
		parent = 0
	},
	{
		parent = 66,
		name = "STATICLOCOMOTIONIDLE"
	},
	{
		isStateMachine = true,
		name = "CLIMBWATERFALL",
		parent = 0
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLJUMPON"
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLMOVE"
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLIDLE"
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLJUMPDASH"
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLJUMPTOP"
	},
	{
		parent = 68,
		name = "CLIMBWATERFALLJUMPOUT"
	},
	{
		isStateMachine = true,
		name = "SURF",
		parent = 0
	},
	{
		parent = 75,
		name = "SURFSTART"
	},
	{
		parent = 75,
		name = "SURFLOOP"
	},
	{
		parent = 75,
		name = "SURFSTOP"
	},
	{
		parent = 75,
		name = "SURFJUMP"
	},
	{
		parent = 75,
		name = "SURFFALL"
	},
	{
		isStateMachine = true,
		name = "FOURWAY",
		parent = 0
	},
	{
		parent = 81,
		name = "FOURWAYMOVE"
	},
	{
		parent = 81,
		name = "FOURWAYIDLE"
	},
	{
		isStateMachine = true,
		name = "BEATTACH",
		parent = 0
	},
	{
		parent = 84,
		name = "BEATTACHED"
	},
	{
		parent = 0,
		name = "LAND"
	},
	{
		parent = 0,
		name = "FLYCHARGING"
	},
	{
		parent = 0,
		name = "SNEAKIN"
	},
	{
		parent = 0,
		name = "SNEAKOUT"
	},
	{
		parent = 0,
		name = "SNEAKOUTBYHIT"
	},
	{
		parent = 0,
		name = "DEAD"
	},
	{
		parent = 0,
		name = "PLAYANIMATIONSCRIPT"
	},
	{
		parent = 0,
		name = "GROUNDOUT"
	},
	{
		parent = 0,
		name = "GROUNDIN"
	},
	{
		parent = 0,
		name = "APPEARDASH"
	},
	{
		parent = 0,
		name = "SPECIALDEFENSE"
	},
	{
		parent = 0,
		name = "MIMICRYIN"
	},
	{
		parent = 0,
		name = "MIMICRYOUT"
	},
	{
		parent = 0,
		name = "SWIMMIMICRYIN"
	},
	{
		parent = 0,
		name = "SWIMMIMICRYOUT"
	},
	{
		parent = 0,
		name = "PATHFINDING"
	},
	{
		parent = 0,
		name = "SPECIALMOVEIN"
	},
	{
		parent = 0,
		name = "SPECIALMOVEOUT"
	},
	{
		parent = 0,
		name = "HIDEMIMICRYIN"
	},
	{
		parent = 0,
		name = "HIDEMIMICRYOUT"
	},
	{
		parent = 0,
		name = "TAKEROOTIN"
	},
	{
		parent = 0,
		name = "TAKEROOT"
	},
	{
		parent = 0,
		name = "TAKEROOTOUT"
	},
	{
		parent = 0,
		name = "BEGRAB"
	},
	{
		parent = 0,
		name = "HOMEWORK"
	},
	{
		parent = 0,
		name = "SANDBOXSPECIAL"
	},
	{
		parent = 0,
		name = "TRAINFOLLOW"
	},
	{
		parent = 0,
		name = "CARRYOUT"
	},
	{
		parent = 0,
		name = "CARRYIN"
	},
	{
		parent = 0,
		name = "BEATTACHIN"
	},
	{
		parent = 0,
		name = "BEATTACHOUT"
	},
	{
		parent = 0,
		name = "PHYFROZEN"
	},
	{
		parent = 1,
		name = "CUSTOMANIMATION"
	},
	{
		parent = 1,
		name = "RUNSTOP"
	},
	{
		parent = 1,
		name = "SPRINTSTOP"
	},
	{
		isStateMachine = true,
		name = "CROUCHING",
		parent = 0
	},
	{
		parent = 121,
		name = "CROUCHIDLE"
	},
	{
		parent = 121,
		name = "CROUCHMOVE"
	},
	{
		parent = 121,
		name = "CROUCHEXIT"
	},
	{
		parent = 2,
		name = "SPEEDBURSTSTART"
	},
	{
		parent = 2,
		name = "SPEEDBURSTEND"
	},
	{
		parent = 2,
		name = "SPEEDBURSTFALL"
	},
	{
		parent = 2,
		name = "SPEEDBURSTJUMP"
	},
	{
		parent = 1,
		name = "SPRINTTURN"
	},
	{
		parent = 10,
		name = "BOUNCE"
	},
	{
		parent = 15,
		name = "CLIMBSLIP"
	},
	{
		parent = 15,
		name = "CLIMBDASH"
	},
	{
		parent = 15,
		name = "CLIMBSPRINT"
	},
	{
		parent = 20,
		name = "FLYDASH"
	},
	{
		parent = 20,
		name = "FLYSPRINT"
	},
	{
		parent = 26,
		name = "GLIDERISE"
	},
	{
		parent = 30,
		name = "SWIMDASH"
	},
	{
		isStateMachine = true,
		name = "SKILLMOTION",
		parent = 0
	},
	{
		parent = 138,
		name = "SKILLMOVE"
	},
	{
		parent = 138,
		name = "SKILLJUMP"
	},
	{
		parent = 138,
		name = "SKILLJUMPEND"
	},
	{
		parent = 138,
		name = "SKILLJUMPFALL"
	},
	{
		parent = 138,
		name = "SKILLIDLE"
	},
	{
		parent = 138,
		name = "SKILLDASH"
	},
	{
		isStateMachine = true,
		name = "HOOKSPRINT",
		parent = 0
	},
	{
		parent = 145,
		name = "HOOKWAIT"
	},
	{
		parent = 145,
		name = "HOOKSUCCESS"
	},
	{
		parent = 145,
		name = "HOOKSPRINTLOOP"
	},
	{
		parent = 145,
		name = "HOOKSUCCESSEND"
	},
	{
		parent = 145,
		name = "HOOKFAILLOOP"
	},
	{
		parent = 145,
		name = "HOOKFAILEND"
	},
	{
		parent = 145,
		name = "HOOKAIM"
	},
	{
		parent = 145,
		name = "HOOKSTART"
	},
	{
		isStateMachine = true,
		name = "SPECIALRIDE",
		parent = 0
	},
	{
		parent = 154,
		name = "SPECIALRIDECLIMBON"
	},
	{
		parent = 154,
		name = "SPECIALRIDEBREAKFAIL"
	},
	{
		parent = 154,
		name = "SPECIALRIDEBREAKSUCCESS"
	},
	{
		parent = 154,
		name = "SPECIALRIDEIDLE"
	},
	{
		isStateMachine = true,
		name = "LATERALATTACK",
		parent = 0
	},
	{
		parent = 159,
		name = "NORMALSTANDATTACK"
	},
	{
		parent = 159,
		name = "LEFTSIDEATTACK"
	},
	{
		parent = 159,
		name = "RIGHTSIDEATTACK"
	},
	{
		parent = 159,
		name = "FRONTSIDEATTACK"
	},
	{
		parent = 159,
		name = "BACKSIDEATTACK"
	},
	{
		parent = 0,
		name = "SKILL"
	},
	{
		parent = 0,
		name = "NORMALATTACK"
	},
	{
		parent = 0,
		name = "STRUGGLE"
	},
	{
		parent = 0,
		name = "HOOKCANCEL"
	},
	{
		parent = 0,
		name = "SKILLGLIDING"
	},
	{
		parent = 0,
		name = "SKILLGLIDINGEND"
	},
	{
		parent = 0,
		name = "INFLATEDASH"
	},
	{
		parent = 0,
		name = "SOCIALANIM"
	},
	{
		parent = 0,
		name = "CLOUD"
	},
	{
		parent = 121,
		name = "CROUCHTHROWIDLE"
	},
	{
		parent = 121,
		name = "CROUCHTHROWMOVE"
	},
	{
		isStateMachine = true,
		name = "THROWING",
		parent = 0
	},
	{
		parent = 176,
		name = "THROWWALK"
	},
	{
		parent = 176,
		name = "THROWIDLE"
	},
	{
		isStateMachine = true,
		name = "MAGNESIS",
		parent = 0
	},
	{
		parent = 179,
		name = "MAGNESISBEGIN"
	},
	{
		parent = 179,
		name = "MAGNESISGRABWALK"
	},
	{
		parent = 179,
		name = "MAGNESISTHROW"
	},
	{
		parent = 179,
		name = "MAGNESISGRABIDLE"
	},
	{
		isStateMachine = true,
		name = "CLIMBACROSS",
		parent = 0
	},
	{
		parent = 184,
		name = "CLIMBACROSSSTEPUP"
	},
	{
		parent = 184,
		name = "CLIMBACROSSL"
	},
	{
		parent = 184,
		name = "CLIMBACROSSH"
	},
	{
		parent = 44,
		name = "SKATEBOARDSTART"
	},
	{
		parent = 44,
		name = "SKATEBOARDJUMPSTART"
	},
	{
		parent = 44,
		name = "SKATEBOARDJUMPFALL"
	},
	{
		parent = 44,
		name = "SKATEBOARDJUMPEND"
	},
	{
		isStateMachine = true,
		name = "DRUMMING",
		parent = 0
	},
	{
		parent = 192,
		name = "DRUMIDLE"
	},
	{
		parent = 192,
		name = "DRUMLEFTHAND"
	},
	{
		parent = 192,
		name = "DRUMRIGHTHAND"
	},
	{
		parent = 192,
		name = "DRUMLEFTSTOP"
	},
	{
		parent = 192,
		name = "DRUMRIGHTSTOP"
	},
	{
		parent = 138,
		name = "SKILLEND"
	},
	{
		parent = 138,
		name = "SKILLIDLETOMOVE"
	},
	{
		parent = 138,
		name = "SKILLMOVETOIDLE"
	},
	{
		parent = 138,
		name = "SKILLBEGIN"
	},
	{
		isStateMachine = true,
		name = "SKILLTHROWING",
		parent = 0
	},
	{
		parent = 202,
		name = "SKILLTHROWIDLE"
	},
	{
		parent = 202,
		name = "SKILLTHROWMOVE"
	},
	{
		isStateMachine = true,
		name = "WALKINGATTACK",
		parent = 0
	},
	{
		parent = 205,
		name = "WALKINGATTACKIDLE"
	},
	{
		parent = 205,
		name = "WALKINGATTACKMOVE"
	},
	{
		isStateMachine = true,
		name = "BEGG",
		parent = 0
	},
	{
		parent = 208,
		name = "BEGGPICK"
	},
	{
		parent = 208,
		name = "BEGGIDLE"
	},
	{
		parent = 208,
		name = "BEGGRUN"
	},
	{
		parent = 208,
		name = "BEGGDROP"
	},
	{
		parent = 208,
		name = "BEGGLAND"
	},
	{
		parent = 208,
		name = "BEGGFALL"
	},
	{
		parent = 208,
		name = "BEGGJUMP"
	},
	{
		isStateMachine = true,
		name = "FALLEN",
		parent = 0
	},
	{
		parent = 216,
		name = "FALLENIDLE"
	},
	{
		parent = 216,
		name = "FALLENDMOVESTART"
	},
	{
		parent = 216,
		name = "FALLENMOVELOOP"
	},
	{
		parent = 216,
		name = "FALLENMOVELOOPEND"
	},
	{
		parent = 216,
		name = "FALLENSTANDUP"
	},
	{
		parent = 216,
		name = "FALLENSTART"
	},
	{
		parent = 216,
		name = "FALLENFALL"
	},
	{
		parent = 216,
		name = "FALLENFALLTOGROUND"
	},
	{
		isStateMachine = true,
		name = "AID",
		parent = 0
	},
	{
		parent = 225,
		name = "AIDSTART"
	},
	{
		parent = 225,
		name = "AIDLOOP"
	},
	{
		parent = 225,
		name = "AIDEND"
	},
	{
		isStateMachine = true,
		name = "EGGMODE",
		parent = 0
	},
	{
		parent = 229,
		name = "EGGMODEIDLE"
	},
	{
		parent = 229,
		name = "EGGMODEJUMP"
	},
	{
		parent = 229,
		name = "EGGMODEBEATTACHED"
	},
	{
		isStateMachine = true,
		name = "DIGEGG",
		parent = 0
	},
	{
		parent = 233,
		name = "DIGEGGSTART"
	},
	{
		parent = 233,
		name = "DIGEGGIDLE"
	},
	{
		parent = 233,
		name = "DIGEGGACTION"
	},
	{
		parent = 233,
		name = "DIGEGGEND"
	},
	{
		isStateMachine = true,
		name = "CARRY",
		parent = 0
	},
	{
		parent = 238,
		name = "CARRYSTART"
	},
	{
		parent = 238,
		name = "CARRYIDLE"
	},
	{
		parent = 238,
		name = "CARRYRUN"
	},
	{
		parent = 238,
		name = "CARRYLAND"
	},
	{
		parent = 238,
		name = "CARRYFALL"
	},
	{
		parent = 238,
		name = "CARRYEND"
	},
	{
		isStateMachine = true,
		name = "FISHINGCAPTURE",
		parent = 0
	},
	{
		parent = 245,
		name = "FISHINGCAPTUREIDLE"
	},
	{
		parent = 245,
		name = "FISHINGCAPTUREMOVE"
	},
	{
		parent = 0,
		name = "REVIVE"
	},
	{
		parent = 0,
		name = "NEARDEAD"
	},
	SPECIALMOVEFORWARD = 49,
	SPECIALMOVEIDLE = 50,
	MOUNTING = 51,
	MOUNT = 52,
	CLIMBWATERFALLJUMPDASH = 72,
	CLIMBWATERFALLJUMPTOP = 73,
	CLIMBWATERFALLJUMPOUT = 74,
	SURF = 75,
	SURFSTART = 76,
	SURFLOOP = 77,
	SURFSTOP = 78,
	SURFJUMP = 79,
	SURFFALL = 80,
	FOURWAY = 81,
	FOURWAYMOVE = 82,
	FOURWAYIDLE = 83,
	BEATTACH = 84,
	BEATTACHED = 85,
	LAND = 86,
	NEARDEAD = 249,
	REVIVE = 248,
	FISHINGCAPTUREMOVE = 247,
	FISHINGCAPTUREIDLE = 246,
	FISHINGCAPTURE = 245,
	CARRYEND = 244,
	CARRYFALL = 243,
	CARRYLAND = 242,
	CARRYRUN = 241,
	CARRYIDLE = 240,
	CARRYSTART = 239,
	CARRY = 238,
	DIGEGGEND = 237,
	DIGEGGACTION = 236,
	DIGEGGIDLE = 235,
	DIGEGGSTART = 234,
	DIGEGG = 233,
	EGGMODEBEATTACHED = 232,
	EGGMODEJUMP = 231,
	EGGMODEIDLE = 230,
	EGGMODE = 229,
	AIDEND = 228,
	AIDLOOP = 227,
	AIDSTART = 226,
	AID = 225,
	FALLENFALLTOGROUND = 224,
	FALLENFALL = 223,
	FALLENSTART = 222,
	FALLENSTANDUP = 221,
	FALLENMOVELOOPEND = 220,
	FALLENMOVELOOP = 219,
	FALLENDMOVESTART = 218,
	FALLENIDLE = 217,
	FALLEN = 216,
	BEGGJUMP = 215,
	BEGGFALL = 214,
	BEGGLAND = 213,
	BEGGDROP = 212,
	BEGGRUN = 211,
	BEGGIDLE = 210,
	BEGGPICK = 209,
	BEGG = 208,
	WALKINGATTACKMOVE = 207,
	WALKINGATTACKIDLE = 206,
	WALKINGATTACK = 205,
	SKILLTHROWMOVE = 204,
	SKILLTHROWIDLE = 203,
	SKILLTHROWING = 202,
	SKILLBEGIN = 201,
	SKILLMOVETOIDLE = 200,
	SKILLIDLETOMOVE = 199,
	SKILLEND = 198,
	DRUMRIGHTSTOP = 197,
	DRUMLEFTSTOP = 196,
	DRUMRIGHTHAND = 195,
	DRUMLEFTHAND = 194,
	DRUMIDLE = 193,
	DRUMMING = 192,
	SKATEBOARDJUMPEND = 191,
	SKATEBOARDJUMPFALL = 190,
	SKATEBOARDJUMPSTART = 189,
	SKATEBOARDSTART = 188,
	CLIMBACROSSH = 187,
	CLIMBACROSSL = 186,
	CLIMBACROSSSTEPUP = 185,
	CLIMBACROSS = 184,
	MAGNESISGRABIDLE = 183,
	MAGNESISTHROW = 182,
	MAGNESISGRABWALK = 181,
	MAGNESISBEGIN = 180,
	MAGNESIS = 179,
	THROWIDLE = 178,
	THROWWALK = 177,
	THROWING = 176,
	CROUCHTHROWMOVE = 175,
	CROUCHTHROWIDLE = 174,
	CLOUD = 173,
	SOCIALANIM = 172,
	INFLATEDASH = 171,
	SKILLGLIDINGEND = 170,
	SKILLGLIDING = 169,
	HOOKCANCEL = 168,
	STRUGGLE = 167,
	NORMALATTACK = 166,
	SKILL = 165,
	BACKSIDEATTACK = 164,
	SPECIALRIDE = 154,
	HOOKSTART = 153,
	HOOKAIM = 152,
	HOOKFAILEND = 151,
	HOOKFAILLOOP = 150,
	HOOKSUCCESSEND = 149,
	HOOKSPRINTLOOP = 148,
	HOOKSUCCESS = 147,
	HOOKWAIT = 146,
	HOOKSPRINT = 145,
	SKILLDASH = 144,
	SKILLIDLE = 143,
	SKILLJUMPFALL = 142,
	SKILLJUMPEND = 141,
	SKILLJUMP = 140,
	SKILLMOVE = 139,
	SKILLMOTION = 138,
	SWIMDASH = 137,
	GLIDERISE = 136,
	FLYSPRINT = 135,
	FLYDASH = 134,
	CLIMBSPRINT = 133,
	CLIMBDASH = 132,
	CLIMBSLIP = 131,
	BOUNCE = 130,
	SPRINTTURN = 129,
	SPEEDBURSTJUMP = 128,
	SPEEDBURSTFALL = 127,
	SPEEDBURSTEND = 126,
	SPEEDBURSTSTART = 125,
	CROUCHEXIT = 124,
	CROUCHMOVE = 123,
	CROUCHIDLE = 122,
	CROUCHING = 121,
	SPRINTSTOP = 120,
	RUNSTOP = 119,
	CUSTOMANIMATION = 118,
	PHYFROZEN = 117,
	BEATTACHOUT = 116,
	BEATTACHIN = 115,
	CARRYIN = 114,
	CARRYOUT = 113,
	TRAINFOLLOW = 112,
	SANDBOXSPECIAL = 111,
	HOMEWORK = 110,
	BEGRAB = 109,
	TAKEROOTOUT = 108,
	TAKEROOT = 107,
	TAKEROOTIN = 106,
	HIDEMIMICRYOUT = 105,
	HIDEMIMICRYIN = 104,
	SPECIALMOVEOUT = 103,
	SPECIALMOVEIN = 102,
	PATHFINDING = 101,
	SWIMMIMICRYOUT = 100,
	SWIMMIMICRYIN = 99,
	MIMICRYOUT = 98,
	MIMICRYIN = 97,
	SPECIALDEFENSE = 96,
	APPEARDASH = 95,
	GROUNDIN = 94,
	GROUNDOUT = 93,
	PLAYANIMATIONSCRIPT = 92,
	DEAD = 91,
	SNEAKOUTBYHIT = 90,
	SNEAKOUT = 89,
	SNEAKIN = 88,
	FLYCHARGING = 87,
	SNEAKMOVE = 37,
	SNEAKIDLE = 36,
	SNEAK = 35,
	SWIMJUMP = 34,
	SWIMMOVE = 33,
	SWIMFASTMOVE = 32,
	SWIMIDLE = 31,
	SWIMMING = 30,
	GLIDESTART = 29,
	GLIDEMOVE = 28,
	GLIDEIDLE = 27,
	GLIDING = 26,
	FLYSTARTGRAB = 25,
	FLYENDGRAB = 24,
	FLYRISE = 23,
	CLIMBWATERFALLIDLE = 71,
	CLIMBWATERFALLMOVE = 70,
	CLIMBWATERFALLJUMPON = 69,
	CLIMBWATERFALL = 68,
	STATICLOCOMOTIONIDLE = 67,
	STATICLOCOMOTION = 66,
	PERFORMEND = 65,
	PERFORMLOOP = 64,
	JUMPINRUN = 14,
	JUMP = 13,
	GROUNDFALL = 12,
	FALL = 11,
	AIRING = 10,
	TURN = 9,
	SPRINT = 8,
	WALK = 7,
	DASH = 6,
	RUN = 5,
	IDLE = 4,
	SPEEDBURSTLOOP = 3,
	SPEEDBURST = 2,
	LOCOMOTION = 1,
	NONE = 0,
	SPECIALMOVE = 48,
	SWIMMIMICRYIDLE = 47,
	SWIMMIMICRY = 46,
	SKATEBOARDMOVE = 45,
	SKATEBOARD = 44,
	AIR2GROUND = 43,
	GROUNDWALK = 42,
	GROUNDIDLE = 41,
	GROUND = 40,
	MIMICRYIDLE = 39,
	MIMICRY = 38,
	FRONTSIDEATTACK = 163,
	RIGHTSIDEATTACK = 162,
	LEFTSIDEATTACK = 161,
	NORMALSTANDATTACK = 160,
	LATERALATTACK = 159,
	SPECIALRIDEIDLE = 158,
	SPECIALRIDEBREAKSUCCESS = 157,
	SPECIALRIDEBREAKFAIL = 156,
	SPECIALRIDECLIMBON = 155,
	FLYMOVE = 22,
	FLYHOVER = 21,
	FLYING = 20,
	CLIMBOFF = 19,
	CLIMBON = 18,
	CLIMBMOVE = 17,
	CLIMBIDLE = 16,
	CLIMBING = 15,
	PERFORMSTART = 63,
	PERFORM = 62,
	STATICSPAWNIDLE = 61,
	STATICSPAWN = 60,
	HIDEMIMICRYIDLE = 59,
	HIDEMIMICRY = 58,
	STORYTURN = 57,
	STORYBEHAVIOR = 56,
	MOUNTEXIT = 55,
	MOUNTENTER = 54,
	MOUNTSPECIAL = 53
}

return CharacterStateConst
