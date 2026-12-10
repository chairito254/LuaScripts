-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91443337.lua

return {
	schema = 1,
	startNodeId = 48,
	dialogueId = 91443337,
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
		[2] = {
			kind = 22,
			inputs = {
				blendVInput = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 130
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
		[4] = {
			kind = 45,
			inputs = {
				timelineResIdVInput = "$P_TL_Water3_P3_HotAirBalloon01.prefab"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 7
					}
				},
				PreFinish = {
					{
						portId = "In",
						nodeId = 6
					}
				},
				StartPlay = {
					{
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		[5] = {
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
						nodeId = 156
					}
				}
			}
		},
		[6] = {
			kind = 22,
			inputs = {
				blendVInput = 1
			},
			flowIn = {
				In = 0
			}
		},
		[7] = {
			kind = 10,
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
		[9] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004221,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004222,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[11] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004223,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 2,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 61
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
		[14] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004226,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				dialogueIdVInput = 9004227,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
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
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[16] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004228,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[17] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004229,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004230,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[19] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004231,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[20] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004232,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[21] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004233,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 93
					}
				}
			}
		},
		[22] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004234,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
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
		[23] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004235,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 95
					}
				}
			}
		},
		[24] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004236,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				dialogueIdVInput = 9004237,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 100
					}
				}
			}
		},
		[26] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004238,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 98
					}
				}
			}
		},
		[27] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004239,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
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
		[28] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004240,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[29] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004241,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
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
		[30] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004242,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				dialogueIdVInput = 9004243,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 102
					}
				}
			}
		},
		[32] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004244,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 104
					}
				}
			}
		},
		[33] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004245,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				dialogueIdVInput = 9004246,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[35] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004247,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[36] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004248,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[37] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004249,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 9.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[38] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004250,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[39] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004251,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[40] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004252,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[41] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004253,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[42] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004254,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 4.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
		[43] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004255,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[44] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004256,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 120
					}
				}
			}
		},
		[45] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004257,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 122
					}
				}
			}
		},
		[46] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9004258,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				portCount = 1,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0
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
				}
			}
		},
		[48] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 49
					}
				}
			}
		},
		[49] = {
			kind = 22,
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
		[50] = {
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
						nodeId = 51
					}
				}
			}
		},
		[51] = {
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
						nodeId = 58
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
						nodeId = 124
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
						nodeId = 53
					}
				},
				["5"] = {
					{
						portId = "In",
						nodeId = 54
					}
				},
				["6"] = {
					{
						portId = "In",
						nodeId = 56
					}
				},
				["7"] = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[52] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					690.347,
					145.879,
					-99.802
				},
				rotationVInput = {
					0,
					202.3,
					0
				}
			},
			fields = {
				entityId = -1912790590,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[53] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020034,
				positionVInput = {
					689.792,
					145.881,
					-99.829
				},
				rotationVInput = {
					0,
					176.04,
					0
				}
			},
			fields = {
				entityId = -770228986,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[54] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					691.295,
					146,
					-100.866
				},
				rotationVInput = {
					0,
					212.844,
					0
				}
			},
			fields = {
				entityId = -1908606096,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			}
		},
		[56] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					216.123,
					0
				},
				targetPositionVInput = {
					690.837,
					145.874,
					-100.311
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
		[58] = {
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
						portId = "In",
						nodeId = 154
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 59
					}
				}
			}
		},
		[59] = {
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
						nodeId = 60
					}
				}
			}
		},
		[60] = {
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
						nodeId = 72
					}
				}
			}
		},
		[61] = {
			kind = 7,
			fields = {
				dialogueId = 9004224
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
		[62] = {
			kind = 7,
			fields = {
				dialogueId = 9004225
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
		[72] = {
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
						nodeId = 9
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 132
					}
				}
			}
		},
		[73] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.4
				},
				positionVInput = {
					687.317,
					147.426,
					-101.024
				},
				rotationVInput = {
					8.404,
					74.565,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678444,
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
						nodeId = 10
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 73
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 133
					}
				}
			}
		},
		[75] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678452,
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
		[76] = {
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
						nodeId = 11
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 75
					}
				}
			}
		},
		[77] = {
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
						nodeId = 14
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 78
					}
				}
			}
		},
		[78] = {
			kind = 3,
			inputs = {
				fovVInput = 60,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.4,
					0
				},
				positionVInput = {
					680.933,
					151.558,
					-86.628
				},
				rotationVInput = {
					332.651,
					164.061,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678472,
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
		[80] = {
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
						nodeId = 89
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 134
					}
				}
			}
		},
		[82] = {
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
						nodeId = 17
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
						nodeId = 135
					}
				}
			}
		},
		[83] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678571,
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
		[84] = {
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
						nodeId = 90
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 136
					}
				}
			}
		},
		[88] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.4
				},
				positionVInput = {
					690.588,
					147.743,
					-97.69
				},
				rotationVInput = {
					12.071,
					185.26,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678546,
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
		[89] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678565,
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
		[90] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678577,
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
		[91] = {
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
						nodeId = 21
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 92
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 137
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 136
					}
				}
			}
		},
		[92] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678580,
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
		[93] = {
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
						nodeId = 22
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
						portId = "In",
						nodeId = 138
					}
				}
			}
		},
		[94] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					690.364,
					147.484,
					-98.564
				},
				rotationVInput = {
					12.3,
					182.395,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678595,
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
						nodeId = 24
					}
				},
				["1"] = {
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
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678598,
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
		[98] = {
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
						nodeId = 27
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 128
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
		[100] = {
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
						nodeId = 101
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[101] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.4
				},
				positionVInput = {
					688.841,
					147.468,
					-101.076
				},
				rotationVInput = {
					10.352,
					77.315,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678602,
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
		[102] = {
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
						nodeId = 125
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
		[104] = {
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
						nodeId = 33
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
		[106] = {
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
						nodeId = 35
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 107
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
		[107] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.4
				},
				positionVInput = {
					688.604,
					146.583,
					-101.7
				},
				rotationVInput = {
					8.862,
					31.135,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678614,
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
						nodeId = 36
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
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[109] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678662,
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
		[110] = {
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
						nodeId = 37
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 111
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
		[111] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					688.841,
					147.468,
					-101.076
				},
				rotationVInput = {
					10.352,
					77.315,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678615,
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
						nodeId = 38
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 113
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[113] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678664,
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
						nodeId = 39
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 126
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[116] = {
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
						nodeId = 117
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 148
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 149
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 152
					}
				}
			}
		},
		[117] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					688.841,
					147.468,
					-101.076
				},
				rotationVInput = {
					10.352,
					77.315,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678668,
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
						nodeId = 43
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
						nodeId = 150
					}
				}
			}
		},
		[119] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					692.084,
					147.79,
					-97.171
				},
				rotationVInput = {
					10.123,
					208.751,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678669,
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
		[120] = {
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
						nodeId = 45
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 127
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[122] = {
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
						nodeId = 46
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
		[123] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.3,
					0
				},
				positionVInput = {
					710.688,
					160.123,
					-46.099
				},
				rotationVInput = {
					354.195,
					198.896,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678628,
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
		[124] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020054,
				positionVInput = {
					689.7,
					145.917,
					-101.489
				},
				rotationVInput = {
					0,
					35.6,
					0
				}
			},
			fields = {
				entityId = -1862897168,
				ignoreGravity = false
			},
			flowIn = {
				In = 0
			}
		},
		[125] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678660,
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
		[126] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 44,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.4
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678667,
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
		[127] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.02,
					147.224,
					-100.322
				},
				rotationVInput = {
					0.956,
					65.283,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678671,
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
		[128] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678674,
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
		[129] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 22,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0,
					0.2
				},
				positionVInput = {
					689.852,
					147.445,
					-99.831
				},
				rotationVInput = {
					5.883,
					185.719,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91678675,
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
		[130] = {
			kind = 12,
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
		[132] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Lefthand"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug_Start",
				staticIdVInput = -1912790590,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 0.833,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[134] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Lefthand"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2
			},
			flowIn = {
				In = 0
			}
		},
		[135] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playableStateVInput = "Emotion_Shock"
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 0.833
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Normal"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 1.5
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[137] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk_Shrug_Start",
				staticIdVInput = -1912790590,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 0.833,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Lefthand"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2
			},
			flowIn = {
				In = 0
			}
		},
		[140] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1908606096,
				playableStateVInput = "EnvBehav_Confused"
			},
			fields = {
				templateId = 5020022,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 3.733
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Normal"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 8
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playableStateVInput = "Emotion_ShakeHead"
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2.367
			},
			flowIn = {
				In = 0
			}
		},
		[143] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Excited_Start",
				staticIdVInput = -770228986,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020034,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 0.167,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1862897168,
				playableStateVInput = "Talk_Introduce"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2.7
			},
			flowIn = {
				In = 0
			}
		},
		[145] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Talk_Introduce"
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2.7
			},
			flowIn = {
				In = 0
			}
		},
		[146] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Akimbo01_Start",
				staticIdVInput = -1862897168,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 1.7,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1912790590,
				playableStateVInput = "Emotion_ShakeHead"
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 2.367
			},
			flowIn = {
				In = 0
			}
		},
		[148] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1908606096,
				playableStateVInput = "Behav_Love"
			},
			fields = {
				templateId = 5020022,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 4.5
			},
			flowIn = {
				In = 0
			}
		},
		[149] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1912790590,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[150] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Story_Akimbo02_Start",
				staticIdVInput = -1862897168,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020054,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 1.7,
				aniStateList = {
					"Story_Akimbo02_Start",
					"Story_Akimbo02_Loop",
					"Story_Akimbo02_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Emotion_Excited_Start",
				staticIdVInput = -1912790590,
				playStartLoopEndVInput = true
			},
			fields = {
				templateId = 5020016,
				entityType = 2,
				playAniType = 1,
				isLooping = false,
				processingTime = 1.7,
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
		[152] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1912790590,
				staticIdVInput = -1908606096
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
			kind = 10,
			inputs = {
				resumeNearbyMonsterAIVInput = false,
				enablePlayerMoveVInput = false,
				showTopLogoVInput = false,
				showAllUIVInput = false
			},
			flowIn = {
				In = 0
			}
		},
		[154] = {
			kind = 12,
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
			kind = 10,
			inputs = {
				resumeNearbyMonsterAIVInput = false,
				enablePlayerMoveVInput = false,
				showTopLogoVInput = false,
				showAllUIVInput = false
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
		[156] = {
			kind = 66,
			fields = {
				entityIdList = {
					"-1912790590",
					"-770228986",
					"-1908606096",
					"-1862897168",
					"-694371282"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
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
						nodeId = 158
					}
				}
			}
		},
		[158] = {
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
						nodeId = 50
					}
				}
			}
		},
		[159] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 504004,
				positionVInput = {
					691.26,
					146.119,
					-106.42
				},
				rotationVInput = {
					0,
					265.938,
					0
				}
			},
			fields = {
				entityId = -694371282,
				ignoreGravity = true
			},
			flowIn = {
				In = 0
			}
		}
	}
}
