-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91031261.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91031261,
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
				fadeInTimeVInput = 1,
				enableFadeOutVInput = true,
				enableFadeInVInput = true,
				dialogueIdVInput = 651601,
				fadeOutTimeVInput = 1,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				animLoopEInvoke = -1,
				blackScreenPlayType = 0,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				blackScreenIntervalTime = 2,
				chatType = 5,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = -1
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
			kind = 45,
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 0,
						portId = "End"
					}
				}
			}
		}
	}
}
