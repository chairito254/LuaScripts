-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91324973.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91324973,
	nodes = {
		[0] = {
			kind = 6,
			fields = {
				retFlag = 0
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
			kind = 22,
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				modeInfo = {
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					toplogoComList = {
						alert = true,
						battleRoom = true,
						actionState = true,
						vlog = true,
						teamSpeech = true,
						quest = true,
						photo = true,
						petFertility = true,
						petExchange = true,
						petChat = true,
						npc = true,
						multiPlayer = true,
						combat = true,
						chat = true,
						callFriends = true,
						bubble = true
					}
				}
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
						nodeId = 5
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 6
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
			}
		},
		{
			kind = 45,
			inputs = {
				timelineResIdVInput = "$P_TL_Water3_P1_ThroughTheWavesArrive.prefab"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 9
					}
				},
				PreFinish = {
					{
						portId = "In",
						nodeId = 8
					}
				},
				StartPlay = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 22,
			flowIn = {
				In = 0
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 7
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 15
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 65
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 75
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 72
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 73
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 182
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		[15] = {
			kind = 4,
			fields = {
				delayTime = 0.8
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 16
					}
				}
			}
		},
		[16] = {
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
						nodeId = 17
					}
				}
			}
		},
		[17] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					toplogoComList = {
						alert = true,
						battleRoom = true,
						actionState = true,
						vlog = true,
						teamSpeech = true,
						quest = true,
						photo = true,
						petFertility = true,
						petExchange = true,
						petChat = true,
						npc = true,
						multiPlayer = true,
						combat = true,
						chat = true,
						callFriends = true,
						bubble = true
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
						nodeId = 181
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 57
					}
				}
			}
		},
		[18] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001060,
				dialogsetCameraIdVInput = 91445999,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 2.38,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 80
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001061,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.88,
				disableCamera = false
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
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001062,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.38,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 86
					}
				}
			}
		},
		[21] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001063,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.25,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 54
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 22
					}
				}
			}
		},
		[22] = {
			kind = 7,
			fields = {
				dialogueId = 9001065
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		[23] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001066,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false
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
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001067,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[25] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001068,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 96
					}
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001069,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 7.12,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[27] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001070,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 6.5,
				disableCamera = false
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
				}
			}
		},
		[28] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 7.12,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 29
					}
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001072,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.62,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[30] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001073,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.25,
				disableCamera = false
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
				dialogueIdVInput = 9001074,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.5,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 32
					}
				}
			}
		},
		[32] = {
			kind = 7,
			fields = {
				dialogueId = 9001075
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 104
					}
				}
			}
		},
		[33] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001076,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false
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
				dialogueIdVInput = 9001077,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false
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
		[35] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001078,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[36] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001079,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.62,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 141
					}
				}
			}
		},
		[37] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001080,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false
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
				dialogueIdVInput = 9001081,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.75,
				disableCamera = false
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
				}
			}
		},
		[39] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001082,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.75,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 107
					}
				}
			}
		},
		[40] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001083,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		[41] = {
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
						nodeId = 42
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 145
					}
				}
			}
		},
		[42] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001084,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.5,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[43] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001085,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.75,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 152
					}
				}
			}
		},
		[44] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9001086,
				enableFadeOutVInput = true,
				enableFadeInVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false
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
		[45] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001087,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.88,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 148
					}
				}
			}
		},
		[46] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9001088,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.38,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 47
					}
				}
			}
		},
		[47] = {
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
						nodeId = 48
					}
				}
			}
		},
		[48] = {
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
						nodeId = 51
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[49] = {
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
						nodeId = 50
					}
				}
			}
		},
		[50] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[51] = {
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
						nodeId = 52
					}
				}
			}
		},
		[52] = {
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
						nodeId = 53
					}
				},
				["1"] = {
					{
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		[53] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[54] = {
			kind = 7,
			fields = {
				dialogueId = 9001064
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		[57] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						portId = "In",
						nodeId = 18
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 68
					}
				}
			}
		},
		[63] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Cough_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667835
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				aniStateList = {
					"Cough_Start",
					"Cough_Loop",
					"Cough_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91667835,
				playableStateVInput = "Story_Relax_End"
			},
			fields = {
				processingTime = 3.233,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					114.051,
					0
				},
				targetPositionVInput = {
					423.952,
					100.327,
					42.202
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 26,
			inputs = {
				durationVInput = 0.5,
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					271.267,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 77
					}
				}
			}
		},
		[69] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					426.214,
					101.962,
					38.681
				},
				rotationVInput = {
					10.985,
					318.16,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91670091,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					426.576,
					101.814,
					39.001
				},
				rotationVInput = {
					9.094,
					313.519,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91670092,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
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
		[72] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91667837,
				targetEulerAngleVInput = {
					0,
					62.922,
					0
				},
				targetPositionVInput = {
					422.702,
					100.22,
					41.466
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91667839,
				targetEulerAngleVInput = {
					0,
					104.538,
					0
				},
				targetPositionVInput = {
					422.349,
					100.014,
					43.532
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[75] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91667835,
				targetEulerAngleVInput = {
					0,
					98.889,
					0
				},
				targetPositionVInput = {
					422.447,
					100.144,
					42.217
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[77] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 78
					}
				}
			}
		},
		[78] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667837
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 79
					}
				}
			}
		},
		[79] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			}
		},
		[80] = {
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
						nodeId = 81
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 19
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 63
					}
				}
			}
		},
		[81] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					420.02,
					101.086,
					39.88
				},
				rotationVInput = {
					1.531,
					53.558,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672050,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[82] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					420.084,
					101.306,
					39.797
				},
				rotationVInput = {
					5.828,
					48.401,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672168,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[83] = {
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
						nodeId = 20
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 85
					}
				}
			}
		},
		[84] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667837,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 88
					}
				}
			}
		},
		[85] = {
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
						nodeId = 84
					}
				}
			}
		},
		[86] = {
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
						nodeId = 110
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 21
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 91
					}
				}
			}
		},
		[87] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					426.643,
					101.306,
					37.45
				},
				rotationVInput = {
					1.703,
					323.145,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672241,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[88] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 91667837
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
		[89] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					425.405,
					101.558,
					38.857
				},
				rotationVInput = {
					7.031,
					322.801,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672298,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 136
					}
				}
			}
		},
		[90] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667837,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 111
					}
				}
			}
		},
		[91] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Envbehav_Upset_Start",
				loopDurationVInput = 99,
				playStartLoopEndVInput = true,
				staticIdVInput = 91667837
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020034,
				aniStateList = {
					"Envbehav_Upset_Start",
					"Envbehav_Upset_Loop",
					"Envbehav_Upset_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[92] = {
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
						nodeId = 87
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
						nodeId = 99
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 115
					}
				},
				["4"] = {
					{
						portId = "Stop",
						nodeId = 91
					}
				}
			}
		},
		[93] = {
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
						portId = "Stop",
						nodeId = 120
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 28
					}
				}
			}
		},
		[94] = {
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
						nodeId = 112
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 30
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 131
					}
				}
			}
		},
		[95] = {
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
						nodeId = 124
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
						nodeId = 133
					}
				}
			}
		},
		[96] = {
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
						nodeId = 109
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
						nodeId = 122
					}
				}
			}
		},
		[97] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						portId = "In",
						nodeId = 25
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 121
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 130
					}
				}
			}
		},
		[98] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667835
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				aniStateList = {
					"Talk_Shrug_Start",
					"Talk_Shrug_Loop",
					"Talk_Shrug_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 98
					}
				}
			}
		},
		[104] = {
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
						nodeId = 89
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
						nodeId = 138
					}
				}
			}
		},
		[105] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						portId = "In",
						nodeId = 35
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 139
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 165
					}
				}
			}
		},
		[106] = {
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
						nodeId = 113
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 39
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 145
					}
				}
			}
		},
		[107] = {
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
						nodeId = 176
					}
				}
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
						nodeId = 150
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[109] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					421.59,
					101.422,
					41.235
				},
				rotationVInput = {
					4.453,
					58.027,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672947,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 119
					}
				}
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					424.077,
					100.971,
					41.588
				},
				rotationVInput = {
					18.204,
					262.469,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672970,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[111] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667837,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			}
		},
		[112] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					423.679,
					101.184,
					41.017
				},
				rotationVInput = {
					353.452,
					312.832,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91672997,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 132
					}
				}
			}
		},
		[113] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					425.973,
					102.347,
					38.773
				},
				rotationVInput = {
					14.938,
					318.504,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673002,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					425.972,
					101.168,
					37.114
				},
				rotationVInput = {
					0.5,
					331.052,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673012,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 2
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
		[116] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 91667837
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 118
					}
				}
			}
		},
		[118] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			}
		},
		[119] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					421.316,
					101.493,
					41.257
				},
				rotationVInput = {
					5.828,
					60.433,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673137,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Dialogue_Start",
				loopDurationVInput = 99999,
				playStartLoopEndVInput = true,
				staticIdVInput = 2
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 303,
				aniStateList = {
					"Story_Dialogue_Start",
					"Story_Dialogue_Loop",
					""
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 126
					}
				}
			}
		},
		[121] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667839
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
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
		[122] = {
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
						nodeId = 123
					}
				}
			}
		},
		[123] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 120
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 149
					}
				}
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					439.952,
					108.641,
					31.693
				},
				rotationVInput = {
					14.938,
					301.659,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673213,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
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
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					443.868,
					108.517,
					39.452
				},
				rotationVInput = {
					9.782,
					288.08,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673154,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Dialogue_End",
				loopDurationVInput = 99999,
				staticIdVInput = 2
			},
			fields = {
				processingTime = 2.167,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 303
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667839,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 128
					}
				}
			}
		},
		[128] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667839,
				staticIdVInput = 91667837
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 129
					}
				}
			}
		},
		[129] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667839,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			}
		},
		[130] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 127
					}
				}
			}
		},
		[131] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91667835,
				playableStateVInput = "Talk"
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016
			},
			flowIn = {
				In = 0
			}
		},
		[132] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					423.544,
					101.244,
					41.013
				},
				rotationVInput = {
					354.14,
					316.098,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673225,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 2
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
		[134] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 91667837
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
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91667835,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					425.182,
					101.528,
					38.696
				},
				rotationVInput = {
					6.688,
					327.27,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673366,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667835
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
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
		[139] = {
			kind = 5,
			inputs = {
				staticIdVInput = -263503253,
				playableStateVInput = "EnvBehave_Happy"
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5190054
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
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
						nodeId = 36
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 173
					}
				}
			}
		},
		[141] = {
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
						nodeId = 142
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 37
					}
				}
			}
		},
		[142] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					423.833,
					100.795,
					41.929
				},
				rotationVInput = {
					3.078,
					314.894,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673398,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[143] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					425.585,
					102.404,
					38.219
				},
				rotationVInput = {
					14.938,
					326.411,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673418,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
			kind = 5,
			inputs = {
				staticIdVInput = -263503253,
				playableStateVInput = "EnvBehave_Happy"
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5190054
			},
			flowIn = {
				In = 0
			}
		},
		[145] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667835
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				aniStateList = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[146] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91667835,
				playableStateVInput = "Talk_Shrug"
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[147] = {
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
						nodeId = 43
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 179
					}
				}
			}
		},
		[148] = {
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
						nodeId = 157
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 153
					}
				}
			}
		},
		[149] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			}
		},
		[150] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					422.331,
					101.407,
					41.616
				},
				rotationVInput = {
					3.25,
					293.924,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673558,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 156
					}
				}
			}
		},
		[151] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91667835,
				targetEulerAngleVInput = {
					0,
					277.482,
					0
				},
				targetPositionVInput = {
					421.431,
					100.079,
					42.417
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[152] = {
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
						nodeId = 44
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 155
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 164
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 183
					}
				},
				["4"] = {
					{
						portId = "Stop",
						nodeId = 146
					}
				}
			}
		},
		[153] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91667835,
				targetEulerAngleVInput = {
					0,
					-247.2,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 161
					}
				}
			}
		},
		[154] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					419.634,
					102.147,
					40.953
				},
				rotationVInput = {
					18.72,
					53.214,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673584,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 158
					}
				}
			}
		},
		[155] = {
			kind = 4,
			fields = {
				delayTime = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[156] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					422.623,
					101.433,
					41.566
				},
				rotationVInput = {
					6.516,
					302.518,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673610,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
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
						nodeId = 154
					}
				}
			}
		},
		[158] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					419.082,
					102.276,
					39.342
				},
				rotationVInput = {
					14.766,
					49.776,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673627,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[159] = {
			kind = 4,
			fields = {
				delayTime = 1.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 45
					}
				}
			}
		},
		[160] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Excited_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 91667835
			},
			fields = {
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				aniStateList = {
					"Emotion_Excited_Start",
					"Emotion_Excited_Loop",
					"Emotion_Excited_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[161] = {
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
						nodeId = 46
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 160
					}
				}
			}
		},
		[164] = {
			kind = 20,
			inputs = {
				staticIdVInput = -263503253,
				isResetValueInput = true
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -263503253,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 168
					}
				}
			}
		},
		[168] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -263503253,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 169
					}
				}
			}
		},
		[169] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -263503253,
				staticIdVInput = 91667837
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 170
					}
				}
			}
		},
		[170] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -263503253,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			}
		},
		[171] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 172
					}
				}
			}
		},
		[172] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667837
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 174
					}
				}
			}
		},
		[173] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = 91667839
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 171
					}
				}
			}
		},
		[174] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[176] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -263503253,
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			}
		},
		[179] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91667835
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[180] = {
			kind = 3,
			inputs = {
				fovVInput = 42,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					422.331,
					101.407,
					41.616
				},
				rotationVInput = {
					3.25,
					293.924,
					0
				}
			},
			fields = {
				focalDistance = 200,
				fStop = 4,
				cameraId = 91673722,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[181] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[182] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 501031,
				positionVInput = {
					422.74,
					99.2,
					47.19
				},
				rotationVInput = {
					0,
					188.411,
					0
				}
			},
			fields = {
				entityId = -263503253,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			}
		},
		[183] = {
			kind = 4,
			fields = {
				delayTime = 0.6
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 180
					}
				}
			}
		}
	}
}
