-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91690600.lua

return {
	startNodeId = 12,
	dialogueId = 91690600,
	schema = 1,
	nodes = {
		[2] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528067,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		[3] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528068,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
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
				}
			}
		},
		[4] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528069,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 11.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 74,
						portId = "In"
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528070,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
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
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6528071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 2.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show"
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
				}
			}
		},
		[7] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		[8] = {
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
						nodeId = 9,
						portId = "End"
					}
				}
			}
		},
		[9] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[11] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[12] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		[13] = {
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
						nodeId = 14,
						portId = "In"
					}
				}
			}
		},
		[14] = {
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
						nodeId = 11,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 17,
						portId = "In"
					}
				}
			}
		},
		[17] = {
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
						nodeId = 29,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		[18] = {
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
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		[19] = {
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
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		[20] = {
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
						nodeId = 2,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 21,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		[21] = {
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
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		[22] = {
			kind = 15,
			inputs = {
				staticIdVInput = -669799096,
				lookAtEntityStaticIdVInput = -217018811
			},
			flowIn = {
				In = 0
			}
		},
		[23] = {
			kind = 5,
			inputs = {
				staticIdVInput = -669799096,
				playableStateVInput = "Emotion_Applaud_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 990010,
				processingTime = 1.333,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Emotion_Applaud_Start",
					"Emotion_Applaud_Loop",
					"Emotion_Applaud_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[27] = {
			kind = 5,
			inputs = {
				staticIdVInput = -669799096,
				playableStateVInput = "Talk_Cheeksupport_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 990010,
				processingTime = 0.767,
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
		[29] = {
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
						nodeId = 30,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 60,
						portId = "In"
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
					3000101
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 31,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 132,
						portId = "In"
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
					3000102
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 32,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 139,
						portId = "In"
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
					3000103
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 33,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 146,
						portId = "In"
					}
				}
			}
		},
		[33] = {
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
						nodeId = 34,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 153,
						portId = "In"
					}
				}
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
					3003105
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				True = {
					{
						nodeId = 160,
						portId = "In"
					}
				}
			}
		},
		[60] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					72.311,
					119.98,
					685.63
				},
				rotationVInput = {
					0,
					132.896,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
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
		[61] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		[62] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					72.89,
					119.984,
					684.95
				},
				rotationVInput = {
					0,
					84.316,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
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
		[63] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					73.33,
					119.985,
					686.04
				},
				rotationVInput = {
					0,
					156.931,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[64] = {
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
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		[65] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					65.182,
					120.956,
					686.545
				},
				rotationVInput = {
					352.931,
					106.924,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 91700765,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		[66] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					65.101,
					121.247,
					686.577
				},
				rotationVInput = {
					329.554,
					105.033,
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
				cameraId = 91700766,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[67] = {
			kind = 66,
			inputs = {
				durationVInput = 0.5,
				resetOnFinishVInput = true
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
					91667792
				}
			},
			flowIn = {
				In = 0
			}
		},
		[68] = {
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
						nodeId = 69,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[69] = {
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
						nodeId = 70,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		[70] = {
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
						nodeId = 71,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[71] = {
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
						nodeId = 72,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 106,
						portId = "In"
					}
				}
			}
		},
		[72] = {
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
						nodeId = 73,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 115,
						portId = "In"
					}
				}
			}
		},
		[73] = {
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
						nodeId = 124,
						portId = "In"
					}
				}
			}
		},
		[74] = {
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
						nodeId = 68,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		[75] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				positionVInput = {
					73.249,
					121.161,
					684.876
				},
				rotationVInput = {
					1.01,
					10.323,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 91700854,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[77] = {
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
						nodeId = 3,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 23,
						portId = "Stop"
					}
				}
			}
		},
		[78] = {
			kind = 15,
			inputs = {
				staticIdVInput = -669799096,
				lookAtEntityStaticIdVInput = -217018811
			},
			flowIn = {
				In = 0
			}
		},
		[79] = {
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
						nodeId = 80,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		[80] = {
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
						nodeId = 81,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		[81] = {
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
						nodeId = 82,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 96,
						portId = "In"
					}
				}
			}
		},
		[82] = {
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
						nodeId = 83,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 105,
						portId = "In"
					}
				}
			}
		},
		[83] = {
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
						nodeId = 84,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[84] = {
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
						nodeId = 123,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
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
					0.5
				},
				positionVInput = {
					73.969,
					121.054,
					682.487
				},
				rotationVInput = {
					358.088,
					128.41,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 91700865,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[86] = {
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		[87] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-329.403,
					13.09,
					1480.145
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					-867.066,
					134.144,
					1053.321
				},
				rotationVInput = {
					358.088,
					353.78,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 91701918,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[88] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					-329.403,
					13.09,
					1480.145
				},
				positionVInput = {
					-868.26,
					134.251,
					1051.13
				},
				rotationVInput = {
					1.01,
					235.693,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[96] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-2430.757,
					-93.71,
					1780.814
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					-1832.07,
					27.344,
					1444.906
				},
				rotationVInput = {
					358.088,
					241.52,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					-2430.757,
					-93.71,
					1780.814
				},
				positionVInput = {
					-1829.59,
					27.451,
					1444.631
				},
				rotationVInput = {
					1.01,
					123.433,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[105] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-13.97,
					45.54,
					647.845
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					-389.205,
					166.594,
					1222.701
				},
				rotationVInput = {
					358.088,
					89.09,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					-13.97,
					45.54,
					647.845
				},
				positionVInput = {
					-391.276,
					166.701,
					1224.092
				},
				rotationVInput = {
					1.01,
					331.003,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1357.84,
					-17.49,
					1181.582
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					-1065.827,
					103.564,
					560.301
				},
				rotationVInput = {
					358.088,
					277.05,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					-1357.84,
					-17.49,
					1181.582
				},
				positionVInput = {
					-1063.968,
					103.671,
					558.636
				},
				rotationVInput = {
					1.01,
					158.963,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[123] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					1435.446,
					-17.351,
					-208.645
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.5
				},
				positionVInput = {
					891.139,
					103.703,
					209.675
				},
				rotationVInput = {
					358.088,
					69.768,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 300,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				cameraMovementAngleVInput = 1,
				fovVInput = 35,
				cameraMovementTypeVInput = 3,
				cameraMovementTimeVInput = 10,
				cameraMovementAxisVInput = {
					1,
					0,
					0
				},
				cameraMovementCenterVInput = {
					1435.446,
					-17.351,
					-208.645
				},
				positionVInput = {
					888.724,
					103.81,
					210.303
				},
				rotationVInput = {
					1.01,
					311.681,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 135,
				fStop = 15,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[132] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-868.137,
					133.07,
					1049.933
				},
				rotationVInput = {
					0,
					358.266,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 133,
						portId = "In"
					}
				}
			}
		},
		[133] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 134,
						portId = "In"
					}
				}
			}
		},
		[134] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-868.06,
					133.074,
					1050.823
				},
				rotationVInput = {
					0,
					309.686,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[135] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-869.145,
					133.075,
					1050.37
				},
				rotationVInput = {
					0,
					22.301,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 136,
						portId = "In"
					}
				}
			}
		},
		[136] = {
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
						nodeId = 137,
						portId = "In"
					}
				}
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
				cameraMovementCenterVInput = {
					-329.403,
					13.09,
					1480.145
				},
				positionVInput = {
					-863.78,
					134.046,
					1044.216
				},
				rotationVInput = {
					352.931,
					332.294,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 138,
						portId = "In"
					}
				}
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-329.403,
					13.09,
					1480.145
				},
				positionVInput = {
					-863.746,
					134.337,
					1044.137
				},
				rotationVInput = {
					329.554,
					330.403,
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
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[139] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1828.529,
					26.27,
					1445.198
				},
				rotationVInput = {
					0,
					246.006,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 140,
						portId = "In"
					}
				}
			}
		},
		[140] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 141,
						portId = "In"
					}
				}
			}
		},
		[141] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1829.381,
					26.274,
					1444.932
				},
				rotationVInput = {
					0,
					197.426,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 142,
						portId = "In"
					}
				}
			}
		},
		[142] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1828.551,
					26.275,
					1444.1
				},
				rotationVInput = {
					0,
					270.041,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 143,
						portId = "In"
					}
				}
			}
		},
		[143] = {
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
						nodeId = 144,
						portId = "In"
					}
				}
			}
		},
		[144] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-2430.757,
					-93.71,
					1780.814
				},
				positionVInput = {
					-1824.889,
					27.246,
					1451.396
				},
				rotationVInput = {
					352.931,
					220.034,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 145,
						portId = "In"
					}
				}
			}
		},
		[145] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-2430.757,
					-93.71,
					1780.814
				},
				positionVInput = {
					-1824.828,
					27.537,
					1451.458
				},
				rotationVInput = {
					329.554,
					218.143,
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
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[146] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-392.479,
					165.52,
					1224.081
				},
				rotationVInput = {
					0,
					93.576,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 147,
						portId = "In"
					}
				}
			}
		},
		[147] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 148,
						portId = "In"
					}
				}
			}
		},
		[148] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-391.601,
					165.524,
					1223.922
				},
				rotationVInput = {
					0,
					44.996,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 149,
						portId = "In"
					}
				}
			}
		},
		[149] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-391.951,
					165.525,
					1225.044
				},
				rotationVInput = {
					0,
					117.611,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 150,
						portId = "In"
					}
				}
			}
		},
		[150] = {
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
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		[151] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-13.97,
					45.54,
					647.845
				},
				positionVInput = {
					-398.575,
					166.496,
					1220.271
				},
				rotationVInput = {
					352.931,
					67.604,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 152,
						portId = "In"
					}
				}
			}
		},
		[152] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-13.97,
					45.54,
					647.845
				},
				positionVInput = {
					-398.657,
					166.787,
					1220.245
				},
				rotationVInput = {
					329.554,
					65.713,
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
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					-1062.776,
					102.49,
					558.481
				},
				rotationVInput = {
					0,
					281.536,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 154,
						portId = "In"
					}
				}
			}
		},
		[154] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 155,
						portId = "In"
					}
				}
			}
		},
		[155] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					-1063.624,
					102.494,
					558.76
				},
				rotationVInput = {
					0,
					232.956,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 156,
						portId = "In"
					}
				}
			}
		},
		[156] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990010,
				positionVInput = {
					-1063.432,
					102.495,
					557.6
				},
				rotationVInput = {
					0,
					305.571,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 157,
						portId = "In"
					}
				}
			}
		},
		[157] = {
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
						nodeId = 158,
						portId = "In"
					}
				}
			}
		},
		[158] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1357.84,
					-17.49,
					1181.582
				},
				positionVInput = {
					-1056.211,
					103.466,
					561.409
				},
				rotationVInput = {
					352.931,
					255.564,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 159,
						portId = "In"
					}
				}
			}
		},
		[159] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					-1357.84,
					-17.49,
					1181.582
				},
				positionVInput = {
					-1056.126,
					103.757,
					561.424
				},
				rotationVInput = {
					329.554,
					253.673,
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
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		},
		[160] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 1,
				positionVInput = {
					887.593,
					102.629,
					209.894
				},
				rotationVInput = {
					0,
					74.254,
					0
				}
			},
			fields = {
				entityId = -1957783664,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 161,
						portId = "In"
					}
				}
			}
		},
		[161] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 3,
				defaultHideVInput = true,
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
						nodeId = 162,
						portId = "In"
					}
				}
			}
		},
		[162] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 990016,
				positionVInput = {
					888.475,
					102.633,
					210.035
				},
				rotationVInput = {
					0,
					25.674,
					0
				}
			},
			fields = {
				entityId = -989505828,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 163,
						portId = "In"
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
					887.773,
					102.634,
					210.978
				},
				rotationVInput = {
					0,
					98.289,
					0
				}
			},
			fields = {
				entityId = -669799096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 164,
						portId = "In"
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
						nodeId = 165,
						portId = "In"
					}
				}
			}
		},
		[165] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					1435.446,
					-17.351,
					-208.645
				},
				positionVInput = {
					883.102,
					103.605,
					204.282
				},
				rotationVInput = {
					352.931,
					48.282,
					0
				}
			},
			fields = {
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 355,
				fStop = 12,
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		[166] = {
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementCenterVInput = {
					1435.446,
					-17.351,
					-208.645
				},
				positionVInput = {
					883.032,
					103.896,
					204.23
				},
				rotationVInput = {
					329.554,
					46.391,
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
				cameraId = 0,
				visualizeDOF = false
			},
			flowIn = {
				In = 0
			}
		}
	}
}
