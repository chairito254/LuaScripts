-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91558171.lua

return {
	schema = 1,
	startNodeId = 2,
	dialogueId = 91558171,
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
						nodeId = 3,
						portId = "In"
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
						nodeId = 4,
						portId = "In"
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
						nodeId = 5,
						portId = "In"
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
						nodeId = 6,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 206,
						portId = "In"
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
						nodeId = 7,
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
						vlog = true,
						teamSpeech = true,
						quest = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 1,
						portId = "End"
					}
				},
				Out = {
					{
						nodeId = 8,
						portId = "In"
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
						nodeId = 9,
						portId = "In"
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
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 191,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 189,
						portId = "In"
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
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 0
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
						nodeId = 12,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 187,
						portId = "In"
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
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 2.12,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 2,
				skipTime = 0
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
						nodeId = 184,
						portId = "In"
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
						nodeId = 14,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 15,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 89,
						portId = "In"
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.88,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 2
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
						nodeId = 17,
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
						nodeId = 69,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		{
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.62,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 2,
				skipTime = 0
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
						nodeId = 54,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 20,
						portId = "In"
					}
				}
			}
		},
		{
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
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 0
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
						nodeId = 22,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 42,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 44,
						portId = "In"
					}
				}
			}
		},
		{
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
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 9.5,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 0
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
						nodeId = 24,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 30,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		{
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
				npcStaticId = -1,
				npcId = 990010,
				matchAudioDuration = true,
				duration = 7.88,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 26,
						portId = "In"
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
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 21,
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
		{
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
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		{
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
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		{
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
		{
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
						nodeId = 33,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 34,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 40,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 35,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 39,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 36,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 37,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620630,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620186,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620052,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91615092,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91578344,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 43,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Cheeksupport_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -989505828
			},
			fields = {
				entityType = 2,
				templateId = 990016,
				processingTime = 1.333,
				playAniType = 1,
				isLooping = false,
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
		{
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
						nodeId = 45,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 53,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 46,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 52,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 47,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 51,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 48,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 50,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 49,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620629,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620185,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91620051,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91615090,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.16,
				cameraId = 91578335,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 56,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 67,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 57,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 65,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 58,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 61,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 59,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 247,
					portId = "EntityID"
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
						nodeId = 60,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 247,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 248,
					portId = "EntityID"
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
						nodeId = 62,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 248,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 246,
					portId = "EntityID"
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
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 246,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 245,
					portId = "EntityID"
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
						nodeId = 66,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 245,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Happy"
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 244,
					portId = "EntityID"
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
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				durationVInput = 0.5
			},
			valueIn = {
				entityIdVInput = {
					nodeId = 244,
					portId = "EntityID"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 70,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 71,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 72,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 73,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 74,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 91620628,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 91620189,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 91620050,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 91616442,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340
			},
			flowIn = {
				In = 0
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 91620660,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 340
			},
			flowIn = {
				In = 0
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
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 37,
			inputs = {
				effectKeyVInput = "$Eff_CatchBall_BigWhiteBall_ParmonAppear.prefab"
			},
			valueIn = {
				postionVInput = {
					nodeId = 243,
					portId = "Position"
				},
				rotationVInput = {
					nodeId = 243,
					portId = "EulerAngles"
				}
			},
			fields = {
				playOne = true
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -1957783664
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 84,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -669799096
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -989505828
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -415407774
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -24899292
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -1723206600
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 243,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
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
						nodeId = 177,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 90,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 92,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 91,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 28,
			inputs = {
				staticIdVInput = -989505828
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 93,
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
		{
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
						nodeId = 94,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 103,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 95,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 101,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 96,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 99,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 98,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
				fovVInput = 35,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 100,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
				fovVInput = 35,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 102,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
				fovVInput = 35,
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
				fStop = 4.57,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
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
				fStop = 4.57,
				cameraId = 91615678,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 104,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
				fovVInput = 35,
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
				fStop = 4.57,
				cameraId = 91616364,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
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
				fStop = 4.57,
				cameraId = 91578345,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 106,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 30,
				cameraMovementTimeVInput = 10,
				cameraMovementAngleVInput = 10,
				fovVInput = 35,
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
				fStop = 4.57,
				cameraId = 91578348,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 264,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 648
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 108,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 164,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 109,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 110,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 138,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 111,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 125,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 112,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 113,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 122,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 114,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 115,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 120,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 116,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 119,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 118,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 117,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990099,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990092,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990100,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990101,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990096,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 123,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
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
						nodeId = 124,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990097,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 126,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 127,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 134,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 128,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 133,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 129,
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
		{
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
						nodeId = 131,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 130,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990099,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990092,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990100,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990101,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990096,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 136,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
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
						nodeId = 137,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990097,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 139,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 148,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 140,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 147,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 141,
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
		{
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
						nodeId = 142,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 145,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 144,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 143,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990099,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990092,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990100,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990101,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990096,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 149,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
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
						nodeId = 150,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990097,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 152,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 161,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 153,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 160,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 154,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 159,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 155,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 158,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 157,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 156,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990099,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990092,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990100,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990101,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990096,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 162,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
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
						nodeId = 163,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990097,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 165,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 174,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 167,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990096,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 169,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 168,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990101,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 171,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 170,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990100,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 173,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 172,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990099,
				virtualEntityTypeVInput = 2,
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
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990092,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 175,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120159,
				virtualEntityTypeVInput = 2,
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
						nodeId = 176,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990097,
				virtualEntityTypeVInput = 2,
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
						nodeId = 178,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -1957783664
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 179,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -669799096
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 180,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -989505828
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 181,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -415407774
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 182,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -24899292
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 183,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = -1723206600
			},
			valueIn = {
				faceTransVInput = {
					nodeId = 242,
					portId = "BoneTransform"
				}
			},
			fields = {
				reset = false
			},
			flowIn = {
				In = 0
			}
		},
		{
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
						nodeId = 185,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 186,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 89,
						portId = "In"
					}
				}
			}
		},
		{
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
				npcStaticId = -1,
				npcId = 990016,
				matchAudioDuration = true,
				duration = 9.5,
				disableCamera = false,
				blackScreenIntervalTime = 2,
				blackScreenPlayType = 0,
				chatType = 3,
				portCount = 1,
				skipTime = 2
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
		{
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
						nodeId = 188,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Confused_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -669799096
			},
			fields = {
				entityType = 2,
				templateId = 990010,
				processingTime = 0,
				playAniType = 1,
				isLooping = false,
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
		{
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
						nodeId = 190,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Firm_Start",
				playStartLoopEndVInput = true,
				staticIdVInput = -989505828
			},
			fields = {
				entityType = 2,
				templateId = 990016,
				processingTime = 0,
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
		{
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
						nodeId = 192,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 204,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 193,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 202,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 194,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 200,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 195,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 198,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 196,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 197,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 4,
				cameraId = 0,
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
		{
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
				fStop = 14.08,
				cameraId = 91620181,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 199,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 4,
				cameraId = 0,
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
		{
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
				fStop = 14.08,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 201,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 4,
				cameraId = 0,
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
		{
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
				fStop = 14.08,
				cameraId = 91615205,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 203,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 4,
				cameraId = 91615210,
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
		{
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
				fStop = 14.08,
				cameraId = 91578330,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 205,
						portId = "In"
					}
				}
			}
		},
		{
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
				fStop = 4,
				cameraId = 91578331,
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
		{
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
						nodeId = 207,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 235,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 208,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 229,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 209,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 223,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 210,
						portId = "In"
					}
				},
				True = {
					{
						nodeId = 217,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 211,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 212,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 213,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990016,
				virtualEntityTypeVInput = 2,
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
						nodeId = 214,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990024,
				virtualEntityTypeVInput = 2,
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
						nodeId = 215,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990010,
				virtualEntityTypeVInput = 2,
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
						nodeId = 216,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990011,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 218,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 219,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990016,
				virtualEntityTypeVInput = 2,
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
						nodeId = 220,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990024,
				virtualEntityTypeVInput = 2,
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
						nodeId = 221,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990010,
				virtualEntityTypeVInput = 2,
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
						nodeId = 222,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990011,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 224,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 225,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990016,
				virtualEntityTypeVInput = 2,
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
						nodeId = 226,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990024,
				virtualEntityTypeVInput = 2,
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
						nodeId = 227,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990010,
				virtualEntityTypeVInput = 2,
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
						nodeId = 228,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990011,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 230,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 231,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990016,
				virtualEntityTypeVInput = 2,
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
						nodeId = 232,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990024,
				virtualEntityTypeVInput = 2,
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
						nodeId = 233,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990010,
				virtualEntityTypeVInput = 2,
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
						nodeId = 234,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990011,
				virtualEntityTypeVInput = 2,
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
		{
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
						nodeId = 236,
						portId = "In"
					}
				}
			}
		},
		{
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
						nodeId = 237,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990016,
				virtualEntityTypeVInput = 2,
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
						nodeId = 238,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990024,
				virtualEntityTypeVInput = 2,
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
						nodeId = 239,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990010,
				virtualEntityTypeVInput = 2,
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
						nodeId = 240,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 990011,
				virtualEntityTypeVInput = 2,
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
		[242] = {
			kind = 17,
			inputs = {
				staticIdVInput = -16246145
			},
			fields = {
				entityType = 2
			}
		},
		[243] = {
			kind = 17,
			inputs = {
				staticIdVInput = -217018811
			},
			fields = {
				entityType = 2
			}
		},
		[244] = {
			kind = 17,
			inputs = {
				staticIdVInput = -156583582
			},
			fields = {
				entityType = 2
			}
		},
		[245] = {
			kind = 17,
			inputs = {
				staticIdVInput = -1842649972
			},
			fields = {
				entityType = 2
			}
		},
		[246] = {
			kind = 17,
			inputs = {
				staticIdVInput = -757989253
			},
			fields = {
				entityType = 2
			}
		},
		[247] = {
			kind = 17,
			inputs = {
				staticIdVInput = -782244476
			},
			fields = {
				entityType = 2
			}
		},
		[248] = {
			kind = 17,
			inputs = {
				staticIdVInput = -334949916
			},
			fields = {
				entityType = 2
			}
		}
	}
}
