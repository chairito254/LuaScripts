-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91636948.lua

return {
	schema = 1,
	startNodeId = 0,
	dialogueId = 91636948,
	nodes = {
		[0] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 25
					}
				}
			}
		},
		[2] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610158,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 501074,
				matchAudioDuration = true,
				duration = 9.25,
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
		[3] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610159,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 501074,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false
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
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610161,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 501074,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false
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
		[7] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501074,
				dialogueIdVInput = 26101612,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 501074,
				matchAudioDuration = true,
				duration = 3.88,
				disableCamera = false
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
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 26101613,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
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
						nodeId = 17
					}
				}
			}
		},
		[9] = {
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
						nodeId = 10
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
		[14] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91627393,
				playableStateVInput = "Behav_Love"
			},
			fields = {
				templateId = 501074,
				processingTime = 6.883,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[15] = {
			kind = 7,
			fields = {
				dialogueId = 2610160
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
		[17] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501074,
				dialogueIdVInput = 2610162,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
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
						nodeId = 46
					}
				}
			}
		},
		[18] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501074,
				dialogueIdVInput = 2610163,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 3.5,
				disableCamera = false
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
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501070,
				dialogueIdVInput = 2610164,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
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
						nodeId = 106
					}
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501074,
				dialogueIdVInput = 2610165,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 12,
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
		[21] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501070,
				dialogueIdVInput = 2610166,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 5.75,
				disableCamera = false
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
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501074,
				dialogueIdVInput = 2610167,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 11.38,
				disableCamera = false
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
		[23] = {
			kind = 1,
			inputs = {
				lookAtIdVInput = 501070,
				dialogueIdVInput = 2610168,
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
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 5.88,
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
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 9
					}
				}
			}
		},
		[25] = {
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
						quest = true,
						photo = true,
						petFertility = true,
						petExchange = true,
						petChat = true,
						npc = true,
						multiPlayer = true,
						combat = true,
						alert = true,
						callFriends = true,
						bubble = true,
						chat = true,
						battleRoom = true,
						actionState = true,
						vlog = true,
						teamSpeech = true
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
						nodeId = 9
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 26
					}
				}
			}
		},
		[26] = {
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
						nodeId = 27
					}
				}
			}
		},
		[27] = {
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
						nodeId = 28
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 31
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 116
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 35
					}
				}
			}
		},
		[28] = {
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
						nodeId = 29
					}
				}
			}
		},
		[29] = {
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
						nodeId = 34
					}
				}
			}
		},
		[31] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0.359,
					39.876,
					358.078
				},
				targetPositionVInput = {
					868.813,
					161.692,
					-32.089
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
		[34] = {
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
						nodeId = 2
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[35] = {
			kind = 3,
			inputs = {
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					863.866,
					164.335,
					-32.222
				},
				rotationVInput = {
					20.283,
					78.515,
					-0.003
				}
			},
			fields = {
				focalDistance = 662,
				fStop = 2.99,
				cameraId = 91675560,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 0.1,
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
						nodeId = 66
					}
				}
			}
		},
		[36] = {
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
						nodeId = 37
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 70
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[37] = {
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
						nodeId = 5
					}
				}
			}
		},
		[38] = {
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
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 14
					}
				}
			}
		},
		[39] = {
			kind = 5,
			inputs = {
				playStartLoopEndVInput = true,
				loopDurationVInput = 99999,
				staticIdVInput = 91627393
			},
			fields = {
				templateId = 501074,
				processingTime = 11.833,
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				aniStateList = {
					"Behav_DoubtStart",
					"Behav_DoubtLoop",
					"Behav_DoubtEnd"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[40] = {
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
						nodeId = 92
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 114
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
						portId = "Stop",
						nodeId = 39
					}
				}
			}
		},
		[43] = {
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
						nodeId = 8
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		[44] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 99999,
				staticIdVInput = 91627393
			},
			fields = {
				templateId = 501074,
				processingTime = 6.883,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[46] = {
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
						nodeId = 50
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 44
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[49] = {
			kind = 16,
			inputs = {
				slotParamVInput = 501070,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					866.565,
					161.692,
					-31.35
				},
				rotationVInput = {
					0,
					85.711,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -666885589
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[50] = {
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
						nodeId = 18
					}
				}
			}
		},
		[51] = {
			kind = 19,
			inputs = {
				staticIdVInput = -666885589,
				speedVInput = 1.25,
				targetEulerAngleVInput = {
					0,
					85.711,
					0
				},
				targetPositionVInput = {
					868.437,
					161.692,
					-30.709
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
							inTangent = 0,
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 0,
							time = 0
						},
						{
							outTangent = 0,
							inTangent = 1,
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 1,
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
						nodeId = 64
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
						portId = "In",
						nodeId = 19
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 119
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
		[62] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				loopDurationVInput = 99999,
				staticIdVInput = -666885589
			},
			fields = {
				templateId = 501070,
				processingTime = 7.767,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[65] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Cry",
				loopDurationVInput = 99999,
				staticIdVInput = 91627393
			},
			fields = {
				templateId = 501074,
				processingTime = 7.633,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[66] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					864.472,
					164.106,
					-32.098
				},
				rotationVInput = {
					20.283,
					78.515,
					-0.003
				}
			},
			fields = {
				focalDistance = 484,
				fStop = 2.74,
				cameraId = 91676131,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 212,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91627393
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 71
				}
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[72] = {
			kind = 27,
			fields = {
				uid = 306,
				param = {
					name = "CHARACTER_APPEARANCE_NAME_ft04",
					style = 1,
					title = "CHARACTER_APPEARANCE_DESC_ft04",
					pos = {
						1800,
						650,
						0
					}
				}
			},
			flowIn = {
				closeUIFInput = 1,
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 73
					}
				}
			}
		},
		[73] = {
			kind = 4,
			fields = {
				delayTime = 3.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "closeUIFInput",
						nodeId = 72
					}
				}
			}
		},
		[91] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 40
					}
				}
			}
		},
		[92] = {
			kind = 16,
			inputs = {
				slotParamVInput = 501095,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					878.456,
					164.076,
					-26.811
				},
				rotationVInput = {
					0,
					174.122,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -362741025
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		[93] = {
			kind = 19,
			inputs = {
				staticIdVInput = -362741025,
				speedVInput = 0.8,
				targetEulerAngleVInput = {
					0,
					167.3,
					0
				},
				targetPositionVInput = {
					878.588,
					164.108,
					-30.216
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
							inTangent = 0,
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 0,
							time = 0
						},
						{
							outTangent = 0,
							inTangent = 1,
							inWeight = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 1,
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
						nodeId = 94
					}
				}
			}
		},
		[94] = {
			kind = 20,
			inputs = {
				staticIdVInput = -362741025
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 95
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
						nodeId = 62
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 7
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 98
					}
				}
			}
		},
		[98] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					863.866,
					164.335,
					-32.222
				},
				rotationVInput = {
					20.283,
					78.515,
					-0.003
				}
			},
			fields = {
				focalDistance = 484,
				fStop = 2.74,
				cameraId = 91703921,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 212,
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
						nodeId = 99
					}
				}
			}
		},
		[99] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 20,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					864.716,
					164.014,
					-32.049
				},
				rotationVInput = {
					20.283,
					78.515,
					-0.003
				}
			},
			fields = {
				focalDistance = 484,
				fStop = 2.74,
				cameraId = 91703920,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 212,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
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
						nodeId = 20
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 65
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 127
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
		[107] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 99999,
				staticIdVInput = -666885589
			},
			fields = {
				templateId = 501070,
				processingTime = 6.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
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
						nodeId = 21
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 107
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
				playableStateVInput = "Behav_Angry",
				loopDurationVInput = 99999,
				staticIdVInput = 91627393
			},
			fields = {
				templateId = 501074,
				processingTime = 7,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[110] = {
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
						portId = "Stop",
						nodeId = 109
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 111
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 128
					}
				}
			}
		},
		[111] = {
			kind = 5,
			inputs = {
				playableStateVInput = "IdleSpecial",
				loopDurationVInput = 99999,
				staticIdVInput = -666885589
			},
			fields = {
				templateId = 501070,
				processingTime = 6.3,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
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
						portId = "In",
						nodeId = 23
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 111
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 113
					}
				}
			}
		},
		[113] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Cry",
				loopDurationVInput = 99999,
				staticIdVInput = 91627393
			},
			fields = {
				templateId = 501074,
				processingTime = 7.633,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 1.5,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					864.112,
					164.242,
					-32.172
				},
				rotationVInput = {
					8.766,
					76.453,
					-0.003
				}
			},
			fields = {
				focalDistance = 484,
				fStop = 2.74,
				cameraId = 91704032,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 212,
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
						nodeId = 115
					}
				}
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 2.2,
				fovVInput = 25,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					864.112,
					164.242,
					-32.172
				},
				rotationVInput = {
					8.251,
					77.312,
					-0.003
				}
			},
			fields = {
				focalDistance = 484,
				fStop = 2.74,
				cameraId = 91704089,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 212,
				recombineQuality = 0,
				openDof = false
			},
			flowIn = {
				In = 0
			}
		},
		[116] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91627393
			},
			flowIn = {
				In = 0
			}
		},
		[118] = {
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
						nodeId = 72
					}
				}
			}
		},
		[119] = {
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
						nodeId = 126
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 120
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
		[120] = {
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 124
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 121
					}
				}
			}
		},
		[121] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -666885589,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[122] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91627393
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 124
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 123
					}
				}
			}
		},
		[123] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -666885589,
				staticIdVInput = 91627393
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 17,
			inputs = {
				staticIdVInput = -666885589
			},
			fields = {
				entityType = 2
			}
		},
		[126] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 91627393,
				staticIdVInput = -666885589
			},
			flowIn = {
				In = 0
			}
		},
		[127] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -666885589
						},
						watchers = {
							{
								staticId = 2
							},
							{
								staticId = 91627393
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[128] = {
			kind = 86,
			fields = {
				groups = {
					{
						lookAt = {
							staticId = -666885589
						},
						watchers = {
							{
								staticId = 2
							},
							{
								staticId = 91627393
							}
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		}
	}
}
