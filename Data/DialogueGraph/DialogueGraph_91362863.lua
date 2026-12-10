-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91362863.lua

return {
	startNodeId = 1,
	dialogueId = 91362863,
	schema = 1,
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
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		[3] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003080,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.12,
				matchAudioDuration = true,
				blackScreenIntervalTime = 2,
				skipTime = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				disableCamera = false,
				chatType = 6,
				blackScreenPlayType = 0,
				portCount = 1,
				npcStaticId = -1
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
				dialogueIdVInput = 9003081,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.38,
				matchAudioDuration = true,
				blackScreenIntervalTime = 2,
				skipTime = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				npcId = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				disableCamera = false,
				chatType = 6,
				blackScreenPlayType = 0,
				portCount = 1,
				npcStaticId = -1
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
		}
	}
}
