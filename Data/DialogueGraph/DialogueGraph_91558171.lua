-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91558171.lua

return {
	dialogueId = 91558171,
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
						nodeId = 4
					}
				}
			}
		},
		{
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
						nodeId = 5
					}
				}
			}
		},
		{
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
						nodeId = 145
					}
				}
			}
		},
		{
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
						nodeId = 7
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
					hideMarkShare = true,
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
						nodeId = 1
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
						nodeId = 9
					}
				}
			}
		},
		{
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
						nodeId = 10
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 130
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 128
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527060,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 6.62,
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
						nodeId = 11
					}
				}
			}
		},
		{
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
						nodeId = 126
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527061,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 2.12,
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
						nodeId = 13
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 125
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 6527062
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 265
					}
				}
			}
		},
		{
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
						nodeId = 267
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 88
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 90
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527064,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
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
						nodeId = 18
					}
				}
			}
		},
		[17] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527065,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 2,
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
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
						nodeId = 18
					}
				}
			}
		},
		[18] = {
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
						nodeId = 248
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
						nodeId = 73
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527066,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.62,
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
						nodeId = 57
					}
				}
			}
		},
		[20] = {
			kind = 7,
			fields = {
				dialogueId = 6527067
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
		[21] = {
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
						nodeId = 22
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527069,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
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
				blackScreenIntervalTime = 2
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
				}
			}
		},
		[23] = {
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
						nodeId = 44
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 46
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527070,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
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
						nodeId = 25
					}
				}
			}
		},
		[25] = {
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
				["1"] = {
					{
						portId = "In",
						nodeId = 32
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 34
					}
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6527071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				portCount = 1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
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
						nodeId = 27
					}
				}
			}
		},
		[27] = {
			kind = 12,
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
						nodeId = 29
					}
				}
			}
		},
		[29] = {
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
						nodeId = 30
					}
				}
			}
		},
		[30] = {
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
						nodeId = 31
					}
				}
			}
		},
		[31] = {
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
						nodeId = 0
					}
				}
			}
		},
		[32] = {
			kind = 15,
			inputs = {
				staticIdVInput = -669799096,
				lookAtEntityStaticIdVInput = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 33
					}
				}
			}
		},
		[33] = {
			kind = 5,
			inputs = {
				staticIdVInput = -989505828,
				playableStateVInput = "Talk_Righthand"
			},
			fields = {
				templateId = 990016,
				processingTime = 1.333,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[34] = {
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
						nodeId = 35
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 43
					}
				}
			}
		},
		[35] = {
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
						nodeId = 36
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 42
					}
				}
			}
		},
		[36] = {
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
						nodeId = 37
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		[37] = {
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
						nodeId = 38
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 40
					}
				}
			}
		},
		[38] = {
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
				True = {
					{
						portId = "In",
						nodeId = 39
					}
				}
			}
		},
		[39] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1063.95,
					103.476,
					558.494
				},
				rotationVInput = {
					3.256,
					158.613,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620630
			},
			flowIn = {
				In = 0
			}
		},
		[40] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-391.315,
					166.506,
					1224.231
				},
				rotationVInput = {
					3.256,
					330.653,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620186
			},
			flowIn = {
				In = 0
			}
		},
		[41] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1829.492,
					27.256,
					1444.526
				},
				rotationVInput = {
					3.256,
					123.083,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620052
			},
			flowIn = {
				In = 0
			}
		},
		[42] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-868.394,
					134.056,
					1051.079
				},
				rotationVInput = {
					3.256,
					235.343,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91615092
			},
			flowIn = {
				In = 0
			}
		},
		[43] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					73.3,
					120.963,
					685.059
				},
				rotationVInput = {
					3.288,
					7.71,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91578344
			},
			flowIn = {
				In = 0
			}
		},
		[44] = {
			kind = 15,
			inputs = {
				staticIdVInput = -989505828,
				lookAtEntityStaticIdVInput = -217018811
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
			kind = 5,
			inputs = {
				staticIdVInput = -989505828,
				playableStateVInput = "Talk_Cheeksupport_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 990016,
				processingTime = 1.333,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Talk_Cheeksupport_Start",
					"Talk_Cheeksupport_Loop",
					"Talk_Cheeksupport_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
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
						nodeId = 47
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 55
					}
				}
			}
		},
		[47] = {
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
						nodeId = 48
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 54
					}
				}
			}
		},
		[48] = {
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
						nodeId = 49
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 53
					}
				}
			}
		},
		[49] = {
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
						nodeId = 50
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 52
					}
				}
			}
		},
		[50] = {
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
				True = {
					{
						portId = "In",
						nodeId = 51
					}
				}
			}
		},
		[51] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1064.176,
					103.471,
					557.585
				},
				rotationVInput = {
					3.772,
					20.108,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620629
			},
			flowIn = {
				In = 0
			}
		},
		[52] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-391.216,
					166.501,
					1225.161
				},
				rotationVInput = {
					3.772,
					192.148,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620185
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1829.148,
					27.251,
					1443.656
				},
				rotationVInput = {
					3.772,
					344.578,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91620051
			},
			flowIn = {
				In = 0
			}
		},
		[54] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-869.33,
					134.051,
					1051.091
				},
				rotationVInput = {
					3.772,
					96.838,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91615090
			},
			flowIn = {
				In = 0
			}
		},
		[55] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					73.887,
					120.921,
					685.759
				},
				rotationVInput = {
					1.397,
					225.56,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 14.16,
				cameraId = 91578335
			},
			flowIn = {
				In = 0
			}
		},
		[57] = {
			kind = 7,
			fields = {
				dialogueId = 6527068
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
		[58] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 252
				}
			},
			fields = {
				templateId = 990096,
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
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		[59] = {
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 252
				}
			},
			flowIn = {
				In = 0
			}
		},
		[60] = {
			kind = 4,
			fields = {
				delayTime = 0.4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 61
					}
				}
			}
		},
		[61] = {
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
						nodeId = 62
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		[62] = {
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
						nodeId = 63
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		[63] = {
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
						nodeId = 64
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 68
					}
				}
			}
		},
		[64] = {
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
						nodeId = 65
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		[65] = {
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
				True = {
					{
						portId = "In",
						nodeId = 66
					}
				}
			}
		},
		[66] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1069.05,
					102.23,
					557.87
				},
				positionVInput = {
					-1054.557,
					104.74,
					558.075
				},
				rotationVInput = {
					7.382,
					269.741,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91620628
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-386.16,
					165.24,
					1225.59
				},
				positionVInput = {
					-400.674,
					167.77,
					1223.345
				},
				rotationVInput = {
					7.382,
					81.781,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91620189
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1833.49,
					26,
					1440.7
				},
				positionVInput = {
					-1821.605,
					28.52,
					1449.644
				},
				rotationVInput = {
					7.382,
					234.211,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91620050
			},
			flowIn = {
				In = 0
			}
		},
		[69] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-869.15,
					132.793,
					1050.37
				},
				positionVInput = {
					-866.646,
					135.32,
					1041.841
				},
				rotationVInput = {
					7.382,
					346.471,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91616442
			},
			flowIn = {
				In = 0
			}
		},
		[70] = {
			kind = 3,
			inputs = {
				cameraMovementTypeVInput = 2,
				cameraMovementAngleVInput = 5,
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					77.95,
					119.72,
					682.84
				},
				positionVInput = {
					65.505,
					122.23,
					690.253
				},
				rotationVInput = {
					7.382,
					121.101,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340,
				fStop = 14.08,
				cameraId = 91620660
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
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
		[72] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab"
			},
			valueIn = {
				postionVInput = {
					portId = "Position",
					nodeId = 181
				},
				rotationVInput = {
					portId = "EulerAngles",
					nodeId = 181
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		},
		[73] = {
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
						nodeId = 74
					}
				}
			}
		},
		[74] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1957783664
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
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
			kind = 26,
			inputs = {
				staticIdVInput = -669799096
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
			},
			flowIn = {
				In = 0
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
		[76] = {
			kind = 26,
			inputs = {
				staticIdVInput = -989505828
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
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
		[77] = {
			kind = 26,
			inputs = {
				staticIdVInput = -415407774
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 78
					}
				}
			}
		},
		[78] = {
			kind = 26,
			inputs = {
				staticIdVInput = -24899292
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 79
					}
				}
			}
		},
		[79] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1723206600
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 181
				}
			},
			flowIn = {
				In = 0
			}
		},
		[82] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1957783664
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 83
					}
				}
			}
		},
		[83] = {
			kind = 26,
			inputs = {
				staticIdVInput = -669799096
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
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
		[84] = {
			kind = 26,
			inputs = {
				staticIdVInput = -989505828
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 85
					}
				}
			}
		},
		[85] = {
			kind = 26,
			inputs = {
				staticIdVInput = -415407774
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 86
					}
				}
			}
		},
		[86] = {
			kind = 26,
			inputs = {
				staticIdVInput = -24899292
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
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
		[87] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1723206600
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 180
				}
			},
			flowIn = {
				In = 0
			}
		},
		[88] = {
			kind = 28,
			inputs = {
				staticIdVInput = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 89
					}
				}
			}
		},
		[89] = {
			kind = 28,
			inputs = {
				staticIdVInput = -989505828
			},
			flowIn = {
				In = 0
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
						nodeId = 91
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 103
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
						nodeId = 92
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 101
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
						nodeId = 93
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 99
					}
				}
			}
		},
		[93] = {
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
						nodeId = 94
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[94] = {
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
				True = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[95] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-1067.071,
					104.302,
					560.047
				},
				rotationVInput = {
					9.61,
					110.491,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 96
					}
				}
			}
		},
		[96] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-1066.526,
					105.487,
					561.223
				},
				rotationVInput = {
					25.595,
					120.117,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-388.008,
					167.332,
					1223.124
				},
				rotationVInput = {
					9.61,
					282.531,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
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
				blendTimeVInput = 30,
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-388.384,
					168.517,
					1221.884
				},
				rotationVInput = {
					25.595,
					292.157,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[99] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-1832.935,
					28.082,
					1443.977
				},
				rotationVInput = {
					9.61,
					74.961,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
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
				blendTimeVInput = 30,
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-1833.175,
					29.267,
					1445.25
				},
				rotationVInput = {
					25.595,
					84.587,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[101] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-867.599,
					134.882,
					1054.474
				},
				rotationVInput = {
					9.61,
					187.221,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 91615678
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 102
					}
				}
			}
		},
		[102] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					-866.329,
					136.067,
					1054.214
				},
				rotationVInput = {
					25.595,
					196.847,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 91616364
			},
			flowIn = {
				In = 0
			}
		},
		[103] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					75.157,
					121.822,
					682.234
				},
				rotationVInput = {
					13.219,
					322.448,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 91578345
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
				blendTimeVInput = 30,
				fovVInput = 35,
				cameraMovementAngleVInput = 10,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					80.289,
					119.71,
					680.848
				},
				positionVInput = {
					73.555,
					123.037,
					681.126
				},
				rotationVInput = {
					24.392,
					341.7,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648,
				fStop = 4.57,
				cameraId = 91578348
			},
			flowIn = {
				In = 0
			}
		},
		[105] = {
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
						nodeId = 106
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 197
					}
				}
			}
		},
		[106] = {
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
						nodeId = 107
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 206
					}
				}
			}
		},
		[107] = {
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
						nodeId = 108
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 216
					}
				}
			}
		},
		[108] = {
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
						nodeId = 109
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 226
					}
				}
			}
		},
		[109] = {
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
				True = {
					{
						portId = "In",
						nodeId = 237
					}
				}
			}
		},
		[110] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990096,
				positionVInput = {
					-1059.662,
					101.562,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -156583582
			},
			flowIn = {
				In = 0
			}
		},
		[111] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab",
				postionVInput = {
					-1059.662,
					103,
					558.781
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 112
					}
				}
			}
		},
		[112] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-1068.453,
					104.224,
					557.281
				},
				rotationVInput = {
					0,
					83.27,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -217018811
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 247
					}
				}
			}
		},
		[113] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990096,
				positionVInput = {
					-395.521,
					164.592,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -156583582
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab",
				postionVInput = {
					-395.521,
					166,
					1223.352
				}
			},
			fields = {
				playOne = true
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-387.022,
					167.254,
					1226.056
				},
				rotationVInput = {
					0,
					255.31,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -217018811
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 232
					}
				}
			}
		},
		[116] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990096,
				positionVInput = {
					-1826.17,
					25.341,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -156583582
			},
			flowIn = {
				In = 0
			}
		},
		[117] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab",
				postionVInput = {
					-1826.17,
					26.8,
					1447.252
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 118
					}
				}
			}
		},
		[118] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-1832.452,
					28.004,
					1440.922
				},
				rotationVInput = {
					0,
					47.74,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -217018811
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 221
					}
				}
			}
		},
		[119] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990096,
				positionVInput = {
					-867.13,
					132.141,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -156583582
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab",
				postionVInput = {
					-867.13,
					134,
					1046.972
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 121
					}
				}
			}
		},
		[121] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					-870.609,
					134.804,
					1055.184
				},
				rotationVInput = {
					0,
					160,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -217018811
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 211
					}
				}
			}
		},
		[123] = {
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab",
				postionVInput = {
					69.31,
					120,
					688.11
				},
				rotationVInput = {
					0,
					300.031,
					0
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 124
					}
				}
			}
		},
		[124] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5120159,
				positionVInput = {
					77.784,
					121.714,
					683.7
				},
				rotationVInput = {
					0,
					294.63,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -217018811
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 196
					}
				}
			}
		},
		[125] = {
			kind = 7,
			fields = {
				dialogueId = 6527063
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 266
					}
				}
			}
		},
		[126] = {
			kind = 28,
			inputs = {
				staticIdVInput = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 127
					}
				}
			}
		},
		[127] = {
			kind = 5,
			inputs = {
				staticIdVInput = -669799096,
				playableStateVInput = "Emotion_Confused_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 990010,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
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
		[128] = {
			kind = 28,
			inputs = {
				staticIdVInput = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 129
					}
				}
			}
		},
		[129] = {
			kind = 5,
			inputs = {
				staticIdVInput = -989505828,
				playableStateVInput = "Emotion_Firm_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 990016,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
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
		[130] = {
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
						nodeId = 131
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		},
		[131] = {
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
						nodeId = 132
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 141
					}
				}
			}
		},
		[132] = {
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
						nodeId = 133
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 139
					}
				}
			}
		},
		[133] = {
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
						nodeId = 134
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 137
					}
				}
			}
		},
		[134] = {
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
				True = {
					{
						portId = "In",
						nodeId = 135
					}
				}
			}
		},
		[135] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1060.785,
					103.415,
					558.367
				},
				rotationVInput = {
					359.991,
					264.324,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 14.08,
				cameraId = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 136
					}
				}
			}
		},
		[136] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1060.8,
					103.46,
					558.502
				},
				rotationVInput = {
					2.053,
					262.605,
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
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-394.466,
					166.445,
					1223.918
				},
				rotationVInput = {
					359.991,
					76.364,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 14.08,
				cameraId = 91620181
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 138
					}
				}
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-394.433,
					166.49,
					1223.786
				},
				rotationVInput = {
					2.053,
					74.645,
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
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1826.843,
					27.195,
					1446.262
				},
				rotationVInput = {
					359.991,
					228.794,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 14.08,
				cameraId = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[140] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-1826.933,
					27.24,
					1446.363
				},
				rotationVInput = {
					2.053,
					227.075,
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
				cameraId = 0
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-867.791,
					133.995,
					1047.97
				},
				rotationVInput = {
					359.991,
					341.054,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 14.08,
				cameraId = 91615205
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 142
					}
				}
			}
		},
		[142] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-867.663,
					134.04,
					1048.015
				},
				rotationVInput = {
					2.053,
					339.335,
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
				cameraId = 91615210
			},
			flowIn = {
				In = 0
			}
		},
		[143] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					70.887,
					120.88,
					686.859
				},
				rotationVInput = {
					1.741,
					120.193,
					0
				}
			},
			fields = {
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 14.08,
				cameraId = 91578330
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[144] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					70.809,
					120.935,
					686.715
				},
				rotationVInput = {
					1.913,
					116.927,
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
				cameraId = 91578331
			},
			flowIn = {
				In = 0
			}
		},
		[145] = {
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
						nodeId = 146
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
		[146] = {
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
						nodeId = 147
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 168
					}
				}
			}
		},
		[147] = {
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
						nodeId = 148
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 162
					}
				}
			}
		},
		[148] = {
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
						nodeId = 149
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 156
					}
				}
			}
		},
		[149] = {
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
				True = {
					{
						portId = "In",
						nodeId = 150
					}
				}
			}
		},
		[150] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1062.811,
					102.213,
					558.122
				},
				rotationVInput = {
					0,
					265.62,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1957783664
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[151] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1062.368,
					101.82,
					554.837
				},
				rotationVInput = {
					0,
					290.833,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1723206600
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
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1063.621,
					102.213,
					558.759
				},
				rotationVInput = {
					0,
					232.686,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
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
				slotParamVInput = 990024,
				positionVInput = {
					-1063.685,
					102.213,
					559.36
				},
				rotationVInput = {
					0,
					217.8,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
				slotParamVInput = 990010,
				positionVInput = {
					-1063.433,
					102.213,
					557.595
				},
				rotationVInput = {
					0,
					305.214,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
				slotParamVInput = 990011,
				positionVInput = {
					-1063.129,
					102.413,
					556.619
				},
				rotationVInput = {
					0,
					321.959,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			}
		},
		[156] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-392.494,
					165.243,
					1224.441
				},
				rotationVInput = {
					0,
					77.66,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1957783664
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-393.388,
					164.85,
					1227.633
				},
				rotationVInput = {
					0,
					102.873,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1723206600
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 158
					}
				}
			}
		},
		[158] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-391.603,
					165.243,
					1223.922
				},
				rotationVInput = {
					0,
					44.726,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[159] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-391.457,
					165.243,
					1223.336
				},
				rotationVInput = {
					0,
					29.84,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-391.951,
					165.243,
					1225.049
				},
				rotationVInput = {
					0,
					117.254,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
				slotParamVInput = 990011,
				positionVInput = {
					-392.387,
					165.243,
					1225.973
				},
				rotationVInput = {
					0,
					133.999,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			}
		},
		[162] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1828.349,
					25.993,
					1444.886
				},
				rotationVInput = {
					0,
					230.09,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1957783664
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
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-1826.079,
					25.6,
					1442.47
				},
				rotationVInput = {
					0,
					255.303,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1723206600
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
				slotParamVInput = 990016,
				positionVInput = {
					-1829.379,
					25.993,
					1444.934
				},
				rotationVInput = {
					0,
					197.156,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990024,
				positionVInput = {
					-1829.78,
					25.993,
					1445.386
				},
				rotationVInput = {
					0,
					182.27,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 166
					}
				}
			}
		},
		[166] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1828.549,
					25.993,
					1444.095
				},
				rotationVInput = {
					0,
					269.685,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 167
					}
				}
			}
		},
		[167] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-1827.735,
					26.002,
					1443.478
				},
				rotationVInput = {
					0,
					286.429,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			}
		},
		[168] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-868.495,
					132.793,
					1049.885
				},
				rotationVInput = {
					0,
					342.35,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1957783664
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
				virtualEntityTypeVInput = 3,
				positionVInput = {
					-871.59,
					132.4,
					1048.7
				},
				rotationVInput = {
					0,
					7.563,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1723206600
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
				slotParamVInput = 990016,
				positionVInput = {
					-868.06,
					132.793,
					1050.82
				},
				rotationVInput = {
					0,
					309.416,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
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
				slotParamVInput = 990024,
				positionVInput = {
					-867.49,
					132.793,
					1051.02
				},
				rotationVInput = {
					0,
					294.53,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -415407774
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
				slotParamVInput = 990010,
				positionVInput = {
					-869.15,
					132.793,
					1050.37
				},
				rotationVInput = {
					0,
					21.944,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990011,
				positionVInput = {
					-870.03,
					132.794,
					1049.85
				},
				rotationVInput = {
					0,
					38.689,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			}
		},
		[174] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					72.564,
					119.71,
					685.959
				},
				rotationVInput = {
					0,
					119.725,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1957783664
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 175
					}
				}
			}
		},
		[175] = {
			kind = 16,
			inputs = {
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
				ignoreGravity = false,
				entityId = -1723206600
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
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					72.89,
					119.713,
					684.95
				},
				rotationVInput = {
					0,
					84.316,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -989505828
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
				ignoreGravity = false,
				entityId = -415407774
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
				slotParamVInput = 990010,
				positionVInput = {
					73.33,
					119.713,
					686.04
				},
				rotationVInput = {
					0,
					156.931,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -669799096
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
				slotParamVInput = 990011,
				positionVInput = {
					73.58,
					119.713,
					687.03
				},
				rotationVInput = {
					0,
					173.133,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -24899292
			},
			flowIn = {
				In = 0
			}
		},
		[180] = {
			kind = 17,
			inputs = {
				staticIdVInput = -16246145
			},
			fields = {
				entityType = 2
			}
		},
		[181] = {
			kind = 17,
			inputs = {
				staticIdVInput = -217018811
			},
			fields = {
				entityType = 2
			}
		},
		[184] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 185
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 186
					}
				}
			}
		},
		[185] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 189
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 188
					}
				}
			}
		},
		[186] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990096,
				positionVInput = {
					69.31,
					118.87,
					688.11
				},
				rotationVInput = {
					0,
					126.346,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -156583582
			},
			flowIn = {
				In = 0
			}
		},
		[188] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990101,
				positionVInput = {
					69.31,
					118.97,
					688.11
				},
				rotationVInput = {
					0,
					126.346,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1842649972
			},
			flowIn = {
				In = 0
			}
		},
		[189] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 191
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 190
					}
				}
			}
		},
		[190] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990100,
				positionVInput = {
					69.31,
					119.07,
					688.11
				},
				rotationVInput = {
					0,
					126.346,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -757989253
			},
			flowIn = {
				In = 0
			}
		},
		[191] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 194
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 192
					}
				}
			}
		},
		[192] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990099,
				positionVInput = {
					69.31,
					119.17,
					688.11
				},
				rotationVInput = {
					0,
					126.346,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -782244476
			},
			flowIn = {
				In = 0
			}
		},
		[194] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990092,
				positionVInput = {
					69.31,
					119.37,
					688.11
				},
				rotationVInput = {
					0,
					126.346,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -334949916
			},
			flowIn = {
				In = 0
			}
		},
		[196] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990097,
				positionVInput = {
					69.31,
					118.87,
					688.11
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -16246145
			},
			flowIn = {
				In = 0
			}
		},
		[197] = {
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
						nodeId = 184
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
		[206] = {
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
						nodeId = 207
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 120
					}
				}
			}
		},
		[207] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 208
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 119
					}
				}
			}
		},
		[208] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 209
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 212
					}
				}
			}
		},
		[209] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 210
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 213
					}
				}
			}
		},
		[210] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 215
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 214
					}
				}
			}
		},
		[211] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990097,
				positionVInput = {
					-867.13,
					132.141,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -16246145
			},
			flowIn = {
				In = 0
			}
		},
		[212] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990101,
				positionVInput = {
					-867.13,
					132.242,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1842649972
			},
			flowIn = {
				In = 0
			}
		},
		[213] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990100,
				positionVInput = {
					-867.13,
					132.342,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -757989253
			},
			flowIn = {
				In = 0
			}
		},
		[214] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990099,
				positionVInput = {
					-867.13,
					132.441,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -782244476
			},
			flowIn = {
				In = 0
			}
		},
		[215] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990092,
				positionVInput = {
					-867.13,
					132.542,
					1046.972
				},
				rotationVInput = {
					0,
					341.433,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -334949916
			},
			flowIn = {
				In = 0
			}
		},
		[216] = {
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
						nodeId = 217
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 117
					}
				}
			}
		},
		[217] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 218
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 116
					}
				}
			}
		},
		[218] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 219
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 224
					}
				}
			}
		},
		[219] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 220
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 225
					}
				}
			}
		},
		[220] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 222
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 223
					}
				}
			}
		},
		[221] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990097,
				positionVInput = {
					-1826.17,
					25.341,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -16246145
			},
			flowIn = {
				In = 0
			}
		},
		[222] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990092,
				positionVInput = {
					-1826.17,
					25.741,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -334949916
			},
			flowIn = {
				In = 0
			}
		},
		[223] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990099,
				positionVInput = {
					-1826.17,
					25.641,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -782244476
			},
			flowIn = {
				In = 0
			}
		},
		[224] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990101,
				positionVInput = {
					-1826.17,
					25.441,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1842649972
			},
			flowIn = {
				In = 0
			}
		},
		[225] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990100,
				positionVInput = {
					-1826.17,
					25.541,
					1447.252
				},
				rotationVInput = {
					0,
					229.173,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -757989253
			},
			flowIn = {
				In = 0
			}
		},
		[226] = {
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
						nodeId = 227
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[227] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 228
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 113
					}
				}
			}
		},
		[228] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 229
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 236
					}
				}
			}
		},
		[229] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 230
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 235
					}
				}
			}
		},
		[230] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 233
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 234
					}
				}
			}
		},
		[232] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990097,
				positionVInput = {
					-395.521,
					164.591,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -16246145
			},
			flowIn = {
				In = 0
			}
		},
		[233] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990092,
				positionVInput = {
					-395.521,
					164.992,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -334949916
			},
			flowIn = {
				In = 0
			}
		},
		[234] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990099,
				positionVInput = {
					-395.521,
					164.891,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -782244476
			},
			flowIn = {
				In = 0
			}
		},
		[235] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990100,
				positionVInput = {
					-395.521,
					164.792,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -757989253
			},
			flowIn = {
				In = 0
			}
		},
		[236] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990101,
				positionVInput = {
					-395.521,
					164.691,
					1223.352
				},
				rotationVInput = {
					0,
					76.743,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1842649972
			},
			flowIn = {
				In = 0
			}
		},
		[237] = {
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
						nodeId = 238
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 111
					}
				}
			}
		},
		[238] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 239
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 110
					}
				}
			}
		},
		[239] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 240
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 242
					}
				}
			}
		},
		[240] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 241
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 244
					}
				}
			}
		},
		[241] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 246
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 245
					}
				}
			}
		},
		[242] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990101,
				positionVInput = {
					-1059.662,
					101.661,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -1842649972
			},
			flowIn = {
				In = 0
			}
		},
		[244] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990100,
				positionVInput = {
					-1059.662,
					101.761,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -757989253
			},
			flowIn = {
				In = 0
			}
		},
		[245] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990099,
				positionVInput = {
					-1059.662,
					101.862,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -782244476
			},
			flowIn = {
				In = 0
			}
		},
		[246] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990092,
				positionVInput = {
					-1059.662,
					101.962,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -334949916
			},
			flowIn = {
				In = 0
			}
		},
		[247] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990097,
				positionVInput = {
					-1059.662,
					101.561,
					558.781
				},
				rotationVInput = {
					0,
					264.703,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -16246145
			},
			flowIn = {
				In = 0
			}
		},
		[248] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524008
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 249
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 58
					}
				}
			}
		},
		[249] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524009
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 250
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 253
					}
				}
			}
		},
		[250] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524010
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 251
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 257
					}
				}
			}
		},
		[251] = {
			kind = 51,
			inputs = {
				triggerIdVInput = 6524011
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 263
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 259
					}
				}
			}
		},
		[252] = {
			kind = 17,
			inputs = {
				staticIdVInput = -156583582
			},
			fields = {
				entityType = 2
			}
		},
		[253] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 255
				}
			},
			fields = {
				templateId = 990096,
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
						portId = "In",
						nodeId = 254
					}
				}
			}
		},
		[254] = {
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 255
				}
			},
			flowIn = {
				In = 0
			}
		},
		[255] = {
			kind = 17,
			inputs = {
				staticIdVInput = -1842649972
			},
			fields = {
				entityType = 2
			}
		},
		[256] = {
			kind = 17,
			inputs = {
				staticIdVInput = -757989253
			},
			fields = {
				entityType = 2
			}
		},
		[257] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 256
				}
			},
			fields = {
				templateId = 990096,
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
						portId = "In",
						nodeId = 258
					}
				}
			}
		},
		[258] = {
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 256
				}
			},
			flowIn = {
				In = 0
			}
		},
		[259] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 261
				}
			},
			fields = {
				templateId = 990096,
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
						portId = "In",
						nodeId = 260
					}
				}
			}
		},
		[260] = {
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 261
				}
			},
			flowIn = {
				In = 0
			}
		},
		[261] = {
			kind = 17,
			inputs = {
				staticIdVInput = -782244476
			},
			fields = {
				entityType = 2
			}
		},
		[262] = {
			kind = 17,
			inputs = {
				staticIdVInput = -334949916
			},
			fields = {
				entityType = 2
			}
		},
		[263] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 262
				}
			},
			fields = {
				templateId = 990096,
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
						portId = "In",
						nodeId = 264
					}
				}
			}
		},
		[264] = {
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 262
				}
			},
			flowIn = {
				In = 0
			}
		},
		[265] = {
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
						nodeId = 14
					}
				}
			}
		},
		[266] = {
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
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[267] = {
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
						nodeId = 82
					}
				}
			}
		}
	}
}
