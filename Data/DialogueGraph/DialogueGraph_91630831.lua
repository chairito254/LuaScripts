-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91630831.lua

return {
	startNodeId = 0,
	dialogueId = 91630831,
	schema = 1,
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
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					enhanceAmbientIntensity = true,
					exitCatchMode = true,
					resetAllActions = true,
					blockEvent = true,
					modeType = 2,
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
					toplogoComList = {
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
						quest = true,
						photo = true,
						petFertility = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "End",
						nodeId = 13
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 16
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102407,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 2,
				skipTime = 0,
				portCount = 2,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 14
					}
				}
			}
		},
		[5] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102410,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 2,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		[6] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102411,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 2,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		[7] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102412,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 0,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 8
					}
				}
			}
		},
		[8] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102413,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 0,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[9] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102414,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 0,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
				}
			}
		},
		[10] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 56102415,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				disableCamera = false,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				duration = 0,
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5070100,
				matchAudioDuration = true,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				chatType = 3,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false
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
						nodeId = 12
					}
				}
			}
		},
		[12] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[13] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[14] = {
			kind = 7,
			fields = {
				dialogueId = 56102409
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 6
					}
				}
			}
		},
		[15] = {
			kind = 7,
			fields = {
				dialogueId = 56102408
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		[16] = {
			kind = 13,
			inputs = {
				staticIdVInput = 91631763
			},
			fields = {
				cameraPreset = 0,
				resetOrientation = true,
				reactPreset = 0,
				nodeMode = 0,
				enableGroupLookAt = true,
				enableDefaultLookAt = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 2
					}
				}
			}
		}
	}
}
