-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91324977.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91324977,
	nodes = {
		[0] = {
			kind = 6,
			fields = {
				retFlag = 2
			},
			flowIn = {
				End = 0
			}
		},
		{
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 2
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					toplogoComList = {
						petFertility = true,
						petExchange = true,
						petChat = true,
						npc = true,
						multiPlayer = true,
						combat = true,
						chat = true,
						callFriends = true,
						bubble = true,
						alert = true,
						battleRoom = true,
						actionState = true,
						vlog = true,
						teamSpeech = true,
						quest = true,
						photo = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "End",
						nodeId = 0
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 24,
			inputs = {
				switchToPlayerVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 4
					}
				}
			}
		},
		{
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 83
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 60
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 61
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 82
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 57
					}
				}
			}
		},
		[7] = {
			kind = 35,
			fields = {
				maxAwaitTime = -1,
				portCount = 5
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0,
				["4"] = 0,
				["3"] = 0,
				["2"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 8
					}
				}
			}
		},
		[8] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001140,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 10
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415993,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001141,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 74
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415991,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001142,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1369479002,
				npcId = 0,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415743,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001143,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.5,
				disableCamera = false,
				chatType = 10,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 13
					}
				}
			}
		},
		[13] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001144,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.75,
				disableCamera = false,
				chatType = 10,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415992,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001145,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 77
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415998,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001146,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 89
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415995,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001147,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 17
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[17] = {
			kind = 7,
			fields = {
				dialogueId = 9001150
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 90
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001151,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 99
					}
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001152,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 21
					}
				}
			}
		},
		[21] = {
			kind = 30,
			fields = {
				portCount = 2,
				executeOnce = false
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 22
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415992,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001155,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = 0,
				matchAudioDuration = true,
				duration = 6.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		[23] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001156,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 103
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001157,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		[25] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001158,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 108
					}
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001159,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 112
					}
				}
			}
		},
		[27] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001160,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 28
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 48
					}
				}
			}
		},
		[28] = {
			kind = 7,
			fields = {
				dialogueId = 9001161
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 116
					}
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001163,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 30
					}
				}
			}
		},
		[30] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001164,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 31
					}
				}
			}
		},
		[31] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001165,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 120
					}
				}
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001168,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 127
					}
				}
			}
		},
		[33] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001169,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 34
					}
				}
			}
		},
		[34] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001170,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		[35] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001171,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 128
					}
				}
			}
		},
		[36] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001172,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[37] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001173,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = 0,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 38
					}
				}
			}
		},
		[38] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001174,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 167
					}
				}
			}
		},
		[39] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = -1198963305,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001175,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1369479002,
				npcId = 0,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 169
					}
				}
			}
		},
		[40] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001176,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 4,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 159
					}
				}
			}
		},
		[41] = {
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 42
					}
				}
			}
		},
		[42] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 45
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 43
					}
				}
			}
		},
		[43] = {
			kind = 10,
			inputs = {
				endSkipVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		[44] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[45] = {
			kind = 4,
			fields = {
				delayTime = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 46
					}
				}
			}
		},
		[46] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "End",
						nodeId = 0
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 47
					}
				}
			}
		},
		[47] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[48] = {
			kind = 7,
			fields = {
				dialogueId = 9001162
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 115
					}
				}
			}
		},
		[49] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001166,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 50
					}
				}
			}
		},
		[50] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001167,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "1",
						nodeId = 120
					}
				}
			}
		},
		[51] = {
			kind = 7,
			fields = {
				dialogueId = 9001149
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 91
					}
				}
			}
		},
		[52] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001153,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 100
					}
				}
			}
		},
		[53] = {
			kind = 1,
			inputs = {
				dialogsetCameraIdVInput = 91415997,
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001154,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				skipTime = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1198963305,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "1",
						nodeId = 21
					}
				}
			}
		},
		[57] = {
			kind = 4,
			fields = {
				delayTime = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "4",
						nodeId = 7
					}
				}
			}
		},
		[60] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020016,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					554.683,
					105.833,
					24.874
				},
				rotationVInput = {
					0,
					171.7,
					0
				}
			},
			fields = {
				entityId = -1198963305,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "1",
						nodeId = 7
					}
				}
			}
		},
		[61] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020034,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					555.744,
					105.935,
					24.838
				},
				rotationVInput = {
					0,
					211.992,
					0
				}
			},
			fields = {
				entityId = -2146058170,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "2",
						nodeId = 7
					}
				}
			}
		},
		[64] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 68
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 9
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 65
					}
				}
			}
		},
		[65] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Disappoint_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 3,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Disappoint_Start",
					"Disappoint_Loop",
					"Disappoint_End"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		[66] = {
			kind = 5,
			inputs = {
				playableStateVInput = "TalkCasual",
				staticIdVInput = -1198963305
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 3.833,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 5,
			inputs = {
				staticIdVInput = -2146058170,
				playableStateVInput = "Behav_DoubtStart",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020034,
				processingTime = 0.667,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Behav_DoubtStart",
					"Behav_DoubtLoop",
					"Behav_DoubtEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					553.912,
					106.719,
					23.462
				},
				rotationVInput = {
					352.259,
					31.33,
					0.004
				}
			},
			fields = {
				cameraId = 91653012,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[69] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					554.945,
					107.131,
					23.525
				},
				rotationVInput = {
					336.617,
					20.5,
					0.004
				}
			},
			fields = {
				cameraId = 91653026,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 72
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 12
					}
				}
			}
		},
		[72] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					560.622,
					113.327,
					24.246
				},
				rotationVInput = {
					10.651,
					346.64,
					0.004
				}
			},
			fields = {
				cameraId = 91653076,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 73
					}
				}
			}
		},
		[73] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					565.601,
					113.614,
					24.928
				},
				rotationVInput = {
					11.167,
					319.826,
					0.004
				}
			},
			fields = {
				cameraId = 91653085,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 88
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 11
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		[76] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1369479002,
				playableStateVInput = "Story_Dialogue_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 0,
				templateId = 303,
				processingTime = 2.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[77] = {
			kind = 2,
			fields = {
				portCount = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 84
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 15
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 76
					}
				}
			}
		},
		[79] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Emotion_Confused_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 2,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Confused_Start",
					"Emotion_Confused_Loop",
					"Emotion_Confused_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
			kind = 3,
			inputs = {
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.989,
					106.641,
					20.226
				},
				rotationVInput = {
					2.057,
					329.107,
					0.004
				}
			},
			fields = {
				cameraId = 91653415,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 104
					}
				}
			}
		},
		[82] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					555.918,
					105.617,
					22.297
				},
				rotationVInput = {
					0,
					325.663,
					0
				}
			},
			fields = {
				entityId = -318857882,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "3",
						nodeId = 7
					}
				}
			}
		},
		[83] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					554.786,
					105.546,
					22.796
				},
				rotationVInput = {
					0,
					10.394,
					0
				}
			},
			fields = {
				entityId = -1369479002,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "0",
						nodeId = 7
					}
				}
			}
		},
		[84] = {
			kind = 3,
			inputs = {
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.844,
					107.091,
					18.976
				},
				rotationVInput = {
					7.385,
					335.123,
					0.004
				}
			},
			fields = {
				cameraId = 91653538,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 85
					}
				}
			}
		},
		[85] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 12,
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					557.13,
					107.114,
					19.584
				},
				rotationVInput = {
					8.416,
					332.545,
					0.004
				}
			},
			fields = {
				cameraId = 91653537,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[88] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.378,
					106.696,
					24.222
				},
				rotationVInput = {
					2.744,
					230.272,
					0.003
				}
			},
			fields = {
				cameraId = 91653526,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 133
					}
				}
			}
		},
		[89] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[90] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 19
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 93
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 95
					}
				}
			}
		},
		[91] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 93
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 52
					}
				}
			}
		},
		[92] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					555.643,
					106.961,
					23.659
				},
				rotationVInput = {
					358.275,
					318.621,
					0.004
				}
			},
			fields = {
				cameraId = 91653585,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[93] = {
			kind = 3,
			inputs = {
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					555.657,
					106.947,
					23.249
				},
				rotationVInput = {
					0.51,
					324.809,
					0.004
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		[94] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Smile01",
				staticIdVInput = -1198963305
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 5.4,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Emotion_Excited_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 1,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Excited_Start",
					"Emotion_Excited_Loop",
					"Emotion_Excited_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[99] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 79
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 20
					}
				}
			}
		},
		[100] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "Stop",
						nodeId = 95
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 53
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 66
					}
				}
			}
		},
		[101] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 81
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 23
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 102
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 107
					}
				}
			}
		},
		[102] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Righthand",
				staticIdVInput = -1369479002
			},
			fields = {
				entityType = 0,
				templateId = 303,
				processingTime = 2,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[103] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 24
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[104] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.856,
					107.136,
					19.578
				},
				rotationVInput = {
					9.964,
					338.045,
					0.004
				}
			},
			fields = {
				cameraId = 91653780,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[105] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 106
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 25
					}
				}
			}
		},
		[106] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1198963305,
				lookAtEntityStaticIdVInput = -1369479002
			},
			flowIn = {
				In = 0
			}
		},
		[107] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1369479002,
				lookAtEntityStaticIdVInput = -1198963305
			},
			flowIn = {
				In = 0
			}
		},
		[108] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 111
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 26
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 109
					}
				}
			}
		},
		[109] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Emotion_Firm_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Firm_Start",
					"Emotion_Firm_Loop",
					"Emotion_Firm_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[110] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1198963305,
				lookAtEntityStaticIdVInput = -2146058170
			},
			flowIn = {
				In = 0
			}
		},
		[111] = {
			kind = 4,
			fields = {
				delayTime = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 110
					}
				}
			}
		},
		[112] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 110
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 27
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 114
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 113
					}
				}
			}
		},
		[113] = {
			kind = 15,
			inputs = {
				staticIdVInput = -2146058170,
				lookAtEntityStaticIdVInput = -1198963305
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 5,
			inputs = {
				staticIdVInput = -2146058170,
				playableStateVInput = "Behav_Happy",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020034,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Behav_Happy",
					"Behav_Happy",
					"Behav_Happy"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 124
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 49
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 118
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[116] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 124
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 29
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 118
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[118] = {
			kind = 5,
			inputs = {
				staticIdVInput = -318857882,
				playableStateVInput = "Behav_Happy",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020022,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Behav_Happy",
					"Behav_Happy",
					"Behav_Happy"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 30,
			fields = {
				portCount = 2,
				executeOnce = false
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 121
					}
				}
			}
		},
		[121] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 139
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 32
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 123
					}
				}
			}
		},
		[123] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				staticIdVInput = -2146058170
			},
			fields = {
				entityType = 2,
				templateId = 5020034,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				fovVInput = 34,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					557.458,
					106.44,
					24.671
				},
				rotationVInput = {
					1.197,
					221.849,
					0.004
				}
			},
			fields = {
				cameraId = 91654957,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 125
					}
				}
			}
		},
		[125] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 12,
				fovVInput = 34,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					557.295,
					106.311,
					24.233
				},
				rotationVInput = {
					358.447,
					223.74,
					0.004
				}
			},
			fields = {
				cameraId = 91654832,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 2,
			fields = {
				portCount = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 138
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 33
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 136
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 137
					}
				}
			}
		},
		[128] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 130
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 36
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[130] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.489,
					106.678,
					20.314
				},
				rotationVInput = {
					4.979,
					334.951,
					0.004
				}
			},
			fields = {
				cameraId = 91654848,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 148
					}
				}
			}
		},
		[133] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.326,
					106.831,
					24.267
				},
				rotationVInput = {
					6.182,
					231.991,
					0.003
				}
			},
			fields = {
				cameraId = 91654890,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[134] = {
			kind = 28,
			inputs = {
				staticIdVInput = -1198963305
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 135
					}
				}
			}
		},
		[135] = {
			kind = 28,
			inputs = {
				staticIdVInput = -2146058170
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1198963305,
				lookAtEntityStaticIdVInput = -1369479002
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 141
					}
				}
			}
		},
		[137] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					557.446,
					106.916,
					21.577
				},
				rotationVInput = {
					3.947,
					322.575,
					0.004
				}
			},
			fields = {
				cameraId = 91654987,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					555.884,
					106.082,
					23.882
				},
				rotationVInput = {
					352.259,
					351.451,
					0.004
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1369479002,
				lookAtEntityStaticIdVInput = -318857882
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 134
					}
				}
			}
		},
		[141] = {
			kind = 28,
			inputs = {
				staticIdVInput = -1369479002
			},
			flowIn = {
				In = 0
			}
		},
		[143] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 150
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 145
					}
				}
			}
		},
		[144] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "PointTo_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"PointTo_Start",
					"PointTo_Loop",
					"PointTo_End"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 158
					}
				}
			}
		},
		[145] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1198963305,
				targetEulerAngleVInput = {
					0,
					161.929,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 154
					}
				}
			}
		},
		[146] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 37
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[147] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1198963305,
				playableStateVInput = "Talk_Crossingarms_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Talk_Crossingarms_Start",
					"Talk_Crossingarms_Loop",
					"Talk_Crossingarms_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[148] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.84,
					107.096,
					19.928
				},
				rotationVInput = {
					9.62,
					335.811,
					0.004
				}
			},
			fields = {
				cameraId = 91655017,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[150] = {
			kind = 28,
			inputs = {
				staticIdVInput = -1198963305
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
			kind = 5,
			inputs = {
				staticIdVInput = -318857882,
				playableStateVInput = "Behav_DoubtStart",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020022,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Behav_DoubtStart",
					"Behav_DoubtLoop",
					"Behav_DoubtEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[154] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 40
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 144
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 156
					}
				}
			}
		},
		[156] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					555.923,
					107.287,
					22.185
				},
				rotationVInput = {
					4.922,
					335.896,
					0.004
				}
			},
			fields = {
				cameraId = 91655065,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 163
					}
				}
			}
		},
		[157] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1369479002,
				targetEulerAngleVInput = {
					0,
					195.602,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[158] = {
			kind = 26,
			inputs = {
				staticIdVInput = -318857882,
				targetEulerAngleVInput = {
					0,
					192.225,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 157
					}
				}
			}
		},
		[159] = {
			kind = 30,
			fields = {
				portCount = 2,
				executeOnce = false
			},
			flowIn = {
				["0"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		[162] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					556.171,
					107.058,
					24.261
				},
				rotationVInput = {
					7.072,
					222.313,
					0
				}
			},
			fields = {
				cameraId = 91693836,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[163] = {
			kind = 4,
			fields = {
				delayTime = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 164
					}
				}
			}
		},
		[164] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					559.068,
					105.143,
					-4.642
				},
				rotationVInput = {
					7.672,
					92.389,
					0.004
				}
			},
			fields = {
				cameraId = 91693837,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[167] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 39
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 162
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 168
					}
				}
			}
		},
		[168] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1369479002,
				playableStateVInput = "Talk_Crossingarms_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 0,
				processingTime = 1.6,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Talk_Crossingarms_Start",
					"Talk_Crossingarms_Loop",
					"Talk_Crossingarms_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[169] = {
			kind = 25,
			fields = {
				condition = {
					"QUEST_STATE",
					9001017,
					nil,
					"<",
					4
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 41
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		}
	}
}
