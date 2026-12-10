-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91927005.lua

return {
	schema = 1,
	startNodeId = 100,
	dialogueId = 91927005,
	nodes = {
		[100] = {
			kind = 8,
			flowOut = {
				Start = {
					{
						portId = "In",
						nodeId = 101
					}
				}
			}
		},
		[101] = {
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					hideInteractionSign = false,
					showHud = true,
					hideAllUI = false,
					disableSpaceFollow = false,
					applyStateConflict = true,
					pauseNearbyMonsterAI = false,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = false,
					blockEvent = false,
					modeType = 2,
					blockCameraZoom = false,
					hideTopLogo = false,
					hideMarkShare = false
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "In",
						nodeId = 107
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 102
					}
				}
			}
		},
		[102] = {
			kind = 29,
			inputs = {
				staticIdVInput = 91629110
			},
			fields = {
				duration = 4,
				emojiName = "Happy"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 103
					}
				}
			}
		},
		[103] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 91927071,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				npcId = 1105110391,
				npcStaticId = 91629110,
				portCount = 1,
				skipTime = 0,
				duration = 6.6,
				disableCamera = true,
				chatType = 3,
				blackScreenPlayType = 0,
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
						nodeId = 104
					}
				}
			}
		},
		[104] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 105
					}
				}
			}
		},
		[105] = {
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
						portId = "End",
						nodeId = 106
					}
				}
			}
		},
		[106] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[107] = {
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
						portId = "End",
						nodeId = 108
					}
				}
			}
		},
		[108] = {
			kind = 6,
			fields = {
				retFlag = 1
			},
			flowIn = {
				End = 0
			}
		}
	}
}
