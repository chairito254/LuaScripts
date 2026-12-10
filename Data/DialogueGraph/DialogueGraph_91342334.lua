-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91342334.lua

return {
	dialogueId = 91342334,
	schema = 1,
	startNodeId = 11,
	nodes = {
		[3] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9002530,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 50,
						portId = "In"
					}
				}
			}
		},
		[4] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 9002531,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 35,
						portId = "In"
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002532,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = 5020054,
				matchAudioDuration = true,
				duration = 8.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002533,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 37,
						portId = "In"
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002534,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[10] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[11] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		[12] = {
			kind = 22,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		[13] = {
			kind = 58,
			inputs = {
				waitPlayerIdleVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 14,
						portId = "In"
					}
				}
			}
		},
		[14] = {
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
						nodeId = 20,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 43,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 18,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 46,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		[17] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					685.08,
					136.129,
					-125.309
				},
				rotationVInput = {
					0,
					-149.9,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1908606096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 119,
						portId = "In"
					}
				}
			}
		},
		[18] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.1,
					0.3
				},
				positionVInput = {
					687.061,
					138.2,
					-123.486
				},
				rotationVInput = {
					22.828,
					216.391,
					0.002
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91683966,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[19] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					232.8,
					0
				},
				targetPositionVInput = {
					685.774,
					136.039,
					-125.782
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
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		[20] = {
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
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		[21] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					hideMarkShare = false,
					hideInteractionSign = true,
					showHud = true,
					toplogoComList = {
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
						bubble = true,
						alert = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 10,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		[22] = {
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
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[23] = {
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
						nodeId = 53,
						portId = "In"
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
						nodeId = 28,
						portId = "In"
					}
				}
			}
		},
		[28] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		[29] = {
			kind = 10,
			inputs = {
				resumeNearbyMonsterAIVInput = false,
				enablePlayerMoveVInput = false,
				showTopLogoVInput = false,
				showAllUIVInput = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 30,
						portId = "In"
					}
				}
			}
		},
		[30] = {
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
						nodeId = 31,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		[31] = {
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
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		[32] = {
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
						nodeId = 26,
						portId = "End"
					}
				}
			}
		},
		[33] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[35] = {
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
						nodeId = 5,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 36,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[36] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					685.427,
					137.689,
					-126.131
				},
				rotationVInput = {
					8.427,
					253.095,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91683971,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[37] = {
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
						nodeId = 7,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 61,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[43] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91354502,
				playableStateVInput = "SitOnGround_Idle"
			},
			fields = {
				templateId = 5020016,
				processingTime = 11.967,
				playAniType = 1,
				isLooping = true,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 120,
						portId = "In"
					}
				}
			}
		},
		[45] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91354502,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020034,
				positionVInput = {
					683.81,
					136.129,
					-128.353
				},
				rotationVInput = {
					0,
					22.451,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -770228986
			},
			flowIn = {
				In = 0
			}
		},
		[50] = {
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
						nodeId = 4,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 51,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					684.347,
					136.772,
					-126.474
				},
				rotationVInput = {
					9.879,
					213.641,
					0.001
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91684099,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[52] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = -1908606096
			},
			fields = {
				isLooping = true,
				templateId = 5020022,
				processingTime = 0.9,
				playAniType = 1,
				entityType = 2,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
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
						nodeId = 3,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		[55] = {
			kind = 15,
			inputs = {
				staticIdVInput = -52254760,
				lookAtEntityStaticIdVInput = 91354502
			},
			flowIn = {
				In = 0
			}
		},
		[56] = {
			kind = 15,
			inputs = {
				staticIdVInput = -52254760,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[57] = {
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				}
			}
		},
		[58] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 99,
				playableStateVInput = "Emotion_Think_Start",
				staticIdVInput = -52254760
			},
			fields = {
				isLooping = true,
				templateId = 5020054,
				processingTime = 0.9,
				playAniType = 1,
				entityType = 2,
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
		[61] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					684.347,
					136.772,
					-126.474
				},
				rotationVInput = {
					9.879,
					213.641,
					0.001
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91684126,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[62] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91354502,
				lookAtEntityStaticIdVInput = -52254760
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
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
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[64] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91354502,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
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
						nodeId = 112,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 117,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 109,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 43,
						portId = "Stop"
					}
				},
				["5"] = {
					{
						nodeId = 110,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 73,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					686.869,
					138.387,
					-125.36
				},
				rotationVInput = {
					19.849,
					246.644,
					0.003
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91692874,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					246.1,
					0
				},
				targetPositionVInput = {
					684.925,
					136.039,
					-126.491
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[78] = {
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
						nodeId = 79,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 98,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 101,
						portId = "In"
					}
				}
			}
		},
		[79] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002560,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 80,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 99,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 7,
			fields = {
				dialogueId = 9002561
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		[81] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002563,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		[82] = {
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
						nodeId = 84,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 83,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 96,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 98,
						portId = "Stop"
					}
				}
			}
		},
		[83] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0,
					0.1
				},
				positionVInput = {
					684.784,
					137.663,
					-126.77
				},
				rotationVInput = {
					12.4,
					237.476,
					0.003
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693844,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[84] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002565,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[85] = {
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
						nodeId = 86,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 94,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 95,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002566,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[87] = {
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
						nodeId = 89,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		[88] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					684.207,
					137.49,
					-126.535
				},
				rotationVInput = {
					4.952,
					256.956,
					0.002
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724790,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[89] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002567,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 90,
						portId = "In"
					}
				}
			}
		},
		[90] = {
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
						nodeId = 92,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 91,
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
		[91] = {
			kind = 15,
			inputs = {
				staticIdVInput = -52254760,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[92] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002568,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		[93] = {
			kind = 5,
			inputs = {
				staticIdVInput = -687070885,
				playableStateVInput = "Talk_Introduce"
			},
			fields = {
				templateId = 5020054,
				processingTime = 2.7,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				blendFuncVInput = "EaseOut",
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					681.84,
					138.033,
					-126.434
				},
				rotationVInput = {
					20.078,
					99.623,
					0.004
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693845,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
			kind = 15,
			inputs = {
				staticIdVInput = -52254760,
				lookAtEntityStaticIdVInput = -1912790590
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playableStateVInput = "Emotion_Shock"
			},
			fields = {
				templateId = 5020016,
				processingTime = 3.5,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1912790590,
				lookAtEntityStaticIdVInput = -52254760
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
			kind = 5,
			inputs = {
				staticIdVInput = -52254760,
				playableStateVInput = "Talk_Normal"
			},
			fields = {
				templateId = 5020054,
				processingTime = 8,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[99] = {
			kind = 7,
			fields = {
				dialogueId = 9002562
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 100,
						portId = "In"
					}
				}
			}
		},
		[100] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9002564,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -52254760,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1912790590,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[107] = {
			kind = 14,
			inputs = {
				staticIdVInput = -770228986,
				targetEulerAngleVInput = {
					0,
					22.451,
					0
				},
				targetPositionVInput = {
					683.81,
					136.129,
					-128.353
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[109] = {
			kind = 14,
			inputs = {
				staticIdVInput = -52254760,
				targetEulerAngleVInput = {
					0,
					78.7,
					0
				},
				targetPositionVInput = {
					683.259,
					136.039,
					-126.76
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[110] = {
			kind = 14,
			inputs = {
				staticIdVInput = -1908606096,
				targetEulerAngleVInput = {
					0,
					226.4,
					0
				},
				targetPositionVInput = {
					684.385,
					136.039,
					-125.944
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		},
		[112] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3901903,
				fadeInTimeVInput = 0,
				enableFadeOutVInput = true,
				enableFadeInVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1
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
		[115] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					683.51,
					136.039,
					-127.55
				},
				rotationVInput = {
					0,
					36.3,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1912790590
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[117] = {
			kind = 20,
			inputs = {
				durationVInput = 0,
				staticIdVInput = 91354502
			},
			flowIn = {
				In = 0
			}
		},
		[119] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020054,
				positionVInput = {
					683.259,
					136.039,
					-126.76
				},
				rotationVInput = {
					0,
					123.3,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -52254760
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 4,
			fields = {
				delayTime = 0.64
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
		[121] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91354502,
				targetEulerAngleVInput = {
					0,
					7.57,
					0
				},
				targetPositionVInput = {
					683.51,
					136.039,
					-127.55
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			}
		}
	}
}
