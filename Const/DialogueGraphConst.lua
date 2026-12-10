-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Const\\DialogueGraphConst.lua

local UIConst = require("Const.UIConst")
local DialogueGraphConst = {
	SKIPPING_DURATION = 1,
	DIALOGUE_GRAPH_PLAY_APPROXIMATELY_EPS = 0.1,
	ENTITY_PUPPET_SET_POSITION_DISTANCE_MAX = 40,
	ENTITY_PLAYER_STATICID = 2,
	ENTITY_PET_STATICID = 1,
	ENTITY_PLAYER_SET_POSITION_DISTANCE_MAX = 25,
	DIALOGUE_GRAPH_ID_NAMING = 52753679,
	SKIP_FLOW_TRIGGER_DELAY = 0.5,
	SKIPPING_WAIT_REPEAT_TIME = 0.1,
	SKIP_PLAY_SPEED = 100,
	ENTITY_CUSTOM_STATIC_ID_MAX = 10,
	MONSTER_PAUSE_AI_RANGE = 20,
	RET_FLAG_FAILED = -1,
	RET_FLAG_SUCCESS = 0,
	RES_ID = "$DialogueGraph_%d.asset",
	NODE_FUNC_TYPE = {
		TOD_CHANGE_WEATHER = "changeWeather",
		ENTITY_DISABLE_DIALOGUE_CONTROLLER = "disableEntityDialogueController",
		EFFECT_STOP = "stopPlayEffect",
		ENTITY_PLAY_PM_PRESET = "playEntityPMPreset",
		EFFECT_PLAY = "playEffect",
		ENTITY_PLAY_VISIBILITY_EFFECT = "playEntityVisibilityEffect",
		EFFECT_GET_GENERATOR_ID = "getEffectGeneratorId",
		ENTITY_PLAY_VISIBILITY_EFFECTS = "playEntitiesVisibilityEffect",
		STOP_SOUND = "stopSound",
		CONDITION_CHECK_TRIGGER = "isCompleteCondition",
		PLAY_SOUND = "playSound",
		CONDITION_CHECK_STATUS = "conditionCheckStatus",
		UNPRELOAD_CUTSCENE = "unPreloadCutScene",
		SCENE_SET_CHARACTER_FILL_LIGHT = "setCharacterFillLight",
		PRELOAD_CUTSCENE = "preloadCutscene",
		SCENE_ATTACH_TO_GRAPH_ROOT = "attachToGraphRoot",
		PLAY_CUTSCENE = "playCutscene",
		SCENE_RESET_VOLUME = "resetVolume",
		CAMERA_ARE_BLEND_NODES_DISABLED = "areCameraBlendNodesDisabled",
		SCENE_STOP_VOLUME_ANIMATION = "stopVolumeAnimation",
		CAMERA_DISABLE_BLEND_NODES = "disableCameraBlendNodes",
		SCENE_DISABLE_VOLUME = "disableVolume",
		CAMERA_RESET_DIALOGSET = "resetDialogsetCamera",
		SCENE_APPLY_VOLUME = "applyVolume",
		CAMERA_STOP_SHAKE = "stopCameraShake",
		SCENE_STOP_LOCAL_ENVIRONMENT = "stopLocalEnvironment",
		CAMERA_START_SHAKE = "startCameraShake",
		SCENE_START_LOCAL_ENVIRONMENT = "startLocalEnvironment",
		CAMERA_APPLY_DOF = "applyCameraDof",
		SCENE_DISABLE_LOCAL_WIND = "disableLocalWind",
		CAMERA_SET_DOF_ACTIVE = "setCameraDofActive",
		SCENE_START_LOCAL_WIND = "startLocalWind",
		CAMERA_CANCEL_GRAPH_BLEND = "cancelGraphCameraBlend",
		SCENE_STOP_ENTITY_LIGHT = "stopEntityLight",
		CAMERA_START_GRAPH_BLEND = "startGraphCameraBlend",
		SCENE_DISABLE_ENTITY_LIGHT = "disableEntityLight",
		CAMERA_PLAYER_CANCEL_MODIFY_INFO = "cancelModifyPlayerCameraInfo",
		SCENE_START_ENTITY_LIGHT = "startEntityLight",
		CAMERA_PLAYER_MODIFY_INFO = "modifyPlayerCameraInfo",
		SCENE_STOP_LIGHT = "stopLight",
		CAMERA_PLAYER_SET_ZOOM_AND_ROTATION = "setPlayerCameraZoomAndRotation",
		UI_SHOW_BLACK_SCREEN = "showBlackScreen",
		CAMERA_APPLY_BLEND_TO_FIXED = "applyCameraBlendToFixed",
		DIALOGUE_GET_DIALOGSET_ENTITY_ID_BY_INDEX = "getDialogsetEntityIdByIndex",
		CAMERA_CANCEL_BLEND_TO_FIXED = "cancelBlendToFixed",
		DIALOGUE_GET_DIALOGSET_ENTITY_ID_BY_ID = "getDialogsetEntityIdByID",
		CAMERA_BLEND_TO_FIXED = "cameraBlendToFixed",
		DIALOGUE_GET_DIALOGSET_ROTATION_BY_INDEX = "getDialogsetRotationByIndex",
		CAMERA_ENABLE_NPC_DIALOGUE_CAMERA = "enableNpcDialogueCamera",
		DIALOGUE_GET_DIALOGSET_ROTATION_BY_ID = "getDialogsetRotationByID",
		UI_WAIT_CLOSE = "waitUIClose",
		DIALOGUE_GET_DIALOGSET_POSITION_BY_INDEX = "getDialogsetPositionByIndex",
		UI_CLOSE_UI = "closeUI",
		DIALOGUE_GET_DIALOGSET_POSITION_BY_ID = "getDialogsetPositionByID",
		UI_SHOW_UI = "showUI",
		DIALOGUE_START_GUIDE = "startGuide",
		UI_CLOSE_WHITE_SCREEN = "closeWhiteScreen",
		DIALOGUE_TRIGGER_CUSTOM_CALLBACK = "triggerCustomCallback",
		UI_SHOW_WHITE_SCREEN = "showWhiteScreen",
		DIALOGUE_CLEAR_NPC_OBSERVE = "clearNpcObserve",
		UI_CLOSE_BLACK_SCREEN = "closeBlackScreen",
		DIALOGUE_OPEN_NPC_OBSERVE = "openNpcObserve",
		ENTITY_PLAY_ANIMATOR_STATE = "playAnimatorState",
		DIALOGUE_IS_AUTO_PLAYING = "isAutoPlaying",
		ENTITY_STOP_FACIAL_ANIMATION = "stopEntityFacialAnimation",
		DIALOGUE_DISABLE_SKIP = "disableSkip",
		ENTITY_PLAY_FACIAL_ANIMATION = "playEntityFacialAnimation",
		DIALOGUE_ENABLE_SKIP = "enableSkip",
		ENTITY_STOP_ANIMATION = "stopEntityAnimation",
		DIALOGUE_DO_EVENT = "doEventByData",
		ENTITY_PLAY_ANIMATION = "playEntityAnimation",
		DIALOGUE_APPLY_DIALOGSET_CAMERA = "applyDialogsetCamera",
		ENTITY_CHANGE_STATE = "changeEntityState",
		DIALOGUE_CANCEL_PENDING_DIALOGSET = "cancelPendingDialogset",
		ENTITY_STEER = "steerEntity",
		DIALOGUE_ENTER_DIALOGSET = "enterDialogset",
		ENTITY_START_MOVE = "startEntityMove",
		DIALOGUE_STOP_PLOT_PHONE_CALL_ANIM = "stopPlotPhoneCallAnim",
		ENTITY_CANCEL_MULTI_LOOK_AT = "cancelMultiLookAt",
		DIALOGUE_PLAY_PLOT_PHONE_CALL_ANIM = "playPlotPhoneCallAnim",
		ENTITY_MULTI_LOOK_AT = "multiLookAt",
		DIALOGUE_EXIT_PRESET = "exitDialoguePreset",
		ENTITY_TRY_DETACH_FROM_VEHICLE = "tryDetachFromVehicle",
		DIALOGUE_ENTER_DIALOGUE_PRESET = "enterDialoguePreset",
		ENTITY_ENTITY_CANCEL_CAST_ABILITY = "entityCancelAbility",
		DIALOGUE_STOP_SIMPLE_NPC_CALL_ANIM = "stopSimpleNpcCallAnim",
		ENTITY_ENTITY_CAST_ABILITY = "entityCastAbility",
		DIALOGUE_PLAY_SIMPLE_NPC_CALL_ANIM = "playSimpleNpcCallAnim",
		ENTITY_SHOW_BUBBLE_EMOJI = "entityShowBubbleEmoji",
		DIALOGUE_CLOSE_DIALOG = "closeDialog",
		ENTITY_CANCEL_LOOK_AT_ROLE = "cancelLookAtRole",
		DIALOGUE_SHOW_DIALOG = "showDialog",
		ENTITY_LOOK_AT_ROLE = "lookAtRole",
		DIALOGUE_SET_MODEL = "setDialogueGraphModel",
		ENTITY_CAN_PLAY_SPECIAL_IDLE = "canPlaySpecialIdleInDialogueGraph",
		SET_FUN_TYPE_STATE_CHECK_SET_MODE = "setFuncTypeStateCheckSetMode",
		ENTITY_SET_ANIM_SPEED = "setEntityAnimSpeed",
		INIT_ON_NODE_START = "initOnNodeStart",
		ENTITY_RESUME_BT = "resumeBt",
		SCENE_DISABLE_LIGHT = "disableLight",
		ENTITY_PAUSE_BT = "pauseBt",
		SCENE_START_LIGHT = "startLight",
		ENTITY_SET_TRANSFORM = "setEntityTransform",
		DYNAMIC_VALUE_BIND = "bindDynamicValue",
		ENTITY_STOP_AUTO_PATH_FINDING = "stopEntityAutoPathFinding",
		DYNAMIC_VALUE_CREATE_DISTANCE = "getOrCreateDynamicDistanceValue",
		ENTITY_AUTO_PATH_FINDING = "entAutoPathFinding",
		DYNAMIC_VALUE_CREATE_COLOR_GRADIENT = "getOrCreateColorGradientValue",
		ENTITY_TRY_ATTACH_ON_VEHICLE = "tryAttachOnVehicle",
		DYNAMIC_VALUE_CREATE_ANIMATION_CURVE = "getOrCreateAnimationCurveValue",
		ENTITY_SET_ENTITY_TAKE_OVER = "setEntityTakeOver",
		ENTITY_AI_CHECK_RUNNING = "checkEntityAIRunning",
		ENTITY_CHECK_ENTITY_TAKE_OVER = "checkEntityTakeOver",
		ENTITY_PLAY_SWITCH_TO_PLAYER = "playSwitchToPlayer",
		PLAYER_SWITCH_CROUCH = "switchCrouch",
		ENTITY_PLAY_SWITCH_TO_PET = "playSwitchToPet",
		PLAYER_SWITCH_PET = "switchPet",
		ENTITY_CREATE_REF_VIRTUAL = "createRefVirtualEntity",
		PLAYER_STATE_ON_DISMOUNT = "onDismount",
		ENTITY_GET_OR_CREATE_HOME_FACILITY_PROXY = "getOrCreateHomeFacilityProxy",
		PLAYER_STATE_ON_MOUNT = "onMount",
		ENTITY_GET_SANDBOX_LEVEL_ITEM_TRANSFORM = "getSandboxLevelItemTransform",
		SCENE_RESET_VEGETATION_CULLING = "resetVegetationCulling",
		ENTITY_IS_PLAYER_IDLE = "isPlayerIdle",
		SCENE_SET_VEGETATION_CULLING_DISABLED = "setVegetationCullingDisabled",
		ENTITY_RESET_PLAYER_ACTIONS = "resetPlayerActions",
		TOD_RESET_WEATHER = "resetWeather",
		ENTITY_IS_IDLE = "isEntityIdle"
	},
	NODE_PRIORTTY = {
		RESTRICTED = 5,
		CRITICAL = 4,
		HIGH = 3,
		MED = 2,
		LOW = 1
	},
	PRIORITY = {
		EXTREME_LOW = -1,
		MED = 500,
		LOW = 0,
		HIGH = 1000
	},
	PLAYBACK_DECISION = {
		INTERRUPT = 3,
		QUEUE = 2,
		PARALLEL = 1,
		DISCARD = 4
	},
	DIALOGUE_GRAPH_STATE = {
		READY = 1,
		NONE = 0,
		DESTROY = 4,
		STOP = 3,
		PLAYING = 2
	},
	PLAYBACK_PERMISSION = {
		SKIP_DISABLED_FORCE = 8,
		NONE = 0,
		AUTO_PLAY = 2,
		TURN_ON = 1,
		SKIP = 4
	},
	PLAYBACK_STATE = {
		SKIPPING = 3,
		NONE = 0,
		NORMAL = 1,
		AUTO_PLAYING = 2
	},
	FINISHED_REASON = {
		INTERRUPTED_LOADING_FAILED = "INTERRUPTED_LOADING_FAILED",
		INTERRUPTED_FORCE_CLOSE_SERVER = "INTERRUPTED_FORCE_CLOSE_SERVER",
		INTERRUPTED_FORCE_CLOSE_EDITOR = "INTERRUPTED_FORCE_CLOSE_EDITOR",
		INTERRUPTED_LEAVE_SCENE = "INTERRUPTED_LEAVE_SCENE",
		INTERRUPTED_DISCONNECTED = "INTERRUPTED_DISCONNECTED",
		INTERRUPTED_CLEAR = "INTERRUPTED_CLEAR",
		INTERRUPTED_PLAYING = "INTERRUPTED_PLAYING",
		INTERRUPTED_PRIORITY = "INTERRUPTED_PRIORITY",
		INTERRUPTED_CRITICAL = "INTERRUPTED_CRITICAL",
		FINISHED = "FINISHED"
	},
	MODEL_TYPE = {
		CUSTOM = 3,
		NORMAL = 1,
		FREEDOM = 2
	},
	MODE_TYPE = {
		None = 0,
		Control = 2,
		Freedom = 1
	},
	HideAllUIWhiteList = {
		[UIConst.UI_ID_TOPLOGO] = true,
		[UIConst.UI_ID_NPC_CALL] = true,
		[UIConst.UI_ID_SKIP_PANEL] = true,
		[UIConst.UI_ID_DIALOGUE_ID] = true,
		[UIConst.UI_ID_GUIDE_PANEL] = true,
		[UIConst.UI_ID_NET_LOADING] = true,
		[UIConst.UI_ID_AI_ASSISTANT] = true,
		[UIConst.UI_ID_QTE_TIMELINE] = true,
		[UIConst.UI_ID_FISHING_CAPTURE_CONTRACT] = true,
		[UIConst.UI_ID_BLACK_SCREEN] = true,
		[UIConst.UI_ID_WHITE_SCREEN] = true,
		[UIConst.UI_ID_LOADING_SHOW] = true,
		[UIConst.UI_ID_SANDBOX_SWITCH_BLACK_SCREEN] = true,
		[UIConst.UI_PHOTO_SHOW_TIP] = true,
		[UIConst.UI_ID_DIALOG_REVIEW] = true,
		[UIConst.UI_ID_SUBTITLES_PANEL] = true,
		[UIConst.UI_ID_PLOT_PHONE_CALL] = true,
		[UIConst.UI_ID_BOTTOM_DIALOGUE] = true,
		[UIConst.UI_ID_CONFIG_TOPPING] = true,
		[UIConst.UI_ID_COMMON_CONFIRM] = true,
		[UIConst.UI_ID_DIALOGUE_SKIP] = true,
		[UIConst.UI_ID_GUIDE_POPUP_PANEL] = true,
		[UIConst.UI_ID_PET_SELECTION_PANEL] = true,
		[UIConst.UI_ID_COMMON_SKIP_PANEL] = true,
		[UIConst.UI_ID_BLACK_SCREEN_SKIP_PANEL] = true,
		[UIConst.UI_ID_SCENE_SELECTION_PANEL] = true,
		[UIConst.UI_ID_NATURAL_SELECTION_PANEL] = true,
		[UIConst.UI_ID_BLACK_CHANGE] = true
	},
	MobilePlatformWhiteList = {
		[UIConst.UI_ID_HUD_MOBILE_OPERATE] = true
	},
	CloseAllPanelWhiteList = {
		[UIConst.UI_ID_DEAD_PANEL] = true
	},
	GraphType = {
		MultiPlayer = 2,
		SinglePlayer = 1
	},
	EntityType = {
		VirtualEntity = 4,
		Pawn = 3,
		Puppet = 2,
		PlayerPet = 1,
		Player = 0,
		HomeFacility = 5
	},
	PM_PRESET_PLAY_TYPE = {
		SURFACE_EFFECT = 1,
		DEFAULT = 0
	},
	VIRTUAL_ENTITY_TYPE = {
		PLAYER_PET = 3,
		NPC = 2,
		PLAYER = 1,
		PLAYER_MATE_4 = 7,
		PLAYER_MATE_3 = 6,
		PLAYER_MATE_2 = 5,
		PLAYER_MATE_1 = 4
	},
	SETTING_KEY = {
		DIALOGUE_GRAPH_PLAY_SPEED = "playSpeed",
		DIALOGUE_GRAPH_AUTO_PLAY = "autoPlay"
	},
	DialogsetEnterType = {
		Move = 2,
		Teleport = 1
	},
	DialogsetExitType = {
		Reset = 1,
		Keep = 2
	},
	DialogsetSlotType = {
		VirtualNpc = 4,
		Npc = 3,
		MainPlayerPet = 2,
		MainPlayer = 1
	},
	PositionSyncType = {
		Dynamic = 2,
		KeepSync = 1,
		PauseSync = 0
	},
	SideEffectCategory = {
		IdempotentCommit = 2,
		Commit = 1,
		Rollbackable = 1
	},
	EventBlockWhiteList = {
		"Camera/ShowCursor"
	}
}
local FUNC_TYPE = DialogueGraphConst.NODE_FUNC_TYPE
local NODE_PRIORTTY = DialogueGraphConst.NODE_PRIORTTY

DialogueGraphConst.NODE_FUNC_MAP = {
	[FUNC_TYPE.DIALOGUE_SET_MODEL] = {
		priority = NODE_PRIORTTY.HIGH,
		stateCheckFunc = FUNC_TYPE.SET_FUN_TYPE_STATE_CHECK_SET_MODE
	},
	[FUNC_TYPE.DIALOGUE_SHOW_DIALOG] = {
		cancelFunc = FUNC_TYPE.DIALOGUE_CLOSE_DIALOG,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_CLOSE_DIALOG] = {
		relatedFunc = FUNC_TYPE.DIALOGUE_SHOW_DIALOG,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_PLAY_SIMPLE_NPC_CALL_ANIM] = {
		cancelFunc = FUNC_TYPE.DIALOGUE_STOP_SIMPLE_NPC_CALL_ANIM,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_STOP_SIMPLE_NPC_CALL_ANIM] = {
		relatedFunc = FUNC_TYPE.DIALOGUE_PLAY_SIMPLE_NPC_CALL_ANIM,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_ENTER_DIALOGUE_PRESET] = {
		cancelFunc = FUNC_TYPE.DIALOGUE_EXIT_PRESET,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_EXIT_PRESET] = {
		relatedFunc = FUNC_TYPE.DIALOGUE_ENTER_DIALOGUE_PRESET,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_PLAY_PLOT_PHONE_CALL_ANIM] = {
		cancelFunc = FUNC_TYPE.DIALOGUE_STOP_PLOT_PHONE_CALL_ANIM,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.DIALOGUE_STOP_PLOT_PHONE_CALL_ANIM] = {
		relatedFunc = FUNC_TYPE.DIALOGUE_PLAY_PLOT_PHONE_CALL_ANIM,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.UI_SHOW_BLACK_SCREEN] = {
		cancelFunc = FUNC_TYPE.UI_CLOSE_BLACK_SCREEN,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.UI_CLOSE_BLACK_SCREEN] = {
		relatedFunc = FUNC_TYPE.UI_SHOW_BLACK_SCREEN,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.UI_SHOW_WHITE_SCREEN] = {
		cancelFunc = FUNC_TYPE.UI_CLOSE_WHITE_SCREEN,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.UI_CLOSE_WHITE_SCREEN] = {
		relatedFunc = FUNC_TYPE.UI_SHOW_WHITE_SCREEN,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.UI_SHOW_UI] = {
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_ENABLE_NPC_DIALOGUE_CAMERA] = {
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_BLEND_TO_FIXED] = {
		cancelFunc = FUNC_TYPE.CAMERA_CANCEL_BLEND_TO_FIXED,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_APPLY_BLEND_TO_FIXED] = {
		cancelFunc = FUNC_TYPE.CAMERA_CANCEL_BLEND_TO_FIXED,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_PLAYER_SET_ZOOM_AND_ROTATION] = {
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_CANCEL_BLEND_TO_FIXED] = {
		relatedFunc = FUNC_TYPE.CAMERA_BLEND_TO_FIXED
	},
	[FUNC_TYPE.CAMERA_PLAYER_MODIFY_INFO] = {
		cancelFunc = FUNC_TYPE.CAMERA_PLAYER_CANCEL_MODIFY_INFO,
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.CAMERA_PLAYER_CANCEL_MODIFY_INFO] = {},
	[FUNC_TYPE.PLAY_CUTSCENE] = {
		priority = NODE_PRIORTTY.CRITICAL
	},
	[FUNC_TYPE.TOD_CHANGE_WEATHER] = {
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.TOD_RESET_WEATHER] = {
		priority = NODE_PRIORTTY.HIGH
	},
	[FUNC_TYPE.PLAYER_STATE_ON_MOUNT] = {
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.PLAYER_STATE_ON_DISMOUNT] = {
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.PLAYER_SWITCH_PET] = {
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.PLAYER_SWITCH_CROUCH] = {
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.ENTITY_SET_ENTITY_TAKE_OVER] = {
		priority = NODE_PRIORTTY.HIGH,
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.ENTITY_TRY_ATTACH_ON_VEHICLE] = {
		priority = NODE_PRIORTTY.HIGH,
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.ENTITY_AUTO_PATH_FINDING] = {
		priority = NODE_PRIORTTY.HIGH,
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	},
	[FUNC_TYPE.ENTITY_PAUSE_BT] = {
		cancelFunc = FUNC_TYPE.ENTITY_RESUME_BT
	},
	[FUNC_TYPE.ENTITY_RESUME_BT] = {
		relatedFunc = FUNC_TYPE.ENTITY_PAUSE_BT
	},
	[FUNC_TYPE.ENTITY_LOOK_AT_ROLE] = {
		cancelFunc = FUNC_TYPE.ENTITY_CANCEL_LOOK_AT_ROLE
	},
	[FUNC_TYPE.ENTITY_CANCEL_LOOK_AT_ROLE] = {
		relatedFunc = FUNC_TYPE.ENTITY_LOOK_AT_ROLE
	},
	[FUNC_TYPE.ENTITY_ENTITY_CAST_ABILITY] = {
		relatedFunc = FUNC_TYPE.ENTITY_ENTITY_CANCEL_CAST_ABILITY
	},
	[FUNC_TYPE.ENTITY_ENTITY_CANCEL_CAST_ABILITY] = {
		relatedFunc = FUNC_TYPE.ENTITY_ENTITY_CAST_ABILITY,
		checkFunc = FUNC_TYPE.ENTITY_CHECK_ENTITY_TAKE_OVER
	}
}
DialogueGraphConst.PRIORITY_MAP = {
	[DialogueGraphConst.PRIORITY.EXTREME_LOW] = {
		[DialogueGraphConst.PRIORITY.EXTREME_LOW] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT,
		[DialogueGraphConst.PRIORITY.LOW] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT,
		[DialogueGraphConst.PRIORITY.MED] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT,
		[DialogueGraphConst.PRIORITY.HIGH] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT
	},
	[DialogueGraphConst.PRIORITY.LOW] = {
		[DialogueGraphConst.PRIORITY.EXTREME_LOW] = DialogueGraphConst.PLAYBACK_DECISION.DISCARD,
		[DialogueGraphConst.PRIORITY.LOW] = DialogueGraphConst.PLAYBACK_DECISION.PARALLEL,
		[DialogueGraphConst.PRIORITY.MED] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT,
		[DialogueGraphConst.PRIORITY.HIGH] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT
	},
	[DialogueGraphConst.PRIORITY.MED] = {
		[DialogueGraphConst.PRIORITY.EXTREME_LOW] = DialogueGraphConst.PLAYBACK_DECISION.DISCARD,
		[DialogueGraphConst.PRIORITY.LOW] = DialogueGraphConst.PLAYBACK_DECISION.PARALLEL,
		[DialogueGraphConst.PRIORITY.MED] = DialogueGraphConst.PLAYBACK_DECISION.QUEUE,
		[DialogueGraphConst.PRIORITY.HIGH] = DialogueGraphConst.PLAYBACK_DECISION.INTERRUPT
	},
	[DialogueGraphConst.PRIORITY.HIGH] = {
		[DialogueGraphConst.PRIORITY.EXTREME_LOW] = DialogueGraphConst.PLAYBACK_DECISION.DISCARD,
		[DialogueGraphConst.PRIORITY.LOW] = DialogueGraphConst.PLAYBACK_DECISION.PARALLEL,
		[DialogueGraphConst.PRIORITY.MED] = DialogueGraphConst.PLAYBACK_DECISION.QUEUE,
		[DialogueGraphConst.PRIORITY.HIGH] = DialogueGraphConst.PLAYBACK_DECISION.QUEUE
	}
}
DialogueGraphConst.ModelTypeMap = {
	[DialogueGraphConst.MODEL_TYPE.NORMAL] = {
		exitCatchMode = true,
		hideTopLogo = true,
		hideAllUI = true,
		resetAllActions = true,
		blockEvent = true
	},
	[DialogueGraphConst.MODEL_TYPE.FREEDOM] = {
		hideAllUI = true,
		hideTopLogo = true
	},
	[DialogueGraphConst.MODEL_TYPE.CUSTOM] = {}
}
DialogueGraphConst.BlendFunction = {
	Linear = 0,
	Cubic = 4,
	EaseInOut = 3,
	EaseOut = 2,
	EaseIn = 1
}
DialogueGraphConst.MovementType = {
	None = 0,
	OrbitalMovement = 2,
	LocalMovement = 1,
	SelfRotation = 3
}
DialogueGraphConst.MovementMode = {
	PingPong = 2,
	Loop = 1,
	Once = 0
}

local VirCamBlendFunction = CS.FunPlus.WorldX.VirtualCamera.VirtualCameraBlendFunction

DialogueGraphConst.CameraBlendFunction = {
	Linear = VirCamBlendFunction.Linear,
	EaseIn = VirCamBlendFunction.EaseIn,
	EaseOut = VirCamBlendFunction.EaseOut,
	EaseInOut = VirCamBlendFunction.EaseInOut,
	Cubic = VirCamBlendFunction.Cubic
}
DialogueGraphConst.DIALOGUE_GRAPH_LEGACY_TOPLOGO_COMPONENTS = {
	"multiPlayer"
}
DialogueGraphConst.DIALOGUE_STATE_KEY = {
	HIDE_TOP_LOGO = "hideTopLogo",
	HIDE_ALL_UI = "hideAllUI",
	AMBIENT_INTENSITY = "ambientIntensity",
	DISABLE_SPACE_FOLLOW = "disableSpaceFollow",
	STATE_CONFLICT = "stateConflict",
	HIDE_MARK_SHARE = "hideMarkShare",
	HIDE_INTERACTION_SIGN = "hideInteractionSign",
	HIDE_COMBAT_PUPPET = "hideCombatPuppet",
	HIDE_ENTITIES = "hideEntities"
}

return DialogueGraphConst
