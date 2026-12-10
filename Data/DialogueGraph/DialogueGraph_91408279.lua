-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91408279.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91408279,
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
						nodeId = 43,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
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
					applyStateConflict = true,
					pauseNearbyMonsterAI = true,
					toplogoComList = {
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
						petFertility = true,
						petExchange = true,
						petChat = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 176,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 46,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605001,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 3.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 55,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605125,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = 5020027,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 2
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
				},
				["1"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 6605003
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605005,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 78,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605006,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 11.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 79,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605007,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 80,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605008,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 104,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605009,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 81,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605010,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 82,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605011,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605012,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 83,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605013,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 10.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 84,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605014,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 16,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 6605015
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 147,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605017,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 85,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605018,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 6.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 19,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605019,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 8.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 86,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605020,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 1.5,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 6605021
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 87,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605022,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 7.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0.5,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 23,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605023,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 88,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605024,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 144,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605025,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 166,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605026,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 89,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605027,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 28,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605028,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605029,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 90,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605030,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 183,
						portId = "In"
					}
				}
			}
		},
		[32] = {
			kind = 7,
			fields = {
				dialogueId = 6605016
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 147,
						portId = "In"
					}
				}
			}
		},
		[33] = {
			kind = 7,
			fields = {
				dialogueId = 6605004
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 77,
						portId = "In"
					}
				}
			}
		},
		[36] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 171,
						portId = "In"
					}
				}
			}
		},
		[37] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 1.5
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[38] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6605001,
					0,
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					true,
					false,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						nodeId = 39,
						portId = "In"
					}
				}
			}
		},
		[39] = {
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
						nodeId = 0,
						portId = "End"
					}
				}
			}
		},
		[40] = {
			kind = 1,
			inputs = {
				disablePresetLookAtVInput = true,
				dialogueIdVInput = 6605126,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 4,
				disableCamera = false,
				chatType = 5,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 36,
						portId = "In"
					}
				}
			}
		},
		[41] = {
			kind = 24,
			inputs = {
				switchToPlayerVInput = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 2,
						portId = "In"
					}
				}
			}
		},
		[42] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 6605002,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true,
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				skipTime = 0,
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 76,
						portId = "In"
					}
				}
			}
		},
		[43] = {
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 41,
						portId = "In"
					}
				}
			}
		},
		[45] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			}
		},
		[46] = {
			kind = 2,
			fields = {
				portCount = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 48,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 62,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 49,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 56,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 58,
						portId = "In"
					}
				}
			}
		},
		[48] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					1085.676,
					101.68,
					-763.801
				},
				rotationVInput = {
					0,
					176.97,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1737963289
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 64,
						portId = "In"
					}
				}
			}
		},
		[49] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					169.783,
					0
				},
				targetPositionVInput = {
					1085.04,
					102.192,
					-762.982
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 75,
						portId = "In"
					}
				}
			}
		},
		[54] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 69,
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
						nodeId = 59,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 71,
						portId = "In"
					}
				}
			}
		},
		[55] = {
			kind = 2,
			fields = {
				portCount = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 131,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 42,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 133,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 154,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[56] = {
			kind = 4,
			fields = {
				delayTime = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 142,
						portId = "In"
					}
				}
			}
		},
		[57] = {
			kind = 15,
			inputs = {
				lookAtDurationVInput = 1,
				staticIdVInput = 91351894,
				lookAtEntityStaticIdVInput = -1737963289
			},
			flowIn = {
				In = 0
			}
		},
		[58] = {
			kind = 4,
			fields = {
				delayTime = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 57,
						portId = "In"
					}
				}
			}
		},
		[59] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1737963289,
				playableStateVInput = "Talk_Shrug_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 0.833,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Talk_Shrug_Start",
					"Talk_Shrug_Loop",
					"Talk_Shrug_End"
				}
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[62] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.621,
					103.339,
					-776.58
				},
				rotationVInput = {
					14.104,
					13.111,
					0
				}
			},
			fields = {
				cameraId = 91681089,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 320,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 312,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 63,
						portId = "In"
					}
				}
			}
		},
		[63] = {
			kind = 3,
			inputs = {
				fovVInput = 40,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.407,
					103.094,
					-775.871
				},
				rotationVInput = {
					15.479,
					15.517,
					0
				}
			},
			fields = {
				cameraId = 91682287,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[64] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 45,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 68,
						portId = "In"
					}
				}
			}
		},
		[68] = {
			kind = 19,
			inputs = {
				maxLimitTimeVInput = 10,
				staticIdVInput = -1737963289,
				speedVInput = 0.9,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					122.88,
					0
				},
				targetPositionVInput = {
					1086.657,
					101.039,
					-770.174
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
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
						nodeId = 54,
						portId = "In"
					}
				}
			}
		},
		[69] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91351894,
				lookAtEntityStaticIdVInput = -1737963289
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 70,
						portId = "In"
					}
				}
			}
		},
		[70] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91351896,
				lookAtEntityStaticIdVInput = -1737963289
			},
			flowIn = {
				In = 0
			}
		},
		[71] = {
			kind = 4,
			fields = {
				delayTime = 1
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 72,
						portId = "In"
					}
				}
			}
		},
		[72] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1737963289,
				lookAtEntityStaticIdVInput = 91351894
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 175,
						portId = "In"
					}
				}
			}
		},
		[73] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351894,
				playableStateVInput = "Talk"
			},
			fields = {
				entityType = 2,
				templateId = 5020027,
				processingTime = 14,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[74] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Emotion_Angry"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 2.3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[75] = {
			kind = 14,
			inputs = {
				staticIdVInput = 91351894,
				targetEulerAngleVInput = {
					0,
					171.625,
					0
				},
				targetPositionVInput = {
					1088.05,
					101.039,
					-767.85
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[76] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						nodeId = 4,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 91,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 59,
						portId = "Stop"
					}
				}
			}
		},
		[77] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["1"] = {
					{
						nodeId = 6,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 97,
						portId = "In"
					}
				}
			}
		},
		[78] = {
			kind = 2,
			fields = {
				portCount = 5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 138,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 7,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 92,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 74,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 169,
						portId = "In"
					}
				}
			}
		},
		[79] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 95,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 8,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 73,
						portId = "In"
					}
				}
			}
		},
		[80] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 145,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 9,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 103,
						portId = "In"
					}
				}
			}
		},
		[81] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 106,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		[82] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 108,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 159,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 170,
						portId = "In"
					}
				}
			}
		},
		[83] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 112,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 14,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 160,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 153,
						portId = "In"
					}
				}
			}
		},
		[84] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 110,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 15,
						portId = "In"
					}
				}
			}
		},
		[85] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 115,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 18,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 161,
						portId = "In"
					}
				}
			}
		},
		[86] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 116,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 20,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 152,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 161,
						portId = "Stop"
					}
				}
			}
		},
		[87] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 118,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 22,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 151,
						portId = "In"
					}
				}
			}
		},
		[88] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 120,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 24,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 163,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 162,
						portId = "Stop"
					}
				}
			}
		},
		[89] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 122,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		[90] = {
			kind = 2,
			fields = {
				portCount = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 124,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 30,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 167,
						portId = "In"
					}
				}
			}
		},
		[91] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91351894,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 134,
						portId = "In"
					}
				}
			}
		},
		[92] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1737963289,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 93,
						portId = "In"
					}
				}
			}
		},
		[93] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 168,
						portId = "In"
					}
				}
			}
		},
		[95] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.483,
					102.46,
					-769.966
				},
				rotationVInput = {
					351.587,
					4.516,
					0
				}
			},
			fields = {
				cameraId = 91681752,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 96,
						portId = "In"
					}
				}
			}
		},
		[96] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.464,
					102.477,
					-769.874
				},
				rotationVInput = {
					350.556,
					5.204,
					0
				}
			},
			fields = {
				cameraId = 91681755,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[97] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1737963289,
				lookAtEntityStaticIdVInput = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 98,
						portId = "In"
					}
				}
			}
		},
		[98] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = -1737963289
			},
			flowIn = {
				In = 0
			}
		},
		[103] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1737963289,
				playableStateVInput = "Emotion_Think_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 2.167,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Think_Start",
					"Emotion_Think_Loop",
					"Emotion_Think_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[104] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 10,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 105,
						portId = "In"
					}
				}
			}
		},
		[105] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Story_Shakehead"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 2.3,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[106] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.568,
					102.251,
					-771.22
				},
				rotationVInput = {
					353.822,
					122.087,
					0
				}
			},
			fields = {
				cameraId = 91682117,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 100,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 200,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 107,
						portId = "In"
					}
				}
			}
		},
		[107] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.706,
					102.276,
					-771.382
				},
				rotationVInput = {
					352.447,
					118.65,
					0
				}
			},
			fields = {
				cameraId = 91683013,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[108] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1085.923,
					103.08,
					-775.782
				},
				rotationVInput = {
					12.729,
					15.861,
					0
				}
			},
			fields = {
				cameraId = 91682141,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 280,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 400,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 109,
						portId = "In"
					}
				}
			}
		},
		[109] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1085.527,
					102.913,
					-775.896
				},
				rotationVInput = {
					10.667,
					21.017,
					0
				}
			},
			fields = {
				cameraId = 91683018,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[110] = {
			kind = 3,
			inputs = {
				fovVInput = 21,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1084.823,
					103.941,
					-781.558
				},
				rotationVInput = {
					11.354,
					16.033,
					-0.001
				}
			},
			fields = {
				cameraId = 91682137,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 600,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1060,
				fStop = 12
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 111,
						portId = "In"
					}
				}
			}
		},
		[111] = {
			kind = 3,
			inputs = {
				fovVInput = 21,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1083.251,
					104.304,
					-781.512
				},
				rotationVInput = {
					12.214,
					22.736,
					-0.001
				}
			},
			fields = {
				cameraId = 91682138,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[112] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.943,
					102.778,
					-771.668
				},
				rotationVInput = {
					12.901,
					115.556,
					0
				}
			},
			fields = {
				cameraId = 91683028,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 115,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 140,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 113,
						portId = "In"
					}
				}
			}
		},
		[113] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.79,
					102.807,
					-771.698
				},
				rotationVInput = {
					13.589,
					110.399,
					0
				}
			},
			fields = {
				cameraId = 91683033,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[114] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				blendTimeVInput = 15,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.594,
					102.29,
					-773.198
				},
				rotationVInput = {
					5.854,
					1.594,
					0
				}
			},
			fields = {
				cameraId = 91683030,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[115] = {
			kind = 3,
			inputs = {
				fovVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.484,
					102.29,
					-773.195
				},
				rotationVInput = {
					6.541,
					3.485,
					0
				}
			},
			fields = {
				cameraId = 91683229,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 120,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 140,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 114,
						portId = "In"
					}
				}
			}
		},
		[116] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.783,
					103.429,
					-777.57
				},
				rotationVInput = {
					17.198,
					10.532,
					0
				}
			},
			fields = {
				cameraId = 91683040,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 422,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 416,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 117,
						portId = "In"
					}
				}
			}
		},
		[117] = {
			kind = 3,
			inputs = {
				fovVInput = 35,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.53,
					103.29,
					-777.721
				},
				rotationVInput = {
					15.479,
					2.282,
					0
				}
			},
			fields = {
				cameraId = 91683044,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[118] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1083.939,
					102.419,
					-767.651
				},
				rotationVInput = {
					5.166,
					134.807,
					0
				}
			},
			fields = {
				cameraId = 91683045,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 120,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 256,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 119,
						portId = "In"
					}
				}
			}
		},
		[119] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				blendTimeVInput = 12,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1083.763,
					102.159,
					-767.81
				},
				rotationVInput = {
					3.791,
					132.229,
					0
				}
			},
			fields = {
				cameraId = 91683046,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[120] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.91,
					102.811,
					-771.445
				},
				rotationVInput = {
					14.62,
					122.259,
					0
				}
			},
			fields = {
				cameraId = 91683053,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 145,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 116,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 121,
						portId = "In"
					}
				}
			}
		},
		[121] = {
			kind = 3,
			inputs = {
				fovVInput = 30,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.975,
					102.762,
					-771.63
				},
				rotationVInput = {
					12.901,
					118.134,
					0
				}
			},
			fields = {
				cameraId = 91683058,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[122] = {
			kind = 3,
			inputs = {
				fovVInput = 37,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1082.565,
					106.369,
					-788.272
				},
				rotationVInput = {
					17.37,
					16.376,
					0
				}
			},
			fields = {
				cameraId = 91683119,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 900,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 1500,
				fStop = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 123,
						portId = "In"
					}
				}
			}
		},
		[123] = {
			kind = 3,
			inputs = {
				fovVInput = 37,
				blendTimeVInput = 20,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1085.388,
					105.248,
					-789.328
				},
				rotationVInput = {
					13.245,
					10.189,
					0
				}
			},
			fields = {
				cameraId = 91683122,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[124] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1085.828,
					103.24,
					-770.174
				},
				rotationVInput = {
					17.714,
					130.166,
					0
				}
			},
			fields = {
				cameraId = 91683129,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 200,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 290,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 125,
						portId = "In"
					}
				}
			}
		},
		[125] = {
			kind = 3,
			inputs = {
				fovVInput = 28,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1086.253,
					102.891,
					-770.956
				},
				rotationVInput = {
					14.276,
					123.978,
					0
				}
			},
			fields = {
				cameraId = 91683132,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[131] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.009,
					101.928,
					-772.281
				},
				rotationVInput = {
					355.54,
					1.079,
					0
				}
			},
			fields = {
				cameraId = 91690138,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 300,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 270,
				fStop = 12
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 132,
						portId = "In"
					}
				}
			}
		},
		[132] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.127,
					101.93,
					-772.252
				},
				rotationVInput = {
					354.509,
					359.703,
					0
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[133] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					134.684,
					0
				},
				targetPositionVInput = {
					1086.76,
					101.039,
					-769.087
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[134] = {
			kind = 15,
			inputs = {
				staticIdVInput = -1737963289,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 135,
						portId = "In"
					}
				}
			}
		},
		[135] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			}
		},
		[136] = {
			kind = 3,
			inputs = {
				fovVInput = 37,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1083.304,
					102.735,
					-766.603
				},
				rotationVInput = {
					8.604,
					130.853,
					0
				}
			},
			fields = {
				cameraId = 91683093,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 700,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 584,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 137,
						portId = "In"
					}
				}
			}
		},
		[137] = {
			kind = 3,
			inputs = {
				fovVInput = 37,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1082.905,
					103.168,
					-767.226
				},
				rotationVInput = {
					11.354,
					126.9,
					0
				}
			},
			fields = {
				cameraId = 91683094,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[138] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.807,
					102.698,
					-773.562
				},
				rotationVInput = {
					12.214,
					356.953,
					0
				}
			},
			fields = {
				cameraId = 91682990,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 150,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 170,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 139,
						portId = "In"
					}
				}
			}
		},
		[139] = {
			kind = 3,
			inputs = {
				fovVInput = 36,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1087.809,
					102.725,
					-773.466
				},
				rotationVInput = {
					11.526,
					355.922,
					0
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[142] = {
			kind = 19,
			inputs = {
				maxLimitTimeVInput = 10,
				staticIdVInput = 2,
				autoPathfindingVInput = true,
				speedVInput = 0.85,
				moveTypeVInput = 2,
				targetEulerAngleVInput = {
					0,
					145.053,
					0
				},
				targetPositionVInput = {
					1086.191,
					101.039,
					-768.488
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 136,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 164,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 163,
						portId = "Stop"
					}
				}
			}
		},
		[145] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1088.191,
					102.677,
					-774.234
				},
				rotationVInput = {
					8.948,
					347.328,
					0
				}
			},
			fields = {
				cameraId = 91690142,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 140,
				recombineQuality = 0,
				openDof = true,
				focalDistance = 270,
				fStop = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 146,
						portId = "In"
					}
				}
			}
		},
		[146] = {
			kind = 3,
			inputs = {
				fovVInput = 24,
				blendTimeVInput = 10,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				positionVInput = {
					1088.043,
					102.677,
					-774.264
				},
				rotationVInput = {
					8.776,
					348.875,
					0
				}
			},
			fields = {
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200,
				fStop = 4
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
			kind = 2,
			fields = {
				portCount = 4
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 148,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 149,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 160,
						portId = "Stop"
					}
				}
			}
		},
		[148] = {
			kind = 19,
			inputs = {
				maxLimitTimeVInput = 10,
				speedVInput = 0.85,
				autoPathfindingVInput = true,
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					164.438,
					0
				},
				targetPositionVInput = {
					1087.322,
					101.039,
					-770.238
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							inTangent = 0,
							inWeight = 0,
							weightedMode = 0,
							time = 0,
							outWeight = 0,
							value = 0,
							outTangent = 1
						},
						{
							inTangent = 1,
							inWeight = 0,
							weightedMode = 0,
							time = 1,
							outWeight = 0,
							value = 1,
							outTangent = 0
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[149] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			}
		},
		[150] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91351896,
				durationVInput = 0.5,
				targetEulerAngleVInput = {
					0,
					189.015,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
			kind = 26,
			inputs = {
				staticIdVInput = 91351896,
				durationVInput = 0.5,
				targetEulerAngleVInput = {
					0,
					338.645,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						nodeId = 162,
						portId = "In"
					}
				}
			}
		},
		[152] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						nodeId = 150,
						portId = "In"
					}
				}
			}
		},
		[153] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					134.684,
					0
				},
				targetPositionVInput = {
					1086.76,
					101.039,
					-769.087
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[154] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351894,
				playableStateVInput = "Emotion_Smile01"
			},
			fields = {
				entityType = 2,
				templateId = 5020027,
				processingTime = 9.933,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[159] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1737963289,
				playableStateVInput = "Praise_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 2.167,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Praise_Start",
					"Praise_Loop",
					"Praise_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[160] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Talk_Lefthand"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 9.333,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[161] = {
			kind = 5,
			inputs = {
				staticIdVInput = 2,
				playableStateVInput = "Talk"
			},
			fields = {
				entityType = 0,
				templateId = 303,
				processingTime = 9.967,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[162] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Story_Shakehead"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 1.167,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[163] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Talk_Righthand"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 11,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0,
				Stop = 1
			}
		},
		[164] = {
			kind = 5,
			inputs = {
				staticIdVInput = -1737963289,
				playableStateVInput = "Emotion_Confused_Start",
				playStartLoopEndVInput = true
			},
			fields = {
				entityType = 2,
				templateId = 5020016,
				processingTime = 2.167,
				playAniType = 1,
				isLooping = false,
				aniStateList = {
					"Emotion_Confused_Start",
					"Emotion_Confused_Loop",
					"Emotion_Confused_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Story_Nod"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 1.1,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[166] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 26,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 165,
						portId = "In"
					}
				}
			}
		},
		[167] = {
			kind = 5,
			inputs = {
				staticIdVInput = 91351896,
				playableStateVInput = "Talk_Introduce"
			},
			fields = {
				entityType = 2,
				templateId = 5020023,
				processingTime = 8.733,
				playAniType = 1,
				isLooping = false
			},
			flowIn = {
				In = 0
			}
		},
		[168] = {
			kind = 15,
			inputs = {
				staticIdVInput = 91351894,
				lookAtEntityStaticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			}
		},
		[169] = {
			kind = 28,
			inputs = {
				staticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			}
		},
		[170] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					138.569,
					0
				},
				targetPositionVInput = {
					1086.353,
					101.039,
					-769.08
				}
			},
			fields = {
				setRotation = true,
				setPosition = true
			},
			flowIn = {
				In = 0
			}
		},
		[171] = {
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 174,
						portId = "In"
					}
				}
			}
		},
		[172] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 38,
						portId = "In"
					}
				}
			}
		},
		[173] = {
			kind = 4,
			fields = {
				delayTime = 1.2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 172,
						portId = "In"
					}
				}
			}
		},
		[174] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 37,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 173,
						portId = "In"
					}
				}
			}
		},
		[175] = {
			kind = 15,
			inputs = {
				staticIdVInput = 2,
				lookAtEntityStaticIdVInput = 91351894
			},
			flowIn = {
				In = 0
			}
		},
		[176] = {
			kind = 2,
			fields = {
				portCount = 2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 181,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 177,
						portId = "In"
					}
				}
			}
		},
		[177] = {
			kind = 4,
			fields = {
				delayTime = 1.2
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 178,
						portId = "In"
					}
				}
			}
		},
		[178] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						nodeId = 179,
						portId = "In"
					}
				}
			}
		},
		[179] = {
			kind = 27,
			fields = {
				uid = 121,
				param = {
					6605001,
					0,
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					{
						0,
						0,
						0
					},
					true,
					false,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				CloseOut = {
					{
						nodeId = 180,
						portId = "In"
					}
				}
			}
		},
		[180] = {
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
						nodeId = 182,
						portId = "End"
					}
				}
			}
		},
		[181] = {
			kind = 21,
			inputs = {
				blendTimeVInput = 1.5
			},
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[182] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[183] = {
			kind = 2,
			fields = {
				portCount = 10
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 40,
						portId = "In"
					}
				},
				["1"] = {
					{
						nodeId = 184,
						portId = "In"
					}
				},
				["2"] = {
					{
						nodeId = 185,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 186,
						portId = "In"
					}
				},
				["4"] = {
					{
						nodeId = 187,
						portId = "In"
					}
				},
				["5"] = {
					{
						nodeId = 188,
						portId = "In"
					}
				},
				["6"] = {
					{
						nodeId = 189,
						portId = "In"
					}
				},
				["7"] = {
					{
						nodeId = 190,
						portId = "In"
					}
				}
			}
		},
		[184] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91351896
			},
			flowIn = {
				In = 0
			}
		},
		[185] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91656990
			},
			flowIn = {
				In = 0
			}
		},
		[186] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91656994
			},
			flowIn = {
				In = 0
			}
		},
		[187] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91656996
			},
			flowIn = {
				In = 0
			}
		},
		[188] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91656998
			},
			flowIn = {
				In = 0
			}
		},
		[189] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91657001
			},
			flowIn = {
				In = 0
			}
		},
		[190] = {
			kind = 20,
			inputs = {
				staticIdVInput = 91657001
			},
			flowIn = {
				In = 0
			}
		}
	}
}
