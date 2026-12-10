-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91408273.lua

return {
	schema = 1,
	startNodeId = 3,
	dialogueId = 91408273,
	nodes = {
		[0] = {
			kind = 6,
			fields = {
				retFlag = 1
			},
			flowIn = {
				End = 0
			}
		},
		[3] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		[4] = {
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
					hideMarkShare = false,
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
						nodeId = 37,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 39,
						portId = "In"
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604055,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 2.75,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604056,
				disablePresetLookAtVInput = true,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 4,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 45,
						portId = "In"
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604057,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 8.38,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604058,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 12,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 47,
						portId = "In"
					}
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604059,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 4,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[10] = {
			kind = 7,
			fields = {
				dialogueId = 6604060
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604063,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 10.75,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604064,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 6.88,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[13] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604068,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 2.5,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 2,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[14] = {
			kind = 7,
			fields = {
				dialogueId = 6604069
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 50,
						portId = "In"
					}
				}
			}
		},
		[15] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6604071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 4.5,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				matchAudioDuration = true,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5020016,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[16] = {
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
		[36] = {
			kind = 6,
			fields = {
				retFlag = 1
			},
			flowIn = {
				End = 0
			}
		},
		[37] = {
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
						nodeId = 36,
						portId = "End"
					}
				}
			}
		},
		[38] = {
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
						nodeId = 4,
						portId = "In"
					}
				}
			}
		},
		[39] = {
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
						nodeId = 5,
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
						nodeId = 42,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 44,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 54,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 64,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[40] = {
			kind = 58,
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[41] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					921.2,
					111.034,
					-628.64
				},
				positionVInput = {
					920.043,
					112.336,
					-629.23
				},
				rotationVInput = {
					2.655,
					62.33,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 129,
				fStop = 10,
				cameraId = 91664882,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[42] = {
			kind = 19,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					45.039,
					0
				},
				targetPositionVInput = {
					920.309,
					110.877,
					-629.43
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 0,
							time = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 1,
							time = 1,
							outTangent = 0,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[44] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91441872,
				playableStateVInput = "Talk_Righthand"
			},
			fields = {
				templateId = 5020016,
				processingTime = 5.367,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[45] = {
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
						nodeId = 7,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 46,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[46] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91441872,
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				processingTime = 5.367,
				playAniType = 1,
				isLooping = false,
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
		[47] = {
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
						nodeId = 9,
						portId = "In"
					}
				}
			}
		},
		[48] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91441872,
				playableStateVInput = "Story_Relax_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				processingTime = 5.367,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Story_Relax_Start",
					"Story_Relax_Loop",
					"Story_Relax_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[49] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					921.2,
					111.034,
					-628.64
				},
				positionVInput = {
					920.859,
					112.824,
					-627.021
				},
				rotationVInput = {
					17.329,
					176.294,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 232,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 165,
				fStop = 32,
				cameraId = 91664924,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		[50] = {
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
						nodeId = 15,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 49,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 48,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 52,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 61,
						portId = "In"
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					921.2,
					111.034,
					-628.64
				},
				positionVInput = {
					920.849,
					113.203,
					-626.939
				},
				rotationVInput = {
					21.798,
					177.669,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 232,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 165,
				fStop = 32,
				cameraId = 91664931,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[52] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91441872,
				lookAtEntityStaticIdVInput = -834287930
			},
			flowIn = {
				In = 0
			}
		},
		[54] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					915.264,
					104.696,
					-686.474
				},
				rotationVInput = {
					0,
					218.689,
					0
				}
			},
			fields = {
				entityId = -834287930,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[55] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 57,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[57] = {
			kind = 17,
			inputs = {
				staticIdVInput = -834287930
			},
			fields = {
				entityType = 2
			}
		},
		[58] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -834287930
			},
			flowIn = {
				In = 0
			}
		},
		[59] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91441876
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 60,
					portId = "BoneTransform"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
			kind = 17,
			inputs = {
				staticIdVInput = -834287930
			},
			fields = {
				entityType = 2
			}
		},
		[61] = {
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
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		[62] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					879.394,
					110.775,
					-612.623
				},
				rotationVInput = {
					13.891,
					10.344,
					357
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91669877,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 5.9,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					878.33,
					112.266,
					-613.406
				},
				rotationVInput = {
					25.923,
					22.548,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 586,
				fStop = 4,
				cameraId = 91669889,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020084,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					879.712,
					109.675,
					-607.118
				},
				rotationVInput = {
					0,
					290.244,
					0
				}
			},
			fields = {
				entityId = -722369961,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020085,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					878.231,
					109.675,
					-606.744
				},
				rotationVInput = {
					0,
					105.442,
					0
				}
			},
			fields = {
				entityId = -507539117,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
			kind = 5,
			inputs = {
				staticIdVInput = -722369961,
				playableStateVInput = "Behav_Happy"
			},
			fields = {
				templateId = 5020084,
				processingTime = 4.817,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 5,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					921.2,
					111.034,
					-628.64
				},
				positionVInput = {
					920.043,
					112.336,
					-629.23
				},
				rotationVInput = {
					2.655,
					62.33,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 129,
				fStop = 10,
				cameraId = 91669891,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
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
						nodeId = 67,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 11,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 69,
						portId = "In"
					}
				}
			}
		},
		[69] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91441872,
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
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
		}
	}
}
