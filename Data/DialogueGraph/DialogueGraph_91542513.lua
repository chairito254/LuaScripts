-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91542513.lua

return {
	startNodeId = 1,
	dialogueId = 91542513,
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
						nodeId = 2,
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
					hideInteractionSign = true,
					showHud = true,
					hideAllUI = true,
					disableSpaceFollow = true,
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
					toplogoComList = {
						teamSpeech = true,
						quest = true,
						photo = true,
						petFertility = true,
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
						vlog = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						nodeId = 13,
						portId = "In"
					}
				},
				Out = {
					{
						nodeId = 3,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 13,
			valueIn = {
				npcIdVInput = {
					nodeId = 35,
					portId = "EntityID"
				}
			},
			fields = {
				resetOrientation = true,
				reactPreset = 0,
				nodeMode = 0,
				enableGroupLookAt = true,
				enableDefaultLookAt = true,
				cameraPreset = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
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
				dialogueIdVInput = 519000103,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				dialogueIdVInput = 519000104,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 4,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 6.25,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 6,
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
						nodeId = 20,
						portId = "In"
					}
				},
				["3"] = {
					{
						nodeId = 29,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000105
			},
			flowIn = {
				In = 0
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
				dialogueIdVInput = 519000106,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 5.75,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 8,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000107
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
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
				dialogueIdVInput = 519000108,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 7.25,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000109,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 11,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000110,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 13,
						portId = "In"
					}
				}
			}
		},
		{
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
		{
			kind = 7,
			fields = {
				dialogueId = 519000111
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 15,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000112,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000113,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 17,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000114,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 18,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000115,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				dialogueIdVInput = 519000116,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000117
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 21,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000118,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 22,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000119,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 2,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 3.88,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				},
				["1"] = {
					{
						nodeId = 28,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000120
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 24,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000122,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 9,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 25,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000123,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 7.75,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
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
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000124,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 27,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000125,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000121
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 24,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519000126
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						nodeId = 30,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000127,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 31,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000128,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 32,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000129,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 33,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000130,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 34,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519000131,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190001,
				matchAudioDuration = true,
				duration = 0,
				disableCamera = false,
				animOutName = "UI_Ani_Dialogue_Hide",
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				animLoopEInvoke = -1,
				chatType = 3
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						nodeId = 12,
						portId = "In"
					}
				}
			}
		},
		{
			kind = 9,
			inputs = {
				staticIdVInput = 91432109
			},
			fields = {
				entityType = 2
			}
		}
	}
}
