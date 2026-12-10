-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\EntityCount\\Config\\EntityCountConfig.lua

return {
	rememberCulledPosition = true,
	replaceScoreMargin = 25,
	noModelInteractionReenterMarginMeters = 2,
	noModelInteractionDistanceMeters = 15,
	noModelInteractionDistanceLimitEnabled = true,
	ordinaryNpcReserve = 4,
	billboardDistanceMeters = 30,
	defaultNpcTier = 2,
	epsilon = 1e-06,
	infoPoolCapacity = 256,
	recoverTrackedNpc = true,
	displayLevelDistanceLimits = {
		landmarkExitMeters = 130,
		landmarkEnterMeters = 120,
		exitMeters = 70,
		enterMeters = 60,
		enabled = true
	},
	timing = {
		stable = 1,
		mobileBalance = 0.5,
		desktopBalance = 0.2,
		nearestSearchRadius = 4000,
		pendingCreateTimeout = 15,
		pendingRetry = 5,
		envBalance = 0.15
	},
	score = {
		far = 50,
		front = 120,
		near = 30,
		frontDiscount = 0.25,
		tierBBonus = 0,
		tierABonus = 200,
		tierSBonus = 400,
		base = 10000,
		retainAngleMargin = 2,
		halfAngle = 55
	},
	schedule = {
		movementDistance = 2,
		sliceDelay = 0.1,
		shortlistSize = 8,
		mobileDecisions = 1,
		desktopDecisions = 2,
		enabled = 1,
		mobileVisits = 32,
		desktopVisits = 128,
		minVisits = 4,
		turnDegrees = 15,
		cameraDistance = 2
	},
	InfoIndex = {
		DISTANCE_LIMITED = 13,
		NPC_TIER = 12,
		NO_MODEL = 11,
		LIFECYCLE_SERIAL = 10,
		RECOVERY_REVISION = 9,
		CULLED_Z = 8,
		CULLED_X = 7,
		EXEMPT_ACTIVE = 6,
		TEMPLATE_ID = 5,
		DISPLAY_LEVEL = 4,
		STATE = 3,
		POSITION = 2,
		STATIC_ID = 1,
		LANDMARK_DISTANCE = 14
	}
}
