-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91408284.lua

return {
	schema = 1,
	startNodeId = 28,
	dialogueId = 91408284,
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
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605080,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Emotion_Think_Start",
				activePanelAnim = false,
				duration = 3.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -898034971,
				animCfg = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End",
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
						nodeId = 47
					}
				}
			}
		},
		[4] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605081,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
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
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605082,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Emotion_ShakeHead",
				activePanelAnim = false,
				duration = 6.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -898034971,
				animCfg = {
					[1] = "Emotion_ShakeHead",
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
						nodeId = 51
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				defaultSkipBranchVInput = 5020016,
				dialogueIdVInput = 6605083,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				activePanelAnim = false,
				duration = 10.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -898034971
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 58
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605084,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020016,
				activePanelAnim = false,
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -898034971
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 61
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605085,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Emotion_Smile01",
				activePanelAnim = false,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
				animCfg = {
					[1] = "Emotion_Smile01",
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
						nodeId = 62
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605086,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Talk_Introduce",
				activePanelAnim = false,
				duration = 9.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
				animCfg = {
					[1] = "Talk_Introduce",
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
						nodeId = 68
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				defaultSkipBranchVInput = 5020027,
				dialogueIdVInput = 6605087,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 7.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605088,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 2,
				npcStaticId = -1809283010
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
				["1"] = {
					{
						portId = "In",
						nodeId = 22
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605091,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Talk",
				activePanelAnim = false,
				duration = 3.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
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
						nodeId = 84
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605092,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Think",
				activePanelAnim = false,
				duration = 10.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
				animCfg = {
					[1] = "Think",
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
						nodeId = 88
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605093,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Talk",
				activePanelAnim = false,
				duration = 10,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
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
						nodeId = 91
					}
				}
			}
		},
		[17] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605094,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 3.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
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
		[18] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605095,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 9,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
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
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605096,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 0,
				activePanelAnim = false,
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 102
					}
				}
			}
		},
		[20] = {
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
		[21] = {
			kind = 7,
			fields = {
				dialogueId = 6605089
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[22] = {
			kind = 7,
			fields = {
				dialogueId = 6605090
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[23] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605127,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				anim = "Emotion_Think_Start",
				activePanelAnim = false,
				duration = 10.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5020027,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1809283010,
				animCfg = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End",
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
						nodeId = 105
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605129,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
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
				}
			}
		},
		[25] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605128,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcId = 5020027,
				activePanelAnim = false,
				duration = 7.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1809283010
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
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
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
						nodeId = 26
					}
				}
			}
		},
		[28] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 29
					}
				}
			}
		},
		[29] = {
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
						nodeId = 30
					}
				}
			}
		},
		[30] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					blockCameraZoom = true,
					hideTopLogo = true,
					toplogoComList = {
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
						bubble = true,
						alert = true,
						battleRoom = true,
						actionState = true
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
						nodeId = 27
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 32
					}
				}
			}
		},
		[31] = {
			kind = 2,
			fields = {
				portCount = 8
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 33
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
						nodeId = 37
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 38
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 39
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 40
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 45
					}
				},
				["7"] = {
					{
						portId = "Play",
						nodeId = 163
					}
				}
			}
		},
		[32] = {
			kind = 22,
			inputs = {
				blendVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 31
					}
				}
			}
		},
		[33] = {
			kind = 35,
			fields = {
				maxAwaitTime = -1,
				portCount = 2
			},
			flowIn = {
				["0"] = 0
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
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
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
				portCount = 2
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
				}
			}
		},
		[36] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020027,
				positionVInput = {
					1065.67,
					113.68,
					-697.16
				},
				rotationVInput = {
					0,
					358.5,
					0
				}
			},
			fields = {
				entityId = -1809283010,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[37] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					1065.03,
					113.68,
					-693.51
				},
				rotationVInput = {
					0,
					170.852,
					0
				}
			},
			fields = {
				entityId = -898034971,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[38] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					1067.56,
					113.68,
					-693.84
				},
				rotationVInput = {
					0,
					217.231,
					0
				}
			},
			fields = {
				entityId = -1085991425,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[39] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120101,
				positionVInput = {
					1063.95,
					113.7,
					-693.79
				},
				rotationVInput = {
					0,
					144.949,
					0
				}
			},
			fields = {
				entityId = -1190652578,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[40] = {
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					186.867,
					0
				},
				targetPositionVInput = {
					1066.003,
					113.79,
					-693.611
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
		[41] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[45] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.392,
					115.096,
					-698.292
				},
				rotationVInput = {
					1.891,
					331.227,
					0
				}
			},
			fields = {
				cameraId = 91651029,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 150,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.45
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 135
					}
				}
			}
		},
		[47] = {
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
						nodeId = 48
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[48] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.301,
					115.634,
					-696.319
				},
				rotationVInput = {
					1.203,
					211.01,
					0
				}
			},
			fields = {
				cameraId = 91651052,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 40,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 431,
				fStop = 9.59
			},
			flowIn = {
				In = 0
			}
		},
		[49] = {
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
						nodeId = 5
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 153
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[51] = {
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
						nodeId = 6
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 54
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 53
					}
				}
			}
		},
		[52] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -898034971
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
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 56
					}
				}
			}
		},
		[53] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.575,
					114.906,
					-693.883
				},
				rotationVInput = {
					1.187,
					294.737,
					0
				}
			},
			fields = {
				cameraId = 91651141,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 47,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 60,
				fStop = 15.49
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
		[54] = {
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
		[55] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -898034971
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[56] = {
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
						nodeId = 55
					}
				}
			}
		},
		[58] = {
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
						nodeId = 7
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 160
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 118
					}
				}
			}
		},
		[60] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.346,
					115.069,
					-694.552
				},
				rotationVInput = {
					7.907,
					345.665,
					0
				}
			},
			fields = {
				cameraId = 91651175,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 145,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 120,
				fStop = 14.38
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
		[61] = {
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
						nodeId = 8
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
						nodeId = 72
					}
				}
			}
		},
		[62] = {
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
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 67
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 129
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 133
					}
				}
			}
		},
		[64] = {
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					218.248,
					0
				},
				targetPositionVInput = {
					1066.375,
					113.79,
					-693.192
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 65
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
		[65] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[67] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.12,
					115.589,
					-695.904
				},
				rotationVInput = {
					6.188,
					192.17,
					0
				}
			},
			fields = {
				cameraId = 91651242,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 113,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 8.51
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 137
					}
				}
			}
		},
		[68] = {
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
						nodeId = 147
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[69] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.468,
					115.203,
					-689.13
				},
				rotationVInput = {
					6.032,
					178.687,
					0
				}
			},
			fields = {
				cameraId = 91651313,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 86,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 6.75
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 999,
				staticIdVInput = 2,
				playableStateVInput = "Emotion_Think02_Start"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 301,
				processingTime = 2.033,
				aniStateList = {
					"Emotion_Think02_Start",
					"Emotion_Think02_Loop",
					"Emotion_Think02_End"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 150
					}
				}
			}
		},
		[72] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -1809283010
						},
						watchers = {
							{
								staticId = -1190652578
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 139
					}
				}
			}
		},
		[75] = {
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
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 161
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 130
					}
				}
			}
		},
		[79] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.156,
					114.883,
					-694.105
				},
				rotationVInput = {
					0.859,
					17.293,
					0
				}
			},
			fields = {
				cameraId = 91651366,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 49,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 62,
				fStop = 11.35
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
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
						nodeId = 83
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 142
					}
				}
			}
		},
		[83] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1059.789,
					118.408,
					-687.804
				},
				rotationVInput = {
					21.126,
					148.118,
					0
				}
			},
			fields = {
				cameraId = 91651400,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 271,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 524,
				fStop = 5.92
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
		[84] = {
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
						nodeId = 15
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 86
					}
				}
			}
		},
		[85] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				blendTimeVInput = 19.5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1055.286,
					123.461,
					-687.301
				},
				rotationVInput = {
					28.517,
					135.398,
					0
				}
			},
			fields = {
				cameraId = 91651422,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 271,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 524,
				fStop = 5.92
			},
			flowIn = {
				In = 0
			}
		},
		[86] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.876,
					115.345,
					-693.783
				},
				rotationVInput = {
					3.626,
					166.311,
					0
				}
			},
			fields = {
				cameraId = 91651427,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 271,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 365,
				fStop = 5.92
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 87
					}
				}
			}
		},
		[87] = {
			kind = 3,
			inputs = {
				fovVInput = 38,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.876,
					115.345,
					-693.783
				},
				rotationVInput = {
					3.626,
					166.311,
					0
				}
			},
			fields = {
				cameraId = 91651429,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 271,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 365,
				fStop = 5.92
			},
			flowIn = {
				In = 0
			}
		},
		[88] = {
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
						nodeId = 89
					}
				}
			}
		},
		[89] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1093.316,
					136.076,
					-709.3
				},
				rotationVInput = {
					2.079,
					270.99,
					0
				}
			},
			fields = {
				cameraId = 91651522,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 51,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.94
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 90
					}
				}
			}
		},
		[90] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1093.316,
					134.9,
					-709.3
				},
				rotationVInput = {
					2.079,
					270.99,
					0
				}
			},
			fields = {
				cameraId = 91651523,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 31,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 6.92
			},
			flowIn = {
				In = 0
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
						nodeId = 17
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 92
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		[92] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.206,
					114.976,
					-692.712
				},
				rotationVInput = {
					358.297,
					178.859,
					0
				}
			},
			fields = {
				cameraId = 91651540,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 198,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 14.36
			},
			flowIn = {
				In = 0
			}
		},
		[93] = {
			kind = 5,
			inputs = {
				staticIdVInput = -898034971,
				animationLayerVInput = 4,
				playableStateVInput = "TalkUpper_Crossingarms"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 5.167
			},
			flowIn = {
				In = 0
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
						nodeId = 18
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 141
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 116
					}
				}
			}
		},
		[99] = {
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
						nodeId = 127
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 100
					}
				}
			}
		},
		[100] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 999,
				staticIdVInput = 2,
				playableStateVInput = "Story_Talk_Normal_Start"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 301,
				processingTime = 2.5,
				aniStateList = {
					"Story_Talk_Normal_Start",
					"Story_Talk_Normal_Loop",
					"Story_Talk_Normal_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[102] = {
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
						nodeId = 23
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 103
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
		[103] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.269,
					115.482,
					-692.968
				},
				rotationVInput = {
					7.751,
					200.173,
					0
				}
			},
			fields = {
				cameraId = 91651737,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 72,
				recombineQuality = 0,
				openDof = true,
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
		[104] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.269,
					115.482,
					-692.968
				},
				rotationVInput = {
					7.751,
					200.173,
					0
				}
			},
			fields = {
				cameraId = 91651741,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 53,
				recombineQuality = 0,
				openDof = true,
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
				portCount = 4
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
						nodeId = 106
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 113
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[106] = {
			kind = 3,
			inputs = {
				fovVInput = 27,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.269,
					115.482,
					-692.968
				},
				rotationVInput = {
					7.751,
					200.173,
					0
				}
			},
			fields = {
				cameraId = 91651752,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 53,
				recombineQuality = 0,
				openDof = true,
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
						nodeId = 107
					}
				}
			}
		},
		[107] = {
			kind = 3,
			inputs = {
				fovVInput = 26,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.269,
					115.482,
					-692.968
				},
				rotationVInput = {
					7.751,
					200.173,
					0
				}
			},
			fields = {
				cameraId = 91651754,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 43,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[108] = {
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
						nodeId = 109
					}
				}
			}
		},
		[109] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.914,
					114.459,
					-690.822
				},
				rotationVInput = {
					354,
					183.8,
					0
				}
			},
			fields = {
				cameraId = 91651758,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 66,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4.75
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 110
					}
				}
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				fovVInput = 32,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.914,
					114.459,
					-690.822
				},
				rotationVInput = {
					354,
					183.8,
					0
				}
			},
			fields = {
				cameraId = 91651764,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 64,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4.58
			},
			flowIn = {
				In = 0
			}
		},
		[113] = {
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					186.682,
					0
				},
				targetPositionVInput = {
					1066.367,
					113.79,
					-693.189
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 114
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
		[114] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[116] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Emotion_Think02_End"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				templateId = 301,
				processingTime = 1.533
			},
			flowIn = {
				In = 0
			}
		},
		[118] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.999,
					115.035,
					-694.002
				},
				rotationVInput = {
					356.39,
					0.688,
					0
				}
			},
			fields = {
				cameraId = 91675041,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 0.5,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1.9,
				fStop = 5.01
			},
			flowIn = {
				In = 0
			}
		},
		[119] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.231,
					114.276,
					-692.657
				},
				rotationVInput = {
					349.359,
					175.421,
					0
				}
			},
			fields = {
				cameraId = 91675044,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 49,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 359,
				fStop = 5.67
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.16,
					115.179,
					-694.492
				},
				rotationVInput = {
					9.11,
					39.294,
					0
				}
			},
			fields = {
				cameraId = 91675201,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 49,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 62,
				fStop = 11.35
			},
			flowIn = {
				In = 0
			}
		},
		[129] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -898034971
						},
						watchers = {
							{
								staticId = -1809283010
							}
						}
					},
					{
						lookAt = {
							staticId = -1809283010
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
		[130] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -1809283010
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
				fovVInput = 30,
				blendTimeVInput = 2,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.346,
					115.069,
					-694.552
				},
				rotationVInput = {
					7.907,
					345.665,
					0
				}
			},
			fields = {
				cameraId = 91683090,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 145,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 120,
				fStop = 14.38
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
		[133] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					199.581,
					0
				},
				targetPositionVInput = {
					1066.375,
					113.79,
					-693.192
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
		[135] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 8,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.392,
					115.28,
					-698.292
				},
				rotationVInput = {
					1.891,
					331.227,
					0
				}
			},
			fields = {
				cameraId = 91683192,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 150,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 11.45
			},
			flowIn = {
				In = 0
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.287,
					115.589,
					-695.95
				},
				rotationVInput = {
					6.704,
					198.53,
					0
				}
			},
			fields = {
				cameraId = 91683416,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 113,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 8.51
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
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
						nodeId = 140
					}
				}
			}
		},
		[140] = {
			kind = 86,
			inputs = {
				lookAtDurationVInput = 0.6
			},
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -898034971
						},
						watchers = {
							{
								staticId = -1190652578
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.206,
					114.976,
					-692.712
				},
				rotationVInput = {
					358.297,
					178.859,
					0
				}
			},
			fields = {
				cameraId = 91691073,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 198,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 14.36
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -1809283010
							}
						}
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
						nodeId = 143
					}
				}
			}
		},
		[143] = {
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
						nodeId = 144
					}
				}
			}
		},
		[144] = {
			kind = 86,
			inputs = {
				lookAtDurationVInput = 0.6
			},
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -898034971
						},
						watchers = {
							{
								staticId = -1809283010
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[145] = {
			kind = 86,
			inputs = {
				lookAtDurationVInput = 0.6
			},
			fields = {
				groups = {
					{
						lookAt = {
							staticId = 2
						},
						watchers = {
							{
								staticId = -1809283010
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[146] = {
			kind = 86,
			inputs = {
				lookAtDurationVInput = 0.6
			},
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -898034971
						},
						watchers = {
							{
								staticId = -1809283010
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.1,
					115.203,
					-689.13
				},
				rotationVInput = {
					6.032,
					178.687,
					0
				}
			},
			fields = {
				cameraId = 91691207,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 86,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 6.75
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
		[150] = {
			kind = 5,
			inputs = {
				staticIdVInput = -898034971,
				playableStateVInput = "Idle"
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 3
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1065.63,
					115.327,
					-694.074
				},
				rotationVInput = {
					20.782,
					312.27,
					0
				}
			},
			fields = {
				cameraId = 91716334,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 39,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 414,
				fStop = 5.68
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 157
					}
				}
			}
		},
		[157] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				blendTimeVInput = 23.7,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1064.697,
					115.205,
					-694.004
				},
				rotationVInput = {
					15.298,
					30.252,
					0
				}
			},
			fields = {
				cameraId = 91716364,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 44,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 51.61,
				fStop = 21.25
			},
			flowIn = {
				In = 0
			}
		},
		[158] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 4.6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1067.702,
					114.906,
					-693.653
				},
				rotationVInput = {
					1.187,
					287.346,
					0
				}
			},
			fields = {
				cameraId = 91716379,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 47,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 60,
				fStop = 15.49
			},
			flowIn = {
				In = 0
			}
		},
		[159] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1809283010,
				lookAtEntityStaticIdVInput = -898034971
			},
			flowIn = {
				In = 0
			}
		},
		[160] = {
			kind = 15,
			inputs = {
				staticIdVInput = -898034971,
				lookAtEntityStaticIdVInput = -1809283010
			},
			flowIn = {
				In = 0
			}
		},
		[161] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.12,
					115.589,
					-695.904
				},
				rotationVInput = {
					6.188,
					192.17,
					0
				}
			},
			fields = {
				cameraId = 91728260,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 113,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 8.51
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 162
					}
				}
			}
		},
		[162] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 6,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1066.287,
					115.589,
					-695.95
				},
				rotationVInput = {
					6.704,
					198.53,
					0
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 113,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 194,
				fStop = 8.51
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 79
					}
				}
			}
		},
		[163] = {
			kind = 31,
			inputs = {
				audioEventVInput = "BGM_Story_RosetowerWood_FelicityDance",
				isBGMVInput = true
			},
			fields = {
				fadeOutTime = 0,
				fadeInTime = 0,
				enableFadeOut = false,
				enableFadeIn = false
			},
			flowIn = {
				Play = 0
			}
		}
	}
}
