-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_66329284.lua

return {
	dialogueId = 66329284,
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
						portId = "In",
						nodeId = 2
					}
				}
			}
		},
		{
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
						nodeId = 3
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 4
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
					hideInteractionSign = false,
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
						chat = true,
						callFriends = true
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
						nodeId = 5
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
						nodeId = 6
					}
				}
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 1.3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 23,
			flowIn = {
				In = 0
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
		{
			kind = 13,
			inputs = {
				npcIdVInput = "65376064"
			},
			fields = {
				resetOrientation = true,
				reactPreset = 2,
				nodeMode = 0,
				enableGroupLookAt = true,
				enableDefaultLookAt = true,
				cameraPreset = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FOut = {
					{
						portId = "In",
						nodeId = 9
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
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 24
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 12
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 10
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 15
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-464.648,
					64.516,
					813.576
				},
				rotationVInput = {
					7.851,
					57.039,
					0.015
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 11
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 4,
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-464.789,
					64.516,
					813.676
				},
				rotationVInput = {
					7.851,
					57.039,
					0.015
				}
			},
			fields = {
				fStop = 17,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 70,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 190
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					2.525,
					0
				},
				targetPositionVInput = {
					-463.075,
					62.69,
					814.574
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 105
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
						nodeId = 13
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 2,
				playableStateVInput = "Emotion_Think_Start"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 105
				}
			},
			fields = {
				templateId = 400104,
				processingTime = 1.667,
				playAniType = 1,
				isLooping = false,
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
		{
			kind = 14,
			inputs = {
				targetEulerAngleVInput = {
					0,
					113.187,
					0
				},
				targetPositionVInput = {
					-465.7,
					62.692,
					818.37
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 102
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 400204,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-465.1,
					62.692,
					818.8
				},
				rotationVInput = {
					0,
					123.484,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1972318408
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 19,
			inputs = {
				speedVInput = 0.75,
				targetEulerAngleVInput = {
					0,
					165,
					0
				},
				targetPositionVInput = {
					-464.934,
					62.691,
					818.414
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							value = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							outWeight = 0
						},
						{
							value = 1,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							outWeight = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[18] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Helpless"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			fields = {
				templateId = 400204,
				processingTime = 4.583,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[19] = {
			kind = 15,
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 114
				},
				lookAtEntityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			flowIn = {
				In = 0
			}
		},
		[20] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk",
				loopDurationVInput = 4
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			fields = {
				templateId = 400204,
				processingTime = 9.967,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[21] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			fields = {
				templateId = 400204,
				processingTime = 9.967,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[22] = {
			kind = 26,
			inputs = {
				targetEulerAngleVInput = {
					0,
					224.329,
					0
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 23
					}
				}
			}
		},
		[23] = {
			kind = 26,
			inputs = {
				targetEulerAngleVInput = {
					0,
					60.745,
					0
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 114
				}
			},
			flowIn = {
				In = 0
			}
		},
		[24] = {
			kind = 25,
			fields = {
				condition = {
					"TWIN_PET_CHOICE",
					nil,
					nil,
					"=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 100
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 25
					}
				}
			}
		},
		[25] = {
			kind = 16,
			inputs = {
				slotParamVInput = 500029,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-466.284,
					62.694,
					818.117
				},
				rotationVInput = {
					0,
					134.43,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1661517291
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		[26] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 8,
				playableStateVInput = "Emotion_Happy_Start",
				fadeDurationVInput = 0.3
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 25
				}
			},
			fields = {
				templateId = 500030,
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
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
		[27] = {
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
						nodeId = 28
					}
				}
			}
		},
		[28] = {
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
						nodeId = 29
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 96
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 98
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 16
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 99
					}
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904091,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
						nodeId = 32
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 31
					}
				}
			}
		},
		[31] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Introduce",
				loopDurationVInput = 2.7
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 115
				}
			},
			fields = {
				templateId = 4,
				processingTime = 1.667,
				playAniType = 1,
				isLooping = false,
				entityType = 0
			},
			flowIn = {
				In = 0
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904092,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 33
					}
				}
			}
		},
		[33] = {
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
						nodeId = 39
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 34
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[34] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-466.053,
					64.052,
					814.912
				},
				rotationVInput = {
					358.362,
					93.065,
					0.011
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		[35] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 7,
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-467.24,
					64.318,
					814.976
				},
				rotationVInput = {
					358.362,
					93.065,
					0.011
				}
			},
			fields = {
				fStop = 18,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 92,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 168
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 36
					}
				}
			}
		},
		[36] = {
			kind = 4,
			fields = {
				delayTime = 1.3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 37
					}
				}
			}
		},
		[37] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-469.232,
					64.066,
					818.584
				},
				rotationVInput = {
					4.138,
					105.029,
					0.011
				}
			},
			fields = {
				fStop = 16,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 263,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 405
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 38
					}
				}
			}
		},
		[38] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 6,
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-469.131,
					64.066,
					818.959
				},
				rotationVInput = {
					4.138,
					105.029,
					0.011
				}
			},
			fields = {
				fStop = 16,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 263,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 405
			},
			flowIn = {
				In = 0
			}
		},
		[39] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904094,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 4,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 13,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[40] = {
			kind = 25,
			fields = {
				condition = {
					"TWIN_PET_CHOICE",
					nil,
					nil,
					"=",
					1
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
						nodeId = 91
					}
				}
			}
		},
		[41] = {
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
						nodeId = 42
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 89
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 90
					}
				}
			}
		},
		[42] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904096,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[43] = {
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
						nodeId = 44
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 86
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 88
					}
				}
			}
		},
		[44] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904097,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[45] = {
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
						nodeId = 46
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 84
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 83
					}
				}
			}
		},
		[46] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904098,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
						nodeId = 48
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 81
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 82
					}
				}
			}
		},
		[48] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904099,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[49] = {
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
						nodeId = 50
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 80
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		},
		[50] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904100,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[51] = {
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
						nodeId = 52
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 78
					}
				}
			}
		},
		[52] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904101,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[53] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904102,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[54] = {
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
						nodeId = 55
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
						nodeId = 21
					}
				}
			}
		},
		[55] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904103,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 56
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
		[56] = {
			kind = 7,
			fields = {
				dialogueId = 3904105
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 57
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
				["0"] = {
					{
						portId = "In",
						nodeId = 58
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 73
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 22
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 19
					}
				}
			}
		},
		[58] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904107,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 15,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		[59] = {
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
						nodeId = 60
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 72
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[60] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904108,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
		[61] = {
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
						nodeId = 62
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 68
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 69
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		[62] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904109,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 63
					}
				}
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
						portId = "In",
						nodeId = 64
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 20
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		[64] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904110,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 65
					}
				}
			}
		},
		[65] = {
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
						nodeId = 66
					}
				}
			}
		},
		[66] = {
			kind = 23,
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
		[67] = {
			kind = 3,
			inputs = {
				fovVInput = 55,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.38,
					63.971,
					817.916
				},
				rotationVInput = {
					5.503,
					29.06,
					0.001
				}
			},
			fields = {
				fStop = 12,
				cameraId = 72347881,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 82
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Akimbo01"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 117
				}
			},
			fields = {
				templateId = 400204,
				processingTime = 7.033,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
			kind = 3,
			inputs = {
				fovVInput = 56,
				blendFuncVInput = "EaseIn",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.056,
					64.018,
					818.622
				},
				rotationVInput = {
					3.441,
					233.399,
					0.001
				}
			},
			fields = {
				fStop = 29.86,
				cameraId = 72891998,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 304,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 28,
			inputs = {
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseIn",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-466.11,
					64.056,
					818.048
				},
				rotationVInput = {
					353.55,
					115.615,
					0.011
				}
			},
			fields = {
				fStop = 29.86,
				cameraId = 72891999,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 304,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160
			},
			flowIn = {
				In = 0
			}
		},
		[72] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Normal"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 116
				}
			},
			fields = {
				templateId = 400204,
				processingTime = 4.267,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
			kind = 3,
			inputs = {
				fovVInput = 55,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.38,
					63.971,
					817.916
				},
				rotationVInput = {
					5.503,
					29.06,
					0.001
				}
			},
			fields = {
				fStop = 12,
				cameraId = 72892000,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 82
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
			kind = 7,
			fields = {
				dialogueId = 3904106
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		[75] = {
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
						nodeId = 73
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 22
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 19
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		[76] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904042,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		[77] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.909,
					66.163,
					812.829
				},
				rotationVInput = {
					26.277,
					6.991,
					0.008
				}
			},
			fields = {
				fStop = 11.14,
				cameraId = 72347882,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 557
			},
			flowIn = {
				In = 0
			}
		},
		[78] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-469.18,
					64.066,
					818.784
				},
				rotationVInput = {
					4.138,
					105.029,
					0.011
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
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
		[79] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 20,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-469.131,
					64.066,
					818.959
				},
				rotationVInput = {
					4.138,
					105.029,
					0.011
				}
			},
			fields = {
				fStop = 25.51,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 395
			},
			flowIn = {
				In = 0
			}
		},
		[80] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.365,
					64.04,
					816.412
				},
				rotationVInput = {
					3.863,
					3.961,
					0.008
				}
			},
			fields = {
				fStop = 13.23,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 272,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 222
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendFuncVInput = "EaseIn",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-466.11,
					64.056,
					818.048
				},
				rotationVInput = {
					353.55,
					115.615,
					0.011
				}
			},
			fields = {
				fStop = 29.86,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 304,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 160
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 5,
				playableStateVInput = "Emotion_Smile_Start"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 113
				}
			},
			fields = {
				templateId = 400168,
				processingTime = 3.067,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[83] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				playableStateVInput = "Emotion_Anger_Start"
			},
			fields = {
				templateId = 400204,
				processingTime = 1.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[84] = {
			kind = 3,
			inputs = {
				fovVInput = 15,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-463.59,
					65.577,
					820.104
				},
				rotationVInput = {
					18.989,
					169.249,
					0.011
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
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
				blendTimeVInput = 30,
				fovVInput = 15,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-463.219,
					65.48,
					819.887
				},
				rotationVInput = {
					18.989,
					169.249,
					0.011
				}
			},
			fields = {
				fStop = 6.93,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 77,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 664
			},
			flowIn = {
				In = 0
			}
		},
		[86] = {
			kind = 3,
			inputs = {
				fovVInput = 26,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.527,
					64.269,
					818.597
				},
				rotationVInput = {
					2.625,
					147.382,
					0.011
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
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
				blendTimeVInput = 8,
				fovVInput = 26,
				blendFuncVInput = "EaseIn",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.375,
					64.269,
					818.695
				},
				rotationVInput = {
					2.075,
					147.244,
					0.011
				}
			},
			fields = {
				fStop = 32,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180
			},
			flowIn = {
				In = 0
			}
		},
		[88] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 2.7,
				playableStateVInput = "Emotion_Think_Start"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 104
				}
			},
			fields = {
				templateId = 400168,
				processingTime = 1.667,
				playAniType = 1,
				isLooping = false,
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
		[89] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.762,
					63.163,
					816.854
				},
				rotationVInput = {
					359.178,
					340.932,
					0
				}
			},
			fields = {
				fStop = 2,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 47,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 88
			},
			flowIn = {
				In = 0
			}
		},
		[90] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 8,
				playableStateVInput = "Emotion_Happy_Start",
				fadeDurationVInput = 0.3
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 100
				}
			},
			fields = {
				templateId = 500030,
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2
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
						nodeId = 92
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
						nodeId = 26
					}
				}
			}
		},
		[92] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 3904095,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide"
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
				}
			}
		},
		[93] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-465.762,
					63.163,
					816.854
				},
				rotationVInput = {
					359.178,
					340.932,
					0
				}
			},
			fields = {
				fStop = 2,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 47,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 88
			},
			flowIn = {
				In = 0
			}
		},
		[94] = {
			kind = 19,
			inputs = {
				targetEulerAngleVInput = {
					0,
					279.572,
					0
				},
				targetPositionVInput = {
					-464.943,
					62.694,
					814.837
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 103
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							value = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							outWeight = 0
						},
						{
							value = 1,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							outWeight = 0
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
						nodeId = 95
					}
				}
			}
		},
		[95] = {
			kind = 19,
			inputs = {
				speedVInput = 1.25,
				targetEulerAngleVInput = {
					0,
					329.96,
					0
				},
				targetPositionVInput = {
					-464.618,
					62.694,
					817.4
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 103
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							value = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							outWeight = 0
						},
						{
							value = 1,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							outWeight = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 3,
			inputs = {
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-463.673,
					64.122,
					816.925
				},
				rotationVInput = {
					3.863,
					308.406,
					0.011
				}
			},
			fields = {
				fStop = 4,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[97] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				blendFuncVInput = "Cubic",
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-464.077,
					64.087,
					817.245
				},
				rotationVInput = {
					3.863,
					308.406,
					0.011
				}
			},
			fields = {
				fStop = 9,
				cameraId = 69365951,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 163
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
			kind = 19,
			inputs = {
				speedVInput = 0.865,
				targetEulerAngleVInput = {
					0,
					146.479,
					0
				},
				targetPositionVInput = {
					-465.453,
					62.692,
					818.082
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 106
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							value = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							outWeight = 0
						},
						{
							value = 1,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							outWeight = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
			kind = 15,
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 111
				},
				lookAtEntityIdVInput = {
					portId = "EntityID",
					nodeId = 110
				}
			},
			flowIn = {
				In = 0
			}
		},
		[100] = {
			kind = 16,
			inputs = {
				slotParamVInput = 400109,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-466.284,
					62.694,
					818.117
				},
				rotationVInput = {
					0,
					134.43,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -68397360
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		[101] = {
			kind = 15,
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 102
				},
				lookAtEntityIdVInput = {
					portId = "EntityID",
					nodeId = 105
				}
			},
			flowIn = {
				In = 0
			}
		},
		[102] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		},
		[103] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[104] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[105] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[106] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		},
		[110] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		},
		[111] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[113] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[114] = {
			kind = 9,
			fields = {
				entityType = 0
			}
		},
		[115] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 0
			}
		},
		[116] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 2
			}
		},
		[117] = {
			kind = 9,
			inputs = {
				staticIdVInput = 65376064
			},
			fields = {
				entityType = 0
			}
		}
	}
}
