-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91627206.lua

return {
	dialogueId = 91627206,
	schema = 1,
	startNodeId = 8,
	nodes = {
		[8] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 21
					}
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 2610003,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				chatType = 2,
				blackScreenPlayType = 0,
				activePanelAnim = false,
				animInName = "UI_Ani_Dialogue_Show",
				disableCamera = false,
				duration = 7.88,
				npcId = 0,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				blackScreenIntervalTime = 2,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1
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
				}
			}
		},
		[11] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "End",
						nodeId = 13
					}
				}
			}
		},
		[13] = {
			kind = 6,
			fields = {
				retFlag = 1
			},
			flowIn = {
				End = 0
			}
		},
		[16] = {
			kind = 6,
			fields = {
				retFlag = 2
			},
			flowIn = {
				End = 0
			}
		},
		[18] = {
			kind = 27,
			fields = {
				uid = 200,
				param = {
					helpId = 899
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						portId = "In",
						nodeId = 19
					}
				}
			}
		},
		[19] = {
			kind = 32,
			fields = {
				eventName = "quickEnterControlMode",
				eventParam = {
					[3] = {
						1064
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "End",
						nodeId = 16
					}
				}
			}
		},
		[21] = {
			kind = 25,
			fields = {
				condition = {
					"HAS_PET_RACE",
					1064100,
					nil,
					">=",
					1
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				False = {
					{
						portId = "In",
						nodeId = 10
					}
				},
				True = {
					{
						portId = "In",
						nodeId = 18
					}
				}
			}
		}
	}
}
