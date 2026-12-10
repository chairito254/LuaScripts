-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91354471.lua

return {
	dialogueId = 91354471,
	schema = 1,
	startNodeId = 1,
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
						nodeId = 116,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					disableSpaceFollow = true,
					toplogoComList = {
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
						photo = true,
						petFertility = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 125,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602000,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 113,
						portId = "In"
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602003,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 6.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 36,
						portId = "In"
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602004,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310645,
				npcId = 5020022,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602005,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 48,
						portId = "In"
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602006,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 2,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 7,
			fields = {
				dialogueId = 6602007
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602009,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 10.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602010,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 9.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 54,
						portId = "In"
					}
				}
			}
		},
		[13] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602011,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 11.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 95,
						portId = "In"
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602012,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602013,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91353944,
				npcId = 5020034,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602014,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 2,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 26,
						portId = "In"
					}
				}
			}
		},
		[17] = {
			kind = 7,
			fields = {
				dialogueId = 6602015
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 112,
						portId = "In"
					}
				}
			}
		},
		[18] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602017,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 10.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602018,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 10.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602019,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 2,
				npcId = 0,
				matchAudioDuration = true,
				duration = 9.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 69,
						portId = "In"
					}
				}
			}
		},
		[21] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602020,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310645,
				npcId = 5020022,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602021,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[23] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602022,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602023,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310645,
				npcId = 5020022,
				matchAudioDuration = true,
				duration = 2.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 119,
						portId = "In"
					}
				}
			}
		},
		[25] = {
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
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		[26] = {
			kind = 7,
			fields = {
				dialogueId = 6602016
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[27] = {
			kind = 7,
			fields = {
				dialogueId = 6602008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[31] = {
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
						nodeId = 5,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 85,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 111,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[33] = {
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[34] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Righthand",
				staticIdVInput = 91310643
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[35] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310643
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 39,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		[36] = {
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
						nodeId = 7,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 41,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 34,
						portId = "Stop"
					}
				}
			}
		},
		[37] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					902.935,
					116.843,
					-279.111
				}
			},
			fields = {
				entityId = -375986977,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[39] = {
			kind = 17,
			inputs = {
				staticIdVInput = -375986977
			},
			fields = {
				entityType = 2
			}
		},
		[41] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310645
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 42,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 43,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 17,
			inputs = {
				staticIdVInput = -375986977
			},
			fields = {
				entityType = 2
			}
		},
		[43] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_AlertStart",
				staticIdVInput = 91310645,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 0.733,
				playAniType = 1,
				aniStateList = {
					"Behav_AlertStart",
					"Behav_AlertLoop",
					"Behav_AlertEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[44] = {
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
						nodeId = 8,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 49,
						portId = "In"
					}
				}
			}
		},
		[45] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 5,
				cameraMovementAngleVInput = -2,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				positionVInput = {
					923.61,
					108.327,
					-267.868
				},
				rotationVInput = {
					1.758,
					218.489,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 115,
				fStop = 20,
				cameraId = 91645116
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Confused_Start",
				staticIdVInput = 91310643,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Emotion_Confused_Start",
					"Emotion_Confused_Loop",
					"Emotion_Confused_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[48] = {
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
						nodeId = 9,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 46,
						portId = "Stop"
					}
				}
			}
		},
		[49] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310643
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 50,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 46,
						portId = "In"
					}
				}
			}
		},
		[50] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91310645
			},
			fields = {
				entityType = 2
			}
		},
		[51] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug_Start",
				staticIdVInput = 91310643,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Talk_Shrug_Start",
					"Talk_Shrug_Loop",
					"Talk_Shrug_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[52] = {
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
						nodeId = 11,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		[54] = {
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
						nodeId = 13,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 93,
						portId = "In"
					}
				}
			}
		},
		[55] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Squat_Touch_Start",
				loopDurationVInput = 999,
				playStartLoopEndVInput = true,
				staticIdVInput = 91310643
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Squat_Touch_Start",
					"Squat_Touch_Loop",
					"Squat_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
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
						nodeId = 45,
						portId = "In"
					}
				}
			}
		},
		[57] = {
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
						nodeId = 15,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 104,
						portId = "In"
					}
				}
			}
		},
		[58] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_HappyStart",
				staticIdVInput = 91353944,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020034,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[59] = {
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
						nodeId = 16,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 99,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 107,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 105,
						portId = "In"
					}
				}
			}
		},
		[61] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					923.547,
					107.446,
					-267.388
				},
				rotationVInput = {
					327.209,
					219.52,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 187,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 550,
				fStop = 30,
				cameraId = 91645435
			},
			flowIn = {
				In = 0
			}
		},
		[62] = {
			kind = 5,
			inputs = {
				playableStateVInput = "PointTo_Start",
				loopDurationVInput = 999,
				playStartLoopEndVInput = true,
				staticIdVInput = 91310643
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
				aniStateList = {
					"PointTo_Start",
					"PointTo_Loop",
					"PointTo_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[63] = {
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
						nodeId = 19,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 62,
						portId = "Stop"
					}
				}
			}
		},
		[65] = {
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
						nodeId = 20,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[66] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 67,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[67] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91310643
			},
			fields = {
				entityType = 2
			}
		},
		[68] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Righthand",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 0,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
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
						nodeId = 21,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310645
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 74,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[73] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_HappyStart",
				staticIdVInput = 91310645,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 0.733,
				playAniType = 1,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
			kind = 17,
			inputs = {
				staticIdVInput = -375986977
			},
			fields = {
				entityType = 2
			}
		},
		[75] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310645
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 77,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		[76] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_HappyStart",
				staticIdVInput = 91310645,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020022,
				processingTime = 0.733,
				playAniType = 1,
				aniStateList = {
					"Behav_HappyStart",
					"Behav_HappyLoop",
					"Behav_HappyEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[77] = {
			kind = 17,
			inputs = {
				staticIdVInput = -375986977
			},
			fields = {
				entityType = 2
			}
		},
		[78] = {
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
						nodeId = 24,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[79] = {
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
						nodeId = 22,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 109,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 84,
						portId = "In"
					}
				}
			}
		},
		[81] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				loopDurationVInput = 999,
				playStartLoopEndVInput = true,
				staticIdVInput = 91310643
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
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
		[82] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					-0.05,
					0
				},
				positionVInput = {
					922.114,
					108.078,
					-268.685
				},
				rotationVInput = {
					6.227,
					358.481,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 172,
				fStop = 20,
				cameraId = 91645486
			},
			flowIn = {
				In = 0
			}
		},
		[84] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					923.228,
					107.063,
					-267.194
				},
				positionVInput = {
					926.335,
					107.66,
					-265.059
				},
				rotationVInput = {
					349.898,
					234.541,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 480,
				fStop = 20,
				cameraId = 91645498
			},
			flowIn = {
				In = 0
			}
		},
		[85] = {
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
					925.097,
					108.19,
					-265.215
				},
				rotationVInput = {
					358.026,
					228.701,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91645596
			},
			flowIn = {
				In = 0
			}
		},
		[86] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_LookAround02",
				staticIdVInput = 2
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 9.767,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[87] = {
			kind = 19,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					231.686,
					0
				},
				targetPositionVInput = {
					923.228,
					107.063,
					-267.194
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							value = 0,
							weightedMode = 0,
							time = 0
						},
						{
							inTangent = 1,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							value = 1,
							weightedMode = 0,
							time = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		[93] = {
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
						nodeId = 94,
						portId = "In"
					}
				}
			}
		},
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 5,
				cameraMovementAngleVInput = -2,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				positionVInput = {
					923.769,
					107.979,
					-267.412
				},
				rotationVInput = {
					15.681,
					223.645,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 150,
				fStop = 20,
				cameraId = 91645691
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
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
						nodeId = 14,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 55,
						portId = "Stop"
					}
				},
				["2"] = {
					{
						nodeId = 106,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 103,
						portId = "In"
					}
				}
			}
		},
		[97] = {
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
						nodeId = 12,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 51,
						portId = "Stop"
					}
				}
			}
		},
		[98] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = -2,
				blendTimeVInput = 2,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-0.2
				},
				positionVInput = {
					924.059,
					108.17,
					-267.404
				},
				rotationVInput = {
					7.43,
					228.802,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 14,
				cameraId = 91645716
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310643
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 100,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[100] = {
			kind = 17,
			inputs = {
				staticIdVInput = -375986977
			},
			fields = {
				entityType = 2
			}
		},
		[103] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91310643,
				lookAtEntityStaticIdVInput = 91353944
			},
			flowIn = {
				In = 0
			}
		},
		[104] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91353944,
				lookAtEntityStaticIdVInput = 91310643
			},
			flowIn = {
				In = 0
			}
		},
		[105] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91310643
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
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
						nodeId = 98,
						portId = "In"
					}
				}
			}
		},
		[107] = {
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
						nodeId = 61,
						portId = "In"
					}
				}
			}
		},
		[109] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91310643
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 110,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		[110] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91310645
			},
			fields = {
				entityType = 2
			}
		},
		[111] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91310643,
				targetEulerAngleVInput = {
					0,
					359.868,
					0
				},
				targetPositionVInput = {
					922.981,
					107.054,
					-268.825
				}
			},
			fields = {
				setPosition = true,
				setRotation = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 37,
						portId = "In"
					}
				}
			}
		},
		[112] = {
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
						nodeId = 18,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 62,
						portId = "Stop"
					}
				}
			}
		},
		[113] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602001,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 91310643,
				npcId = 5020016,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[114] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602002,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 2,
				npcId = 0,
				matchAudioDuration = true,
				duration = 3.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		[115] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug_Start",
				staticIdVInput = 91310643,
				playStartLoopEndVInput = true
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 5020016,
				processingTime = 0.833,
				playAniType = 1,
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
		[116] = {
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
						nodeId = 2,
						portId = "In"
					}
				}
			}
		},
		[117] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6602001,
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
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		[118] = {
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
						nodeId = 117,
						portId = "In"
					}
				}
			}
		},
		[119] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 118,
						portId = "In"
					}
				}
			}
		},
		[124] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[125] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 126,
						portId = "In"
					}
				}
			}
		},
		[126] = {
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
						nodeId = 127,
						portId = "In"
					}
				}
			}
		},
		[127] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6602001,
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
						nodeId = 128,
						portId = "In"
					}
				}
			}
		},
		[128] = {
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
						nodeId = 124,
						portId = "End"
					}
				}
			}
		}
	}
}
