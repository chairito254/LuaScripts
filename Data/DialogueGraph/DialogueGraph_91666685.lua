-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91666685.lua

return {
	schema = 1,
	startNodeId = 43,
	dialogueId = 91666685,
	nodes = {
		[2] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528048,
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
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 5.88,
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
						portId = "In",
						nodeId = 74
					}
				}
			}
		},
		[3] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528049,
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
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 0,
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
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		[4] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528050,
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
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4.38,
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
						portId = "In",
						nodeId = 78
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528051,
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
				npcStaticId = -1,
				npcId = 990016,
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
						portId = "In",
						nodeId = 72
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528052,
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
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 8.75,
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				chatType = 3,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				anim = "Story_Give_Start",
				animCfg = {
					"Story_Give_Start",
					"Story_Give_Loop",
					"Story_Give_End",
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
						nodeId = 85
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528053,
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
				npcStaticId = -1,
				npcId = 0,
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
						portId = "In",
						nodeId = 8
					}
				}
			}
		},
		[8] = {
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
		[27] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 28
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 33
					}
				}
			}
		},
		[28] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 29
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[29] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 30
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[30] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 31
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 167
					}
				}
			}
		},
		[31] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 32
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 175
					}
				}
			}
		},
		[32] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003105
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						portId = "In",
						nodeId = 183
					}
				}
			}
		},
		[33] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					72.271,
					119.726,
					686.106
				},
				rotationVInput = {
					0,
					132.896,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					73.26,
					119.439,
					688.476
				},
				rotationVInput = {
					0,
					154.877,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					72.31,
					119.713,
					685.16
				},
				rotationVInput = {
					0,
					84.316,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					72.63,
					119.713,
					684.4
				},
				rotationVInput = {
					0,
					69.608,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					72.93,
					119.713,
					686.28
				},
				rotationVInput = {
					0,
					166.143,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[39] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					80.8,
					119.713,
					681.716
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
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
		[42] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[43] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 44
					}
				}
			}
		},
		[44] = {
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
						nodeId = 46
					}
				}
			}
		},
		[46] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					enhanceAmbientIntensity = true,
					toplogoComList = {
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
						petChat = true,
						npc = true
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
						nodeId = 47
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[47] = {
			kind = 12,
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
						nodeId = 42
					}
				}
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
						nodeId = 50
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
						nodeId = 99
					}
				}
			}
		},
		[50] = {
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
						nodeId = 51
					}
				}
			}
		},
		[51] = {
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
						nodeId = 2
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 53
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 55
					}
				}
			}
		},
		[53] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -1957783664
			},
			flowIn = {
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
		[55] = {
			kind = 5,
			inputs = {
				staticIdVInput = -669799096,
				playableStateVInput = "Talk_Righthand"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 990010,
				processingTime = 2,
				playAniType = 1
			},
			flowIn = {
				In = 0
			}
		},
		[66] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					72.604,
					119.713,
					685.849
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					70.793,
					121.384,
					687.2
				},
				rotationVInput = {
					14.803,
					127.803,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 91676442,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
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
					75.443,
					120.603,
					684.268
				},
				positionVInput = {
					67.035,
					122.005,
					689.42
				},
				rotationVInput = {
					7.382,
					121.447,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91676294,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[72] = {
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
						nodeId = 97
					}
				}
			}
		},
		[73] = {
			kind = 15,
			inputs = {
				staticIdVInput = -669799096,
				lookAtEntityStaticIdVInput = -1957783664
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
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
						nodeId = 3
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 75
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 80
					}
				}
			}
		},
		[75] = {
			kind = 5,
			inputs = {
				staticIdVInput = -989505828,
				playStartLoopEndVInput = true,
				playableStateVInput = "PointTo_Start"
			},
			fields = {
				isLooping = false,
				entityType = 2,
				templateId = 990016,
				processingTime = 1,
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
						nodeId = 4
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
						portId = "Stop",
						nodeId = 75
					}
				}
			}
		},
		[77] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1957783664,
				playStartLoopEndVInput = true,
				playableStateVInput = "Emotion_Confused_Start"
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 1,
				playAniType = 1,
				aniStateList = {
					"Emotion_Confused_Start",
					"Emotion_Confused_Loop",
					"Emotion_Confused_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[78] = {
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
						nodeId = 5
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 79
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 93
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		[79] = {
			kind = 26,
			inputs = {
				staticIdVInput = -989505828
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 81
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 96
					}
				}
			}
		},
		[80] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -217018811
			},
			flowIn = {
				In = 0
			}
		},
		[81] = {
			kind = 17,
			inputs = {
				staticIdVInput = -1957783664
			},
			fields = {
				entityType = 2
			}
		},
		[83] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1957783664
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 84
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 86
					}
				}
			}
		},
		[84] = {
			kind = 17,
			inputs = {
				staticIdVInput = -989505828
			},
			fields = {
				entityType = 2
			}
		},
		[85] = {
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
						nodeId = 83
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
		[86] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1957783664,
				loopDurationVInput = 1,
				playStartLoopEndVInput = true,
				playableStateVInput = "Daily_Accept_Invite_Start"
			},
			fields = {
				isLooping = false,
				entityType = 0,
				templateId = 303,
				processingTime = 1,
				playAniType = 1,
				aniStateList = {
					"Daily_Accept_Invite_Start",
					"Daily_Accept_Invite_Loop",
					"Daily_Accept_Invite_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[87] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000100
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 88
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 66
					}
				}
			}
		},
		[88] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 89
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 150
					}
				}
			}
		},
		[89] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 90
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 158
					}
				}
			}
		},
		[90] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 91
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 166
					}
				}
			}
		},
		[91] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003104
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 92
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 174
					}
				}
			}
		},
		[92] = {
			kind = 25,
			fields = {
				condition = {
					"SCENE_ID",
					nil,
					nil,
					"=",
					3003105
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						portId = "In",
						nodeId = 182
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
						portId = "In",
						nodeId = 87
					}
				}
			}
		},
		[94] = {
			kind = 26,
			inputs = {
				staticIdVInput = -415407774
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 95
				}
			},
			flowIn = {
				In = 0
			}
		},
		[95] = {
			kind = 17,
			inputs = {
				staticIdVInput = -1957783664
			},
			fields = {
				entityType = 2
			}
		},
		[96] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -1957783664
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -1957783664
			},
			flowIn = {
				In = 0
			}
		},
		[98] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -1957783664
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
			kind = 66,
			inputs = {
				resetOnFinishVInput = true,
				durationVInput = 0.5
			},
			fields = {
				staticIdList = {
					91561451,
					91561709,
					91580311,
					91580313,
					91580499,
					91580501,
					91580549,
					91580551,
					91581245,
					91581247,
					91667790,
					91667792,
					91561713,
					91580317,
					91580505,
					91580555,
					91581251,
					91667786
				}
			},
			flowIn = {
				In = 0
			}
		},
		[150] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-868.499,
					132.803,
					1049.988
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-868.188,
					134.474,
					1047.749
				},
				rotationVInput = {
					14.803,
					353.173,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-868.448,
					132.816,
					1049.57
				},
				rotationVInput = {
					0,
					358.266,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 152
					}
				}
			}
		},
		[152] = {
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-870.83,
					132.529,
					1048.609
				},
				rotationVInput = {
					0,
					20.247,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 153
					}
				}
			}
		},
		[153] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-867.802,
					132.803,
					1050.263
				},
				rotationVInput = {
					0,
					309.686,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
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
		[154] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-867.486,
					132.803,
					1051.024
				},
				rotationVInput = {
					0,
					294.978,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 155
					}
				}
			}
		},
		[155] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-869.035,
					132.803,
					1049.917
				},
				rotationVInput = {
					0,
					31.513,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 156
					}
				}
			}
		},
		[156] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-871.316,
					132.803,
					1058.724
				},
				rotationVInput = {
					0,
					225.37,
					0
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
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
					-869.369,
					133.693,
					1053.119
				},
				positionVInput = {
					-867.128,
					135.095,
					1043.516
				},
				rotationVInput = {
					7.382,
					346.817,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[158] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1828.442,
					26.003,
					1444.843
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-1826.488,
					27.674,
					1445.978
				},
				rotationVInput = {
					14.803,
					240.913,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[159] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1828.075,
					26.016,
					1445.049
				},
				rotationVInput = {
					0,
					246.006,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 160
					}
				}
			}
		},
		[160] = {
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1826.283,
					25.729,
					1443.208
				},
				rotationVInput = {
					0,
					267.987,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 161
					}
				}
			}
		},
		[161] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1828.96,
					26.003,
					1445.384
				},
				rotationVInput = {
					0,
					197.426,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 162
					}
				}
			}
		},
		[162] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-1829.785,
					26.003,
					1445.387
				},
				rotationVInput = {
					0,
					182.718,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 163
					}
				}
			}
		},
		[163] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1828.174,
					26.003,
					1444.374
				},
				rotationVInput = {
					0,
					279.253,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 164
					}
				}
			}
		},
		[164] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-1835.46,
					26.003,
					1438.927
				},
				rotationVInput = {
					0,
					113.11,
					0
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 165
					}
				}
			}
		},
		[165] = {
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
					-1831.01,
					26.893,
					1442.852
				},
				positionVInput = {
					-1822.972,
					28.295,
					1448.563
				},
				rotationVInput = {
					7.382,
					234.557,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[166] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-392.392,
					165.253,
					1224.436
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-394.649,
					166.924,
					1224.334
				},
				rotationVInput = {
					14.803,
					88.483,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[167] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-392.812,
					165.266,
					1224.423
				},
				rotationVInput = {
					0,
					93.576,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-393.549,
					164.979,
					1226.884
				},
				rotationVInput = {
					0,
					115.557,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-392.182,
					165.253,
					1223.717
				},
				rotationVInput = {
					0,
					44.996,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-391.453,
					165.253,
					1223.332
				},
				rotationVInput = {
					0,
					30.288,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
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
		[171] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-392.412,
					165.253,
					1224.976
				},
				rotationVInput = {
					0,
					126.823,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-383.432,
					165.253,
					1226.432
				},
				rotationVInput = {
					0,
					320.68,
					0
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 173
					}
				}
			}
		},
		[173] = {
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
					-389.194,
					166.143,
					1225.012
				},
				positionVInput = {
					-398.962,
					167.545,
					1223.67
				},
				rotationVInput = {
					7.382,
					82.127,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[174] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1062.911,
					102.223,
					558.141
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					-1060.662,
					103.894,
					557.93
				},
				rotationVInput = {
					14.803,
					276.443,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[175] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1062.493,
					102.236,
					558.095
				},
				rotationVInput = {
					0,
					281.536,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 176
					}
				}
			}
		},
		[176] = {
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1062.105,
					101.949,
					555.556
				},
				rotationVInput = {
					0,
					303.517,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 177
					}
				}
			}
		},
		[177] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1063.019,
					102.223,
					558.882
				},
				rotationVInput = {
					0,
					232.956,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 178
					}
				}
			}
		},
		[178] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-1063.688,
					102.223,
					559.365
				},
				rotationVInput = {
					0,
					218.248,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 179
					}
				}
			}
		},
		[179] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1062.966,
					102.223,
					557.603
				},
				rotationVInput = {
					0,
					314.783,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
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
		},
		[180] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-1072.061,
					102.223,
					557.405
				},
				rotationVInput = {
					0,
					148.64,
					0
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
			},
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
					-1066.158,
					103.113,
					558.013
				},
				positionVInput = {
					-1056.298,
					104.515,
					557.99
				},
				rotationVInput = {
					7.382,
					270.087,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[182] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 2,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					887.558,
					102.362,
					210.258
				},
				cameraMovementVectorVInput = {
					0,
					0,
					-1
				},
				positionVInput = {
					885.462,
					104.033,
					209.415
				},
				rotationVInput = {
					14.803,
					69.161,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 180,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[183] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					887.166,
					102.375,
					210.107
				},
				rotationVInput = {
					0,
					74.254,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 184
					}
				}
			}
		},
		[184] = {
			kind = 16,
			inputs = {
				defaultHideVInput = true,
				virtualEntityTypeVInput = 3,
				positionVInput = {
					885.656,
					102.088,
					212.186
				},
				rotationVInput = {
					0,
					96.235,
					0
				}
			},
			fields = {
				entityId = -1723206600,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 185
					}
				}
			}
		},
		[185] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					887.994,
					102.362,
					209.649
				},
				rotationVInput = {
					0,
					25.674,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 186
					}
				}
			}
		},
		[186] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					888.809,
					102.362,
					209.527
				},
				rotationVInput = {
					0,
					10.966,
					0
				}
			},
			fields = {
				entityId = -415407774,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 187
					}
				}
			}
		},
		[187] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					887.36,
					102.362,
					210.761
				},
				rotationVInput = {
					0,
					107.501,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 188
					}
				}
			}
		},
		[188] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					895.353,
					102.362,
					215.106
				},
				rotationVInput = {
					0,
					301.358,
					0
				}
			},
			fields = {
				entityId = -217018811,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 189
					}
				}
			}
		},
		[189] = {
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
					890.386,
					103.252,
					211.86
				},
				positionVInput = {
					881.611,
					104.654,
					207.361
				},
				rotationVInput = {
					7.382,
					62.805,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		}
	}
}
