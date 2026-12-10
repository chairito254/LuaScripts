-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91360195.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91360195,
	nodes = {
		{
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					hideMarkShare = false,
					toplogoComList = {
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
						actionState = true,
						vlog = true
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
						nodeId = 23
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 8
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602123,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020022,
				matchAudioDuration = true,
				duration = 3.25,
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602124,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4.88,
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
						nodeId = 17
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6602125,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020022,
				matchAudioDuration = true,
				duration = 6.12,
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
						nodeId = 48
					}
				}
			}
		},
		[7] = {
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
						nodeId = 2
					}
				}
			}
		},
		[8] = {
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
						nodeId = 22
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 46
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 11
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 13
					}
				}
			}
		},
		[9] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_AlertStart",
				playStartLoopEndVInput = true,
				staticIdVInput = 91347928
			},
			fields = {
				templateId = 5020022,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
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
		[11] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					846.257,
					132.249,
					-689.342
				},
				rotationVInput = {
					0,
					194.962,
					0
				}
			},
			fields = {
				entityId = -235148880,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 27
					}
				}
			}
		},
		[12] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTrans",
					nodeId = 11
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[13] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					849.348,
					135.471,
					-692.266
				},
				rotationVInput = {
					11.031,
					219.641,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 15,
				cameraId = 91652623,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[14] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 3.5,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					849.931,
					134.775,
					-695.376
				},
				rotationVInput = {
					7.922,
					225.575,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91652625,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[16] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "EnvBehav_Confused_Loop",
				playableStateVInput = "EnvBehav_Confused_Start",
				staticIdVInput = -1097384242,
				speedVInput = 2
			},
			fields = {
				templateId = 5020022,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "Play",
						nodeId = 68
					}
				}
			}
		},
		[17] = {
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
						nodeId = 9
					}
				}
			}
		},
		[18] = {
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
						nodeId = 7
					}
				}
			}
		},
		[21] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 30
					}
				}
			}
		},
		[22] = {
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
						nodeId = 21
					}
				}
			}
		},
		[23] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[24] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0,
				playableStateVInput = "EnvBehav_Hide",
				staticIdVInput = -1097384242
			},
			fields = {
				templateId = 5020022,
				processingTime = 5.833,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[27] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020022,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					844.634,
					133.545,
					-695.912
				},
				rotationVInput = {
					0,
					188.486,
					0
				}
			},
			fields = {
				entityId = -1097384242,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 29
					}
				}
			}
		},
		[28] = {
			kind = 19,
			inputs = {
				staticIdVInput = -1097384242,
				moveModeVInput = 1,
				durationVInput = 3,
				speedVInput = 1.25,
				targetEulerAngleVInput = {
					0,
					180,
					0
				},
				targetPositionVInput = {
					845.534,
					133.268,
					-700.164
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							value = 1,
							inTangent = 1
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
						nodeId = 16
					}
				}
			}
		},
		[29] = {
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
						nodeId = 28
					}
				}
			}
		},
		[30] = {
			kind = 4,
			fields = {
				delayTime = 3.2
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
						portId = "In",
						nodeId = 3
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
						nodeId = 36
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 24
					}
				}
			}
		},
		[34] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					856.089,
					141.33,
					-694.823
				},
				rotationVInput = {
					355.859,
					200.081,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 564,
				fStop = 15,
				cameraId = 91652734,
				visualizeDOF = false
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
		[35] = {
			kind = 3,
			inputs = {
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 1,
				cameraMovementTypeVInput = 3,
				blendTimeVInput = 4,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					853.361,
					133.495,
					-699.858
				},
				rotationVInput = {
					0.843,
					175.765,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91652741,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[36] = {
			kind = 14,
			inputs = {
				staticIdVInput = -1097384242,
				targetEulerAngleVInput = {
					0,
					29.733,
					0
				},
				targetPositionVInput = {
					848.623,
					143.766,
					-712.745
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
						nodeId = 77
					}
				}
			}
		},
		[37] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "EnvBehav_Confused_Loop",
				playableStateVInput = "EnvBehav_Photo",
				staticIdVInput = -1097384242,
				speedVInput = 0.5
			},
			fields = {
				templateId = 5020022,
				processingTime = 0.733,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[41] = {
			kind = 3,
			inputs = {
				fovVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					840.81,
					134.047,
					-687.935
				},
				rotationVInput = {
					8.781,
					69.104,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 452,
				fStop = 15,
				cameraId = 91652762,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[43] = {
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
						nodeId = 4
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 41
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 44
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
		[44] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91347928,
				targetEulerAngleVInput = {
					0,
					352.573,
					0
				},
				targetPositionVInput = {
					845.211,
					132.361,
					-688.804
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
						nodeId = 45
					}
				}
			}
		},
		[45] = {
			kind = 19,
			inputs = {
				staticIdVInput = 91347928,
				speedVInput = 0.8,
				targetEulerAngleVInput = {
					0,
					194.896,
					0
				},
				targetPositionVInput = {
					844.506,
					132.249,
					-685.474
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							value = 1,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					204.034,
					0
				},
				targetPositionVInput = {
					846.236,
					132.249,
					-685.043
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
		[47] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[48] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[49] = {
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
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[51] = {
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
						nodeId = 52
					}
				}
			}
		},
		[52] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "End",
						nodeId = 47
					}
				}
			}
		},
		[53] = {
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
						nodeId = 57
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 61
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 60
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 37
					}
				}
			}
		},
		[54] = {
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
						nodeId = 53
					}
				}
			}
		},
		[56] = {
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
						nodeId = 54
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 62
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 63
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		[57] = {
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
						nodeId = 31
					}
				}
			}
		},
		[60] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 1,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					1,
					1,
					0
				},
				positionVInput = {
					856.765,
					135.709,
					-695.963
				},
				rotationVInput = {
					356.031,
					229.473,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 400,
				fStop = 15,
				cameraId = 91652772,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[61] = {
			kind = 14,
			inputs = {
				staticIdVInput = -1097384242,
				targetEulerAngleVInput = {
					0,
					202.012,
					0
				},
				targetPositionVInput = {
					846.536,
					136.54,
					-702.714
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
						nodeId = 66
					}
				}
			}
		},
		[62] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 3,
				cameraMovementAngleVInput = 1,
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					845.434,
					133.338,
					-706.207
				},
				rotationVInput = {
					1.359,
					178.693,
					0.01
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 15,
				cameraId = 91652773,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[63] = {
			kind = 14,
			inputs = {
				staticIdVInput = -1097384242,
				targetEulerAngleVInput = {
					0,
					154.14,
					0
				},
				targetPositionVInput = {
					845.382,
					131.593,
					-708.3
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
						nodeId = 65
					}
				}
			}
		},
		[64] = {
			kind = 5,
			inputs = {
				defaultTransStateVInput = "EnvBehav_Confused_Loop",
				playableStateVInput = "Behav_DoubtLoop",
				staticIdVInput = -1097384242
			},
			fields = {
				templateId = 5020022,
				processingTime = 3.767,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				faceMoveDirectionVInput = false,
				staticIdVInput = -1097384242,
				moveModeVInput = 1,
				durationVInput = 0.5,
				speedVInput = 1.25,
				targetEulerAngleVInput = {
					0,
					180,
					0
				},
				targetPositionVInput = {
					845.382,
					132.3,
					-708.3
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							value = 1,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				staticIdVInput = -1097384242,
				moveModeVInput = 1,
				speedVInput = 1.25,
				targetPositionVInput = {
					844.09,
					136.54,
					-704.29
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 1,
							inWeight = 0,
							value = 1,
							inTangent = 1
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
						portId = "Play",
						nodeId = 67
					}
				}
			}
		},
		[67] = {
			kind = 31,
			inputs = {
				audioEventVInput = "VOX_Combat_Parmon_10311_Appear"
			},
			fields = {
				enableFadeOut = false,
				enableFadeIn = false,
				fadeOutTime = 0,
				fadeInTime = 0
			},
			flowIn = {
				Play = 0
			}
		},
		[68] = {
			kind = 31,
			inputs = {
				audioEventVInput = "VOX_Emotion_Parmon_10311_Alert"
			},
			fields = {
				enableFadeOut = false,
				enableFadeIn = false,
				fadeOutTime = 0,
				fadeInTime = 0
			},
			flowIn = {
				Play = 0
			}
		},
		[69] = {
			kind = 5,
			inputs = {
				fadeDurationVInput = 0,
				playableStateVInput = "Story_Dialogue_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = 2
			},
			fields = {
				templateId = 303,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				aniStateList = {
					"Story_Dialogue_Start",
					"Story_Dialogue_Loop",
					"Story_Dialogue_End"
				}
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
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 12
					}
				}
			}
		},
		[71] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					840.65,
					133.894,
					-687.589
				},
				rotationVInput = {
					8.09,
					72.553,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 452,
				fStop = 15,
				cameraId = 91652827,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[72] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				faceMoveDirectionVInput = false,
				staticIdVInput = -1097384242,
				moveModeVInput = 1,
				durationVInput = 2,
				speedVInput = 1.25,
				targetPositionVInput = {
					853.512,
					132.5,
					-704.687
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 1.18296254,
							outWeight = 0,
							weightedMode = 0,
							time = 0.999979258,
							inWeight = 0,
							value = 1.002246,
							inTangent = 1.18296254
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
						portId = "Play",
						nodeId = 73
					}
				}
			}
		},
		[73] = {
			kind = 31,
			inputs = {
				audioEventVInput = "SFX_3C_IntoWater_Splash_Small_Light"
			},
			fields = {
				enableFadeOut = false,
				enableFadeIn = false,
				fadeOutTime = 0,
				fadeInTime = 0
			},
			flowIn = {
				Play = 0
			}
		},
		[77] = {
			kind = 19,
			inputs = {
				moveTypeVInput = 0,
				faceMoveDirectionVInput = false,
				staticIdVInput = -1097384242,
				moveModeVInput = 1,
				durationVInput = 2,
				speedVInput = 1.25,
				targetPositionVInput = {
					851.145,
					142.176,
					-709.983
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					preWrapMode = 8,
					postWrapMode = 8,
					keys = {
						{
							outTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							time = 0,
							inWeight = 0,
							value = 0,
							inTangent = 0
						},
						{
							outTangent = 1.18296254,
							outWeight = 0,
							weightedMode = 0,
							time = 0.999979258,
							inWeight = 0,
							value = 1.002246,
							inTangent = 1.18296254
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
						nodeId = 72
					}
				}
			}
		},
		[79] = {
			kind = 4,
			fields = {
				delayTime = 0.1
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
		}
	}
}
