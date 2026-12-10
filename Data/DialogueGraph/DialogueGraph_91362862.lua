-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91362862.lua

return {
	dialogueId = 91362862,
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
						nodeId = 111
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
						nodeId = 76
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					exitCatchMode = true,
					toplogoComList = {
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
						npc = true,
						multiPlayer = true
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
						nodeId = 48
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 2
					}
				}
			}
		},
		[5] = {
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
						nodeId = 97
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 137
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
						nodeId = 8
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 96
					}
				}
			}
		},
		[8] = {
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
						nodeId = 73
					}
				}
			}
		},
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003040,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.75,
				disableCamera = false,
				chatType = 3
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
		[12] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003041,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				chatType = 3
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
						nodeId = 45
					}
				}
			}
		},
		[13] = {
			kind = 7,
			fields = {
				dialogueId = 9003042
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 107
					}
				}
			}
		},
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003044,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 3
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
		[15] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003045,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.38,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 113
					}
				}
			}
		},
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003046,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3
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
						nodeId = 44
					}
				}
			}
		},
		[17] = {
			kind = 7,
			fields = {
				dialogueId = 9003047
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[18] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003049,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.62,
				disableCamera = false,
				chatType = 3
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
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003050,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 12,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 116
					}
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003051,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.38,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 133
					}
				}
			}
		},
		[21] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003052,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.62,
				disableCamera = false,
				chatType = 3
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
				dialogueIdVInput = 9003053,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false,
				chatType = 3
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003054,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 118
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003055,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003056,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.88,
				disableCamera = false,
				chatType = 3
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
		[26] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003057,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.12,
				disableCamera = false,
				chatType = 3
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
						nodeId = 42
					}
				}
			}
		},
		[27] = {
			kind = 7,
			fields = {
				dialogueId = 9003058
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 121
					}
				}
			}
		},
		[28] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003060,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.38,
				disableCamera = false,
				chatType = 3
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
				}
			}
		},
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003062,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.38,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 128
					}
				}
			}
		},
		[30] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003063,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.88,
				disableCamera = false,
				chatType = 3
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
				}
			}
		},
		[31] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003064,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.25,
				disableCamera = false,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 131
					}
				}
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003065,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.5,
				disableCamera = false,
				chatType = 3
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003066,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.88,
				disableCamera = false,
				chatType = 3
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
		[34] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003067,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 3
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
				}
			}
		},
		[35] = {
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
						nodeId = 135
					}
				}
			}
		},
		[36] = {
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
						nodeId = 39
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 37
					}
				}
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
						portId = "In",
						nodeId = 38
					}
				}
			}
		},
		[38] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[39] = {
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
						nodeId = 40
					}
				}
			}
		},
		[40] = {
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
						nodeId = 41
					}
				},
				["1"] = {
					{
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		[41] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[42] = {
			kind = 7,
			fields = {
				dialogueId = 9003059
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 123
					}
				}
			}
		},
		[43] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003061,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				portCount = 1,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.12,
				disableCamera = false,
				chatType = 3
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
				}
			}
		},
		[44] = {
			kind = 7,
			fields = {
				dialogueId = 9003048
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[45] = {
			kind = 7,
			fields = {
				dialogueId = 9003043
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 107
					}
				}
			}
		},
		[48] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[73] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					-0.5,
					0
				},
				positionVInput = {
					688.064,
					125.359,
					-170.517
				},
				rotationVInput = {
					22.141,
					125.654,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4,
				cameraId = 91657914,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[76] = {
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
						nodeId = 5
					}
				}
			}
		},
		[77] = {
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
						nodeId = 78
					}
				}
			}
		},
		[78] = {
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
				["2"] = {
					{
						portId = "In",
						nodeId = 102
					}
				}
			}
		},
		[91] = {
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
						nodeId = 12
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
						nodeId = 101
					}
				}
			}
		},
		[93] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					691.966,
					122.222,
					-174.997
				},
				rotationVInput = {
					5.656,
					145.463,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91659464,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		[96] = {
			kind = 63,
			inputs = {
				positionVInput = {
					692.989,
					123.3,
					-176.574
				},
				rotationVInput = {
					0,
					186.143,
					0
				}
			},
			fields = {
				localLightRange = 0,
				lightUnit = 2,
				lightType = 2,
				isSpot = false,
				isDisk = false,
				intensity = 40000,
				ignoreDynamicCasters = false,
				emissionAppearanceType = 0,
				directionalLightAngularDiameter = 0,
				directionLightUnit = 3,
				channel = 0,
				areaLightUnit = 1,
				areaLightShapeRectangleSizeY = 5,
				areaLightShapeRectangleSizeX = 5,
				areaLightShapeCapsuleUseEndCaps = false,
				areaLightShapeCapsuleRadius = 1,
				areaLightShapeCapsuleLength = 5,
				areaLightShape = 0,
				usePhysicalLightUnit = false,
				twoSide = false,
				temperature = 500,
				spotLightOuterAngle = 45,
				spotLightInnerAngle = 0,
				radius = 40,
				punctualLightUnit = 2,
				needTodEVMapping = false,
				mainLightRange = 3,
				color = {
					b = 1,
					g = 1,
					r = 1,
					a = 1
				}
			},
			dynamicInputs = {
				"colorDynamicVInput",
				"intensityDynamicVInput",
				"positionDynamicVInput",
				"radiusDynamicVInput",
				"rotationDynamicVInput",
				"temperatureDynamicVInput"
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020016,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					692.226,
					120.636,
					-172.746
				},
				rotationVInput = {
					0,
					128,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -598068789
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 77
					}
				}
			}
		},
		[99] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					186.143,
					0
				},
				targetPositionVInput = {
					692.989,
					120.636,
					-172.517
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
		[101] = {
			kind = 19,
			inputs = {
				autoPathfindingVInput = true,
				staticIdVInput = -1938890286,
				targetEulerAngleVInput = {
					0,
					79.951,
					0
				},
				targetPositionVInput = {
					696.948,
					120.636,
					-172.616
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[102] = {
			kind = 16,
			inputs = {
				slotParamVInput = 5020055,
				virtualEntityTypeVInput = 2,
				positionVInput = {
					692.974,
					120.636,
					-176.381
				},
				rotationVInput = {
					0,
					340.33,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1863614025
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
		[104] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					692.368,
					122.372,
					-178.3
				},
				rotationVInput = {
					8.932,
					5.711,
					0.004
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91659796,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[105] = {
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
						nodeId = 104
					}
				}
			}
		},
		[106] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					692.203,
					122.324,
					-174.573
				},
				rotationVInput = {
					6.688,
					156.693,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693850,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[107] = {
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
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 106
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 141
					}
				}
			}
		},
		[109] = {
			kind = 19,
			inputs = {
				autoPathfindingVInput = true,
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					186.143,
					0
				},
				targetPositionVInput = {
					693.086,
					120.636,
					-173.645
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[111] = {
			kind = 22,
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
		[112] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					691.548,
					122.353,
					-176.462
				},
				rotationVInput = {
					10.422,
					24.275,
					0.004
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693851,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[113] = {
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
						nodeId = 16
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 112
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 145
					}
				}
			}
		},
		[114] = {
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
						nodeId = 18
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 115
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 142
					}
				}
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					691.966,
					122.222,
					-174.997
				},
				rotationVInput = {
					5.656,
					145.463,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[116] = {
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
						nodeId = 20
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 132
					}
				},
				["2"] = {
					{
						portId = "Stop",
						nodeId = 142
					}
				}
			}
		},
		[118] = {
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
						nodeId = 120
					}
				}
			}
		},
		[120] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					692.368,
					122.372,
					-178.3
				},
				rotationVInput = {
					8.932,
					5.711,
					0.004
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693853,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[121] = {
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
						nodeId = 28
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 122
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[122] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					691.708,
					122.346,
					-174.794
				},
				rotationVInput = {
					6.917,
					141.338,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693854,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[123] = {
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
						nodeId = 43
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 124
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					691.708,
					122.346,
					-174.794
				},
				rotationVInput = {
					6.917,
					141.338,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693855,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[126] = {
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
						nodeId = 29
					}
				}
			}
		},
		[128] = {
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
						nodeId = 30
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 129
					}
				}
			}
		},
		[129] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					692.368,
					122.372,
					-178.3
				},
				rotationVInput = {
					8.932,
					5.711,
					0.004
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[130] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					691.708,
					122.346,
					-174.794
				},
				rotationVInput = {
					6.917,
					141.338,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693859,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[131] = {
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
						nodeId = 32
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 130
					}
				}
			}
		},
		[132] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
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
					692.368,
					122.372,
					-178.3
				},
				rotationVInput = {
					8.932,
					5.711,
					0.004
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 91693860,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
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
						portId = "In",
						nodeId = 134
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		},
		[134] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.3
				},
				positionVInput = {
					691.966,
					122.222,
					-174.997
				},
				rotationVInput = {
					5.656,
					145.463,
					0
				}
			},
			fields = {
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 181,
				fStop = 30,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1
			},
			flowIn = {
				In = 0
			}
		},
		[135] = {
			kind = 12,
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
		[136] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1863614025,
				staticIdVInput = -598068789
			},
			flowIn = {
				In = 0
			}
		},
		[137] = {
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
						nodeId = 138
					}
				}
			}
		},
		[138] = {
			kind = 19,
			inputs = {
				autoPathfindingVInput = true,
				staticIdVInput = -598068789,
				targetEulerAngleVInput = {
					0,
					182.852,
					0
				},
				targetPositionVInput = {
					692.296,
					120.636,
					-173.569
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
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
						nodeId = 140
					}
				}
			}
		},
		[140] = {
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
						nodeId = 109
					}
				}
			}
		},
		[141] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1863614025,
				playableStateVInput = "Story_Mock"
			},
			fields = {
				templateId = 5020055,
				processingTime = 9.5,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1863614025,
				playableStateVInput = "Story_Applause"
			},
			fields = {
				templateId = 5020055,
				processingTime = 8.133,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[143] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1863614025,
				playableStateVInput = "Talk_Shrug"
			},
			fields = {
				templateId = 5020055,
				processingTime = 4.667,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1863614025,
				playableStateVInput = "Talk_Crossingarms"
			},
			fields = {
				templateId = 5020055,
				processingTime = 11.867,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[145] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Story_Akimbo01_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 151006,
				processingTime = 1.667,
				playAniType = 1,
				isLooping = false,
				entityType = 0,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		}
	}
}
