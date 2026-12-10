-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_80541069.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 80541069,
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
				dialogueIdVInput = 6201019,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 2,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false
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
				}
			}
		},
		{
			kind = 25,
			fields = {
				condition = {
					"TWIN_PET_CHOICE",
					nil,
					nil,
					"=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						nodeId = 8,
						portId = "In"
					}
				},
				True = {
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
				dialogueIdVInput = 6201168,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 79229255,
				npcId = 400204,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6201169,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 79229255,
				npcId = 400204,
				matchAudioDuration = true,
				duration = 3,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 6,
						portId = "0"
					}
				}
			}
		},
		{
			kind = 30,
			fields = {
				executeOnce = false,
				portCount = 2
			},
			flowIn = {
				["0"] = 0,
				["1"] = 0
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
				dialogueIdVInput = 6201020,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 2,
				npcId = 401059,
				matchAudioDuration = true,
				duration = 10,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6201170,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 79229255,
				npcId = 400204,
				matchAudioDuration = true,
				duration = 6,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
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
				dialogueIdVInput = 6201171,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 6,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1,
				npcStaticId = 79229255,
				npcId = 400204,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 6,
						portId = "1"
					}
				}
			}
		}
	}
}
