-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91927006.lua

return {
	schema = 1,
	startNodeId = 100,
	dialogueId = 91927006,
	nodes = {
		[100] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						nodeId = 101,
						portId = "In"
					}
				}
			}
		},
		[101] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91629110
			},
			fields = {
				duration = 5,
				emojiName = "Happy"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 102,
						portId = "End"
					}
				}
			}
		},
		[102] = {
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
