-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_52159976.lua

return {
	dialogueId = 52159976,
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
						nodeId = 2
					}
				}
			}
		},
		{
			kind = 4,
			fields = {
				delayTime = 5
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
			kind = 19,
			inputs = {
				moveTypeVInput = 2
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 9
				},
				targetPositionVInput = {
					portId = "OutPosition",
					nodeId = 5
				}
			},
			fields = {
				finishToSteer = false,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							time = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0,
							value = 0,
							weightedMode = 0
						},
						{
							time = 1,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1,
							value = 1,
							weightedMode = 0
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
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		{
			kind = 44,
			fields = {
				variableName = "SceneID"
			}
		},
		{
			kind = 43,
			valueIn = {
				dialogsetIDVInput = {
					portId = "Value",
					nodeId = 6
				},
				sceneIDVinput = {
					portId = "Value",
					nodeId = 4
				},
				slotIDVInput = {
					portId = "Value",
					nodeId = 7
				}
			}
		},
		{
			kind = 44,
			fields = {
				variableName = "DialogSetID"
			}
		},
		{
			kind = 44,
			fields = {
				variableName = "SlotID"
			}
		},
		{
			kind = 44,
			fields = {
				variableName = "StaticID"
			}
		},
		{
			kind = 9,
			valueIn = {
				staticIdVInput = {
					portId = "Value",
					nodeId = 8
				}
			},
			fields = {
				entityType = 2
			}
		}
	},
	blackboard = {
		DialogSetID = 0,
		SceneID = 3000,
		StaticID = 0,
		SlotID = 0
	}
}
