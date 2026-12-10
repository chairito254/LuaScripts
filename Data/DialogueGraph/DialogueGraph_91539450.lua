-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91539450.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91539450,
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
					hideMarkShare = true,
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
					toplogoComList = {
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
						chat = false,
						callFriends = true,
						bubble = true,
						alert = true,
						battleRoom = true,
						actionState = true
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
			kind = 13,
			valueIn = {
				npcIdVInput = {
					portId = "EntityIDs",
					nodeId = 114
				}
			},
			fields = {
				reactPreset = 0,
				nodeMode = 1,
				enableGroupLookAt = true,
				enableDefaultLookAt = true,
				cameraPreset = 0,
				resetOrientation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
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
						nodeId = 10
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 6
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 8
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 9
					}
				}
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458144
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 117
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				staticIdVInput = 91458144
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120218,
				processingTime = 7.317
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458146
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 117
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458148
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 117
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714552,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120218,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 2,
				skipTime = 0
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
						portId = "In",
						nodeId = 110
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714553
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
						nodeId = 13
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 109
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714555,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120217,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 15
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 109
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				staticIdVInput = 91458144
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 7.317
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714556,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120218,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 108
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		},
		{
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
						nodeId = 19
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 15
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 103
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 104
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 105
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 106
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 107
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
						nodeId = 20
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
						nodeId = 21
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
						nodeId = 22
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 102
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 99
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714557,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120214,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
		{
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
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
				portCount = 8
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
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 97
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 99
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 98
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 100
					}
				},
				["6"] = {
					{
						portId = "Stop",
						nodeId = 101
					}
				},
				["7"] = {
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
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3714561,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 3.12,
				disableCamera = false,
				chatType = 9,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120217,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3714562,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.12,
				disableCamera = false,
				chatType = 9,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120217,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
		{
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 3714563,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.12,
				disableCamera = false,
				chatType = 9,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120217,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
				portCount = 10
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
				["2"] = {
					{
						portId = "In",
						nodeId = 90
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 91
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714564,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120217,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
				portCount = 8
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
						nodeId = 94
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 96
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 90
					}
				},
				["4"] = {
					{
						portId = "Stop",
						nodeId = 91
					}
				},
				["5"] = {
					{
						portId = "Stop",
						nodeId = 92
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 95
					}
				},
				["7"] = {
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
				dialogueIdVInput = 3714565,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120218,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 2,
				skipTime = 0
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
						nodeId = 82
					}
				},
				ShowFinOut = {
					{
						portId = "In",
						nodeId = 83
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714566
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
						nodeId = 34
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 35
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 63
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 76
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 64
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 77
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 78
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 79
					}
				},
				["7"] = {
					{
						portId = "In",
						nodeId = 80
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714568,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120218,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
						portId = "In",
						nodeId = 37
					}
				},
				["1"] = {
					{
						portId = "Stop",
						nodeId = 63
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 65
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 64
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 66
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 68
					}
				},
				["7"] = {
					{
						portId = "In",
						nodeId = 69
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714569,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120214,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 2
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
						nodeId = 39
					}
				},
				["1"] = {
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
				dialogueIdVInput = 3714570,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 3.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120214,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 2,
				skipTime = 0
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
						nodeId = 62
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714571
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		{
			kind = 2,
			fields = {
				portCount = 9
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
						portId = "Stop",
						nodeId = 61
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 57
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 55
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 56
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 58
					}
				},
				["8"] = {
					{
						portId = "In",
						nodeId = 60
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714573,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120226,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0.5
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
						nodeId = 53
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 3714574,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 5120218,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcStaticId = -1,
				portCount = 1,
				skipTime = 0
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
						nodeId = 46
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 47
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 49
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 50
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 51
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 52
					}
				},
				["5"] = {
					{
						portId = "Stop",
						nodeId = 53
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 54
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
						nodeId = 48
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458144,
				targetEulerAngleVInput = {
					0,
					123.787,
					0
				},
				targetPositionVInput = {
					-743.72,
					107.9,
					452.14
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458146,
				targetEulerAngleVInput = {
					0,
					165.038,
					0
				},
				targetPositionVInput = {
					-742.34,
					107.98,
					453.14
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458148,
				targetEulerAngleVInput = {
					0,
					94.062,
					0
				},
				targetPositionVInput = {
					-744.49,
					107.94,
					450.68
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
			kind = 12,
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Cry",
				staticIdVInput = 91458144,
				playStartLoopEndVInput = true
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083,
				aniStateList = {
					"Behav_Cry",
					"Behav_Cry",
					"Behav_Cry"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458148
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 118
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 119
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = 91458146,
				playStartLoopEndVInput = true
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083,
				aniStateList = {
					"Behav_DoubtStart",
					"Behav_DoubtLoop",
					"Behav_DoubtEnd"
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				fovVInput = 41,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-736.419,
					109.091,
					451.621
				},
				rotationVInput = {
					10.861,
					246.045,
					359.975
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583628,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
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
				fovVInput = 41,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-736.996,
					108.972,
					451.365
				},
				rotationVInput = {
					10.689,
					246.045,
					359.975
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583629,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458144
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 118
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = 91458148,
				playStartLoopEndVInput = true
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083,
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
			kind = 7,
			fields = {
				dialogueId = 3714572
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 41
					}
				}
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				staticIdVInput = 91458144
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 7.317
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Alert",
				staticIdVInput = -2072303729
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120210,
				processingTime = 3.167
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -2072303729,
				staticIdVInput = 91458148
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 1.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 67
					}
				}
			}
		},
		{
			kind = 19,
			inputs = {
				staticIdVInput = 91458148,
				targetEulerAngleVInput = {
					0,
					245.1,
					0
				},
				targetPositionVInput = {
					-744.091,
					108.021,
					451.439
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							value = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							outWeight = 0
						},
						{
							weightedMode = 0,
							value = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							outWeight = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_CryStart",
				staticIdVInput = -2072303729
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120210,
				processingTime = 0.917
			},
			flowIn = {
				Stop = 1,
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
						nodeId = 70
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
						portId = "Stop",
						nodeId = 68
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 71
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 0.2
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
		{
			kind = 19,
			inputs = {
				staticIdVInput = -2072303729,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					266.493,
					0
				},
				targetPositionVInput = {
					-764.186,
					108.472,
					444.388
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							value = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							outWeight = 0
						},
						{
							weightedMode = 0,
							value = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
							outWeight = 0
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
						portId = "In",
						nodeId = 73
					}
				}
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 1.5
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
		{
			kind = 20,
			inputs = {
				staticIdVInput = -2072303729,
				durationVInput = 0.8
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-740.973,
					108.949,
					450.276
				},
				rotationVInput = {
					4.3,
					280.75,
					359.976
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583854,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				loopDurationVInput = 9999,
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = -2072303729,
				playStartLoopEndVInput = true
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120210,
				processingTime = 3.167,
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
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -2072303729,
				staticIdVInput = 91458148
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -2072303729,
				staticIdVInput = 91458144
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 29,
			inputs = {
				staticIdVInput = -2072303729
			},
			fields = {
				duration = 2,
				emojiName = "Fear"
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
					-740.497,
					109.013,
					450.149
				},
				rotationVInput = {
					4.7,
					284.893,
					359.976
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583852,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 81
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 5,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-740.973,
					108.949,
					450.276
				},
				rotationVInput = {
					4.7,
					284.893,
					359.976
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583841,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714567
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
		{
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
						portId = "In",
						nodeId = 85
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
						nodeId = 87
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 88
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 89
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 84
					}
				}
			}
		},
		{
			kind = 19,
			inputs = {
				staticIdVInput = -2072303729,
				targetEulerAngleVInput = {
					0,
					112.062,
					0
				},
				targetPositionVInput = {
					-745.125,
					107.952,
					451.476
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							value = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							time = 0,
							outWeight = 0
						},
						{
							weightedMode = 0,
							value = 1,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							time = 1,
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
						nodeId = 76
					}
				}
			}
		},
		{
			kind = 3,
			inputs = {
				blendTimeVInput = 3,
				fovVInput = 31,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-737.581,
					109.702,
					454.89
				},
				rotationVInput = {
					10.517,
					229.2,
					359.975
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91583474,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 121
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458144
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 121
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458146
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 121
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 91458148
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 121
				}
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				staticIdVInput = 91458144
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				staticIdVInput = 91458146
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				staticIdVInput = 91458148
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 26,
			inputs = {
				staticIdVInput = 2
			},
			valueIn = {
				faceTransVInput = {
					portId = "BoneTransform",
					nodeId = 120
				}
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
					-737.581,
					109.702,
					454.89
				},
				rotationVInput = {
					10.517,
					218.365,
					359.975
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91582983,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 16,
			inputs = {
				slotParamVInput = 5120210,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					-748.68,
					107.845,
					451.554
				},
				rotationVInput = {
					0,
					102.258,
					0
				}
			},
			fields = {
				entityId = -2072303729,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				staticIdVInput = 2
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 99999,
				staticIdVInput = 91458146
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 7.317
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 99999,
				staticIdVInput = 91458144
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 7.317
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				loopDurationVInput = 99999,
				staticIdVInput = 91458148
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Love",
				loopDurationVInput = 99999,
				staticIdVInput = 91458148
			},
			fields = {
				playAniType = 1,
				isLooping = true,
				entityType = 2,
				templateId = 5120114,
				processingTime = 7.317
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				staticIdVInput = 2,
				playStartLoopEndVInput = true
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120114,
				processingTime = 6.083,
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
				blendTimeVInput = 25,
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-737.391,
					110.102,
					452.669
				},
				rotationVInput = {
					22.206,
					234.517,
					359.974
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91582911,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					107.311,
					0
				},
				targetPositionVInput = {
					-741.42,
					107.563,
					449.854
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458144,
				targetEulerAngleVInput = {
					0,
					57.901,
					0
				},
				targetPositionVInput = {
					-742.971,
					107.806,
					448.673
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458148,
				targetEulerAngleVInput = {
					0.442,
					180.311,
					359.425
				},
				targetPositionVInput = {
					-741.596,
					107.641,
					451.865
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
			kind = 14,
			inputs = {
				staticIdVInput = 91458146,
				targetEulerAngleVInput = {
					0,
					288.615,
					0
				},
				targetPositionVInput = {
					-739.758,
					107.441,
					449.142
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
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					-736.268,
					110.683,
					453.527
				},
				rotationVInput = {
					22.377,
					232.626,
					359.974
				}
			},
			fields = {
				recombineQuality = 0,
				openDof = true,
				focalDistance = 613,
				fStop = 3.08,
				cameraId = 91582912,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 15
			},
			flowIn = {
				In = 0
			}
		},
		{
			kind = 12,
			flowIn = {
				In = 0
			}
		},
		{
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_Happy",
				staticIdVInput = 91458146
			},
			fields = {
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				templateId = 5120218,
				processingTime = 6.083
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 3714554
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
		[113] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91458146
			},
			fields = {
				entityType = 2
			}
		},
		[114] = {
			kind = 41,
			valueIn = {
				["1EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 113
				},
				["2EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 116
				},
				["3EntityIDVInput"] = {
					portId = "EntityID",
					nodeId = 115
				}
			},
			fields = {
				portCount = 3
			}
		},
		[115] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91458148
			},
			fields = {
				entityType = 2
			}
		},
		[116] = {
			kind = 9,
			inputs = {
				staticIdVInput = 91458144
			},
			fields = {
				entityType = 2
			}
		},
		[117] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[118] = {
			kind = 17,
			fields = {
				entityType = 0
			}
		},
		[119] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91458146
			},
			fields = {
				entityType = 2
			}
		},
		[120] = {
			kind = 17,
			inputs = {
				staticIdVInput = 91458144
			},
			fields = {
				entityType = 2
			}
		},
		[121] = {
			kind = 17,
			inputs = {
				staticIdVInput = -2072303729
			},
			fields = {
				entityType = 2
			}
		}
	}
}
