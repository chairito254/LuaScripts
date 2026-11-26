-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91402285.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91402285,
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
					hideMarkShare = false,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					toplogoComList = {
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
						quest = true,
						photo = true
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
						nodeId = 3
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 4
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
						portId = "End",
						nodeId = 0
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
						nodeId = 5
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
						nodeId = 6
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 99
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 102
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 103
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
						nodeId = 8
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
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 98
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714149,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 97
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714150,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 7.88,
				disableCamera = false,
				chatType = 0,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2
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
						nodeId = 77
					}
				},
				ShowFinOut = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714151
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
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 73
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 74
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714153,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 7.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 72
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714154,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 10.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 18
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 67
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
						portId = "Stop",
						nodeId = 71
					}
				},
				["4"] = {
					{
						portId = "Stop",
						nodeId = 72
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714161,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 20
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 65
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 67
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 68
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714162,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 2.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2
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
						portId = "In",
						nodeId = 64
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714163
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 22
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
						nodeId = 23
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 63
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714165,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 6.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 27
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 25
					}
				},
				["2"] = {
					{
						portId = "Play",
						nodeId = 26
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Daily_Handwhistle"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 7.9,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 31,
			inputs = {
				audioEventVInput = "BGM_Story_HandwhistleSong_01"
			},
			fields = {
				enableFadeOut = true,
				enableFadeIn = false,
				fadeInTime = 0,
				fadeOutTime = 1
			},
			flowIn = {
				Play = 0,
				Stop = 1
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714166,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 5,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 29
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 26
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 25
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 60
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 61
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714167,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 31
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 58
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 60
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 57
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714168,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 7.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 33
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 55
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 57
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714169,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 35
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 55
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 56
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714170,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 36
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714171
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
						nodeId = 38
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 52
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 54
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714172,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 3.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 40
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 48
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 47
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 50
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714173,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 41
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
						nodeId = 42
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
						nodeId = 43
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 45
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
						nodeId = 44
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
				Out = {
					{
						portId = "In",
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 12,
			flowIn = {
				In = 0
			}
		},
		{
			kind = 21,
			flowIn = {
				In = 0
			}
		},
		{
			kind = 19,
			inputs = {
				staticIdVInput = 91369840,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					1.513,
					0
				},
				targetPositionVInput = {
					-90.15,
					201.304,
					1068.54
				}
			},
			fields = {
				finishToSteer = true,
				reset = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inWeight = 0,
							outTangent = 1,
							time = 0,
							inTangent = 0,
							outWeight = 0,
							weightedMode = 0,
							value = 0
						},
						{
							inWeight = 0,
							outTangent = 0,
							time = 1,
							inTangent = 1,
							outWeight = 0,
							weightedMode = 0,
							value = 1
						}
					}
				}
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
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		{
			kind = 20,
			inputs = {
				staticIdVInput = 91369840
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.337,
					202.422,
					1059.308
				},
				rotationVInput = {
					5.189,
					325.073,
					359.984
				}
			},
			fields = {
				fStop = 6.42,
				cameraId = 91642096,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 225,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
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
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.787,
					202.351,
					1059.951
				},
				rotationVInput = {
					5.189,
					325.073,
					359.984
				}
			},
			fields = {
				fStop = 6.42,
				cameraId = 91663002,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 225,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 26,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.972,
					202.649,
					1061.6
				},
				rotationVInput = {
					1.923,
					335.214,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641846,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 90,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 91
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 53
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 26,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-80.081,
					202.651,
					1061.865
				},
				rotationVInput = {
					1.063,
					335.215,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641848,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 90,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 91
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Pain_Start",
				staticIdVInput = 91369840,
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				processingTime = 3.333,
				templateId = 501029,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Pain_Start",
					"Emotion_Pain_Loop",
					"Emotion_Pain_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369851,
				playableStateVInput = "Behav_Angry"
			},
			fields = {
				entityType = 2,
				templateId = 501030,
				processingTime = 6.267,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				animationLayerVInput = 4,
				playableStateVInput = "TalkUpper_Sigh"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 3.333,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Excited_Start",
				staticIdVInput = 91369840,
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				processingTime = 1,
				templateId = 501029,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Excited_Start",
					"Emotion_Excited_Loop",
					"Emotion_Excited_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.246,
					202.296,
					1060.111
				},
				rotationVInput = {
					1.235,
					331.433,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91642094,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.366,
					202.29,
					1060.332
				},
				rotationVInput = {
					359.173,
					332.121,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91642095,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369851,
				playableStateVInput = "Behav_Happy"
			},
			fields = {
				entityType = 2,
				templateId = 501030,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.688,
					202.983,
					1063.057
				},
				rotationVInput = {
					22.893,
					237.9,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 147,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 62
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.996,
					202.823,
					1062.838
				},
				rotationVInput = {
					22.721,
					234.655,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 147,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Emotion_Nod"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714164
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 22
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.246,
					202.296,
					1060.111
				},
				rotationVInput = {
					1.235,
					331.433,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641897,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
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
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.366,
					202.29,
					1060.332
				},
				rotationVInput = {
					359.173,
					332.121,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91642018,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369851,
				playableStateVInput = "IdleSpecial"
			},
			fields = {
				entityType = 2,
				templateId = 501030,
				processingTime = 7.483,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				animationLayerVInput = 4,
				playableStateVInput = "TalkUpper_Sigh"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 3.333,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.688,
					202.983,
					1063.057
				},
				rotationVInput = {
					22.893,
					237.9,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641806,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 147,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 70
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.996,
					202.823,
					1062.838
				},
				rotationVInput = {
					22.721,
					234.655,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641807,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 147,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Emotion_AngrySigh"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 9.167,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Talk_Crossingarms"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 6.333,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Think_Start",
				staticIdVInput = 2,
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 0,
				processingTime = 1.733,
				templateId = 403,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				animationLayerVInput = 4,
				playableStateVInput = "TalkUpper_Shrug"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 2.233,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.246,
					202.296,
					1060.111
				},
				rotationVInput = {
					1.235,
					331.433,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641800,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 76
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.366,
					202.29,
					1060.332
				},
				rotationVInput = {
					359.173,
					332.121,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641799,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714152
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
						nodeId = 79
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 90
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 73
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501029,
				dialogueIdVInput = 3714155,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501030,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 81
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
						portId = "Stop",
						nodeId = 90
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 91
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714156,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 4.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 82
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 88
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714157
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
						nodeId = 84
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 87
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714159,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 3.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
						nodeId = 86
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 71
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				lookAtIdVInput = 501030,
				dialogueIdVInput = 3714160,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				npcStaticId = -1,
				npcId = 501029,
				matchAudioDuration = true,
				duration = 11,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1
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
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Excited_Start",
				staticIdVInput = 91369840,
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				processingTime = 1,
				templateId = 501029,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Excited_Start",
					"Emotion_Excited_Loop",
					"Emotion_Excited_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714158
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
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Emotion_ShakeHead"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 2.367,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369851,
				playableStateVInput = "Behav_Angry"
			},
			fields = {
				entityType = 2,
				templateId = 501030,
				processingTime = 0,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.246,
					202.296,
					1060.111
				},
				rotationVInput = {
					1.235,
					331.433,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641638,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 15,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-79.366,
					202.29,
					1060.332
				},
				rotationVInput = {
					359.173,
					332.121,
					359.985
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641791,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.688,
					202.983,
					1063.057
				},
				rotationVInput = {
					22.893,
					234.655,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641639,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 94
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 8,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.996,
					202.823,
					1062.838
				},
				rotationVInput = {
					22.721,
					234.655,
					359.984
				}
			},
			fields = {
				fStop = 17.62,
				cameraId = 91641640,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 244,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 174
			},
			flowIn = {
				In = 0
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
						nodeId = 73
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 96
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				staticIdVInput = 91369840,
				playableStateVInput = "Emotion_Helpless"
			},
			fields = {
				entityType = 2,
				templateId = 501029,
				processingTime = 0,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = 91369851,
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				processingTime = 0,
				templateId = 501030,
				playAniType = 1,
				isLooping = false,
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
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 10,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.787,
					202.351,
					1059.951
				},
				rotationVInput = {
					5.189,
					325.073,
					359.984
				}
			},
			fields = {
				fStop = 6.42,
				cameraId = 91641666,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 225,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
			},
			flowIn = {
				In = 0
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
						nodeId = 100
					}
				}
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					210.299,
					0
				},
				targetPositionVInput = {
					-79.824,
					201.3,
					1062.6
				}
			},
			fields = {
				setRotation = true,
				setPosition = true,
				reset = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		{
			kind = 13,
			valueIn = {
				npcIdVInput = {
					portId = "EntityIDs",
					nodeId = 105
				}
			},
			fields = {
				cameraPreset = 2,
				resetOrientation = true,
				reactPreset = 0,
				nodeMode = 1,
				enableGroupLookAt = true,
				enableDefaultLookAt = true
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-78.337,
					202.422,
					1059.308
				},
				rotationVInput = {
					5.189,
					325.073,
					359.984
				}
			},
			fields = {
				fStop = 6.42,
				cameraId = 91641664,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 225,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 448
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 91369851,
				targetEulerAngleVInput = {
					0,
					15.547,
					0
				},
				targetPositionVInput = {
					-80.42,
					201.3,
					1061.5
				}
			},
			fields = {
				setRotation = true,
				setPosition = true,
				reset = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 9,
			inputs = {
				staticIdVInput = 91369840
			},
			fields = {
				entityType = 2
			}
		},
		{
			kind = 41,
			valueIn = {
				["1EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 104
				},
				["2EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 106
				}
			},
			fields = {
				portCount = 2
			}
		},
		{
			kind = 9,
			inputs = {
				staticIdVInput = 91369851
			},
			fields = {
				entityType = 2
			}
		}
	}
}
