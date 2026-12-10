-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91546652.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91546652,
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
			kind = 11,
			fields = {
				onSkipStartConnected = true,
				modeInfo = {
					blockCameraZoom = true,
					hideTopLogo = true,
					hideMarkShare = true,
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
					toplogoComList = {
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
						petChat = true,
						npc = true,
						multiPlayer = true,
						combat = true,
						chat = true,
						callFriends = true
					}
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				OnSkipStart = {
					{
						portId = "In",
						nodeId = 13
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 3
					}
				}
			}
		},
		{
			kind = 13,
			valueIn = {
				npcIdVInput = {
					portId = "EntityID",
					nodeId = 15
				}
			},
			fields = {
				enableGroupLookAt = true,
				enableDefaultLookAt = true,
				cameraPreset = 0,
				resetOrientation = true,
				reactPreset = 0,
				nodeMode = 0
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FOut = {
					{
						portId = "In",
						nodeId = 4
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001703,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001704,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 2,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 7.88,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 6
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
		{
			kind = 7,
			fields = {
				dialogueId = 519001705
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001707,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 11.25,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001708,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001709,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 6.12,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001710,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 6.88,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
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
		{
			kind = 1,
			inputs = {
				dialogueIdVInput = 519001711,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				activePanelAnim = false,
				blackScreenPlayType = 0,
				animOutName = "UI_Ani_Dialogue_Hide",
				skipTime = 0,
				portCount = 1,
				npcStaticId = -1,
				npcId = 5190017,
				matchAudioDuration = true,
				duration = 4.5,
				disableCamera = false,
				chatType = 3,
				animLoopEInvoke = -1,
				blackScreenIntervalTime = 2,
				animInName = "UI_Ani_Dialogue_Show"
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 12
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
						portId = "In",
						nodeId = 13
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
						portId = "End",
						nodeId = 0
					}
				}
			}
		},
		{
			kind = 7,
			fields = {
				dialogueId = 519001706
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 7
					}
				}
			}
		},
		{
			kind = 9,
			inputs = {
				staticIdVInput = 91555275
			},
			fields = {
				entityType = 2
			}
		}
	}
}
