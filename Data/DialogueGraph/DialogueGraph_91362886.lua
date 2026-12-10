-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Data\\DialogueGraph\\DialogueGraph_91362886.lua

return {
	schema = 1,
	startNodeId = 1,
	dialogueId = 91362886,
	nodes = {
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
						portId = "In",
						nodeId = 3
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
						callFriends = true,
						bubble = true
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
						nodeId = 206
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 4
					}
				}
			}
		},
		{
			kind = 22,
			flowIn = {
				In = 0
			},
			flowOut = {
				DirectOut = {
					{
						portId = "In",
						nodeId = 234
					}
				},
				Out = {
					{
						portId = "In",
						nodeId = 5
					}
				}
			}
		},
		{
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
						portId = "In",
						nodeId = 137
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 138
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 88
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 89
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 143
					}
				}
			}
		},
		[7] = {
			kind = 35,
			fields = {
				portCount = 5,
				maxAwaitTime = -1
			},
			flowIn = {
				["2"] = 0,
				["1"] = 0,
				["3"] = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 8
					}
				}
			}
		},
		[8] = {
			kind = 23,
			inputs = {
				blendOutTimeVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 144
					}
				}
			}
		},
		[83] = {
			kind = 7,
			fields = {
				dialogueId = 9003641
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 114
					}
				}
			}
		},
		[88] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020022,
				positionVInput = {
					727.163,
					130.241,
					-109.299
				},
				rotationVInput = {
					0,
					337.795,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1922021340
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "2",
						nodeId = 7
					}
				}
			}
		},
		[89] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020034,
				positionVInput = {
					726.26,
					130.4,
					-107.237
				},
				rotationVInput = {
					0,
					169.114,
					0
				}
			},
			fields = {
				ignoreGravity = true,
				entityId = -2085671226
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "3",
						nodeId = 7
					}
				}
			}
		},
		[91] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003620,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 92
					}
				}
			}
		},
		[92] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003621,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 139
					}
				}
			}
		},
		[93] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003622,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 145
					}
				}
			}
		},
		[94] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003623,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 2,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 141
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 142
					}
				}
			}
		},
		[97] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003626,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[98] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003627,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 147
					}
				}
			}
		},
		[99] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003628,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 100
					}
				}
			}
		},
		[100] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003629,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 149
					}
				}
			}
		},
		[101] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003630,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 166
					}
				}
			}
		},
		[102] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003631,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 151
					}
				}
			}
		},
		[103] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003632,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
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
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003633,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 153
					}
				}
			}
		},
		[105] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003634,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 106
					}
				}
			}
		},
		[106] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003635,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 155
					}
				}
			}
		},
		[107] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003636,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 108
					}
				}
			}
		},
		[108] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003637,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 109
					}
				}
			}
		},
		[109] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003638,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 157
					}
				}
			}
		},
		[110] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003639,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 159
					}
				}
			}
		},
		[111] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003640,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 2,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 83
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 161
					}
				}
			}
		},
		[114] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003643,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 11.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 170
					}
				}
			}
		},
		[115] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003644,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 170
					}
				}
			}
		},
		[116] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003645,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 9.12,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 162
					}
				}
			}
		},
		[117] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003646,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 9.5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 171
					}
				}
			}
		},
		[118] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003647,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 173
					}
				}
			}
		},
		[119] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003648,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 120
					}
				}
			}
		},
		[120] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003649,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 10.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 175
					}
				}
			}
		},
		[121] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003650,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 178
					}
				}
			}
		},
		[122] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003651,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 10.62,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 180
					}
				}
			}
		},
		[123] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003652,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4.75,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = 0,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 181
					}
				}
			}
		},
		[124] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003653,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 10.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 183
					}
				}
			}
		},
		[125] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003654,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 2,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 189
					}
				}
			}
		},
		[126] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003655,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 4,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 127
					}
				}
			}
		},
		[127] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003656,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 8.88,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 190
					}
				}
			}
		},
		[128] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003657,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 192
					}
				}
			}
		},
		[129] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003658,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 194
					}
				}
			}
		},
		[130] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003659,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 2,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 196
					}
				}
			}
		},
		[131] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003660,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 7.38,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 132
					}
				}
			}
		},
		[132] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003661,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 198
					}
				}
			}
		},
		[133] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003662,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 200
					}
				}
			}
		},
		[134] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003663,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 0,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 204
					}
				}
			}
		},
		[135] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003664,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 6.25,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 202
					}
				}
			}
		},
		[136] = {
			kind = 1,
			inputs = {
				dialogueIdVInput = 9003665,
				dialogsetCameraMovementAxisVInput = {
					0,
					1,
					0
				}
			},
			fields = {
				duration = 5,
				disableCamera = false,
				chatType = 3,
				blackScreenPlayType = 0,
				blackScreenIntervalTime = 2,
				animOutName = "UI_Ani_Dialogue_Hide",
				animLoopEInvoke = -1,
				animInName = "UI_Ani_Dialogue_Show",
				activePanelAnim = false,
				portCount = 1,
				skipTime = 0,
				npcStaticId = -1,
				npcId = -1,
				matchAudioDuration = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				["0"] = {
					{
						portId = "In",
						nodeId = 216
					}
				}
			}
		},
		[137] = {
			kind = 14,
			inputs = {
				staticIdVInput = 2,
				targetEulerAngleVInput = {
					0,
					344.254,
					0
				},
				targetPositionVInput = {
					726.279,
					130.354,
					-109.517
				}
			},
			fields = {
				setPosition = true,
				setRotation = true
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 223
					}
				}
			}
		},
		[138] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020016,
				positionVInput = {
					725.679,
					130.337,
					-107.621
				},
				rotationVInput = {
					0,
					169.725,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1449737731
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "1",
						nodeId = 7
					}
				}
			}
		},
		[139] = {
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
						portId = "In",
						nodeId = 93
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 140
					}
				}
			}
		},
		[140] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					726.905,
					132.934,
					-102.171
				},
				rotationVInput = {
					15.42,
					185.663,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693871,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[141] = {
			kind = 7,
			fields = {
				dialogueId = 9003624
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 97
					}
				}
			}
		},
		[142] = {
			kind = 7,
			fields = {
				dialogueId = 9003625
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 98
					}
				}
			}
		},
		[143] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					728.195,
					132.381,
					-110.498
				},
				rotationVInput = {
					13.586,
					320.996,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693872,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[144] = {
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
						portId = "In",
						nodeId = 91
					}
				}
			}
		},
		[145] = {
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
						portId = "In",
						nodeId = 94
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 146
					}
				}
			}
		},
		[146] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					728.195,
					132.381,
					-110.498
				},
				rotationVInput = {
					13.586,
					320.996,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693873,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[147] = {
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
						portId = "In",
						nodeId = 99
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 148
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 235
					}
				},
				["3"] = {
					{
						portId = "Stop",
						nodeId = 234
					}
				}
			}
		},
		[148] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					728.773,
					131.698,
					-110.775
				},
				rotationVInput = {
					15.649,
					319.621,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693878,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[149] = {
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
						portId = "In",
						nodeId = 101
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 150
					}
				}
			}
		},
		[150] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.841,
					131.663,
					-107.189
				},
				rotationVInput = {
					17.139,
					197.581,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693879,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[151] = {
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
						portId = "In",
						nodeId = 103
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 152
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 224
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 225
					}
				}
			}
		},
		[152] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					728.195,
					132.381,
					-110.498
				},
				rotationVInput = {
					13.586,
					320.996,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693883,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[153] = {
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
						portId = "In",
						nodeId = 105
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 167
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 250
					}
				}
			}
		},
		[155] = {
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
						portId = "In",
						nodeId = 107
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 156
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 226
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 228
					}
				},
				["4"] = {
					{
						portId = "In",
						nodeId = 236
					}
				}
			}
		},
		[156] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					726.87,
					131.831,
					-107.842
				},
				rotationVInput = {
					7.948,
					283.543,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693874,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[157] = {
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
						portId = "In",
						nodeId = 110
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 168
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 237
					}
				}
			}
		},
		[159] = {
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
						portId = "In",
						nodeId = 111
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 229
					}
				}
			}
		},
		[161] = {
			kind = 7,
			fields = {
				dialogueId = 9003642
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 115
					}
				}
			}
		},
		[162] = {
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
						portId = "In",
						nodeId = 117
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 230
					}
				}
			}
		},
		[164] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					726.854,
					132.073,
					-107.274
				},
				rotationVInput = {
					11.844,
					195.995,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693875,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[165] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.723,
					131.455,
					-109.057
				},
				rotationVInput = {
					18.743,
					321.912,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693880,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[166] = {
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
						portId = "In",
						nodeId = 102
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 165
					}
				}
			}
		},
		[167] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.841,
					131.663,
					-107.189
				},
				rotationVInput = {
					17.139,
					197.581,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693881,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[168] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					725.766,
					132.308,
					-108.765
				},
				rotationVInput = {
					42.669,
					16.935,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693884,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[170] = {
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
						portId = "In",
						nodeId = 116
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 164
					}
				}
			}
		},
		[171] = {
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
						portId = "In",
						nodeId = 118
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 172
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 239
					}
				}
			}
		},
		[172] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					725.766,
					132.308,
					-108.765
				},
				rotationVInput = {
					42.669,
					16.935,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724813,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[173] = {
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
						portId = "In",
						nodeId = 119
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 231
					}
				}
			}
		},
		[175] = {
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
						portId = "In",
						nodeId = 121
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 176
					}
				}
			}
		},
		[176] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					725.766,
					132.308,
					-108.765
				},
				rotationVInput = {
					42.669,
					16.935,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693888,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[178] = {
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
						portId = "In",
						nodeId = 122
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 232
					}
				}
			}
		},
		[179] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.05,
					131.795,
					-108.109
				},
				rotationVInput = {
					6.917,
					208.485,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693890,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[180] = {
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
						portId = "In",
						nodeId = 123
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 179
					}
				}
			}
		},
		[181] = {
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
						portId = "In",
						nodeId = 124
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 241
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 233
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 243
					}
				}
			}
		},
		[183] = {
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
						portId = "In",
						nodeId = 125
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 184
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 187
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 245
					}
				}
			}
		},
		[184] = {
			kind = 16,
			inputs = {
				virtualEntityTypeVInput = 2,
				slotParamVInput = 5020054,
				positionVInput = {
					725.389,
					130.542,
					-111.338
				},
				rotationVInput = {
					0,
					5.784,
					0
				}
			},
			fields = {
				ignoreGravity = false,
				entityId = -1417166303
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Finish = {
					{
						portId = "In",
						nodeId = 185
					}
				}
			}
		},
		[185] = {
			kind = 19,
			inputs = {
				autoPathfindingVInput = true,
				targetEulerAngleVInput = {
					0,
					5.784,
					0
				},
				targetPositionVInput = {
					725.59,
					130.44,
					-109.355
				}
			},
			valueIn = {
				entityIdVInput = {
					portId = "EntityID",
					nodeId = 184
				}
			},
			fields = {
				finishToSteer = true,
				speedCurve = {
					postWrapMode = 8,
					preWrapMode = 8,
					keys = {
						{
							weightedMode = 0,
							time = 0,
							value = 0,
							outWeight = 0,
							inWeight = 0,
							outTangent = 1,
							inTangent = 0
						},
						{
							weightedMode = 0,
							time = 1,
							value = 1,
							outWeight = 0,
							inWeight = 0,
							outTangent = 0,
							inTangent = 1
						}
					}
				}
			},
			flowIn = {
				In = 0
			}
		},
		[186] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					728.261,
					133.299,
					-102.09
				},
				rotationVInput = {
					14.274,
					199.414,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693892,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[187] = {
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
						portId = "In",
						nodeId = 186
					}
				}
			}
		},
		[188] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.047,
					132.149,
					-106.876
				},
				rotationVInput = {
					9.117,
					208.81,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693893,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[189] = {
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
						portId = "In",
						nodeId = 126
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 188
					}
				}
			}
		},
		[190] = {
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
						portId = "In",
						nodeId = 128
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 191
					}
				}
			}
		},
		[191] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.041,
					131.96,
					-108.225
				},
				rotationVInput = {
					11.042,
					294.544,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724909,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[192] = {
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
						portId = "In",
						nodeId = 129
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 193
					}
				}
			}
		},
		[193] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					726.424,
					131.952,
					-107.934
				},
				rotationVInput = {
					4.281,
					209.402,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724910,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[194] = {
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
						portId = "In",
						nodeId = 130
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 195
					}
				}
			}
		},
		[195] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.041,
					131.96,
					-108.225
				},
				rotationVInput = {
					11.042,
					294.544,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91693894,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[196] = {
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
						portId = "In",
						nodeId = 131
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 197
					}
				}
			}
		},
		[197] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					726.424,
					131.952,
					-107.934
				},
				rotationVInput = {
					4.281,
					209.402,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724911,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[198] = {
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
						portId = "In",
						nodeId = 133
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 199
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 246
					}
				}
			}
		},
		[199] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.041,
					131.96,
					-108.225
				},
				rotationVInput = {
					11.042,
					294.544,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724913,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[200] = {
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
						portId = "In",
						nodeId = 134
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 201
					}
				}
			}
		},
		[201] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					726.424,
					131.952,
					-107.934
				},
				rotationVInput = {
					4.281,
					209.402,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724912,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[202] = {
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
						portId = "In",
						nodeId = 136
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 203
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 247
					}
				},
				["3"] = {
					{
						portId = "In",
						nodeId = 248
					}
				}
			}
		},
		[203] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.047,
					132.149,
					-106.876
				},
				rotationVInput = {
					9.117,
					208.81,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[204] = {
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
						portId = "In",
						nodeId = 135
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 205
					}
				},
				["2"] = {
					{
						portId = "In",
						nodeId = 249
					}
				}
			}
		},
		[205] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.2,
					0
				},
				positionVInput = {
					727.841,
					131.663,
					-107.189
				},
				rotationVInput = {
					17.139,
					197.581,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 0,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[206] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[215] = {
			kind = 6,
			fields = {
				retFlag = 0
			},
			flowIn = {
				End = 0
			}
		},
		[216] = {
			kind = 22,
			inputs = {
				blendVInput = 0.5
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 217
					}
				}
			}
		},
		[217] = {
			kind = 12,
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 218
					}
				}
			}
		},
		[218] = {
			kind = 10,
			inputs = {
				showTopLogoVInput = false,
				showAllUIVInput = false,
				resumeNearbyMonsterAIVInput = false,
				enablePlayerMoveVInput = false
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 219
					}
				}
			}
		},
		[219] = {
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
						portId = "In",
						nodeId = 220
					}
				},
				["1"] = {
					{
						portId = "In",
						nodeId = 222
					}
				}
			}
		},
		[220] = {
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
						portId = "In",
						nodeId = 221
					}
				}
			}
		},
		[221] = {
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
						portId = "End",
						nodeId = 215
					}
				}
			}
		},
		[222] = {
			kind = 21,
			fields = {
				disableAllCameras = false
			},
			flowIn = {
				In = 0
			}
		},
		[223] = {
			kind = 20,
			inputs = {
				isResetValueInput = true,
				durationVInput = 0,
				staticIdVInput = 91634977
			},
			flowIn = {
				In = 0
			}
		},
		[224] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -2085671226,
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[225] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1449737731,
				targetEulerAngleVInput = {
					0,
					94.5,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[226] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1449737731,
				targetEulerAngleVInput = {
					0,
					132.41,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 227
					}
				}
			}
		},
		[227] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[228] = {
			kind = 28,
			inputs = {
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[229] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					726.87,
					131.831,
					-107.842
				},
				rotationVInput = {
					7.948,
					283.543,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724807,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[230] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					726.87,
					131.831,
					-107.842
				},
				rotationVInput = {
					7.948,
					283.543,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724808,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[231] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					725.582,
					132.952,
					-109.518
				},
				rotationVInput = {
					37.971,
					13.154,
					0.001
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724809,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[232] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					725.582,
					132.952,
					-109.518
				},
				rotationVInput = {
					37.971,
					13.154,
					0.001
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724810,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[233] = {
			kind = 3,
			inputs = {
				fovVInput = 23,
				cameraMovementTypeVInput = 1,
				cameraMovementTimeVInput = 33,
				cameraMovementAxisVInput = {
					0,
					1,
					0
				},
				cameraMovementVectorVInput = {
					0,
					0.1,
					0
				},
				positionVInput = {
					726.87,
					131.831,
					-107.842
				},
				rotationVInput = {
					7.948,
					283.543,
					0
				}
			},
			fields = {
				fStop = 4,
				cameraId = 91724811,
				visualizeDOF = false,
				squeezeFactor = 1,
				sensorWidth = 360,
				recombineQuality = 0,
				openDof = false,
				focalDistance = 200
			},
			flowIn = {
				In = 0
			}
		},
		[234] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Breathless_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 99,
				staticIdVInput = -1449737731
			},
			fields = {
				templateId = 5020016,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Breathless_Start",
					"Breathless_Loop",
					"Breathless_End"
				}
			},
			flowIn = {
				Stop = 1,
				In = 0
			}
		},
		[235] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Behav_DoubtStart",
				playStartLoopEndVInput = true,
				staticIdVInput = -2085671226
			},
			fields = {
				templateId = 5020034,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"",
					"",
					""
				}
			},
			flowIn = {
				In = 0
			}
		},
		[236] = {
			kind = 5,
			inputs = {
				speedVInput = 2,
				staticIdVInput = -1449737731,
				playableStateVInput = "Story_Sorrow_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 99
			},
			fields = {
				templateId = 5020016,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Story_Sorrow_Start",
					"Story_Sorrow_Loop",
					"Story_Sorrow_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[237] = {
			kind = 26,
			inputs = {
				staticIdVInput = -2085671226,
				targetEulerAngleVInput = {
					0,
					213.4,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 238
					}
				}
			}
		},
		[238] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1449737731,
				staticIdVInput = -2085671226
			},
			flowIn = {
				In = 0
			}
		},
		[239] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1449737731,
				targetEulerAngleVInput = {
					0,
					94.5,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				Out = {
					{
						portId = "In",
						nodeId = 240
					}
				}
			}
		},
		[240] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -2085671226,
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[241] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1449737731,
				targetEulerAngleVInput = {
					0,
					132.41,
					0
				}
			},
			flowIn = {
				In = 0
			},
			flowOut = {
				FinishOut = {
					{
						portId = "In",
						nodeId = 242
					}
				}
			}
		},
		[242] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[243] = {
			kind = 28,
			inputs = {
				staticIdVInput = -1449737731
			},
			flowIn = {
				In = 0
			}
		},
		[245] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = -1417166303,
				staticIdVInput = 2
			},
			flowIn = {
				In = 0
			}
		},
		[246] = {
			kind = 5,
			inputs = {
				speedVInput = 2,
				staticIdVInput = -1449737731,
				playableStateVInput = "Emotion_Firm_Start",
				playStartLoopEndVInput = true,
				loopDurationVInput = 99
			},
			fields = {
				templateId = 5020016,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2,
				aniStateList = {
					"Emotion_Firm_Start",
					"Emotion_Firm_Loop",
					"Emotion_Firm_End"
				}
			},
			flowIn = {
				In = 0
			}
		},
		[247] = {
			kind = 26,
			inputs = {
				staticIdVInput = -1417166303,
				targetEulerAngleVInput = {
					0,
					93.85,
					0
				}
			},
			flowIn = {
				In = 0
			}
		},
		[248] = {
			kind = 15,
			inputs = {
				lookAtEntityStaticIdVInput = 2,
				staticIdVInput = -1417166303
			},
			flowIn = {
				In = 0
			}
		},
		[249] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk",
				speedVInput = 2,
				loopDurationVInput = 99,
				staticIdVInput = -1922021340
			},
			fields = {
				templateId = 5020022,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		},
		[250] = {
			kind = 5,
			inputs = {
				playableStateVInput = "Talk",
				speedVInput = 2,
				loopDurationVInput = 99,
				staticIdVInput = -1922021340
			},
			fields = {
				templateId = 5020022,
				processingTime = 4.167,
				playAniType = 1,
				isLooping = false,
				entityType = 2
			},
			flowIn = {
				In = 0
			}
		}
	}
}
