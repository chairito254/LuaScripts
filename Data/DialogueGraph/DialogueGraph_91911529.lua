-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91911529.lua

return {
	dialogueId = 91911529,
	schema = 1,
	startNodeId = 0,
	nodes = {
		[0] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 1
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 91911789,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 1,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 4.5,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				disableCamera = true,
				animInName = "UI_Ani_Dialogue_Show",
				matchAudioDuration = false,
				anim = "Struggle",
				activePanelAnim = false,
				npcId = 890251,
				npcStaticId = 91911103,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "End",
						nodeId = 2
					}
				}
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
		}
	}
}
