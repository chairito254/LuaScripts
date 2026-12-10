-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91407861.lua

return {
	dialogueId = 91407861,
	schema = 1,
	startNodeId = 2,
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
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					hideUIWhiteList = {
						[405] = true,
						[193] = true
					},
					toplogoComList = {
						callFriends = true,
						bubble = false,
						alert = true,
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
						chat = false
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
						nodeId = 1
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[5] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					152.259,
					102.745,
					-1047.598
				},
				rotationVInput = {
					21.314,
					277.788,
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
				cameraId = 91511098
			},
			flowIn = {
				In = 0
			}
		},
		[6] = {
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
						nodeId = 55
					}
				}
			}
		},
		[10] = {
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
						nodeId = 12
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
						nodeId = 66
					}
				}
			}
		},
		[11] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_TakeItem",
				staticIdVInput = 2
			},
			fields = {
				templateId = 302,
				processingTime = 2.967,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[12] = {
			kind = 4,
			fields = {
				delayTime = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 13
					}
				}
			}
		},
		[13] = {
			kind = 27,
			fields = {
				uid = 193,
				param = {
					piecesId = 5610005,
					openType = 0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[14] = {
			kind = 27,
			fields = {
				uid = 190,
				param = {
					[1] = 405
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 90
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100109,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7.75,
				disableCamera = false,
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
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100110,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = 91411481,
				npcId = 5070076,
				matchAudioDuration = true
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
						nodeId = 36
					}
				}
			}
		},
		[19] = {
			kind = 7,
			fields = {
				dialogueId = 56100111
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
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100113,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.75,
				disableCamera = false,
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
				npcId = 5070076,
				matchAudioDuration = true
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
						nodeId = 76
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100115,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.5,
				disableCamera = false,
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
				matchAudioDuration = true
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
		[23] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100116,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.12,
				disableCamera = false,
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
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100117,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7.88,
				disableCamera = false,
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
				matchAudioDuration = true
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
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100118,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.62,
				disableCamera = false,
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
				matchAudioDuration = true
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
		[28] = {
			kind = 7,
			fields = {
				dialogueId = 56100120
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
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100122,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.25,
				disableCamera = false,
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
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "0",
						nodeId = 30
					}
				}
			}
		},
		[30] = {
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
						nodeId = 97
					}
				}
			}
		},
		[31] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100125,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.38,
				disableCamera = false,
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
				matchAudioDuration = true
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
			kind = 10,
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
		[33] = {
			kind = 7,
			fields = {
				dialogueId = 56100121
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[34] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100123,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.62,
				disableCamera = false,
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
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "1",
						nodeId = 30
					}
				}
			}
		},
		[36] = {
			kind = 7,
			fields = {
				dialogueId = 56100112
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 72
					}
				}
			}
		},
		[37] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100114,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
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
				matchAudioDuration = true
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
		[38] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0.5,
					0,
					0
				},
				positionVInput = {
					158.685,
					101.745,
					-1045.453
				},
				rotationVInput = {
					356.562,
					270.637,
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
				cameraId = 91622582
			},
			flowIn = {
				In = 0
			}
		},
		[51] = {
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
						nodeId = 52
					}
				}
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
						portId = "In",
						nodeId = 53
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 5
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 6
					}
				}
			}
		},
		[53] = {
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
						nodeId = 54
					}
				}
			}
		},
		[54] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 10
					}
				}
			}
		},
		[55] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					323.882,
					0
				},
				targetPositionVInput = {
					147.493,
					100.251,
					-1047.278
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 56
					}
				}
			}
		},
		[56] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91411481,
				targetEulerAngleVInput = {
					0,
					282.472,
					0
				},
				targetPositionVInput = {
					149.825,
					100.239,
					-1047.34
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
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
		[61] = {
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
				["2"] = {
					{
						portId = "In",
						nodeId = 64
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 75
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 87
					}
				}
			}
		},
		[64] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					115.696,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 20,
			inputs = {
				isResetValueInput = true,
				staticIdVInput = 91412383
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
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
						nodeId = 65
					}
				}
			}
		},
		[67] = {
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
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 38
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
		[68] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91411481,
				playStartLoopEndVInput = true,
				playableStateVInput = "Behav_DoubtStart"
			},
			fields = {
				entityType = 2,
				templateId = 5070076,
				processingTime = 2.117,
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
						portId = "In",
						nodeId = 24
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 70
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 89
					}
				}
			}
		},
		[70] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91411481,
				playStartLoopEndVInput = true,
				playableStateVInput = "EnvBehav_Sing_Start"
			},
			fields = {
				entityType = 2,
				templateId = 5070076,
				processingTime = 1.05,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"EnvBehav_Sing_Start",
					"EnvBehav_Sing_Loop",
					"EnvBehav_Sing_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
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
						nodeId = 73
					}
				}
			}
		},
		[72] = {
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
						nodeId = 73
					}
				}
			}
		},
		[73] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					147.457,
					101.36,
					-1045.79
				},
				rotationVInput = {
					7.49,
					152.365,
					0
				}
			},
			valueIn = {
				dofTargetVInput = {
					portId = "BoneTransform",
					nodeId = 99
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 160,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 8,
				cameraId = 91669367
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
			kind = 3,
			inputs = {
				fovVInput = 27,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					147.002,
					101.811,
					-1046.302
				},
				rotationVInput = {
					17.851,
					141.887,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 100,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 149,
				fStop = 12,
				cameraId = 91669391
			},
			flowIn = {
				StopDof = 1,
				In = 0
			}
		},
		[75] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91411481,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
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
						nodeId = 22
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 77
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 96
					}
				}
			}
		},
		[77] = {
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					149.121,
					101.46,
					-1047.453
				},
				rotationVInput = {
					0.862,
					271.637,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 260,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174,
				fStop = 16,
				cameraId = 91669426
			},
			flowIn = {
				StopDof = 1,
				In = 0
			}
		},
		[80] = {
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
						nodeId = 23
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 81
					}
				}
			}
		},
		[81] = {
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					147.332,
					101.674,
					-1046.029
				},
				rotationVInput = {
					17.913,
					150.078,
					0
				}
			},
			valueIn = {
				dofTargetVInput = {
					portId = "BoneTransform",
					nodeId = 100
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 160,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 8,
				cameraId = 91671379
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "StopDof",
						nodeId = 77
					}
				}
			}
		},
		[82] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					153.604,
					101.861,
					-1040.044
				},
				rotationVInput = {
					357.149,
					201.094,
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
				cameraId = 91671416
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "StopDof",
						nodeId = 74
					}
				}
			}
		},
		[83] = {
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
						nodeId = 31
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[84] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91411481,
				targetEulerAngleVInput = {
					0,
					282.472,
					0
				},
				targetPositionVInput = {
					148.806,
					100.239,
					-1047.9
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							value = 0,
							inTangent = 0,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							time = 0
						},
						{
							value = 1,
							inTangent = 1,
							weightedMode = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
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
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		[85] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91411481
			},
			fields = {
				duration = 2,
				emojiName = "Think"
			},
			flowIn = {
				In = 0
			}
		},
		[87] = {
			kind = 89,
			inputs = {
				exitTypeVInput = 2
			},
			fields = {
				cameraId = 91671648,
				runtime = {
					slotList = {
						{
							type = 1,
							position = {
								147.5,
								100.25,
								-1047.27
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							}
						},
						{
							type = 3,
							position = {
								148.78,
								100.25,
								-1048.05
							},
							rotation = {
								0,
								0.49,
								0,
								-0.87
							}
						}
					},
					dialogsetCameraData = {
						followMode = 4,
						id = 18,
						lookAtMode = 2,
						name = "Camera_右_双人_人文_110_俯_AtoB",
						lookAtTargetType = 2,
						lookAtTargetID = 0,
						openDof = true,
						fov = 32,
						followTargetType = 2,
						followTargetID = 0,
						followPipelineData = {
							screenY = 0,
							screenX = 0,
							orbitalBias = 50,
							groupFramingSize = 0,
							cameraDistance = 0,
							followOffset = {
								-0.26,
								0.73,
								-3
							},
							trackedObjectOffset = {
								0,
								0,
								0
							}
						},
						lookAtPipelineData = {
							screenY = 0.5,
							screenX = 0.5,
							orbitalBias = 0,
							groupFramingSize = 0.43,
							cameraDistance = 0,
							followOffset = {
								0,
								0,
								0
							},
							trackedObjectOffset = {
								0.05,
								-0.3,
								0
							}
						},
						position = {
							147.86,
							102.84,
							-1041.77
						},
						rotation = {
							0,
							0.99,
							-0.15,
							0.01
						},
						followTargetGroup = {
							updateMethod = 2,
							id = 0,
							rotationMode = 0,
							positionMode = 0,
							position = {
								148.14,
								101.36,
								-1047.66
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							},
							targets = {
								{
									subPartIndex = 0,
									id = 0,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 1,
									entityId = 2,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 0,
									slotIndex = 0,
									bindingBoneName = "Bip001 Head",
									position = {
										147.49,
										101.5,
										-1047.26
									},
									rotation = {
										-0.19,
										0.19,
										-0.68,
										0.68
									}
								},
								{
									subPartIndex = 0,
									id = 1,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 3,
									entityId = 91411481,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 1,
									slotIndex = 1,
									bindingBoneName = "Bip001 Head",
									position = {
										148.79,
										101.5,
										-1048.06
									},
									rotation = {
										0.68,
										-0.68,
										-0.19,
										0.19
									}
								},
								{
									subPartIndex = 0,
									id = 2,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 1,
									entityId = 2,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 2,
									slotIndex = 0,
									bindingBoneName = "Bip001 Neck",
									position = {
										147.48,
										101.44,
										-1047.26
									},
									rotation = {
										-0.21,
										0.17,
										-0.75,
										0.6
									}
								},
								{
									subPartIndex = 0,
									id = 3,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 3,
									entityId = 91411481,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 3,
									slotIndex = 1,
									bindingBoneName = "Root",
									position = {
										148.78,
										100.25,
										-1048.05
									},
									rotation = {
										0,
										0.49,
										0,
										-0.87
									}
								}
							}
						},
						lookAtTargetGroup = {
							updateMethod = 2,
							id = 0,
							rotationMode = 0,
							positionMode = 0,
							position = {
								148.14,
								101.36,
								-1047.66
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							},
							targets = {
								{
									subPartIndex = 0,
									id = 0,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 1,
									entityId = 2,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 0,
									slotIndex = 0,
									bindingBoneName = "Bip001 Head",
									position = {
										147.49,
										101.5,
										-1047.26
									},
									rotation = {
										-0.19,
										0.19,
										-0.68,
										0.68
									}
								},
								{
									subPartIndex = 0,
									id = 1,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 3,
									entityId = 91411481,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 1,
									slotIndex = 1,
									bindingBoneName = "Bip001 Head",
									position = {
										148.79,
										101.5,
										-1048.06
									},
									rotation = {
										0.68,
										-0.68,
										-0.19,
										0.19
									}
								},
								{
									subPartIndex = 0,
									id = 2,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 1,
									entityId = 2,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 2,
									slotIndex = 0,
									bindingBoneName = "Bip001 Neck",
									position = {
										147.48,
										101.44,
										-1047.26
									},
									rotation = {
										-0.21,
										0.17,
										-0.75,
										0.6
									}
								},
								{
									subPartIndex = 0,
									id = 3,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 3,
									entityId = 91411481,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 3,
									slotIndex = 1,
									bindingBoneName = "Root",
									position = {
										148.78,
										100.25,
										-1048.05
									},
									rotation = {
										0,
										0.49,
										0,
										-0.87
									}
								}
							}
						},
						blendData = {
							blendFunc = 2,
							blendOutTime = -1,
							blendInTime = -1
						},
						movementData = {
							mode = 0,
							blendFunc = 2,
							blendExp = 2,
							type = 1,
							blendTime = 10,
							vector = {
								0,
								0.1,
								0.3
							}
						}
					}
				},
				slotList = {
					{
						type = 1,
						entityId = 2
					},
					{
						type = 3,
						entityId = 91411481
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[89] = {
			kind = 90,
			fields = {
				cameraId = 91671810,
				runtime = {
					slotList = {
						{
							type = 1,
							position = {
								147.5,
								100.25,
								-1047.27
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							}
						},
						{
							type = 3,
							position = {
								148.78,
								100.25,
								-1048.05
							},
							rotation = {
								0,
								0.49,
								0,
								-0.87
							}
						}
					},
					dialogsetCameraData = {
						followMode = 4,
						id = 18,
						lookAtMode = 2,
						name = "Camera_右_双人_人文_110_俯_AtoB",
						lookAtTargetType = 2,
						lookAtTargetID = 0,
						openDof = true,
						fov = 32,
						followTargetType = 2,
						followTargetID = 0,
						followPipelineData = {
							screenY = 0,
							screenX = 0,
							orbitalBias = 50,
							groupFramingSize = 0,
							cameraDistance = 0,
							followOffset = {
								-0.26,
								0.73,
								-3
							},
							trackedObjectOffset = {
								0,
								0,
								0
							}
						},
						lookAtPipelineData = {
							screenY = 0.5,
							screenX = 0.5,
							orbitalBias = 0,
							groupFramingSize = 0.43,
							cameraDistance = 0,
							followOffset = {
								0,
								0,
								0
							},
							trackedObjectOffset = {
								0.05,
								-0.3,
								0
							}
						},
						position = {
							147.86,
							102.84,
							-1041.77
						},
						rotation = {
							0,
							0.99,
							-0.15,
							0.01
						},
						followTargetGroup = {
							updateMethod = 2,
							id = 0,
							rotationMode = 0,
							positionMode = 0,
							position = {
								148.14,
								101.36,
								-1047.66
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							},
							targets = {
								{
									subPartIndex = 0,
									id = 0,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 1,
									entityId = 2,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 0,
									slotIndex = 0,
									bindingBoneName = "Bip001 Head",
									position = {
										147.49,
										101.5,
										-1047.26
									},
									rotation = {
										-0.19,
										0.19,
										-0.68,
										0.68
									}
								},
								{
									subPartIndex = 0,
									id = 1,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 3,
									entityId = 91411481,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 1,
									slotIndex = 1,
									bindingBoneName = "Bip001 Head",
									position = {
										148.79,
										101.5,
										-1048.06
									},
									rotation = {
										0.68,
										-0.68,
										-0.19,
										0.19
									}
								},
								{
									subPartIndex = 0,
									id = 2,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 1,
									entityId = 2,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 2,
									slotIndex = 0,
									bindingBoneName = "Bip001 Neck",
									position = {
										147.48,
										101.44,
										-1047.26
									},
									rotation = {
										-0.21,
										0.17,
										-0.75,
										0.6
									}
								},
								{
									subPartIndex = 0,
									id = 3,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 3,
									entityId = 91411481,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 3,
									slotIndex = 1,
									bindingBoneName = "Root",
									position = {
										148.78,
										100.25,
										-1048.05
									},
									rotation = {
										0,
										0.49,
										0,
										-0.87
									}
								}
							}
						},
						lookAtTargetGroup = {
							updateMethod = 2,
							id = 0,
							rotationMode = 0,
							positionMode = 0,
							position = {
								148.14,
								101.36,
								-1047.66
							},
							rotation = {
								0,
								0.87,
								0,
								0.49
							},
							targets = {
								{
									subPartIndex = 0,
									id = 0,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 1,
									entityId = 2,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 0,
									slotIndex = 0,
									bindingBoneName = "Bip001 Head",
									position = {
										147.49,
										101.5,
										-1047.26
									},
									rotation = {
										-0.19,
										0.19,
										-0.68,
										0.68
									}
								},
								{
									subPartIndex = 0,
									id = 1,
									partIndex = 0,
									partID = 0,
									bindingMode = 0,
									type = 3,
									entityId = 91411481,
									weight = 0.4,
									radius = 0.2,
									virtualTargetId = 1,
									slotIndex = 1,
									bindingBoneName = "Bip001 Head",
									position = {
										148.79,
										101.5,
										-1048.06
									},
									rotation = {
										0.68,
										-0.68,
										-0.19,
										0.19
									}
								},
								{
									subPartIndex = 0,
									id = 2,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 1,
									entityId = 2,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 2,
									slotIndex = 0,
									bindingBoneName = "Bip001 Neck",
									position = {
										147.48,
										101.44,
										-1047.26
									},
									rotation = {
										-0.21,
										0.17,
										-0.75,
										0.6
									}
								},
								{
									subPartIndex = 0,
									id = 3,
									partIndex = 0,
									partID = 0,
									bindingMode = 1,
									type = 3,
									entityId = 91411481,
									weight = 0.1,
									radius = 0.3,
									virtualTargetId = 3,
									slotIndex = 1,
									bindingBoneName = "Root",
									position = {
										148.78,
										100.25,
										-1048.05
									},
									rotation = {
										0,
										0.49,
										0,
										-0.87
									}
								}
							}
						},
						blendData = {
							blendFunc = 2,
							blendOutTime = -1,
							blendInTime = -1
						},
						movementData = {
							mode = 0,
							blendFunc = 2,
							blendExp = 2,
							type = 1,
							blendTime = 10,
							vector = {
								0,
								0,
								-0.3
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[90] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					hideUIWhiteList = {
						[405] = true,
						[193] = true
					},
					toplogoComList = {
						callFriends = true,
						bubble = true,
						alert = true,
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
						chat = true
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
						nodeId = 91
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 61
					}
				}
			}
		},
		[91] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[92] = {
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
						nodeId = 29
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
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		[93] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playStartLoopEndVInput = true,
				playableStateVInput = "Emotion_Firm_Start"
			},
			fields = {
				entityType = 0,
				templateId = 301,
				processingTime = 0.933,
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
		[94] = {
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
						nodeId = 34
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
		[95] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Nod",
				staticIdVInput = 2
			},
			fields = {
				templateId = 301,
				processingTime = 0.933,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playStartLoopEndVInput = true,
				playableStateVInput = "Emotion_Think_Start"
			},
			fields = {
				entityType = 0,
				templateId = 301,
				processingTime = 0,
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
		[97] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100124,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 9.5,
				disableCamera = false,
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
				npcId = 5070076,
				matchAudioDuration = true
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
		[98] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56100119,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8,
				disableCamera = false,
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
				npcId = 5070076,
				matchAudioDuration = true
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
						nodeId = 33
					}
				}
			}
		},
		[99] = {
			kind = 17,
			inputs = {
				boneNameVInput = "Bn_Eye_up_L",
				staticIdVInput = 91411481
			},
			fields = {
				entityType = 2
			}
		},
		[100] = {
			kind = 17,
			inputs = {
				boneNameVInput = "Bn_Eye_up_L",
				staticIdVInput = 91411481
			},
			fields = {
				entityType = 2
			}
		},
		[101] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk",
				staticIdVInput = 91411481
			},
			fields = {
				templateId = 5070076,
				processingTime = 3,
				playAniType = 1,
				isLooping = false,
				entityType = 2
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
						nodeId = 98
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 74
					}
				}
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
						nodeId = 85
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 106
					}
				}
			}
		},
		[106] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91411481,
				playStartLoopEndVInput = true,
				playableStateVInput = "EnvBehav_Confused_Start"
			},
			fields = {
				entityType = 2,
				templateId = 5070076,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"EnvBehav_Confused_Start",
					"EnvBehav_Confused_Loop",
					"EnvBehav_Confused_End"
				}
			},
			flowIn = {
				In = 0
			}
		}
	}
}
