-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91445233.lua

return {
	startNodeId = 32,
	dialogueId = 91445233,
	schema = 1,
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
		[3] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6603050,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				npcId = 0,
				skipTime = 2,
				npcStaticId = -1,
				anim = "Emotion_Think02_Start",
				activePanelAnim = false,
				duration = 10.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animCfg = {
					"Emotion_Think02_Start",
					"Emotion_Think02_Loop",
					"Emotion_Think02_End",
					{
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 179
					}
				}
			}
		},
		[4] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603051,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9,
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
						nodeId = 5
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603052,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 11.25,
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
						nodeId = 60
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603053,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 2,
				portCount = 2,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 10.62,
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
						nodeId = 7
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 30
					}
				}
			}
		},
		[7] = {
			kind = 7,
			fields = {
				dialogueId = 6603054
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603056,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				npcId = 5020027,
				skipTime = 0,
				npcStaticId = -2103146972,
				anim = "Talk",
				activePanelAnim = false,
				duration = 8.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animCfg = {
					[1] = "Talk",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603057,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 12,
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
						nodeId = 80
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603058,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 10,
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
						nodeId = 82
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603059,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 11.88,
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
						nodeId = 98
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603060,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9.75,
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
		[13] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603061,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 10.5,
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
						nodeId = 117
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603062,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9,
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
						nodeId = 120
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603063,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				npcId = 5020027,
				skipTime = 0,
				npcStaticId = -2103146972,
				anim = "Eomtion_Missing",
				activePanelAnim = false,
				duration = 10.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animCfg = {
					[1] = "Eomtion_Missing",
					[2] = {
						[1] = true,
						[2] = 0
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 122
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603064,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1250534461,
				npcId = 5020016,
				activePanelAnim = false,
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
						nodeId = 124
					}
				}
			}
		},
		[17] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603065,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 2,
				portCount = 1,
				npcStaticId = -1250534461,
				npcId = 5020016,
				activePanelAnim = false,
				duration = 7.75,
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
		[18] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603066,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 6.88,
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
						nodeId = 165
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603067,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 2,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9.75,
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
						nodeId = 20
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
		[20] = {
			kind = 7,
			fields = {
				dialogueId = 6603068
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 136
					}
				}
			}
		},
		[21] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603070,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 2,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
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
						nodeId = 22
					}
				}
			}
		},
		[22] = {
			kind = 30,
			fields = {
				executeOnce = false,
				portCount = 2
			},
			flowIn = {
				["0"] = 0,
				["1"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 145
					}
				}
			}
		},
		[23] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603072,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 2,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = -1,
				activePanelAnim = false,
				duration = 9.5,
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
						nodeId = 147
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603073,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1250534461,
				npcId = -1,
				activePanelAnim = false,
				duration = 3,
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
						nodeId = 149
					}
				}
			}
		},
		[25] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603074,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = -1,
				activePanelAnim = false,
				duration = 7.88,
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
						nodeId = 151
					}
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603075,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = -1,
				activePanelAnim = false,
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
						nodeId = 180
					}
				}
			}
		},
		[27] = {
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
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		[28] = {
			kind = 7,
			fields = {
				dialogueId = 6603069
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 139
					}
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6603071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -2103146972,
				npcId = 5020027,
				activePanelAnim = false,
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
						portId = "1",
						nodeId = 22
					}
				}
			}
		},
		[30] = {
			kind = 7,
			fields = {
				dialogueId = 6603055
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[32] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 33
					}
				}
			}
		},
		[33] = {
			kind = 24,
			inputs = {
				switchToPlayerVInput = true,
				switchToLocomotionVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 34
					}
				}
			}
		},
		[34] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					disableSpaceFollow = true,
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					toplogoComList = {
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
						photo = true,
						petFertility = true,
						petExchange = true,
						petChat = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "In",
						nodeId = 238
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		[35] = {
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
						nodeId = 49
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
						nodeId = 40
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 93
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 154
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 155
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 213
					}
				}
			}
		},
		[38] = {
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
						nodeId = 44
					}
				}
			}
		},
		[39] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					1066.93,
					113.67,
					-695.29
				},
				rotationVInput = {
					0,
					189.148,
					0
				}
			},
			fields = {
				entityId = -1250534461,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[40] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020027,
				positionVInput = {
					1065,
					114.781,
					-701.31
				},
				rotationVInput = {
					0,
					0,
					0
				}
			},
			fields = {
				entityId = -2103146972,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[41] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[44] = {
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
						nodeId = 3
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 53
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 212
					}
				}
			}
		},
		[49] = {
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
						nodeId = 38
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.536,
					114.922,
					-692.756
				},
				rotationVInput = {
					0.671,
					182.045,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91637206,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 45.6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.536,
					114.922,
					-692.756
				},
				rotationVInput = {
					0.671,
					176.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91637934,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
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
						nodeId = 51
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 6
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 104
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 172
					}
				}
			}
		},
		[70] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.266,
					115.382,
					-695.32
				},
				rotationVInput = {
					358.76,
					182.029,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 22.28,
				cameraId = 91641376,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 201
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 183
					}
				}
			}
		},
		[71] = {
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
						nodeId = 70
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 8
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 78
					}
				},
				["3"] = {
					{
						portId = "closeUIFInput",
						nodeId = 172
					}
				}
			}
		},
		[76] = {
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
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 184
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 115
					}
				}
			}
		},
		[78] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					168.3,
					0
				},
				targetPositionVInput = {
					1063.244,
					113.69,
					-696.08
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
						nodeId = 10
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 186
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[82] = {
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
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 236
					}
				}
			}
		},
		[93] = {
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					168.464,
					0
				},
				targetPositionVInput = {
					1064.98,
					113.68,
					-694.932
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 41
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
		[97] = {
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1063.408,
					114.252,
					-694.791
				},
				rotationVInput = {
					346.762,
					166.207,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 198,
				fStop = 16.39,
				cameraId = 91642333,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 154
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 235
					}
				}
			}
		},
		[98] = {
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
						nodeId = 99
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
		[99] = {
			kind = 3,
			inputs = {
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1062.882,
					119.31,
					-688.849
				},
				rotationVInput = {
					59.68,
					67.999,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91642414,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 100
					}
				}
			}
		},
		[100] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 49.1,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1062.882,
					119.31,
					-688.849
				},
				rotationVInput = {
					59.68,
					67.999,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91642438,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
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
						nodeId = 13
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 242
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 130
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 244
					}
				}
			}
		},
		[104] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think02",
				staticIdVInput = 2
			},
			fields = {
				isLooping = true,
				templateId = 301,
				processingTime = 4,
				playAniType = 1,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think02_End",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				templateId = 301,
				processingTime = 1.533,
				playAniType = 1,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[117] = {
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
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 134
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 132
					}
				}
			}
		},
		[120] = {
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
						nodeId = 15
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 223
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
						nodeId = 156
					}
				}
			}
		},
		[121] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.869,
					116.356,
					-700.298
				},
				rotationVInput = {
					348.39,
					159.707,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 62,
				fStop = 16.84,
				cameraId = 91642919,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 73
			},
			flowIn = {
				In = 0
			}
		},
		[122] = {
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
						nodeId = 123
					}
				}
			}
		},
		[123] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.648,
					115.137,
					-696.207
				},
				rotationVInput = {
					6.7,
					13.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 90,
				fStop = 2.4,
				cameraId = 91642931,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 33
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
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
						nodeId = 17
					}
				}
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
						nodeId = 18
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 133
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 249
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 246
					}
				}
			}
		},
		[130] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					171.316,
					0
				},
				targetPositionVInput = {
					1064.871,
					113.679,
					-695.716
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
		[131] = {
			kind = 86,
			inputs = {
				lookAtDurationVInput = 0.8
			},
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -1250534461
						},
						watchers = {
							{
								staticId = 2
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[132] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.052,
					115.118,
					-696.539
				},
				rotationVInput = {
					5.141,
					54.267,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 420,
				fStop = 2,
				cameraId = 91642990,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 28
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1063.484,
					115.369,
					-701.5
				},
				rotationVInput = {
					4.333,
					97.9,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 20.21,
				cameraId = 91643002,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 266
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 208
					}
				}
			}
		},
		[134] = {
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
						nodeId = 131
					}
				}
			}
		},
		[136] = {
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
						nodeId = 21
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 137
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 231
					}
				}
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.77,
					115.2,
					-693.939
				},
				rotationVInput = {
					7.6,
					181.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 91643126,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 228
					}
				}
			}
		},
		[139] = {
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
						nodeId = 29
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 229
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 232
					}
				}
			}
		},
		[145] = {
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
						nodeId = 23
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 233
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 157
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 226
					}
				}
			}
		},
		[146] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.13,
					114.919,
					-697.256
				},
				rotationVInput = {
					5.329,
					41.597,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 90,
				fStop = 5.25,
				cameraId = 91643254,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 33
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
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
						nodeId = 24
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[148] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1007.189,
					130.477,
					-655.502
				},
				rotationVInput = {
					359.006,
					260.124,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1433,
				fStop = 7.87,
				cameraId = 91643259,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 60
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 251
					}
				}
			}
		},
		[149] = {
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
						nodeId = 25
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 148
					}
				}
			}
		},
		[151] = {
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
						nodeId = 26
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 220
					}
				}
			}
		},
		[154] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5150019,
				positionVInput = {
					1064,
					113.589,
					-695.615
				},
				rotationVInput = {
					0,
					170.757,
					0
				}
			},
			fields = {
				entityId = -2016723897,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[155] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120101,
				positionVInput = {
					1067.509,
					113.679,
					-695.342
				},
				rotationVInput = {
					0,
					184.927,
					0
				}
			},
			fields = {
				entityId = -597093746,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[156] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Sorrow_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -1250534461
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 3,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Story_Sorrow_Start",
					"Story_Sorrow_Loop",
					"Story_Sorrow_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -1250534461
						},
						watchers = {
							{
								staticId = -597093746
							},
							{
								staticId = -2103146972
							}
						}
					},
					{
						lookAt = {
							staticId = -2103146972
						},
						watchers = {
							{
								staticId = -1250534461
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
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
						nodeId = 19
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 166
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 167
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 207
					}
				}
			}
		},
		[166] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1051.331,
					145.948,
					-687.635
				},
				rotationVInput = {
					3.937,
					297.316,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 531,
				fStop = 3.93,
				cameraId = 91644829,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 88
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 245
					}
				}
			}
		},
		[167] = {
			kind = 14,
			inputs = {
				staticIdVInput = -2103146972,
				targetEulerAngleVInput = {
					0,
					2.29,
					0
				},
				targetPositionVInput = {
					1065.04,
					113.682,
					-697.15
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
		[171] = {
			kind = 27,
			fields = {
				uid = 70,
				param = {
					url = "$UI_Img_ItemView_WaveCeremony.png",
					fade = true
				}
			},
			flowIn = {
				In = 0
			}
		},
		[172] = {
			kind = 27,
			fields = {
				uid = 70,
				param = {
					url = "$UI_Img_ItemView_SingCeremony.png",
					fade = true
				}
			},
			flowIn = {
				In = 0,
				closeUIFInput = 1
			}
		},
		[179] = {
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
						nodeId = 4
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 171
					}
				}
			}
		},
		[180] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 181
					}
				}
			}
		},
		[181] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 2
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 182
					}
				}
			}
		},
		[182] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6603030,
					0,
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					true,
					false,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		[183] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 34,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.266,
					115.382,
					-695.32
				},
				rotationVInput = {
					356.4,
					182.029,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 22.28,
				cameraId = 91660810,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 201
			},
			flowIn = {
				In = 0
			}
		},
		[184] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.266,
					115.382,
					-695.32
				},
				rotationVInput = {
					356.2,
					182.029,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 22.28,
				cameraId = 91660819,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 201
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 185
					}
				}
			}
		},
		[185] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 32,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.266,
					115.382,
					-695.32
				},
				rotationVInput = {
					356,
					182.029,
					-0.001
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 22.28,
				cameraId = 91660821,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 201
			},
			flowIn = {
				In = 0
			}
		},
		[186] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -2103146972
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[207] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 2
			},
			fields = {
				entityType = 0,
				templateId = 301,
				processingTime = 1.4,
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
		[208] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1063.484,
					115.369,
					-701.5
				},
				rotationVInput = {
					4.333,
					97.9,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 20.21,
				cameraId = 91670464,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 266
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 209
					}
				}
			}
		},
		[209] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.417,
					115.285,
					-696.83
				},
				rotationVInput = {
					11.157,
					21.952,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 111,
				fStop = 15.29,
				cameraId = 91670467,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 34
			},
			flowIn = {
				In = 0
			}
		},
		[212] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -2103146972
						},
						watchers = {
							{
								staticId = 2
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[213] = {
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 250
					}
				}
			}
		},
		[216] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[220] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91347942,
				targetEulerAngleVInput = {
					0,
					2.29,
					0
				},
				targetPositionVInput = {
					1065.04,
					113.68,
					-697.15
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
		[223] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -2103146972
						},
						watchers = {
							{
								staticId = 2
							},
							{
								staticId = -1250534461
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[225] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Smile01",
				staticIdVInput = -2103146972
			},
			fields = {
				isLooping = false,
				templateId = 5020027,
				processingTime = 9.933,
				playAniType = 1,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[226] = {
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
						nodeId = 225
					}
				}
			}
		},
		[228] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.77,
					115.2,
					-693.939
				},
				rotationVInput = {
					7.6,
					181.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 91685262,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			}
		},
		[229] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.77,
					115.2,
					-693.939
				},
				rotationVInput = {
					7.6,
					181.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 230
					}
				}
			}
		},
		[230] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 38,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.77,
					115.2,
					-693.939
				},
				rotationVInput = {
					7.6,
					181.4,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 91685280,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			}
		},
		[231] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					171.316,
					0
				},
				targetPositionVInput = {
					1065.159,
					113.679,
					-695.716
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
		[232] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					171.316,
					0
				},
				targetPositionVInput = {
					1065.159,
					113.679,
					-695.716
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
		[233] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1061.921,
					115.356,
					-693.536
				},
				rotationVInput = {
					4.678,
					133.615,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 91685281,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 234
					}
				}
			}
		},
		[234] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6.5,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1061.921,
					115.356,
					-693.536
				},
				rotationVInput = {
					4.85,
					127.943,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.21,
				cameraId = 91685282,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 181
			},
			flowIn = {
				In = 0
			}
		},
		[235] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 29,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1063.408,
					114.252,
					-694.791
				},
				rotationVInput = {
					346.762,
					166.207,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 198,
				fStop = 16.39,
				cameraId = 91689527,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 154
			},
			flowIn = {
				In = 0
			}
		},
		[236] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 29,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1063.408,
					114.252,
					-694.791
				},
				rotationVInput = {
					346.762,
					166.207,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 198,
				fStop = 16.39,
				cameraId = 91689530,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 154
			},
			flowIn = {
				In = 0
			}
		},
		[237] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[238] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 239
					}
				}
			}
		},
		[239] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 2
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 240
					}
				}
			}
		},
		[240] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6603030,
					0,
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					true,
					false,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 241
					}
				}
			}
		},
		[241] = {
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
						portId = "End",
						nodeId = 237
					}
				}
			}
		},
		[242] = {
			kind = 3,
			inputs = {
				fovVInput = 47,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.109,
					116.434,
					-701.948
				},
				rotationVInput = {
					0.671,
					49.282,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 90,
				fStop = 28.32,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 243
					}
				}
			}
		},
		[243] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 47,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.109,
					116.434,
					-701.948
				},
				rotationVInput = {
					356.374,
					48.251,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 90,
				fStop = 29.07,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 268
			},
			flowIn = {
				In = 0
			}
		},
		[244] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Eomtion_Missing",
				staticIdVInput = -2103146972
			},
			fields = {
				isLooping = true,
				templateId = 5020027,
				processingTime = 20,
				playAniType = 1,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[245] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10.4,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1051.331,
					145.948,
					-687.635
				},
				rotationVInput = {
					0.328,
					297.66,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 531,
				fStop = 3.93,
				cameraId = 91716796,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 88
			},
			flowIn = {
				In = 0
			}
		},
		[246] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91347942,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[248] = {
			kind = 19,
			inputs = {
				staticIdVInput = -2103146972,
				targetEulerAngleVInput = {
					0,
					171.316,
					0
				},
				targetPositionVInput = {
					1065.41,
					113.682,
					-697.43
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							value = 0
						},
						{
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							value = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[249] = {
			kind = 26,
			inputs = {
				targetEulerAngleVInput = {
					0,
					-90,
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
						nodeId = 248
					}
				}
			}
		},
		[250] = {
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
						nodeId = 216
					}
				}
			}
		},
		[251] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15.2,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1007.22,
					132.328,
					-655.497
				},
				rotationVInput = {
					359.006,
					260.124,
					0
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1433,
				fStop = 7.87,
				cameraId = 91726860,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 60
			},
			flowIn = {
				In = 0
			}
		}
	}
}
