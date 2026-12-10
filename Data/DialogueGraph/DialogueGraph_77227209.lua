-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_77227209.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 77227209,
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
						nodeId = 2,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 101,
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
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 400102,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 4,
				skipTime = 0,
				npcStaticId = -1,
				anim = "Emotion_Anger_Start",
				activePanelAnim = false,
				duration = 4,
				animCfg = {
					"Emotion_Anger_Start",
					"Emotion_Anger_Loop",
					"Emotion_Anger_End",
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
						nodeId = 8,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 3,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 6,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 10,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 112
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 103,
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
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 400102,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				anim = "Emotion_Anger_Start",
				activePanelAnim = false,
				duration = 3,
				animCfg = {
					"Emotion_Anger_Start",
					"Emotion_Anger_Loop",
					"Emotion_Anger_End",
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
						nodeId = 5,
						portId = "1"
					}
				}
			}
		},
		{
			kind = 30,
			fields = {
				executeOnce = false,
				portCount = 3
			},
			flowIn = {
				["1"] = 0,
				["0"] = 0,
				["2"] = 0
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 113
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 104,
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
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 400102,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				anim = "Emotion_Anger_Start",
				activePanelAnim = false,
				duration = 4,
				animCfg = {
					"Emotion_Anger_Start",
					"Emotion_Anger_Loop",
					"Emotion_Anger_End",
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
						nodeId = 5,
						portId = "2"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 111
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 9,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 102,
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
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 400102,
				animInName = "UI_Ani_Dialogue_Show",
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				anim = "Emotion_Anger_Start",
				activePanelAnim = false,
				duration = 4,
				animCfg = {
					"Emotion_Anger_Start",
					"Emotion_Anger_Loop",
					"Emotion_Anger_End",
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
						nodeId = 5,
						portId = "0"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 114
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 11,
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
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 10,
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
		}
	}
}
